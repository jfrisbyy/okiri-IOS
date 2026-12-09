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
        let playable = XCTNSPredicateExpectation(predicate: NSPredicate(format: "enabled == true"), object: play)
        XCTAssertEqual(XCTWaiter.wait(for: [playable], timeout: 10), .completed)
        XCTAssertEqual(play.label, "Play")
        XCTAssertTrue(app.staticTexts["Local playback fixture"].exists)

        let transcript = app.buttons["Transcript"]
        XCTAssertTrue(transcript.waitForExistence(timeout: 5), app.debugDescription)
        transcript.tap()
        let line = app.buttons["native-transcript-sail"]
        XCTAssertTrue(line.waitForExistence(timeout: 5), app.debugDescription)
        line.tap()
        XCTAssertEqual(play.label, "Play")
        let firstToken = app.buttons["bateau"].firstMatch
        XCTAssertTrue(firstToken.waitForExistence(timeout: 5), app.debugDescription)
        let snapshot = XCTAttachment(screenshot: app.screenshot())
        snapshot.name = "Native landscape clip with portrait captions — local fixture"
        snapshot.lifetime = .keepAlways
        add(snapshot)

        XCUIDevice.shared.orientation = .landscapeLeft
        defer { XCUIDevice.shared.orientation = .portrait }
        XCTAssertTrue(firstToken.waitForExistence(timeout: 5), app.debugDescription)
        XCTAssertEqual(play.label, "Play")
        let landscape = XCTAttachment(screenshot: app.screenshot())
        landscape.name = "Native clip and active cue in landscape — local fixture"
        landscape.lifetime = .keepAlways
        add(landscape)
        XCUIDevice.shared.orientation = .portrait

        firstToken.tap()
        let meaning = app.staticTexts["Boat"]
        XCTAssertTrue(meaning.waitForExistence(timeout: 5), app.debugDescription)
        let closeCaption = app.buttons["native-caption-close"]
        XCTAssertTrue(closeCaption.waitForExistence(timeout: 5), app.debugDescription)
        XCTAssertTrue(closeCaption.isHittable, app.debugDescription)
        closeCaption.tap()
        XCTAssertTrue(meaning.waitForNonExistence(timeout: 5), app.debugDescription)
        XCTAssertTrue(play.waitForExistence(timeout: 5), app.debugDescription)

        play.tap()
        XCTAssertEqual(play.label, "Pause")
        play.tap()
        XCTAssertEqual(play.label, "Play")
        let closePlayer = app.buttons["native-clip-close"]
        XCTAssertTrue(closePlayer.isHittable, app.debugDescription)
        closePlayer.tap()
        XCTAssertTrue(fixtures.waitForExistence(timeout: 5))
    }
}
