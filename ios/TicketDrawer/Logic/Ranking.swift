import Foundation

/// Places a new night in its kind's ranking by asking "which was better" against nights already there.
///
/// The picks only compare the new night with nights in the band the person chose, halving the
/// candidates each time. A band of 8 nights takes at most 4 picks.
struct RankingSearch {
    /// Nights of the chosen band, best first, that the new night is compared against.
    let bandNights: [Night]
    private(set) var low = 0
    private(set) var high: Int

    init(bandNights: [Night]) {
        self.bandNights = bandNights
        self.high = bandNights.count
    }

    /// The night to compare the new one against next, or nil once its place is known.
    var nextOpponent: Night? { isFinished ? nil : bandNights[(low + high) / 2] }

    var isFinished: Bool { low >= high }

    /// Where the new night lands among `bandNights`, once `isFinished`.
    var positionInBand: Int { low }

    mutating func answer(newNightIsBetter: Bool) {
        let middle = (low + high) / 2
        if newNightIsBetter { high = middle } else { low = middle + 1 }
    }

    /// "Too close to call" puts the new night straight after the one it was compared with.
    mutating func callItEven() {
        let middle = (low + high) / 2
        low = middle + 1
        high = low
    }
}

enum Ranking {
    /// Nights of one kind in ranking order, best first.
    static func ordered(_ nights: [Night], kind: EventKind) -> [Night] {
        nights.filter { $0.kind == kind }.sorted { $0.rankPosition < $1.rankPosition }
    }

    /// Nights of one kind and band in ranking order, best first.
    static func bandNights(_ nights: [Night], kind: EventKind, band: RankingBand) -> [Night] {
        ordered(nights, kind: kind).filter { $0.band == band }
    }

    /// Puts `newNight` into its kind's ranking at `positionInBand` within its band, moving the nights below it down one place.
    static func insert(_ newNight: Night, positionInBand: Int, among nights: [Night]) {
        let kindNights = ordered(nights.filter { $0.id != newNight.id }, kind: newNight.kind)
        let inBetterBands = kindNights.filter { $0.band.order < newNight.band.order }.count
        let position = inBetterBands + positionInBand
        for night in kindNights where night.rankPosition >= position {
            night.rankPosition += 1
        }
        newNight.rankPosition = position
    }

    /// Takes a night out of its kind's ranking and closes the gap it leaves.
    static func remove(_ night: Night, among nights: [Night]) {
        for other in ordered(nights, kind: night.kind) where other.id != night.id && other.rankPosition > night.rankPosition {
            other.rankPosition -= 1
        }
    }

    /// Score out of 10. The best night in a band gets the band's top score and the rest step down evenly,
    /// so with 4 loved concerts the scores are 10, 9.2, 8.4 and 7.6.
    static func score(of night: Night, among nights: [Night]) -> Double {
        let band = bandNights(nights, kind: night.kind, band: night.band)
        guard let index = band.firstIndex(where: { $0.id == night.id }) else { return night.band.scoreRange.upperBound }
        let range = night.band.scoreRange
        let step = (range.upperBound - range.lowerBound) / Double(band.count)
        return ((range.upperBound - Double(index) * step) * 10).rounded() / 10
    }
}
