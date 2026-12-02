import XCTest

@MainActor
final class NavigationTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() async throws {
        await MainActor.run {
            continueAfterFailure = false
            app = XCUIApplication()
            app.launch()
            XCTAssertTrue(app.buttons["Play"].waitForExistence(timeout: 10))
        }
    }

    func testInstructionsOpenAndDismissWithoutStartingGame() {
        app.buttons["How To Play"].tap()
        XCTAssertTrue(app.buttons["Got it!"].waitForExistence(timeout: 5))
        app.buttons["Got it!"].tap()
        XCTAssertTrue(app.buttons["Play"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Play"].isHittable)
        app.buttons["How To Play"].tap()
        XCTAssertTrue(app.buttons["Got it!"].waitForExistence(timeout: 5))
    }

    func testThemeIsRequiredAndSettingsCanReturnToThemes() {
        openThemes()
        app.buttons["Confirm"].tap()
        XCTAssertTrue(app.alerts["You did not select a theme"].waitForExistence(timeout: 3))
        app.alerts.buttons["OK"].tap()
        app.buttons["Places"].tap()
        app.buttons["Confirm"].tap()
        XCTAssertTrue(app.staticTexts["Game Settings"].waitForExistence(timeout: 5))
        goBack()
        XCTAssertTrue(app.staticTexts["Themes"].waitForExistence(timeout: 5))
        app.buttons["Random"].tap()
        app.buttons["Confirm"].tap()
        XCTAssertTrue(app.staticTexts["Game Settings"].waitForExistence(timeout: 5))
    }

    func testPlayerLimitsAndDeletion() {
        openSettings()
        openPlayers()
        let count = app.staticTexts["players.count"]
        XCTAssertEqual(count.label, "3")
        let firstCell = app.cells.allElementsBoundByIndex.first(where: { $0.isHittable })
        XCTAssertNotNil(firstCell)
        firstCell?.swipeLeft()
        // Assert the observable rule: swiping cannot remove the third player.
        if app.buttons["Delete"].waitForExistence(timeout: 1) {
            app.buttons["Delete"].tap()
        }
        XCTAssertEqual(count.label, "3")
        for _ in 0..<7 { app.buttons["players.add"].tap() }
        XCTAssertEqual(count.label, "10")
        app.buttons["players.add"].tap()
        XCTAssertTrue(app.alerts["Maximum of 10 players reached"].waitForExistence(timeout: 3))
        app.alerts.buttons["OK"].tap()
        XCTAssertEqual(count.label, "10")
        let deletableCell = app.cells.allElementsBoundByIndex.first(where: { $0.isHittable })
        XCTAssertNotNil(deletableCell)
        deletableCell?.swipeLeft()
        app.buttons["Delete"].tap()
        XCTAssertEqual(count.label, "9")
        goBack()
        XCTAssertTrue(app.buttons["Discover the word"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Discover the word"].isEnabled)
    }

    func testHintIsNotShownWhenDisabled() {
        openSettings()
        app.buttons["Discover the word"].tap()
        XCTAssertTrue(app.buttons["Start the game"].waitForExistence(timeout: 5))
        revealPlayers(expectHint: false)
    }

    func testFullRoundRestartFinishAndNewMatch() {
        openSettings()
        app.switches["settings.hint"].tap()
        app.buttons["Discover the word"].tap()
        XCTAssertTrue(app.buttons["Start the game"].waitForExistence(timeout: 5))
        app.buttons["Start the game"].tap()
        XCTAssertTrue(app.alerts["Not all players saw the word"].waitForExistence(timeout: 3))
        app.alerts.buttons["OK"].tap()
        revealPlayers(expectHint: true)
        startDiscussion()
        app.buttons["Play again"].tap()
        app.alerts.buttons["Cancel"].tap()
        XCTAssertTrue(app.staticTexts["Discussion phase"].exists)
        app.buttons["Play again"].tap()
        app.alerts.buttons["Restart"].tap()
        XCTAssertTrue(app.buttons["Start the game"].waitForExistence(timeout: 5))
        revealPlayers(expectHint: true)
        startDiscussion()
        app.buttons["Finished the game"].tap()
        app.alerts.buttons["Cancel"].tap()
        XCTAssertTrue(app.staticTexts["Discussion phase"].exists)
        app.buttons["Finished the game"].tap()
        app.alerts.buttons["Finish"].tap()
        XCTAssertTrue(app.buttons["Play"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Play"].isHittable)
        openSettings(theme: "Random")
        app.buttons["Discover the word"].tap()
        XCTAssertTrue(app.buttons["Start the game"].waitForExistence(timeout: 5))
    }

    private func openThemes() {
        app.buttons["Play"].tap()
        XCTAssertTrue(app.staticTexts["Themes"].waitForExistence(timeout: 5))
    }

    private func openSettings(theme: String = "Places") {
        openThemes()
        app.buttons[theme].tap()
        app.buttons["Confirm"].tap()
        XCTAssertTrue(app.staticTexts["Game Settings"].waitForExistence(timeout: 5))
    }

    private func openPlayers() {
        app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Players")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Swipe left to delete"].waitForExistence(timeout: 5))
    }

    private func goBack() {
        app.navigationBars.buttons.element(boundBy: 0).tap()
    }

    private func startDiscussion() {
        app.buttons["Start the game"].tap()
        XCTAssertTrue(app.staticTexts["Discussion phase"].waitForExistence(timeout: 5))
    }

    private func revealPlayers(expectHint: Bool) {
        var impostorsSeen = 0
        for index in 1...3 {
            let player = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Player \(index)")).firstMatch
            XCTAssertTrue(player.waitForExistence(timeout: 3))
            XCTAssertTrue(player.isEnabled)
            player.tap()
            XCTAssertTrue(app.buttons["OK"].waitForExistence(timeout: 3))
            if app.staticTexts["Impostor"].exists {
                impostorsSeen += 1
                XCTAssertEqual(app.staticTexts["Hint: Places"].exists, expectHint)
            }
            app.buttons["OK"].tap()
            XCTAssertFalse(player.isEnabled)
        }
        XCTAssertEqual(impostorsSeen, 1)
    }
}
