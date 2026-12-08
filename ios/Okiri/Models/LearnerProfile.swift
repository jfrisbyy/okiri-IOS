//
//  LearnerProfile.swift
//  Okiri
//
//  FE-17 (build plan §2.11): what the learner told Okiri about themselves, per target
//  language, and Kiri's memory of them.
//   • goals (travel, work, studies, family, culture, exams), all optional, set by a
//     phased ask (FE-23), in Settings or, later, by Kiri; "skipped" is an answer too;
//   • declared interests: topic-tree nodes (a "More like this?" yes, a pick in Settings);
//   • a self-reported level band ("How much do you already know?"), used only while no
//     placement has read the learner;
//   • Kiri facts: a small, learner-visible, deletable set of facts Kiri may use. The
//     engine reads a fact only as `{topicIds, scenarioPackIds, weight, expiresAt}` (a
//     decaying profile prior); it never reads a conversation. The label is what the
//     learner sees in "Kiri's memory" (their own language; never target-language text
//     authored here);
//   • the phased asks' history (`ProfilingState`, FE-23).
//  News preferences and the country stay FE-14's (`NewsPreferences`), follows FE-22's.
//
//  Everything here travels in the learner's account (pass 3, wave 2: "everything is
//  stored in the learner's account, not only on the device") inside the progress
//  snapshot, merged field group by field group (newest wins) and fact by fact, with
//  tombstones so a forgotten fact never comes back from another device. Account
//  deletion removes the snapshot row (`delete_user_data`), and with it all of this.
//
//  Pure value types, view-free, tolerant decoding. `LearnerProfileStore` persists them.
//

import Foundation

// MARK: - Goals

/// Why the learner learns the language (§2.11). English UI copy; slugs are the topic
/// tree's (language-neutral), themes are the lesson library's scenario themes.
nonisolated enum LearnerGoal: String, Codable, CaseIterable, Hashable, Sendable, Identifiable {
    case travel, work, studies, family, culture, exams

    var id: String { rawValue }

    var label: String {
        switch self {
        case .travel: return "Travel"
        case .work: return "Work"
        case .studies: return "Studies"
        case .family: return "Family and friends"
        case .culture: return "Culture"
        case .exams: return "An exam"
        }
    }

    var systemImage: String {
        switch self {
        case .travel: return "airplane"
        case .work: return "briefcase"
        case .studies: return "graduationcap"
        case .family: return "person.2"
        case .culture: return "theatermasks"
        case .exams: return "checkmark.seal"
        }
    }

    /// Topic-tree slugs the goal points the feed at (a missing slug is skipped).
    var topicSlugs: [String] {
        switch self {
        case .travel: return ["travel", "restaurants", "living_abroad"]
        case .work: return ["jobs_work", "business", "entrepreneurship"]
        case .studies: return ["student_life", "study_skills", "teaching_schools", "explainers"]
        case .family: return ["family_relationships", "parenting", "everyday_customs"]
        case .culture: return ["culture", "history", "festivals_traditions"]
        case .exams: return ["language_exams", "grammar_lessons", "listening_practice"]
        }
    }

    /// Scenario themes for scenario packs (the lesson library's `theme` slugs).
    var scenarioThemes: [String] {
        switch self {
        case .travel: return ["travel", "hotel", "train", "restaurant", "directions"]
        case .work: return ["work", "office", "job_interview", "meeting"]
        case .studies: return ["studies", "university", "classroom"]
        case .family: return ["family", "home", "visiting_family"]
        case .culture: return ["culture", "museum", "festival"]
        case .exams: return ["exams", "exam_practice"]
        }
    }
}

// MARK: - Level self-report

/// "How much <language> do you already know?" (FE-23's level ask).
nonisolated enum LevelSelfReport: String, Codable, CaseIterable, Hashable, Sendable, Identifiable {
    case noneYet, some, aLot

    var id: String { rawValue }

    var label: String {
        switch self {
        case .noneYet: return "None yet"
        case .some: return "Some"
        case .aLot: return "A lot"
        }
    }

    /// The band the feed starts from while no placement has read the learner.
    var level: CEFRLevel {
        switch self {
        case .noneYet: return .A1
        case .some: return .A2
        case .aLot: return .B1
        }
    }
}

// MARK: - Kiri facts

/// Where a fact came from. Journal facts exist only with the learner's opt-in (pass 3,
/// 8 December: "Kiri remembers journals only if the learner opts in").
nonisolated enum KiriFactSource: String, Codable, CaseIterable, Hashable, Sendable {
    /// Kiri's own conversation (the Kiri build).
    case kiri
    /// The learner told Kiri in "Kiri's memory".
    case learner
    /// Taken from a journal (opt-in only).
    case journal
    /// An answer to a phased ask.
    case ask
}

