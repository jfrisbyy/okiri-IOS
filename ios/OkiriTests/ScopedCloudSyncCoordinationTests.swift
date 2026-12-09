import Foundation
import Testing
@testable import Okiri

@MainActor
struct ScopedCloudSyncCoordinationTests {
    private let conceptID = "negation"
    private let accountID = "synthetic-account"
    private let now = EngineFixtures.now
    private static let registry: [TargetLanguageConfig] = [.french, .synthetic("es")]

    private func store(_ defaults: UserDefaults? = nil) -> AppStore {
        AppStore(persistence: defaults, languageRegistry: Self.registry, allowsSyntheticLanguages: true)
    }

    private func proof(_ kinds: Set<MasteryEvidenceKind>, day: String, date: Date, in store: AppStore) throws {
        let index = try #require(store.concepts.firstIndex { $0.id == conceptID })
        store.concepts[index].proof.record(kinds, dayKey: day)
        store.concepts[index].lastTestedAt = date
        store.concepts[index].observationCount += 1
        store.save()
        store.flush()
    }

    @Test func guestRetryRebasesCountersAndKeepsDisjointProofInEachLanguage() async throws {
        let scratch = ScratchDefaults()
        let account = store()
        try proof([.recognition], day: "2027-01-10", date: now, in: account)
        account.xp = 70
        account.sessionIndex = 2
        let accountRow = account.makeSnapshot()

        let guest = store(scratch.defaults)
        try proof([.recall, .productive], day: "2027-01-11", date: now.addingTimeInterval(86_400), in: guest)
        guest.xp = 30
        guest.sessionIndex = 1
        var localSpeak = SpeakEvidenceLedger()
        localSpeak.booked["private-synthetic-attempt"] = [conceptID]
        guest.storeSpeakEvidenceLedger(localSpeak, language: "fr")
        #expect(guest.switchTargetLanguage(to: "es", now: now))
        #expect(guest.concept(conceptID)?.proof.isEmpty == true)
        try proof([.recognition], day: "2027-01-12", date: now, in: guest)
        #expect(guest.switchTargetLanguage(to: "fr", now: now))

        guest.beginSession(userId: accountID)
        let first = CloudSync(defaults: scratch.defaults)
        first.fetchOverride = { _ in .snapshot(accountRow, serverUpdatedAt: self.now) }
        first.uploadOverride = { _ in throw AccountSnapshotConflict() }
        await first.reconcile(store: guest, userId: accountID, initial: true)
        #expect(guest.xp == 100 && guest.sessionIndex == 3)
        #expect(guest.concept(conceptID)?.proof.correctDays == ["2027-01-10", "2027-01-11"])
        #expect(guest.owesGuestMerge(to: accountID))

        // Another device advances the account before this device can retry its staged move.
        try proof([.recognition], day: "2027-01-13", date: now.addingTimeInterval(172_800), in: account)
        account.xp = 80
        account.sessionIndex = 3
        let changedAccount = account.makeSnapshot()
        let restarted = store(scratch.defaults)
        let retry = CloudSync(defaults: scratch.defaults)
        retry.fetchOverride = { _ in .snapshot(changedAccount, serverUpdatedAt: self.now.addingTimeInterval(60)) }
        var uploaded: ProgressSnapshot?
        retry.uploadOverride = { uploaded = $0; return nil }
        await retry.reconcile(store: restarted, userId: accountID, initial: true)
        let row = try #require(uploaded)
        #expect(row.xp == 110 && row.sessionIndex == 4)
        #expect(row.mergedGuestRecordIds?.filter { $0 == guest.guestRecordId } == [guest.guestRecordId])
        #expect(!restarted.owesGuestMerge(to: accountID))
        let json = try JSONEncoder().encode(row)
        #expect(!String(decoding: json, as: UTF8.self).contains("private-synthetic-attempt"))

        let relaunched = store(scratch.defaults)
        let french = try #require(relaunched.concept(conceptID)?.proof)
        #expect(french.recognitionDays == ["2027-01-10", "2027-01-13"])
        #expect(french.recallDays == ["2027-01-11"] && french.productiveDays == ["2027-01-11"])
        #expect(relaunched.speakEvidenceLedger(language: "fr").booked == localSpeak.booked)
        #expect(relaunched.switchTargetLanguage(to: "es", now: now))
        #expect(relaunched.concept(conceptID)?.proof.correctDays == ["2027-01-12"])
        #expect(relaunched.speakEvidenceLedger(language: "es").booked.isEmpty)
        #expect(relaunched.switchTargetLanguage(to: "fr", now: now))
        #expect(relaunched.concept(conceptID)?.proof == french && relaunched.xp == 110)
    }

