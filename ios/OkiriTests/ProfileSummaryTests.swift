//
//  ProfileSummaryTests.swift
//  OkiriTests
//
//  The My words and Profile tabs (docs/redesign-spec.md), decided view-free in
//  `ProfileSummary.swift`: strength dashes and the due chip on a word tile,
//  where a saved feed card opens, the stat tiles, the level ring, the unlocks
//  row, and the English copy that frames them.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct ProfileSummaryTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    @Test func personalLearningKeepsNoRecordDistinctFromZeroAndCountsProof() throws {
        let store = AppStore(persistence: nil)
        let key = store.dayKey(now)
        let yesterday = try #require(store.calendar.date(byAdding: .day, value: -1, to: now))
        let previousKey = store.dayKey(yesterday)
        store.activityProgress = ["\(key)|watching": 0, "\(previousKey)|reading": 9]
        store.lessonsCompletedByDay = [key: 1]
        let withoutProof = try #require(store.personalLearningSummary(now: now))
        #expect(withoutProof.days.count == 7)
        #expect(withoutProof.days.first?.hasRecord == false)
        #expect(withoutProof.days.last?.hasRecord == true)
        #expect(withoutProof.days.last?.minutes[.watching] == 0)
        #expect(withoutProof.days.last?.minutes[.reading] == nil)
        #expect(withoutProof.days.last?.lessons == 1)
        #expect(withoutProof.practiceMix == [.reading: 9, .watching: 0])
        #expect(withoutProof.recalledSkills == nil)
        #expect(withoutProof.productiveSkills == nil)

        var concept = EngineFixtures.concept("tested")
        concept.proof.record([.recall], dayKey: key)
        concept.proof.record([.recall], dayKey: previousKey)
        store.concepts = [concept]
        let withProof = try #require(store.personalLearningSummary(now: now))
        #expect(withProof.recalledSkills == 1)
        #expect(withProof.productiveSkills == 0)
    }

    @Test func personalLearningRestoresSeparateTargetActivityAfterRelaunch() throws {
        let scratch = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        store.recordActivityMinutes(.reading, minutes: 6, now: now)
        #expect(store.switchTargetLanguage(to: "es", now: now))
        #expect(store.personalLearningSummary(now: now)?.practiceMix.isEmpty == true)
        store.recordActivityMinutes(.listening, minutes: 4, now: now)
        #expect(store.switchTargetLanguage(to: "fr", now: now))
        let restored = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(restored.personalLearningSummary(now: now)?.practiceMix == [.reading: 6])
        #expect(restored.switchTargetLanguage(to: "es", now: now))
        #expect(restored.personalLearningSummary(now: now)?.practiceMix == [.listening: 4])
    }

    // MARK: Strength dashes

    @Test func strengthDashesCountTheStreakUpToTheMasteryTarget() {
        let target = Tuning.gapMasteryStreak
        let none = WordStrength(consecutiveCorrect: 0)
        #expect(none.filled == 0 && none.total == target && none.tone == .none && !none.isMastered)
        let building = WordStrength(consecutiveCorrect: 2)
        #expect(building.filled == 2 && building.tone == .building)
        let over = WordStrength(consecutiveCorrect: target + 3)
        #expect(over.filled == target && over.isMastered && over.tone == .mastered && over.fraction == 1)
        #expect(WordStrength(consecutiveCorrect: -1).filled == 0, "a negative streak never lights a dash")
        #expect(WordStrength(consecutiveCorrect: 1, target: 0).total == 1, "the target never drops below one dash")
        #expect(building.spoken == "mastery streak 2 of \(target)")
    }

    @Test func strengthReadsTheGapsOwnStreak() {
        let gap = EngineFixtures.gap("g1", concept: nil, consecutiveCorrect: 3)
        #expect(WordStrength(gap).filled == min(3, Tuning.gapMasteryStreak))
    }

    // MARK: Due chip

    @Test func theDueChipFollowsTheCardRule() {
        #expect(WordUrgency.of(nextReviewAt: now.addingTimeInterval(day), needsTranslation: false,
                               prerequisiteBlocked: false, now: now) == nil, "not due yet: no chip")
        #expect(WordUrgency.of(nextReviewAt: now, needsTranslation: false,
                               prerequisiteBlocked: false, now: now) == .dueNow)
        #expect(WordUrgency.of(nextReviewAt: now.addingTimeInterval(-3.5 * day), needsTranslation: false,
                               prerequisiteBlocked: false, now: now) == .overdue(days: 3))
        // Just past a day overdue reads one day, never zero.
        let justOver = WordUrgency.of(nextReviewAt: now.addingTimeInterval(-day - 60), needsTranslation: false,
                                      prerequisiteBlocked: false, now: now)
        #expect(justOver == .overdue(days: 1) && justOver?.isOverdue == true)
    }

    @Test func aBlockedWordWaitsAndAPendingMeaningHasNoChip() {
        let overdue = now.addingTimeInterval(-7 * day)
        #expect(WordUrgency.of(nextReviewAt: overdue, needsTranslation: false,
                               prerequisiteBlocked: true, now: now) == .waitingOnEarlierSkills,
                "a word no lesson can offer is never stamped overdue (firstrun-8-2)")
        #expect(WordUrgency.of(nextReviewAt: overdue, needsTranslation: true,
                               prerequisiteBlocked: false, now: now) == nil,
                "the Translation pending pill already says it (read-9-2)")
    }

    @Test func dueChipCopyIsSpelledOutForVoiceOver() {
        #expect(WordUrgency.overdue(days: 3).text == "3d overdue")
        #expect(WordUrgency.overdue(days: 3).spoken == "3 days overdue")
        #expect(WordUrgency.overdue(days: 1).spoken == "1 day overdue")
        #expect(WordUrgency.dueNow.text == HomeCopy.dueNowLabel)
        #expect(WordUrgency.waitingOnEarlierSkills.spoken == "Waiting on earlier skills")
    }

    // MARK: Saved feed cards

    private func savedClip(kind: FeedKind, videoId: String?, url: String?, clipStart: Double? = 42) -> SavedFeedItem {
        let video = videoId.map {
            FeedVideo(videoId: $0, durationSeconds: 600, clipStart: clipStart, clipEnd: (clipStart ?? 0) + 30,
                      isShort: kind == .short, thumbnailUrl: "https://i.ytimg.com/vi/\($0)/hq.jpg",
                      isTargetLanguageAudio: true, requiresTargetTranscript: false)
        }
        let item = FeedItem(id: "x:\(videoId ?? "none")", kind: kind, topic: .music, level: nil, title: "Title",
                            source: FeedSource(creator: "Chaîne", platform: videoId == nil ? .news : .youtube, url: url),
                            video: video)
        return SavedFeedItem(item: item, savedAt: now)
    }

    @Test func aSavedClipReopensOnItsSavedMoment() {
        let clip = savedClip(kind: .clip, videoId: "abcdefghijk", url: nil)
        guard case .video(let video, let start) = SavedClipDestination.of(clip) else {
            Issue.record("a saved clip opens the Watch player"); return
        }
        #expect(video.videoId == "abcdefghijk" && video.channel == "Chaîne" && video.durationSeconds == 600)
        #expect(start == 42)
    }

    @Test func aSavedShortPlaysWhole() {
        let short = savedClip(kind: .short, videoId: "abcdefghijk", url: nil)
        guard case .video(_, let start) = SavedClipDestination.of(short) else {
            Issue.record("a saved Short opens the Watch player"); return
        }
        #expect(start == nil)
    }

    @Test func savedNewsOpensItsLinkAndNothingElseIsDeadTapped() {
        let news = savedClip(kind: .news, videoId: nil, url: "https://www.example.com/article")
        #expect(SavedClipDestination.of(news) == .link(URL(string: "https://www.example.com/article")!))
        let bare = savedClip(kind: .news, videoId: nil, url: nil)
        #expect(SavedClipDestination.of(bare) == .unavailable && !SavedClipDestination.of(bare).isOpenable)
        let odd = savedClip(kind: .news, videoId: nil, url: "javascript:alert(1)")
        #expect(SavedClipDestination.of(odd) == .unavailable, "only web links open")
    }

    // MARK: Level ring

    @Test func theRingIsEmptyBeforePlacement() {
        let ring = LevelRingSummary.make(placed: false, level: .A1, inFoundation: true, theta: 0.2,
                                         foundationDone: 3, foundationTarget: 10, readingHeldByGovernor: false)
        #expect(ring.fraction == 0 && ring.badge == "—" && ring.progressLine == HomeCopy.profileNotPlacedLine)
    }

    @Test func inTheFoundationTheRingCountsTowardReading() {
        let ring = LevelRingSummary.make(placed: true, level: .A2, inFoundation: true, theta: 0.2,
                                         foundationDone: 3, foundationTarget: 12, readingHeldByGovernor: false)
        #expect(ring.fraction == 0.25 && ring.badge == "A2")
        #expect(ring.progressLine == HomeCopy.foundationProgress(done: 3, target: 12))
    }

    @Test func afterTheFoundationTheRingFillsTowardTheNextBand() {
        let floor = Tuning.levelThetaFloor(for: .A2), ceiling = Tuning.levelThetaFloor(for: .B1)
        let midway = floor + (ceiling - floor) / 2
        let ring = LevelRingSummary.make(placed: true, level: .A2, inFoundation: false, theta: midway,
                                         foundationDone: 0, foundationTarget: 1, readingHeldByGovernor: false)
        #expect(abs(ring.fraction - 0.5) < 1e-9)
        #expect(ring.progressLine == "50% of the way to B1")
        #expect(LevelRingSummary.bandFraction(theta: ceiling + 5, level: .A2) == 1, "clamped above")
        #expect(LevelRingSummary.bandFraction(theta: floor - 5, level: .A2) == 0,
                "a latched band below its floor reads empty, never negative")
        #expect(LevelRingSummary.bandFraction(theta: 0, level: .C2) == 1, "the top band is full")
        let a1 = LevelRingSummary.bandFraction(theta: Tuning.abilityThetaFloor, level: .A1)
        #expect(a1 == 0, "A1 starts at the ability floor, not minus infinity")
        #expect(LevelRingSummary.nextLevel(after: .C2) == nil && LevelRingSummary.nextLevel(after: .B1) == .B2)
    }

    // MARK: Store summary

    @Test func theSummaryReadsTheStoresOwnNumbersAndGate() {
        let s = EngineFixtures.store()
        s.gaps = [EngineFixtures.gap("a", concept: nil), EngineFixtures.gap("b", concept: nil),
                  EngineFixtures.gap("c", concept: nil, consecutiveCorrect: Tuning.gapMasteryStreak,
                                     mastered: now)]
        s.totalLessonMinutes = 30
        s.lifetimeMinutes = [LearningModality.reading.rawValue: 12]
        let summary = s.profileSummary
        #expect(summary.stats.words == s.visibleGaps.count + s.masteredGaps.count)
        #expect(summary.stats.minutes == 42)
        #expect(summary.stats.streak == s.currentStreak)
        #expect(summary.unlocks.map { $0.modality } == [.reading, .listening, .speaking, .watching])
        for unlock in summary.unlocks {
            #expect(unlock.isOpen == s.canOpen(unlock.modality))
            #expect(unlock.condition == s.unlockCondition(for: unlock.modality))
            #expect(unlock.status == HomeCopy.profileUnlockStatus(s.readiness(for: unlock.modality)))
        }
        #expect(summary.learningLine.hasPrefix("Learning French · "))
    }

    // MARK: Copy

    @Test func deckHeroNeverCallsTheSeededBatchDue() {
        #expect(HomeCopy.deckHeroTitle(due: 4, showsDueCount: true) == "4 to review")
        #expect(HomeCopy.deckHeroTitle(due: 20, showsDueCount: false) == "20 ready to start")
        #expect(HomeCopy.deckHeroTitle(due: 0, showsDueCount: true) == "All caught up")
        #expect(HomeCopy.wordSource("Reading") == "from Reading")
        #expect(HomeCopy.wordCount(1) == "1 word" && HomeCopy.wordCount(3) == "3 words")
    }

    @Test func profileCopyReadsTheLevelAndTime() {
        #expect(HomeCopy.profileLearningLine(language: "French", placed: false, level: .A1, inFoundation: true)
                == "Learning French · Not placed")
        #expect(HomeCopy.profileLearningLine(language: "French", placed: true, level: .A2, inFoundation: true)
                == "Learning French · A2 · Foundation")
        #expect(HomeCopy.profileLearningLine(language: "French", placed: true, level: .B1, inFoundation: false)
                == "Learning French · B1")
        #expect(HomeCopy.profileTime(minutes: 45) == "45 min")
        #expect(HomeCopy.profileTime(minutes: 200) == "3h 20m")
        #expect(HomeCopy.profileTime(minutes: 720) == "12h")
        #expect(HomeCopy.profileTime(minutes: -5) == "0 min")
        #expect(HomeCopy.profileTimeSpoken(minutes: 1) == "1 minute")
        #expect(HomeCopy.profileTimeSpoken(minutes: 200) == "3 hours 20 minutes")
        #expect(HomeCopy.profileTimeSpoken(minutes: 60) == "1 hour")
        #expect(HomeCopy.profileLevelProgress(percent: 130, next: .B1) == "100% of the way to B1")
        #expect(HomeCopy.profileLevelProgress(percent: 10, next: nil) == "Top level — keep it sharp")
        #expect(HomeCopy.profileUnlockStatus(.locked) == ReadinessCopy.lockedLabel)
    }
}
