import Testing
@testable import Okiri

struct SupportDraftTests {
    @Test func emptyAndOversizedDraftsCannotBeShared() {
        #expect(SupportDraft(category: .bug, text: "  \n  ").report == nil)
        #expect(SupportDraft(category: .language, text: String(repeating: "a", count: 1001)).report == nil)
    }

    @Test func aReportOnlyIncludesReviewedTextCategoryAndBuild() {
        let draft = SupportDraft(category: .safety, text: "  Incorrect answer\nSecond line  ")
        #expect(draft.report == "Okiri • Safety\n\(LegalLinks.versionLine())\n\nIncorrect answer\nSecond line")
    }
}
