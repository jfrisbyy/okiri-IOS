import XCTest

final class TalkRecognitionFallbackUITests: XCTestCase {
    @MainActor
    func testUnavailableRecognitionKeepsTypedConversationAvailable() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["-test-talk-replay", "-test-talk-recognition-unavailable"]
        app.launch()

        let talk = app.buttons["Talk, A live conversation"].firstMatch
        for _ in 0..<6 {
            if talk.isHittable { break }
            app.swipeUp()
        }
        XCTAssertTrue(talk.isHittable)
        talk.tap()

        let cafe = app.buttons["At a Café, start call"]
        XCTAssertTrue(cafe.waitForExistence(timeout: 10))
        cafe.tap()

        let unavailable = app.staticTexts["Speech recognition isn't included in this build, so you can type your reply."]
        XCTAssertTrue(unavailable.waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Speak your reply"].exists)

        let reply = app.descendants(matching: .any).matching(identifier: "Your reply in French").firstMatch
        XCTAssertTrue(reply.exists)
        reply.tap()
        reply.typeText("Un cafe, merci.")
        app.buttons["Send reply"].tap()

        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        XCTAssertEqual(app.staticTexts.matching(identifier: "Un cafe, merci.").count, 1)
    }
}
