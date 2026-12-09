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
        let app = XCUIApplication()
        app.launchArguments = ["-test-talk-replay"]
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
        let speak = app.buttons["Speak your reply"]
        XCTAssertTrue(speak.waitForExistence(timeout: 10))
        let ready = XCTNSPredicateExpectation(predicate: NSPredicate(format: "enabled == true"), object: speak)
        XCTAssertEqual(XCTWaiter.wait(for: [ready], timeout: 10), .completed)
        speak.tap()

        XCTAssertTrue(app.staticTexts["Bien sûr, un café."].waitForExistence(timeout: 10))
        XCTAssertEqual(app.staticTexts.matching(identifier: "Je voudrais un café.").count, 1)
        app.buttons["End call and see recap"].tap()
        XCTAssertFalse(app.buttons["Speak your reply"].exists)
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
