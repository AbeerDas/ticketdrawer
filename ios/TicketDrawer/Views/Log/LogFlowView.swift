import PhotosUI
import SwiftData
import SwiftUI

/// Logging a night, one step at a time. The night is details, then a score per part, then how it felt
/// overall, then a few "which was better" picks, and finally the sticker it unlocks.
struct LogFlowView: View {
    /// Called when the flow closes, with the new night's sticker to show on the scrapbook, or nil when cancelled.
    let onFinish: (UUID?) -> Void

    @Environment(\.modelContext) private var context
    @Query private var nights: [Night]
    @Query private var stickers: [ScrapbookSticker]

    @State private var step = Step.details
    @State private var kind = EventKind.concert
    @State private var title = ""
    @State private var venue = ""
    @State private var city = ""
    @State private var date = Date.now
    @State private var partScores: [String: Int] = [:]
    @State private var note = ""
    @State private var pickedPhotos: [PhotosPickerItem] = []
    @State private var photoFileNames: [String] = []
    @State private var bannerFileName: String?
    @State private var isPickingBanner = false
    @State private var pickedBanner: PhotosPickerItem?
    @State private var band = RankingBand.loved
    @State private var search: RankingSearch?
    @State private var newNight: Night?
    @State private var newSticker: ScrapbookSticker?

    enum Step { case details, rate, feeling, compare, unlocked }

