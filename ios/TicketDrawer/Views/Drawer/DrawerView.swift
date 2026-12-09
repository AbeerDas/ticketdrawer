import SwiftData
import SwiftUI

/// The home screen. Every night logged as a ticket stub, newest first or best first.
struct DrawerView: View {
    @Query(sort: \Night.date, order: .reverse) private var nights: [Night]
    @State private var order = Order.byDate
    @State private var kindFilter: EventKind?

    enum Order: String, CaseIterable, Identifiable {
        case byDate = "Date"
        case byRank = "Rank"
        var id: String { rawValue }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    Wordmark()
                    controls
                    ForEach(orderedNights) { night in
                        NavigationLink(value: night.id) {
                            NightCard(night: night, score: Ranking.score(of: night, among: nights))
                        }
                        .buttonStyle(.plain)
                    }
                    if visibleNights.isEmpty {
                        ContentUnavailableView("The drawer's empty", systemImage: "ticket", description: Text("Tap Log to add the last show you went to."))
                    }
                }
                .padding(.horizontal)
            }
            .background(Color(.systemBackground))
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: UUID.self) { id in
                if let night = nights.first(where: { $0.id == id }) {
                    NightDetailView(night: night)
                }
            }
        }
    }

    private var controls: some View {
        HStack {
            OrderSwitch(order: $order)
            Spacer()
            Menu {
                Picker("Show", selection: $kindFilter) {
                    Text("All tickets").tag(EventKind?.none)
                    ForEach(EventKind.allCases) { kind in
                        Text(kind.plural.capitalized).tag(EventKind?.some(kind))
                    }
                }
            } label: {
                HStack(spacing: 4) {
                    Text(kindFilter.map { $0.plural.capitalized } ?? "All tickets")
                    Image(systemName: "chevron.down").font(.caption2.weight(.bold))
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
            }
        }
    }

    private var visibleNights: [Night] {
        nights.filter { kindFilter == nil || $0.kind == kindFilter }
    }

    private var orderedNights: [Night] {
        switch order {
        case .byDate:
            return visibleNights
        case .byRank:
            return visibleNights.sorted {
                let left = Ranking.score(of: $0, among: nights), right = Ranking.score(of: $1, among: nights)
                return left == right ? $0.date > $1.date : left > right
            }
        }
    }
}

/// The app's name, with a small pull underneath like the handle on a drawer.
private struct Wordmark: View {
    var body: some View {
        VStack(spacing: 3) {
            Text("TICKETDRAWER").font(.poster(26)).tracking(1.5)
            Capsule().fill(.secondary.opacity(0.5)).frame(width: 34, height: 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 4)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("TicketDrawer")
        .accessibilityAddTraits(.isHeader)
    }
}

/// A small two-way switch between newest first and best first.
private struct OrderSwitch: View {
    @Binding var order: DrawerView.Order
    @Namespace private var thumb

    var body: some View {
        HStack(spacing: 0) {
            ForEach(DrawerView.Order.allCases) { option in
                Button {
                    withAnimation(.snappy(duration: 0.2)) { order = option }
                } label: {
                    Text(option.rawValue)
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10).padding(.vertical, 5)
                        .foregroundStyle(order == option ? Color(.systemBackground) : Color.secondary)
                        .background {
                            if order == option {
                                Capsule().fill(Color.primary).matchedGeometryEffect(id: "thumb", in: thumb)
                            }
                        }
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(order == option ? .isSelected : [])
            }
        }
        .padding(2)
        .background(Color(.tertiarySystemFill), in: Capsule())
    }
}
