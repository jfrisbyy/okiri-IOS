import Foundation
import XCTest
@testable import Okiri

/// Synthetic logical-string fixtures only. These do not exercise a rendered view or a drag.
final class LanguagePlumbingLayoutTests: XCTestCase {
    func testArabicMixedDirectionLogicalUTF16Selection() {
        let source = "مرحبا 123 ABC عالم"
        let range = NSRange(location: 14, length: 4)
        let swiftRange = Range(range, in: source)
        XCTAssertNotNil(swiftRange)
        XCTAssertEqual(swiftRange.map { String(source[$0]) }, "عالم")
        XCTAssertEqual(source, "مرحبا 123 ABC عالم")
    }

    func testHindiAndAmharicExtendedGraphemeFixtures() {
        // Authored vectors, not Unicode conformance-test data.
        XCTAssertEqual(Array("कि").count, 1)       // consonant + matra
        XCTAssertEqual(Array("क्ष").count, 1)       // consonant + virama + consonant
        XCTAssertEqual(Array("ሀ\u{135D}").count, 1) // fidel + combining mark
    }

    func testJapaneseChineseAndNormalizationPreserveSource() {
        let japanese = "日本語"
        let chinese = "中文"
        XCTAssertEqual(Array(japanese).count, 3)
        XCTAssertEqual(Array(chinese).count, 2)
        XCTAssertEqual(Locale(identifier: "ja").language.languageCode?.identifier, "ja")
        XCTAssertEqual(Locale(identifier: "zh-Hans").language.languageCode?.identifier, "zh")
        let source = "e\u{301}😀 한글"
        let originalUnits = Array(source.utf16)
        let range = Range(NSRange(location: 5, length: 4), in: source)!
        XCTAssertEqual(String(source[range]), "한글")
        XCTAssertNotEqual(originalUnits, Array(source.precomposedStringWithCanonicalMapping.utf16))
        XCTAssertEqual(Array(source.utf16), originalUnits)
    }
}
