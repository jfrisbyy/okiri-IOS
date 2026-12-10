//
//  AppStoreScreenshotTests.swift
//  OkiriUITests
//
//  App Store screenshots (ios/tools/screenshots/README.md). Each test launches the
//  app with `-screenshots` (DEBUG only, `ScreenshotSeed` in OkiriApp.swift: the
//  in-memory preview record, placed, a guest, preferences set, so no onboarding),
//  walks to one screen and attaches a full-screen capture named after it. The
//  workflow `.github/workflows/ios-screenshots.yml` runs this class in light and
//  dark appearance and exports the attachments as PNGs.
//
//  Fixed content comes from the bundled fixtures (the preview record, the preview
//  article, the bundled Talk scenarios); the feed, the word's meaning and the
//  search results are the live server's. Nothing here writes target-language text:
//  the word to tap is picked from the fixture article's own buttons.
//
//  These tests never fail on a screen that did not settle: a capture is taken
//  whatever is on screen and a note is attached, so one slow screen does not lose
//  the rest of the set.
//

import Foundation
import XCTest

final class AppStoreScreenshotTests: XCTestCase {

    /// Waits, in seconds. Live content gets longer than fixtures.
    private enum Wait {
        static let launch: TimeInterval = 30
        static let element: TimeInterval = 15
        static let liveFeed: TimeInterval = 14
        static let liveGloss: TimeInterval = 6
        static let liveSearch: TimeInterval = 8
        static let settle: TimeInterval = 2.5
    }

    override func setUpWithError() throws {
        continueAfterFailure = true
    }

    // MARK: - Screens (run in name order)

    /// For you, the feed-first home, with the live feed's first card.
    @MainActor
    func test01Feed() throws {
        let app = launch()
        XCTAssertTrue(app.buttons["home-account"].waitForExistence(timeout: Wait.launch), "Home did not open")
        pause(Wait.liveFeed)
        capture("01-feed")
    }

    /// A magazine article from the bundled preview pieces (no photos, so no network).
    @MainActor
    func test02Reader() throws {
        let app = launch(extra: ["-test-article-reader", "long"])
        XCTAssertTrue(app.staticTexts["reader-headline"].waitForExistence(timeout: Wait.launch), "Reader did not open")
        pause(Wait.settle)
        capture("02-reader")
    }

    /// A word tapped in that article: the word sheet with its meaning (live gloss).
    @MainActor
    func test03WordTap() throws {
        let app = launch(extra: ["-test-article-reader", "long"])
        let reader = app.scrollViews["article-scroll"]
        XCTAssertTrue(reader.waitForExistence(timeout: Wait.launch), "Reader did not open")
        pause(Wait.settle)
        if let word = firstTappableWord(in: reader) {
            word.tap()
            pause(Wait.liveGloss)
        } else {
            note("No tappable word found in the reader")
        }
        capture("03-word-tap")
    }

    /// Learn: the level, Continue / Mix it up, the practice modules.
    @MainActor
    func test04Learn() throws {
        let app = launch()
        if openLearn(app) { pause(Wait.settle) }
        capture("04-learn")
    }

    /// A mixed practice session over the sample words (Learn, Mix it up).
    @MainActor
    func test05Lesson() throws {
        let app = launch()
        // Home's "Continue lesson" opens the next full lesson; Learn → Mix it up is the fallback.
        let lesson = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Continue lesson")).firstMatch
        if lesson.waitForExistence(timeout: Wait.element) {
            lesson.tap()
            pause(Wait.settle * 3)
        } else if openLearn(app) {
            note("Continue lesson not found; using Mix it up")
            let mix = app.buttons["Mix it up"]
            if mix.waitForExistence(timeout: Wait.element) {
                mix.tap()
                pause(Wait.settle * 3)
            } else {
                note("Mix it up not found")
            }
        }
        capture("05-lesson")
    }

    /// Talk: Kiri's conversation scenarios (bundled list).
    @MainActor
    func test06Kiri() throws {
        let app = launch()
        if openLearn(app) {
            let talk = app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", "Talk,")).firstMatch
            if scrollTo(talk, in: app) {
                talk.tap()
                pause(Wait.settle)
            } else {
                note("Talk tile not found")
            }
        }
        capture("06-kiri")
    }

    /// Smart search with an English query (live results).
    @MainActor
    func test07Search() throws {
        let app = launch()
        let search = app.buttons["Search"]
        if search.waitForExistence(timeout: Wait.launch) {
            search.tap()
            pause(Wait.settle)
            let field = searchField(in: app)
            if field.waitForExistence(timeout: Wait.element) {
                field.tap()
                field.typeText("travel\n")
                pause(Wait.liveSearch)
            } else {
                note("Search field not found")
            }
        } else {
            note("Search button not found")
        }
        capture("07-search")
    }

    /// Profile (Settings), from the home's account menu.
    @MainActor
    func test08Profile() throws {
        let app = launch()
        if openAccountMenu(app) {
            let settings = app.buttons["Settings"]
            if settings.waitForExistence(timeout: Wait.element) {
                settings.tap()
                pause(Wait.settle)
            } else {
                note("Settings not found in the account menu")
            }
        }
        capture("08-profile")
    }

    // MARK: - Helpers

    @MainActor
    private func launch(extra: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = extra + ["-AppleLanguages", "(en)", "-AppleLocale", "en_US", "-screenshots"]
        app.launch()
        return app
    }

    /// The home's account menu (top left since R6): My learning, Learn, Library, Talk, Speak, Settings.
    @MainActor
    private func openAccountMenu(_ app: XCUIApplication) -> Bool {
        let account = app.buttons["home-account"]
        guard account.waitForExistence(timeout: Wait.launch) else {
            note("Account menu button not found")
            return false
        }
        account.tap()
        return true
    }

    @MainActor
    private func openLearn(_ app: XCUIApplication) -> Bool {
        guard openAccountMenu(app) else { return false }
        let learn = app.buttons["Learn"]
        guard learn.waitForExistence(timeout: Wait.element) else {
            note("Learn not found in the account menu")
            return false
        }
        learn.tap()
        let close = app.buttons["Close"]
        guard close.waitForExistence(timeout: Wait.element) else {
            note("Learn did not open")
            return false
        }
        return true
    }

    /// Swipes up until the element is hittable (a few tries).
    @MainActor
    private func scrollTo(_ element: XCUIElement, in app: XCUIApplication) -> Bool {
        guard element.waitForExistence(timeout: Wait.element) else { return false }
        for _ in 0..<4 where !element.isHittable {
            app.swipeUp()
        }
        return element.isHittable
    }

    /// The first on-screen word button of the article body with a few letters to it.
    @MainActor
    private func firstTappableWord(in reader: XCUIElement) -> XCUIElement? {
        let buttons = reader.buttons.allElementsBoundByIndex.prefix(80)
        return buttons.first { button in
            let label = button.label
            return label.count >= 6 && label.allSatisfy(\.isLetter) && button.isHittable
        }
    }

    @MainActor
    private func searchField(in app: XCUIApplication) -> XCUIElement {
        let text = app.textFields.firstMatch
        return text.exists ? text : app.searchFields.firstMatch
    }

    private func pause(_ seconds: TimeInterval) {
        Thread.sleep(forTimeInterval: seconds)
    }

    /// The whole screen, status bar included, kept in the result bundle under `name`.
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
