//
//  PackReview.swift
//  Okiri
//
//  FE-15 (wave 3 follow-up, "a graded review path for pack words"): the words a learner
//  met in micro packs come back as a GRADED review card, so they can be proven. Each
//  word needs recognition AND recall, on two separate days (FE-6's word-level rule):
//  a word not yet recognised gets a meaning pick; one recognised on an earlier day
//  gets a typed recall from its meaning. A card holds up to `packReviewWordsPerCard`
//  words, so one learning slot books several graded word answers (the swipe review is
//  a self-report and never proves a word).
//
//  The questions are built from the words' own gaps (`MicroPackFlow.wordChecks`: the
//  library item's text; nothing here authors target-language content). The card is a
//  micro-lesson card (`packreview:<day>:<first lemma id>`), so no new view: answers go
//  through `FeedModel.answerMicroLesson(…)` / `answerMicroLessonTyped(…)` →
//  `AppStore.recordAnswer` on the stamped gap → graded word evidence.
//
//  Pure and view-free.
//

import Foundation

nonisolated enum PackReview {
    /// Every review card's id starts with this.
    static let cardIdPrefix = "packreview:"

    static func isReviewCard(_ item: FeedItem) -> Bool {
        item.kind == .microLesson && item.id.hasPrefix(cardIdPrefix)
    }

    /// Split graded pack-word checks (`MicroPackFlow.wordChecks`, most recently met first)
    /// into review cards of up to `packReviewWordsPerCard` words; a remainder below
    /// `packReviewMinWords` stays as single checks.
    static func split(_ checks: [FeedItem], day: Int, language: FeedLanguage)
        -> (cards: [FeedItem], singles: [FeedItem]) {
        let per = max(1, Tuning.packReviewWordsPerCard)
        var cards: [FeedItem] = []
        var rest = checks.filter(MicroPackFlow.isPackWordCheck)
        while rest.count >= max(1, Tuning.packReviewMinWords) && cards.count < max(0, Tuning.packReviewCardsMax) {
            let chunk = Array(rest.prefix(per))
            rest.removeFirst(chunk.count)
            if let card = card(chunk, day: day, language: language) { cards.append(card) }
        }
        return (cards, rest)
    }

    /// One review card from graded pack-word checks: a meaning pick stays a pick, a typed
    /// recall stays a typed recall; recognition first, then recall.
    static func card(_ checks: [FeedItem], day: Int, language: FeedLanguage) -> FeedItem? {
        var items: [FeedMicroItem] = []
        var lemmaIds: [Int] = [], counts: [Int] = [], bands: [Int] = []
        var forms: [String: Int] = [:]
        let ordered = checks.filter { $0.quickCheck?.recall == nil } + checks.filter { $0.quickCheck?.recall != nil }
        for check in ordered {
            guard let quick = check.quickCheck else { continue }
            if let recall = quick.recall {
                items.append(FeedMicroItem(gapId: quick.gapId, kind: recall.kind, prompt: recall.prompt,
                                           statement: recall.statement, options: [], correctIndex: -1,
                                           explanation: recall.explanation, claimedMeaning: nil, typed: recall))
            } else {
                guard quick.options.indices.contains(quick.correctIndex) else { continue }
                items.append(FeedMicroItem(gapId: quick.gapId, kind: .multipleChoice,
                                           prompt: "What does “\(quick.french)” mean?", statement: "",
                                           options: quick.options, correctIndex: quick.correctIndex,
                                           explanation: quick.options[quick.correctIndex], claimedMeaning: nil))
            }
            if let lex = check.lex {
                for (i, id) in lex.lemmaIds.enumerated() where !lemmaIds.contains(id) {
                    lemmaIds.append(id)
                    counts.append(1)
                    bands.append(lex.bands.indices.contains(i) ? lex.bands[i] : 1)
                }
                forms.merge(lex.forms) { a, _ in a }
            }
        }
        guard !items.isEmpty, let first = lemmaIds.first else { return nil }
        let lesson = FeedMicroLesson(conceptId: "", conceptName: "Words to keep",
                                     rule: "A quick check on words from your packs. Get them right on two days to make them yours.",
                                     exampleFrench: nil, exampleEnglish: nil, commonMistake: nil, items: items)
        var item = FeedItem(id: "\(cardIdPrefix)\(day):\(first)", kind: .microLesson, topic: .learning,
                            level: checks.first?.level, title: lesson.conceptName,
                            source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                            why: FeedReason.metWord.line(language: language, kind: .microLesson), microLesson: lesson)
        item.lex = FeedLexProfile(lemmaIds: lemmaIds, counts: counts, bands: bands, forms: forms, wps: nil, sps: nil)
        return item
    }

    /// The library item a pack gap belongs to (`lib-<item id>-<question or word>`).
    static func itemId(ofGap id: String) -> String? {
        guard id.hasPrefix("lib-"), let dash = id.lastIndex(of: "-") else { return nil }
        let start = id.index(id.startIndex, offsetBy: 4)
        guard start < dash else { return nil }
        return String(id[start..<dash])
    }

    /// Same-day recognition for words met TODAY in a pack card the learner has seen, that no
    /// graded answer has recognised yet (the pack's drill asks only some of its words): a
    /// meaning pick, so tomorrow's recall can complete the two-day proof. Built from the
    /// word's own gap, as `MicroPackFlow.wordChecks` does; one graded check a word a day.
    static func sameDayChecks(gaps: [GapItem], model: VocabularyModel, day: Int, calendar: Calendar,
                              seenPack: (String) -> Bool, language: FeedLanguage, limit: Int) -> [FeedItem] {
        guard limit > 0 else { return [] }
        let packGaps = gaps.filter { $0.id.hasPrefix("lib-") && $0.lemmaId != nil && $0.frequencyBand != nil }
        var rng = LessonRandom(seed: UInt64(max(0, day)) &* 104_729 &+ 7)
        var out: [FeedItem] = []
        var lemmas = Set<Int>()
        for gap in packGaps.sorted(by: { ($0.createdAt, $0.id) > ($1.createdAt, $1.id) }) where out.count < limit {
            guard let lemmaId = gap.lemmaId, let band = gap.frequencyBand, !lemmas.contains(lemmaId),
                  VocabularyDay.number(of: gap.createdAt, calendar: calendar) == day, !model.isProven(lemmaId),
                  let item = itemId(ofGap: gap.id),
                  [MicroPackKind.word, .phrase, .scenario].contains(where: { seenPack(MicroPackFlow.cardId(kind: $0, itemId: item)) }) else { continue }
            let record = model.record(for: lemmaId)
            if record?.observations.last?.day == day || record?.recognitionDays.isEmpty == false { continue }
            guard var check = FeedInserts.quickCheck(for: gap, meaningPool: packGaps, rng: &rng) else { continue }
            check.conceptId = nil
            var card = FeedItem(id: "check:\(gap.id)\(MicroPackFlow.recognitionCheckSuffix)", kind: .quickCheck, topic: .learning,
                                level: gap.cefrLevel, title: gap.frenchWord,
                                source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                                quickCheck: check, why: FeedReason.metWord.line(language: language, kind: .quickCheck))
            card.lex = FeedLexProfile(lemmaIds: [lemmaId], counts: [1], bands: [band],
                                      forms: [MicroPackFlow.normalized(gap.frenchWord): lemmaId], wps: nil, sps: nil)
            lemmas.insert(lemmaId)
            out.append(card)
        }
        return out
    }

    /// The planner's view of a review card: the review stack, drilling its lemmas, booking
    /// recognition and recall. Nil for any other card.
    static func candidate(_ item: FeedItem) -> LearningCardCandidate? {
        guard isReviewCard(item), let lesson = item.microLesson else { return nil }
        var kinds: Set<MasteryEvidenceKind> = []
        for question in lesson.items { kinds.insert(question.isTyped ? .recall : .recognition) }
        return LearningCardCandidate(id: item.id, kind: .reviewStack, lemmaIds: item.lex?.lemmaIds ?? [],
                                     evidenceKinds: kinds, level: item.level)
    }
}
