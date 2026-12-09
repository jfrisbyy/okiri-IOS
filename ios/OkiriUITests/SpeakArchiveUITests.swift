import Foundation
import XCTest

final class SpeakArchiveUITests: XCTestCase {
    @MainActor
    func testPrivateJournalReopensPlaysAndStaysDeletedAfterRelaunch() throws {
        continueAfterFailure = false
        let app = XCUIApplication()
        let archive = UUID().uuidString
        app.launchArguments = ["-test-speak-archive", archive, "-seed-speak-archive"]
        app.launch()
        openArchive(in: app)
        let journal = app.buttons["speak-archive-entry"].firstMatch
        XCTAssertTrue(journal.waitForExistence(timeout: 10))
        XCTAssertTrue(journal.label.contains("Recap pending") || app.staticTexts["Recap pending"].exists)
        app.terminate()

        app.launchArguments = ["-test-speak-archive", archive]
        app.launch()
        openArchive(in: app)
        XCTAssertTrue(journal.waitForExistence(timeout: 10))
        journal.tap()

        XCTAssertTrue(app.staticTexts["Your full recap is pending."].waitForExistence(timeout: 10))
        let transcript = app.staticTexts["speak-archive-transcript"]
        XCTAssertTrue(transcript.exists)
        XCTAssertEqual(transcript.label, "Bonjour ceci est un journal de test privé")

        let play = app.buttons["Play recording"]
        XCTAssertTrue(play.isHittable)
        play.tap()
        let stop = app.buttons["Stop playback"]
        XCTAssertTrue(stop.waitForExistence(timeout: 3))
        stop.tap()
        XCTAssertTrue(play.waitForExistence(timeout: 3))

        let back = app.navigationBars.buttons["Your voice"].firstMatch
        XCTAssertTrue(back.isHittable)
        back.tap()
        XCTAssertTrue(journal.waitForExistence(timeout: 10))
        journal.swipeLeft()
        app.buttons["Delete"].tap()
        XCTAssertTrue(app.staticTexts["speak-archive-empty"].waitForExistence(timeout: 10))
        app.terminate()

        app.launchArguments = ["-test-speak-archive", archive, "-retry-deleted-journal-analysis"]
        app.launch()
        openArchive(in: app)
        XCTAssertTrue(app.staticTexts["speak-archive-empty"].waitForExistence(timeout: 10))
        XCTAssertFalse(journal.exists)
    }

    @MainActor
    private func openArchive(in app: XCUIApplication) {
        XCTAssertTrue(app.navigationBars["My learning"].waitForExistence(timeout: 15), app.debugDescription)
        let button = app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", "Your voice")).firstMatch
        for _ in 0..<8 where !button.isHittable {
            app.scrollViews.firstMatch.swipeUp()
        }
        XCTAssertTrue(button.isHittable, app.debugDescription)
        button.tap()
        XCTAssertTrue(app.navigationBars["Your voice"].waitForExistence(timeout: 10))
    }
}
