import XCTest

final class SpeakJournalUITests: XCTestCase {
    @MainActor
    func testLiveHintFromFeedAndLearnWhileSpeaking() {
        continueAfterFailure = false
        let app = XCUIApplication()
        for entry in ["feed", "learn"] {
            app.launchArguments = ["-test-speak-journal", entry]
            app.launch()
            if entry == "feed" {
                // The round runs inside the post: the prompt and the disclosure are on the card, its
                // button starts the recording there, and nothing opens over the feed.
                let start = app.buttons["feed-open-speak"]
                XCTAssertTrue(start.waitForExistence(timeout: 10))
                XCTAssertTrue(app.staticTexts["Décris ta routine matinale en détail."].exists)
                XCTAssertTrue(app.staticTexts["speak-journal-disclosure"].exists)
                let saveAudio = app.switches["speak-journal-save-audio"].firstMatch
                XCTAssertTrue(saveAudio.waitForExistence(timeout: 5))
                XCTAssertEqual(saveAudio.value as? String, "0", "Saving a recording requires an explicit choice")
                start.tap()
                XCTAssertTrue(app.staticTexts["feed-speak-recording"].waitForExistence(timeout: 5))

                let hint = app.staticTexts["speak-journal-hint"]
                XCTAssertTrue(hint.waitForExistence(timeout: 10))
                XCTAssertEqual(hint.label, "à la quincaillerie")
                app.buttons["feed-speak-stop"].tap()

                let transcript = app.staticTexts["feed-speak-result"]
                XCTAssertTrue(transcript.waitForExistence(timeout: 10))
                XCTAssertEqual(transcript.label, "Hier je suis allé au hardware store pour réparer. Ensuite je rentre.")
            } else {
                let speak = app.buttons["learn-module-speak"]
                for _ in 0..<8 where !speak.isHittable { app.scrollViews.firstMatch.swipeUp() }
                XCTAssertTrue(speak.isHittable, app.debugDescription)
                speak.tap()

                let mic = app.buttons["speak-journal-mic"]
                XCTAssertTrue(mic.waitForExistence(timeout: 5))
                XCTAssertEqual(mic.label, "Start Free Speech")
                XCTAssertTrue(app.staticTexts["speak-journal-disclosure"].exists)
                let saveAudio = app.switches["speak-journal-save-audio"].firstMatch
                XCTAssertTrue(saveAudio.waitForExistence(timeout: 5))
                XCTAssertEqual(saveAudio.value as? String, "0", "Saving a recording requires an explicit choice")
                let extended = app.buttons["speak-duration-10"]
                XCTAssertTrue(extended.waitForExistence(timeout: 5))
                extended.tap()
                XCTAssertTrue(extended.isSelected)
                XCTAssertEqual(saveAudio.value as? String, "0")
                mic.tap()
                XCTAssertTrue(app.staticTexts["speak-journal-long-timer"].waitForExistence(timeout: 5))

                let hint = app.staticTexts["speak-journal-hint"]
                XCTAssertTrue(hint.waitForExistence(timeout: 10))
                XCTAssertEqual(hint.label, "à la quincaillerie")
                XCTAssertTrue(mic.label.hasPrefix("Listening"))
                mic.tap()

                let transcript = app.staticTexts["speak-journal-transcript"]
                XCTAssertTrue(transcript.waitForExistence(timeout: 10))
                XCTAssertEqual(transcript.label, "Hier je suis allé au hardware store pour réparer. Ensuite je rentre.")
            }
            app.terminate()
        }
    }
}
