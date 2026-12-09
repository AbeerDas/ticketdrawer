import SwiftUI

extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255
        )
    }

    static let paper = Color(hex: 0xF3EADB)
    static let ink = Color(hex: 0x181B31)
    /// Light grey fields and chips on a white screen, near-black and dark grey at night, like Apple's Photos.
    static let field = Color(.secondarySystemBackground)
}

extension Font {
    /// The tall condensed type used for event names, like a gig poster.
    static func poster(_ size: CGFloat) -> Font { .system(size: size, weight: .heavy).width(.condensed) }
}

extension EventKind {
    /// The two colours of the poster a night shows when it has no photos yet.
    var posterColors: [Color] {
        switch self {
        case .concert: [Color(hex: 0xDE4428), Color(hex: 0x2A0D18)]
        case .festival: [Color(hex: 0xE0A21B), Color(hex: 0x2B1A05)]
        case .comedy: [Color(hex: 0x2D5BD7), Color(hex: 0x0B1433)]
        case .theatre: [Color(hex: 0xB0308F), Color(hex: 0x24071D)]
        }
    }
}

extension RankingBand {
    var color: Color {
        switch self {
        case .loved: Color(hex: 0x1E7F55)
        case .fine: Color(hex: 0xC98A12)
        case .didntLove: Color(hex: 0xC2304A)
        }
    }
}

extension Date {
    var dayMonthYear: String { formatted(.dateTime.month(.abbreviated).day().year()) }
}
