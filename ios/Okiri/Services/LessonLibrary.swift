//
//  LessonLibrary.swift
//  Okiri
//
//  The device side of the shared lesson library (wave 2; pass-3 notes, 8 December
//  2026: "Lessons are generated, not hand-built per language", "Comprehension
//  checks on media", "Grading is lenient, with a note"). Pure and view-free:
//
//   • `LessonLibraryCards` decodes a checked library item into the cards the feed
//     already shows — a micro lesson (`FeedMicroLesson`), quick checks
//     (`FeedQuickCheck`, typed recall included), a pack (`LibraryPack`: its words
//     and a drill of micro-lesson items) and a comprehension check (shown as a
//     micro-lesson card) — plus the `GapItem`s its gradable questions need, so
//     every answer goes through the existing evidence path (`recordAnswer`,
//     `AnswerGrader`, the mastery rule). A typed question becomes a
//     `FeedTypedPrompt` graded by `AnswerGrader` exactly as a lesson grades it.
//   • `LenientGrading`: after `AnswerGrader`, a close-enough answer — a listed
//     lenient form, or the whole word typed into a "___-y" blank — is accepted as
//     `.closeEnough(expected:)`, graded `.hard`, with the exact form shown.
//   • `LessonLibraryRequests` builds a need and a learner context: the coverage
//     profile is rounded and capped, never a word list; errors and interests are
//     slugs.
//   • Comprehension checks are recognition evidence only (mastery rule): only a
//     question about a form (role "word") carries a gap; gist and detail answers
//     count the day and feed the check's outcome, nothing else.
//
//  No target-language text is authored here: every target string is the library
//  item's own, generated and checked on the server.
//

import Foundation

// MARK: - Cards

/// A pack from the library: its words or phrases, then a short drill.
nonisolated struct LibraryPack: Hashable, Sendable {
    let itemId: String
    let type: LibraryItemType
    let title: String
    /// Scenario packs: the situation, in the learner's language.
    let scenario: String?
    let entries: [LibraryPackEntry]
    /// The drill, recognition first, then recall (the item's own order).
    let drill: [FeedMicroItem]
    let level: CEFRLevel
    let conceptId: String?
}

/// A comprehension check from the library: 2–3 tap questions about one clip window
/// or article version, shown as a micro-lesson card.
nonisolated struct LibraryComprehensionCheck: Hashable, Sendable {
    let itemId: String
    let sourceRef: String
    let title: String
    let items: [FeedMicroItem]
    let roles: [LibraryQuestionRole?]
    let level: CEFRLevel
}

