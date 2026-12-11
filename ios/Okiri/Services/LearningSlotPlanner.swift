//
//  LearningSlotPlanner.swift
//  Okiri
//
//  FE-12: when the composer opens a learning slot, which learning card fills it
//  (build plan §2.7). Pure and seeded only by its inputs.
//
//  Every learning card the feed can show — micro lessons, typed recall checks,
//  meaning quick checks, Say-it lines, Talk and Text scenes, catalogue speaking
//  prompts, and (once FE-13 and the comprehension-check service land) packs, the
//  review stack and comprehension checks — is adapted into one
//  `LearningCardCandidate` and valued against the concept targets
//  (`ConceptTargets`), the vocabulary need and the session:
//
//    LV(k) =  certNeed · [near mastery AND k serves a missing proof kind]
//           + repair (lapsed, weak) + progress (learning)
//           + teach · frontierFit · [k teaches]          ← level-implied unknowns
//           + provenGap · gapWeight                       ← errors, "how do I say"
//           + coreNeed(level) · unprovenShare(k)          ← packs (FE-13)
//           + reviews · min(1, due / full) · [review stack]
//           + taste · A(topic) · [scene or scenario pack] + goal · goalMatch
//           + context · [relates to the card just watched]
//           − repeat kind − production fatigue
//           ± flow (ease off teaching and production after a miss; a teaching card
//             when the learner is cruising)
//
//  Hard rules, not weights:
//   • a concept already shown this session is not shown again unless nothing else
//     is left (bundled speaking prompts alone do not count as something else: they
//     serve no concept and never run out, so they compete on value instead);
//   • a recall check waits for a later day than the concept's first recognition;
//   • the planner never writes evidence: it only decides WHICH card to show. Every
//     answer still goes through `AppStore.recordAnswer` and the mastery rule.
//   • Say it is practice, not scoring (pass 3): it serves no proof kind.
//

import Foundation

// MARK: - Candidates

/// The kinds of learning card the planner chooses between.
nonisolated enum LearningCardKind: String, Hashable, Sendable, CaseIterable {
    case microLesson
    /// A Talk or Text scene: a productive use when the judge credits a reply.
    case scene
    /// A typed recall check (fill-blank or translation): recall and a productive use.
    case recallCheck
    /// A meaning quick check (pick the meaning): recognition when linked to a concept.
    case meaningCheck
    /// A Say-it line: practice only, never scored.
    case sayIt
    /// A bundled speaking prompt.
    case speakPrompt
    /// Word, phrase and scenario packs (FE-13).
    case wordPack, phrasePack, scenarioPack
    /// The swipe-review stack when reviews are due.
    case reviewStack
    /// A comprehension check on the item just watched or read (8 December 2026).
    case comprehensionCheck

    /// Cards that ask the learner to speak or write freely.
    var isProduction: Bool { self == .sayIt || self == .scene || self == .speakPrompt }

    /// Tie-break order when two cards are worth the same: the card that teaches or
    /// proves more first (a micro lesson before a bare check of the same concept).
    var tieRank: Int { Self.allCases.firstIndex(of: self) ?? Self.allCases.count }
}

/// One learning card as the planner sees it (build plan §2.7, FE-12 "Files").
nonisolated struct LearningCardCandidate: Hashable, Sendable {
    let id: String
    let kind: LearningCardKind
    var conceptId: String? = nil
    /// Lemma ids the card drills (packs).
    var lemmaIds: [Int] = []
    /// Every proof kind a correct answer on the card books.
    var evidenceKinds: Set<MasteryEvidenceKind> = []
    /// The proof kinds the card is FOR (a micro lesson teaches by recognition even if
    /// it ends on a typed item). Empty = the same as `evidenceKinds`.
    var primaryEvidence: Set<MasteryEvidenceKind> = []
    var level: CEFRLevel? = nil
    /// Topic-tree node ids (scenes and scenario packs).
    var topicIds: [String] = []
    var packId: String? = nil
    var sceneId: String? = nil
    /// The card teaches the concept (a rule and examples), not only checks it.
    var teaches: Bool = false

    var mainEvidence: Set<MasteryEvidenceKind> { primaryEvidence.isEmpty ? evidenceKinds : primaryEvidence }

    /// Adapt a feed card into a candidate; nil for content, Today and progress cards.
    static func from(_ item: FeedItem) -> LearningCardCandidate? {
        switch item.kind {
        case .microLesson:
            if let pack = MicroPackFlow.candidate(item) { return pack }   // FE-13: word, phrase and scenario packs
            if let review = PackReview.candidate(item) { return review }   // FE-15: graded review of pack words
            guard let lesson = item.microLesson else { return nil }
            var evidence: Set<MasteryEvidenceKind> = [.recognition]
            if lesson.items.contains(where: { $0.isTyped }) { evidence.formUnion([.recall, .productive]) }
            return LearningCardCandidate(id: item.id, kind: .microLesson, conceptId: lesson.conceptId,
                                         evidenceKinds: evidence, primaryEvidence: [.recognition],
                                         level: item.level, teaches: true)
        case .quickCheck:
            if let packWord = MicroPackFlow.candidate(item) { return packWord }   // FE-13: recall on a pack word
            guard let check = item.quickCheck else { return nil }
            if let recall = check.recall {
                return LearningCardCandidate(id: item.id, kind: .recallCheck, conceptId: check.conceptId ?? recall.conceptId,
                                             evidenceKinds: [.recall, .productive], level: item.level)
            }
            return LearningCardCandidate(id: item.id, kind: .meaningCheck, conceptId: check.conceptId,
                                         evidenceKinds: check.conceptId == nil ? [] : [.recognition], level: item.level)
        case .speakPrompt:
            if let sayIt = item.sayIt {
                return LearningCardCandidate(id: item.id, kind: .sayIt, conceptId: sayIt.conceptId, level: item.level)
            }
            return LearningCardCandidate(id: item.id, kind: .speakPrompt, level: item.level)
        case .talkScene, .textScene:
            let conceptId = item.proving?.conceptId ?? item.scene?.conceptId
            return LearningCardCandidate(id: item.id, kind: .scene, conceptId: conceptId,
                                         evidenceKinds: conceptId == nil ? [] : [.productive], level: item.level,
                                         sceneId: item.id)
        case .short, .clip, .news, .today, .progress:
            return nil
        }
    }
}

