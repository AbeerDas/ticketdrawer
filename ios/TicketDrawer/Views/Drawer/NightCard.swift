import SwiftUI

/// One night as a ticket stub, its first photo behind the name, venue and date, with the score on the tear-off end.
struct NightCard: View {
    let night: Night
    let score: Double

    var body: some View {
        Color.clear
            .aspectRatio(3, contentMode: .fit)
            .background { NightCover(night: night) }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(night.title.uppercased()).font(.poster(22)).lineLimit(1)
                    Text("\(night.venue), \(night.city) (\(night.date.dayMonthYear))").font(.caption).opacity(0.85).lineLimit(1)
                }
                .foregroundStyle(.white)
                .padding(.leading, 14).padding(.bottom, 12).padding(.trailing, TicketStub.stubWidth + 8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(LinearGradient(colors: [.clear, .black.opacity(0.75)], startPoint: .top, endPoint: .bottom))
            }
            .overlay(alignment: .trailing) {
                Text(score, format: .number.precision(.fractionLength(1)))
                    .font(.poster(22)).monospacedDigit()
                    .foregroundStyle(.white)
                    .frame(width: TicketStub.stubWidth)
                    .frame(maxHeight: .infinity)
                    .background(.black.opacity(0.15))
            }
            .overlay { TicketStub.Perforation().stroke(.white.opacity(0.25), style: StrokeStyle(lineWidth: 1, dash: [2, 4])) }
            .clipShape(TicketStub())
            .contentShape(TicketStub())
            .accessibilityElement(children: .combine)
    }
}

/// A rounded card with two half-circle bites where the stub tears off, like a real ticket.
struct TicketStub: Shape {
    static let stubWidth: CGFloat = 64
    static let biteRadius: CGFloat = 4

    nonisolated func path(in rect: CGRect) -> Path {
        let tearX = rect.maxX - Self.stubWidth
        let bite = CGSize(width: Self.biteRadius * 2, height: Self.biteRadius * 2)
        var bites = Path()
        bites.addEllipse(in: CGRect(origin: CGPoint(x: tearX - Self.biteRadius, y: rect.minY - Self.biteRadius), size: bite))
        bites.addEllipse(in: CGRect(origin: CGPoint(x: tearX - Self.biteRadius, y: rect.maxY - Self.biteRadius), size: bite))
        return Path(roundedRect: rect, cornerRadius: 12).subtracting(bites)
    }

    /// The dashed tear line between the two bites.
    struct Perforation: Shape {
        nonisolated func path(in rect: CGRect) -> Path {
            let tearX = rect.maxX - TicketStub.stubWidth
            var path = Path()
            path.move(to: CGPoint(x: tearX, y: rect.minY + TicketStub.biteRadius + 3))
            path.addLine(to: CGPoint(x: tearX, y: rect.maxY - TicketStub.biteRadius - 3))
            return path
        }
    }
}

/// A night's first photo, or a poster in its kind's colours when it has none.
struct NightCover: View {
    let night: Night

    var body: some View {
        if let name = night.photoFileNames.first, let image = MediaStore.image(named: name) {
            Image(uiImage: image).resizable().scaledToFill()
        } else {
            RadialGradient(colors: night.kind.posterColors, center: .topLeading, startRadius: 0, endRadius: 320)
        }
    }
}