nonisolated enum LessonLibraryCards {
    /// The stable gap id of one library question (`lib-<item>-<question>`).
    static func gapId(itemId: String, questionId: String) -> String { "lib-\(itemId)-\(questionId)" }

    /// The content id a library gap carries (never matches Foundation content, so a
    /// content refresh leaves it alone).
    static func contentItemId(itemId: String, questionId: String) -> String { "lib:\(itemId):\(questionId)" }

    private static func trimmed(_ s: String?) -> String? {
        let t = s?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return t.isEmpty ? nil : t
    }

    /// The target-language form a question grades, when it has one: a typed
    /// question's answer, else the form it asks about. Gist and detail questions have none.
    static func gradedForm(_ q: LibraryQuestion) -> String? {
        if q.kind.isTyped { return trimmed(q.answer) }
        return trimmed(q.form)
    }

    /// The gaps a library item's gradable questions need: one per question that
    /// grades a target-language form with a meaning (typed recall, a word's meaning
    /// pick, a comprehension "word" question). `category` names the item's concept
    /// category when the store knows it.
    static func gaps(for item: LibraryItem, category: GapCategory?, now: Date) -> [GapItem] {
        let cat = category ?? (item.type.isLesson ? .grammar : .vocabulary)
        return item.questions.compactMap { q -> GapItem? in
            guard let form = gradedForm(q) else { return nil }
            if item.type == .comprehensionCheck && q.role != .word { return nil }
            let meaning = trimmed(q.meaning) ?? (q.kind == .translate ? trimmed(q.statement) : nil)
            guard let meaning else { return nil }
            var example = ""
            var exampleMeaning = ""
            if q.kind == .fillBlank {
                example = q.prompt.replacingOccurrences(of: AnswerGrader.blankToken, with: form)
                exampleMeaning = trimmed(q.hint) ?? ""
            }
            let difficulty = GapDifficulty.okay
            var gap = GapItem(
                id: gapId(itemId: item.id, questionId: q.id),
                frenchWord: form,
                englishTranslation: meaning,
                explanation: trimmed(q.explanation) ?? "",
                exampleSentence: example,
                exampleTranslation: exampleMeaning,
                pronunciation: nil,
                sourceType: .foundation,
                category: cat,
                difficulty: difficulty,
                reviewCount: 0,
                consecutiveCorrect: 0,
                lastReviewedAt: nil,
                nextReviewAt: now,
                masteredAt: nil,
                createdAt: now,
                cefrLevel: item.level,
                easeFactor: 2.5,
                currentInterval: 0,
                irtDifficulty: FoundationContentLoader.irtDifficulty(level: item.level, difficulty: difficulty),
                fsrs: FSRS.makeUnseenState(now: now),
                originalContext: nil,
                confusionLinks: [],
                conceptId: q.conceptId ?? item.conceptId
            )
            if q.kind == .fillBlank { gap.blankForm = form }
            gap.acceptedAnswers = q.accepted.isEmpty ? nil : q.accepted
            gap.isTestable = true
            gap.contentItemId = contentItemId(itemId: item.id, questionId: q.id)
            return gap
        }
    }

    /// A typed question as the feed's typed recall prompt (graded by `AnswerGrader`,
    /// then `LenientGrading`). Nil for a tap question or one without an answer.
    static func typedPrompt(_ q: LibraryQuestion, item: LibraryItem) -> FeedTypedPrompt? {
        guard q.kind.isTyped, let answer = trimmed(q.answer) else { return nil }
        let kind: QuestionKind = q.kind == .fillBlank ? .fillBlank : .translation
        if kind == .fillBlank && !AnswerGrader.hasSingleBlank(q.prompt) { return nil }
        let hint = trimmed(q.hint).flatMap { AnswerGrader.safeHint($0, answer: answer) }
        return FeedTypedPrompt(gapId: gapId(itemId: item.id, questionId: q.id), conceptId: q.conceptId ?? item.conceptId,
                               kind: kind, prompt: q.prompt, statement: trimmed(q.statement) ?? "", hint: hint,
                               answer: answer, explanation: trimmed(q.explanation), closeEnough: q.closeEnough)
    }

    /// One question as a feed micro item: multiple choice, true/false or typed.
    static func microItem(_ q: LibraryQuestion, item: LibraryItem) -> FeedMicroItem? {
        let id = gapId(itemId: item.id, questionId: q.id)
        switch q.kind {
        case .mc:
            guard q.options.count >= 2, let index = q.correctIndex, q.options.indices.contains(index) else { return nil }
            return FeedMicroItem(gapId: id, kind: .multipleChoice, prompt: q.prompt, statement: "", options: q.options,
                                 correctIndex: index, explanation: trimmed(q.explanation), claimedMeaning: nil)
        case .tf:
            guard let truth = q.correct, let statement = trimmed(q.statement) else { return nil }
            // The server may leave a true/false line empty (prompt v2): the app supplies its own.
            return FeedMicroItem(gapId: id, kind: .trueFalse, prompt: trimmed(q.prompt) ?? "True or false?", statement: statement,
                                 options: ["True", "False"], correctIndex: truth ? 0 : 1,
                                 explanation: trimmed(q.explanation), claimedMeaning: trimmed(q.meaning))
        case .fillBlank, .translate:
            return typedPrompt(q, item: item).map(FeedPractice.typedItem)
        }
    }

    /// A library micro lesson (or a full lesson's item set) as the feed's micro lesson.
    /// Nil when it has no rule or any question cannot be shown.
    static func microLesson(from item: LibraryItem) -> FeedMicroLesson? {
        guard item.type.isLesson, let conceptId = item.conceptId, let intro = item.intro,
              let rule = trimmed(intro.rule) else { return nil }
        let items = item.questions.compactMap { microItem($0, item: item) }
        guard items.count == item.questions.count, !items.isEmpty else { return nil }
        let mistake = trimmed(intro.commonMistake)
        return FeedMicroLesson(conceptId: conceptId, conceptName: item.title, rule: rule,
                               exampleFrench: trimmed(intro.example), exampleEnglish: trimmed(intro.exampleMeaning),
                               commonMistake: mistake, items: items)
    }

    /// Every question of an item that works as a stand-alone quick check: a meaning
    /// pick on a form, or a typed recall check.
    static func quickChecks(from item: LibraryItem) -> [FeedQuickCheck] {
        item.questions.compactMap { q -> FeedQuickCheck? in
            let conceptId = q.conceptId ?? item.conceptId
            if let prompt = typedPrompt(q, item: item) {
                return FeedQuickCheck(gapId: prompt.gapId, french: "", options: [], correctIndex: -1,
                                      conceptId: conceptId, recall: prompt)
            }
            guard q.kind == .mc, let form = trimmed(q.form), let index = q.correctIndex,
                  q.options.indices.contains(index), q.options.count >= 2 else { return nil }
            return FeedQuickCheck(gapId: gapId(itemId: item.id, questionId: q.id), french: form, options: q.options,
                                  correctIndex: index, conceptId: conceptId)
        }
    }

    /// A pack's words and drill. Nil for a non-pack item or one whose drill cannot be shown.
    static func pack(from item: LibraryItem) -> LibraryPack? {
        guard item.type.isPack, !item.entries.isEmpty else { return nil }
        let drill = item.questions.compactMap { microItem($0, item: item) }
        guard drill.count == item.questions.count else { return nil }
        return LibraryPack(itemId: item.id, type: item.type, title: item.title, scenario: trimmed(item.scenario),
                           entries: item.entries, drill: drill, level: item.level, conceptId: item.conceptId)
    }

    /// A comprehension check's tap questions. Nil for any other item, a typed
    /// question (a check is tap-only) or one that cannot be shown.
    static func comprehensionCheck(from item: LibraryItem) -> LibraryComprehensionCheck? {
        guard item.type == .comprehensionCheck, let source = item.source,
              item.questions.allSatisfy({ !$0.kind.isTyped }) else { return nil }
        let items = item.questions.compactMap { microItem($0, item: item) }
        guard items.count == item.questions.count, !items.isEmpty else { return nil }
        return LibraryComprehensionCheck(itemId: item.id, sourceRef: source.ref, title: item.title, items: items,
                                         roles: item.questions.map(\.role), level: item.level)
    }

    /// The feed card of a library micro lesson (`lib:<item>`).
    static func microLessonCard(_ lesson: FeedMicroLesson, itemId: String, level: CEFRLevel,
                                language: FeedLanguage) -> FeedItem {
        FeedItem(id: "lib:\(itemId)", kind: .microLesson, topic: .learning, level: level, title: lesson.conceptName,
                 source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                 why: FeedReason.microLesson.line(language: language, kind: .microLesson), microLesson: lesson)
    }

    /// A comprehension check as a feed card (`ccheck:<content item id>:<level>`): an
    /// existing card kind (a micro-lesson card), so the feed can place it as a learning
    /// card. Its "rule" line is the check's title. `conceptId` is the concept its
    /// word question targets, else empty (telemetry carries no concept then).
    static func comprehensionCard(_ check: LibraryComprehensionCheck, contentItemId: String, conceptId: String?,
                                  language: FeedLanguage) -> FeedItem {
        let lesson = FeedMicroLesson(conceptId: conceptId ?? "", conceptName: check.title, rule: check.title,
                                     exampleFrench: nil, exampleEnglish: nil, commonMistake: nil, items: check.items)
        return FeedItem(id: "\(FeedFlow.comprehensionCheckIdPrefix)\(contentItemId):\(check.level.rawValue)", kind: .microLesson, topic: .learning,
                        level: check.level, title: check.title,
                        source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                        why: FeedReason.microLesson.line(language: language, kind: .microLesson), microLesson: lesson)
    }
}

