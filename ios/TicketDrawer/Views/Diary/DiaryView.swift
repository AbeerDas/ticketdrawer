import SwiftData
import SwiftUI

/// Every night logged, as short photo strips so several fit on screen. Flips between newest first and best first.
struct DiaryView: View {
    @Query(sort: \Night.date, order: .reverse) private var nights: [Night]
    @State private var order = Order.byDate
    @State private var kindFilter: EventKind?

    enum Order: String, CaseIterable, Identifiable {
        case byDate = "By date"
        case byRank = "By rank"
        var id: String { rawValue }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    controls
                    ForEach(sections, id: \.title) { section in
                        Text(section.title.uppercased())
                            .font(.system(size: 11, design: .monospaced)).tracking(1)
                            .foregroundStyle(.secondary)
                            .padding(.top, 8)
                        ForEach(section.nights) { night in
                            NavigationLink(value: night.id) {
                                NightCard(night: night, score: Ranking.score(of: night, among: nights))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    if visibleNights.isEmpty {
                        ContentUnavailableView("No nights yet", systemImage: "ticket", description: Text("Tap Log to add the last show you went to."))
                    }
                }
                .padding(.horizontal)
            }
            .navigationTitle("Diary")
            .navigationDestination(for: UUID.self) { id in
                if let night = nights.first(where: { $0.id == id }) {
                    NightDetailView(night: night)
                }
            }
        }
    }

    private var controls: some View {
        VStack(alignment: .leading, spacing: 10) {
            Picker("Order", selection: $order) {
                ForEach(Order.allCases) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    KindChip(label: "All", isSelected: kindFilter == nil) { kindFilter = nil }
                    ForEach(EventKind.allCases) { kind in
                        KindChip(label: kind.label, isSelected: kindFilter == kind) { kindFilter = kind }
                    }
                }
            }
        }
    }

    private var visibleNights: [Night] {
        nights.filter { kindFilter == nil || $0.kind == kindFilter }
    }

    /// By date groups nights under their month. By rank is one list, best score first.
    private var sections: [(title: String, nights: [Night])] {
        switch order {
        case .byDate:
            let months = Dictionary(grouping: visibleNights) { $0.date.formatted(.dateTime.month(.wide).year()) }
            return months.map { (title: $0.key, nights: $0.value) }
                .sorted { ($0.nights.first?.date ?? .distantPast) > ($1.nights.first?.date ?? .distantPast) }
        case .byRank:
            let ranked = visibleNights.sorted {
                let left = Ranking.score(of: $0, among: nights), right = Ranking.score(of: $1, among: nights)
                return left == right ? $0.date > $1.date : left > right
            }
            return ranked.isEmpty ? [] : [(title: kindFilter.map { "Your \($0.plural), best first" } ?? "Best first", nights: ranked)]
        }
    }
}

struct KindChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14).padding(.vertical, 7)
                .background(isSelected ? Color.ink : Color(.secondarySystemFill), in: Capsule())
                .foregroundStyle(isSelected ? Color.white : Color.primary)
        }
        .buttonStyle(.plain)
    }
}
