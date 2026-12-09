import Foundation
import Testing
@testable import TicketDrawer

@MainActor
struct NightTests {
    private func night(photos: [String], banner: String?) -> Night {
        Night(kind: .concert, title: "Velvet Static", venue: "Brooklyn Steel", city: "Brooklyn", date: .now, band: .loved,
              photoFileNames: photos, bannerFileName: banner)
    }

    @Test func aChosenBannerShowsBehindTheTicket() {
        #expect(night(photos: ["crowd.jpg", "stage.jpg"], banner: "poster.jpg").coverFileName == "poster.jpg")
    }

    @Test func withoutABannerTheFirstPhotoShows() {
        #expect(night(photos: ["crowd.jpg", "stage.jpg"], banner: nil).coverFileName == "crowd.jpg")
    }

    @Test func withNeitherThereIsNoPicture() {
        #expect(night(photos: [], banner: nil).coverFileName == nil)
    }
}