// MARK: - Lenient grading

nonisolated enum LenientGrading {
    /// `AnswerGrader` first (exact, accent slip, accepted alternatives); then, for a
    /// miss, whether the answer is close enough: `.closeEnough(expected:)` shows the
    /// exact form and grades `.hard`.
    static func grade(_ typed: String, prompt: FeedTypedPrompt, gap: GapItem) -> AnswerVerdict {
        let verdict = AnswerGrader.grade(typed: typed, against: gap, expected: prompt.answer, kind: prompt.kind)
        guard !verdict.countsAsCorrect,
              isCloseEnough(typed, prompt: prompt, rules: .rules(forGap: gap)) else { return verdict }   // task #36
        return .closeEnough(expected: prompt.answer)
    }

    /// A listed close-enough form (case, quotes and accents folded), or — in a
    /// fill-blank — the whole word around the blank with the answer in it ("vas-y"
    /// typed into "_____-y"). Never anything that does not contain the answer.
    static func isCloseEnough(_ typed: String, prompt: FeedTypedPrompt,
                              rules: GraderLanguageRules = .authoredContent) -> Bool {
        let t = AnswerGrader.fold(AnswerGrader.normalize(typed))
        guard !t.isEmpty else { return false }
        let answerKey = AnswerGrader.spellingKey(prompt.answer)
        guard !answerKey.isEmpty, AnswerGrader.spellingKey(typed).contains(answerKey) else { return false }
        // A swapped strict homophone ("ou" for "où") is another word, never close enough (wave 3);
        // the rules are the card's language's (task #36).
        let typedNorm = AnswerGrader.normalize(typed)
        for form in prompt.closeEnough where AnswerGrader.fold(AnswerGrader.normalize(form)) == t
            && !rules.swapsHomophone(AnswerGrader.normalize(form), typedNorm) {
            return true
        }
        if prompt.kind == .fillBlank, let word = wordAroundBlank(prompt.prompt) {
            let filled = word.replacingOccurrences(of: AnswerGrader.blankToken, with: prompt.answer)
            if AnswerGrader.fold(AnswerGrader.normalize(filled)) == t,
               !rules.swapsHomophone(AnswerGrader.normalize(filled), typedNorm) { return true }
        }
        return false
    }

    /// The whitespace-delimited word holding the blank, trimmed of sentence
    /// punctuation, when the blank is only PART of it ("_____-y," → "_____-y"); nil
    /// when the blank stands alone.
    static func wordAroundBlank(_ sentence: String) -> String? {
        let edge = CharacterSet(charactersIn: ".,;:!?…\"«»“”()")
        for piece in sentence.split(whereSeparator: { $0.isWhitespace }) where piece.contains(AnswerGrader.blankToken) {
            let word = String(piece).trimmingCharacters(in: edge)
            return word == AnswerGrader.blankToken ? nil : word
        }
        return nil
    }
}