/// One thing Kiri remembers. The engine reads only the ids, the weight and the dates.
nonisolated struct KiriFact: Codable, Hashable, Sendable, Identifiable {
    var id: String
    /// What the learner sees in "Kiri's memory" (their own language). Never sent in a feed request.
    var label: String
    /// Topic-tree nodes the fact points at.
    var topicIds: [Int] = []
    /// Scenario pack ids or scenario themes (`LearnerGoal.scenarioThemes`) it points at.
    var scenarioPackIds: [String] = []
    /// The prior it gives its nodes (0…1), before the fade.
    var weight: Double = Tuning.kiriFactDefaultWeight
    var createdAt: Date
    /// When it stops counting; nil = `createdAt` + `kiriFactDefaultDays`.
    var expiresAt: Date?
    var source: KiriFactSource = .kiri
    /// Last change (the account merge keeps the newest).
    var updatedAt: Date

    init(id: String = UUID().uuidString.lowercased(), label: String, topicIds: [Int] = [], scenarioPackIds: [String] = [],
         weight: Double = Tuning.kiriFactDefaultWeight, createdAt: Date, expiresAt: Date? = nil,
         source: KiriFactSource = .kiri, updatedAt: Date? = nil) {
        self.id = id
        self.label = label
        self.topicIds = topicIds
        self.scenarioPackIds = scenarioPackIds
        self.weight = weight
        self.createdAt = createdAt
        self.expiresAt = expiresAt
        self.source = source
        self.updatedAt = updatedAt ?? createdAt
    }

    /// The end of the fact's life.
    var expiry: Date {
        expiresAt ?? createdAt.addingTimeInterval(Double(max(1, Tuning.kiriFactDefaultDays)) * 86_400)
    }

    func isActive(at now: Date) -> Bool { now >= createdAt && now < expiry }

    /// 1 for most of the fact's life, fading linearly to 0 over its last `kiriFactFadeShare`; 0 when expired.
    func fade(at now: Date) -> Double {
        guard isActive(at: now) else { return 0 }
        let life = expiry.timeIntervalSince(createdAt)
        let fadeShare = min(1, max(0, Tuning.kiriFactFadeShare))
        guard life > 0, fadeShare > 0 else { return 1 }
        let left = expiry.timeIntervalSince(now)
        return min(1, max(0, left / (life * fadeShare)))
    }

    /// The weight the engine reads now (0 once expired).
    func effectiveWeight(at now: Date) -> Double {
        let w = weight.isFinite ? min(1, max(0, weight)) : 0
        return w * fade(at: now)
    }

    private enum CodingKeys: String, CodingKey {
        case id, label, topicIds, scenarioPackIds, weight, createdAt, expiresAt, source, updatedAt
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        label = (try? c.decodeIfPresent(String.self, forKey: .label)) ?? ""
        topicIds = (try? c.decodeIfPresent([Int].self, forKey: .topicIds)) ?? []
        scenarioPackIds = (try? c.decodeIfPresent([String].self, forKey: .scenarioPackIds)) ?? []
        let w = (try? c.decodeIfPresent(Double.self, forKey: .weight)) ?? Tuning.kiriFactDefaultWeight
        weight = w.isFinite ? min(1, max(0, w)) : Tuning.kiriFactDefaultWeight
        createdAt = try c.decode(Date.self, forKey: .createdAt)
        expiresAt = (try? c.decodeIfPresent(Date.self, forKey: .expiresAt)) ?? nil
        source = (try? c.decodeIfPresent(KiriFactSource.self, forKey: .source)) ?? .kiri
        updatedAt = (try? c.decodeIfPresent(Date.self, forKey: .updatedAt)) ?? createdAt
    }
}

// MARK: - The profile

