import Foundation
import Testing
@testable import TicketDrawer

@MainActor
struct RankingTests {
    private func concert(_ title: String, _ band: RankingBand, rank: Int) -> Night {
        Night(kind: .concert, title: title, venue: "Venue", city: "City", date: .now, band: band, rankPosition: rank)
    }

    @Test(arguments: [(true, 4, 0), (false, 3, 8)])
    func searchAsksHalfTheBandEachTime(newNightAlwaysBetter: Bool, expectedPicks: Int, expectedPosition: Int) {
        let band = (0..<8).map { concert("Loved \($0)", .loved, rank: $0) }
        var search = RankingSearch(bandNights: band)
        var picks = 0
        while !search.isFinished {
            search.answer(newNightIsBetter: newNightAlwaysBetter)
            picks += 1
        }
        #expect(picks == expectedPicks)
        #expect(search.positionInBand == expectedPosition)
    }

    @Test func searchPlacesBetweenTheNightsItBeatAndLostTo() {
        let band = (0..<5).map { concert("Loved \($0)", .loved, rank: $0) }
        var search = RankingSearch(bandNights: band)
        // The new night loses to the 3rd best and beats the 4th, so it lands 4th.
        while let opponent = search.nextOpponent {
            let opponentIndex = band.firstIndex { $0.id == opponent.id }!
            search.answer(newNightIsBetter: opponentIndex >= 3)
        }
        #expect(search.positionInBand == 3)
    }

    @Test func tooCloseToCallLandsRightAfterTheOpponent() {
        let band = (0..<3).map { concert("Loved \($0)", .loved, rank: $0) }
        var search = RankingSearch(bandNights: band)
        search.callItEven()
        #expect(search.isFinished)
        #expect(search.positionInBand == 2)
    }

    @Test func emptyBandNeedsNoPicks() {
        let search = RankingSearch(bandNights: [])
        #expect(search.isFinished)
        #expect(search.positionInBand == 0)
    }

    @Test func insertKeepsBetterBandsAboveAndShiftsTheRest() {
        let loved = concert("Loved", .loved, rank: 0)
        let fineTop = concert("Fine top", .fine, rank: 1)
        let fineBottom = concert("Fine bottom", .fine, rank: 2)
        let meh = concert("Meh", .didntLove, rank: 3)
        let comedy = Night(kind: .comedy, title: "Comic", venue: "V", city: "C", date: .now, band: .fine, rankPosition: 0)
        let all = [loved, fineTop, fineBottom, meh, comedy]

        let new = concert("New", .fine, rank: 0)
        Ranking.insert(new, positionInBand: 1, among: all)

        #expect(new.rankPosition == 2)
        #expect(loved.rankPosition == 0)
        #expect(fineTop.rankPosition == 1)
        #expect(fineBottom.rankPosition == 3)
        #expect(meh.rankPosition == 4)
        #expect(comedy.rankPosition == 0)
    }

    @Test func removeClosesTheGap() {
        let first = concert("First", .loved, rank: 0)
        let second = concert("Second", .loved, rank: 1)
        let third = concert("Third", .fine, rank: 2)
        Ranking.remove(second, among: [first, second, third])
        #expect(first.rankPosition == 0)
        #expect(third.rankPosition == 1)
    }

    @Test func scoresStepDownEvenlyWithinABand() {
        let loved = (0..<4).map { concert("Loved \($0)", .loved, rank: $0) }
        let meh = concert("Meh", .didntLove, rank: 4)
        let all = loved + [meh]
        #expect(loved.map { Ranking.score(of: $0, among: all) } == [10, 9.2, 8.4, 7.6])
        #expect(Ranking.score(of: meh, among: all) == 3.3)
    }
}
