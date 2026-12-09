import Foundation
import Testing
@testable import TicketDrawer

/// A random number generator that gives the same numbers every run, so placement tests don't flake.
private struct SeededGenerator: RandomNumberGenerator {
    var state: UInt64
    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58_476D_1CE4_E5B9
        value = (value ^ (value >> 27)) &* 0x94D0_49BB_1331_11EB
        return value ^ (value >> 31)
    }
}

@MainActor
struct ScrapbookTests {
    @Test func newStickerGoesAwayFromACrowdedCorner() {
        var generator = SeededGenerator(state: 7)
        let crowd = [(x: 0.2, y: 0.15), (x: 0.3, y: 0.2), (x: 0.25, y: 0.3)]
        let spot = Scrapbook.freeSpot(avoiding: crowd, using: &generator)
        let nearest = crowd.map { hypot($0.x - spot.x, $0.y - spot.y) }.min()!
        #expect(nearest > 0.4)
    }

    @Test func spotStaysInsideThePageMargins() {
        var generator = SeededGenerator(state: 42)
        for _ in 0..<20 {
            let spot = Scrapbook.freeSpot(avoiding: [(x: 0.5, y: 0.5)], using: &generator)
            #expect((0.18...0.82).contains(spot.x))
            #expect((0.12...0.88).contains(spot.y))
        }
    }

    @Test func everyKindUnlocksItsNamedStickersAndTwoHouseOnes() {
        for kind in EventKind.allCases {
            let set = StickerDesign.set(for: kind, hasPhoto: false)
            #expect(set.count == 5)
            #expect(Array(set.prefix(3)) == [.badge, .ribbon, .stamp])
        }
        #expect(StickerDesign.set(for: .comedy, hasPhoto: false).suffix(2) == [.mic, .haha])
    }

    @Test func aNightWithPhotosOffersItsPrintFirst() {
        #expect(StickerDesign.set(for: .concert, hasPhoto: true) == [.photo, .badge, .ribbon, .stamp, .pick, .ticket])
    }

    @Test func sameTitleAlwaysGetsTheSameInk() {
        #expect(StickerInk.color(for: "Velvet Static") == StickerInk.color(for: "Velvet Static"))
    }
}
