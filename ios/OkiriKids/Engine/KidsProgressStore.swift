//
//  KidsProgressStore.swift
//  OkiriKids
//
//  The whole family's Kids state as one Codable value, and the small protocol that loads and saves
//  it (docs/okiri-kids-v1-build.md §3). Everything stays on the device; a parent account syncs only
//  daily counts later (backend `kids` schema), never this file.
//
//  Per child: the profile, its parent controls, its word evidence (capped: the last
//  KidsTuning.evidenceKeptPerWord rows per word; proven words are latched so trimming never undoes
//  proof), its rewards, the seconds played per day (kept KidsTuning.minutesRetentionDays days, then
//  dropped) and today's adventure (so a reopened app resumes the same path). Per family: the PIN
//  hash (never the PIN) and up to KidsTuning.maxProfiles profiles.
//

import Foundation

nonisolated struct KidsProfileRecord: Codable, Hashable, Identifiable, Sendable {
    var profile: KidProfile
    var controls: KidsControls
    var evidence: [KidsEvidence] = []
    var provenWordIds: [String] = []
    var rewards = KidsRewardsState()
    var secondsByDay: [String: Int] = [:]
    var todayAdventure: Adventure?
    var completedStepIds: [String] = []     // of `todayAdventure`
    /// Days learn-together was started (a count for the parent only; optional so older saves decode).
    var togetherStarts: [String]? = nil
    /// Per-day counts of what was newly proven / learned / finished, for the parent summary sync (counts only;
    /// kept `KidsTuning.minutesRetentionDays` days like minutes). Optional so older saves decode.
    var dayCounts: [String: KidsDayCounts]? = nil

    var id: UUID { profile.id }

    init(profile: KidProfile, controls: KidsControls? = nil) {
        self.profile = profile
        self.controls = controls ?? .defaults(for: profile.band)
    }

    var latchedProven: Set<String> { Set(provenWordIds) }

    func state(of wordId: String) -> KidsWordState {
        KidsMastery.state(for: wordId, evidence: evidence, latchedProven: latchedProven)
    }

    func secondsPlayed(on day: String) -> Int { secondsByDay[day] ?? 0 }

    func counts(on day: String) -> KidsDayCounts { dayCounts?[day] ?? KidsDayCounts() }

    mutating func bump(_ keyPath: WritableKeyPath<KidsDayCounts, Int>, day: String) {
        var counts = dayCounts ?? [:]
        counts[day, default: KidsDayCounts()][keyPath: keyPath] += 1
        dayCounts = counts
    }
}

/// What happened for the first time on one day (never minutes: those are `secondsByDay`).
nonisolated struct KidsDayCounts: Codable, Hashable, Sendable {
    var wordsProven = 0
    var songsLearned = 0
    var storiesFinished = 0

    init() {}

    var isEmpty: Bool { wordsProven == 0 && songsLearned == 0 && storiesFinished == 0 }
}

nonisolated enum KidsFamilyError: Error, Hashable, Sendable {
    case tooManyProfiles
    case unknownProfile
}

