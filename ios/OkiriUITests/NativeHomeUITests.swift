import Foundation
import XCTest

final class NativeHomeUITests: XCTestCase {
    @MainActor
    func testGuestHomeMenusAndLearning() {
        continueAfterFailure = false
        let app = launchGuest()
        let account = app.buttons["home-account"]
        XCTAssertEqual(app.buttons.matching(identifier: "Search").count, 1)
        // Native kit: the feed opens on a post. Today's "next practice" is in the account menu and My learning.
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30), app.debugDescription)
        XCTAssertFalse(app.staticTexts["Today"].exists)
        capture(app, "Guest Home")

        account.tap()
        let closeMenu = app.buttons["home-menu-close"]
        XCTAssertTrue(closeMenu.waitForExistence(timeout: 10), app.debugDescription)
        capture(app, "Guest account menu")
        let identity = app.staticTexts["home-account-name"]
        XCTAssertTrue(identity.exists, app.debugDescription)
        XCTAssertEqual(identity.label, "Guest learner")
        XCTAssertTrue(app.buttons["Library"].exists, app.debugDescription)
        XCTAssertTrue(app.buttons["Next practice"].exists, app.debugDescription)
        closeMenu.tap()

        let picker = app.buttons["home-feed-picker"]
        XCTAssertTrue(picker.waitForExistence(timeout: 5))
        picker.tap()
        let pickerTitle = app.staticTexts["home-feed-picker-title"]
        XCTAssertTrue(pickerTitle.waitForExistence(timeout: 10), app.debugDescription)
        XCTAssertEqual(pickerTitle.label, "Your feed")
        capture(app, "Personal feed picker")
        app.buttons["Following"].tap()
        closeMenu.tap()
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
        let today = firstPost(in: app)
        XCTAssertTrue(today.waitForExistence(timeout: 30))
        // The feed must hold still on its own before the drag is judged.
        let opened = today.frame
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let start = today.frame
        XCTAssertLessThan(abs(start.minY - opened.minY), 2,
                          "The feed moved on its own after opening (was \(opened), now \(start))")
        let dragOrigin = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.64))
        let dragEnd = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.60))
        dragOrigin.press(forDuration: 0.05, thenDragTo: dragEnd, withVelocity: .slow, thenHoldForDuration: 0.2)
        let deadline = Date().addingTimeInterval(5)
        var settled = today.frame
        while abs(settled.minY - start.minY) >= 2, Date() < deadline {
            RunLoop.current.run(until: Date().addingTimeInterval(0.2))
            settled = today.frame
        }
        XCTAssertLessThan(abs(settled.minY - start.minY), 2,
                          "A short drag should settle back on the starting post (was \(start), now \(settled))")
        app.swipeUp()
        XCTAssertTrue(app.buttons["home-account"].isHittable)
        XCTAssertTrue(picker.isHittable)
        capture(app, "Guest Home after vertical swipe")
        app.swipeDown()
        XCTAssertTrue(today.waitForExistence(timeout: 5))
        pagerTrail(in: app, attachAs: "Trail after the slow drag and swipes")
    }

    /// The owner's report from a phone, as a guest (11 December 2026): "i hear audio but the visual is frozen"
    /// and "sometimes when i scroll down it just auto scrolls back up for no reason". A quick flick lifts after
    /// a few points and still carries the feed one post on. After each one: the feed is on another post, that
    /// post is the one on screen (only the current post is exposed to accessibility), it is still there two
    /// seconds later, and a video post shows its own player (one player, sitting in the card).
    @MainActor
    func testGuestQuickFlicksKeepTheirPostAndItsPicture() {
        continueAfterFailure = false
        let app = launchGuest(extra: ["-okiri-feed-top"])
        showForYou(in: app)
        let post = firstPost(in: app)
        XCTAssertTrue(post.waitForExistence(timeout: 30))
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let screen = app.windows.firstMatch.frame
        let attached = app.descendants(matching: .any).matching(identifier: "feed-video-player")
        let detached = app.descendants(matching: .any).matching(identifier: "feed-video-player-detached")
        var videoPosts = 0
        for flick in 1...8 {
            let before = postIdentity(in: app)
            // A tenth of the screen at speed, lifted while moving: shorter than the old pager's "short drag"
            // (12% of the page, which it pulled back), fast enough to carry one post on.
            let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.64))
            let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.54))
            from.press(forDuration: 0.02, thenDragTo: to, withVelocity: XCUIGestureVelocity(1_200), thenHoldForDuration: 0)
            let deadline = Date().addingTimeInterval(6)
            var landed = postIdentity(in: app)
            while landed == before || landed.isEmpty, Date() < deadline {
                RunLoop.current.run(until: Date().addingTimeInterval(0.2))
                landed = postIdentity(in: app)
            }
            XCTAssertNotEqual(landed, before, "Quick flick \(flick) should move the feed one post on. Trail: \(pagerTrail(in: app, attachAs: "Trail at the failed quick flick"))")
            XCTAssertFalse(landed.isEmpty, "No post is current after quick flick \(flick)")
            RunLoop.current.run(until: Date().addingTimeInterval(2))
            XCTAssertEqual(postIdentity(in: app), landed, "The feed moved by itself after quick flick \(flick). Trail: \(pagerTrail(in: app))")
            XCTAssertEqual(pagerState(in: app), "settled", "The feed is still held to be moving after quick flick \(flick)")
            let frame = firstPost(in: app).frame
            XCTAssertTrue(frame.minY >= screen.minY && frame.maxY <= screen.maxY,
                          "The current post is not the post on screen after quick flick \(flick): \(frame). Trail: \(pagerTrail(in: app))")
            XCTAssertEqual(detached.count, 0, "A video post lost its player's picture after quick flick \(flick)")
            XCTAssertLessThanOrEqual(attached.count, 1, "More than one post shows a player after quick flick \(flick)")
            if attached.count == 1 {
                videoPosts += 1
                let player = attached.firstMatch.frame
                XCTAssertTrue(player.intersects(screen) && player.height > 100,
                              "The player is not on screen after quick flick \(flick): \(player)")
            }
        }
        XCTAssertGreaterThan(videoPosts, 0, "The fixture feed holds video posts: at least one flick should land on one")
        capture(app, "Guest Home after quick flicks")
        pagerTrail(in: app, attachAs: "Trail after quick flicks")
    }

    /// A very short, very quick flick, on a feed that may have opened on a saved position (this test does not
    /// ask for the top): whatever the flick does, two seconds later the feed is settled, the current post is the
    /// post on screen, and the next real swipe still moves one post on.
    @MainActor
    func testGuestTinyFlickLeavesTheFeedLive() {
        continueAfterFailure = false
        let app = launchGuest()
        showForYou(in: app)
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let before = postIdentity(in: app)
        let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.62))
        let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.56))
        from.press(forDuration: 0.02, thenDragTo: to, withVelocity: .fast, thenHoldForDuration: 0)
        RunLoop.current.run(until: Date().addingTimeInterval(2))
        let after = postIdentity(in: app)
        XCTAssertFalse(after.isEmpty, "No post is current after a tiny flick")
        pagerTrail(in: app, attachAs: "Trail after a tiny flick")
        XCTAssertEqual(pagerState(in: app), "settled",
                       "The feed is still held to be moving two seconds after a tiny flick. Trail: \(pagerTrail(in: app))")
        let frame = firstPost(in: app).frame
        let screen = app.windows.firstMatch.frame
        XCTAssertTrue(frame.minY >= screen.minY && frame.maxY <= screen.maxY,
                      "The current post (\(after)) is not the post on screen after a tiny flick: \(frame). Trail: \(pagerTrail(in: app))")
        capture(app, "Guest Home after a tiny flick")
        app.swipeUp()
        let deadline = Date().addingTimeInterval(6)
        var landed = postIdentity(in: app)
        while landed == after || landed.isEmpty, Date() < deadline {
            RunLoop.current.run(until: Date().addingTimeInterval(0.2))
            landed = postIdentity(in: app)
        }
        XCTAssertNotEqual(landed, after, "A swipe after a tiny flick should move the feed one post on (was \(before)). Trail: \(pagerTrail(in: app))")
        capture(app, "Guest Home after the swipe that followed")
    }

    /// Evidence, not a gate: the same quick and tiny flicks with SwiftUI's own paging alone (`-okiri-pager-native`),
    /// so a run shows what the scroll view itself does with them. Asserts nothing about where the feed lands.
    @MainActor
    func testEvidenceOfNativePagingUnderQuickFlicks() {
        let app = launchGuest(extra: ["-okiri-pager-native", "-okiri-feed-top"])
        showForYou(in: app)
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.64))
        let near = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.58))
        let far = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.54))
        from.press(forDuration: 0.02, thenDragTo: near, withVelocity: .fast, thenHoldForDuration: 0)
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        pagerTrail(in: app, attachAs: "Native paging: after a tiny flick")
        from.press(forDuration: 0.02, thenDragTo: far, withVelocity: XCUIGestureVelocity(1_200), thenHoldForDuration: 0)
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        pagerTrail(in: app, attachAs: "Native paging: after a quick flick")
        app.swipeUp()
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        pagerTrail(in: app, attachAs: "Native paging: after a swipe")
        capture(app, "Native paging after flicks")
    }

    /// For you, whatever the picker was left on.
    @MainActor
    private func showForYou(in app: XCUIApplication) {
        let picker = app.buttons["home-feed-picker"]
        guard (picker.value as? String)?.contains("Following") == true else { return }
        picker.tap()
        app.buttons["For you"].tap()
        let apply = app.buttons["home.feedPicker.apply"]
        if !apply.isHittable { app.swipeUp() }
        apply.tap()
    }

    /// The pager's state trail (`-okiri-feed-debug`): every phase the scroll view reported, each lift and where
    /// it was sent, each change of post. Kept with the test's result, and quoted when an expectation fails.
    @MainActor
    @discardableResult
    private func pagerTrail(in app: XCUIApplication, attachAs name: String? = nil) -> String {
        let element = app.descendants(matching: .any).matching(identifier: "feed-debug-pager").firstMatch
        let trail = element.exists ? element.label : "(no trail)"
        if let name {
            let attachment = XCTAttachment(string: trail.replacingOccurrences(of: " / ", with: "\n"))
            attachment.name = name
            attachment.lifetime = .keepAlways
            add(attachment)
        }
        return trail
    }

    /// "settled" or "moving": the pager's own reading, exposed by the debug readout (`-okiri-feed-debug`).
    @MainActor
    private func pagerState(in app: XCUIApplication) -> String {
        let element = app.descendants(matching: .any).matching(identifier: "feed-debug-pager").firstMatch
        guard element.exists else { return "" }
        return element.value as? String ?? ""
    }

    /// What tells the current post from its neighbours: its byline, or a practice card's control (the feed never
    /// places two posts by one creator, or two practice cards, next to each other). Empty while no post is
    /// current. Nothing that changes while a post plays (a caption line) is part of it.
    @MainActor
    private func postIdentity(in app: XCUIApplication) -> String {
        let post = firstPost(in: app)
        guard post.exists else { return "" }
        return post.identifier + "|" + post.label
    }

    /// The first post's own chrome: its creator byline, or a practice card's "more" control.
    @MainActor
    private func firstPost(in app: XCUIApplication) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "identifier == %@ OR identifier == %@",
                                         "feed-post-creator", "feed-post-more")).firstMatch
    }

    /// The bundled feed fixture keeps the walk off the network (NativeKitFixture.swift, DEBUG only).
    @MainActor
    private func launchGuest(extra: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-okiri-native-kit-fixture", "-okiri-feed-debug"] + extra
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
