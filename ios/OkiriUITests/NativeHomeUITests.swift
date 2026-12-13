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
        let before = onScreenPost(in: app)
        app.swipeUp()
        let landingDeadline = Date().addingTimeInterval(5)
        while pagerState(in: app) != "settled" || onScreenPost(in: app) == before, Date() < landingDeadline {
            RunLoop.current.run(until: Date().addingTimeInterval(0.1))
        }
        XCTAssertEqual(pagerState(in: app), "settled", "A swipe must finish on the visible post's edge.")
        XCTAssertNotEqual(onScreenPost(in: app), before)
        XCTAssertTrue(app.buttons["home-account"].isHittable)
        XCTAssertTrue(picker.isHittable)
        capture(app, "Guest Home after vertical swipe")
        app.swipeDown()
        XCTAssertTrue(today.waitForExistence(timeout: 5))
        pagerTrail(in: app, attachAs: "Trail after the slow drag and swipes")
    }

    /// Exercise the same five transitions in both directions. This stays inside the fixture
    /// and stresses player reuse without depending on fifty separate catalogue items.
    @MainActor
    func testGuestFiftyFlicksAndForegroundRecovery() {
        continueAfterFailure = false
        let app = launchGuest(extra: ["-okiri-feed-top"])
        showForYou(in: app)
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        let elements = app.descendants(matching: .any)
        let attached = elements.matching(identifier: "feed-video-player")
        let detached = elements.matching(identifier: "feed-video-player-detached")
        var videos = 0
        for step in 1...50 {
            dismissGuestAccountAskIfPresent(in: app)
            let before = onScreenPost(in: app)
            XCTAssertFalse(before.isEmpty, "Missing post before flick \(step)")
            let onward = (step - 1) % 10 < 5
            let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: onward ? 0.64 : 0.44))
            let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.54))
            from.press(forDuration: 0.02, thenDragTo: to, withVelocity: XCUIGestureVelocity(1_200), thenHoldForDuration: 0)
            let deadline = Date().addingTimeInterval(6)
            var landed = onScreenPost(in: app)
            while landed == before || landed.isEmpty || pagerState(in: app) != "settled", Date() < deadline {
                RunLoop.current.run(until: Date().addingTimeInterval(0.1))
                landed = onScreenPost(in: app)
            }
            XCTAssertFalse(landed.isEmpty, "No post after flick \(step)")
            XCTAssertNotEqual(landed, before,
                              "Flick \(step) did not leave \(before). \(pagerTrail(in: app, attachAs: "Missed flick \(step)"))")
            if step == 25 {
                XCUIDevice.shared.press(.home)
                XCTAssertTrue(app.wait(for: .runningBackground, timeout: 8) || app.state == .runningBackgroundSuspended)
                app.activate()
                XCTAssertTrue(app.wait(for: .runningForeground, timeout: 10))
                RunLoop.current.run(until: Date().addingTimeInterval(1))
            }
            XCTAssertEqual(pagerState(in: app), "settled", "Still moving at flick \(step)")
            XCTAssertEqual(onScreenPost(in: app), landed, "Post changed after flick \(step)")
            XCTAssertEqual(detached.count, 0, "Player detached after flick \(step)")
            XCTAssertLessThanOrEqual(attached.count, 1)
            if landed.contains("Fixture Studio") {
                videos += 1
                XCTAssertEqual(attached.count, 1, "No player at flick \(step)")
                XCTAssertTrue(attached.firstMatch.frame.intersects(app.windows.firstMatch.frame))
                if attached.firstMatch.label.hasPrefix("Video clip:") {
                    let line = elements.matching(identifier: "feed-caption-picture").firstMatch
                    XCTAssertTrue(line.waitForExistence(timeout: 2), "The wide fixture has a timed line at zero.")
                    XCTAssertTrue(attached.firstMatch.frame.contains(CGPoint(x: line.frame.midX, y: line.frame.midY)),
                                  "The spoken line must sit over the video at flick \(step)")
                }
            }
        }
        XCTAssertGreaterThan(videos, 0)
        pagerTrail(in: app, attachAs: "Fifty flicks and foreground recovery")
    }

    /// The owner's report from a phone, as a guest (11 December 2026): "i hear audio but the visual is frozen"
    /// and "sometimes when i scroll down it just auto scrolls back up for no reason". A quick flick lifts after
    /// a tenth of the screen and must still carry the feed one post on. After each one: another post is on
    /// screen, it is still there two seconds later, the pager holds the feed to be settled, and a video post
    /// shows its own player (exactly one player, sitting in its card, on screen).
    @MainActor
    func testGuestQuickFlicksKeepTheirPostAndItsPicture() {
        continueAfterFailure = false
        let app = launchGuest(extra: ["-okiri-feed-top"])
        showForYou(in: app)
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let screen = app.windows.firstMatch.frame
        let attached = app.descendants(matching: .any).matching(identifier: "feed-video-player")
        let detached = app.descendants(matching: .any).matching(identifier: "feed-video-player-detached")
        var videoPosts = 0
        for flick in 1...6 {
            dismissGuestAccountAskIfPresent(in: app)
            let before = onScreenPost(in: app)
            XCTAssertFalse(before.isEmpty, "No post is on screen before quick flick \(flick). Trail: \(pagerTrail(in: app))")
            // A tenth of the screen at speed, lifted while moving: shorter than the old pager's "short drag"
            // (12% of the page, which it pulled back), and short of what SwiftUI's own paging needs to move on.
            let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.64))
            let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.54))
            from.press(forDuration: 0.02, thenDragTo: to, withVelocity: XCUIGestureVelocity(1_200), thenHoldForDuration: 0)
            let deadline = Date().addingTimeInterval(6)
            var landed = onScreenPost(in: app)
            while landed == before || landed.isEmpty || pagerState(in: app) != "settled", Date() < deadline {
                RunLoop.current.run(until: Date().addingTimeInterval(0.2))
                landed = onScreenPost(in: app)
            }
            XCTAssertNotEqual(landed, before,
                              "Quick flick \(flick) should move the feed one post on. Trail: \(pagerTrail(in: app, attachAs: "Trail at the failed quick flick"))")
            XCTAssertFalse(landed.isEmpty, "No post is on screen after quick flick \(flick). Trail: \(pagerTrail(in: app))")
            RunLoop.current.run(until: Date().addingTimeInterval(2))
            XCTAssertEqual(onScreenPost(in: app), landed,
                           "The feed moved by itself after quick flick \(flick). Trail: \(pagerTrail(in: app))")
            XCTAssertEqual(pagerState(in: app), "settled",
                           "The feed is still held to be moving after quick flick \(flick). Trail: \(pagerTrail(in: app))")
            XCTAssertEqual(detached.count, 0,
                           "A video post lost its player's picture after quick flick \(flick): \(describe(detached)); shown: \(describe(attached)). Trail: \(pagerTrail(in: app))")
            XCTAssertLessThanOrEqual(attached.count, 1, "More than one post shows a player after quick flick \(flick)")
            // The fixture's video posts are the ones by "Fixture Studio …": the post on screen must be the one
            // post that shows a player, and the player must be on screen with it.
            if landed.contains("Fixture Studio") {
                videoPosts += 1
                XCTAssertEqual(attached.count, 1,
                               "The video post on screen (\(landed)) shows no player after quick flick \(flick). Trail: \(pagerTrail(in: app))")
                let player = attached.firstMatch.frame
                XCTAssertTrue(player.intersects(screen) && player.height > 100,
                              "The player is not on screen with its post after quick flick \(flick): \(player). Trail: \(pagerTrail(in: app))")
            }
        }
        XCTAssertGreaterThan(videoPosts, 0, "The fixture feed holds video posts: at least one flick should land on one")
        capture(app, "Guest Home after quick flicks")
        pagerTrail(in: app, attachAs: "Trail after quick flicks")
    }

    /// A very short, very quick flick: whatever it does, two seconds later the feed is settled on a post, and the
    /// next real swipe still moves one post on.
    @MainActor
    func testGuestTinyFlickLeavesTheFeedLive() {
        continueAfterFailure = false
        let app = launchGuest(extra: ["-okiri-feed-top"])
        showForYou(in: app)
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.62))
        let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.50, dy: 0.56))
        from.press(forDuration: 0.02, thenDragTo: to, withVelocity: .fast, thenHoldForDuration: 0)
        RunLoop.current.run(until: Date().addingTimeInterval(2))
        pagerTrail(in: app, attachAs: "Trail after a tiny flick")
        let after = onScreenPost(in: app)
        XCTAssertFalse(after.isEmpty, "No post is on screen after a tiny flick. Trail: \(pagerTrail(in: app))")
        XCTAssertEqual(pagerState(in: app), "settled",
                       "The feed is still held to be moving two seconds after a tiny flick. Trail: \(pagerTrail(in: app))")
        capture(app, "Guest Home after a tiny flick")
        app.swipeUp()
        let deadline = Date().addingTimeInterval(6)
        var landed = onScreenPost(in: app)
        while landed == after || landed.isEmpty, Date() < deadline {
            RunLoop.current.run(until: Date().addingTimeInterval(0.2))
            landed = onScreenPost(in: app)
        }
        XCTAssertNotEqual(landed, after, "A swipe after a tiny flick should move the feed one post on. Trail: \(pagerTrail(in: app))")
        capture(app, "Guest Home after the swipe that followed")
    }

    /// The feed opens again on the post it was left on, and that post is the one on screen. Before 11 December a
    /// feed left on its second post could open showing its first while the second was the one that played (the
    /// scroll to the saved post was snapped to the nearest post already laid out).
    @MainActor
    func testGuestFeedReopensOnThePostItWasLeftOn() {
        continueAfterFailure = false
        var app = launchGuest(extra: ["-okiri-feed-top"])
        showForYou(in: app)
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        let first = onScreenPost(in: app)
        app.swipeUp()
        var deadline = Date().addingTimeInterval(6)
        var left = onScreenPost(in: app)
        while left == first || left.isEmpty || pagerState(in: app) != "settled", Date() < deadline {
            RunLoop.current.run(until: Date().addingTimeInterval(0.2))
            left = onScreenPost(in: app)
        }
        XCTAssertNotEqual(left, first, "The swipe should move the feed one post on. Trail: \(pagerTrail(in: app))")
        XCTAssertFalse(left.isEmpty)
        RunLoop.current.run(until: Date().addingTimeInterval(2))
        app.terminate()

        app = launchGuest()
        XCTAssertTrue(firstPost(in: app).waitForExistence(timeout: 30))
        deadline = Date().addingTimeInterval(10)
        var reopened = onScreenPost(in: app)
        while reopened != left || pagerState(in: app) != "settled", Date() < deadline {
            RunLoop.current.run(until: Date().addingTimeInterval(0.3))
            reopened = onScreenPost(in: app)
        }
        pagerTrail(in: app, attachAs: "Trail after reopening")
        XCTAssertEqual(reopened, left, "The feed should reopen on the post it was left on. Trail: \(pagerTrail(in: app))")
        XCTAssertEqual(pagerState(in: app), "settled", "The reopened feed is not settled. Trail: \(pagerTrail(in: app))")
        let screen = app.windows.firstMatch.frame
        let attached = app.descendants(matching: .any).matching(identifier: "feed-video-player")
        let detached = app.descendants(matching: .any).matching(identifier: "feed-video-player-detached")
        XCTAssertEqual(detached.count, 0, "A video post has lost its player's picture: \(describe(detached)). Trail: \(pagerTrail(in: app))")
        if left.contains("Fixture Studio") {
            XCTAssertEqual(attached.count, 1, "The reopened video post shows no player. Trail: \(pagerTrail(in: app))")
            let player = attached.firstMatch.frame
            XCTAssertTrue(player.intersects(screen) && player.height > 100,
                          "The player is not on screen with the reopened post: \(player). Trail: \(pagerTrail(in: app))")
        }
        capture(app, "Guest Home reopened on the post it was left on")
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
        // Keep the full attachment chronological. GitHub truncates long failure annotations,
        // so put the last lift and landing at the beginning of each assertion's diagnostic.
        return trail.components(separatedBy: " / ").suffix(10).reversed().joined(separator: " / ")
    }

    /// "settled" means idle on the visible post's actual top edge, exposed by the debug readout (`-okiri-feed-debug`).
    @MainActor
    private func pagerState(in app: XCUIApplication) -> String {
        let element = app.descendants(matching: .any).matching(identifier: "feed-debug-pager").firstMatch
        guard element.exists else { return "" }
        return element.value as? String ?? ""
    }

    /// Each matching element's label and frame, for a failure message.
    @MainActor
    private func describe(_ query: XCUIElementQuery) -> String {
        query.allElementsBoundByIndex.map { "\($0.label) \($0.frame)" }.joined(separator: "; ")
    }

    /// The post on screen: the byline (or a practice card's control) whose frame lies on the screen, since posts
    /// that have scrolled away keep their elements. The feed never places two posts by one creator, or two
    /// practice cards, next to each other, so this tells a post from its neighbours. Empty when none is on screen
    /// (between two posts, or on the feed's last page). Nothing that changes while a post plays is part of it.
    @MainActor
    private func onScreenPost(in app: XCUIApplication) -> String {
        let screen = app.windows.firstMatch.frame
        let posts = app.buttons.matching(NSPredicate(format: "identifier == %@ OR identifier == %@",
                                                     "feed-post-creator", "feed-post-more"))
        for post in posts.allElementsBoundByIndex where post.exists {
            let frame = post.frame
            if frame.midY > screen.minY && frame.midY < screen.maxY && frame.height > 0 {
                return post.identifier + "|" + post.label
            }
        }
        return ""
    }

    /// The first post's own chrome: its creator byline, or a practice card's "more" control.
    @MainActor
    private func firstPost(in app: XCUIApplication) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "identifier == %@ OR identifier == %@",
                                         "feed-post-creator", "feed-post-more")).firstMatch
    }

    /// After a minute of active scrolling a guest gets a modal sign-up card. The post
    /// beneath it stays in the accessibility tree but cannot receive a swipe. Dismiss only
    /// that prompt before sending the next gesture. Each flick still gets exactly one attempt.
    @MainActor
    private func dismissGuestAccountAskIfPresent(in app: XCUIApplication) {
        let title = app.staticTexts["Create an account to save your progress"]
        guard title.exists else { return }
        let dismiss = app.buttons["Not now"]
        XCTAssertTrue(dismiss.isHittable)
        dismiss.tap()
        XCTAssertTrue(title.waitForNonExistence(timeout: 4))
        XCTAssertEqual(pagerState(in: app), "settled")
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