nonisolated struct KidsFamilyState: Codable, Hashable, Sendable {
    static let currentSchemaVersion = 1

    var schemaVersion = KidsFamilyState.currentSchemaVersion
    var records: [KidsProfileRecord] = []
    var activeProfileId: UUID?
    var pinHash: KidsPinHash?
    /// The family account link (spec §5.9), nil until a parent signs in or pairs. Tokens are never here.
    var link: KidsFamilyLink? = nil

    init() {}

    static let empty = KidsFamilyState()

    var profiles: [KidProfile] { records.map(\.profile) }

    func record(for id: UUID) -> KidsProfileRecord? { records.first { $0.id == id } }

    // MARK: Profiles

    mutating func addProfile(_ profile: KidProfile, controls: KidsControls? = nil) throws {
        guard record(for: profile.id) == nil else { return }
        guard records.count < KidsTuning.maxProfiles else { throw KidsFamilyError.tooManyProfiles }
        records.append(KidsProfileRecord(profile: profile, controls: controls))
        if activeProfileId == nil { activeProfileId = profile.id }
    }

    /// Deletes the child's profile and all of its progress (the parent's "delete data").
    mutating func removeProfile(id: UUID) {
        records.removeAll { $0.id == id }
        if activeProfileId == id { activeProfileId = records.first?.id }
    }

    mutating func update(_ id: UUID, _ body: (inout KidsProfileRecord) -> Void) throws {
        guard let i = records.firstIndex(where: { $0.id == id }) else { throw KidsFamilyError.unknownProfile }
        body(&records[i])
    }

    /// Changing the band resets the controls' daily limit only if it was the old band's default.
    mutating func updateProfile(_ profile: KidProfile) throws {
        try update(profile.id) { r in
            if r.profile.band != profile.band, r.controls.dailyMinutes == KidsTuning.defaultDailyMinutes(r.profile.band) {
                r.controls.dailyMinutes = KidsTuning.defaultDailyMinutes(profile.band)
            }
            r.profile = profile
        }
    }

    mutating func setControls(_ controls: KidsControls, for id: UUID) throws {
        try update(id) { $0.controls = controls.clamped }
    }

    // MARK: Evidence

    /// Book answers, latch newly proven words, then keep only the newest rows per word.
    mutating func record(_ evidence: [KidsEvidence], for id: UUID) throws {
        try update(id) { r in
            r.evidence.append(contentsOf: evidence)
            for wordId in Set(evidence.map(\.wordId)) where !r.provenWordIds.contains(wordId) {
                if KidsMastery.state(for: wordId, evidence: r.evidence) == .proven {
                    r.provenWordIds.append(wordId)
                    if let day = evidence.last(where: { $0.wordId == wordId })?.day { r.bump(\.wordsProven, day: day) }
                }
            }
            r.evidence = KidsFamilyState.capped(r.evidence)
        }
    }

    /// The newest `KidsTuning.evidenceKeptPerWord` rows per word, in the original order.
    static func capped(_ evidence: [KidsEvidence]) -> [KidsEvidence] {
        var countByWord: [String: Int] = [:]
        var keep = [Bool](repeating: false, count: evidence.count)
        for i in evidence.indices.reversed() {
            let n = countByWord[evidence[i].wordId, default: 0]
            if n < KidsTuning.evidenceKeptPerWord {
                keep[i] = true
                countByWord[evidence[i].wordId] = n + 1
            }
        }
        return evidence.indices.filter { keep[$0] }.map { evidence[$0] }
    }

    // MARK: Time

    /// Add active play time to `day`, then drop per-day rows older than the retention window.
    mutating func addActiveSeconds(_ seconds: Int, day: String, for id: UUID, calendar: Calendar) throws {
        guard seconds > 0 else { return }
        try update(id) { r in
            r.secondsByDay[day, default: 0] += seconds
            KidsFamilyState.applyRetention(&r, today: day, calendar: calendar)
        }
    }

    /// Retention for every child, relative to `today`.
    mutating func applyRetention(today: Date, calendar: Calendar) {
        let day = KidsDay.key(for: today, calendar: calendar)
        for i in records.indices { KidsFamilyState.applyRetention(&records[i], today: day, calendar: calendar) }
    }

    static func applyRetention(_ r: inout KidsProfileRecord, today: String, calendar: Calendar) {
        guard let cutoff = KidsDay.adding(-(KidsTuning.minutesRetentionDays - 1), to: today, calendar: calendar) else { return }
        r.secondsByDay = r.secondsByDay.filter { $0.key >= cutoff }
        if let counts = r.dayCounts { r.dayCounts = counts.filter { $0.key >= cutoff } }
    }

    // MARK: Today's adventure

    /// Today's adventure for a child: the stored one when it is from `day`, else a freshly composed
    /// one (stored, with its progress reset).
    mutating func adventure(for id: UUID, day: String, pack: KidsContentPack) throws -> Adventure {
        guard let r = record(for: id) else { throw KidsFamilyError.unknownProfile }
        if let a = r.todayAdventure, a.day == day { return a }
        let a = AdventureComposer.compose(pack: pack, profile: r.profile, evidence: r.evidence, controls: r.controls,
                                          day: day, latchedProven: r.latchedProven)
        try update(id) { rec in
            rec.todayAdventure = a
            rec.completedStepIds = []
        }
        return a
    }

    mutating func markStepCompleted(_ stepId: String, for id: UUID) throws {
        try update(id) { r in
            if !r.completedStepIds.contains(stepId) { r.completedStepIds.append(stepId) }
        }
    }
}

// MARK: - Stores

/// Loads and saves the family state. `load()` of a store that was never saved returns `.empty`.
nonisolated protocol KidsStateStore: AnyObject {
    func load() throws -> KidsFamilyState
    func save(_ state: KidsFamilyState) throws
}

/// For previews and tests.
nonisolated final class InMemoryKidsStateStore: KidsStateStore {
    private(set) var state: KidsFamilyState?
    private(set) var saveCount = 0

    init(_ state: KidsFamilyState? = nil) { self.state = state }

    func load() throws -> KidsFamilyState { state ?? .empty }

    func save(_ state: KidsFamilyState) throws {
        self.state = state
        saveCount += 1
    }
}

/// A JSON file (the URL is injected: Application Support on iOS, a temp dir in tests). Written
/// atomically; the directory is created on first save.
nonisolated final class JSONFileKidsStateStore: KidsStateStore {
    let url: URL

    init(url: URL) { self.url = url }

    func load() throws -> KidsFamilyState {
        guard FileManager.default.fileExists(atPath: url.path) else { return .empty }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(KidsFamilyState.self, from: data)
    }

    func save(_ state: KidsFamilyState) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .prettyPrinted]
        let data = try encoder.encode(state)
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: url, options: .atomic)
    }
}
