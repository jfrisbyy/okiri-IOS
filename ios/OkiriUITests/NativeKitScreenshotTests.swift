//
//  NativeKitScreenshotTests.swift
//  OkiriUITests
//
//  The native kit's "Final build" captures (design/native-kit/START-HERE.md, acceptance table): portrait
//  Home, both open menus, My learning and a creator page, the filter label, the portrait and landscape
//  player, and one reader, one practice and one speech state. Each capture is attached under a fixed
//  name; `.github/workflows/native-kit-screenshots.yml` runs this class on a macOS runner and exports the
//  attachments as PNGs, which are compared with the kit's boards under design/native-kit/comparison/.
//
//  Content is test-only and bundled: the home launches with `-screenshots` (the in-memory preview record,
//  a placed guest) and `-okiri-native-kit-fixture` (the curated videos and the bundled preview articles as
//  the feed's candidates, a fixed seed); the other screens use the DEBUG launch fixtures the app already
//  has. Everything is reached through the ordinary views: the same home, feed, menus and players the app
//  ships.
//
//  Like the App Store set, a screen that does not settle still produces a capture and a note, so one slow
//  screen does not lose the rest.
//

import Foundation
import XCTest

final class NativeKitScreenshotTests: XCTestCase {

    private enum Wait {
        static let launch: TimeInterval = 30
        static let element: TimeInterval = 12
        static let settle: TimeInterval = 2.5
        static let feed: TimeInterval = 8
    }

    override func setUpWithError() throws {
        continueAfterFailure = true
    }

    // MARK: - Home, menus, My learning, the filter label, Following

    @MainActor
    func test01HomeMenusAndLearning() throws {
        let app = launchHome()
        let account = app.buttons["home-account"]
        let picker = app.buttons["home-feed-picker"]
        XCTAssertTrue(account.waitForExistence(timeout: Wait.launch), "Home did not open")
        resetToForYou(app)
        pause(Wait.feed)
        XCTAssertFalse(app.staticTexts["Today"].exists, "Today is still pinned first")
        XCTAssertEqual(app.buttons.matching(identifier: "Search").count, 1, "Search should appear once")
        capture("01-home")

        account.tap()
        let close = app.buttons["home-menu-close"]
        if close.waitForExistence(timeout: Wait.element) {
            pause(1)
            capture("02-account-menu")
            let learning = app.buttons["My learning"]
            if learning.exists {
                learning.tap()
                if app.navigationBars["My learning"].waitForExistence(timeout: Wait.element) {
                    pause(Wait.settle)
                    capture("04-my-learning")
                    app.swipeUp()
                    pause(1)
                    capture("04b-my-learning-lower")
                    app.navigationBars["My learning"].buttons["Close"].tap()
                } else {
                    note("My learning did not open")
                }
            } else {
                note("My learning route not found")
                close.tap()
            }
        } else {
            note("Account menu did not open")
        }

        XCTAssertTrue(picker.waitForExistence(timeout: Wait.element))
        picker.tap()
        if app.staticTexts["home-feed-picker-title"].waitForExistence(timeout: Wait.element) {
            pause(1)
            capture("03-feed-picker")
            let videos = app.buttons["Videos"]
            if videos.exists {
                videos.tap()
                pause(0.5)
                capture("03b-feed-picker-videos")
                applyPicker(app)
                pause(Wait.feed)
                capture("05-filter-label")
            } else {
                note("Videos format not found")
                app.buttons["home-menu-close"].tap()
            }
        } else {
            note("Feed picker did not open")
        }

        // Following with nobody followed: the practical empty state and its way back.
        picker.tap()
        if app.staticTexts["home-feed-picker-title"].waitForExistence(timeout: Wait.element) {
            let all = app.buttons["home.feedPicker.allFormats"]
            if all.exists { all.tap() }
            app.buttons["Following"].tap()
            applyPicker(app)
            pause(Wait.settle)
            capture("06-following-empty")
            let browse = app.buttons["Browse For you"]
            if browse.waitForExistence(timeout: Wait.element) {
                browse.tap()
                pause(Wait.settle)
                XCTAssertTrue((picker.value as? String)?.contains("For you") == true, "Browse For you did not return")
            } else {
                note("Empty Following has no way back to For you")
                resetToForYou(app)
            }
        }
    }

    // MARK: - The feed's posts

    /// Walks the feed and captures each post: the picture posts, the wide post and its peek, the
    /// articles and the practice cards the ranker places between them.
    @MainActor
    func test02FeedPosts() throws {
        let app = launchHome()
        XCTAssertTrue(app.buttons["home-account"].waitForExistence(timeout: Wait.launch), "Home did not open")
        resetToForYou(app)
        pause(Wait.feed)
        for index in 1...12 {
            capture(String(format: "10-post-%02d", index))
            app.swipeUp()
            pause(Wait.settle)
            XCTAssertTrue(app.buttons["home-account"].isHittable, "The toolbar moved with the post")
        }
    }

