//
//  FeedProving.swift
//  Okiri
//
//  The For you feed as a full path (owner decision D6): the cards that let a
//  learner who only scrolls PROVE a concept under the mastery rule
//  (`MasteryRule`), and so level up exactly as a learner who takes full lessons.
//
//   • Proving targets: the concepts of the learner's band the rule does not
//     count yet, closest to mastery first, each with the requirement it misses
//     (recognition, recall, a productive use, another day, more evidence).
//   • Typed recall: a fill-blank on one of the concept's authored example
//     sentences, or a translation of its meaning into French — the lesson's own
//     question (`LessonScheduler`), graded by the lesson's own grader
//     (`AnswerGrader`). Micro lessons end on one; recall quick checks are one.
//   • Say it: one of the concept's authored example sentences, shown in English;
//     the learner says it in French and the transcript is compared with the
//     authored line (`SayItGrader`) for light feedback. Say it is practice, not
//     scoring (pass 3): it proves nothing, so a Say-it card carries no proving
//     tag. A productive use comes from a typed answer or from correct use in a
//     Talk or Text scene (`FeedScenes`).
//   • Refreshers: a concept the rule once counted mastered (`Concept.provenAt`)
//     that later errors took back ("Mastery can go backwards; the level can't")
//     is a proving target again; its cards say so as a refresher, never as a
//     loss.
//
//  Pure rules take plain values; the `AppStore` builders gather them. No French
//  is authored here: every French string is a concept's authored item.
//

import Foundation

// MARK: - Targets

/// One concept as the proving rules see it.
nonisolated struct FeedProvingCandidate: Hashable, Sendable {
    let conceptId: String
    let level: CEFRLevel
    /// What the concept still needs (`MasteryRule.needs`); empty once mastered.
    let needs: [MasteryRequirement]
    /// The engine's estimate (alpha / (alpha + beta)).
    let mastery: Double
    /// Every correct answer so far landed today: "another day" cannot be met today.
    let provedOnlyToday: Bool
    /// The rule counted it mastered once and it slipped since: a refresher.
    var wasProven: Bool = false
    /// Whether the prerequisite recognition happened before today's review window.
    var recallAllowedToday: Bool = true
}

/// A concept the feed works to prove, and the requirement its cards serve.
nonisolated struct FeedProvingTarget: Hashable, Sendable {
    let conceptId: String
    /// The requirement this load's cards aim at (the first one the feed can serve).
    let requirement: MasteryRequirement
    let needs: [MasteryRequirement]
    /// A concept proven once that slipped back to learning: its cards are refreshers.
    var isRefresher: Bool = false
    var recallAllowedToday: Bool = true

    var tag: FeedProvingTag { FeedProvingTag(conceptId: conceptId, requirement: requirement) }
}

/// A typed answer the learner gave and how it was graded.
nonisolated struct FeedTypedAnswer: Hashable, Sendable {
    let text: String
    let verdict: AnswerVerdict
}

/// How a Say-it attempt compares with the concept's line.
nonisolated struct FeedSayItResult: Hashable, Sendable {
    /// The word-by-word comparison with the authored line.
    let comparison: ShadowingResult
    /// The concept's target form (or an accepted alternative) was said, in order.
    let saidTargetForm: Bool

    /// A match: the line said well enough AND its target form said.
    var isMatch: Bool { comparison.band == .match && saidTargetForm }
}

