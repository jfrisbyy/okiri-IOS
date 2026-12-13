import Foundation

/// The personal owner is established by the journal entry point. Class and family IDs
/// are never used to construct archive keys.
nonisolated struct SpeakArchiveKey: Codable, Hashable, Sendable {
    let ownerID: String
    let language: String
    let sessionID: String
}

nonisolated struct SpeakArchiveEntry: Codable, Hashable, Sendable {
    enum Recording: String, Codable, Sendable {
        case original
        case highlight
    }

    let key: SpeakArchiveKey
    let generation: Int
    let session: SpeakSession
    var recap: SpeakRecap
    var analysis: SpeakAnalysis?
    var recording: Recording?
    var starred = false
    var analysisEvidence: SpeakAnalysisEvidence? = nil
    var evidenceOrigin: SpeakEvidenceOrigin? = nil
    var evidenceAuthorization: SpeakJournalContext? = nil
}

/// A client that supports owner-scoped idempotent writes and terminal deletions.
nonisolated protocol SpeakArchiveBackup: Sendable {
    func put(key: SpeakArchiveKey, metadata: Data, recording: Data?) async throws
    func delete(key: SpeakArchiveKey) async throws
}

actor SpeakArchive {
    static let shared = SpeakArchive()

    typealias AnalysisTransport = @Sendable (SpeakSession, String, SpeakAnalysisEvidence, @Sendable () async -> Bool) async -> SpeakAnalysis?

    enum ArchiveError: Error {
        case invalidScope
        case deleted
        case starLimit
        case missingStagedRecording
    }

    private struct Record: Codable {
        var entry: SpeakArchiveEntry?
        var backupAttempted = false
    }

    private let root: URL
    private let analyze: AnalysisTransport
    private let files = FileManager.default
    private var backingUp: Set<SpeakArchiveKey> = []
    private var analyzing: Set<SpeakArchiveKey> = []

    static var defaultDirectory: URL {
        let files = FileManager.default
        let support = files.urls(for: .applicationSupportDirectory, in: .userDomainMask).first ?? files.temporaryDirectory
        return support.appendingPathComponent("Speaking", isDirectory: true)
    }

    init(root: URL = SpeakArchive.defaultDirectory, analyze: @escaping AnalysisTransport = { session, account, evidence, authorized in
        await SpeakAnalysisClient.analyze(session: session, accountID: account, evidence: evidence, isAuthorized: authorized)
    }) {
        self.root = root
        self.analyze = analyze
    }

    /// The caller relinquishes temporary audio separately, after a successful copy or cancellation.
    /// A repeated finish returns the original close without replacing its transcript or recording.
    @discardableResult
    func finish(key: SpeakArchiveKey, generation: Int, session: SpeakSession, recordingURL: URL?,
                analysisPending: Bool, analysisEvidence: SpeakAnalysisEvidence? = nil,
                evidenceOrigin: SpeakEvidenceOrigin? = nil,
                evidenceAuthorization: SpeakJournalContext? = nil) throws -> SpeakArchiveEntry {
        guard valid(key),
              session.id == key.sessionID, session.language == key.language,
              session.activity == .journal, session.endedAt != nil else { throw ArchiveError.invalidScope }
        if let record = try read(key) {
            guard let entry = record.entry else { throw ArchiveError.deleted }
            guard entry.generation == generation else { throw ArchiveError.invalidScope }
            return entry
        }

        let quality = SpeechEvidenceGuard.quality(of: session)
        let state: SpeakRecapState = quality.lowQuality ? .lowQuality : (analysisPending ? .shell : .analysisFailed)
        let entry = SpeakArchiveEntry(key: key, generation: generation, session: session,
                                      recap: SpeakArchiveRecap.make(session: session, state: state),
                                      recording: recordingURL == nil ? nil : .original, analysisEvidence: analysisEvidence,
                                      evidenceOrigin: evidenceOrigin, evidenceAuthorization: evidenceAuthorization)
        let folder = directory(key)
        try prepare(folder)
        do {
            if let recordingURL {
                let staging = stagedAudio(in: folder)
                try files.copyItem(at: recordingURL, to: staging)
                try protectAudio(at: staging)
            }
            try write(Record(entry: entry), to: stagedRecord(in: folder))
        } catch {
            // A close is recoverable only after both its inputs are sealed.
            try? discardProvisional(in: folder)
            throw error
        }
        try publishStagedClose(in: folder)
        return entry
    }

    func entry(for key: SpeakArchiveKey) throws -> SpeakArchiveEntry? {
        try read(key)?.entry
    }

    func entries(ownerID: String, language: String) throws -> [SpeakArchiveEntry] {
        guard validComponent(ownerID), validComponent(language) else { throw ArchiveError.invalidScope }
        return try children(at: directory(ownerID: ownerID, language: language))
            .compactMap { try read(at: $0)?.entry }
            .filter { $0.key.ownerID == ownerID && $0.key.language == language }
            .sorted {
                if $0.session.startedAt == $1.session.startedAt { return $0.key.sessionID < $1.key.sessionID }
                return $0.session.startedAt > $1.session.startedAt
            }
    }

    func recordingURL(for key: SpeakArchiveKey) throws -> URL? {
        guard let kind = try entry(for: key)?.recording else { return nil }
        let url = audioURL(key, kind)
        return files.fileExists(atPath: url.path) ? url : nil
    }

    /// Only the operation that owns the closed generation may fill its shell. The
    /// transcript used for validation is always the one persisted at close.
    @discardableResult
    func applyAnalysis(key: SpeakArchiveKey, generation: Int, analysis: SpeakAnalysis,
                       knownConceptIDs: Set<String>? = nil, sentMatchIDs: Set<String>? = nil,
                       concepts: [String: SpeakConceptInfo] = [:],
                       allowsIncomplete: Bool = false) throws -> SpeakArchiveEntry? {
        guard analysis.sessionId == key.sessionID, analysis.v == SpeakSession.contractVersion,
              var record = try read(key), var entry = record.entry, entry.generation == generation,
              entry.recap.state == .shell || (allowsIncomplete && entry.recap.state == .analysisFailed) else { return nil }
        let evidence = entry.analysisEvidence ?? .empty
        let validated = SpeakAnalysisParser.validated(analysis, session: entry.session,
                                                      knownConceptIds: knownConceptIDs ?? evidence.conceptIDs,
                                                      sentMatchIds: sentMatchIDs ?? evidence.matchIDs)
        entry.analysis = validated
        entry.recap = SpeakArchiveRecap.make(session: entry.session, state: .full, analysis: validated,
                                             concepts: concepts, lateBridges: entry.recap.everything.filter { $0.kind == .bridge })
        record.entry = entry
        try write(record, key)
        return entry
    }

    /// The retained journal supplies the original payload after relaunch. The app
    /// separately rechecks current account and processing consent before dispatch.
    @discardableResult
    func retryAnalysis(key: SpeakArchiveKey, generation: Int, accountID: String,
                       isAuthorized: @escaping @Sendable () async -> Bool) async throws -> SpeakArchiveEntry? {
        guard let account = UUID(uuidString: accountID), key.ownerID == "account:\(account.uuidString.lowercased())",
              !analyzing.contains(key), let entry = try analysisCandidate(key: key, generation: generation) else { return nil }
        analyzing.insert(key)
        defer { analyzing.remove(key) }
        let authorized: @Sendable () async -> Bool = { [weak self] in
            guard !Task.isCancelled, await isAuthorized(), let self else { return false }
            return (try? await self.analysisCandidate(key: key, generation: generation)) != nil
        }
        guard await authorized() else { return nil }
        let evidence = entry.analysisEvidence ?? .empty
        guard let analysis = await analyze(entry.session, accountID, evidence, authorized),
              await authorized() else { return nil }
        return try applyAnalysis(key: key, generation: generation, analysis: analysis, allowsIncomplete: true)
    }

    private func analysisCandidate(key: SpeakArchiveKey, generation: Int) throws -> SpeakArchiveEntry? {
        guard let entry = try entry(for: key), entry.generation == generation,
              entry.recap.state == .shell || entry.recap.state == .analysisFailed,
              !entry.session.words.isEmpty else { return nil }
        return entry
    }

    @discardableResult
    func markAnalysisIncomplete(key: SpeakArchiveKey, generation: Int) throws -> SpeakArchiveEntry? {
        guard var record = try read(key), var entry = record.entry, entry.generation == generation,
              entry.recap.state == .shell else { return nil }
        entry.recap = SpeakRecap(sessionId: entry.recap.sessionId, state: .analysisFailed, stats: entry.recap.stats,
                                 items: entry.recap.items, everything: entry.recap.everything, mission: nil)
        record.entry = entry
        try write(record, key)
        return entry
    }

    /// Delayed bridges belong to the recap only. They are not display provenance.
    func applyLateHint(key: SpeakArchiveKey, generation: Int, hint: ShownBridge) throws {
        guard let range = hint.range, range.first >= 0,
              !hint.fragment.isEmpty, hint.fragment.count <= 200, hint.span.count <= 200,
              var record = try read(key), var entry = record.entry, entry.generation == generation,
              range.last < entry.session.words.count,
              SpeechEvidenceGuard.isFinal(range, in: entry.session),
              ShadowingScorer.parts(of: hint.span) == ShadowingScorer.parts(of: entry.session.text(in: range)),
              !entry.recap.everything.contains(where: { $0.kind == .bridge && $0.range == range }),
              entry.recap.everything.filter({ $0.kind == .bridge }).count < 40 else { return }
        let bridge = SpeakRecapItem(kind: .bridge, said: hint.span, better: hint.fragment, meaning: nil,
                                    conceptId: nil, range: range, fact: nil)
        entry.recap = SpeakRecap(sessionId: entry.recap.sessionId, state: entry.recap.state, stats: entry.recap.stats,
                                 items: entry.recap.items, everything: entry.recap.everything + [bridge], mission: nil)
        record.entry = entry
        try write(record, key)
    }

    func setStarred(_ starred: Bool, key: SpeakArchiveKey) throws {
        guard var record = try read(key), var entry = record.entry, entry.starred != starred else { return }
        if starred {
            let count = try children(at: directory(ownerID: key.ownerID)).reduce(0) { count, languageDirectory in
                let stars = try children(at: languageDirectory).count { try read(at: $0)?.entry?.starred == true }
                return count + stars
            }
            guard count < SpeakArchiveRetention.maximumStars else { throw ArchiveError.starLimit }
        }
        entry.starred = starred
        record.entry = entry
        try write(record, key)
    }

    /// This operation commits the tombstone before removing content. In-flight analysis
    /// and backup retries can neither read the deleted transcript nor recreate its record.
    func delete(key: SpeakArchiveKey) throws {
        guard valid(key) else { throw ArchiveError.invalidScope }
        let folder = directory(key)
        try prepare(folder)
        try eraseSession(in: folder)
    }

    /// The owner-scoped path is authoritative. A damaged transcript or a schema change
    /// must not block erasure. Preserve a possible backup deletion when the receipt is unreadable.
    private func eraseSession(in folder: URL) throws {
        let receipt = recordURL(in: folder)
        let backupAttempted: Bool
        if files.fileExists(atPath: receipt.path) {
            struct BackupReceipt: Decodable { let backupAttempted: Bool }
            let bytes = try Data(contentsOf: receipt)
            backupAttempted = (try? JSONDecoder().decode(BackupReceipt.self, from: bytes))?.backupAttempted ?? true
        } else {
            backupAttempted = false
        }
        try write(Record(entry: nil, backupAttempted: backupAttempted), to: receipt)
        try clearUnreferencedFiles(in: folder, retaining: nil)
    }

    func deleteAll(ownerID: String) throws {
        guard validComponent(ownerID) else { throw ArchiveError.invalidScope }
        for languageDirectory in try children(at: directory(ownerID: ownerID)) where languageDirectory.hasDirectoryPath {
            for sessionDirectory in try children(at: languageDirectory) where sessionDirectory.hasDirectoryPath {
                try eraseSession(in: sessionDirectory)
            }
        }
    }

    /// Backup opt-in is rechecked for this exact personal key at every attempt. The
    /// caller's closure checks the *current* account and private backup grant.
    @discardableResult
    func retryBackup(key: SpeakArchiveKey, generation: Int, transport: any SpeakArchiveBackup,
                     isAuthorized: @Sendable (SpeakArchiveKey) async -> Bool) async throws -> Bool {
        guard !backingUp.contains(key), let ready = try read(key)?.entry, ready.generation == generation else { return false }
        backingUp.insert(key)
        defer { backingUp.remove(key) }
        guard await isAuthorized(key), !Task.isCancelled,
              var record = try read(key), let entry = record.entry, entry.generation == generation else { return false }

        // Personal backup carries the entry itself. Local progress references and
        // the device's authorization snapshot have no restore or sync consumer.
        var backup = entry
        backup.evidenceOrigin = nil
        backup.evidenceAuthorization = nil
        let metadata = try JSONEncoder().encode(backup)
        let audio = try entry.recording.map { try Data(contentsOf: audioURL(key, $0)) }
        record.backupAttempted = true
        try write(record, key)
        do {
            try await transport.put(key: key, metadata: metadata, recording: audio)
        } catch {
            // A transport failure may arrive after the backend persisted a write.
            if try read(key)?.entry == nil { try await flushBackupDeletion(key: key, transport: transport) }
            throw error
        }
        guard try read(key)?.entry != nil else {
            try await flushBackupDeletion(key: key, transport: transport)
            return false
        }
        return true
    }

    /// Deletion is authorized by the owner independently of the current backup toggle.
    func flushBackupDeletion(key: SpeakArchiveKey, transport: any SpeakArchiveBackup) async throws {
        guard let record = try read(key), record.entry == nil, record.backupAttempted else { return }
        try await transport.delete(key: key)
        try write(Record(entry: nil), key)
    }

    /// Retention replaces a recording only after successfully producing a separate
    /// highlight. The transcript, recap and evidence remain untouched.
    func thin(ownerID: String, language: String, now: Date = Date(),
              makeHighlight: @Sendable (URL, URL, Range<Double>) async throws -> Void) async throws {
        let candidates = SpeakArchiveRetention.thinningCandidates(try entries(ownerID: ownerID, language: language), now: now)
        for entry in candidates {
            guard let range = SpeakArchiveRetention.highlight(session: entry.session, recap: entry.recap) else { continue }
            let staging = files.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension("m4a")
            defer { try? files.removeItem(at: staging) }
            try await makeHighlight(audioURL(entry.key, .original), staging, range)
            guard !Task.isCancelled,
                  var record = try read(entry.key), var current = record.entry,
                  current.recording == .original, !current.starred, current.generation == entry.generation else { continue }
            let highlight = audioURL(entry.key, .highlight)
            try removeIfPresent(highlight)
            try files.moveItem(at: staging, to: highlight)
            try protectAudio(at: highlight)
            current.recording = .highlight
            record.entry = current
            try write(record, entry.key)
            try removeIfPresent(audioURL(entry.key, .original))
        }
    }

    private func valid(_ key: SpeakArchiveKey) -> Bool {
        [key.ownerID, key.language, key.sessionID].allSatisfy(validComponent)
    }

    private func validComponent(_ raw: String) -> Bool {
        (1...120).contains(raw.utf8.count)
    }

    private func component(_ raw: String) -> String {
        // Lower-case hex avoids collisions even on a case-insensitive volume.
        raw.utf8.map { String(format: "%02x", $0) }.joined()
    }

    private func directory(ownerID: String) -> URL {
        root.appendingPathComponent(component(ownerID), isDirectory: true)
    }

    private func directory(ownerID: String, language: String) -> URL {
        directory(ownerID: ownerID).appendingPathComponent(component(language), isDirectory: true)
    }

    private func directory(_ key: SpeakArchiveKey) -> URL {
        directory(ownerID: key.ownerID, language: key.language).appendingPathComponent(component(key.sessionID), isDirectory: true)
    }

    private func audioURL(_ key: SpeakArchiveKey, _ kind: SpeakArchiveEntry.Recording) -> URL {
        audioURL(in: directory(key), kind)
    }

    private func audioURL(in folder: URL, _ kind: SpeakArchiveEntry.Recording) -> URL {
        folder.appendingPathComponent(kind.rawValue).appendingPathExtension("m4a")
    }

    private func stagedAudio(in folder: URL) -> URL { folder.appendingPathComponent(".closing.m4a") }
    private func stagedRecord(in folder: URL) -> URL { folder.appendingPathComponent(".closing.json") }
    private func recordURL(in folder: URL) -> URL { folder.appendingPathComponent("entry.json") }

    private func children(at folder: URL) throws -> [URL] {
        guard files.fileExists(atPath: folder.path) else { return [] }
        return try files.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
    }

    private func read(_ key: SpeakArchiveKey) throws -> Record? {
        guard valid(key) else { throw ArchiveError.invalidScope }
        return try read(at: directory(key))
    }

    private func read(at folder: URL) throws -> Record? {
        if let record = try committedRecord(in: folder) {
            try clearUnreferencedFiles(in: folder, retaining: record.entry?.recording)
            return record
        }
        if files.fileExists(atPath: stagedRecord(in: folder).path) {
            do {
                return try publishStagedClose(in: folder)
            } catch ArchiveError.missingStagedRecording {
                return nil
            } catch is DecodingError {
                // A damaged staging receipt never becomes a visible entry.
            } catch ArchiveError.invalidScope {
                // A receipt staged at the wrong scope is not part of this archive.
            }
        }
        // A crash before the close metadata was sealed must leave no visible or
        // retained recording. This also covers originals orphaned by older builds.
        try clearUnreferencedFiles(in: folder, retaining: nil)
        return nil
    }

    private func committedRecord(in folder: URL) throws -> Record? {
        let url = recordURL(in: folder)
        guard files.fileExists(atPath: url.path) else { return nil }
        return try decodedRecord(at: url, in: folder)
    }

    private func decodedRecord(at url: URL, in folder: URL) throws -> Record {
        let record = try JSONDecoder().decode(Record.self, from: Data(contentsOf: url))
        if let entry = record.entry {
            guard valid(entry.key), directory(entry.key).standardizedFileURL.path == folder.standardizedFileURL.path,
                  entry.session.id == entry.key.sessionID, entry.session.language == entry.key.language,
                  entry.session.activity == .journal, entry.session.endedAt != nil else { throw ArchiveError.invalidScope }
        }
        return record
    }

    @discardableResult
    private func publishStagedClose(in folder: URL) throws -> Record {
        let staging = stagedRecord(in: folder)
        let record = try decodedRecord(at: staging, in: folder)
        guard let entry = record.entry, entry.recording != .highlight else { throw ArchiveError.invalidScope }
        if entry.recording == .original {
            let source = stagedAudio(in: folder)
            let original = audioURL(in: folder, .original)
            if files.fileExists(atPath: source.path) {
                try files.moveItem(at: source, to: original)
            } else if !files.fileExists(atPath: original.path) {
                // Neither step contains the original. Leave this close hidden
                // and clear its marker so a legitimate retry can still finish.
                try discardProvisional(in: folder)
                throw ArchiveError.missingStagedRecording
            }
        }
        // The single visibility boundary. Recovery repeats only the steps whose
        // final filenames are missing. Both moves are on the same volume.
        try files.moveItem(at: staging, to: recordURL(in: folder))
        return record
    }

    private func discardProvisional(in folder: URL) throws {
        try removeIfPresent(stagedRecord(in: folder))
        try removeIfPresent(stagedAudio(in: folder))
    }

    private func clearUnreferencedFiles(in folder: URL, retaining recording: SpeakArchiveEntry.Recording?) throws {
        try discardProvisional(in: folder)
        if recording != .original { try removeIfPresent(audioURL(in: folder, .original)) }
        if recording != .highlight { try removeIfPresent(audioURL(in: folder, .highlight)) }
    }

    private func prepare(_ folder: URL) throws {
        try files.createDirectory(at: folder, withIntermediateDirectories: true)
        #if os(iOS)
        var archiveRoot = root
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        try archiveRoot.setResourceValues(values)
        #endif
    }

    private func protectAudio(at url: URL) throws {
        #if os(iOS)
        try files.setAttributes([.protectionKey: FileProtectionType.completeUntilFirstUserAuthentication], ofItemAtPath: url.path)
        #endif
    }

    private func write(_ record: Record, _ key: SpeakArchiveKey) throws {
        guard valid(key) else { throw ArchiveError.invalidScope }
        let folder = directory(key)
        try prepare(folder)
        try write(record, to: recordURL(in: folder))
    }

    private func write(_ record: Record, to file: URL) throws {
        #if os(iOS)
        try JSONEncoder().encode(record).write(to: file, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
        #else
        try JSONEncoder().encode(record).write(to: file, options: .atomic)
        #endif
    }

    private func removeIfPresent(_ url: URL) throws {
        if files.fileExists(atPath: url.path) { try files.removeItem(at: url) }
    }
}
