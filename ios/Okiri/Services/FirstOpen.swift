//
//  FirstOpen.swift
//  Okiri
//
//  Wave 5, "First open: a full, live, easy feed" (pass 3 notes, 8 December 2026), the device half.
//  Pure and view-free; `FeedModel` calls these.
//
//   • The first sessions ask the server's first-open mix (`starter: true`, `starterStage`): the
//     curated A1/A2 starter set, easy discover pieces, a little easy and safe news, broad trending,
//     widening stage by stage as the learner sees more (interest, adjacent and explore grow). The
//     stage is read from how much content the learner has seen in this language (the taste's seen
//     list); past the last stage the ordinary mix runs. Personalisation comes from behaviour only.
//   • Micro lessons from the start, and the very first learning card very easy: while a new
//     learner has not met a learning card yet, a word pack is trimmed to its first
//     `firstOpenFirstPackWords` meaning picks (no typing), so the first answer is a win.
//
//  The server's shares live in `FIRST_OPEN_CONFIG` (backend `_shared/config.ts`); the reverse
//  package adds its own share there per stage. No target-language text here.
//

import Foundation

nonisolated enum FirstOpen {
    /// The first-open stage for a learner who has seen `seenContent` cards in this language; nil once
    /// past the last stage (the ordinary mix).
    static func stage(seenContent: Int, ends: [Int] = Tuning.firstOpenStageEnds) -> Int? {
        for (index, end) in ends.enumerated() where seenContent < end { return index }
        return nil
    }

    /// A pool request during the first sessions asks the first-open mix at its stage (for a learner at
    /// or below `firstOpenMaxLevel`). Otherwise the request is left as it is (FE-15's own
    /// first-request flag stays as it was set).
    static func apply(to inputs: inout PoolFeedInputs, seenContent: Int) {
        // The starter set is A1/A2: a learner placed above it gets the ordinary mix from the start.
        guard inputs.level.order <= Tuning.firstOpenMaxLevel.order, let stage = stage(seenContent: seenContent) else { return }
        inputs.starter = true
        inputs.starterStage = stage
    }

    /// The first session's scripted cards come from the curated starter set (and the easy news and
    /// discover pieces the first-open mix sends), so the composer's level mix cannot put the broader
    /// sources ahead of it; the rest of the mix waits in the pool for the cards after the script. With
    /// too small a starter set (not curated yet for this language and band) the whole pool is used.
    static func scriptedCandidates(_ pool: [FeedItem], scripted: Bool) -> [FeedItem] {
        guard scripted else { return pool }
        let starter = pool.filter { $0.starterBand != nil }
        guard starter.count >= max(1, Tuning.firstOpenScriptedMinStarter) else { return pool }
        return pool.filter { $0.starterBand != nil || $0.kind == .news }
    }

    /// Whether the first learning card of a new learner is still to come: the first sessions, and
    /// no learning card shown yet in this feed.
    static func firstLearningCardPending(seenContent: Int, shown: [FeedItem]) -> Bool {
        stage(seenContent: seenContent) == 0 && !shown.contains { FeedFlow.isLearning($0) }
    }

    /// The very first learning card made very easy: a pack card keeps only its first
    /// `firstOpenFirstPackWords` meaning picks (tap answers, no typing; the pack's own items, in
    /// order). Any other card, or a pack with no tap question, is returned as it is.
    static func easyFirstPack(_ card: FeedItem, words: Int = Tuning.firstOpenFirstPackWords) -> FeedItem {
        guard MicroPackFlow.isPackCard(card), let lesson = card.microLesson else { return card }
        let taps = lesson.items.filter { !$0.isTyped }
        guard !taps.isEmpty, words > 0, taps.count < lesson.items.count || taps.count > words else { return card }
        var easy = card
        easy.microLesson = FeedMicroLesson(conceptId: lesson.conceptId, conceptName: lesson.conceptName, rule: lesson.rule,
                                           exampleFrench: lesson.exampleFrench, exampleEnglish: lesson.exampleEnglish,
                                           commonMistake: lesson.commonMistake, items: Array(taps.prefix(words)))
        return easy
    }

    /// The learning cards the composer may place, with pack cards made easy while the first one is pending.
    static func learningCards(_ cards: [FeedItem], firstPending: Bool) -> [FeedItem] {
        guard firstPending else { return cards }
        return cards.map { easyFirstPack($0) }
    }
}