// MARK: - Requests

nonisolated enum LessonLibraryRequests {
    /// A slug the server accepts (concept ids, themes, interests).
    static func isSlug(_ s: String) -> Bool {
        guard !s.isEmpty, s.count <= Tuning.lessonLibraryMaxSlugChars, let first = s.unicodeScalars.first,
              CharacterSet.lowercaseLetters.union(.decimalDigits).contains(first) else { return false }
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyz0123456789_-")
        return s.unicodeScalars.allSatisfy { allowed.contains($0) }
    }

    /// The coverage profile as sent: at most `lessonLibraryCoverageBands` values,
    /// clamped to 0…1 and rounded. Probabilities by band, never words.
    static func coverageProfile(_ textBandKnown: [Double]) -> [Double] {
        let scale = pow(10, Double(max(0, Tuning.lessonLibraryCoverageDecimals)))
        return textBandKnown.prefix(max(0, Tuning.lessonLibraryCoverageBands)).map { p in
            let v = p.isFinite ? min(1, max(0, p)) : 0
            return (v * scale).rounded() / scale
        }
    }

    /// The learner context: the rounded profile, slugs only, newest seen ids first, capped.
    static func learner(coverageByBand: [Double], recurringErrors: [String], interests: [String],
                        seenItemIds: [String]) -> LibraryLearnerContext {
        func slugs(_ list: [String], max: Int) -> [String] {
            var out: [String] = []
            for s in list where isSlug(s) && !out.contains(s) { out.append(s) }
            return Array(out.prefix(Swift.max(0, max)))
        }
        var seen: [String] = []
        for id in seenItemIds where UUID(uuidString: id) != nil && !seen.contains(id.lowercased()) { seen.append(id.lowercased()) }
        return LibraryLearnerContext(coverageByBand: coverageProfile(coverageByBand),
                                     recurringErrors: slugs(recurringErrors, max: Tuning.lessonLibraryMaxErrors),
                                     interests: slugs(interests, max: Tuning.lessonLibraryMaxInterests),
                                     seenItemIds: Array(seen.prefix(max(0, Tuning.lessonLibraryMaxSeenIds))))
    }

    /// A need, keyed by the target language's config (never a literal). Targets are
    /// trimmed, de-duplicated and capped; an over-long one is dropped.
    static func need(_ type: LibraryItemType, language: TargetLanguageConfig, nativeLanguageCode: String,
                     level: CEFRLevel, conceptId: String? = nil, targets: [String] = [], theme: String? = nil,
                     source: LibraryNeedSource? = nil) -> LibraryNeed {
        var clean: [String] = []
        for t in targets {
            let v = t.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !v.isEmpty, v.count <= Tuning.lessonLibraryMaxTargetChars,
                  !clean.contains(where: { $0.lowercased() == v.lowercased() }) else { continue }
            clean.append(v)
        }
        return LibraryNeed(type: type, language: language.code, nativeLanguage: nativeLanguageCode, level: level,
                           conceptId: conceptId.flatMap { isSlug($0) ? $0 : nil },
                           targets: Array(clean.prefix(max(0, Tuning.lessonLibraryMaxTargets))),
                           theme: theme.flatMap { isSlug($0) ? $0 : nil }, source: source)
    }

    /// The source a feed card's comprehension check is written from: a clip's
    /// window (a Short's whole length) or a news summary's original. Nil for any
    /// other card or a window longer than `lessonLibraryCheckMaxWindowSeconds`.
    static func comprehensionSource(for item: FeedItem) -> LibraryNeedSource? {
        if let video = item.video, let window = item.playWindow {
            guard window.duration > 0, window.duration <= Tuning.lessonLibraryCheckMaxWindowSeconds else { return nil }
            return .clip(videoId: video.videoId, start: Int(window.start.rounded(.down)), end: Int(window.end.rounded(.up)))
        }
        if item.kind == .news {
            let parts = item.id.split(separator: ":")
            guard parts.count >= 2, parts[0] == "news", UUID(uuidString: String(parts[1])) != nil else { return nil }
            return .article(originalId: String(parts[1]).lowercased())
        }
        return nil
    }

    /// A stable cache key for a need (its encoded form).
    static func key(_ need: LibraryNeed) -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        return (try? encoder.encode(need)).flatMap { String(data: $0, encoding: .utf8) } ?? "\(need.type.rawValue)"
    }
}