nonisolated enum FeedProving {
    /// The requirements a feed card can serve, in the order the feed serves them.
    /// A placement seed's verification is the check-ins' job; the estimate and
    /// "another day" are served by any answered card.
    static let servable: [MasteryRequirement] = [.recognition, .recall, .productive, .anotherDay, .estimate]

    /// The concepts to prove, at most `limit`, closest to mastery first: fewest
    /// requirements left, then the engine's estimate, then id. A concept whose only
    /// gap is "another day" while every answer landed today waits for tomorrow —
    /// a card today could not meet it. A concept nothing has observed yet is not a
    /// proving target: it is taught first (the selector's micro lessons).
    static func targets(_ candidates: [FeedProvingCandidate], limit: Int) -> [FeedProvingTarget] {
        guard limit > 0 else { return [] }
        let eligible = candidates.compactMap { c -> (FeedProvingCandidate, MasteryRequirement)? in
            let open = c.needs.filter { servable.contains($0) }
            guard !open.isEmpty, !c.needs.contains(.verification) else { return nil }
            let usable = c.provedOnlyToday ? open.filter { $0 != .anotherDay } : open
            guard let first = servable.first(where: { usable.contains($0) }) else { return nil }
            return (c, first)
        }
        return eligible
            .sorted { a, b in
                if a.0.needs.count != b.0.needs.count { return a.0.needs.count < b.0.needs.count }
                if a.0.mastery != b.0.mastery { return a.0.mastery > b.0.mastery }
                return a.0.conceptId < b.0.conceptId
            }
            .prefix(limit)
            .map { FeedProvingTarget(conceptId: $0.0.conceptId, requirement: $0.1, needs: $0.0.needs,
                                     isRefresher: $0.0.wasProven, recallAllowedToday: $0.0.recallAllowedToday) }
    }

    // MARK: Typed recall

    /// The typed recall question for an authored item: a fill-blank when the item
    /// can be blanked (`LessonScheduler.isBlankable`), else a translation into French
    /// when it can be typed (`LessonScheduler.isProducible`), else nil. Built by the
    /// lesson's own scheduler, so the feed asks exactly what a lesson would.
    static func recallPrompt(for gap: GapItem, rng: inout LessonRandom) -> FeedTypedPrompt? {
        guard !gap.isProbe, !gap.needsTranslation, gap.isTestable else { return nil }
        let kind: QuestionKind
        if LessonScheduler.isBlankable(gap) {
            kind = .fillBlank
        } else if LessonScheduler.isProducible(gap) {
            kind = .translation
        } else {
            return nil
        }
        let scheduler = LessonScheduler()
        guard let q = scheduler.question(for: gap, kind: kind, pool: [gap], optionCount: 0, rng: &rng),
              q.kind == kind else { return nil }
        return typedPrompt(from: q)
    }

    /// A lesson's typed question as a feed prompt; nil for any other format.
    static func typedPrompt(from q: LessonQuestion) -> FeedTypedPrompt? {
        guard q.kind == .fillBlank || q.kind == .translation,
              !q.correctAnswer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
        return FeedTypedPrompt(gapId: q.gap.id, conceptId: q.gap.conceptId, kind: q.kind, prompt: q.prompt,
                               statement: q.statement, hint: q.hint, answer: q.correctAnswer,
                               explanation: q.explanation)
    }

    /// Grade a typed answer as a lesson does (`AnswerGrader`), then leniently: an
    /// answer that is close enough is accepted with the exact form shown
    /// (`LenientGrading`, owner decision 8 December 2026).
    static func grade(_ typed: String, prompt: FeedTypedPrompt, gap: GapItem) -> AnswerVerdict {
        LenientGrading.grade(typed, prompt: prompt, gap: gap)
    }

    /// The feed card for a typed recall check (`recall:<gap>:<day>`, one per item per day).
    /// A refresher's card says so (`FeedReason.refresher`).
    static func recallCheckItem(_ prompt: FeedTypedPrompt, title: String, level: CEFRLevel?, dayKey: String,
                                tag: FeedProvingTag?, language: FeedLanguage, refresher: Bool = false) -> FeedItem {
        let check = FeedQuickCheck(gapId: prompt.gapId, french: "", options: [], correctIndex: -1,
                                   conceptId: prompt.conceptId, recall: prompt)
        let reason: FeedReason = tag == nil ? .metWord : (refresher ? .refresher : .proving)
        return FeedItem(id: "recall:\(prompt.gapId):\(dayKey)", kind: .quickCheck, topic: .learning, level: level,
                        title: title, source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                        quickCheck: check, why: reason.line(language: language, kind: .quickCheck), proving: tag)
    }

    // MARK: Say it

    /// The Say-it line for an authored item: its example sentence (at most
    /// `Tuning.feedSayItMaxWords` words) with its English, when the sentence holds
    /// the item's target form; nil otherwise. Target forms are the item's blank and
    /// its accepted alternatives — the content's own variants, never generated ones.
    static func sayIt(for gap: GapItem, conceptName: String) -> FeedSayIt? {
        guard let conceptId = gap.conceptId, gap.sourceType == .foundation, !gap.isProbe, gap.isTestable,
              !gap.needsTranslation else { return nil }
        let line = gap.exampleSentence.trimmingCharacters(in: .whitespacesAndNewlines)
        let english = gap.exampleTranslation.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !line.isEmpty, !english.isEmpty else { return nil }
        let words = ShadowingScorer.parts(of: line)
        guard !words.isEmpty, words.count <= max(1, Tuning.feedSayItMaxWords) else { return nil }
        let blank = AnswerGrader.blankForm(for: gap)
        guard AnswerGrader.highlightRange(of: blank, in: line) != nil else { return nil }
        var forms: [String] = []
        var seen = Set<String>()
        for form in [blank] + (gap.acceptedAnswers ?? []) {
            let trimmed = form.trimmingCharacters(in: .whitespacesAndNewlines)
            let key = ShadowingScorer.parts(of: trimmed).joined(separator: " ")
            guard !key.isEmpty, seen.insert(key).inserted else { continue }
            forms.append(trimmed)
        }
        return FeedSayIt(conceptId: conceptId, conceptName: conceptName, gapId: gap.id, english: english,
                         line: line, targetForms: forms)
    }

    /// The feed card for a Say-it line (`sayit:<gap>:<day>`), shown as a speaking prompt.
    /// Practice, not proof: the feed builds it with no proving tag.
    static func sayItItem(_ sayIt: FeedSayIt, level: CEFRLevel?, dayKey: String, tag: FeedProvingTag?,
                          language: FeedLanguage) -> FeedItem {
        let reason: FeedReason = tag == nil ? .speaking : .proving
        return FeedItem(id: "sayit:\(sayIt.gapId):\(dayKey)", kind: .speakPrompt, topic: .learning, level: level,
                        title: sayIt.english,
                        source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                        why: reason.line(language: language, kind: .speakPrompt), sayIt: sayIt, proving: tag)
    }
}

