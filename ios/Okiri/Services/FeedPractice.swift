//
//  FeedPractice.swift
//  Okiri
//
//  The feed's pass-2 practice cards, built from data the app already has:
//   • the Today card (pinned first): the next full lesson, reviews due, the level
//     ring and one highlight that changes from day to day;
//   • micro lessons: one concept's one-line rule, one worked example and 3–4 of
//     its authored items, asked in tap formats built by `LessonScheduler` and
//     ending on one typed recall item (D6: recognition AND recall). The concepts
//     are the feed's proving targets first (`FeedProving`), then the selector's
//     own ranking (`LessonPipeline.preview`), so the engine's targeting decides
//     what the feed teaches;
//   • progress cards: a concept mastered through practice, one that slipped
//     ("Needs a refresh", wave 2), the week's words, a level-up.
//  The pure rules (`FeedPractice.highlight`, `.progressMoments`, `.microItems`)
//  take plain values; the `AppStore`-reading builders gather those values. No
//  French is authored here: every French string is a concept's content, an item
//  the learner was seeded or saved, or the skill card's own example.
//

import Foundation

// MARK: - Inputs

/// A concept mastered under the rule (`MasteryRule`), as the Today and progress rules see it.
nonisolated struct FeedMasteredConcept: Hashable, Sendable {
    let id: String
    let name: String
    /// When the rule counted it mastered (`Concept.provenAt`).
    let lastTestedAt: Date
}

/// A concept that slipped after the rule had counted it mastered (wave 2).
nonisolated struct FeedSlippingConcept: Hashable, Sendable {
    let id: String
    let name: String
    /// When it slipped (`Concept.slippedAt`).
    let since: Date
    /// The day key of `since` (one "Needs a refresh" card per slip).
    let sinceDay: String
}

/// What the Today card and progress cards are built from (read from the store).
nonisolated struct FeedPracticeSnapshot: Hashable, Sendable {
    var now: Date
    var dayKey: String
    /// Days since the reference date in the store's calendar (rotates the highlight).
    var dayNumber: Int
    var nextLessonConceptId: String? = nil
    var nextLessonTitle: String? = nil
    var reviewsDue: Int = 0
    var levelFraction: Double = 0
    var levelBadge: String = "—"
    var levelLine: String = ""
    var level: CEFRLevel = .A1
    var streak: Int = 0
    var canMixItUp: Bool = false
    /// Concepts mastered under the rule (placement seeds excluded), most recent first.
    var masteredConcepts: [FeedMasteredConcept] = []
    /// Concepts that slipped ("Needs a refresh"), most recent first.
    var slippingConcepts: [FeedSlippingConcept] = []
    /// Learner-saved words created in the last seven days.
    var wordsSavedThisWeek: Int = 0
    /// Words that reached mastery in the last seven days.
    var wordsLearnedThisWeek: Int = 0
    /// "yyyy-Www" of the current week (one "Your week" card per week).
    var weekKey: String = ""
}

// MARK: - Rules (pure)

