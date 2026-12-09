import SwiftData
import SwiftUI

/// Your name, a one-line count of the nights you've logged, then the scrapbook page.
struct ProfileView: View {
    /// A sticker to select and arrange as soon as the profile shows, such as the one a new night just unlocked.
    @Binding var selectedStickerID: UUID?
    @Query private var nights: [Night]
    /// Kept on the phone until accounts exist, when it moves to the person's Supabase profile.
    @AppStorage("profileName") private var name = ""
    @State private var isArranging = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    VStack(alignment: .leading, spacing: 2) {
                        TextField("Your name", text: $name)
                            .font(.poster(30))
                            .textInputAutocapitalization(.words)
                            .autocorrectionDisabled()
                            .submitLabel(.done)
                        Text(counts).font(.footnote).foregroundStyle(.secondary)
                    }
                    HStack {
                        Text("SCRAPBOOK").font(.system(size: 11, weight: .medium, design: .monospaced)).tracking(1)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Button(isArranging ? "Done" : "Arrange") {
                            isArranging.toggle()
                            if !isArranging { selectedStickerID = nil }
                        }
                        .font(.subheadline.weight(.semibold))
                    }
                    ScrapbookView(isArranging: isArranging, selectedStickerID: $selectedStickerID)
                }
                .padding()
            }
            .scrollDisabled(isArranging)
            .scrollDismissesKeyboard(.immediately)
            .background(Color.drawerBackground)
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: UUID.self) { id in
                if let night = nights.first(where: { $0.id == id }) { NightDetailView(night: night) }
            }
            .onChange(of: selectedStickerID, initial: true) { _, id in
                if id != nil { isArranging = true }
            }
        }
    }

    /// Such as "8 nights · 5 concerts · 1 festival · 1 comedy · 1 play", leaving out kinds with none and kept short enough for one line.
    private var counts: String {
        let perKind = EventKind.allCases.compactMap { kind -> String? in
            let count = nights.filter { $0.kind == kind }.count
            guard count > 0 else { return nil }
            return kind == .comedy ? "\(count) comedy" : "\(count) \(count == 1 ? kind.singular : kind.plural)"
        }
        return (["\(nights.count) \(nights.count == 1 ? "night" : "nights")"] + perKind).joined(separator: " · ")
    }
}