    @Test func staleReadsCannotApplyAfterLanguageRoundTripOrAccountChange() async throws {
        let scratch = ScratchDefaults()
        let subject = store(scratch.defaults)
        subject.beginSession(userId: accountID)
        try proof([.recognition], day: "2027-01-10", date: now, in: subject)
        let other = store()
        #expect(other.switchTargetLanguage(to: "es", now: now))
        try proof([.recall], day: "2027-01-13", date: now, in: other)
        var delayed = other.makeSnapshot()
        delayed.clientUpdatedAt = now.addingTimeInterval(1_000_000_000)

        let cloud = CloudSync(defaults: scratch.defaults)
        cloud.runsLaunchTimer = false
        let read = HeldFetch()
        read.install(on: cloud)
        let first = Task { await cloud.reconcileAtLaunch(store: subject, userId: accountID) }
        while !read.isHolding { await Task.yield() }
        cloud.launchCheckpoint(store: subject, userId: accountID, elapsed: cloud.launchReconcileBudget)
        #expect(cloud.launchGate(for: accountID) == .ready)

        let original = subject.learnerActivation
        #expect(!other.isCurrentActivation(original))
        #expect(subject.switchTargetLanguage(to: "es", now: now))
        try proof([.productive], day: "2027-01-12", date: now, in: subject)
        #expect(subject.switchTargetLanguage(to: "fr", now: now))
        #expect(!subject.isCurrentActivation(original))
        read.release(.snapshot(delayed, serverUpdatedAt: delayed.clientUpdatedAt))
        await first.value
        #expect(subject.activeLanguageCode == "fr")
        #expect(subject.concept(conceptID)?.proof.correctDays == ["2027-01-10"])
        #expect(subject.parkedLanguageRecord("es")?.concepts?.first { $0.id == conceptID }?.proof.correctDays == ["2027-01-12"])
        #expect(cloud.launchGate(for: accountID) == .ready)
        #expect(cloud.shouldReconcileOnForeground(userId: accountID))

        let second = Task { await cloud.reconcile(store: subject, userId: accountID, initial: true) }
        while !read.isHolding { await Task.yield() }
        cloud.setUser(nil, keepMarkers: true)
        subject.beginSession(userId: "another-synthetic-account")
        try proof([.recognition], day: "2027-01-16", date: now, in: subject)
        read.release(.snapshot(delayed, serverUpdatedAt: delayed.clientUpdatedAt))
        await second.value
        #expect(subject.activeLanguageCode == "fr")
        #expect(subject.concept(conceptID)?.proof.correctDays == ["2027-01-16"])
        #expect(cloud.userId == nil)
    }

    @Test func concurrentSignedInChangesAreMergedAfterAWriteConflict() async throws {
        let scratch = ScratchDefaults()
        let local = store(scratch.defaults)
        local.beginSession(userId: accountID)
        try proof([.recognition], day: "2027-01-10", date: now, in: local)
        local.xp = 100

        let cloud = CloudSync(defaults: scratch.defaults)
        var upload: ProgressSnapshot?
        cloud.fetchOverride = { _ in .none }
        cloud.uploadOverride = { upload = $0; return "2027-01-10T08:00:00Z" }
        await cloud.reconcile(store: local, userId: accountID, initial: true)
        let shared = try #require(upload)

        let other = store()
        other.apply(snapshot: shared)
        try proof([.recognition], day: "2027-01-11", date: now.addingTimeInterval(86_400), in: other)
        other.xp = 120
        var changed = other.makeSnapshot()
        changed.accountWriteId = "independent-account-write"
        let changedRow = changed

        try proof([.recall, .productive], day: "2027-01-12", date: now.addingTimeInterval(172_800), in: local)
        local.xp = 115
        cloud.progressDidChange(local)
        cloud.uploadOverride = { _ in throw AccountSnapshotConflict() }
        #expect(await cloud.flushPending(store: local) == false)
        cloud.fetchOverride = { _ in .snapshot(changedRow, serverUpdatedAt: self.now) }
        cloud.uploadOverride = { upload = $0; return nil }
        #expect(await cloud.flushPending(store: local))
        #expect(local.concept(conceptID)?.proof.recognitionDays == ["2027-01-10", "2027-01-11"])
        #expect(local.concept(conceptID)?.proof.recallDays == ["2027-01-12"])
        #expect(upload?.xp == 120)
        #expect(upload?.mergedGuestRecordIds == nil)
    }

    @Test func unscopedLegacyProgressUsesTheDocumentedLanguage() throws {
        let scratch = ScratchDefaults()
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        var concept = try #require(ConceptTaxonomy.seed().first { $0.id == conceptID })
        concept.proof.record([.recognition], dayKey: "2027-01-10")
        concept.observationCount = 1
        concept.lastTestedAt = now
        scratch.defaults.set(try encoder.encode([concept]), forKey: "ff.concepts.v1")
        scratch.defaults.set(try encoder.encode(LanguagePair(native: .english, target: .spanish)), forKey: "ff.languagePair.v1")
        let migrated = store(scratch.defaults)
        #expect(migrated.activeLanguageCode == "fr")
        #expect(migrated.concept(conceptID)?.proof.recognitionDays == ["2027-01-10"])
        #expect(migrated.switchTargetLanguage(to: "es", now: now))
        #expect(migrated.concept(conceptID)?.proof.isEmpty == true)
        #expect(migrated.switchTargetLanguage(to: "fr", now: now))
        #expect(migrated.concept(conceptID)?.proof.recognitionDays == ["2027-01-10"])

        var backup = migrated.makeSnapshot()
        backup.schemaVersion = nil
        backup.activeLanguage = nil
        backup.learnerLanguages = nil
        backup.languages = nil
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let legacy = try decoder.decode(ProgressSnapshot.self, from: encoder.encode(backup))
        let restored = store()
        #expect(restored.switchTargetLanguage(to: "es", now: now))
        restored.apply(snapshot: legacy)
        #expect(restored.activeLanguageCode == "fr")
        #expect(restored.concept(conceptID)?.proof.recognitionDays == ["2027-01-10"])
        #expect(restored.parkedLanguageRecord("es")?.concepts?.first { $0.id == conceptID }?.proof.isEmpty == true)
    }
}