// MARK: - Say-it grading

nonisolated enum SayItGrader {
    /// Compare a recognised attempt with a Say-it line: the shadowing scorer's word
    /// alignment, plus whether one of the concept's target forms was said whole and
    /// in order. Accents, case and punctuation fold as the scorer folds them.
    static func grade(attempt: String, sayIt: FeedSayIt) -> FeedSayItResult {
        let comparison = ShadowingScorer.score(attempt: attempt, target: sayIt.line)
        let said = ShadowingScorer.parts(of: attempt)
        let hit = sayIt.targetForms.contains { form in
            containsRun(ShadowingScorer.parts(of: form), in: said)
        }
        return FeedSayItResult(comparison: comparison, saidTargetForm: hit)
    }

    /// Whether `run` occurs contiguously in `words`.
    static func containsRun(_ run: [String], in words: [String]) -> Bool {
        guard !run.isEmpty, run.count <= words.count else { return false }
        for start in 0...(words.count - run.count) where Array(words[start..<(start + run.count)]) == run {
            return true
        }
        return false
    }
}

// MARK: - Store-reading builders

extension AppStore {
    /// A clean, displayed assistance occurrence is a practice signal. Matching against the
    /// original saved card keeps a different expression in the same skill from resolving it.
    func pendingSpeakPractice(at now: Date) -> [(origin: SpeakEvidenceOrigin, conceptID: String, gap: GapItem?)] {
        let receipts = activePackSpeakReceipts.filter { $0.origin.occurredAt <= now }
        var retrieved: [String: Date] = [:]
        for receipt in receipts {
            for link in receipt.independentLibraryMatches where eligibleJournalCard(for: link) != nil {
                let at = receipt.origin.occurredAt
                retrieved[link.gapID] = max(retrieved[link.gapID] ?? at, at)
            }
        }
        var needs: [(SpeakEvidenceOrigin, String, GapItem?)] = []
        let today = dayKey(now)
        for receipt in receipts {
            for occurrence in receipt.blockedMatches ?? [] where occurrence.failed == [.g11Assisted] {
                let skill = occurrence.conceptId
                let links = (receipt.origin.libraryMatches ?? []).filter { $0.conceptId == skill && $0.range == occurrence.range }
                if links.isEmpty {
                    if let concept = concept(skill),
                       !concept.proof.recallDays.contains(where: { $0 > receipt.origin.dayKey && $0 <= today }) {
                        needs.append((receipt.origin, skill, nil))
                    }
                }
                for link in links {
                    guard let gap = eligibleJournalCard(for: link),
                          (gap.lastIndependentRecallAt ?? .distantPast) < receipt.origin.occurredAt,
                          (retrieved[gap.id] ?? .distantPast) < receipt.origin.occurredAt else { continue }
                    needs.append((receipt.origin, skill, gap))
                }
            }
        }
        return needs
    }

