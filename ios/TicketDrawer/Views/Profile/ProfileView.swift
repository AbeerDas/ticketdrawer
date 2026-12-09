import SwiftData
import SwiftUI

/// Your name and how many nights you've been to, the scrapbook page, then every photo from every night.
struct ProfileView: View {
    /// A sticker to select and arrange as soon as the profile shows, such as the one a new night just unlocked.
    @Binding var selectedStickerID: UUID?
    @Query(sort: \Night.date, order: .reverse) private var nights: [Night]
    @Query private var stickers: [ScrapbookSticker]
    /// Kept on the phone until accounts exist, when it moves to the person's Supabase profile.
    @AppStorage("profileName") private var name = ""
    @AppStorage(Appearance.storageKey) private var appearance = Appearance.system
    @Environment(\.colorScheme) private var colorScheme
    @State private var isArranging = false
    @State private var sharedPage: SharedImage?
    /// Where each night's run of photos starts on screen, so the corner label can name the one scrolled under it.
    @State private var galleryTops: [UUID: CGFloat] = [:]
    /// Where the corner label sits on screen, just under the top bar.
    @State private var labelTop: CGFloat = 0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    header
                    HStack(spacing: 18) {
                        Text("SCRAPBOOK").font(.system(size: 11, weight: .medium, design: .monospaced)).tracking(1)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Button("Share", systemImage: "square.and.arrow.up") { sharePage() }
                            .labelStyle(.iconOnly)
                        Button(isArranging ? "Done" : "Arrange") {
                            isArranging.toggle()
                            if !isArranging { selectedStickerID = nil }
                        }
                    }
                    .font(.subheadline.weight(.semibold))
                    ScrapbookView(isArranging: isArranging, selectedStickerID: $selectedStickerID)
                    gallery
                }
                .padding()
            }
            .overlay(alignment: .topLeading) {
                VStack(alignment: .leading, spacing: 0) {
                    Color.clear.frame(height: 0)
                        .onGeometryChange(for: CGFloat.self) { $0.frame(in: .global).minY } action: { labelTop = $0 }
                    galleryLabel
                }
            }
            .scrollDisabled(isArranging)
            .scrollDismissesKeyboard(.immediately)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(colorScheme == .dark ? "Light mode" : "Dark mode", systemImage: colorScheme == .dark ? "sun.max" : "moon") {
                        appearance = colorScheme == .dark ? .light : .dark
                    }
                }
            }
            .navigationDestination(for: UUID.self) { id in
                if let night = nights.first(where: { $0.id == id }) { NightDetailView(night: night) }
            }
            .onChange(of: selectedStickerID, initial: true) { _, id in
                if id != nil { isArranging = true }
            }
            .sheet(item: $sharedPage) { ShareSheet(image: $0.image) }
        }
    }

    private var header: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 2) {
                TextField("Your name", text: $name, prompt: Text("Your name").foregroundStyle(Color.primary))
                    .font(.poster(30))
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .submitLabel(.done)
                Text("\(nights.count) \(nights.count == 1 ? "night" : "nights")").font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
        }
    }

    private var nightsWithPhotos: [Night] { nights.filter { !$0.photoFileNames.isEmpty } }

    /// Every photo from every night, newest night first, three to a row like the Photos app.
    @ViewBuilder private var gallery: some View {
        if !nightsWithPhotos.isEmpty {
            Text("PHOTOS").font(.system(size: 11, weight: .medium, design: .monospaced)).tracking(1)
                .foregroundStyle(.secondary).padding(.top, 8)
            VStack(spacing: 2) {
                ForEach(nightsWithPhotos) { night in
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: 3), spacing: 2) {
                        ForEach(night.photoFileNames, id: \.self) { name in
                            NavigationLink(value: night.id) {
                                Color.clear.aspectRatio(1, contentMode: .fit)
                                    .overlay {
                                        if let image = MediaStore.image(named: name) {
                                            Image(uiImage: image).resizable().scaledToFill()
                                        }
                                    }
                                    .clipped()
                                    .contentShape(Rectangle())
                            }
                            .accessibilityLabel("Photo from \(night.title)")
                        }
                    }
                    .onGeometryChange(for: CGFloat.self) { $0.frame(in: .global).minY } action: { top in
                        galleryTops[night.id] = top
                    }
                }
            }
            .padding(.horizontal, -16)
        }
    }

    /// The night whose photos are at the top of the screen, named in the corner as you scroll, the way Photos shows the date.
    @ViewBuilder private var galleryLabel: some View {
        let scrolledTo = nightsWithPhotos.last { (galleryTops[$0.id] ?? .infinity) <= labelTop + 8 }
        if let night = scrolledTo {
            VStack(alignment: .leading, spacing: 0) {
                Text(night.title).font(.headline)
                Text(night.date.dayMonthYear).font(.caption)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 12).padding(.vertical, 6)
            .background(.black.opacity(0.45), in: RoundedRectangle(cornerRadius: 12))
            .padding(.leading, 12).padding(.top, 8)
            .transition(.opacity)
            .animation(.easeOut(duration: 0.15), value: night.id)
        }
    }

    private func sharePage() {
        isArranging = false
        selectedStickerID = nil
        guard let image = ScrapbookSnapshot(stickers: stickers, nights: nights, width: 360).render() else { return }
        sharedPage = SharedImage(image: image)
    }
}

/// Follow the phone's setting, or always light or dark, as picked with the sun and moon button on the profile.
enum Appearance: String {
    case system, light, dark

    static let storageKey = "appearance"

    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

struct SharedImage: Identifiable {
    let id = UUID()
    let image: UIImage
}

/// The system share sheet, for posting the scrapbook to Instagram stories, Messages or saving it to Photos.
struct ShareSheet: UIViewControllerRepresentable {
    let image: UIImage

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [image], applicationActivities: nil)
    }

    func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}
