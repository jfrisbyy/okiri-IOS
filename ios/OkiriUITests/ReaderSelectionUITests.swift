import XCTest

final class ReaderSelectionUITests: XCTestCase {
    @MainActor
    func testTapAndForwardAndReversePhraseDragOpenTheirGlosses() {
        let selections: [(start: String, end: String?, expected: String)] = [
            (start: "nouveau", end: nil, expected: "nouveau"),
            (start: "nouveau", end: "nuit", expected: "nouveau train de nuit"),
            (start: "nuit", end: "nouveau", expected: "nouveau train de nuit")
        ]
        for selection in selections {
            let app = XCUIApplication()
            app.launchArguments = ["-test-article-reader", "short"]
            app.launch()
            let reader = app.scrollViews["article-scroll"]
            XCTAssertTrue(reader.waitForExistence(timeout: 10))
            let start = reader.descendants(matching: .any).matching(identifier: selection.start).firstMatch
            let end = selection.end.map {
                reader.descendants(matching: .any).matching(identifier: $0).firstMatch
            }
            for _ in 0..<3 {
                if start.isHittable, end?.isHittable ?? true { break }
                reader.swipeUp(velocity: .slow)
            }

            XCTAssertTrue(start.isHittable, app.debugDescription)
            if let end {
                XCTAssertTrue(end.isHittable, app.debugDescription)
                start.press(forDuration: 0.65, thenDragTo: end)
            } else {
                start.tap()
            }
            // The header is visible while lookup is pending, including offline.
            let gloss = app.staticTexts["reader-gloss-term"]
            XCTAssertTrue(gloss.waitForExistence(timeout: 8), app.debugDescription)
            XCTAssertEqual(gloss.label, selection.expected)
            app.terminate()
        }
    }
}
