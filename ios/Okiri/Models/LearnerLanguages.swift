//
//  LearnerLanguages.swift
//  Okiri
//
//  Several target languages per learner (owner, 8 December 2026; task #36). Each
//  language is like its own account: switching changes the whole app — the feed,
//  the Learn path, the Library, the level, mastery, vocabulary, taste and follows.
//  What stays shared: the native language, the one subscription and the one
//  streak (any language's learning counts toward it).
//
//  The store keeps the ACTIVE language's record in its live properties (and under
//  the persistence keys every earlier build used), and parks every other language's
//  record as a `LanguageRecord`, keyed by language code. A switch parks the active
//  record and installs the chosen one. A save from before this existed is simply the
//  first language's record: nothing moves, so nothing can be lost.
//
//  This file holds the pure values: the parked record, the learner's language list,
//  what the language switcher shows and which languages "Learn a new language" may
//  offer. `AppStore` owns persistence and the swap. View-free; no language is named
//  here (every fact about a language comes from `TargetLanguageConfig`).
//

import Foundation

// MARK: - The parked record

/// One target language's learner record while another language is active. Every
/// field the store keeps per language, and nothing it keeps for the learner as a
/// whole (the practice days behind the streak, XP, preferences, the account).
/// Decoding is tolerant: every field falls back to the fresh-record value, so a
/// record written by an earlier or later build still reads.
nonisolated struct LanguageRecord: Codable, Sendable, Equatable {
    var gaps: [GapItem] = []
    /// Nil means the shipped taxonomy's fresh seed (a language never opened).
    var concepts: [Concept]? = nil
    var errors: [ErrorRecord] = []
    var abilityTheta: Double = Tuning.defaultAbilityTheta
    /// The latched band (engine-10-2), raw value.
    var latchedLevel: String? = nil
    var hasCompletedAssessment: Bool = false
    var assessedLevel: String = CEFRLevel.A1.rawValue
    var sessionIndex: Int = 0
    var activityProgress: [String: Int] = [:]
    var lifetimeMinutes: [String: Int] = [:]
    var lessonMinutes: [String: Int] = [:]
    var totalLessonMinutes: Int = 0
    var lessonsCompletedByDay: [String: Int] = [:]
    var gapsSinceLastLesson: Int = 0
    var lessonsSinceCapstone: Int = 0
    var personalBests: [String: LessonBest] = [:]
    var checkInHistory: [Bool] = []
    var unlockedModalities: [String] = []
    var metricsLog: MetricsLog? = nil
    var journeyStartedAt: Date? = nil
    var fullLessonPasses: [String: Date] = [:]
    var savedFeedItems: [SavedFeedItem] = []
    /// The saved scenario guides, as the opaque blob `ScenarioStore` writes.
    var savedScenarios: Data? = nil
    /// The displayed level when the record was parked (the switcher's row label).
    var displayLevel: String? = nil
    /// When the record was parked (informational).
    var parkedAt: Date? = nil

    init() {}

    /// True when the record holds nothing the learner did in that language: never
    /// placed, no cards, no answers, no practice time, no saved clips.
    var holdsNoLearnerActivity: Bool {
        !hasCompletedAssessment
            && gaps.isEmpty
            && errors.isEmpty
            && sessionIndex == 0
            && savedFeedItems.isEmpty
            && fullLessonPasses.isEmpty
            && (concepts ?? []).allSatisfy { $0.observationCount == 0 && $0.lastTestedAt == nil }
            && activityProgress.values.allSatisfy { $0 == 0 }
            && lifetimeMinutes.values.allSatisfy { $0 == 0 }
    }

    enum CodingKeys: String, CodingKey {
        case gaps, concepts, errors, abilityTheta, latchedLevel, hasCompletedAssessment, assessedLevel
        case sessionIndex, activityProgress, lifetimeMinutes, lessonMinutes, totalLessonMinutes
        case lessonsCompletedByDay, gapsSinceLastLesson, lessonsSinceCapstone, personalBests
        case checkInHistory, unlockedModalities, metricsLog, journeyStartedAt, fullLessonPasses
        case savedFeedItems, savedScenarios, displayLevel, parkedAt
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        // Element-tolerant arrays: one unreadable card never costs the rest.
        gaps = ((try? c.decodeIfPresent([FailableDecodable<GapItem>].self, forKey: .gaps)))?
            .compactMap { $0.value } ?? []
        concepts = ((try? c.decodeIfPresent([FailableDecodable<Concept>].self, forKey: .concepts)))?
            .compactMap { $0.value }
        errors = ((try? c.decodeIfPresent([FailableDecodable<ErrorRecord>].self, forKey: .errors)))?
            .compactMap { $0.value } ?? []
        abilityTheta = (try? c.decodeIfPresent(Double.self, forKey: .abilityTheta)) ?? Tuning.defaultAbilityTheta
        latchedLevel = (try? c.decodeIfPresent(String.self, forKey: .latchedLevel))
        hasCompletedAssessment = (try? c.decodeIfPresent(Bool.self, forKey: .hasCompletedAssessment)) ?? false
        assessedLevel = (try? c.decodeIfPresent(String.self, forKey: .assessedLevel)) ?? CEFRLevel.A1.rawValue
        sessionIndex = (try? c.decodeIfPresent(Int.self, forKey: .sessionIndex)) ?? 0
        activityProgress = (try? c.decodeIfPresent([String: Int].self, forKey: .activityProgress)) ?? [:]
        lifetimeMinutes = (try? c.decodeIfPresent([String: Int].self, forKey: .lifetimeMinutes)) ?? [:]
        lessonMinutes = (try? c.decodeIfPresent([String: Int].self, forKey: .lessonMinutes)) ?? [:]
        totalLessonMinutes = (try? c.decodeIfPresent(Int.self, forKey: .totalLessonMinutes)) ?? 0
        lessonsCompletedByDay = (try? c.decodeIfPresent([String: Int].self, forKey: .lessonsCompletedByDay)) ?? [:]
        gapsSinceLastLesson = (try? c.decodeIfPresent(Int.self, forKey: .gapsSinceLastLesson)) ?? 0
        lessonsSinceCapstone = (try? c.decodeIfPresent(Int.self, forKey: .lessonsSinceCapstone)) ?? 0
        personalBests = (try? c.decodeIfPresent([String: LessonBest].self, forKey: .personalBests)) ?? [:]
        checkInHistory = (try? c.decodeIfPresent([Bool].self, forKey: .checkInHistory)) ?? []
        unlockedModalities = (try? c.decodeIfPresent([String].self, forKey: .unlockedModalities)) ?? []
        metricsLog = (try? c.decodeIfPresent(MetricsLog.self, forKey: .metricsLog))
        journeyStartedAt = (try? c.decodeIfPresent(Date.self, forKey: .journeyStartedAt))
        fullLessonPasses = (try? c.decodeIfPresent([String: Date].self, forKey: .fullLessonPasses)) ?? [:]
        savedFeedItems = ((try? c.decodeIfPresent([FailableDecodable<SavedFeedItem>].self, forKey: .savedFeedItems)))?
            .compactMap { $0.value } ?? []
        savedScenarios = (try? c.decodeIfPresent(Data.self, forKey: .savedScenarios))
        displayLevel = (try? c.decodeIfPresent(String.self, forKey: .displayLevel))
        parkedAt = (try? c.decodeIfPresent(Date.self, forKey: .parkedAt))
    }
}

