import XCTest

final class NativeHomeUITests: XCTestCase {
    @MainActor
    func testGuestHomeMenusAndLearning() {
        continueAfterFailure = false
        let app = launchGuest()
        let account = app.buttons["home-account"]
        XCTAssertEqual(app.buttons.matching(identifier: "Search").count, 1)
        XCTAssertTrue(app.staticTexts["Today"].waitForExistence(timeout: 20))
        capture(app, "Guest Home")

        account.tap()
        XCTAssertTrue(app.staticTexts["Guest learner"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Library"].exists)
        capture(app, "Guest account menu")
        app.buttons["Close"].tap()

        let picker = app.buttons["home-feed-picker"]
        XCTAssertTrue(picker.waitForExistence(timeout: 5))
        picker.tap()
        XCTAssertTrue(app.staticTexts["Your feed"].waitForExistence(timeout: 5))
        capture(app, "Personal feed picker")
        app.buttons["Following"].tap()
        app.buttons["Close"].tap()
        XCTAssertTrue((picker.value as? String)?.contains("For you") == true)

        picker.tap()
        app.buttons["Following"].tap()
        let apply = app.buttons["home.feedPicker.apply"]
        if !apply.isHittable { app.swipeUp() }
        apply.tap()
        XCTAssertTrue((picker.value as? String)?.contains("Following") == true)
        capture(app, "Following feed")

        account.tap()
        app.buttons["My learning"].tap()
        XCTAssertTrue(app.navigationBars["My learning"].waitForExistence(timeout: 10))
        capture(app, "Personal learning")
    }

    @MainActor
    func testGuestSlowDragAndSwipe() {
        continueAfterFailure = false
        let app = launchGuest()
        let picker = app.buttons["home-feed-picker"]
        if (picker.value as? String)?.contains("Following") == true {
            picker.tap()
            app.buttons["For you"].tap()
            let apply = app.buttons["home.feedPicker.apply"]
            if !apply.isHittable { app.swipeUp() }
            apply.tap()
        }
        let today = app.staticTexts["Today"]
        XCTAssertTrue(today.waitForExistence(timeout: 20))
        let dragOrigin = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.64))
        let dragEnd = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.60))
        dragOrigin.press(forDuration: 0.05, thenDragTo: dragEnd, withVelocity: .slow, thenHoldForDuration: 0.2)
        let settled = XCTNSPredicateExpectation(predicate: NSPredicate(format: "hittable == true"), object: today)
        XCTAssertEqual(XCTWaiter.wait(for: [settled], timeout: 5), .completed,
                       "A short drag should settle back on the starting post")
        app.swipeUp()
        XCTAssertTrue(app.buttons["home-account"].isHittable)
        XCTAssertTrue(picker.isHittable)
        capture(app, "Guest Home after vertical swipe")
        app.swipeDown()
        XCTAssertTrue(today.waitForExistence(timeout: 5))
    }

    @MainActor
    private func launchGuest() -> XCUIApplication {
        let app = XCUIApplication()
        app.launch()
        let account = app.buttons["home-account"]
        if !account.exists {
            let native = app.buttons["English"]
            XCTAssertTrue(native.waitForExistence(timeout: 25))
            native.tap()
            let target = app.buttons["French"]
            XCTAssertTrue(target.waitForExistence(timeout: 10))
            target.tap()
        }
        XCTAssertTrue(account.waitForExistence(timeout: 25))
        return app
    }

    @MainActor
    private func capture(_ app: XCUIApplication, _ name: String) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