    /// A partial drag returns to the same post; a full swipe moves on and the toolbar stays anchored.
    @MainActor
    func test03SwipeMotion() throws {
        let app = launchHome()
        XCTAssertTrue(app.buttons["home-account"].waitForExistence(timeout: Wait.launch), "Home did not open")
        resetToForYou(app)
        pause(Wait.feed)
        let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.62))
        let part = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.55))
        from.press(forDuration: 0.05, thenDragTo: part, withVelocity: .slow, thenHoldForDuration: 0.4)
        pause(1.5)
        capture("11-after-cancelled-drag")
        let far = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.34))
        from.press(forDuration: 0.05, thenDragTo: far, withVelocity: .slow, thenHoldForDuration: 0.6)
        capture("12-mid-swipe-hold")
        pause(Wait.settle)
        capture("13-after-swipe")
    }

    // MARK: - Creator page

    @MainActor
    func test04CreatorPage() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-smart-search-source-profile"]
        app.launch()
        let search = app.buttons["Search"].firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: Wait.launch), "Search launcher did not open")
        search.tap()
        let field = app.textFields["Search"].firstMatch
        guard field.waitForExistence(timeout: Wait.element) else {
            note("Search field not found")
            capture("20-creator-page")
            return
        }
        pause(1)
        capture("70-search-start")
        field.tap()
        field.typeText("Fixture Creator catalogue\n")
        let result = app.buttons["smart-search-source-video:UCabcdefghijklmnopqrstuv"].firstMatch
        let results = app.scrollViews["smart-search-results"].firstMatch
        if results.waitForExistence(timeout: Wait.element) {
            pause(1)
            capture("71-search-results")
            for _ in 0..<12 {
                if result.exists, result.isHittable { break }
                results.swipeUp()
            }
        }
        if result.exists, result.isHittable {
            result.tap()
            if app.scrollViews["discovery-source-page"].firstMatch.waitForExistence(timeout: Wait.element) {
                pause(Wait.settle)
            } else {
                note("Creator page did not open")
            }
        } else {
            note("Creator result not reachable")
        }
        capture("20-creator-page")
    }

    // MARK: - Reader

    @MainActor
    func test05Reader() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-screenshots", "-test-article-reader", "long"]
        app.launch()
        if !app.staticTexts["reader-headline"].waitForExistence(timeout: Wait.launch) {
            note("Reader did not open")
        }
        pause(Wait.settle)
        capture("30-reader")
    }

    // MARK: - Player, portrait and landscape

    @MainActor
    func test06Player() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-watch-catalogue", "-okiri-native-media-fixture"]
        app.launch()
        let fixtures = app.buttons["native-playback-fixture"]
        guard fixtures.waitForExistence(timeout: Wait.launch) else {
            note("Native playback fixture not offered (store mode on?)")
            capture("40-player-portrait")
            return
        }
        fixtures.tap()
        app.buttons["Landscape test clip"].tap()
        let play = app.buttons["native-clip-play"]
        if play.waitForExistence(timeout: Wait.element) {
            pause(Wait.settle)
            capture("40-player-portrait")
            let transcript = app.buttons["Transcript"]
            if transcript.waitForExistence(timeout: Wait.element) {
                transcript.tap()
                pause(1)
                capture("41-player-portrait-transcript")
            }
            XCUIDevice.shared.orientation = .landscapeLeft
            pause(Wait.settle)
            capture("42-player-landscape")
            XCUIDevice.shared.orientation = .portrait
            pause(1)
        } else {
            note("Native clip player did not open")
            capture("40-player-portrait")
        }
    }

    // MARK: - Speech: the incoming practice call

    @MainActor
    func test07SpeechIncomingCall() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-talk-replay", "-test-talk-feed"]
        app.launch()
        if !app.buttons["feed-talk-pick-up"].waitForExistence(timeout: Wait.launch) {
            note("Incoming call card did not open")
        }
        pause(1)
        capture("50-speech-incoming-call")
        // The call runs inside the post: nothing opens over the feed.
        let pickUp = app.buttons["feed-talk-pick-up"]
        if pickUp.exists {
            pickUp.tap()
            pause(Wait.settle)
            capture("51-speech-live-call")
            let end = app.buttons["feed-talk-end"]
            if end.waitForExistence(timeout: Wait.element) {
                end.tap()
                pause(Wait.settle)
                capture("52-speech-call-ended")
            } else {
                note("In-feed call did not show its End control")
            }
        }
    }

    // MARK: - Speech: the open prompt, recorded inside the post

    @MainActor
    func test09SpeakInFeed() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-test-speak-journal", "feed"]
        app.launch()
        let start = app.buttons["feed-open-speak"]
        guard start.waitForExistence(timeout: Wait.launch) else {
            note("Speak prompt card did not open")
            capture("53-speak-prompt")
            return
        }
        pause(1)
        capture("53-speak-prompt")
        start.tap()
        pause(Wait.settle)
        capture("54-speak-recording")
        let stop = app.buttons["feed-speak-stop"]
        if stop.waitForExistence(timeout: Wait.element) {
            stop.tap()
            pause(Wait.settle * 2)
            capture("55-speak-result")
        } else {
            note("In-feed recording did not show its Stop control")
        }
    }

    // MARK: - Captions: transcript and a phone on its side

    @MainActor
    func test10CaptionsTranscriptAndLandscape() throws {
        let app = launchHome()
        XCTAssertTrue(app.buttons["home-account"].waitForExistence(timeout: Wait.launch), "Home did not open")
        resetToForYou(app)
        pause(Wait.feed)
        let transcript = app.buttons["Transcript"].firstMatch
        for _ in 0..<9 {
            if transcript.exists, transcript.isHittable { break }
            app.swipeUp()
            pause(Wait.settle)
        }
        XCUIDevice.shared.orientation = .landscapeLeft
        pause(Wait.settle)
        capture("16-post-landscape")
        XCUIDevice.shared.orientation = .portrait
        pause(Wait.settle)
        if transcript.exists, transcript.isHittable {
            transcript.tap()
            pause(Wait.settle)
            capture("15-transcript")
        } else {
            note("No post offered its transcript")
        }
    }

    // MARK: - Paging trail (diagnostic)

    /// The pager's own state trail (`-okiri-feed-debug`, DEBUG only) after a first swipe, a second swipe
    /// and a short drag, so a capture shows which path moved the feed.
    @MainActor
    func test11PagingTrail() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-screenshots", "-okiri-native-kit-fixture", "-okiri-feed-debug"]
        app.launch()
        XCTAssertTrue(app.buttons["home-account"].waitForExistence(timeout: Wait.launch), "Home did not open")
        resetToForYou(app)
        pause(Wait.feed)
        capture("90-trail-opened")
        app.swipeUp()
        pause(0.4)
        capture("91-trail-after-first-swipe")
        pause(2)
        capture("92-trail-first-swipe-settled")
        app.swipeUp()
        pause(2)
        capture("93-trail-second-swipe-settled")
        let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.64))
        let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.60))
        from.press(forDuration: 0.05, thenDragTo: to, withVelocity: .slow, thenHoldForDuration: 0.2)
        pause(0.3)
        capture("94-trail-after-short-drag")
        pause(2.5)
        capture("95-trail-short-drag-settled")
    }

    // MARK: - Practice

    /// A mixed practice session over the preview record's sample words (Learn, Mix it up).
    @MainActor
    func test08Practice() throws {
        let app = launchHome()
        let account = app.buttons["home-account"]
        XCTAssertTrue(account.waitForExistence(timeout: Wait.launch), "Home did not open")
        account.tap()
        let learn = app.buttons["Learn"]
        if learn.waitForExistence(timeout: Wait.element) {
            learn.tap()
            pause(Wait.settle)
            capture("60-learn")
            let mix = app.buttons["Mix it up"]
            if mix.waitForExistence(timeout: Wait.element) {
                mix.tap()
                pause(Wait.settle * 2)
                capture("61-practice")
            } else {
                note("Mix it up not found")
            }
        } else {
            note("Learn route not found")
            capture("60-learn")
        }
    }

    // MARK: - Helpers

    @MainActor
    private func launchHome() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-screenshots", "-okiri-native-kit-fixture"]
        app.launch()
        return app
    }

    /// The selection is remembered between launches; start every walk from For you with all formats.
    @MainActor
    private func resetToForYou(_ app: XCUIApplication) {
        let picker = app.buttons["home-feed-picker"]
        guard picker.waitForExistence(timeout: Wait.element) else { return }
        let value = (picker.value as? String) ?? ""
        if value.contains("For you"), value.contains("All formats") { return }
        picker.tap()
        guard app.staticTexts["home-feed-picker-title"].waitForExistence(timeout: Wait.element) else { return }
        let forYou = app.buttons["For you"]
        if forYou.exists { forYou.tap() }
        let all = app.buttons["home.feedPicker.allFormats"]
        if all.exists { all.tap() }
        applyPicker(app)
    }

    @MainActor
    private func applyPicker(_ app: XCUIApplication) {
        let apply = app.buttons["home.feedPicker.apply"]
        if apply.waitForExistence(timeout: Wait.element) {
            apply.tap()
        } else {
            note("Apply button not found")
        }
    }

    private func pause(_ seconds: TimeInterval) {
        Thread.sleep(forTimeInterval: seconds)
    }

    @MainActor
    private func capture(_ name: String) {
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    @MainActor
    private func note(_ text: String) {
        let attachment = XCTAttachment(string: text)
        attachment.name = "note"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
