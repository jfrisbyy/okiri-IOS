import Foundation
import XCTest

final class TalkReplayUITests: XCTestCase {
    @MainActor
    func testFeedTalkDeclineAndPickUpUseDifferentPaths() {
        let app = XCUIApplication()
        app.launchArguments = ["-test-talk-replay", "-test-talk-feed"]
        app.launch()

        let decline = app.buttons["feed-talk-decline"]
        XCTAssertTrue(decline.waitForExistence(timeout: 10))
        decline.tap()
        XCTAssertTrue(app.staticTexts["Call declined"].exists)
        XCTAssertFalse(app.buttons["Speak your reply"].exists)
        app.terminate()

        app.launch()
        let pickUp = app.buttons["feed-talk-pick-up"]
        XCTAssertTrue(pickUp.waitForExistence(timeout: 10))
        pickUp.tap()
        // The call runs inside the post: it ends there and the post says what was kept.
        XCTAssertTrue(app.descendants(matching: .any)["feed-talk-live"].waitForExistence(timeout: 10))
        talkMic(in: app).tap()
        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        app.buttons["feed-talk-end"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["feed-talk-saved"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Speak your reply"].exists)
    }

    @MainActor
    func testTalkReplayFromLearnCommitsOneFrenchTurn() {
        let app = openTalkReplay()
        talkMic(in: app).tap()

        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        XCTAssertEqual(app.staticTexts.matching(identifier: "Je voudrais un café.").count, 1)
        app.buttons["End call and see recap"].tap()
        XCTAssertFalse(app.buttons["Speak your reply"].exists)
    }

    @MainActor
    func testTalkReplayDeniedMicrophoneKeepsTypedReplyAvailable() {
        let app = openTalkReplay(arguments: ["-test-talk-deny-mic"])
        talkMic(in: app).tap()
        let permission = app.alerts["Microphone access is off"]
        XCTAssertTrue(permission.waitForExistence(timeout: 10))
        permission.buttons["Not now"].tap()

        let reply = app.descendants(matching: .any)["Your reply in French"].firstMatch
        XCTAssertTrue(reply.waitForExistence(timeout: 10))
        reply.tap()
        reply.typeText("Bonjour")
        app.buttons["Send reply"].tap()
        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        XCTAssertEqual(app.staticTexts.matching(identifier: "Bonjour").count, 1)
    }

    @MainActor
    func testTalkReplayOfflineProviderKeepsTypedReplyAvailable() {
        let app = openTalkReplay(arguments: ["-test-talk-provider-unreachable"])
        let reconnect = app.buttons["Reconnect live audio"]
        XCTAssertTrue(reconnect.waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Speak your reply"].exists)

        let reply = app.descendants(matching: .any)["Your reply in French"].firstMatch
        XCTAssertTrue(reply.waitForExistence(timeout: 10))
        reply.tap()
        reply.typeText("Bonjour")
        app.buttons["Send reply"].tap()
        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        XCTAssertEqual(app.staticTexts.matching(identifier: "Bonjour").count, 1)
    }

    @MainActor
    func testTalkReplayBackgroundClearsCaptureAndCanReconnect() {
        continueAfterFailure = false
        let app = openTalkReplay(arguments: ["-test-talk-manual-capture"])
        talkMic(in: app).tap()
        XCTAssertTrue(app.buttons["Stop recording"].waitForExistence(timeout: 10))

        XCUIDevice.shared.press(.home)
        XCTAssertTrue(app.wait(for: .runningBackground, timeout: 10) || app.state == .runningBackgroundSuspended)
        app.activate()
        let reconnect = app.buttons["Reconnect live audio"]
        XCTAssertTrue(reconnect.waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Stop recording"].exists)
        XCTAssertFalse(app.staticTexts["Je voudrais un café."].exists)

        reconnect.tap()
        talkMic(in: app).tap()
        XCTAssertTrue(app.buttons["Stop recording"].waitForExistence(timeout: 10))
        app.buttons["Stop recording"].tap()
        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
    }

    @MainActor
    func testTalkReplayLanguageSwitchClosesFrenchCapture() {
        let app = openTalkReplay(arguments: ["-test-talk-switch-language"])
        talkMic(in: app).tap()

        XCTAssertTrue(app.staticTexts["These Talk scenarios are available in French."].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Speak your reply"].exists)
        XCTAssertFalse(app.buttons["Stop recording"].exists)
        XCTAssertFalse(app.staticTexts["Je voudrais un café."].exists)
        XCTAssertTrue(app.buttons["At a Café, locked"].exists)
    }

    @MainActor
    func testTalkReplayReconnectKeepsDraftAndRejectsOldCapture() {
        continueAfterFailure = false
        let app = openTalkReplay(arguments: ["-test-talk-reconnect"])
        let draft = expireCafeReplayWithDraft(app)
        app.buttons["Reconnect live audio"].tap()
        XCTAssertTrue(app.buttons["Type your reply"].waitForExistence(timeout: 10))
        XCTAssertEqual(draft.value as? String, "Merci")

        // The replacement receives both a retired final and a replay of the
        // acknowledged first final before it captures the new turn.
        talkMic(in: app).tap()
        let merged = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "value CONTAINS %@", "un café"), object: draft
        )
        XCTAssertEqual(XCTWaiter.wait(for: [merged], timeout: 10), .completed)
        XCTAssertEqual(draft.value as? String, "Merci Je voudrais un café.")
        XCTAssertTrue(app.buttons["Type your reply"].exists)

        // Check the full transcript in the recap. The chat viewport can collapse
        // while the multiline draft has the keyboard.
        app.buttons["End call and see recap"].tap()
        XCTAssertTrue(app.staticTexts["Conversation recap"].waitForExistence(timeout: 10))
        let accepted = app.staticTexts.matching(identifier: "Je voudrais un café.")
        for _ in 0..<3 where !accepted.firstMatch.isHittable { app.swipeUp() }
        XCTAssertEqual(accepted.count, 1)
        XCTAssertFalse(app.staticTexts["Merci Je voudrais un café."].exists)
    }

    @MainActor
    func testTalkReplayTypedFallbackSendsWithinOriginalScope() {
        let app = openTalkReplay(arguments: ["-test-talk-reconnect"])
        _ = expireCafeReplayWithDraft(app)
        let send = app.buttons["Send reply"]
        XCTAssertTrue(send.isEnabled)
        send.tap()
        XCTAssertTrue(app.staticTexts["Merci"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.buttons["Reconnect live audio"].exists)
    }

    @MainActor
    func testTalkReplayAccountChangeStopsReconnect() {
        continueAfterFailure = false
        let app = openTalkReplay(arguments: ["-test-talk-reconnect", "-test-talk-reconnect-scope-loss"])
        _ = expireCafeReplayWithDraft(app)
        app.buttons["Reconnect live audio"].tap()
        XCTAssertTrue(app.buttons["At a Café, start call"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Reconnect live audio"].exists)
        XCTAssertFalse(app.buttons["End call and see recap"].exists)
    }

    @MainActor
    private func openTalkReplay(arguments: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-test-talk-replay"] + arguments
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
        return app
    }

    @MainActor
    private func talkMic(in app: XCUIApplication) -> XCUIElement {
        let mic = app.buttons["Speak your reply"]
        XCTAssertTrue(mic.waitForExistence(timeout: 10))
        let ready = XCTNSPredicateExpectation(predicate: NSPredicate(format: "enabled == true"), object: mic)
        XCTAssertEqual(XCTWaiter.wait(for: [ready], timeout: 10), .completed)
        return mic
    }

    @MainActor
    private func expireCafeReplayWithDraft(_ app: XCUIApplication) -> XCUIElement {
        talkMic(in: app).tap()
        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        XCTAssertEqual(app.staticTexts.matching(identifier: "Je voudrais un café.").count, 1)
        let draft = app.descendants(matching: .any)["Your reply in French"].firstMatch
        XCTAssertTrue(draft.waitForExistence(timeout: 10))
        draft.tap()
        draft.typeText("Merci")
        talkMic(in: app).tap()
        XCTAssertTrue(app.buttons["Reconnect live audio"].waitForExistence(timeout: 10))
        XCTAssertEqual(draft.value as? String, "Merci")
        return draft
    }
}
