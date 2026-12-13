import Foundation
import Testing
@testable import Okiri

@MainActor
struct FrenchLaunchJourneyTests {
    private let start = EngineFixtures.now
    private let skill = "greetings-politeness"
    private let phraseID = "greetings-politeness.10"
    private let accountID = "returning-learner"

    // One teachable A1 skill makes the level boundary observable without
    // bypassing the mastery rule. Every prompt and gloss comes from the bundle.
    private func inventory() throws -> [GapItem] {
        let url = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
            .appendingPathComponent("Resources/FoundationContent.json")
        let file = try FoundationContentLoader.file ?? FoundationContentLoader.load(from: url)
        return FoundationContentLoader.gaps(from: file, now: start).filter { $0.conceptId == skill }
    }

    private func open(_ disk: ScratchDefaults, _ content: [GapItem]) -> AppStore {
        let store = AppStore(persistence: disk.defaults)
        store.calendar.timeZone = .gmt
        store.foundationContent = { _ in content }
        return store
    }

    private func capture(_ item: GapItem, in store: AppStore) throws -> (GapItem, CaptureDraft) {
        let source = try #require(ContextualCaptureSource(
            scope: .personal, targetLanguageCode: "fr", itemID: phraseID, attributionID: "foundation",
            cues: [.init(id: "cue", revision: "1", text: item.frenchWord, timestamp: 0, tokenRanges: [0..<2, 3..<9])],
            allowsCrossCueSelection: false))
        store.maySaveContextualSelection = { source.validates($0) && $1.scope == .personal }
        let selection = try #require(source.select(from: .init(cueID: "cue", index: 0), through: .init(cueID: "cue", index: 1)))
        #expect(selection.surfaceForm == item.frenchWord)
        let gloss = WordGloss(term: selection.surfaceForm, translation: item.englishTranslation,
                              explanation: item.explanation, example: item.exampleSentence,
                              exampleTranslation: item.exampleTranslation)
        let sense = ReviewedSense(inventoryID: "foundation", senseID: phraseID, examples: [])
        let draft = try #require(CaptureBuilder.contextualDraft(
            selection: selection, access: store.personalLibraryAccess, sourceType: .listening, sourceTab: "watch",
            lookup: .gloss(gloss), reviewed: .init(selection: selection, gloss: gloss, sense: sense, conceptID: skill)))
        let outcome = store.capture(draft, now: start + 15)
        let saved = try #require(store.libraryCards(.phrases).first { $0.reviewedSense == sense })
        #expect(outcome == .saved(saved))
        #expect(store.capture(draft, now: start + 16) == .duplicate(saved))
        return (saved, draft)
    }

    private func practice(_ saved: GapItem, draft: CaptureDraft, in store: AppStore) throws {
        let card = try #require(store.savedPracticeCard(for: draft, access: store.personalLibraryAccess, now: start + 30))
        let questions = try #require(card.microLesson?.items)
        #expect(questions.count == 3 && questions.first?.gapId == saved.id)
        let asked = Set(questions.map(\.gapId))
        let meanings = Set(store.gaps.filter { asked.contains($0.id) }.map(\.englishTranslation))
        #expect(meanings.count == 3)
        #expect(questions.allSatisfy { Set($0.options) == meanings })
        let model = FeedModel(store: store, sources: LearningLoopJourneyTests().catalogue, seed: 12)
        for (index, question) in questions.enumerated() {
            let choice = question.correctIndex
            #expect(model.answerMicroLesson(card, itemIndex: index, optionIndex: choice, now: start + 30) == true)
            #expect(model.answerMicroLesson(card, itemIndex: index, optionIndex: choice, now: start + 31) == nil)
        }
        #expect(model.microLessonScore(for: card).correct == 3)
        #expect(store.concept(skill)?.proof.recognitionDays == [store.dayKey(start)])
        #expect(store.concept(skill)?.proof.recallDays.isEmpty == true)
        #expect(store.certifiedLevel == .A1)
    }

    @Test func savedFrenchPhraseReachesAnExistingAccountWithItsScheduleAndProof() async throws {
        let content = try inventory()
        let phrase = try #require(content.first { $0.contentItemId == phraseID })
        let disk = ScratchDefaults()
        let guest = open(disk, content)
        #expect(guest.isGuest && !guest.hasCompletedAssessment)
        #expect(guest.currentTargetLanguage.code == "fr")
        let feed = await LearningLoopJourneyTests().page(guest, at: start)
        let media = try #require(feed.items.first { $0.kind != .today })
        #expect(media.kind.isContent)
        feed.cardDidAppear(media, awaitingFrame: media.kind.isVideo, now: start)
        if media.kind.isVideo { feed.cardPlaybackBecameUseful(media, now: start) }
        feed.cardDidDisappear(media, watchedSeconds: media.kind.isVideo ? 10 : nil, now: start + 10)

        guest.gaps = []
        let (saved, draft) = try capture(phrase, in: guest)
        #expect(guest.savedPracticeCard(for: draft, access: guest.personalLibraryAccess, now: start + 29) == nil)
        guest.gaps += content.filter { $0.contentItemId != phraseID }
        let set = try #require(guest.createLibraryReviewSet(named: "Greetings", scope: guest.libraryReviewScope))
        guest.setLibraryReviewMembership(cardID: saved.id, in: set.id, included: true)
        #expect(!guest.needsAccount && guest.concept(skill)?.proof.isEmpty == true)
        try practice(saved, draft: draft, in: guest)
        #expect(guest.savedPracticeCard(for: draft, access: guest.personalLibraryAccess, now: start + 32) == nil)
        guest.save(pushToCloud: false)
        guest.flush()

        // Reopen offline. A named set shares the exact FSRS deadline of its card.
        let learner = open(disk, content)
        let scheduled = try #require(learner.gaps.first { $0.id == saved.id })
        #expect(scheduled.reviewCount == 1 && scheduled.nextReviewAt > start + 30)
        let due = scheduled.nextReviewAt
        #expect(!learner.swipeReviewQueue(setID: set.id, now: due - 1).isDue)
        let queue = learner.swipeReviewQueue(setID: set.id, now: due)
        #expect(queue.isDue && queue.gapIds == [saved.id])
        let card = try #require(learner.swipeReviewCard(saved.id, in: queue))
        let recallAt = max(due, start + EngineFixtures.day)
        var rng = LessonRandom(seed: 12)
        let prompt = try #require(FeedProving.recallPrompt(for: card, rng: &rng))
        let check = FeedProving.recallCheckItem(prompt, title: skill, level: .A1, dayKey: learner.dayKey(recallAt),
                                               tag: nil, language: .french)
        let model = FeedModel(store: learner, sources: LearningLoopJourneyTests().catalogue, seed: 12)
        #expect(model.answerRecallCheck(check, typed: prompt.answer, now: recallAt) == .correct)
        #expect(model.answerRecallCheck(check, typed: prompt.answer, now: recallAt) == nil)
        let recalled = try #require(learner.gaps.first { $0.id == saved.id })
        #expect(recalled.lastIndependentRecallAt == recallAt && recalled.nextReviewAt > recallAt)
        #expect(!learner.swipeReviewQueue(setID: set.id, now: recallAt).isDue)
        #expect(learner.certifiedLevel == .A1, "One retrieval alone cannot clear the evidence threshold")
        let profile = try #require(learner.personalLearningSummary(now: recallAt))
        #expect(profile.recalledSkills == 1 && profile.productiveSkills == 1)

        // Answer distinct authored items from the proving queue to reach the
        // estimate threshold. No seed, passive view or self-rating supplies proof.
        let targets = learner.feedProvingTargets(now: recallAt)
        let checks = learner.feedRecallChecks(targets: targets, limit: content.count, now: recallAt, rng: &rng)
        for item in checks {
            let typed = try #require(item.quickCheck?.recall)
            #expect(model.answerRecallCheck(item, typed: typed.answer, now: recallAt) == .correct)
        }
        let earned = try #require(learner.concept(skill))
        #expect(earned.isProvenMastered && earned.proof.correctDays.count == 2)
        #expect(learner.certifiedLevel == .A2 && learner.pendingLevelUp?.to == .A2)
        let guestID = learner.guestRecordId
        learner.beginSession(userId: accountID)
        #expect(learner.owesGuestMerge(to: accountID))
        #expect(!learner.recordSwipeReview(gapId: saved.id, in: queue, verdict: .again, now: recallAt))

        let existing = AppStore(persistence: nil)
        existing.beginSession(userId: accountID)
        existing.recordActivityMinutes(.reading, minutes: 7, now: start)
        let sync = CloudSync(defaults: disk.defaults)
        sync.runsLaunchTimer = false
        ScriptedFetch(.snapshot(existing.makeSnapshot(), serverUpdatedAt: start)).install(on: sync)
        var uploaded: ProgressSnapshot?
        sync.uploadOverride = { row in
            uploaded = row
            return "2027-01-20T10:00:01.000000+00:00"
        }
        await sync.reconcile(store: learner, userId: accountID, initial: true)
        let row = try #require(uploaded)
        #expect(row.mergedGuestRecordIds?.filter { $0 == guestID }.count == 1)
        #expect(!learner.owesGuestMerge(to: accountID))
        #expect(learner.libraryReviewSet(set.id)?.cardIDs == [saved.id])
        #expect(learner.totalMinutes(.reading) == 7)
        sync.setUser(nil)
        learner.clearForSignOut()
        #expect(learner.isGuest && learner.gaps.isEmpty && learner.libraryReviewSets.isEmpty)
        #expect(learner.provenConceptIds.isEmpty && learner.guestRecordId != guestID)

        // Restore only the serialized account record on a clean device.
        let data = try JSONEncoder().encode(row)
        let restoredDisk = ScratchDefaults()
        let restored = open(restoredDisk, content)
        restored.beginSession(userId: accountID)
        restored.apply(snapshot: try JSONDecoder().decode(ProgressSnapshot.self, from: data))
        let matches = restored.libraryCards(.phrases).filter { $0.id == saved.id }
        #expect(matches.count == 1 && matches.first?.reviewCount == 2)
        #expect(matches.first?.nextReviewAt == recalled.nextReviewAt)
        #expect(matches.first?.lastIndependentRecallAt == recallAt)
        #expect(restored.concept(skill)?.proof == earned.proof)
        #expect(restored.concept(skill)?.testedObservations == earned.testedObservations)
        #expect(restored.certifiedLevel == .A2)
    }

    @Test func skippingTheTestKeepsTheStartingBandPrivateForAtMostSevenDays() throws {
        let disk = ScratchDefaults()
        let content = try inventory()
        let store = open(disk, content)
        store.beginSession(userId: accountID)
        #expect(store.needsPlacementChoice)
        store.startContinuousPlacement(now: start)
        #expect(!store.needsPlacementChoice && store.levelFloor == .A1)
        let deadline = try #require(store.continuousPlacementDeadline)
        #expect(deadline == start + 7 * EngineFixtures.day)
        store.flush()

        let learner = open(disk, content)
        let before = deadline - 1
        let ring = learner.levelRingBadge(at: before)
        #expect(ring.displayedLevel == nil && ring.line == "Finding your level")
        #expect(ring.spoken == ring.line && !ring.goalLine.contains("A1"))
        #expect(!learner.learnPath(now: before).contains { $0.isCurrent })
        let profile = learner.profileSummary(at: before)
        #expect(profile.learningLine == "Learning French · Finding your level")
        #expect(profile.ring.badge == ring.badge && profile.ring.progressLine == ring.line)
        let today = learner.feedPracticeSnapshot(now: before)
        #expect(today.levelBadge == ring.badge && today.levelLine == ring.line)
        #expect(learner.commitContinuousStartingPoint(now: before) == nil)

        #expect(learner.commitContinuousStartingPoint(now: deadline) == .A1)
        #expect(learner.continuousPlacementDeadline == nil)
        #expect(learner.levelRingBadge(at: deadline).displayedLevel == .A1)
        #expect(learner.provenConceptIds.isEmpty)
        // The engine can change its estimate without changing the visible band.
        learner.abilityTheta = Tuning.placementTheta(for: .B1)
        #expect(learner.profileSummary(at: deadline).ring.badge == "A1")
        #expect(learner.profileSummary(at: deadline).learningLine.contains("A1"))
    }

    @Test func midnightOnTwoDevicesIsOneSittingUntilTheSpacingBoundary() {
        var account = EngineFixtures.earned(skill, category: .register)
        var guest = EngineFixtures.earned(skill, category: .register)
        let before = "2027-01-15", after = "2027-01-16"
        account.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                                   evidence: [.recognition], at: start, dayKey: before)
        guest.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                                 evidence: [.recall, .productive], at: start + 600, dayKey: after)
        var merged = account.mergingEvidence(from: guest)
        #expect(merged.proof.correctDays == [before])
        #expect(merged.proof.has(.recognition) && merged.proof.has(.recall) && merged.proof.has(.productive))
        #expect(merged.provenAt == nil && !merged.isProvenMastered)
        #expect(guest.mergingEvidence(from: account).proof == merged.proof)
        #expect(merged.mergingEvidence(from: guest) == merged)
        merged.applyMasteryAnswer(correct: true, weight: 1, isCheckIn: false, untested: false,
                                  evidence: [.recall], at: start + Tuning.masteryProofMinSpacing, dayKey: after)
        #expect(merged.isProvenMastered && merged.proof.correctDays == [before, after])
    }
}
