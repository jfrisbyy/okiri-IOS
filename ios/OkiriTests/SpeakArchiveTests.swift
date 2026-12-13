import Foundation
import Testing
@testable import Okiri

@Suite struct SpeakArchiveTests {
    @Test(arguments: ["guest:local", "account:learner"])
    func bulkDeletionSurvivesDamagedMetadataAndOnlyErasesThisOwner(owner: String) async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        let source = root.appendingPathComponent("source.m4a")
        try Data("synthetic voice".utf8).write(to: source)
        let archive = SpeakArchive(root: root)
        let broken = SpeakArchiveKey(ownerID: owner, language: "fr", sessionID: "broken")
        let valid = SpeakArchiveKey(ownerID: owner, language: "fr", sessionID: "valid")
        let other = SpeakArchiveKey(ownerID: "account:other", language: "fr", sessionID: "broken")
        for key in [broken, valid, other] {
            try await archive.finish(key: key, generation: 1, session: session(id: key.sessionID),
                                     recordingURL: source, analysisPending: false)
        }
        let brokenAudio = try #require(try await archive.recordingURL(for: broken))
        let validAudio = try #require(try await archive.recordingURL(for: valid))
        let folder = brokenAudio.deletingLastPathComponent()
        try Data("incomplete transcript".utf8).write(to: folder.appendingPathComponent("entry.json"))
        let staged = folder.appendingPathComponent(".closing.m4a")
        try Data("interrupted upload".utf8).write(to: staged)
        try await archive.deleteAll(ownerID: owner)
        try await archive.deleteAll(ownerID: owner)
        for url in [brokenAudio, validAudio, staged] { #expect(!FileManager.default.fileExists(atPath: url.path)) }
        let reopened = SpeakArchive(root: root)
        #expect(try await reopened.entries(ownerID: owner, language: "fr").isEmpty)
        #expect(try await reopened.recordingURL(for: other) != nil)
        let original = session(id: broken.sessionID)
        await #expect(throws: SpeakArchive.ArchiveError.self) {
            try await reopened.finish(key: broken, generation: 1, session: original, recordingURL: source, analysisPending: false)
        }
    }

    @Test func finishReopenEnrichAndDeleteUnderOriginalOwner() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let source = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: source) }
        let fixture = Data("synthetic local audio bytes".utf8)
        try fixture.write(to: source)
        let key = SpeakArchiveKey(ownerID: "learner-a", language: "fr", sessionID: "synthetic-fr")
        let spanish = SpeakArchiveKey(ownerID: key.ownerID, language: "es", sessionID: key.sessionID)
        let otherOwner = SpeakArchiveKey(ownerID: "learner-b", language: key.language, sessionID: key.sessionID)
        let original = session(id: key.sessionID)
        let archive = SpeakArchive(root: root)

        let finished = try await archive.finish(key: key, generation: 7, session: original,
                                                recordingURL: source, analysisPending: true)
        #expect(finished.recap.state == .shell)
        var duplicate = original
        duplicate.words = []
        #expect(try await archive.finish(key: key, generation: 7, session: duplicate,
                                         recordingURL: nil, analysisPending: false) == finished)
        try FileManager.default.removeItem(at: source)

        let relaunched = SpeakArchive(root: root)
        #expect(try await relaunched.entry(for: key) == finished)
        let restoredAudio = try #require(try await relaunched.recordingURL(for: key))
        #expect(try Data(contentsOf: restoredAudio) == fixture)
        #expect(try await relaunched.entry(for: otherOwner) == nil)
        #expect(try await relaunched.entry(for: spanish) == nil)

        let lateBridge = ShownBridge(range: SpeakWordRange(1, 1), span: "hardware", fragment: "quincaillerie",
                                    replaceBefore: 0, lemmaIds: [], shownAt: 30)
        try await relaunched.applyLateHint(key: key, generation: 7, hint: lateBridge)
        let raw = SpeakAnalysis(sessionId: key.sessionID)
        #expect(try await relaunched.applyAnalysis(key: key, generation: 8, analysis: raw) == nil)
        #expect(try await relaunched.applyAnalysis(key: spanish, generation: 7, analysis: raw) == nil)
        let enriched = try #require(try await relaunched.applyAnalysis(key: key, generation: 7, analysis: raw))
        #expect(enriched.recap.state == .full)
        #expect(enriched.recap.everything.map(\.better) == ["quincaillerie"])
        #expect(enriched.session.bridges.isEmpty)

        let backup = Backup()
        #expect(try await relaunched.retryBackup(key: key, generation: 7, transport: backup) { $0 == spanish } == false)
        #expect(try await relaunched.retryBackup(key: key, generation: 7, transport: backup) { $0 == key })
        #expect(await backup.uploaded == [key])
        try await relaunched.delete(key: key)
        try await relaunched.flushBackupDeletion(key: key, transport: backup)
        #expect(await backup.deleted == [key])
        #expect(!FileManager.default.fileExists(atPath: restoredAudio.path))

        let afterDelete = SpeakArchive(root: root)
        #expect(try await afterDelete.entry(for: key) == nil)
        #expect(try await afterDelete.applyAnalysis(key: key, generation: 7, analysis: raw) == nil)
        #expect(try await afterDelete.retryBackup(key: key, generation: 7, transport: backup) { $0 == key } == false)
        await #expect(throws: SpeakArchive.ArchiveError.self) {
            try await afterDelete.finish(key: key, generation: 7, session: original, recordingURL: nil, analysisPending: false)
        }
    }

    @Test func deletingWhileAnUploadIsInFlightRemovesTheRemoteCopy() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let key = SpeakArchiveKey(ownerID: "learner-a", language: "fr", sessionID: "synthetic-fr")
        try await archive.finish(key: key, generation: 1, session: session(id: key.sessionID),
                                 recordingURL: nil, analysisPending: true)
        let backup = DeleteDuringUpload(archive: archive)
        #expect(try await archive.retryBackup(key: key, generation: 1, transport: backup) { $0 == key } == false)
        #expect(await backup.deleted == key)
        #expect(try await SpeakArchive(root: root).entry(for: key) == nil)
    }

    @Test func analysisRetryUsesOnlyTheOriginalFinalMatchSnapshot() async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let key = SpeakArchiveKey(ownerID: "learner-a", language: "fr", sessionID: "synthetic-matches")
        var original = session(id: key.sessionID)
        original.words.append(SpokenWord(index: 2, text: "merci", start: 6, end: 7, confidence: 0.9,
                                         lang: .target, state: .unfinalised))
        original.sentences = [SpeakWordRange(0, 1), SpeakWordRange(2, 2)]
        let allowed = SpeakMatch(m: "m-final", sentence: 0, conceptId: "c-a", form: "je", range: SpeakWordRange(0, 0))
        let tail = SpeakMatch(m: "m-tail", sentence: 1, conceptId: "c-a", form: "merci", range: SpeakWordRange(2, 2))
        let unknown = SpeakMatch(m: "m-unknown", sentence: 0, conceptId: "c-other", form: "je", range: SpeakWordRange(0, 0))
        let concepts = [SpeakAnalysisRequest.ConceptRef(id: "c-a", name: "Personal pronoun", cat: "grammar")]
        let request = SpeakAnalysisClient.request(for: original, evidence: .init(concepts: concepts, matches: [allowed, allowed, tail, unknown]))
        #expect(request.words.map(\.i) == [0, 1])
        #expect(request.matches == [allowed])

        let saved = SpeakAnalysisEvidence(concepts: request.concepts, matches: request.matches)
        let archive = SpeakArchive(root: directory)
        try await archive.finish(key: key, generation: 3, session: original, recordingURL: nil,
                                 analysisPending: true, analysisEvidence: saved)
        let relaunched = SpeakArchive(root: directory)
        let restored = try #require(await relaunched.entry(for: key))
        #expect(restored.analysisEvidence == saved)
        let providerAnswer = SpeakAnalysis(sessionId: key.sessionID, uses: [
            SpeakUse(m: allowed.m, verdict: .correct),
            SpeakUse(m: tail.m, verdict: .incorrect),
            SpeakUse(m: unknown.m, verdict: .correct)
        ])
        let analyzed = try #require(await relaunched.applyAnalysis(key: key, generation: 3, analysis: providerAnswer))
        #expect(analyzed.analysis?.uses.map(\.m) == [allowed.m])
    }

    @Test(arguments: [false, true])
    func interruptedFinishRecoversSealedAudioAndMetadata(afterMove: Bool) async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let source = directory.appendingPathComponent("synthetic-source.m4a")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let bytes = Data("synthetic recording contents".utf8)
        try bytes.write(to: source)
        let accountID = "11111111-1111-4111-a111-111111111111"
        let key = SpeakArchiveKey(ownerID: "account:\(accountID)", language: "fr", sessionID: "interrupted-close")
        var original = session(id: key.sessionID)
        original.bridges = [.init(range: SpeakWordRange(1, 1), span: "hardware", fragment: "quincaillerie",
                                  replaceBefore: 0, lemmaIds: [42], shownAt: 5.75)]

        let finished: SpeakArchiveEntry
        let storedAudio: URL
        do {
            let writer = SpeakArchive(root: directory)
            finished = try await writer.finish(key: key, generation: 7, session: original,
                                               recordingURL: source, analysisPending: true)
            storedAudio = try #require(await writer.recordingURL(for: key))
        }
        // Recreate each durable filesystem boundary using the files produced by Finish.
        let folder = storedAudio.deletingLastPathComponent()
        let committed = folder.appendingPathComponent("entry.json")
        let staged = folder.appendingPathComponent(".closing.json")
        let stagedAudio = folder.appendingPathComponent(".closing.m4a")
        try FileManager.default.moveItem(at: committed, to: staged)
        if !afterMove { try FileManager.default.moveItem(at: storedAudio, to: stagedAudio) }
        try FileManager.default.removeItem(at: source)
        #expect(!FileManager.default.fileExists(atPath: committed.path))

        let reopened = SpeakArchive(root: directory) { session, _, _, _ in
            SpeakAnalysis(sessionId: session.id)
        }
        let records = try await reopened.entries(ownerID: key.ownerID, language: key.language)
        #expect(records == [finished])
        #expect(records.first?.session.startedAt == original.startedAt)
        #expect(records.first?.session.endedAt == original.endedAt)
        #expect(records.first?.session.words.map(\.end) == [1, 5])
        #expect(records.first?.session.bridges == original.bridges)
        let restoredFile = try #require(await reopened.recordingURL(for: key))
        #expect(try Data(contentsOf: restoredFile) == bytes)
        #expect(FileManager.default.fileExists(atPath: committed.path))
        #expect(!FileManager.default.fileExists(atPath: staged.path))
        #expect(!FileManager.default.fileExists(atPath: stagedAudio.path))
        #expect(try await reopened.finish(key: key, generation: 7, session: original, recordingURL: nil,
                                         analysisPending: false) == finished)
        let analyzed = try #require(await reopened.retryAnalysis(key: key, generation: 7, accountID: accountID) { true })
        #expect(analyzed.recap.state == .full)
        #expect(analyzed.session == original)
        #expect(try await reopened.recordingURL(for: key) == restoredFile)
    }

    @Test(arguments: [false, true])
    func interruptedCloseWithoutBothInputsRemovesUnpublishableAudio(hasSealedRecord: Bool) async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let source = directory.appendingPathComponent("synthetic-source.m4a")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        try Data([42]).write(to: source)
        let key = SpeakArchiveKey(ownerID: "learner-a", language: "fr", sessionID: "incomplete-close")
        let original = session(id: key.sessionID)
        let writer = SpeakArchive(root: directory)
        try await writer.finish(key: key, generation: 1, session: original, recordingURL: source, analysisPending: true)
        let storedAudio = try #require(await writer.recordingURL(for: key))
        let folder = storedAudio.deletingLastPathComponent()
        let committed = folder.appendingPathComponent("entry.json")
        let staged = folder.appendingPathComponent(".closing.json")
        let stagedAudio = folder.appendingPathComponent(".closing.m4a")
        if hasSealedRecord {
            try FileManager.default.moveItem(at: committed, to: staged)
            try FileManager.default.removeItem(at: storedAudio)
        } else {
            try FileManager.default.removeItem(at: committed)
            try FileManager.default.moveItem(at: storedAudio, to: stagedAudio)
        }

        let reopened = SpeakArchive(root: directory)
        #expect(try await reopened.entries(ownerID: key.ownerID, language: key.language).isEmpty)
        #expect(try await reopened.recordingURL(for: key) == nil)
        #expect(!FileManager.default.fileExists(atPath: staged.path))
        #expect(!FileManager.default.fileExists(atPath: stagedAudio.path))
        try await reopened.finish(key: key, generation: 1, session: original, recordingURL: source, analysisPending: true)
        #expect(try await reopened.entry(for: key)?.session == original)
    }

    @Test func stagedCloseCannotCrossOwnersAndDeleteSuppressesAnInterruptedClose() async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let source = directory.appendingPathComponent("synthetic-source.m4a")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        try Data([42]).write(to: source)
        let key = SpeakArchiveKey(ownerID: "learner-a", language: "fr", sessionID: "same-session")
        let neighbor = SpeakArchiveKey(ownerID: "learner-b", language: "fr", sessionID: key.sessionID)
        let original = session(id: key.sessionID)
        let writer = SpeakArchive(root: directory)
        try await writer.finish(key: key, generation: 1, session: original, recordingURL: source, analysisPending: true)
        try await writer.finish(key: neighbor, generation: 1, session: original, recordingURL: source, analysisPending: true)
        let ownAudio = try #require(await writer.recordingURL(for: key))
        let otherAudio = try #require(await writer.recordingURL(for: neighbor))
        let ownFolder = ownAudio.deletingLastPathComponent()
        let otherFolder = otherAudio.deletingLastPathComponent()
        let ownRecord = ownFolder.appendingPathComponent("entry.json")
        let otherRecord = otherFolder.appendingPathComponent("entry.json")
        let ownStage = ownFolder.appendingPathComponent(".closing.json")
        let otherStage = otherFolder.appendingPathComponent(".closing.json")
        try FileManager.default.removeItem(at: otherRecord)
        try FileManager.default.copyItem(at: ownRecord, to: otherStage)

        let reopened = SpeakArchive(root: directory)
        #expect(try await reopened.entry(for: neighbor) == nil)
        #expect(!FileManager.default.fileExists(atPath: otherAudio.path))
        #expect(try await reopened.entry(for: key)?.session == original)
        #expect(FileManager.default.fileExists(atPath: ownAudio.path))

        try FileManager.default.moveItem(at: ownRecord, to: ownStage)
        try await reopened.delete(key: key)
        let afterDelete = SpeakArchive(root: directory)
        #expect(try await afterDelete.entry(for: key) == nil)
        #expect(!FileManager.default.fileExists(atPath: ownStage.path))
        #expect(!FileManager.default.fileExists(atPath: ownAudio.path))
        await #expect(throws: SpeakArchive.ArchiveError.self) {
            try await afterDelete.finish(key: key, generation: 1, session: original, recordingURL: source, analysisPending: true)
        }
    }

    @Test func reopenedAnalysisRetryChecksOriginalKeyAndUsesPersistedPayload() async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let accountID = "11111111-1111-4111-a111-111111111111"
        let key = SpeakArchiveKey(ownerID: "account:\(accountID)", language: "fr", sessionID: "scoped-analysis")
        let original = session(id: key.sessionID)
        let concept = SpeakAnalysisRequest.ConceptRef(id: "example", name: "Greeting", cat: "grammar")
        let match = SpeakMatch(m: "match", sentence: 0, conceptId: concept.id, form: "bonjour", range: SpeakWordRange(0, 0))
        let evidence = SpeakAnalysisEvidence(concepts: [concept], matches: [match])
        try await SpeakArchive(root: directory).finish(key: key, generation: 4, session: original, recordingURL: nil,
                                                       analysisPending: true, analysisEvidence: evidence)

        let calls = AnalysisReplay()
        let reopened = SpeakArchive(root: directory) { original, owner, evidence, _ in
            let count = await calls.receive(session: original, account: owner, evidence: evidence)
            guard count > 1 else { return nil }
            return SpeakAnalysis(sessionId: original.id, uses: [SpeakUse(m: "match", verdict: .correct),
                                                                SpeakUse(m: "unexpected", verdict: .incorrect)])
        }
        let other = SpeakArchiveKey(ownerID: key.ownerID, language: "es", sessionID: key.sessionID)
        #expect(try await reopened.retryAnalysis(key: other, generation: 4, accountID: accountID) { true } == nil)
        #expect(try await reopened.retryAnalysis(key: key, generation: 8, accountID: accountID) { true } == nil)
        #expect(try await reopened.retryAnalysis(key: key, generation: 4, accountID: "11111111-1111-4111-a111-111111111112") { true } == nil)
        #expect(try await reopened.retryAnalysis(key: key, generation: 4, accountID: accountID) { false } == nil)
        #expect(await calls.requests.isEmpty)

        // The first reply is unavailable. A later user retry uses the same payload.
        #expect(try await reopened.retryAnalysis(key: key, generation: 4, accountID: accountID) { true } == nil)
        try await reopened.markAnalysisIncomplete(key: key, generation: 4)
        let response = try #require(await reopened.retryAnalysis(key: key, generation: 4, accountID: accountID) { true })
        #expect(response.recap.state == .full)
        #expect(response.analysis?.uses.map(\.m) == [match.m])
        #expect(try await reopened.retryAnalysis(key: key, generation: 4, accountID: accountID) { true } == nil)
        #expect(await calls.requests == Array(repeating: .init(session: original, account: accountID, evidence: evidence), count: 2))
    }

    enum Interruption: CaseIterable, Sendable {
        case authorizationRevoked
        case taskCancelled
        case journalDeleted
    }

    @Test(.timeLimit(.minutes(1)), arguments: Interruption.allCases)
    func inFlightAnalysisCannotPublishAfterInterruption(interruption: Interruption) async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let accountID = "11111111-1111-4111-a111-111111111111"
        let key = SpeakArchiveKey(ownerID: "account:\(accountID)", language: "fr", sessionID: "analysis-interruption")
        let original = session(id: key.sessionID)
        let replay = AnalysisReplay()
        let archive = SpeakArchive(root: directory) { session, account, evidence, _ in
            _ = await replay.receive(session: session, account: account, evidence: evidence)
            await replay.holdResponse()
            return SpeakAnalysis(sessionId: session.id)
        }
        try await archive.finish(key: key, generation: 5, session: original, recordingURL: nil, analysisPending: true)
        let pending = Task {
            try await archive.retryAnalysis(key: key, generation: 5, accountID: accountID) { await replay.authorized }
        }
        await replay.waitForPausedResponse()
        // A second callback cannot launch another operation for the exact same key.
        #expect(try await archive.retryAnalysis(key: key, generation: 5, accountID: accountID) { true } == nil)
        switch interruption {
        case .authorizationRevoked: await replay.revoke()
        case .taskCancelled: pending.cancel()
        case .journalDeleted: try await archive.delete(key: key)
        }
        await replay.releaseResponse()
        #expect(try await pending.value == nil)
        #expect(await replay.requests.count == 1)
        let relaunched = SpeakArchive(root: directory)
        let retained = try await relaunched.entry(for: key)
        if interruption == .journalDeleted {
            #expect(retained == nil)
            await #expect(throws: SpeakArchive.ArchiveError.self) {
                try await relaunched.finish(key: key, generation: 5, session: original, recordingURL: nil, analysisPending: true)
            }
        } else {
            #expect(retained?.recap.state == .shell)
            #expect(retained?.analysis == nil)
        }
    }

    private actor AnalysisReplay {
        struct Request: Equatable, Sendable {
            let session: SpeakSession
            let account: String
            let evidence: SpeakAnalysisEvidence
        }

        private(set) var requests: [Request] = []
        private(set) var authorized = true
        private var reply: CheckedContinuation<Void, Never>?
        private var ready: CheckedContinuation<Void, Never>?

        func receive(session: SpeakSession, account: String, evidence: SpeakAnalysisEvidence) -> Int {
            requests.append(Request(session: session, account: account, evidence: evidence))
            return requests.count
        }

        func holdResponse() async {
            await withCheckedContinuation { continuation in
                reply = continuation
                ready?.resume()
                ready = nil
            }
        }

        func waitForPausedResponse() async {
            if reply != nil { return }
            await withCheckedContinuation { ready = $0 }
        }

        func releaseResponse() {
            reply?.resume()
            reply = nil
        }

        func revoke() { authorized = false }
    }

    @Test func retentionKeepsFirstRecentWeeklyMonthlyAndStarred() {
        let calendar = Calendar(identifier: .iso8601)
        let now = Date(timeIntervalSince1970: 1_798_408_800)
        func entry(_ id: String, days: Int, seconds: Double, starred: Bool = false) -> SpeakArchiveEntry {
            var session = session(id: id)
            session.startedAt = calendar.date(byAdding: .day, value: -days, to: now)!
            session.words[0].end = seconds
            return SpeakArchiveEntry(key: .init(ownerID: "a", language: "fr", sessionID: id), generation: 1,
                                     session: session, recap: SpeakArchiveRecap.make(session: session, state: .shell),
                                     recording: .original, starred: starred)
        }
        let entries = [
            entry("first", days: 600, seconds: 1),
            entry("starred", days: 406, seconds: 1, starred: true),
            entry("month-keeper", days: 370, seconds: 4),
            entry("month-thin", days: 370, seconds: 1),
            entry("week-keeper", days: 42, seconds: 4),
            entry("week-thin", days: 42, seconds: 1),
            entry("recent", days: 29, seconds: 1),
        ]
        #expect(Set(SpeakArchiveRetention.thinningCandidates(entries, now: now).map(\.key.sessionID)) == ["month-thin", "week-thin"])
    }

    private func session(id: String) -> SpeakSession {
        let now = Date(timeIntervalSince1970: 1_798_408_800)
        return SpeakSession(id: id, language: "fr", nativeLanguage: "en", level: .A2,
                            mode: .speech, activity: .journal, route: .ownPipeline, startedAt: now,
                            endedAt: now.addingTimeInterval(25), endedBy: .swipe,
                            words: [.init(index: 0, text: "Bonjour", start: 0, end: 1, confidence: 0.99, lang: .target),
                                    .init(index: 1, text: "hardware", start: 4, end: 5, confidence: 0.99, lang: .native)],
                            sentences: [SpeakWordRange(0, 1)], audioSeconds: 25)
    }

    private actor DeleteDuringUpload: SpeakArchiveBackup {
        let archive: SpeakArchive
        private(set) var deleted: SpeakArchiveKey?

        init(archive: SpeakArchive) { self.archive = archive }

        func put(key: SpeakArchiveKey, metadata: Data, recording: Data?) async throws {
            try await archive.delete(key: key)
        }

        func delete(key: SpeakArchiveKey) { deleted = key }
    }

    private actor Backup: SpeakArchiveBackup {
        private(set) var uploaded: [SpeakArchiveKey] = []
        private(set) var deleted: [SpeakArchiveKey] = []

        func put(key: SpeakArchiveKey, metadata: Data, recording: Data?) {
            uploaded.append(key)
        }

        func delete(key: SpeakArchiveKey) {
            deleted.append(key)
        }
    }
}