// MARK: - The learner's languages

/// The target languages this learner learns, in the order they were added, and the
/// one the app runs on now. Never empty: a learner always has an active language.
nonisolated struct LearnerLanguages: Codable, Hashable, Sendable {
    /// Every language code, in the order added (the switcher's order: it never jumps).
    private(set) var codes: [String]
    /// The language the app runs on (the last used: it opens on launch).
    private(set) var active: String

    init(active: String, others: [String] = []) {
        let code = Self.normalized(active)
        var list = [code]
        for other in others.map(Self.normalized) where !other.isEmpty && !list.contains(other) {
            list.append(other)
        }
        codes = list
        self.active = code
    }

    /// A save from before several languages existed: its one language is the first.
    static func migrating(legacyActive code: String) -> LearnerLanguages {
        LearnerLanguages(active: code)
    }

    /// True when the learner learns `code`.
    func contains(_ code: String) -> Bool { codes.contains(Self.normalized(code)) }

    /// The languages other than the active one, in order.
    var parkedCodes: [String] { codes.filter { $0 != active } }

    /// Make `code` the active language, adding it at the end when it is new.
    mutating func activate(_ code: String) {
        let wanted = Self.normalized(code)
        guard !wanted.isEmpty else { return }
        if !codes.contains(wanted) { codes.append(wanted) }
        active = wanted
    }

    /// Replace the active language's code with `code` (onboarding re-picked the first
    /// language before anything was learned in it). The list keeps its order.
    mutating func relabelActive(as code: String) {
        let wanted = Self.normalized(code)
        guard !wanted.isEmpty, wanted != active else { return }
        if codes.contains(wanted) {
            codes.removeAll { $0 == active }
        } else if let index = codes.firstIndex(of: active) {
            codes[index] = wanted
        }
        active = wanted
    }

    /// This list with `other`'s languages added after its own (the active one is kept).
    func union(_ other: [String]) -> LearnerLanguages {
        LearnerLanguages(active: active, others: codes + other)
    }

    /// Decoding repairs a hand-edited or partial value: the active code is always listed.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let list = (try? c.decodeIfPresent([String].self, forKey: .codes)) ?? []
        let stored = (try? c.decodeIfPresent(String.self, forKey: .active))
        guard let first = stored ?? list.first else {
            throw DecodingError.dataCorruptedError(forKey: .active, in: c, debugDescription: "no language")
        }
        let active = Self.normalized(first)
        let ordered = list.map(Self.normalized).filter { !$0.isEmpty }
        self.init(active: active, others: [])
        var all: [String] = []
        for code in ordered where !all.contains(code) { all.append(code) }
        if !all.contains(active) { all.append(active) }
        codes = all
    }

    enum CodingKeys: String, CodingKey { case codes, active }

    private static func normalized(_ code: String) -> String {
        code.trimmingCharacters(in: .whitespaces).lowercased()
    }
}

