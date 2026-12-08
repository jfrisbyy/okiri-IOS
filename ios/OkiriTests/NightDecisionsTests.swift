//
//  NightDecisionsTests.swift
//  OkiriTests
//
//  Wave 3: the owner's 8 December night decisions on the device.
//
//  • Typed answers: colloquial spoken forms are accepted leniently with a note
//    (`.spokenForm`), and the homophones a/à, ou/où and la/là are wrong when swapped
//    (never accent-folded). The French forms below are the grader-side cases from
//    ios/tools/content-staging/b1/flagged-for-human.json, taken from the shipped
//    items they name; nothing is invented. The synthetic "xx" has no rules and keeps
//    plain accent folding.
//  • Pronunciation: MMS-based scoring at the Practice level for every language,
//    never toward level-up.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct NightDecisionsTests {

    private func gap(_ fr: String, en: String = "x", ex: String = "", blank: String? = nil,
                     alts: [String]? = nil, category: GapCategory = .grammar) -> GapItem {
        var g = EngineFixtures.gap("g-\(fr)", concept: nil, category: category)
        g.frenchWord = fr
        g.englishTranslation = en
        g.exampleSentence = ex
        g.blankForm = blank
        g.acceptedAnswers = alts
        return g
    }

    private let fr = GraderLanguageRules.rules(for: TargetLanguageConfig.french.code)
    private let xx = GraderLanguageRules.rules(for: "xx")

    // MARK: Strict homophones (written-homophones .1 .2 .3 .4 .13)

    @Test func swappedHomophonesAreWrongInEveryFormat() {
        // The shipped items, as the content has them (blank, sentence, alts).
        let items: [(GapItem, String, String)] = [
            (gap("elle a faim", ex: "Ma fille a faim.", blank: "a", alts: ["a"]), "a", "à"),
            (gap("à la gare", ex: "Je t'attends à la gare.", blank: "à", alts: ["à"]), "à", "a"),
            (gap("du thé ou du café", ex: "Tu veux du thé ou du café ?", blank: "ou", alts: ["ou"]), "ou", "où"),
            (gap("la ville où", ex: "C'est la ville où je suis né.", blank: "où", alts: ["où"]), "où", "ou"),
            (gap("juste là", ex: "Ton téléphone est juste là, sur la table.", blank: "là", alts: ["là"]), "là", "la"),
        ]
        for (item, right, swapped) in items {
            #expect(AnswerGrader.grade(typed: right, against: item, expected: right, kind: .fillBlank, rules: fr) == .correct)
            #expect(AnswerGrader.grade(typed: swapped, against: item, expected: right, kind: .fillBlank, rules: fr) == .incorrect,
                    "\(swapped) for \(right) is another word")
            #expect(AnswerGrader.grade(typed: swapped.uppercased(), against: item, expected: right, kind: .fillBlank, rules: fr) == .incorrect)
        }
        let whole = gap("juste là", en: "right there")
        #expect(AnswerGrader.grade(typed: "juste la", against: whole, expected: "juste là", kind: .translation, rules: fr) == .incorrect)
        #expect(AnswerGrader.grade(typed: "juste là", against: whole, expected: "juste là", kind: .translation, rules: fr) == .correct)
    }

    @Test func accentSlipsOutsideTheHomophonesStayAccentSlips() {
        let station = gap("à la gare", en: "at the station", category: .vocabulary)
        #expect(AnswerGrader.grade(typed: "à la gâre", against: station, expected: "à la gare", kind: .translation, rules: fr)
                == .closeAccents(expected: "à la gare"))
        let where_ = gap("où", en: "where")
        #expect(AnswerGrader.grade(typed: "oú", against: where_, expected: "où", kind: .translation, rules: fr)
                == .closeAccents(expected: "où"), "a misplaced accent on où is still où")
        #expect(fr.swapsHomophone("ou", "où") && fr.swapsHomophone("la-bas", "là-bas") && !fr.swapsHomophone("oú", "où"))
        #expect(!fr.swapsHomophone("le pain", "la pain"), "a different article is not an accent swap")
    }

    @Test func aLanguageWithoutRulesKeepsPlainAccentFolding() {
        let item = gap("tgt-où", en: "x")
        #expect(xx == .none && xx.spokenForms(of: "tgt est-ce que", standsAlone: true).isEmpty)
        #expect(!xx.swapsHomophone("ou", "où"))
        #expect(AnswerGrader.grade(typed: "tgt-ou", against: item, expected: "tgt-où", kind: .translation, rules: xx)
                == .closeAccents(expected: "tgt-où"))
    }

    // MARK: Spoken forms (interrogative-pronouns.3)

    @Test func theColloquialQuestionIsAcceptedWithANote() {
        // interrogative-pronouns.3 as shipped: blank "Qui est-ce que", alts ["Qui est-ce que", "Qui"].
        let item = gap("qui est-ce que", en: "who (as object)", ex: "Qui est-ce que tu as invité ?",
                       blank: "Qui est-ce que", alts: ["Qui est-ce que", "Qui"])
        let fill = AnswerGrader.grade(typed: "Qui", against: item, expected: "Qui est-ce que", kind: .fillBlank, rules: fr)
        #expect(fill == .spokenForm(expected: "Qui est-ce que"))
        #expect(fill.countsAsCorrect && fill.isNearMiss && fill.reviewGrade(format: .fillBlank, firstTry: true) == .hard)
        #expect(fill.message?.contains("Qui est-ce que") == true)
        #expect(AnswerGrader.grade(typed: "qui", against: item, expected: "qui est-ce que", kind: .translation, rules: fr)
                == .spokenForm(expected: "qui est-ce que"), "the listed alternative is graded as the spoken form it is")
        #expect(AnswerGrader.grade(typed: "Qui est-ce que", against: item, expected: "Qui est-ce que", kind: .fillBlank, rules: fr) == .correct)
        // No rules, no spoken form: the listed alternative is simply accepted, as before.
        #expect(AnswerGrader.grade(typed: "qui", against: item, expected: "qui est-ce que", kind: .translation, rules: xx) == .correct)
    }

    @Test func spokenFormsDropOnlyWhatSpeechDrops() {
        #expect(fr.spokenForms(of: "qui est-ce que", standsAlone: false) == ["qui"])
        #expect(fr.spokenForms(of: "est-ce qu'il vient", standsAlone: true) == ["il vient"])
        #expect(fr.spokenForms(of: "qu'est-ce que tu fais", standsAlone: true).isEmpty, "qu'est-ce que is a fixed form")
        #expect(fr.spokenForms(of: "je ne sais pas", standsAlone: true) == ["je sais pas"])
        #expect(fr.spokenForms(of: "je n'avais jamais vu", standsAlone: true) == ["j'avais jamais vu"])
        #expect(fr.spokenForms(of: "je ne mange", standsAlone: true).isEmpty, "no partner, no dropped ne")
        // plus-que-parfait.7: "avais" in the blank "n'avais" would read "je avais": never a spoken form.
        #expect(fr.spokenForms(of: "n'avais", standsAlone: false).isEmpty)
    }

    @Test func aDroppedNeIsASpokenFormButABrokenElisionIsWrong() {
        let item = gap("je n'avais jamais vu", en: "I had never seen", ex: "Avant ce voyage, je n'avais jamais vu la mer.",
                       blank: "n'avais", alts: ["n'avais"])
        #expect(AnswerGrader.grade(typed: "j'avais jamais vu", against: item, expected: "je n'avais jamais vu",
                                   kind: .translation, rules: fr) == .spokenForm(expected: "je n'avais jamais vu"))
        #expect(AnswerGrader.grade(typed: "avais", against: item, expected: "n'avais", kind: .fillBlank, rules: fr) == .incorrect)
        #expect(AnswerGrader.grade(typed: "je avais jamais vu", against: item, expected: "je n'avais jamais vu",
                                   kind: .translation, rules: fr) == .incorrect)
    }

    // MARK: The whole word in a part-word blank (imperative-with-pronouns.6)

    @Test func theWholeWordTypedIntoAPartWordBlankIsCloseEnough() {
        // imperative-with-pronouns.6 as shipped: "Tu veux essayer ? Vas-y !", blank "Vas".
        let item = gap("vas-y", en: "go ahead", ex: "Tu veux essayer ? Vas-y !", blank: "Vas", alts: ["Vas", "vas"])
        #expect(AnswerGrader.grade(typed: "Vas", against: item, expected: "Vas", kind: .fillBlank, rules: fr) == .correct)
        #expect(AnswerGrader.grade(typed: "Vas-y", against: item, expected: "Vas", kind: .fillBlank, rules: fr) == .closeEnough(expected: "Vas"))
        #expect(AnswerGrader.grade(typed: "va-y", against: item, expected: "Vas", kind: .fillBlank, rules: fr) == .incorrect)
        // Through the lesson's own grading too (LessonSession uses AnswerGrader).
        #expect(AnswerGrader.grade(typed: "vas-y", against: item, expected: "Vas", kind: .fillBlank).countsAsCorrect)
    }

    // MARK: Commas are typing (negation-beyond-pas.9)

    @Test func aCommaBetweenThePartsIsNotADifferentAnswer() {
        let item = gap("je ne bois ni thé ni café", en: "I drink neither tea nor coffee", ex: "Le soir, je ne bois ni thé ni café.",
                       blank: "ni thé ni café", alts: ["ni thé ni café"])
        #expect(AnswerGrader.grade(typed: "ni thé, ni café", against: item, expected: "ni thé ni café", kind: .fillBlank, rules: fr) == .correct)
        #expect(AnswerGrader.grade(typed: "ni the, ni cafe", against: item, expected: "ni thé ni café", kind: .fillBlank, rules: fr)
                == .closeAccents(expected: "ni thé ni café"))
        #expect(AnswerGrader.commaless("ni thé ,  ni café") == "ni thé ni café")
    }

    // MARK: The lesson's feedback for a lenient verdict

    @Test func lenientVerdictsReadAsCloseInTheFeedAndTheLesson() {
        let prompt = FeedTypedPrompt(gapId: "g", conceptId: nil, kind: .fillBlank, prompt: "_____", statement: "", hint: nil,
                                     answer: "qui est-ce que", explanation: nil)
        let verdict = FeedMicroLessonFlow.verdict(typed: FeedTypedAnswer(text: "qui", verdict: .spokenForm(expected: "qui est-ce que")),
                                                  prompt: prompt)
        #expect(verdict.isCorrect && verdict.title.contains("qui est-ce que"))
    }

    // MARK: Pronunciation

    @Test func pronunciationIsMMSPracticeEverywhereAndNeverLevelsUp() {
        for language in [TargetLanguageConfig.french.code, "xx", "ln", "ja"] {
            let policy = PronunciationPolicy.policy(for: language)
            #expect(policy.scorer == .mms && policy.confidence == .practice)
            #expect(!policy.countsTowardLevel && policy.levelEvidenceWeight == 0)
        }
        #expect(PronunciationScorer.allCases == [.mms], "no paid vendor option")
    }
}