/// One target language's profile.
nonisolated struct LearnerProfile: Codable, Hashable, Sendable {
    var goals: Set<LearnerGoal> = []
    /// The learner chose "Skip" on the goals ask: an answer (completeness counts it).
    var goalsSkipped: Bool = false
    var goalsUpdatedAt: Date? = nil
    /// Declared interests (topic-tree nodes), oldest first.
    var declaredInterests: [Int] = []
    var interestsUpdatedAt: Date? = nil
    var levelSelfReport: LevelSelfReport? = nil
    var levelUpdatedAt: Date? = nil
    /// Kiri's memory of this language.
    var facts: [KiriFact] = []
    /// Fact id → when it was forgotten (so a merge never brings it back).
    var forgottenFacts: [String: Date] = [:]
    /// FE-23: the phased asks' history.
    var profiling = ProfilingState()

    init() {}

    var goalsAnswered: Bool { !goals.isEmpty || goalsSkipped }

    // MARK: Edits (each stamps its group)

    mutating func setGoals(_ new: Set<LearnerGoal>, now: Date) {
        goals = new
        goalsSkipped = false
        goalsUpdatedAt = now
    }

    mutating func skipGoals(now: Date) {
        guard goals.isEmpty else { return }
        goalsSkipped = true
        goalsUpdatedAt = now
    }

    mutating func declareInterest(_ nodes: [Int], now: Date) {
        var list = declaredInterests
        for id in nodes where id > 0 {
            list.removeAll { $0 == id }
            list.append(id)
        }
        let cap = max(0, Tuning.profileDeclaredInterestsMax)
        if list.count > cap { list.removeFirst(list.count - cap) }
        guard list != declaredInterests else { return }
        declaredInterests = list
        interestsUpdatedAt = now
    }

    mutating func removeInterest(_ id: Int, now: Date) {
        guard declaredInterests.contains(id) else { return }
        declaredInterests.removeAll { $0 == id }
        interestsUpdatedAt = now
    }

    mutating func setLevelSelfReport(_ report: LevelSelfReport?, now: Date) {
        levelSelfReport = report
        levelUpdatedAt = now
    }

    /// Facts still counting, newest first.
    func activeFacts(at now: Date) -> [KiriFact] {
        facts.filter { $0.isActive(at: now) }.sorted { $0.createdAt != $1.createdAt ? $0.createdAt > $1.createdAt : $0.id < $1.id }
    }

    /// Forget one fact (the learner's delete in "Kiri's memory").
    mutating func forget(factId: String, now: Date) {
        facts.removeAll { $0.id == factId }
        forgottenFacts[factId] = now
        pruneTombstones(now: now)
    }

    /// Forget every fact of this language.
    mutating func forgetAllFacts(now: Date) {
        for fact in facts { forgottenFacts[fact.id] = now }
        facts = []
        pruneTombstones(now: now)
    }

    /// Drop expired facts and old tombstones.
    mutating func compact(now: Date) {
        facts.removeAll { now >= $0.expiry }
        pruneTombstones(now: now)
    }

    private mutating func pruneTombstones(now: Date) {
        let horizon = now.addingTimeInterval(-Double(max(1, Tuning.kiriForgottenRetentionDays)) * 86_400)
        forgottenFacts = forgottenFacts.filter { $0.value >= horizon }
    }

    // MARK: Account merge

    /// The account's copy laid on this device's: each field group newest wins (this device on a
    /// tie), facts by id newest wins, a tombstone beats any copy no newer than it, the asks'
    /// history is the union.
    func merged(with other: LearnerProfile) -> LearnerProfile {
        var out = self
        if (other.goalsUpdatedAt ?? .distantPast) > (goalsUpdatedAt ?? .distantPast) {
            out.goals = other.goals
            out.goalsSkipped = other.goalsSkipped
            out.goalsUpdatedAt = other.goalsUpdatedAt
        }
        if (other.interestsUpdatedAt ?? .distantPast) > (interestsUpdatedAt ?? .distantPast) {
            out.declaredInterests = other.declaredInterests
            out.interestsUpdatedAt = other.interestsUpdatedAt
        }
        if (other.levelUpdatedAt ?? .distantPast) > (levelUpdatedAt ?? .distantPast) {
            out.levelSelfReport = other.levelSelfReport
            out.levelUpdatedAt = other.levelUpdatedAt
        }
        var tombstones = forgottenFacts
        for (id, at) in other.forgottenFacts { tombstones[id] = max(tombstones[id] ?? at, at) }
        var byId: [String: KiriFact] = [:]
        for fact in facts + other.facts {
            if let have = byId[fact.id], have.updatedAt >= fact.updatedAt { continue }
            byId[fact.id] = fact
        }
        out.facts = byId.values
            .filter { fact in tombstones[fact.id].map { $0 < fact.updatedAt } ?? true }
            .sorted { $0.createdAt != $1.createdAt ? $0.createdAt < $1.createdAt : $0.id < $1.id }
        out.forgottenFacts = tombstones
        out.profiling = profiling.merged(with: other.profiling)
        return out
    }

    // MARK: Codable (tolerant)

    private enum CodingKeys: String, CodingKey {
        case goals, goalsSkipped, goalsUpdatedAt, declaredInterests, interestsUpdatedAt, levelSelfReport, levelUpdatedAt
        case facts, forgottenFacts, profiling
    }

    private struct LossyFact: Decodable {
        let fact: KiriFact?
        init(from decoder: Decoder) throws { fact = try? KiriFact(from: decoder) }
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let rawGoals = (try? c.decodeIfPresent([String].self, forKey: .goals)) ?? []
        goals = Set(rawGoals.compactMap(LearnerGoal.init(rawValue:)))
        goalsSkipped = (try? c.decodeIfPresent(Bool.self, forKey: .goalsSkipped)) ?? false
        goalsUpdatedAt = (try? c.decodeIfPresent(Date.self, forKey: .goalsUpdatedAt)) ?? nil
        declaredInterests = ((try? c.decodeIfPresent([Int].self, forKey: .declaredInterests)) ?? []).filter { $0 > 0 }
        interestsUpdatedAt = (try? c.decodeIfPresent(Date.self, forKey: .interestsUpdatedAt)) ?? nil
        let rawLevel = (try? c.decodeIfPresent(String.self, forKey: .levelSelfReport)) ?? nil
        levelSelfReport = rawLevel.flatMap(LevelSelfReport.init(rawValue:))
        levelUpdatedAt = (try? c.decodeIfPresent(Date.self, forKey: .levelUpdatedAt)) ?? nil
        facts = ((try? c.decodeIfPresent([LossyFact].self, forKey: .facts)) ?? []).compactMap(\.fact)
        forgottenFacts = (try? c.decodeIfPresent([String: Date].self, forKey: .forgottenFacts)) ?? [:]
        profiling = (try? c.decodeIfPresent(ProfilingState.self, forKey: .profiling)) ?? ProfilingState()
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(goals.map(\.rawValue).sorted(), forKey: .goals)
        try c.encode(goalsSkipped, forKey: .goalsSkipped)
        try c.encodeIfPresent(goalsUpdatedAt, forKey: .goalsUpdatedAt)
        try c.encode(declaredInterests, forKey: .declaredInterests)
        try c.encodeIfPresent(interestsUpdatedAt, forKey: .interestsUpdatedAt)
        try c.encodeIfPresent(levelSelfReport?.rawValue, forKey: .levelSelfReport)
        try c.encodeIfPresent(levelUpdatedAt, forKey: .levelUpdatedAt)
        try c.encode(facts, forKey: .facts)
        try c.encode(forgottenFacts, forKey: .forgottenFacts)
        try c.encode(profiling, forKey: .profiling)
    }
}