// MARK: - Inputs

/// What the planner knows about the learner, once per recompose.
nonisolated struct LearningPlannerProfile: Sendable {
    var level: CEFRLevel
    var dueReviews: Int = 0
    /// Topic-node affinity (−1…1) for scenes and scenario packs.
    var topicAffinity: [String: Double] = [:]
    /// Topic nodes the learner's goals or Kiri's memory point at (0…1 match each).
    var goalTopics: [String: Double] = [:]
    /// Share of a lemma set the learner has not proven (FE-6's snapshot); nil = no
    /// vocabulary model (the core-word term is then 0).
    var unprovenShare: (@Sendable ([Int]) -> Double)? = nil
}

/// The session as the planner sees it.
nonisolated struct LearningPlannerSession: Hashable, Sendable {
    /// Concepts that already got a learning card this session.
    var conceptsShown: Set<String> = []
    /// The kind of the previous learning card.
    var lastKind: LearningCardKind? = nil
    /// Production cards (Say it, scenes, speaking prompts) shown this session.
    var productionCards: Int = 0
    /// The content card just watched: its topic nodes and lemma ids (context bonus).
    var lastContentTopicIds: [String] = []
    var lastContentLemmaIds: [Int] = []
    /// The flow controller's bias for this slot.
    var bias: FeedFlowBias = .neutral

    /// Book a card the planner chose.
    mutating func shown(_ candidate: LearningCardCandidate) {
        if let conceptId = candidate.conceptId { conceptsShown.insert(conceptId) }
        lastKind = candidate.kind
        if candidate.kind.isProduction { productionCards += 1 }
    }
}

// MARK: - Planner