nonisolated enum FeedPractice {
    /// The creator a practice card shows (English UI copy).
    static var creator: String { FeedInserts.practiceCreator }

    private static var okiri: FeedSource { FeedSource(creator: creator, platform: .okiri, url: nil) }

    // MARK: Today

    /// Today's highlight. A concept mastered within `Tuning.todayHighlightDays`
    /// leads (the newest one); otherwise the other candidates — the week's words
    /// learned, the week's words saved, a streak of two days or more, an older
    /// mastered concept — take turns, one per day.
    static func highlight(_ snapshot: FeedPracticeSnapshot) -> FeedTodayHighlight? {
        let fresh = snapshot.now.addingTimeInterval(-Double(max(0, Tuning.todayHighlightDays)) * 86_400)
        if let newest = snapshot.masteredConcepts.first(where: { $0.lastTestedAt >= fresh && $0.lastTestedAt <= snapshot.now }) {
            return .conceptMastered(name: newest.name)
        }
        var rotation: [FeedTodayHighlight] = []
        if snapshot.wordsLearnedThisWeek > 0 { rotation.append(.wordsLearned(count: snapshot.wordsLearnedThisWeek)) }
        if snapshot.wordsSavedThisWeek > 0 { rotation.append(.wordsSaved(count: snapshot.wordsSavedThisWeek)) }
        if snapshot.streak >= 2 { rotation.append(.streak(days: snapshot.streak)) }
        if let recent = snapshot.masteredConcepts.first { rotation.append(.conceptMastered(name: recent.name)) }
        guard !rotation.isEmpty else { return nil }
        let index = ((snapshot.dayNumber % rotation.count) + rotation.count) % rotation.count
        return rotation[index]
    }

    /// The Today card for a snapshot: exactly one per day (`today:<day>`).
    static func todayItem(_ snapshot: FeedPracticeSnapshot, language: FeedLanguage) -> FeedItem {
        let today = FeedToday(
            dayKey: snapshot.dayKey,
            nextLessonConceptId: snapshot.nextLessonConceptId,
            nextLessonTitle: snapshot.nextLessonConceptId == nil ? nil : snapshot.nextLessonTitle,
            reviewsDue: max(0, snapshot.reviewsDue),
            levelFraction: min(1, max(0, snapshot.levelFraction.isFinite ? snapshot.levelFraction : 0)),
            levelBadge: snapshot.levelBadge,
            levelLine: snapshot.levelLine,
            streak: max(0, snapshot.streak),
            canMixItUp: snapshot.canMixItUp,
            highlight: highlight(snapshot)
        )
        return FeedItem(id: "today:\(snapshot.dayKey)", kind: .today, topic: .learning, level: nil,
                        title: "Today", source: okiri,
                        why: FeedReason.today.line(language: language, kind: .today), today: today)
    }

    // MARK: Progress

    /// The progress moments worth a card, most important first: a level-up above
    /// the baseline, concepts mastered within `Tuning.feedProgressMasteredDays`
    /// (newest first), concepts that slipped within `Tuning.feedProgressSlippingDays`
    /// ("Needs a refresh", newest first), then the week's words once they reach
    /// `Tuning.feedProgressWeekMinWords`.
    static func progressMoments(_ snapshot: FeedPracticeSnapshot, levelBaseline: CEFRLevel?) -> [FeedProgressMoment] {
        var moments: [FeedProgressMoment] = []
        let levels = CEFRLevel.allCases
        if let baseline = levelBaseline, let now = levels.firstIndex(of: snapshot.level),
           let base = levels.firstIndex(of: baseline), now > base {
            moments.append(.levelUp(snapshot.level))
        }
        let since = snapshot.now.addingTimeInterval(-Double(max(0, Tuning.feedProgressMasteredDays)) * 86_400)
        for concept in snapshot.masteredConcepts where concept.lastTestedAt >= since && concept.lastTestedAt <= snapshot.now {
            moments.append(.conceptMastered(conceptId: concept.id, name: concept.name))
        }
        let slipSince = snapshot.now.addingTimeInterval(-Double(max(0, Tuning.feedProgressSlippingDays)) * 86_400)
        for concept in snapshot.slippingConcepts where concept.since >= slipSince && concept.since <= snapshot.now {
            moments.append(.conceptSlipping(conceptId: concept.id, name: concept.name, sinceDay: concept.sinceDay))
        }
        let words = snapshot.wordsSavedThisWeek + snapshot.wordsLearnedThisWeek
        if words >= max(1, Tuning.feedProgressWeekMinWords) {
            moments.append(.week(saved: snapshot.wordsSavedThisWeek, learned: snapshot.wordsLearnedThisWeek))
        }
        return moments
    }

    /// A stable id per moment, so a seen progress card never comes back.
    static func progressId(_ moment: FeedProgressMoment, weekKey: String) -> String {
        switch moment {
        case .conceptMastered(let id, _): return "progress:mastered:\(id)"
        case .conceptSlipping(let id, _, let day): return "progress:slipping:\(id):\(day)"
        case .week: return "progress:week:\(weekKey)"
        case .levelUp(let level): return "progress:level:\(level.rawValue)"
        }
    }

    /// Progress cards for a snapshot, in importance order.
    static func progressItems(_ snapshot: FeedPracticeSnapshot, levelBaseline: CEFRLevel?,
                              language: FeedLanguage) -> [FeedItem] {
        progressMoments(snapshot, levelBaseline: levelBaseline).map { moment in
            let progress = FeedProgress(moment: moment)
            return FeedItem(id: progressId(moment, weekKey: snapshot.weekKey), kind: .progress, topic: .learning,
                            level: nil, title: progress.headline, source: okiri,
                            why: FeedReason.progress.line(language: language, kind: .progress),
                            progress: progress)
        }
    }

    // MARK: Micro lessons

    /// The authored items a micro lesson may ask, most useful first: due before
    /// not due (soonest first), then new; never a probe, a word still waiting for
    /// its meaning, a mastered card, or a card the learner saved (only seeded
    /// content items — the concept's authored material).
    static func microCandidates(_ gaps: [GapItem], conceptId: String, now: Date) -> [GapItem] {
        gaps.filter {
            $0.conceptId == conceptId && $0.sourceType == .foundation && !$0.isProbe && !$0.needsTranslation
                && !$0.isMastered
                && !$0.frenchWord.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                && !$0.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
        .sorted { a, b in
            let aDue = a.nextReviewAt <= now, bDue = b.nextReviewAt <= now
            if aDue != bDue { return aDue }
            if a.isNew != b.isNew { return !a.isNew }
            if a.nextReviewAt != b.nextReviewAt { return a.nextReviewAt < b.nextReviewAt }
            return a.id < b.id
        }
    }

    /// The tap format an item is asked in: the scheduler's own first format for
    /// its evidence when that is multiple choice or true/false; a typed or
    /// arrange format becomes the tap format of its tier (recall → true/false,
    /// production → multiple choice). Rule-label items stay multiple choice.
    static func tapKind(for gap: GapItem, scheduler: LessonScheduler) -> QuestionKind {
        let kinds = scheduler.kinds(for: gap)
        if let tap = kinds.first(where: { $0 == .multipleChoice || $0 == .trueFalse }) { return tap }
        guard gap.isTestable else { return .multipleChoice }
        return scheduler.level(for: gap) == .recall ? .trueFalse : .multipleChoice
    }

    /// Up to `Tuning.feedMicroLessonMaxItems` questions for the asked gaps,
    /// distractors drawn from `pool` (then the scheduler's English fallbacks).
    /// The last `recallItems` gaps that can be typed are asked as TYPED recall
    /// (`FeedProving.recallPrompt`: a fill-blank, else a translation), so one micro
    /// lesson shows both recognition and recall (D6); the rest stay tap formats,
    /// and the lesson always opens on a tap item.
    static func microItems(asking gaps: [GapItem], pool: [GapItem], optionCount: Int,
                           recallItems: Int = Tuning.feedMicroLessonRecallItems,
                           rng: inout LessonRandom) -> [FeedMicroItem] {
        let scheduler = LessonScheduler()
        let asked = Array(gaps.prefix(max(0, Tuning.feedMicroLessonMaxItems)))
        var typed: [String: FeedTypedPrompt] = [:]
        var wanted = asked.count > 1 ? min(max(0, recallItems), asked.count - 1) : 0
        for gap in asked.dropFirst().reversed() where wanted > 0 {
            if let prompt = FeedProving.recallPrompt(for: gap, rng: &rng) {
                typed[gap.id] = prompt
                wanted -= 1
            }
        }
        var items: [FeedMicroItem] = []
        for gap in asked {
            if let prompt = typed[gap.id] {
                items.append(typedItem(prompt))
                continue
            }
            let kind = tapKind(for: gap, scheduler: scheduler)
            guard let q = scheduler.question(for: gap, kind: kind, variant: 0, role: .target, pool: pool,
                                             optionCount: optionCount, rng: &rng),
                  let item = microItem(from: q) else { continue }
            items.append(item)
        }
        return items
    }

    /// A typed recall prompt as a micro-lesson item.
    static func typedItem(_ prompt: FeedTypedPrompt) -> FeedMicroItem {
        FeedMicroItem(gapId: prompt.gapId, kind: prompt.kind, prompt: prompt.prompt, statement: prompt.statement,
                      options: [], correctIndex: -1, explanation: prompt.explanation, claimedMeaning: nil,
                      typed: prompt)
    }

    /// A tap question as a feed item (a typed one through `FeedProving.typedPrompt`);
    /// nil for any other format or when the right answer is not among the options.
    static func microItem(from q: LessonQuestion) -> FeedMicroItem? {
        switch q.kind {
        case .fillBlank, .translation:
            return FeedProving.typedPrompt(from: q).map(typedItem)
        case .multipleChoice:
            guard let index = q.options.firstIndex(where: { AnswerGrader.optionMatches($0, q.correctAnswer) }) else { return nil }
            return FeedMicroItem(gapId: q.gap.id, kind: .multipleChoice, prompt: q.prompt, statement: "",
                                 options: q.options, correctIndex: index, explanation: q.explanation,
                                 claimedMeaning: nil)
        case .trueFalse:
            let options = ["True", "False"]
            guard let index = options.firstIndex(of: q.correctAnswer) else { return nil }
            return FeedMicroItem(gapId: q.gap.id, kind: .trueFalse, prompt: q.prompt, statement: q.statement,
                                 options: options, correctIndex: index, explanation: q.explanation,
                                 claimedMeaning: q.claimedMeaning)
        default:
            return nil
        }
    }

    /// One micro lesson for a concept, or nil when it has no rule to state or
    /// fewer than `Tuning.feedMicroLessonMinItems` usable authored items.
    static func microLesson(concept: Concept, gaps: [GapItem], teaching: FoundationTeachingContent?,
                            optionCount: Int, now: Date, rng: inout LessonRandom,
                            lookAlikesFirst: Bool = false) -> FeedMicroLesson? {
        // Wave 5: a beginner's lesson leads with look-alike words where the pair has them (`LookAlikeWords`).
        let due = microCandidates(gaps, conceptId: concept.id, now: now)
        let candidates = lookAlikesFirst ? LookAlikeWords.preferring(due) : due
        guard candidates.count >= max(1, Tuning.feedMicroLessonMinItems) else { return nil }
        let asked = Array(candidates.prefix(max(1, Tuning.feedMicroLessonMaxItems)))
        // Distractors come from the concept's other learner-facing items first.
        let askedIds = Set(asked.map { $0.id })
        let others = gaps.filter { !$0.isProbe && !$0.needsTranslation && !askedIds.contains($0.id) && $0.conceptId == concept.id }
            .sorted { $0.id < $1.id }
        let items = microItems(asking: asked, pool: asked + others, optionCount: optionCount, rng: &rng)
        guard items.count >= max(1, Tuning.feedMicroLessonMinItems) else { return nil }

        // The skill card without any example that prints an asked item's sentence
        // or headword (the lesson-10-5 rule, applied to every asked item).
        let withheld = Set(asked.flatMap { [$0.exampleSentence, $0.frenchWord] }
            .map(AnswerGrader.normalize).filter { !$0.isEmpty })
        let card = teaching.map { LessonAssembler.teaching($0, withholding: withheld) }
        let cardRule = card?.rule.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let description = concept.description.trimmingCharacters(in: .whitespacesAndNewlines)
        let rule = cardRule.isEmpty ? description : cardRule
        guard !rule.isEmpty else { return nil }
        let example = card?.examples.first
        let mistake = card?.commonMistake?.trimmingCharacters(in: .whitespacesAndNewlines)
        let readingAid = example.flatMap { example -> ScriptReadingAid? in
            guard let reference = example.sourceReference, let aid = example.reviewedReading,
                  aid.matches(SourceTextCue(reference: reference, text: example.fr), conceptId: concept.id)
            else { return nil }
            return aid
        }
        return FeedMicroLesson(conceptId: concept.id, conceptName: concept.name, rule: rule,
                               exampleFrench: example?.fr, exampleEnglish: example?.en,
                               commonMistake: (mistake?.isEmpty ?? true) ? nil : mistake,
                               items: items, exampleSourceReference: example?.sourceReference, exampleReadingAid: readingAid)
    }

    /// What a missed typed item logs in the mistakes list: what was typed and the answer.
    static func loggedPair(for prompt: FeedTypedPrompt, gap: GapItem, typed: String) -> (given: String, correct: String) {
        var q = LessonQuestion(gap: gap, kind: prompt.kind, prompt: prompt.prompt, correctAnswer: prompt.answer,
                               statement: prompt.statement, hint: prompt.hint)
        q.explanation = prompt.explanation
        return LessonSession.loggedPair(for: q, given: typed)
    }

    /// What a missed micro-lesson item logs in the mistakes list: the lesson's own
    /// rule (`LessonSession.loggedPair`) — for true/false, the meaning the learner
    /// accepted or turned down rather than "True" / "False".
    static func loggedPair(for item: FeedMicroItem, gap: GapItem, optionIndex: Int) -> (given: String, correct: String) {
        let given = item.options.indices.contains(optionIndex) ? item.options[optionIndex] : ""
        let correct = item.options.indices.contains(item.correctIndex) ? item.options[item.correctIndex] : ""
        var q = LessonQuestion(gap: gap, kind: item.kind, prompt: item.prompt, correctAnswer: correct,
                               statement: item.statement, hint: nil)
        q.claimedMeaning = item.claimedMeaning
        return LessonSession.loggedPair(for: q, given: given)
    }

    /// The feed card for a micro lesson (`micro:<concept>:<day>`).
    static func microItem(_ lesson: FeedMicroLesson, level: CEFRLevel?, dayKey: String,
                          language: FeedLanguage) -> FeedItem {
        FeedItem(id: "micro:\(lesson.conceptId):\(dayKey)", kind: .microLesson, topic: .learning, level: level,
                 title: lesson.conceptName, source: okiri,
                 why: FeedReason.microLesson.line(language: language, kind: .microLesson),
                 microLesson: lesson)
    }

    /// "yyyy-Www" (ISO week) for a date in a calendar.
    static func weekKey(for date: Date, calendar: Calendar) -> String {
        var iso = Calendar(identifier: .iso8601)
        iso.timeZone = calendar.timeZone
        let parts = iso.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        let week = parts.weekOfYear ?? 0
        return "\(parts.yearForWeekOfYear ?? 0)-W\(week < 10 ? "0" : "")\(week)"
    }
}

// MARK: - Store-reading builders

extension AppStore {
    /// Everything the Today card and progress cards read, gathered once.
    func feedPracticeSnapshot(now: Date = Date()) -> FeedPracticeSnapshot {
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: now) ?? now.addingTimeInterval(-7 * 86_400)
        let next = nextSmartTargetConcept(now: now)
        let ring = profileSummary(at: now).ring
        // Mastered under the rule (D6), stamped when the rule first counted it.
        let mastered = concepts
            .filter { $0.isProvenMastered }
            .compactMap { concept -> FeedMasteredConcept? in
                guard let proven = concept.provenAt ?? concept.lastTestedAt else { return nil }
                return FeedMasteredConcept(id: concept.id, name: concept.name, lastTestedAt: proven)
            }
            .sorted { $0.lastTestedAt != $1.lastTestedAt ? $0.lastTestedAt > $1.lastTestedAt : $0.id < $1.id }
        // Slipped after the rule counted it (wave 2): "Needs a refresh".
        let slipping = concepts
            .filter { $0.masteryStatus == .slipping }
            .compactMap { concept -> FeedSlippingConcept? in
                guard let since = concept.slippedAt else { return nil }
                return FeedSlippingConcept(id: concept.id, name: concept.name, since: since, sinceDay: dayKey(since))
            }
            .sorted { $0.since != $1.since ? $0.since > $1.since : $0.id < $1.id }
        let saved = gaps.filter {
            !$0.isProbe && $0.sourceType != .foundation && $0.createdAt >= weekAgo && $0.createdAt <= now
        }.count
        let learned = gaps.filter { gap in
            guard !gap.isProbe, let at = gap.masteredAt else { return false }
            return at >= weekAgo && at <= now
        }.count
        let reference = Date(timeIntervalSince1970: 0)
        let dayNumber = calendar.dateComponents([.day], from: calendar.startOfDay(for: reference),
                                                to: calendar.startOfDay(for: now)).day ?? 0
        return FeedPracticeSnapshot(
            now: now,
            dayKey: dayKey(now),
            dayNumber: dayNumber,
            nextLessonConceptId: next?.id,
            nextLessonTitle: next?.name,
            reviewsDue: dueNowCount(at: now),
            levelFraction: ring.fraction,
            levelBadge: ring.badge,
            levelLine: ring.progressLine,
            // The displayed level (full lessons passed, pass 2), not the engine's θ band.
            level: certifiedLevel,
            streak: currentStreak(now: now),
            canMixItUp: !activeGaps.isEmpty,
            masteredConcepts: mastered,
            slippingConcepts: slipping,
            wordsSavedThisWeek: saved,
            wordsLearnedThisWeek: learned,
            weekKey: FeedPractice.weekKey(for: now, calendar: calendar)
        )
    }

    /// Micro lessons, at most `limit`: first for the `proving` concepts the feed is
    /// working to prove (D6 — the ones that still need recognition or more
    /// evidence), then for the concepts the selector ranks highest. A concept the
    /// rule already counts as mastered gets none; one the engine believes but has
    /// not seen proven still does. `teaching` reads a concept's skill card
    /// (injectable: tests have no bundle).
    func feedMicroLessons(limit: Int, now: Date = Date(), proving: [String] = [],
                          teaching injected: ((String) -> FoundationTeachingContent?)? = nil,
                          rng: inout LessonRandom) -> [FeedMicroLesson] {
        guard limit > 0 else { return [] }
        // The active language's skill cards unless a caller injects its own (Codex integration).
        let teaching = injected ?? { self.curriculumTeaching(for: $0) }
        let output = LessonPipeline(store: self).preview(.smart(now: now))
        var ordered = output.rankedConcepts.map { $0.concept }
        // The lesson spine first when the ranking left it out (it always has material).
        if let target = concept(output.targetConceptId), !ordered.contains(where: { $0.id == target.id }) {
            ordered.insert(target, at: 0)
        }
        let first = proving.compactMap { concept($0) }
        let firstIds = Set(first.map { $0.id })
        ordered = first + ordered.filter { !firstIds.contains($0.id) }
        let options = optionCount
        var lessons: [FeedMicroLesson] = []
        for concept in ordered where !concept.isProvenMastered {
            guard lessons.count < limit else { break }
            if let lesson = FeedPractice.microLesson(concept: concept, gaps: gaps(forConcept: concept.id),
                                                     teaching: teaching(concept.id), optionCount: options,
                                                     now: now, rng: &rng, lookAlikesFirst: lookAlikesFirst) {
                lessons.append(lesson)
            }
        }
        return lessons
    }
}
