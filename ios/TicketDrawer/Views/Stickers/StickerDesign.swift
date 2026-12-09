import SwiftUI

/// The drawn stickers that stand in for real sticker PNGs until artist sets are uploaded.
/// Every night gets three that carry its name and two house stickers for its kind. A night with
/// photos also gets a taped print of its first photo, offered first.
enum StickerDesign: String, Codable, CaseIterable, Identifiable {
    case photo, badge, ribbon, stamp, ticket, pick, wristband, sun, mic, haha, masks

    var id: String { rawValue }

    static func set(for kind: EventKind, hasPhoto: Bool) -> [StickerDesign] {
        let house: [StickerDesign] = switch kind {
        case .concert: [.pick, .ticket]
        case .festival: [.wristband, .sun]
        case .comedy: [.mic, .haha]
        case .theatre: [.masks, .ticket]
        }
        return (hasPhoto ? [.photo] : []) + [.badge, .ribbon, .stamp] + house
    }

    /// Width over height of the drawing.
    var aspectRatio: CGFloat {
        switch self {
        case .photo: 120 / 146
        case .badge, .sun: 1
        case .ribbon: 200 / 70
        case .stamp: 170 / 92
        case .ticket: 2
        case .pick: 100 / 110
        case .wristband: 210 / 64
        case .mic: 80 / 130
        case .haha: 140 / 104
        case .masks: 150 / 112
        }
    }
}

enum StickerInk {
    static let colors: [UInt32] = [0xDE4428, 0x2D5BD7, 0x1E7F55, 0xB0308F, 0xC98A12, 0x181B31]

    /// The same event name always gets the same colour, so a sticker keeps its look when it's swapped or redrawn.
    static func color(for title: String) -> Color {
        var hash: UInt32 = 0
        for scalar in title.unicodeScalars { hash = hash &* 31 &+ scalar.value }
        return Color(hex: colors[Int(hash % UInt32(colors.count))])
    }
}