nonisolated enum LearningSlotPlanner {
    /// The value of one learning candidate (build plan §2.7, with the 8 December
    /// additions: level-implied targets, proven gaps on top, flow bias).
    static func value(_ k: LearningCardCandidate, targets: [String: ConceptTarget],
                      session: LearningPlannerSession, profile: LearningPlannerProfile) -> Double {
        var v = Tuning.feedLVCasual
        if let conceptId = k.conceptId, let t = targets[conceptId] {
            let serves = t.servableEvidence
            switch t.targetClass {
            case .nearMastery:
                let main = serves.intersection(k.mainEvidence).count
                if main > 0 {
                    // A card that books two missing kinds at once (typed recall: recall
                    // and a productive use) is worth more than one that books one.
                    v += Tuning.feedLVCertNeed * (1 + Tuning.feedLVExtraProofKind * Double(main - 1))
                } else if !serves.intersection(k.evidenceKinds).isEmpty {
                    v += Tuning.feedLVCertNeed * Tuning.feedLVCertNeedSecondary
                }
            case .lapsed: v += Tuning.feedLVLapsed + servesProof(k, t)
            case .weak: v += Tuning.feedLVWeak + servesProof(k, t)
            case .learning: v += Tuning.feedLVLearning + servesProof(k, t)
            case .frontier:
                if k.teaches { v += Tuning.feedLVTeach * t.frontierFit }
            }
            v += Tuning.feedLVProvenGap * t.gapWeight
            if session.bias == .stretch && k.teaches && t.targetClass == .frontier { v += Tuning.feedLVStretchTeach }
        }
        if !k.lemmaIds.isEmpty, let unproven = profile.unprovenShare {
            v += Tuning.feedCoreNeed(profile.level) * min(1, max(0, unproven(k.lemmaIds)))
        }
        if k.kind == .reviewStack {
            let full = Double(max(1, Tuning.feedLVReviewsFull))
            v += Tuning.feedLVReviews * min(1, Double(max(0, profile.dueReviews)) / full)
        }
        if k.kind == .scene || k.kind == .scenarioPack, let best = k.topicIds.compactMap({ profile.topicAffinity[$0] }).max() {
            v += Tuning.feedLVTaste * best
        }
        if let goal = k.topicIds.compactMap({ profile.goalTopics[$0] }).max() {
            v += Tuning.feedLVGoal * min(1, max(0, goal))
        }
        let relatesByTopic = !k.topicIds.isEmpty && !Set(k.topicIds).isDisjoint(with: session.lastContentTopicIds)
        let relatesByWords = Set(k.lemmaIds).intersection(session.lastContentLemmaIds).count >= Tuning.feedLVContextMinLemmas
        if relatesByTopic || relatesByWords { v += Tuning.feedLVContext }
        if let conceptId = k.conceptId, session.conceptsShown.contains(conceptId) { v += Tuning.feedLVRepeatConcept }
        if session.lastKind == k.kind { v += Tuning.feedLVRepeatKind }
        if k.kind.isProduction {
            let fatigue = min(1, Double(session.productionCards) / Double(max(1, Tuning.feedLVProductionFatigueCards)))
            v += Tuning.feedLVProductionFatigue * fatigue
        }
        if session.bias == .ease && (k.teaches || k.kind.isProduction || k.kind == .recallCheck) {
            v += Tuning.feedLVEaseHard
        }
        return v
    }

    /// A concept in play that is not near mastery yet: a card whose main purpose is a
    /// proof kind the concept still misses (and can get today) is worth a little more
    /// than one that adds nothing new (D6: proving cards first among the learning cards).
    private static func servesProof(_ k: LearningCardCandidate, _ t: ConceptTarget) -> Double {
        let main = t.servableEvidence.intersection(k.mainEvidence).count
        return main == 0 ? 0 : Tuning.feedLVServesProof * (1 + Tuning.feedLVExtraProofKind * Double(main - 1))
    }

    /// Whether a candidate may fill a slot at all (hard rules).
    static func isEligible(_ k: LearningCardCandidate, targets: [String: ConceptTarget]) -> Bool {
        // The productive flag (wave 4): a concept natives only recognise is never asked for in production.
        if let conceptId = k.conceptId, targets[conceptId]?.recognitionOnly == true,
           k.kind == .recallCheck || k.kind.isProduction {
            return false
        }
        // Recall is offered on a later day than recognition.
        if k.kind == .recallCheck, let conceptId = k.conceptId, let t = targets[conceptId],
           t.missingEvidence.contains(.recall), !t.recallAllowedToday {
            return false
        }
        return true
    }

    /// The best candidate's index, nil when there is none. A concept already shown
    /// this session is skipped unless nothing else is left. Due recall competes
    /// through the proof value. Ties go to the kind, then the id.
    static func pick(_ candidates: [LearningCardCandidate], targets: [String: ConceptTarget],
                     session: LearningPlannerSession, profile: LearningPlannerProfile) -> Int? {
        let eligible = candidates.indices.filter { isEligible(candidates[$0], targets: targets) }
        let fresh = eligible.filter { i in
            candidates[i].conceptId.map { !session.conceptsShown.contains($0) } ?? true
        }
        // A bundled speaking prompt serves no concept, so it is always "fresh" and the catalogue never runs out:
        // on its own it must not shut out every concept the session has already touched (the slots were then
        // speaking prompts to the end of the session, while scenes, Say-it lines and checks waited unshown).
        // Prompts then compete on value with the rest, which carry the repeat-concept cost.
        let promptsOnly = Tuning.feedLVPromptsAloneAreNotFresh && fresh.allSatisfy { candidates[$0].kind == .speakPrompt }
        let pool = fresh.isEmpty || promptsOnly ? eligible : fresh
        var best: (index: Int, value: Double)? = nil
        for i in pool {
            let v = value(candidates[i], targets: targets, session: session, profile: profile)
            if let b = best {
                let (k, bk) = (candidates[i], candidates[b.index])
                let tie = abs(v - b.value) <= 1e-12
                if v > b.value + 1e-12
                    || (tie && k.kind.tieRank < bk.kind.tieRank)
                    || (tie && k.kind.tieRank == bk.kind.tieRank && k.id < bk.id) {
                    best = (i, v)
                }
            } else {
                best = (i, v)
            }
        }
        return best?.index
    }
}
