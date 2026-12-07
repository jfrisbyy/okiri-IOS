//
//  LessonCardCopyTests.swift
//  FluentFrenchIOSTests
//
//  The practice question card's footer (redesign, "Fix the blank space"): the
//  skill's one-line rule while a question is open — never beside an open quick
//  check, probe or capstone item — and the item's example sentence once the
//  answer is on screen, unless the question already printed it.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct LessonCardCopyTests {
    private let rule = "French has three words for 'the': le, la and les. Before a vowel, le and la become l'."

    private func block(_ conceptId: String, rule: String? = nil, description: String = "Synthetic concept.") -> ConceptBlock {
        var concept = EngineFixtures.concept(conceptId)
        concept.name = "Articles"
        return ConceptBlock(concept: concept, explanation: description, example: nil, reason: nil,
                            teaching: rule.map { FoundationTeachingContent(rule: $0) })
    }

    private func question(_ kind: QuestionKind, prompt: String = "What does it mean?",
                          statement: String = "", answer: String = "the",
                          role: SelectedItemRole = .review, probe: Bool = false,
                          capstone: Bool = false) -> LessonQuestion {
        let gap = EngineFixtures.gap("g1", concept: "c1")
        return LessonQuestion(gap: gap, kind: kind, prompt: prompt, correctAnswer: answer,
                              statement: statement, role: role, isProbe: probe, isCapstone: capstone)
    }

    @Test func firstSentenceStopsAtTheFirstRealSentenceEnd() {
        #expect(LessonCopy.firstSentence(of: rule) == "French has three words for 'the': le, la and les.")
        // An ellipsis and a lower-case continuation are not sentence ends.
        #expect(LessonCopy.firstSentence(of: "After ne... pas, un becomes de. Next part.")
                == "After ne... pas, un becomes de.")
        #expect(LessonCopy.firstSentence(of: "  One line only  ") == "One line only")
        #expect(LessonCopy.firstSentence(of: "First line\nSecond line") == "First line")
        #expect(LessonCopy.firstSentence(of: "") == "")
    }

    @Test func openQuestionShowsTheTaughtRule() {
        let blocks = [block("c1", rule: rule)]
        let footer = LessonCopy.cardFooter(for: question(.multipleChoice), revealed: false, blocks: blocks)
        #expect(footer == .rule(skill: "Articles", rule: "French has three words for 'the': le, la and les."))
        // No skill card for the concept: nothing to repeat.
        #expect(LessonCopy.cardFooter(for: question(.multipleChoice), revealed: false, blocks: []) == nil)
    }

    @Test func ruleFallsBackToTheSummaryTheSkillCardShowed() {
        let blocks = [block("c1", rule: nil, description: "Stored description. More.")]
        #expect(LessonCopy.cardFooter(for: question(.trueFalse), revealed: false, blocks: blocks)
                == .rule(skill: "Articles", rule: "Stored description."))
        #expect(LessonCopy.cardFooter(for: question(.trueFalse), revealed: false, blocks: blocks,
                                      explanations: ["c1": "AI summary. Second."])
                == .rule(skill: "Articles", rule: "AI summary."))
    }

    @Test func aCheckIsAskedWithoutTheRule() {
        let blocks = [block("c1", rule: rule)]
        #expect(LessonCopy.cardFooter(for: question(.multipleChoice, role: .checkIn), revealed: false, blocks: blocks) == nil)
        #expect(LessonCopy.cardFooter(for: question(.multipleChoice, probe: true), revealed: false, blocks: blocks) == nil)
        #expect(LessonCopy.cardFooter(for: question(.multipleChoice, capstone: true), revealed: false, blocks: blocks) == nil)
        #expect(LessonCopy.cardFooter(for: question(.match), revealed: false, blocks: blocks) == nil)
    }

    @Test func revealedQuestionShowsTheWordInContext() {
        let blocks = [block("c1", rule: rule)]
        #expect(LessonCopy.cardFooter(for: question(.multipleChoice), revealed: true, blocks: blocks)
                == .context(sentence: "g1-fr example", translation: "g1-en example"))
        // Once answered, even a quick check may show its example.
        #expect(LessonCopy.cardFooter(for: question(.multipleChoice, role: .checkIn), revealed: true, blocks: blocks)
                == .context(sentence: "g1-fr example", translation: "g1-en example"))
    }

    @Test func contextIsNotRepeatedWhenTheQuestionPrintedIt() {
        let blocks = [block("c1", rule: rule)]
        // A fill-blank and an arrange are the sentence: the rule stays.
        #expect(LessonCopy.cardFooter(for: question(.fillBlank), revealed: true, blocks: blocks)
                == .rule(skill: "Articles", rule: "French has three words for 'the': le, la and les."))
        #expect(LessonCopy.contextFooter(for: question(.arrange)) == nil)
        // A translation whose answer is the example sentence.
        #expect(LessonCopy.contextFooter(for: question(.translation, statement: "g1-en example",
                                                       answer: "G1-fr example.")) == nil)
        // A cloze example has nothing to show.
        var cloze = question(.multipleChoice)
        cloze = LessonQuestion(gap: { var g = cloze.gap; g.exampleSentence = "___ gare"; return g }(),
                               kind: .multipleChoice, prompt: "?", correctAnswer: "the")
        #expect(LessonCopy.contextFooter(for: cloze) == nil)
    }
}