    var body: some View {
        NavigationStack {
            Group {
                switch step {
                case .details: detailsStep
                case .rate: rateStep
                case .feeling: feelingStep
                case .compare: compareStep
                case .unlocked: unlockedStep
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if step != .unlocked {
                    ToolbarItem(placement: .cancellationAction) { Button("Cancel") { onFinish(nil) } }
                }
            }
        }
        .interactiveDismissDisabled(step != .details)
    }

    /// The night's details, filled in on a blank ticket.
    private var detailsStep: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 8) {
                    ForEach(EventKind.allCases) { option in
                        KindTag(label: option.label, isSelected: kind == option) { kind = option }
                    }
                }
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("ADMIT ONE").font(.system(size: 11, weight: .medium, design: .monospaced)).tracking(2)
                            .foregroundStyle(kind.posterColors[0])
                        Spacer()
                        Button(bannerFileName == nil ? "Add banner" : "Change banner", systemImage: "photo") { isPickingBanner = true }
                            .font(.caption.weight(.semibold))
                    }
                    if bannerFileName != nil {
                        BannerPreview(fileName: bannerFileName, kind: kind, title: title)
                            .onTapGesture { isPickingBanner = true }
                    }
                    TextField(kind == .festival ? "Festival and day" : "Who performed", text: $title)
                        .font(.poster(32))
                    HStack(alignment: .top, spacing: 14) {
                        TicketField(label: "VENUE") { TextField("Venue", text: $venue) }
                        TicketField(label: "CITY") { TextField("City", text: $city) }
                    }
                    TicketField(label: "DATE") {
                        DatePicker("Date", selection: $date, in: ...Date.now, displayedComponents: .date).labelsHidden()
                    }
                    Color.clear.frame(height: BlankTicket.stubHeight - 14)
                        .overlay(alignment: .leading) { photoStrip }
                }
                .autocorrectionDisabled()
                .padding(18)
                .background(Color.field, in: BlankTicket())
                .overlay { BlankTicket.Perforation().stroke(.secondary.opacity(0.35), style: StrokeStyle(lineWidth: 1, dash: [3, 4])) }
            }
            .padding()
        }
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle("New ticket")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Next") { step = .rate }
                    .disabled([title, venue, city].contains { $0.trimmingCharacters(in: .whitespaces).isEmpty })
            }
        }
        .onChange(of: pickedPhotos) { _, items in
            Task { await savePhotos(items) }
        }
        .photosPicker(isPresented: $isPickingBanner, selection: $pickedBanner, matching: .images)
        .onChange(of: pickedBanner) { _, item in
            Task {
                guard let item, let data = try? await item.loadTransferable(type: Data.self),
                      let name = try? MediaStore.savePhoto(data) else { return }
                bannerFileName.map(MediaStore.delete(named:))
                bannerFileName = name
                pickedBanner = nil
            }
        }
    }

    /// The tear-off end of the ticket, holding the night's photos as small tilted prints.
    private var photoStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                PhotosPicker(selection: $pickedPhotos, matching: .images) {
                    VStack(spacing: 4) {
                        Image(systemName: "plus")
                        Text("Photos").font(.caption2.weight(.semibold))
                    }
                    .frame(width: 64, height: 64)
                    .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 8))
                }
                ForEach(Array(photoFileNames.enumerated()), id: \.element) { index, name in
                    if let image = MediaStore.image(named: name) {
                        Image(uiImage: image).resizable().scaledToFill()
                            .frame(width: 58, height: 58).clipped()
                            .padding(3).background(.white)
                            .shadow(color: .black.opacity(0.15), radius: 2, y: 1)
                            .rotationEffect(.degrees(index.isMultiple(of: 2) ? -4 : 3))
                    }
                }
            }
            .padding(.vertical, 6)
        }
    }

    private var rateStep: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("How was each part?").font(.poster(30))
                VStack(spacing: 14) {
                    ForEach(kind.parts, id: \.self) { part in
                        HStack {
                            Text(part).font(.headline)
                            Spacer()
                            ForEach(1...5, id: \.self) { value in
                                Button {
                                    partScores[part] = value
                                } label: {
                                    Circle()
                                        .fill(value <= (partScores[part] ?? 0) ? kind.posterColors[0] : Color(.tertiarySystemFill))
                                        .frame(width: 26, height: 26)
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel("\(part) \(value) out of 5")
                            }
                        }
                    }
                }
                TextField("What do you want to remember?", text: $note, axis: .vertical)
                    .lineLimit(3...6)
                    .padding(14)
                    .background(Color.field, in: RoundedRectangle(cornerRadius: 14))
            }
            .padding()
        }
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle(title)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) { Button("Next") { step = .feeling } }
        }
    }

    private var feelingStep: some View {
        VStack(spacing: 14) {
            Text("How was it?").font(.poster(34)).frame(maxWidth: .infinity, alignment: .leading)
            ForEach(RankingBand.allCases) { option in
                Button {
                    chooseBand(option)
                } label: {
                    HStack {
                        Circle().fill(option.color).frame(width: 12)
                        Text(option.label).font(.headline)
                        Spacer()
                        Text("Scores \(option.scoreRange.lowerBound.formatted()) to \(option.scoreRange.upperBound.formatted())")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
            }
            Spacer()
        }
        .padding()
    }

    @ViewBuilder private var compareStep: some View {
        if let opponent = search?.nextOpponent {
            VStack(spacing: 14) {
                Text("Which was better?").font(.poster(34)).frame(maxWidth: .infinity, alignment: .leading)
                comparisonCard(title: title, subtitle: "\(venue), \(date.dayMonthYear)", isNew: true)
                comparisonCard(title: opponent.title, subtitle: "\(opponent.venue), \(opponent.date.dayMonthYear)", isNew: false)
                Button("Too close to call") {
                    search?.callItEven()
                    finishIfPlaced()
                }
                Spacer()
            }
            .padding()
        }
    }

    private func comparisonCard(title: String, subtitle: String, isNew: Bool) -> some View {
        Button {
            search?.answer(newNightIsBetter: isNew)
            finishIfPlaced()
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                Text(title.uppercased()).font(.poster(28)).lineLimit(1)
                Text(subtitle).font(.subheadline).opacity(0.85)
            }
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: .infinity, minHeight: 120, alignment: .bottomLeading)
            .background(
                RadialGradient(colors: kind.posterColors, center: .topLeading, startRadius: 0, endRadius: 320),
                in: RoundedRectangle(cornerRadius: 16)
            )
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder private var unlockedStep: some View {
        if let night = newNight, let sticker = newSticker {
            ScrollView {
                VStack(spacing: 16) {
                    Text("You unlocked the \(night.title) stickers").font(.poster(30)).multilineTextAlignment(.center)
                    Text("Pick the one for your scrapbook. You can swap it later.").foregroundStyle(.secondary)
                    StickerPicker(night: night, selected: sticker.design) { sticker.design = $0 }
                    Button {
                        onFinish(sticker.id)
                    } label: {
                        Text("Place it on your scrapbook").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
                .padding()
            }
        }
    }

    private func savePhotos(_ items: [PhotosPickerItem]) async {
        for item in items {
            guard let data = try? await item.loadTransferable(type: Data.self),
                  let name = try? MediaStore.savePhoto(data) else { continue }
            photoFileNames.append(name)
        }
        pickedPhotos = []
    }

    private func chooseBand(_ chosen: RankingBand) {
        band = chosen
        search = RankingSearch(bandNights: Ranking.bandNights(nights, kind: kind, band: chosen))
        step = .compare
        finishIfPlaced()
    }

    /// Saves the night, its ranking place and its sticker once the picks have settled where it goes.
    private func finishIfPlaced() {
        guard let search, search.isFinished else { return }
        let night = Night(
            kind: kind, title: title.trimmingCharacters(in: .whitespaces), venue: venue.trimmingCharacters(in: .whitespaces),
            city: city.trimmingCharacters(in: .whitespaces), date: date, band: band, partScores: partScores, note: note,
            photoFileNames: photoFileNames, bannerFileName: bannerFileName
        )
        Ranking.insert(night, positionInBand: search.positionInBand, among: nights)
        context.insert(night)

        var generator = SystemRandomNumberGenerator()
        let spot = Scrapbook.freeSpot(avoiding: stickers.map { (x: $0.x, y: $0.y) }, using: &generator)
        let sticker = ScrapbookSticker(
            nightID: night.id, design: StickerDesign.set(for: kind, hasPhoto: !photoFileNames.isEmpty)[0], x: spot.x, y: spot.y, scale: Scrapbook.newStickerScale,
            rotationDegrees: Double.random(in: -12...12), layer: (stickers.map(\.layer).max() ?? 0) + 1
        )
        context.insert(sticker)
        newNight = night
        newSticker = sticker
        step = .unlocked
    }
}

/// The stickers a night unlocks, with the chosen one marked.
struct StickerPicker: View {
    let night: Night
    let selected: StickerDesign
    let onPick: (StickerDesign) -> Void

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 96))], spacing: 10) {
            ForEach(StickerDesign.set(for: night.kind, hasPhoto: !night.photoFileNames.isEmpty)) { design in
                Button {
                    onPick(design)
                } label: {
                    StickerView(design: design, title: night.title, venue: night.venue, date: night.date, photoFileName: night.photoFileNames.first)
                        .padding(10)
                        .frame(height: 96)
                        .background(Color.paper, in: RoundedRectangle(cornerRadius: 12))
                        .overlay(RoundedRectangle(cornerRadius: 12).strokeBorder(design == selected ? Color.ink : .clear, lineWidth: 2))
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(design == selected ? .isSelected : [])
            }
        }
    }
}

