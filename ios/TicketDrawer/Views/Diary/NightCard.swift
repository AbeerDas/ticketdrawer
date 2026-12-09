import SwiftUI

/// A short strip for one night, its first photo behind the name, date, venue and score.
struct NightCard: View {
    let night: Night
    let score: Double

    var body: some View {
        Color.clear
            .aspectRatio(3, contentMode: .fit)
            .background { NightCover(night: night) }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 6) {
                        Chip(text: night.kind.label)
                        Chip(text: night.date.dayMonthYear)
                    }
                    Text(night.title.uppercased()).font(.poster(22)).lineLimit(1)
                    Text("\(night.venue), \(night.city)").font(.caption).opacity(0.85).lineLimit(1)
                }
                .foregroundStyle(.white)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(LinearGradient(colors: [.clear, .black.opacity(0.8)], startPoint: .top, endPoint: .bottom))
            }
            .overlay(alignment: .topTrailing) {
                Text(score, format: .number.precision(.fractionLength(1)))
                    .font(.poster(18)).monospacedDigit()
                    .padding(.horizontal, 7).padding(.vertical, 4)
                    .background(.black.opacity(0.6), in: RoundedRectangle(cornerRadius: 8))
                    .foregroundStyle(.white)
                    .padding(8)
            }
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .accessibilityElement(children: .combine)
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

struct Chip: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.system(size: 10, design: .monospaced)).tracking(0.6)
            .padding(.horizontal, 6).padding(.vertical, 1)
            .background(.white.opacity(0.2), in: RoundedRectangle(cornerRadius: 4))
    }
}
