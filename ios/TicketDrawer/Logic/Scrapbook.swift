import Foundation

enum Scrapbook {
    /// Width over height of the scrapbook page.
    static let pageAspectRatio = 3.0 / 4.0
    static let newStickerScale = 0.3
    static let scaleRange = 0.12...0.8

    /// Picks where a new sticker goes by trying 60 random spots and keeping the one farthest from
    /// every sticker already on the page, so the page fills up evenly on its own.
    static func freeSpot(
        avoiding existing: [(x: Double, y: Double)], using generator: inout some RandomNumberGenerator
    ) -> (x: Double, y: Double) {
        var best = (x: 0.5, y: 0.5)
        var bestGap = -1.0
        for _ in 0..<60 {
            let candidate = (x: Double.random(in: 0.18...0.82, using: &generator), y: Double.random(in: 0.12...0.88, using: &generator))
            let gap = existing.map { hypot($0.x - candidate.x, ($0.y - candidate.y) / pageAspectRatio) }.min() ?? 1
            if gap > bestGap {
                bestGap = gap
                best = candidate
            }
        }
        return best
    }
}