/// One kind of event to pick, as a small tag.
private struct KindTag: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 12).padding(.vertical, 6)
                .background(isSelected ? Color.primary : Color.field, in: Capsule())
                .foregroundStyle(isSelected ? Color(.systemBackground) : Color.primary)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// A small printed label over a field on the blank ticket, like VENUE or DATE.
private struct TicketField<Field: View>: View {
    let label: String
    @ViewBuilder let field: Field

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label).font(.system(size: 10, weight: .medium, design: .monospaced)).tracking(1.5).foregroundStyle(.secondary)
            field.font(.body.weight(.medium))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// An upright ticket with two half-circle bites where its bottom stub tears off.
private struct BlankTicket: Shape {
    static let stubHeight: CGFloat = 92
    static let biteRadius: CGFloat = 8

    nonisolated func path(in rect: CGRect) -> Path {
        let tearY = rect.maxY - Self.stubHeight
        let bite = CGSize(width: Self.biteRadius * 2, height: Self.biteRadius * 2)
        var bites = Path()
        bites.addEllipse(in: CGRect(origin: CGPoint(x: rect.minX - Self.biteRadius, y: tearY - Self.biteRadius), size: bite))
        bites.addEllipse(in: CGRect(origin: CGPoint(x: rect.maxX - Self.biteRadius, y: tearY - Self.biteRadius), size: bite))
        return Path(roundedRect: rect, cornerRadius: 18).subtracting(bites)
    }

    /// The dashed tear line between the two bites.
    struct Perforation: Shape {
        nonisolated func path(in rect: CGRect) -> Path {
            let tearY = rect.maxY - BlankTicket.stubHeight
            var path = Path()
            path.move(to: CGPoint(x: rect.minX + BlankTicket.biteRadius + 4, y: tearY))
            path.addLine(to: CGPoint(x: rect.maxX - BlankTicket.biteRadius - 4, y: tearY))
            return path
        }
    }
}
