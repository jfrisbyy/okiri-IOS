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
                let prompt = app.buttons["Answer this prompt out loud"]
                XCTAssertTrue(prompt.waitForExistence(timeout: 10))
                prompt.tap()
                XCTAssertTrue(app.staticTexts["Décris ta routine matinale en détail."].waitForExistence(timeout: 5))
            } else {
                let speak = app.buttons["learn-module-speak"]
                for _ in 0..<8 where !speak.isHittable { app.scrollViews.firstMatch.swipeUp() }
                XCTAssertTrue(speak.isHittable, app.debugDescription)
                speak.tap()
            }

            let mic = app.buttons["speak-journal-mic"]
            XCTAssertTrue(mic.waitForExistence(timeout: 5))
            XCTAssertEqual(mic.label, entry == "feed" ? "Start with This Prompt" : "Start Free Speech")
            XCTAssertTrue(app.staticTexts["speak-journal-disclosure"].exists)
            mic.tap()

            let hint = app.staticTexts["speak-journal-hint"]
            XCTAssertTrue(hint.waitForExistence(timeout: 10))
            XCTAssertEqual(hint.label, "à la quincaillerie")
            XCTAssertTrue(mic.label.hasPrefix("Listening"))
            mic.tap()

            let transcript = app.staticTexts["speak-journal-transcript"]
            XCTAssertTrue(transcript.waitForExistence(timeout: 10))
            XCTAssertEqual(transcript.label, "Hier je suis allé au hardware store pour réparer. Ensuite je rentre.")
            app.terminate()
        }
    }
}
