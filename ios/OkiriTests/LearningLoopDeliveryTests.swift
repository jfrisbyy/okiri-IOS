import Foundation
import Testing
@testable import Okiri

@MainActor
struct LearningLoopDeliveryTests {
    private let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]
    private let french = SpeakEvidencePack(languageCode: "fr", variety: "standard-european", revision: "1")
    private let spanish = SpeakEvidencePack(languageCode: "es", variety: "fixture", revision: "1")

    private func context(_ store: AppStore) -> SpeakJournalContext {
        SpeakJournalContext(ownerID: store.speakJournalContext.ownerID, targetLanguage: store.activeLanguageCode,
                            nativeLanguage: "en", level: .A2,
                            processingConsent: ConsentRecord(version: 1, grantedAt: EngineFixtures.now),
                            trainingConsent: nil, pack: store.activeSpeakEvidencePack, bookingCalendar: store.calendar)
    }

    /// Close real archive entries under colliding IDs. Only the archive owns private session data.
    private func close(_ store: AppStore, archive: SpeakArchive, at start: Date) async throws -> SpeakArchiveKey {
        let caller = context(store)
        var session = SpeakFixtures.spoken("fixture synthetic sample", language: caller.targetLanguage, id: "shared-session")
        session.startedAt = start
        session.endedAt = start + 120
        let match = SpeakMatch(m: "m1", sentence: 0, conceptId: "negation", form: "synthetic sample", range: .init(1, 2))
        let key = SpeakArchiveKey(ownerID: caller.ownerID, language: caller.targetLanguage, sessionID: session.id)
        let booking = try #require(store.journalBookingOrigin(for: session, context: caller))
        _ = try await archive.finish(key: key, generation: 1, session: session, recordingURL: nil, analysisPending: false,
                                     analysisEvidence: .init(concepts: [], matches: [match]),
                                     evidenceOrigin: booking, evidenceAuthorization: caller)
        return key
    }

    @Test func suspendedDeliveryRechecksWorkspaceAndReplaysOnceInItsOriginalEditionAndDay() async throws {
        let name = "learning-loop-delivery-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: name))
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(name)
        defer {
            defaults.removePersistentDomain(forName: name)
            try? FileManager.default.removeItem(at: folder)
        }
        let originalDay = Date(timeIntervalSince1970: 1_800_057_590.125)
        let later = originalDay + 3 * EngineFixtures.day
        let key: SpeakArchiveKey
        do {
            let store = AppStore(persistence: defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
            _ = store.beginSession(userId: "delivery-learner")
            store.speakPackInventory = { $0 == "fr" ? french : spanish }
            store.calendar.timeZone = try #require(TimeZone(secondsFromGMT: -7 * 3600))
            let archive = SpeakArchive(root: folder)
            key = try await close(store, archive: archive, at: originalDay)
            // First authorization happens before the archive actor read. The workspace
            // has changed when the awaited delivery resumes on the main actor.
            var reads = 0
            let result = try await store.replayJournalEvidence(key, in: archive) {
                reads += 1
                var caller = context(store)
                if reads > 1 { caller.assignmentContextID = "class-fixture" }
                return caller
            }
            guard case .deferred = result else { Issue.record("Expected held personal delivery"); return }
            #expect(reads == 2)
            let closed = try #require(try await archive.entry(for: key))
            var classroom = context(store)
            classroom.assignmentContextID = "class-fixture"
            #expect(store.journalBookingOrigin(for: closed.session, context: classroom) == nil)
            #expect(store.activePackSpeakReceipts.isEmpty)
            #expect(store.concept("negation")?.proof.isEmpty == true)
            try #require(store.switchTargetLanguage(to: "es", now: later))
            let colliding = try await close(store, archive: archive, at: later)
            #expect(colliding.sessionID == key.sessionID)
            _ = try await store.replayJournalEvidence(key, in: archive) { context(store) }
            #expect(store.activePackSpeakReceipts.isEmpty)
            _ = try await store.replayJournalEvidence(colliding, in: archive) { context(store) }
            let spanishReceipt = try #require(store.activePackSpeakReceipts.first)
            #expect(spanishReceipt.origin.pack == spanish)
            #expect(store.concept("negation")?.proof.productiveDays == [spanishReceipt.origin.dayKey])
            try #require(store.switchTargetLanguage(to: "fr", now: later))
            store.flush()
        }

        let reopened = AppStore(persistence: defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        let retained = SpeakArchive(root: folder)
        let original = try #require(try await retained.entry(for: key)?.evidenceOrigin)
        #expect(original.occurredAt == originalDay)
        reopened.calendar.timeZone = try #require(TimeZone(secondsFromGMT: 12 * 3600))
        #expect(reopened.dayKey(originalDay) != original.dayKey)
        let replacement = SpeakEvidencePack(languageCode: "fr", variety: french.variety, revision: "2")
        for unavailable in [replacement, nil] {
            reopened.speakPackInventory = { _ in unavailable }
            let replay = try await reopened.replayJournalEvidence(key, in: retained) { context(reopened) }
            guard case .deferred = replay else { Issue.record("Expected original edition to remain pending"); return }
            #expect(reopened.concept("negation")?.proof.isEmpty == true)
        }

        reopened.speakPackInventory = { _ in french }
        for _ in 0..<2 {
            _ = try await reopened.replayJournalEvidence(key, in: retained) { context(reopened) }
        }
        #expect(reopened.activePackSpeakReceipts.map(\.origin) == [original])
        #expect(reopened.concept("negation")?.proof.productiveDays == [original.dayKey])
        #expect(reopened.concept("negation")?.observationCount == Tuning.speakEvidenceWeight)
        #expect(reopened.speakEvidenceLedger(language: "fr").booked[original.plannerSessionId] == ["c:negation"])
        let safeReceipt = String(decoding: try JSONEncoder().encode(reopened.activePackSpeakReceipts), as: UTF8.self)
        #expect(!safeReceipt.contains("synthetic sample"))
    }
}

extension LearningLoopJourneyTests {
    @Test func hiddenAndUnavailablePracticeKeepTheSameDueCardAndReceipt() async throws {
        let disk = ScratchDefaults()
        let content = try inventory()
        let store = try open(disk, content: content)
        _ = store.beginSession(userId: "loop-filter")
        store.concepts.append(EngineFixtures.concept(conceptID, category: .vocabulary))
        store.gaps = content
        let saved = try saveEncounter(in: store, at: start)
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let key = try await closeHint(in: store, archiveRoot: root, at: start + 60)
        let archive = SpeakArchive(root: root)
        let entry = try #require(try await archive.entry(for: key))
        let caller = context(for: store)
        _ = store.recordJournalEvidence(entry, authorizedBy: caller, current: caller)

        let first = await page(store, at: start + 240)
        let recognition = try #require(first.items.first { $0.quickCheck?.gapId == saved.id })
        let choice = try #require(recognition.quickCheck?.options.firstIndex(of: "Hello"))
        try #require(first.answerQuickCheck(recognition, optionIndex: choice, now: start + 240) == true)
        let due = start + EngineFixtures.day
        let deadline = try #require(store.gaps.first { $0.id == saved.id }?.nextReviewAt)
        let receipt = try #require(store.activePackSpeakReceipts.first)
        #expect(deadline <= due)
        #expect(receipt.origin.eventId == key.sessionID)
        let practice: [FeedKind] = [.quickCheck, .microLesson, .speakPrompt, .talkScene, .textScene]
        for kind in practice { first.setHidden(kind, true) }
        store.flush()

        let restored = try open(disk, content: content)
        let hidden = await page(restored, at: due)
        #expect(hidden.items.contains { $0.kind.isContent })
        #expect(hidden.items.allSatisfy { !practice.contains($0.kind) })
        #expect(restored.activePackSpeakReceipts == [receipt])
        #expect(restored.dueNow(at: due).contains { $0.id == saved.id })
        for kind in practice { hidden.setHidden(kind, false) }

        let available = await page(restored, at: due)
        let oldCard = try #require(available.items.first { $0.quickCheck?.recall?.gapId == saved.id })
        // Simulate the current catalogue withdrawing this cue's use. The personal
        // Library and scheduler still own the saved card and the delivered evidence.
        let currentSourcePolicy = restored.maySaveContextualSelection
        restored.maySaveContextualSelection = { _, _ in false }
        #expect(available.answerRecallCheck(oldCard, typed: "bonjour", now: due) == nil)
        let missing = await page(restored, at: due)
        #expect(!missing.items.contains { $0.quickCheck?.recall?.gapId == saved.id })
        #expect(missing.items.contains { $0.kind.isContent })
        #expect(restored.activePackSpeakReceipts == [receipt])
        #expect(restored.concept(conceptID)?.proof.recallDays.isEmpty == true)
        #expect(restored.gaps.first { $0.id == saved.id }?.nextReviewAt == deadline)

        restored.maySaveContextualSelection = currentSourcePolicy
        let eligible = await page(restored, at: due)
        #expect(eligible.items.contains { $0.quickCheck?.recall?.gapId == saved.id })
        #expect(restored.activePackSpeakReceipts == [receipt])
    }
}

extension LearningLoopJourneyTests {
    @Test func journalFinishBooksTheAuthoredMatchAndReopenKeepsItsOriginalDay() async throws {
        let disk = ScratchDefaults()
        let content = try inventory()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let store = try open(disk, content: content)
        store.concepts.append(EngineFixtures.concept(conceptID, category: .vocabulary))
        store.gaps = content
        let saved = try saveEncounter(in: store, at: start)
        let caller = context(for: store)
        let archive = SpeakArchive(root: root)
        // A guest closes locally. Use final timed recognition words at the provider
        // boundary and let Journal.finish find the authored match and book it.
        let assist = SpeakJournalAssist(segment: { _, _, _ in nil }, bridge: { _, _, _ in throw CancellationError() })
        var clock = start
        let journal = SpeakJournal(assist: assist, archive: archive, now: { clock }, localLanguageID: { nil })
        let scope = try #require(journal.begin(context: caller, prompt: nil, now: clock))
        journal.configure(scope, plan: .journal(language: "fr", nativeLanguage: "en", table: .empty),
                          isAuthorized: { true })
        let utterance = SpeakFixtures.spoken("bonjour")
        journal.receive(SpeakTimelineEvent(sequence: 0, revision: 1, words: utterance.words,
                                           sentences: utterance.sentences, isFinal: true), from: scope)
        clock += 120
        try #require(journal.beginFinish(scope))
        try #require(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { caller }, store: store))
        let entry = try #require(try await archive.entry(for: scope.archiveKey))
        let origin = try #require(entry.evidenceOrigin)
        let receipt = try #require(store.speakEvidenceReceipt(for: origin))
        #expect(receipt.independentLibraryMatches.map(\.gapID) == [saved.id])
        #expect(receipt.decisions.map(\.conceptId) == [conceptID])
        #expect(origin.dayKey == store.dayKey(start))
        #expect(store.concept(conceptID)?.proof.productiveDays == [origin.dayKey])
        let next = try open(disk, content: content)
        _ = try await next.replayJournalEvidence(scope.archiveKey, in: SpeakArchive(root: root)) { context(for: next) }
        #expect(next.activePackSpeakReceipts == [receipt])
        #expect(next.concept(conceptID)?.observationCount == Tuning.speakEvidenceWeight)
    }
}
