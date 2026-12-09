import XCTest

final class NativeClipPlayerUITests: XCTestCase {
    @MainActor
    func testLocalClipWindowCaptionAndPause() {
        let app = XCUIApplication()
        app.launchArguments = ["-test-watch-catalogue", "-okiri-native-media-fixture"]
        app.launch()

        let fixtures = app.buttons["native-playback-fixture"]
        XCTAssertTrue(fixtures.waitForExistence(timeout: 10), app.debugDescription)
        fixtures.tap()
        app.buttons["Landscape test clip"].tap()

        let play = app.buttons["native-clip-play"]
        XCTAssertTrue(play.waitForExistence(timeout: 10), app.debugDescription)
        XCTAssertEqual(play.label, "Play")
        XCTAssertTrue(app.staticTexts["Local playback fixture"].exists)

        let transcript = app.buttons["Transcript"]
        XCTAssertTrue(transcript.waitForExistence(timeout: 5), app.debugDescription)
        transcript.tap()
        let line = app.buttons.containing(.staticText, identifier: "Le bateau avance.").firstMatch
        XCTAssertTrue(line.waitForExistence(timeout: 5), app.debugDescription)
        line.tap()
        XCTAssertEqual(play.label, "Play")
        let firstToken = app.buttons["bateau"].firstMatch
        XCTAssertTrue(firstToken.waitForExistence(timeout: 5), app.debugDescription)
        firstToken.tap()
        XCTAssertTrue(app.staticTexts["Boat"].waitForExistence(timeout: 5), app.debugDescription)
        app.buttons["Close"].firstMatch.tap()

        play.tap()
        XCTAssertEqual(play.label, "Pause")
        play.tap()
        XCTAssertEqual(play.label, "Play")
        app.buttons["Close"].tap()
        XCTAssertTrue(fixtures.waitForExistence(timeout: 5))
    }
}
