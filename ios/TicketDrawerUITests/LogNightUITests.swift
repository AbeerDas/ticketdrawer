import XCTest

/// Logs a night start to finish the way a person would, from the Log tab to its sticker on the scrapbook.
final class LogNightUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["-ui-testing"]
        app.launch()
    }

    func testLoggingANightRanksItAndAddsItsSticker() {
        app.tabBars.buttons["Log"].tap()

        type("Pale Harbour", into: app.textFields["Who performed"])
        type("Webster Hall", into: app.textFields["Venue"])
        type("New York", into: app.textFields["City"])
        app.buttons["Next"].tap()

        app.buttons["Setlist 5 out of 5"].tap()
        app.buttons["Crowd 4 out of 5"].tap()
        app.buttons["Next"].tap()

        button(containing: "Loved it").tap()

        // The sample nights hold three loved concerts, Velvet Static, Kite Parade and Morrow, best first.
        // Beating Kite Parade and losing to Velvet Static puts Pale Harbour second of four.
        XCTAssertTrue(button(startingWith: "KITE PARADE").waitForExistence(timeout: 2))
        button(startingWith: "PALE HARBOUR").tap()
        XCTAssertTrue(button(startingWith: "VELVET STATIC").waitForExistence(timeout: 2))
        button(startingWith: "VELVET STATIC").tap()

        XCTAssertTrue(app.staticTexts["You unlocked the Pale Harbour stickers"].waitForExistence(timeout: 2))
        app.buttons["Place it on your scrapbook"].tap()

        XCTAssertTrue(app.staticTexts["Swap the Pale Harbour sticker"].waitForExistence(timeout: 2))

        app.tabBars.buttons["Drawer"].tap()
        app.buttons["Rank"].tap()
        let card = button(containing: "PALE HARBOUR")
        XCTAssertTrue(card.waitForExistence(timeout: 2))
        XCTAssertTrue(card.label.contains("9.2"), "Second of four loved concerts scores 9.2, got \(card.label)")
    }

    func testRankPutsTheBestNightsFirst() {
        // Kite Parade was in October and scores 8.9. Mara Quinn was in August and scores 10.
        let kite = button(startingWith: "KITE PARADE"), mara = button(startingWith: "MARA QUINN")
        XCTAssertTrue(kite.waitForExistence(timeout: 5))
        XCTAssertLessThan(kite.frame.minY, mara.frame.minY, "Newest first should put Kite Parade above Mara Quinn")

        app.buttons["Rank"].tap()
        XCTAssertLessThan(mara.frame.minY, kite.frame.minY, "Best first should put Mara Quinn above Kite Parade")

        app.buttons["Date"].tap()
        XCTAssertLessThan(kite.frame.minY, mara.frame.minY)
    }

    func testFilterShowsOneKindAtATime() {
        XCTAssertTrue(button(startingWith: "VELVET STATIC").waitForExistence(timeout: 5))

        app.buttons["All tickets"].tap()
        app.descendants(matching: .any)["Comedy Shows"].firstMatch.tap()
        XCTAssertTrue(button(startingWith: "MARA QUINN").waitForExistence(timeout: 2))
        XCTAssertFalse(button(startingWith: "VELVET STATIC").exists, "A concert stays hidden while comedy is picked")

        app.descendants(matching: .any)["Comedy Shows"].firstMatch.tap()
        app.buttons["All tickets"].tap()
        XCTAssertTrue(button(startingWith: "VELVET STATIC").waitForExistence(timeout: 2))
    }

    private func type(_ text: String, into field: XCUIElement) {
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText(text)
    }

    private func button(containing text: String) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "label CONTAINS %@", text)).firstMatch
    }

    private func button(startingWith text: String) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", text)).firstMatch
    }
}