// MARK: - Kiri memory settings and the book

/// The learner's choices about Kiri's memory (one per person, every language).
nonisolated struct KiriMemorySettings: Codable, Hashable, Sendable {
    /// Kiri may use what it remembers (in its messages; needs the AI consent too).
    var usesMemory: Bool = true
    /// Kiri may take facts from journals (opt-in, off by default).
    var remembersJournals: Bool = false
    var updatedAt: Date? = nil

    init(usesMemory: Bool = true, remembersJournals: Bool = false, updatedAt: Date? = nil) {
        self.usesMemory = usesMemory
        self.remembersJournals = remembersJournals
        self.updatedAt = updatedAt
    }

    private enum CodingKeys: String, CodingKey { case usesMemory, remembersJournals, updatedAt }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        usesMemory = (try? c.decodeIfPresent(Bool.self, forKey: .usesMemory)) ?? true
        remembersJournals = (try? c.decodeIfPresent(Bool.self, forKey: .remembersJournals)) ?? false
        updatedAt = (try? c.decodeIfPresent(Date.self, forKey: .updatedAt)) ?? nil
    }

    func merged(with other: KiriMemorySettings) -> KiriMemorySettings {
        (other.updatedAt ?? .distantPast) > (updatedAt ?? .distantPast) ? other : self
    }
}

/// Every language's profile plus the memory settings: what is persisted and what the account carries.
nonisolated struct LearnerProfileBook: Codable, Hashable, Sendable {
    var profiles = LanguageKeyed<LearnerProfile>()
    var memory = KiriMemorySettings()

    init(profiles: LanguageKeyed<LearnerProfile> = LanguageKeyed(), memory: KiriMemorySettings = KiriMemorySettings()) {
        self.profiles = profiles
        self.memory = memory
    }

    private enum CodingKeys: String, CodingKey { case profiles, memory }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        profiles = (try? c.decodeIfPresent(LanguageKeyed<LearnerProfile>.self, forKey: .profiles)) ?? LanguageKeyed()
        memory = (try? c.decodeIfPresent(KiriMemorySettings.self, forKey: .memory)) ?? KiriMemorySettings()
    }

    /// True when nothing was ever told or asked.
    var isEmpty: Bool { profiles.languageCodes.allSatisfy { profiles[$0] == LearnerProfile() } && memory == KiriMemorySettings() }

    /// The account's book laid on this device's, language by language (a language only one side has is kept).
    func merged(with other: LearnerProfileBook) -> LearnerProfileBook {
        var out = self
        for code in other.profiles.languageCodes {
            guard let theirs = other.profiles[code] else { continue }
            out.profiles[code] = (profiles[code] ?? LearnerProfile()).merged(with: theirs)
        }
        out.memory = memory.merged(with: other.memory)
        return out
    }
}
