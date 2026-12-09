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

    private var detailsStep: some View {
        Form {
            Picker("Kind", selection: $kind) {
                ForEach(EventKind.allCases) { Text($0.label).tag($0) }
            }
            .pickerStyle(.segmented)
            Section("The night") {
                TextField(kind == .festival ? "Festival and day" : "Who performed", text: $title)
                TextField("Venue", text: $venue)
                TextField("City", text: $city)
                DatePicker("Date", selection: $date, in: ...Date.now, displayedComponents: .date)
            }
            .autocorrectionDisabled()
            Section("Photos") {
                PhotosPicker(selection: $pickedPhotos, matching: .images) {
                    Label(photoFileNames.isEmpty ? "Add photos" : "\(photoFileNames.count) added, add more", systemImage: "photo.on.rectangle")
                }
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle("Log a night")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Next") { step = .rate }
                    .disabled([title, venue, city].contains { $0.trimmingCharacters(in: .whitespaces).isEmpty })
            }
        }
        .onChange(of: pickedPhotos) { _, items in
            Task { await savePhotos(items) }
        }
    }

    private var rateStep: some View {
        Form {
            Section("Score each part from 1 to 5") {
                ForEach(kind.parts, id: \.self) { part in
                    HStack {
                        Text(part)
                        Spacer()
                        ForEach(1...5, id: \.self) { value in
                            Button {
                                partScores[part] = value
                            } label: {
                                Image(systemName: value <= (partScores[part] ?? 0) ? "star.fill" : "star")
                            }
                            .buttonStyle(.borderless)
                            .accessibilityLabel("\(part) \(value) out of 5")
                        }
                    }
                }
            }
            Section("Note") {
                TextField("What do you want to remember?", text: $note, axis: .vertical).lineLimit(3...6)
            }
        }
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
            photoFileNames: photoFileNames
        )
        Ranking.insert(night, positionInBand: search.positionInBand, among: nights)
        context.insert(night)

        var generator = SystemRandomNumberGenerator()
        let spot = Scrapbook.freeSpot(avoiding: stickers.map { (x: $0.x, y: $0.y) }, using: &generator)
        let sticker = ScrapbookSticker(
            nightID: night.id, design: StickerDesign.set(for: kind)[0], x: spot.x, y: spot.y, scale: Scrapbook.newStickerScale,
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
            ForEach(StickerDesign.set(for: night.kind)) { design in
                Button {
                    onPick(design)
                } label: {
                    StickerView(design: design, title: night.title, venue: night.venue, date: night.date)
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
