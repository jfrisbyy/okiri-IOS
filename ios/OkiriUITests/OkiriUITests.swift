//
//  OkiriUITests.swift
//  OkiriUITests
//
//  Created by Rork on June 22, 2026.
//

import Foundation
import XCTest

final class OkiriUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it's important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    @MainActor
    func testArticleCanScrollBackToHeadlineFromFooter() throws {
        for fixture in ["short", "long"] {
            let app = XCUIApplication()
            app.launchArguments = ["-test-article-reader", fixture]
            app.launch()
            let reader = app.scrollViews["article-scroll"]
            let headline = app.staticTexts["reader-headline"]
            let footer = app.staticTexts["reader-about"]
            XCTAssertTrue(headline.waitForExistence(timeout: 10))
            let upper = reader.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.25))
            let lower = reader.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.78))
            for _ in 0..<14 {
                if footer.isHittable { break }
                lower.press(forDuration: 0.02, thenDragTo: upper)
            }
            XCTAssertTrue(footer.isHittable, "Footer unreachable in \(fixture) article. \(app.debugDescription)")
            XCTAssertFalse(headline.isHittable)
            for _ in 0..<14 {
                if headline.isHittable { break }
                upper.press(forDuration: 0.02, thenDragTo: lower)
            }
            XCTAssertTrue(headline.isHittable, "Return swipe failed in \(fixture) article. \(app.debugDescription)")
            app.terminate()
        }
    }

    @MainActor
    func testGuestOpensLiveWatchCatalogueAndReturns() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-watch-catalogue"]
        app.launch()
        let firstVideo = app.buttons["watch-catalogue-video"].firstMatch
        XCTAssertTrue(firstVideo.waitForExistence(timeout: 35), app.debugDescription)
        firstVideo.tap()
        let back = app.buttons["Back"].firstMatch
        XCTAssertTrue(back.waitForExistence(timeout: 15), app.debugDescription)
        back.tap()
        XCTAssertTrue(firstVideo.waitForExistence(timeout: 15))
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
        let app = openTalkReplay(arguments: ["-test-talk-reconnect"])
        let draft = expireCafeReplayWithDraft(app)
        app.buttons["Reconnect live audio"].tap()
        XCTAssertTrue(app.buttons["Type your reply"].waitForExistence(timeout: 10))
        XCTAssertEqual(draft.value as? String, "Merci")
        XCTAssertEqual(app.staticTexts.matching(identifier: "Je voudrais un café.").count, 1)

        // The replacement receives both a retired final and a replay of the
        // acknowledged first final before it captures the new turn.
        talkMic(in: app).tap()
        let merged = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "value CONTAINS %@", "un café"), object: draft
        )
        XCTAssertEqual(XCTWaiter.wait(for: [merged], timeout: 10), .completed)
        XCTAssertEqual(draft.value as? String, "Merci Je voudrais un café.")
        XCTAssertTrue(app.buttons["Type your reply"].exists)
        XCTAssertEqual(app.staticTexts.matching(identifier: "Je voudrais un café.").count, 1)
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
        let draft = app.descendants(matching: .any)["Your reply in French"].firstMatch
        XCTAssertTrue(draft.waitForExistence(timeout: 10))
        draft.tap()
        draft.typeText("Merci")
        talkMic(in: app).tap()
        XCTAssertTrue(app.buttons["Reconnect live audio"].waitForExistence(timeout: 10))
        XCTAssertEqual(draft.value as? String, "Merci")
        XCTAssertEqual(app.staticTexts.matching(identifier: "Je voudrais un café.").count, 1)
        return draft
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
