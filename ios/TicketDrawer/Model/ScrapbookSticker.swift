import Foundation
import SwiftData

/// One sticker on the profile's scrapbook page. Every logged night has exactly one.
@Model
final class ScrapbookSticker {
    @Attribute(.unique) var id: UUID
    var nightID: UUID
    var designRaw: String
    /// Centre of the sticker as a fraction of the page's width and height, so the page looks the same on every screen size.
    var x: Double
    var y: Double
    /// Width of the sticker as a fraction of the page's width.
    var scale: Double
    var rotationDegrees: Double
    /// Stacking order on the page. The sticker with the highest number sits on top.
    var layer: Int

    init(
        id: UUID = UUID(), nightID: UUID, design: StickerDesign, x: Double, y: Double, scale: Double,
        rotationDegrees: Double, layer: Int
    ) {
        self.id = id
        self.nightID = nightID
        self.designRaw = design.rawValue
        self.x = x
        self.y = y
        self.scale = scale
        self.rotationDegrees = rotationDegrees
        self.layer = layer
    }

    var design: StickerDesign {
        get { StickerDesign(rawValue: designRaw) ?? .badge }
        set { designRaw = newValue.rawValue }
    }
}
