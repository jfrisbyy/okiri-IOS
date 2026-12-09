import Foundation
import Testing
@testable import Okiri

extension LearningLoopJourneyTests {
    @Test func anotherExpressionInTheSameSkillCannotSatisfyTheSavedCardsDeadline() async throws {
        var content = try inventory()
        let otherIndex = try #require(content.firstIndex { $0.conceptId != conceptID })
        content[otherIndex].conceptId = conceptID
        let other = content[otherIndex]
        let disk = ScratchDefaults()
        let store = try open(disk, content: content)
        _ = store.beginSession(userId: "loop-same-skill")
        store.concepts.append(EngineFixtures.concept(conceptID, category: .vocabulary))
        store.gaps = content
        let saved = try saveEncounter(in: store, at: start)
        #expect(other.frenchWord != saved.frenchWord)
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let key = try await closeHint(in: store, archiveRoot: root, at: start + 60)
        let entry = try #require(try await SpeakArchive(root: root).entry(for: key))

        // A graded meaning pick gives this item a real FSRS deadline. A different
        // expression then supplies recall proof to the very same concept.
        store.recordAnswer(gapId: saved.id, correct: true, format: .multipleChoice,
                           firstTry: true, now: start + 240)
        store.recordAnswer(gapId: other.id, correct: true, format: .translation,
                           firstTry: true, now: start + 300)
        let due = try #require(store.gaps.first { $0.id == saved.id }?.nextReviewAt)
        #expect(due > start + 300)
        #expect(store.concept(conceptID)?.proof.has(.recall) == true)
        // Same store, inventory, prior recognition, unrelated recall, clock and seed.
        // Only delivery of the archived hint differs between the two eligible pages.
        let undelivered = await page(store, at: due)
        #expect(!undelivered.items.contains { $0.quickCheck?.recall?.gapId == saved.id })
        let caller = context(for: store)
        _ = store.recordJournalEvidence(entry, authorizedBy: caller, current: caller)
        #expect(store.pendingSpeakPractice(at: due).contains { $0.gap?.id == saved.id })
        let early = await page(store, at: due - 1)
        #expect(!early.items.contains { $0.quickCheck?.recall?.gapId == saved.id })

        var rng = LessonRandom(seed: 17)
        let eligible = store.feedRecallChecks(targets: store.feedProvingTargets(now: due), now: due, rng: &rng)
        #expect(eligible.contains { $0.quickCheck?.recall?.gapId == saved.id })
        let onTime = await page(store, at: due)
        // Another word already supplied this concept's recall proof. Earlier slots may
        // serve other needs before the individually scheduled expression wins a slot.
        for _ in 1..<8 {
            if onTime.items.contains(where: { $0.quickCheck?.recall?.gapId == saved.id }) { break }
            await onTime.loadMoreIfNeeded(currentIndex: onTime.items.count - 1, now: due)
        }
        let slot = try #require(onTime.items.firstIndex { $0.quickCheck?.recall?.gapId == saved.id })
        let card = onTime.items[slot]
        print("LearningLoop same-skill exact due UTC=\(due) first eligible retrieval scroll=\(slot + 1)")
        let prompt = try #require(card.quickCheck?.recall)
        #expect(prompt.practiceOrigin == entry.evidenceOrigin)
        #expect(onTime.answerRecallCheck(card, typed: prompt.answer, now: due) == .correct)
        let retrieved = try #require(store.gaps.first { $0.id == saved.id })
        #expect(retrieved.lastIndependentRecallAt == due && retrieved.nextReviewAt > due)
        #expect(!store.pendingSpeakPractice(at: due).contains { $0.gap?.id == saved.id })
    }
}
