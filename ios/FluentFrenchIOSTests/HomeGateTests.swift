//
//  HomeGateTests.swift
//  FluentFrenchIOSTests
//
//  Package D-home: the readiness gate as Home consumes it (pass 2: every module
//  open from day one; Reading's bridge is a content level, not a lock),
//  foreground-only activity credit with the per-session cap (D9), and the Home
//  copy rules (D12/D19: "Not placed" before placement, a zero streak is never
//  celebrated; pass 2: no daily goal in any line).
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct HomeGateTests {
    private let now = EngineFixtures.now
    private let config = ReadinessConfig.tuning

    /// Real taxonomy with `fraction` of the base concepts VERIFIED mastered.
    private func store(coverage fraction: Double) -> AppStore {
        let s = EngineFixtures.store()
        let base = Array(ConceptTaxonomy.baseConceptIds).sorted()
        let count = Int((Double(base.count) * fraction).rounded(.up))
        for cid in base.prefix(count) {
            let idx = s.concepts.firstIndex { $0.id == cid }!
            s.concepts[idx] = EngineFixtures.mastered(cid, category: s.concepts[idx].category,
                                                      level: s.concepts[idx].cefrLevel,
                                                      prerequisites: s.concepts[idx].prerequisites)
        }
        return s
    }

    // MARK: D1 → pass 2 — every module is open from day one

    /// The owner removed time-based unlocks: with nothing mastered and no minutes,
    /// every entry point opens. Reading is matched to the level (the bridge's short
    /// pieces), not locked, and nothing else carries an unlock condition.
    @Test func aBeginnerCanOpenEveryModuleOnDayOne() {
        let s = EngineFixtures.store()   // nothing mastered → coverage 0
        #expect(s.baseCoverage == 0)
        #expect(s.readiness(for: .reading) == .foundation, "short pieces at the learner's level, never locked")
        for m in LearningModality.allCases {
            #expect(s.canOpen(m), "\(m) opens on day one")
        }
        #expect(s.unlockCondition(for: .reading) == ReadinessCopy.bridgeCondition)
        for m in [LearningModality.listening, .speaking, .watching] {
            #expect(s.unlockCondition(for: m) == nil)
        }
        #expect(s.lockedChosenModalities.isEmpty)
    }

    // MARK: D5 — the bridge is Reading at the learner's level

    @Test func bridgeStateIsReadingAtTheLearnersLevel() {
        let s = store(coverage: config.readingBridge)
        #expect(s.baseCoverage >= config.readingBridge && s.baseCoverage < config.readingUnlock,
                "precondition: coverage sits inside the bridge band")
        #expect(s.readiness(for: .reading) == .foundation)
        #expect(s.isInFoundation, "Home still shows the Foundation track")
        #expect(s.canOpen(.reading), "Read opens in the bridge state (level-capped pieces)")
        #expect(s.unlockCondition(for: .reading) == ReadinessCopy.bridgeCondition)
        for m in [LearningModality.listening, .speaking, .watching] {
            #expect(s.canOpen(m) && s.unlockCondition(for: m) == nil)
        }
    }

    /// Round 6 (firstrun-6-1): `canOpen(.reading)` is TRUE in the bridge, but the
    /// bridge Read surface has no news feed and no search — only the curated
    /// level-capped library. So "is there news?" is `readiness == .unlocked`, never
    /// `canOpen`, and the bridge has its own copy to say what is actually there.
    @Test func theBridgeOpensReadingWithoutOpeningTheNewsFeed() {
        let bridged = store(coverage: config.readingBridge)
        #expect(bridged.canOpen(.reading), "the surface opens")
        #expect(bridged.readiness(for: .reading) != .unlocked, "…but not on authentic content")
        #expect(bridged.unlockCondition(for: .reading) != nil,
                "the bridge still has a condition to print under the headline")
        #expect(ReadinessCopy.bridgeStat == "Short pieces at your level")
        #expect(!ReadinessCopy.bridgeStat.lowercased().contains("news"))

        let open = store(coverage: config.readingUnlock)
        #expect(open.readiness(for: .reading) == .unlocked && open.canOpen(.reading))
        #expect(open.unlockCondition(for: .reading) == nil, "nothing left to explain once news is real")
    }

    /// Reading minutes used to open Listening ("15 min of Reading unlocks
    /// Listening"). Nothing is shut now, so minutes open nothing and no line asks
    /// for them.
    @Test func readingMinutesAreNoLongerABar() {
        let s = store(coverage: config.readingUnlock)
        #expect(s.readiness(for: .reading) == .unlocked)
        #expect(s.canOpen(.reading) && s.unlockCondition(for: .reading) == nil)
        #expect(s.totalMinutes(.reading) == 0)
        #expect(s.canOpen(.listening) && s.unlockCondition(for: .listening) == nil)
        s.recordActivityMinutes(.reading, minutes: 8, now: now)
        #expect(s.canOpen(.listening) && s.unlockCondition(for: .listening) == nil)
        #expect(s.lockedChosenModalities.isEmpty)
    }

    /// The governor still holds Reading's authentic pieces back (it reads the
    /// bridge while consolidating), but it no longer holds any module shut.
    @Test func governorHoldsReadingInTheBridgeButShutsNoModule() {
        let s = store(coverage: config.readingUnlock)
        s.checkInHistory = [false, false, false, false, true, true]
        #expect(s.isGovernorActive)
        #expect(s.readiness(for: .reading) == .foundation, "never recorded open → held in the bridge")
        #expect(s.canOpen(.reading))
        #expect(s.unlockCondition(for: .reading) == ReadinessCopy.governorBridgeCondition)
        #expect(s.isInFoundation)
        #expect(s.canOpen(.listening) && s.unlockCondition(for: .listening) == nil)

        // Reading recorded open before the governor engaged stays open.
        s.unlockedModalities = [LearningModality.reading.rawValue]
        #expect(s.canOpen(.reading) && s.unlockCondition(for: .reading) == nil)
    }

    /// Reading is never `.locked`, governor or not: below the bridge it is still
    /// open at the learner's level.
    @Test func readingIsNeverLockedEvenUnderTheGovernor() {
        let s = store(coverage: 0)
        s.checkInHistory = Array(repeating: false, count: Tuning.governorMinSamples)
        #expect(s.isGovernorActive)
        #expect(s.readiness(for: .reading) == .foundation && s.canOpen(.reading))
        #expect(s.unlockCondition(for: .listening) == nil)
    }

    /// A governed learner who is ALREADY reading in the bridge must not lose that
    /// surface by verifying one more base concept: crossing `readingUnlock` while
    /// the governor holds keeps the bridge open instead of dropping to locked.
    @Test func governorNeverClosesABridgeTheLearnerAlreadyHad() {
        let s = store(coverage: config.readingBridge)
        s.checkInHistory = [false, false, false, false, true, true]
        #expect(s.isGovernorActive)
        #expect(s.readiness(for: .reading) == .foundation && s.canOpen(.reading))

        // Master the rest of the base — coverage now clears the unlock bar.
        let base = Array(ConceptTaxonomy.baseConceptIds).sorted()
        for cid in base {
            let idx = s.concepts.firstIndex { $0.id == cid }!
            s.concepts[idx] = EngineFixtures.mastered(cid, category: s.concepts[idx].category,
                                                      level: s.concepts[idx].cefrLevel,
                                                      prerequisites: s.concepts[idx].prerequisites)
        }
        #expect(s.baseCoverage >= config.readingUnlock)
        #expect(s.readiness(for: .reading) == .foundation, "getting better never closes the bridge")
        #expect(s.canOpen(.reading), "the Read surface the learner had stays open")
        #expect(s.canOpen(.listening), "pass 2: the governor holds no module")

        // Once the governor releases, the bridge becomes a real unlock.
        s.checkInHistory = []
        #expect(s.readiness(for: .reading) == .unlocked)
    }

    /// A learner at full base coverage whose Reading is held ONLY by the retention
    /// governor: the store still knows why (`isReadingHeldByGovernor`), but no
    /// module carries a gate sentence and Home names no unlock (pass 2).
    @Test func governorHeldReadingLeavesEveryOtherModuleOpen() {
        let s = store(coverage: config.readingUnlock)
        s.checkInHistory = [false, false, false, false, true, true]
        #expect(s.isGovernorActive)
        #expect(s.isReadingHeldByGovernor, "coverage cleared the bar — only the governor holds it")
        #expect(s.readiness(for: .reading) == .foundation && s.canOpen(.reading))
        for m in [LearningModality.watching, .speaking, .listening] {
            #expect(s.canOpen(m) && s.unlockCondition(for: m) == nil)
        }
        #expect(s.homeSurfaces.nextUnlock == nil)
        s.checkInHistory = []
        #expect(!s.isReadingHeldByGovernor && s.readiness(for: .reading) == .unlocked)
    }

    /// The coverage bridge is the other reason Reading reads the bridge; then the
    /// governor is not what holds it.
    @Test func coverageHeldReadingIsNotBlamedOnTheGovernor() {
        let s = store(coverage: config.readingBridge)
        s.checkInHistory = [false, false, false, false, true, true]
        #expect(s.isGovernorActive)
        #expect(!s.isReadingHeldByGovernor, "coverage is below the unlock bar — coverage holds it")
        #expect(s.unlockCondition(for: .listening) == nil && s.homeSurfaces.nextUnlock == nil)

        // Reading recorded open is never "held by the governor" — nothing is holding it.
        s.unlockedModalities = [LearningModality.reading.rawValue]
        #expect(!s.isReadingHeldByGovernor)
    }

    @Test func readinessCopyNamesModalitiesNaturally() {
        #expect(ReadinessCopy.names(of: []) == "more activities")
        #expect(ReadinessCopy.names(of: [.listening]) == "Listening")
        #expect(ReadinessCopy.names(of: [.listening, .speaking]) == "Listening & Speaking")
        #expect(ReadinessCopy.names(of: [.listening, .speaking, .watching]) == "Listening, Speaking & Watching")
        #expect(ReadinessCopy.unlockHeadline(for: [.listening, .speaking]) == "\(config.higherDemonstratedMinutes) min of Reading unlocks Listening & Speaking")
        #expect(ReadinessCopy.minutesProgress(done: 8, bar: 15) == "8 of 15 min of Reading")
        #expect(ReadinessCopy.minutesProgress(done: 40, bar: 15) == "15 of 15 min of Reading", "clamped")
    }

    // MARK: The unlock path seeds the bridge slice once (D3, via refreshUnlocks)

    @Test func firstRecordedReadingUnlockSeedsTheBridgeOnce() {
        let s = store(coverage: config.readingUnlock)
        // Synthetic curriculum: one item per bridge concept, plus one base item.
        let bridge = FoundationSeeder.bridgeConceptIds
        let baseId = FoundationSeeder.baseConceptIds[0]
        s.foundationContent = { when in
            (bridge + [baseId]).map { EngineFixtures.gap("\($0)-item", concept: $0, due: when) }
        }
        #expect(s.unlockedModalities.isEmpty && !s.hasBridgeContent)

        s.refreshUnlocks(now: now)
        #expect(s.unlockedModalities.contains(LearningModality.reading.rawValue))
        #expect(s.hasBridgeContent, "the transition seeds the A2 bridge")
        let seeded = s.gaps.count
        #expect(seeded == bridge.count, "bridge concepts only — the base item is not part of the slice")

        // Not a transition any more: a later refresh (load, snapshot, lesson end) never re-seeds.
        s.refreshUnlocks(now: now)
        #expect(s.gaps.count == seeded)
    }

    // MARK: D9 — activity credit: foreground seconds only, capped per session

    @Test func activitySessionCountsForegroundTimeOnly() {
        var session = ActivitySession(modality: .reading, startedAt: now)
        #expect(session.isRunning)
        #expect(session.activeSeconds(at: now.addingTimeInterval(60)) == 60)

        session.pause(at: now.addingTimeInterval(60))        // went to background
        #expect(!session.isRunning)
        #expect(session.activeSeconds(at: now.addingTimeInterval(600)) == 60, "background time never accumulates")
        session.pause(at: now.addingTimeInterval(700))       // idempotent
        #expect(session.activeSeconds(at: now.addingTimeInterval(700)) == 60)

        session.resume(at: now.addingTimeInterval(900))      // back in the foreground
        session.resume(at: now.addingTimeInterval(950))      // idempotent
        #expect(session.activeSeconds(at: now.addingTimeInterval(960)) == 120)

        // A surface opened while not active starts paused.
        let paused = ActivitySession(modality: .listening, startedAt: now, inForeground: false)
        #expect(!paused.isRunning && paused.activeSeconds(at: now.addingTimeInterval(3600)) == 0)
        #expect(paused.modality == .listening)
    }

    @Test func creditRoundsCapsAndIgnoresGlances() {
        #expect(ActivityCredit.minutes(activeSeconds: Tuning.minActivitySeconds - 1, capMinutes: 10) == 0, "a glance credits nothing")
        #expect(ActivityCredit.minutes(activeSeconds: Tuning.minActivitySeconds, capMinutes: 10) == 1, "at least one minute once past the floor")
        #expect(ActivityCredit.minutes(activeSeconds: 150, capMinutes: 10) == 3, "rounded")
        #expect(ActivityCredit.minutes(activeSeconds: 3600, capMinutes: 10) == 10, "capped")
        #expect(ActivityCredit.minutes(activeSeconds: 3600, capMinutes: 0) == 0, "no target → no credit")

        #expect(ActivityCredit.capMinutes(planTargetMinutes: 10) == Int((10 * Tuning.activityCreditCapMultiplier).rounded(.up)))
        #expect(ActivityCredit.capMinutes(planTargetMinutes: 0) == 0)
        #expect(ActivityCredit.capMinutes(planTargetMinutes: 1) >= 1)
    }

    /// firstrun-11-4: activity time is floored with the remainder carried, so the
    /// credited total never exceeds the foreground time spent.
    @Test func activityCreditFloorsAndCarriesTheRemainder() {
        let glance = ActivityCredit.credit(activeSeconds: Tuning.minActivitySeconds - 1, carriedSeconds: 30, capMinutes: 10)
        #expect(glance.minutes == 0 && glance.carrySeconds == 30, "a glance credits nothing and adds nothing to the carry")
        let short = ActivityCredit.credit(activeSeconds: Tuning.minActivitySeconds, carriedSeconds: 0, capMinutes: 10)
        #expect(short.minutes == 0 && short.carrySeconds == Tuning.minActivitySeconds, "a 20-second visit is not a minute")
        let joined = ActivityCredit.credit(activeSeconds: 45, carriedSeconds: short.carrySeconds, capMinutes: 10)
        #expect(joined.minutes == 1 && joined.carrySeconds == 5, "the carry completes the minute")
        let floored = ActivityCredit.credit(activeSeconds: 150, carriedSeconds: 0, capMinutes: 10)
        #expect(floored.minutes == 2 && floored.carrySeconds == 30, "floored, never rounded up")
        let capped = ActivityCredit.credit(activeSeconds: 3600, carriedSeconds: 50, capMinutes: 10)
        #expect(capped.minutes == 10 && capped.carrySeconds == 0, "time past the cap is discarded with the carry")
        let noTarget = ActivityCredit.credit(activeSeconds: 3600, carriedSeconds: 12, capMinutes: 0)
        #expect(noTarget.minutes == 0 && noTarget.carrySeconds == 12, "no target → no credit")
    }

    /// firstrun-11-4: short visits credit only the time really spent (floored, the
    /// remainder carried). Pass 2: the minutes open nothing — Listening was open
    /// all along.
    @Test func shortReadVisitsCreditOnlyTheTimeReallySpent() {
        let s = store(coverage: config.readingUnlock)
        s.preferences = UserPreferences(modalities: [.reading, .listening], timeBudget: .standard, daysPerWeekGoal: nil)
        s.refreshUnlocks(now: now)
        let bar = config.higherDemonstratedMinutes
        let visit = Tuning.minActivitySeconds
        #expect(s.canOpen(.listening), "open before any reading time")
        var credited = 0
        for _ in 0..<bar { credited += s.creditActivity(.reading, activeSeconds: visit, now: now) }
        #expect(credited == Int(Double(bar) * visit / 60), "\(bar) visits of \(Int(visit)) s are \(Int(Double(bar) * visit / 60)) real minutes")
        #expect(s.totalMinutes(.reading) == credited)
        #expect(s.canOpen(.listening))
    }

    /// One session is capped at its target × the multiplier. With no daily goals
    /// the target is the learner's time budget.
    @Test func storeCapsOneSessionAtTheBudgetTimesTheMultiplier() {
        let s = store(coverage: config.readingUnlock)
        s.preferences = UserPreferences(modalities: [.reading], timeBudget: .standard, daysPerWeekGoal: nil)
        let target = TimeBudget.standard.minutes
        #expect(s.todaysPlan(now: now).minuteItems.isEmpty, "no minute targets")
        #expect(s.planTargetMinutes(for: .reading, now: now) == target)
        let cap = ActivityCredit.capMinutes(planTargetMinutes: target)
        #expect(cap == Int((Double(target) * Tuning.activityCreditCapMultiplier).rounded(.up)))

        // An hour in the reading surface credits only the cap…
        #expect(s.creditActivity(.reading, activeSeconds: 3600, now: now) == cap)
        #expect(s.planProgress(for: DailyPlanItem(modality: .reading, targetMinutes: target), now: now) == cap)
        // …per session: a second session can add again (the cap is per session, not per day).
        #expect(s.creditActivity(.reading, activeSeconds: 3600, now: now) == cap)
        #expect(s.totalMinutes(.reading) == 2 * cap)
        // A glance credits nothing and records nothing.
        #expect(s.creditActivity(.reading, activeSeconds: 5, now: now) == 0)
        #expect(s.totalMinutes(.reading) == 2 * cap)
    }

    @Test func activityOutsideThePlanIsCappedByTheTimeBudget() {
        let s = store(coverage: config.readingUnlock)
        s.preferences = UserPreferences(modalities: [.reading], timeBudget: .light, daysPerWeekGoal: nil)
        s.recordActivityMinutes(.reading, minutes: config.higherDemonstratedMinutes, now: now)
        #expect(s.canOpen(.watching), "open from day one (pass 2)")
        // Watching is open but not in the plan: the budget is its target.
        #expect(s.planTargetMinutes(for: .watching, now: now) == TimeBudget.light.minutes)
        let cap = ActivityCredit.capMinutes(planTargetMinutes: TimeBudget.light.minutes)
        #expect(s.creditActivity(.watching, activeSeconds: 7200, now: now) == cap)
    }

    /// …and an ordinary session that opens nothing leaves the plan of record alone.
    @Test func anActivitySessionThatOpensNothingDoesNotRePlanTheDay() {
        let s = store(coverage: config.readingUnlock)
        s.preferences = UserPreferences(modalities: [.reading], timeBudget: .standard, daysPerWeekGoal: nil)
        s.refreshUnlocks(now: now)
        let before = s.todaysPlan(now: now)
        let openBefore = s.unlockedModalities

        #expect(s.creditActivity(.reading, activeSeconds: 120, now: now) == 2)
        #expect(s.unlockedModalities == openBefore, "two minutes opens nothing")
        #expect(s.dailyPlanOfRecord?.rationale == before.rationale)
        #expect(s.dailyPlanOfRecord?.minuteItems.map { $0.target } == before.minuteItems.map { $0.target })
    }

    // MARK: D19 — retention is never celebrated before any review

    @Test func retentionEvidenceNeedsAtLeastOneReviewedVisibleGap() {
        let s = EngineFixtures.store()
        #expect(!s.hasRetentionEvidence, "no gaps")
        s.gaps = [EngineFixtures.gap("seed", concept: "negation", due: now)]
        #expect(!s.hasRetentionEvidence, "a never-reviewed seed is not evidence")
        #expect(s.overallRetention(at: now) == 100 && s.gapHealth(at: now).label == "No reviews yet")
        var probe = EngineFixtures.gap("probe", concept: "negation", due: now, reviewCount: 1, lastReviewed: now)
        probe.isProbe = true
        s.gaps.append(probe)
        #expect(!s.hasRetentionEvidence, "probes never count")
        s.gaps.append(EngineFixtures.gap("reviewed", concept: "negation", due: now, reviewCount: 1, lastReviewed: now))
        #expect(s.hasRetentionEvidence)
    }

    /// firstrun-11-7: My words' health chip drew the neutral 100 ("No reviews yet")
    /// in the "Healthy" green. Without recall evidence the chip is neutral.
    @Test func deckHealthChipIsNeutralWithoutRecallEvidence() {
        let s = EngineFixtures.store()
        s.gaps = [EngineFixtures.gap("seed", concept: "negation", due: now)]
        let before = s.gapHealth(at: now)
        #expect(before.label == "No reviews yet" && before.score >= Tuning.gapHealthHealthyFloor)
        #expect(GapHealthTone.tone(score: before.score, hasRetentionEvidence: s.hasRetentionEvidence) == .neutral)
        #expect(GapHealthTone.tone(score: 100, hasRetentionEvidence: false) == .neutral, "an empty deck's All clear too")

        #expect(GapHealthTone.tone(score: Tuning.gapHealthHealthyFloor, hasRetentionEvidence: true) == .healthy)
        #expect(GapHealthTone.tone(score: Tuning.gapHealthAttentionFloor, hasRetentionEvidence: true) == .attention)
        #expect(GapHealthTone.tone(score: Tuning.gapHealthAttentionFloor - 1, hasRetentionEvidence: true) == .atRisk)
    }

    // MARK: D12 / D19 — Home copy from real data

    @Test func levelBadgeReadsNotPlacedBeforePlacement() {
        #expect(HomeCopy.levelBadge(placed: false, level: .A2, inFoundation: true) == "Not placed")
        #expect(HomeCopy.levelBadge(placed: true, level: .B1, inFoundation: false) == "B1 · Studying")
        #expect(HomeCopy.placedLine(placed: false, assessedLevel: .A1) == nil)
        #expect(HomeCopy.placedLine(placed: true, assessedLevel: .A2) == "Placed at A2")

        let fresh = EngineFixtures.store()
        #expect(!fresh.hasCompletedAssessment, "a fresh store is not placed")
        #expect(HomeCopy.levelBadge(placed: fresh.hasCompletedAssessment, level: fresh.learnerLevel,
                                    inFoundation: fresh.isInFoundation) == "Not placed")
    }

    /// firstrun-10-3: placement sets ability straight from the measured level, so a
    /// learner placed at B2 reads `learnerLevel` B2 on day one — while reading is
    /// locked and every lesson is A1 Foundation. Home must not tell them they are
    /// "studying" B2, nor mark B2 "In Progress" on the CEFR sheet.
    @Test func aLearnerPlacedHighButInFoundationIsNotToldTheyAreStudyingThatLevel() {
        let s = EngineFixtures.store()
        let strong = PlacementResult(vocabBand: 4, grammarBand: 4, estimatedLevel: .B2, isTrueBeginner: false,
                                     masteredConceptIds: [], missedGaps: [], askedCount: 12, correctCount: 12)
        s.applyPlacement(strong, isFirstRun: true, now: now)
        #expect(s.learnerLevel == .B2 && s.isInFoundation, "the state the finding describes")

        let badge = HomeCopy.levelBadge(placed: s.hasCompletedAssessment, level: s.learnerLevel, inFoundation: s.isInFoundation)
        #expect(badge == "B2 · Foundation")
        #expect(!badge.contains("Studying"))
        let line = HomeCopy.cefrSheetLine(placed: s.hasCompletedAssessment, assessedLevel: s.assessedLevel,
                                          learnerLevel: s.learnerLevel, inFoundation: s.isInFoundation)
        #expect(line == "Placed at B2 · building the Foundation first")
        #expect(HomeCopy.cefrLevelInProgress(placed: true, level: s.learnerLevel, inFoundation: s.isInFoundation) == nil)

        // Once reading is open the level is what they study.
        #expect(HomeCopy.cefrSheetLine(placed: true, assessedLevel: .A2, learnerLevel: .B1, inFoundation: false)
                == "Placed at A2 · now studying at B1")
        #expect(HomeCopy.cefrLevelInProgress(placed: true, level: .B1, inFoundation: false) == .B1)
        #expect(HomeCopy.cefrLevelInProgress(placed: false, level: .B1, inFoundation: false) == nil)
        #expect(HomeCopy.cefrSheetLine(placed: false, assessedLevel: .A1, learnerLevel: .A1, inFoundation: true) == nil)
    }

    /// firstrun-10-4: the error-pattern detail used to tell every vocabulary learner
    /// "You confuse the meaning of this item with a similar word" — a diagnosis no
    /// error record measures — even for one mistake on a word with no concept. It
    /// now states counts, and the concept's AUTHORED common mistake when there is one.
    @Test func errorPatternDetailStatesOnlyWhatTheRecordShows() {
        let word = HomeCopy.errorPatternSummary(patternId: "word:pomme", label: "pomme", count: 1)
        #expect(word == "1 mistake on “pomme” so far — your answers are below.")
        let concept = HomeCopy.errorPatternSummary(patternId: "definite-articles", label: "Definite articles", count: 3)
        #expect(concept == "3 mistakes on Definite articles so far — your answers are below.")
        for line in [word, concept] {
            #expect(!line.contains("confuse") && !line.contains("These mistakes") && !line.contains("You tend"))
        }

        let authored: (String) -> FoundationTeachingContent? = { id in
            id == "definite-articles" ? FoundationTeachingContent(rule: "r", commonMistake: "  Dropping the article.  ") : nil
        }
        #expect(HomeCopy.errorPatternCommonMistake(patternId: "definite-articles", teaching: authored) == "Dropping the article.")
        #expect(HomeCopy.errorPatternCommonMistake(patternId: "food-drink-vocab", teaching: authored) == nil,
                "a concept with no authored mistake gets no explanation")
        #expect(HomeCopy.errorPatternCommonMistake(patternId: "word:definite-articles", teaching: authored) == nil,
                "a word group has no concept to speak for")
    }

    /// The category rows on the Gap Map and in the deck count the same
    /// unmastered gaps the overviews label `toLearnLabel`, so they must not
    /// invent a second name for it ("180 active" under "343 To learn").
    @Test func categoryCountsUseTheOneToLearnLabel() {
        let line = HomeCopy.categoryCounts(toLearn: 180, mastered: 12)
        #expect(line == "180 \(HomeCopy.toLearnLabel.lowercased()) · 12 mastered")
        #expect(line == "180 to learn · 12 mastered")
        #expect(!line.contains("active"))

        // VoiceOver does not speak the middle dot, so the spoken form separates
        // the two counts with a comma instead — same wording either way.
        let spoken = HomeCopy.categoryCounts(toLearn: 0, mastered: 0, separator: ", ")
        #expect(spoken == "0 to learn, 0 mastered")
    }

    /// Pass 2: no daily goals. The greeting reads the streak honestly, never counts
    /// lessons against a target and never calls the day "done".
    @Test func subtitleNeverCelebratesAZeroStreakAndNeverCallsTheDayDone() {
        let zero = HomeCopy.subtitle(streak: 0, dueNow: 0, lessonsToday: 0, placed: true)
        #expect(zero == "No streak yet — one lesson starts it.")
        #expect(!zero.contains("0-day") && !zero.lowercased().contains("amazing"))
        #expect(HomeCopy.subtitle(streak: 0, dueNow: 4, lessonsToday: 0, placed: true)
                == "4 due now — a few minutes of review keeps them fresh.")
        #expect(HomeCopy.subtitle(streak: 0, dueNow: 4, lessonsToday: 1, placed: true)
                == "Good start today — tomorrow makes it a streak.")
        #expect(HomeCopy.subtitle(streak: 0, dueNow: 9, lessonsToday: 0, placed: false)
                == "Take the short placement to start your plan.")
        #expect(HomeCopy.subtitle(streak: 1, dueNow: 0, lessonsToday: 0, placed: true)
                == "Day 1 — a lesson or a review today keeps it going.")
        #expect(HomeCopy.subtitle(streak: Tuning.streakMomentumDays, dueNow: 0, lessonsToday: 0, placed: true)
                == "\(Tuning.streakMomentumDays) days in a row — nice momentum.")
        #expect(HomeCopy.subtitle(streak: Tuning.streakStrongDays, dueNow: 0, lessonsToday: 0, placed: true)
                == "\(Tuning.streakStrongDays)-day streak — keep it going!")
        // However many lessons, whatever an old caller passes as the target: never "done".
        for lessons in 0...(Tuning.foundationLessonsPerDay + 2) {
            for streak in [0, 1, 2] {
                let line = HomeCopy.subtitle(streak: streak, dueNow: 3, lessonsToday: lessons,
                                             lessonTarget: Tuning.foundationLessonsPerDay, placed: true)
                #expect(!line.contains("done") && !line.contains("tomorrow.") && !line.contains("to go"),
                        "\(line)")
            }
        }
        #expect(HomeCopy.subtitle(streak: 2, dueNow: 0, lessonsToday: 2, placed: true) == "Day 2 — nice work today.")
        #expect(HomeCopy.stillDue(1) == " — 1 still due if you want more.")
        #expect(!HomeCopy.stillDue(0).contains("tomorrow"))
    }

    @Test func theLessonLinesNameNoGoal() {
        #expect(HomeCopy.planRationale == "No daily targets — learn at your own pace.")
        #expect(HomeCopy.lessonPace(done: 0) == "Your next lesson is ready")
        #expect(HomeCopy.lessonPace(done: 1, target: 3) == "1 lesson today — keep going whenever you like.")
        #expect(HomeCopy.lessonPace(done: 4, target: 3) == "4 lessons today — keep going whenever you like.")
        #expect(HomeCopy.lessonDayLine(lessonsToday: 1, counted: true) == "First lesson today — done")
        #expect(HomeCopy.lessonDayLine(lessonsToday: 3, counted: true) == "3 lessons today")
        #expect(HomeCopy.lessonDayLine(lessonsToday: 0, counted: false) == "Progress saved")
        for n in 0...5 {
            #expect(!HomeCopy.lessonPace(done: n, target: 3).contains(" of "))
            #expect(!HomeCopy.lessonDayLine(lessonsToday: n, counted: true).contains(" of "))
        }
    }

    @Test func kiriMoodComesFromRealData() {
        #expect(HomeCopy.kiriMood(streak: 0, lessonsToday: 0) == .idle)
        #expect(HomeCopy.kiriMood(streak: 0, lessonsToday: 1) == .encouraging)
        #expect(HomeCopy.kiriMood(streak: 1, lessonsToday: 0) == .encouraging)
        #expect(HomeCopy.kiriMood(streak: Tuning.kiriHappyStreak, lessonsToday: 0) == .happy)
        #expect(HomeCopy.kiriMood(streak: Tuning.kiriCelebrationStreak, lessonsToday: 0) == .celebrating)
        #expect(Tuning.kiriCelebrationStreak >= 1 && Tuning.kiriHappyStreak >= 1, "never celebrate a zero streak")
    }

    @Test func reviewAndCaptureLabels() {
        #expect(HomeCopy.gapsToReview(1, practised: 1) == "1 to review")
        #expect(HomeCopy.gapsToReview(3, practised: 3) == "3 to review")
        #expect(HomeCopy.captured(1) == "Saved 1 thing you didn't know")
        #expect(HomeCopy.dueNowLabel == "Due now" && HomeCopy.upcomingLabel == "Coming up")
    }

    /// Round 6 (firstrun-6-5): "review" is a claim about evidence. On day one the
    /// due bucket is the freshly seeded Foundation batch — never-seen cards — so the
    /// Home row says "to learn", the same distinction `toLearnLabel` was added for.
    @Test func theDueRowOnlySaysReviewOnceTheGapsHaveBeenPractised() {
        #expect(HomeCopy.gapsToReview(24, practised: 0) == "24 to learn")
        #expect(!HomeCopy.gapsToReview(24, practised: 0).contains("review"))
        #expect(HomeCopy.gapsToReview(1, practised: 0) == "1 to learn")
        #expect(HomeCopy.gapsToReview(6, practised: 6) == "6 to review")
        #expect(HomeCopy.gapsToReview(6, practised: 2) == "4 to learn · 2 to review")
        // Nonsense inputs never produce a negative or over-claimed count.
        #expect(HomeCopy.gapsToReview(3, practised: 9) == "3 to review")
        #expect(HomeCopy.gapsToReview(3, practised: -1) == "3 to learn")
    }

    // MARK: D10 (round 3) — the Foundation bar counts to the gate's finish line

    @Test func foundationProgressCountsToTheUnlockBarAndFillsExactlyWhenReadingOpens() {
        let s = EngineFixtures.store()
        let target = s.foundationUnlockTarget()
        #expect(target == Int((Double(s.foundationTotal) * config.readingUnlock).rounded(.up)))
        #expect(target < s.foundationTotal, "the track ends before every base concept is mastered")
        #expect(s.foundationProgress().done == 0 && s.foundationProgress().target == target)
        #expect(HomeCopy.foundationProgress(done: 0, target: target) == "0 of \(target) skills — reading opens here")
        // A full bar is only ever on screen while the governor holds the gate.
        #expect(HomeCopy.foundationProgress(done: target, target: target, governorHeld: true)
                == "\(target) of \(target) skills — review what you've learned to open reading")
        #expect(HomeCopy.foundationProgress(done: target + 5, target: target) == "\(target) of \(target) skills — reading opens now")

        let base = Array(ConceptTaxonomy.baseConceptIds).sorted()
        func master(_ ids: ArraySlice<String>) {
            for cid in ids {
                let idx = s.concepts.firstIndex { $0.id == cid }!
                s.concepts[idx] = EngineFixtures.mastered(cid, category: s.concepts[idx].category,
                                                          level: s.concepts[idx].cefrLevel,
                                                          prerequisites: s.concepts[idx].prerequisites)
            }
        }
        master(base.prefix(target - 1))
        #expect(s.foundationProgress().done == target - 1)
        #expect(s.isInFoundation, "one short of the bar → the card is still on screen")

        // The last one fills the bar and opens reading in the same step: the goal
        // the learner was shown is a goal they actually reach.
        master(base[(target - 1)..<target])
        #expect(s.foundationProgress().done == target && s.foundationProgress().target == target)
        #expect(s.readiness(for: .reading) == .unlocked && !s.isInFoundation)
    }

    @Test func greetingFollowsTheClock() {
        #expect(HomeCopy.greeting(hour: 3) == "Bonne nuit")
        #expect(HomeCopy.greeting(hour: 9) == "Bonjour")
        #expect(HomeCopy.greeting(hour: 14) == "Bon après-midi")
        #expect(HomeCopy.greeting(hour: 21) == "Bonsoir")
    }
}
