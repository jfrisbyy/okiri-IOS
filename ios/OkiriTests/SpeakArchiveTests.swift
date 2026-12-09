import Foundation
import Testing
@testable import Okiri

@Suite struct SpeakArchiveTests {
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