// MARK: - Outcomes

nonisolated enum LessonLibraryOutcomes {
    /// How a served card went, counted from its micro score and its typed verdicts:
    /// close-enough answers are counted apart from exact ones (they weigh less in quality).
    static func outcome(score: FeedMicroScore, typedVerdicts: [AnswerVerdict], report: Bool = false,
                        retained: Bool? = nil) -> LibraryItemOutcome {
        let close = typedVerdicts.filter { if case .closeEnough = $0 { return true }; return false }.count
        let correct = max(0, min(score.correct, score.answered) - close)
        return LibraryItemOutcome(completed: score.isFinished, answered: max(0, score.answered), correct: correct,
                                  closeEnough: close, retained: retained, report: report)
    }
}

// MARK: - Store

extension AppStore {
    /// Adds a library item's gaps to the record (once: an id already there is kept,
    /// with its schedule). No tagging: the item names its concept. Returns how many
    /// were added. Answers on them then go through `recordAnswer` like any lesson item.
    @discardableResult
    func adoptLibraryGaps(for item: LibraryItem, now: Date = Date()) -> Int {
        let category = item.conceptId.flatMap { concept($0)?.category }
        let fresh = LessonLibraryCards.gaps(for: item, category: category, now: now)
        let existing = Set(gaps.map(\.id))
        let added = fresh.filter { !existing.contains($0.id) }
        guard !added.isEmpty else { return 0 }
        gaps.append(contentsOf: added)
        save()
        return added.count
    }
}