    /// The proving candidates: teachable concepts that count toward the level, at or
    /// below the displayed level's band, that some answer has already touched.
    func feedProvingCandidates(now: Date = Date()) -> [FeedProvingCandidate] {
        let band = certifiedLevel
        let today = dayKey(now)
        let teachable = teachableConceptIds(now: now)
        return concepts.compactMap { concept -> FeedProvingCandidate? in
            guard concept.state != .neverObserved, teachable.contains(concept.id),
                  Tuning.countsTowardLevel(concept.category), concept.cefrLevel.order <= band.order else { return nil }
            let needs = MasteryRule.needs(concept)
            guard !needs.isEmpty else { return nil }
            let days = concept.proof.correctDays
            return FeedProvingCandidate(conceptId: concept.id, level: concept.cefrLevel, needs: needs,
                                        mastery: concept.mastery,
                                        provedOnlyToday: !days.isEmpty && days == [today],
                                        wasProven: concept.provenAt != nil,
                                        recallAllowedToday: concept.proof.days(.recognition).contains { $0 < today })
        }
    }

    /// The concepts the feed works to prove this load (`FeedProving.targets`).
    func feedProvingTargets(now: Date = Date(), limit: Int = Tuning.feedProvingTargetsPerLoad) -> [FeedProvingTarget] {
        FeedProving.targets(feedProvingCandidates(now: now), limit: limit)
    }

