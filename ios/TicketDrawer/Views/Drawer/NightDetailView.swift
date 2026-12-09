import PhotosUI
import SwiftData
import SwiftUI

/// One night in full, with its photos, score, place in the ranking, part scores and note.
struct NightDetailView: View {
    @Bindable var night: Night
    @Query private var nights: [Night]
    @Query private var stickers: [ScrapbookSticker]
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var pickedPhotos: [PhotosPickerItem] = []
    @State private var isConfirmingDelete = false
    @State private var isPickingBanner = false
    @State private var pickedBanner: PhotosPickerItem?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                photos
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(night.kind.label) · \(night.date.dayMonthYear)".uppercased())
                        .font(.system(size: 11, design: .monospaced)).foregroundStyle(.secondary)
                    Text(night.title.uppercased()).font(.poster(34))
                    Text("\(night.venue), \(night.city)").foregroundStyle(.secondary)
                }
                banner
                ranking
                partScores
                if !night.note.isEmpty {
                    Text(night.note).padding().frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
                }
                PhotosPicker(selection: $pickedPhotos, matching: .images) {
                    Label("Add photos", systemImage: "photo.badge.plus")
                }
                Button("Delete this night", role: .destructive) { isConfirmingDelete = true }
                    .padding(.top, 8)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: pickedPhotos) { _, items in
            Task { await addPhotos(items) }
        }
        .photosPicker(isPresented: $isPickingBanner, selection: $pickedBanner, matching: .images)
        .onChange(of: pickedBanner) { _, item in
            Task { await setBanner(item) }
        }
        .confirmationDialog("Delete \(night.title)?", isPresented: $isConfirmingDelete, titleVisibility: .visible) {
            Button("Delete", role: .destructive, action: delete)
        } message: {
            Text("Its photos, scores and scrapbook sticker go too.")
        }
    }

    private var photos: some View {
        TabView {
            if night.photoFileNames.isEmpty {
                NightCover(night: night).overlay { Text("No photos yet").foregroundStyle(.white.opacity(0.8)) }
            }
            ForEach(night.photoFileNames, id: \.self) { name in
                if let image = MediaStore.image(named: name) {
                    Image(uiImage: image).resizable().scaledToFill()
                }
            }
        }
        .tabViewStyle(.page)
        .aspectRatio(1, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    /// The picture behind this night's ticket, with a way to pick a new one or go back to the first photo.
    private var banner: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("BANNER").font(.system(size: 11, weight: .medium, design: .monospaced)).tracking(1).foregroundStyle(.secondary)
                Spacer()
                if night.bannerFileName != nil {
                    Button("Remove") { removeBanner() }.font(.subheadline)
                }
                Button(night.bannerFileName == nil ? "Choose banner" : "Change") { isPickingBanner = true }
                    .font(.subheadline.weight(.semibold))
            }
            BannerPreview(fileName: night.coverFileName, kind: night.kind, title: night.title)
                .onTapGesture { isPickingBanner = true }
                .accessibilityAddTraits(.isButton)
                .accessibilityLabel("Banner for \(night.title)")
        }
    }

    private func setBanner(_ item: PhotosPickerItem?) async {
        guard let item, let data = try? await item.loadTransferable(type: Data.self),
              let name = try? MediaStore.savePhoto(data) else { return }
        night.bannerFileName.map(MediaStore.delete(named:))
        night.bannerFileName = name
        pickedBanner = nil
    }

    private func removeBanner() {
        night.bannerFileName.map(MediaStore.delete(named:))
        night.bannerFileName = nil
    }

    private var ranking: some View {
        let kindNights = Ranking.ordered(nights, kind: night.kind)
        let place = (kindNights.firstIndex(where: { $0.id == night.id }) ?? 0) + 1
        return HStack(alignment: .center, spacing: 14) {
            Text(Ranking.score(of: night, among: nights), format: .number.precision(.fractionLength(1)))
                .font(.poster(40)).monospacedDigit()
            VStack(alignment: .leading, spacing: 2) {
                Text("\(place.formatted(.number)) of \(kindNights.count) \(night.kind.plural)").font(.headline)
                Label(night.band.label, systemImage: "circle.fill").font(.subheadline)
                    .labelStyle(.titleAndIcon).foregroundStyle(night.band.color)
            }
        }
    }

    private var partScores: some View {
        VStack(spacing: 8) {
            ForEach(night.kind.parts, id: \.self) { part in
                HStack {
                    Text(part)
                    Spacer()
                    ScoreDots(score: night.partScores[part] ?? 0)
                }
            }
        }
    }

    private func addPhotos(_ items: [PhotosPickerItem]) async {
        for item in items {
            guard let data = try? await item.loadTransferable(type: Data.self),
                  let name = try? MediaStore.savePhoto(data) else { continue }
            night.photoFileNames.append(name)
        }
        pickedPhotos = []
    }

    private func delete() {
        Ranking.remove(night, among: nights)
        for sticker in stickers where sticker.nightID == night.id { context.delete(sticker) }
        night.photoFileNames.forEach(MediaStore.delete(named:))
        night.bannerFileName.map(MediaStore.delete(named:))
        context.delete(night)
        dismiss()
    }
}

struct ScoreDots: View {
    let score: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...5, id: \.self) { dot in
                Circle().fill(dot <= score ? Color.accentColor : Color(.tertiarySystemFill)).frame(width: 10, height: 10)
            }
        }
        .accessibilityLabel("\(score) out of 5")
    }
}