// MARK: - What may be offered

/// One target row shared by first launch and signed-in add-language.
nonisolated struct TargetLanguageOption: Identifiable, Hashable, Sendable {
    let code: String
    let label: String
    let flag: String?
    let admission: TargetAdmission

    var id: String { code }
    var isSelectable: Bool { admission.available }
    var statusLabel: String? { isSelectable ? nil : LanguageAvailability.comingSoon.badge }
    var statusDetail: String? { admission.configured ? admission.reasons.first : nil }
}

nonisolated enum LanguageOffer {
    static func options(registry: [TargetLanguageConfig], nativeCode: String?,
                        learned: LearnerLanguages? = nil,
                        allowsSynthetic: Bool = false) -> [TargetLanguageOption] {
        let catalog = AppLanguage.allCases
        let configured = registry.map(\.code)
        let codes = configured + catalog.map(\.code).filter { !configured.contains($0) }
        var seen = Set<String>()
        let rows = codes.compactMap { code -> TargetLanguageOption? in
            guard code != nativeCode, learned?.contains(code) != true, seen.insert(code).inserted else { return nil }
            let config = registry.first { $0.code == code }
            let listed = catalog.first { $0.code == code }
            let admission = TargetAdmission.check(code: code, config: config, allowsSynthetic: allowsSynthetic)
            return TargetLanguageOption(code: code, label: config?.displayName ?? listed?.label ?? code.uppercased(),
                                        flag: listed?.flag, admission: admission)
        }
        return rows.filter(\.isSelectable) + rows.filter { !$0.isSelectable }
    }

    static func isOffered(_ code: String, registry: [TargetLanguageConfig], allowsSynthetic: Bool = false) -> Bool {
        guard let wanted = TargetLanguageProfile.normalizedCode(code) else { return false }
        return TargetAdmission.check(code: wanted, config: registry.first { $0.code == wanted },
                                     allowsSynthetic: allowsSynthetic).available
    }

    /// The language the bundled authored content (the concept map's lessons and
    /// probes) is written in: the same language every pre-FE-21 save was made in.
    /// Foundation seeding only ever reaches a record in this language.
    static var authoredContentLanguageCode: String { TargetLanguageConfig.legacySaveLanguageCode }
}

// MARK: - The language switcher (top-right avatar)

/// One of the learner's languages in the switcher.
nonisolated struct LanguageSwitcherRow: Identifiable, Hashable, Sendable {
    let code: String
    /// The language's English name (flag-free, owner 8 December 2026).
    let label: String
    /// The level ring's label ("A2"), nil when the language has no level yet.
    let levelBadge: String?
    let isActive: Bool
    var id: String { code }

    /// "French, A2, current language".
    var accessibilityLabel: String {
        var parts = [label]
        if let levelBadge { parts.append(levelBadge) }
        if isActive { parts.append("current language") }
        return parts.joined(separator: ", ")
    }
}

/// What a switcher entry does.
nonisolated enum LanguageSwitcherAction: Hashable, Sendable {
    /// Switch the whole app to this language.
    case switchTo(String)
    /// Start the add-a-language onboarding.
    case learnNewLanguage
    /// The full Profile (what the avatar used to open).
    case openProfile
}

/// The drop-down the top-right avatar opens: the learner's languages (the active one
/// checked), then "Learn a new language", then "Open profile". Pure.
nonisolated struct LanguageSwitcherMenu: Hashable, Sendable {
    let rows: [LanguageSwitcherRow]

    static let newLanguageTitle = "Learn a new language"
    static let openProfileTitle = "Open profile"
    static let accessibilityLabel = "Languages and profile"
    static let accessibilityHint = "Switch language, learn a new one, or open your profile"

    /// Build the menu. `levels` gives each language's level label; `label` names a
    /// code (a code without a config keeps its code, so a row never disappears).
    static func make(languages: LearnerLanguages, levels: [String: String],
                     label: (String) -> String?) -> LanguageSwitcherMenu {
        LanguageSwitcherMenu(rows: languages.codes.map { code in
            LanguageSwitcherRow(code: code, label: label(code) ?? code.uppercased(),
                                levelBadge: levels[code], isActive: code == languages.active)
        })
    }

    /// The action a tap on `row` asks for: nil for the language already active.
    static func action(for row: LanguageSwitcherRow) -> LanguageSwitcherAction? {
        row.isActive ? nil : .switchTo(row.code)
    }
}

// MARK: - Add-a-language copy

/// English UI copy of the add-a-language onboarding. Language names come from the configs.
nonisolated enum AddLanguageCopy {
    static let title = "Learn a new language"
    static let subtitle = "Each language keeps its own feed, level and words. Nothing in your current language is lost."
    static let comingSoon = "More languages are coming soon."
    static let close = "Close"
    static func rowHint(_ name: String) -> String { "Starts learning \(name)" }
}