    /// Typed recall checks for the proving targets: one per target in turn (round
    /// robin), from the concept's authored items in the micro lesson's order (due
    /// first, then new), at most `limit`.
    func feedRecallChecks(targets: [FeedProvingTarget], limit: Int = Tuning.feedRecallCheckPoolSize,
                          now: Date = Date(), language: FeedLanguage = .default,
                          rng: inout LessonRandom) -> [FeedItem] {
        guard limit > 0, currentTargetLanguage.code == language.code else { return [] }
        let day = dayKey(now)
        var due: [String: (gap: GapItem, origin: SpeakEvidenceOrigin)] = [:]
        let needs = language.readiness.offersConceptCards ? pendingSpeakPractice(at: now) : []
        for need in needs {
            guard let gap = need.gap, gap.nextReviewAt <= now, !gap.isProbe, !gap.needsTranslation,
                  LessonScheduler.isProducible(gap), !gap.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                  let skill = concept(need.conceptID), skill.productive, !skill.isProvisional,
                  skill.cefrLevel.order <= certifiedLevel.order,
                  skill.proof.recognitionDays.contains(where: { $0 < day }),
                  due[gap.id].map({ $0.origin.occurredAt >= need.origin.occurredAt }) != true else { continue }
            due[gap.id] = (gap, need.origin)
        }
        let ordered = due.values.map(\.gap).sorted { ($0.nextReviewAt, $0.id) < ($1.nextReviewAt, $1.id) }
        var exactByConcept: [String: [GapItem]] = [:]
        for gap in ordered {
            if let skill = gap.conceptId { exactByConcept[skill, default: []].append(gap) }
        }
        var remaining = Set(exactByConcept.keys)
        var queues: [(FeedProvingTarget, [GapItem])] = targets.map { target in
            if let exact = exactByConcept[target.conceptId] {
                remaining.remove(target.conceptId)
                return (target, exact)
            }
            return (target, FeedPractice.microCandidates(gaps(forConcept: target.conceptId), conceptId: target.conceptId, now: now))
        }
        // An individually owed expression can still be due after the wider skill has enough proof.
        for id in remaining.sorted() {
            queues.append((FeedProvingTarget(conceptId: id, requirement: .recall, needs: [.recall]), exactByConcept[id] ?? []))
        }
        var out: [FeedItem] = []
        var progressed = true
        while out.count < limit && progressed {
            progressed = false
            for index in queues.indices where out.count < limit {
                while let gap = queues[index].1.first {
                    queues[index].1.removeFirst()
                    guard var prompt = FeedProving.recallPrompt(for: gap, rng: &rng) else { continue }
                    prompt.practiceOrigin = due[gap.id]?.origin
                    let target = queues[index].0
                    let concept = concept(target.conceptId)
                    let tag = prompt.practiceOrigin == nil ? target.tag : FeedProvingTag(conceptId: target.conceptId, requirement: .recall)
                    out.append(FeedProving.recallCheckItem(prompt, title: concept?.name ?? gap.frenchWord,
                                                           level: concept?.cefrLevel, dayKey: day,
                                                           tag: tag, language: language,
                                                           refresher: target.isRefresher))
                    progressed = true
                    break
                }
            }
        }
        // Keep the round-robin cap shared across the same concepts when a recall
        // is waiting for a later day, so it cannot expand the other review queues.
        let deferred = Set(targets.filter { !$0.recallAllowedToday && $0.needs.contains(.recall) }.map(\.conceptId))
        if !deferred.isEmpty {
            out.removeAll { card in card.proving.map { deferred.contains($0.conceptId) } ?? false }
        }
        return out
    }

    /// Say-it practice cards for the proving targets' concepts, one line per target
    /// in turn, at most `limit`. Practice, not proof (pass 3): no proving tag, so the
    /// ranker never prefers them as proving cards and nothing they do is scored.
    func feedSayItCards(targets: [FeedProvingTarget], limit: Int = Tuning.feedSayItPoolSize,
                        now: Date = Date(), language: FeedLanguage = .default) -> [FeedItem] {
        guard limit > 0, currentTargetLanguage.code == language.code else { return [] }
        let day = dayKey(now)
        var out: [FeedItem] = []
        for target in targets where out.count < limit {
            guard let concept = concept(target.conceptId) else { continue }
            let candidates = FeedPractice.microCandidates(gaps(forConcept: concept.id), conceptId: concept.id, now: now)
            guard let line = candidates.lazy.compactMap({ FeedProving.sayIt(for: $0, conceptName: concept.name) }).first
            else { continue }
            out.append(FeedProving.sayItItem(line, level: concept.cefrLevel, dayKey: day, tag: nil, language: language))
        }
        return out
    }
}
