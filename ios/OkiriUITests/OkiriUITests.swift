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

    /// Uses a DEBUG-only synthetic transport, but enters through the normal Search button.
    @MainActor
    func testSearchSourceArticleAndBack() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-smart-search-source-profile"]
        app.launch()

        let search = app.buttons["Search"].firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 15), app.debugDescription)
        search.tap()
        let field = app.textFields["Search"].firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 10), app.debugDescription)
        field.tap()
        let keyboard = app.keyboards.firstMatch
        XCTAssertTrue(keyboard.waitForExistence(timeout: 10), app.debugDescription)
        field.typeText("Le Phare catalogue\n")
        assertSearchKeyboardDismisses(keyboard)

        let result = app.buttons["smart-search-source-news:le-phare.example"].firstMatch
        let results = app.scrollViews["smart-search-results"].firstMatch
        XCTAssertTrue(results.waitForExistence(timeout: 15), app.debugDescription)
        let firstPublisher = app.buttons["smart-search-source-news:publisher-1.example"].firstMatch
        XCTAssertTrue(firstPublisher.waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertFalse(result.isHittable, "Expected the fixture target below the fold.")
        for _ in 0..<12 {
            if result.isHittable { break }
            results.swipeUp()
        }
        XCTAssertTrue(result.isHittable, "Source result was not reachable. \(app.debugDescription)")
        result.tap()
        let profile = app.scrollViews["discovery-source-page"].firstMatch
        XCTAssertTrue(profile.waitForExistence(timeout: 15), app.debugDescription)
        let article = app.buttons.matching(NSPredicate(
            format: "identifier BEGINSWITH %@",
            "discovery-source-article-news:74bced75-21a3-4a7c-ba07-f4a27d7c2223:fr:"
        )).firstMatch
        XCTAssertTrue(article.waitForExistence(timeout: 10), app.debugDescription)
        article.tap()
        let headline = app.staticTexts["reader-headline"].firstMatch
        XCTAssertTrue(headline.waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertEqual(headline.label, "Fixture interview")
        let back = app.buttons["Back"].firstMatch
        XCTAssertTrue(back.waitForExistence(timeout: 10), app.debugDescription)
        back.tap()
        XCTAssertTrue(profile.waitForExistence(timeout: 10), app.debugDescription)
        XCTAssertTrue(article.waitForExistence(timeout: 10), app.debugDescription)
        app.buttons["Close"].firstMatch.tap()
        let restoredPosition = XCTNSPredicateExpectation(predicate: NSPredicate(format: "hittable == true"), object: result)
        XCTAssertEqual(XCTWaiter.wait(for: [restoredPosition], timeout: 10), .completed,
                       "Search did not retain the opened result's position. \(app.debugDescription)")
        XCTAssertEqual(field.value as? String, "Le Phare catalogue")
    }

    /// Opens the real Watch view with a synthetic source and a suppressed provider transport.
    @MainActor
    func testSmartSearchOpensCreatorProfilePlaysItemAndReturns() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-smart-search-source-profile"]
        app.launch()

        let search = app.buttons["Search"].firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 15), app.debugDescription)
        search.tap()
        let field = app.textFields["Search"].firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 10), app.debugDescription)
        field.tap()
        let keyboard = app.keyboards.firstMatch
        XCTAssertTrue(keyboard.waitForExistence(timeout: 10), app.debugDescription)
        field.typeText("Fixture Creator catalogue\n")
        assertSearchKeyboardDismisses(keyboard)

        let results = app.scrollViews["smart-search-results"].firstMatch
        let target = app.buttons["smart-search-source-video:UCabcdefghijklmnopqrstuv"].firstMatch
        XCTAssertTrue(results.waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertTrue(app.buttons["smart-search-source-news:publisher-1.example"].waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertFalse(target.isHittable, "Expected the fixture creator below the fold.")
        for _ in 0..<12 {
            if target.isHittable { break }
            results.swipeUp()
        }
        XCTAssertTrue(target.isHittable, app.debugDescription)
        target.tap()

        let profile = app.scrollViews["discovery-source-page"].firstMatch
        XCTAssertTrue(profile.waitForExistence(timeout: 15), app.debugDescription)
        let more = app.buttons["Show more"].firstMatch
        for _ in 0..<8 {
            if more.isHittable { break }
            profile.swipeUp()
        }
        XCTAssertTrue(more.isHittable, app.debugDescription)
        more.tap()
        let moment = app.buttons["discovery-source-moment-SRCFIX00001-49.0"].firstMatch
        let moments = app.scrollViews["discovery-source-moments"].firstMatch
        for _ in 0..<8 {
            if moments.isHittable { break }
            profile.swipeDown()
        }
        XCTAssertTrue(moments.isHittable, app.debugDescription)
        for _ in 0..<3 {
            if moment.isHittable { break }
            moments.swipeLeft()
        }
        XCTAssertTrue(moment.isHittable, app.debugDescription)
        moment.tap()

        let offset = app.staticTexts["discovery-source-watch-offset"].firstMatch
        XCTAssertTrue(offset.waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertEqual(offset.label, "Start at 0:49")
        let back = app.buttons["Back"].firstMatch
        XCTAssertTrue(back.waitForExistence(timeout: 10), app.debugDescription)
        back.tap()
        XCTAssertTrue(profile.waitForExistence(timeout: 10), app.debugDescription)
        let momentVisible = XCTNSPredicateExpectation(predicate: NSPredicate(format: "hittable == true"), object: moment)
        XCTAssertEqual(XCTWaiter.wait(for: [momentVisible], timeout: 10), .completed,
                       "Profile did not restore the opened moment. \(app.debugDescription)")

        let originals = app.buttons["Originals"].firstMatch
        for _ in 0..<8 {
            if originals.isHittable { break }
            profile.swipeDown()
        }
        XCTAssertTrue(originals.isHittable, app.debugDescription)
        originals.tap()
        let episode = app.buttons["discovery-source-entry-SRCFIX00001"].firstMatch
        for _ in 0..<8 {
            if episode.isHittable { break }
            profile.swipeUp()
        }
        XCTAssertTrue(episode.isHittable, app.debugDescription)
        episode.tap()
        XCTAssertTrue(offset.waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertEqual(offset.label, "Start at 0:00")
        back.tap()
        XCTAssertTrue(originals.waitForExistence(timeout: 10), app.debugDescription)
        XCTAssertTrue(originals.isSelected)
        XCTAssertTrue(episode.waitForExistence(timeout: 10), app.debugDescription)

        app.buttons["Close"].firstMatch.tap()
        XCTAssertTrue(target.waitForExistence(timeout: 10), app.debugDescription)
        let targetVisible = XCTNSPredicateExpectation(predicate: NSPredicate(format: "hittable == true"), object: target)
        XCTAssertEqual(XCTWaiter.wait(for: [targetVisible], timeout: 10), .completed,
                       "Search did not retain the creator's position. \(app.debugDescription)")
        XCTAssertEqual(field.value as? String, "Fixture Creator catalogue")
    }

    @MainActor
    private func assertSearchKeyboardDismisses(_ keyboard: XCUIElement, file: StaticString = #filePath, line: UInt = #line) {
        let dismissed = XCTNSPredicateExpectation(predicate: NSPredicate(format: "exists == false"), object: keyboard)
        XCTAssertEqual(XCTWaiter.wait(for: [dismissed], timeout: 10), .completed,
                       "An accepted Search should dismiss the keyboard.", file: file, line: line)
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
