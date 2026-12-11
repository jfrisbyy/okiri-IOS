//
//  AppStore+LevelCheck.swift
//  Okiri
//
//  The store's side of the level check (owner decision D1, 10 December 2026;
//  `LevelCheck` in Services/LevelBelief.swift): which skills the next lesson may ask
//  a cold item on. The answer itself is recorded in `AppStore.recordReview`.
//

import Foundation

extension AppStore {
    /// The belief the level check plans from: the stored one while it still reads the
    /// level the store reads, else a fresh one around that level (what the ledger
    /// would begin on the next cold answer).
    func levelCheckBelief() -> LevelBelief {
        if let stored = levelBelief(), stored.read == learnerLevel { return stored }
        return LevelBelief(around: learnerLevel)
    }

    /// The skills the next lesson's level check asks about, in order, at most
    /// `Tuning.levelCheckPerLesson`. Empty when the day's count is used up, when the
    /// belief is settled and its next visit is not due, before the learner's first
    /// lesson is done, or when no cold skill of the wanted band has probe content.
    /// `lessonConcepts` are the skills the lesson itself carries: never cold.
    func levelCheckSkills(excluding lessonConcepts: Set<String>, now: Date = Date()) -> [Concept] {
        guard Tuning.levelCheckEnabled, sessionIndex >= Tuning.levelCheckFirstSession else { return [] }
        let belief = levelCheckBelief()
        let day = dayKey(now)
        // The cheap test first: a day that has had its largest possible count asks nothing more.
        guard belief.checksAnswered(on: day) < Tuning.levelCheckFirstWeekPerDay else { return [] }
        let practisedSince = now.addingTimeInterval(-Tuning.levelCheckPractisedRestDays * 86_400)
        var practised = Set<String>()
        for gap in gaps where !gap.isProbe {
            if let cid = gap.conceptId, let at = gap.lastReviewedAt, at >= practisedSince { practised.insert(cid) }
        }
        let skills: [LevelCheck.Skill] = concepts.compactMap { concept in
            guard hasProbeContent(for: concept.id) else { return nil }
            let taughtLately = concept.lastTaughtSession.map { sessionIndex - $0 < Tuning.levelCheckTaughtRestSessions } ?? false
            let rested = !lessonConcepts.contains(concept.id) && !taughtLately && !practised.contains(concept.id)
            return LevelCheck.Skill(id: concept.id, band: concept.cefrLevel, rested: rested)
        }
        let ids = LevelCheck.plan(belief, skills: skills, dayKey: day, limit: Tuning.levelCheckPerLesson,
                                  rotation: sessionIndex, now: now)
        return ids.compactMap { concept($0) }
    }
}
