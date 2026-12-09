import SwiftData
import SwiftUI

/// The scrapbook page, then counts and the top of each ranking.
struct ProfileView: View {
    /// A sticker to select and arrange as soon as the profile shows, such as the one a new night just unlocked.
    @Binding var selectedStickerID: UUID?
    @Query private var nights: [Night]
    @State private var isArranging = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        Text("Scrapbook").font(.poster(28))
                        Spacer()
                        Button(isArranging ? "Done" : "Arrange") {
                            isArranging.toggle()
                            if !isArranging { selectedStickerID = nil }
                        }
                        .buttonStyle(.bordered)
                    }
                    ScrapbookView(isArranging: isArranging, selectedStickerID: $selectedStickerID)
                    counts
                    topOfEachRanking
                }
                .padding()
            }
            .scrollDisabled(isArranging)
            .navigationTitle("Profile")
            .navigationDestination(for: UUID.self) { id in
                if let night = nights.first(where: { $0.id == id }) { NightDetailView(night: night) }
            }
            .onChange(of: selectedStickerID, initial: true) { _, id in
                if id != nil { isArranging = true }
            }
        }
    }

    private var counts: some View {
        HStack {
            ForEach(EventKind.allCases) { kind in
                VStack {
                    Text("\(nights.filter { $0.kind == kind }.count)").font(.poster(28))
                    Text(kind.plural).font(.caption).foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }

    private var topOfEachRanking: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("TOP OF EACH RANKING").font(.system(size: 11, design: .monospaced)).foregroundStyle(.secondary)
            ForEach(EventKind.allCases) { kind in
                if let best = Ranking.ordered(nights, kind: kind).first {
                    NavigationLink(value: best.id) {
                        HStack {
                            Text(kind.label).foregroundStyle(.secondary).frame(width: 80, alignment: .leading)
                            Text(best.title).fontWeight(.semibold)
                            Spacer()
                            Text(Ranking.score(of: best, among: nights), format: .number.precision(.fractionLength(1)))
                                .monospacedDigit()
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
