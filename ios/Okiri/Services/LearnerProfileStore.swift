//
//  LearnerProfileStore.swift
//  Okiri
//
//  FE-17: every language's `LearnerProfile` and the Kiri memory settings, persisted in
//  the store's defaults domain (in memory for an in-memory store) under
//  `ff.learnerProfile.v1`, and carried in the learner's account inside the progress
//  snapshot (`ProgressSnapshot.learnerProfile`), merged on apply (newest wins per field
//  group, fact by fact, tombstones kept). Observable for Settings and the ask cards.
//
//  Reset and sign-out clear it with the rest of the record (the account keeps its copy);
//  account deletion deletes the snapshot row and with it every fact.
//

import Foundation
import Observation

private func learnerReadLanguageCode(_ code: String) -> String {
    code.trimmingCharacters(in: .whitespaces).lowercased()
}

@MainActor
@Observable
final class LearnerProfileStore {
    /// Defaults key of the whole book (`LearnerProfileBook`).
    static let defaultsKey = "ff.learnerProfile.v1"

    private(set) var book: LearnerProfileBook
    @ObservationIgnored private let defaults: UserDefaults?

    init(defaults: UserDefaults?) {
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.defaultsKey),
           let decoded = try? JSONDecoder().decode(LearnerProfileBook.self, from: data) {
            book = decoded
        } else {
            book = LearnerProfileBook()
        }
    }

    // MARK: Reads

    func profile(language code: String) -> LearnerProfile { book.profiles[code] ?? LearnerProfile() }

    /// Learner-facing inspection of one target's saved facts.
    func kiriMemoryFacts(language code: String, now: Date = Date()) -> [KiriFact] {
        KiriMemory.inspectableFacts(profile(language: learnerReadLanguageCode(code)), now: now)
    }

    var memorySettings: KiriMemorySettings { book.memory }

    // MARK: Writes

    func update(language code: String, _ change: (inout LearnerProfile) -> Void) {
        var p = profile(language: code)
        let before = p
        change(&p)
        guard p != before else { return }
        book.profiles[code] = p
        persist()
    }

    func setGoals(_ goals: Set<LearnerGoal>, language code: String, now: Date = Date()) {
        update(language: code) { $0.setGoals(goals, now: now) }
    }

    func setLevelSelfReport(_ report: LevelSelfReport?, language code: String, now: Date = Date()) {
        update(language: code) { $0.setLevelSelfReport(report, now: now) }
    }

    func declareInterest(_ nodes: [Int], language code: String, now: Date = Date()) {
        update(language: code) { $0.declareInterest(nodes, now: now) }
    }

    func removeInterest(_ node: Int, language code: String, now: Date = Date()) {
        update(language: code) { $0.removeInterest(node, now: now) }
    }

    /// Kiri (or the learner) remembers a fact; the refusal says why not.
    @discardableResult
    func remember(_ proposal: KiriFactProposal, language code: String, tree: FeedTopicTree,
                  now: Date = Date()) -> Result<KiriFact, KiriMemoryRefusal> {
        var p = profile(language: code)
        let result = KiriMemory.remember(proposal, in: &p, settings: book.memory, tree: tree, now: now)
        if case .success = result {
            book.profiles[code] = p
            persist()
        }
        return result
    }

    func forget(factId: String, language code: String, now: Date = Date()) {
        update(language: code) { $0.forget(factId: factId, now: now) }
    }

    /// "Forget everything" in Kiri's memory: every fact of every language.
    func forgetAllFacts(now: Date = Date()) {
        var changed = false
        for code in book.profiles.languageCodes {
            guard var p = book.profiles[code], !p.facts.isEmpty else { continue }
            p.forgetAllFacts(now: now)
            book.profiles[code] = p
            changed = true
        }
        if changed { persist() }
    }

    func setMemory(usesMemory: Bool? = nil, remembersJournals: Bool? = nil, now: Date = Date()) {
        var m = book.memory
        if let usesMemory { m.usesMemory = usesMemory }
        if let remembersJournals { m.remembersJournals = remembersJournals }
        guard m.usesMemory != book.memory.usesMemory || m.remembersJournals != book.memory.remembersJournals else { return }
        m.updatedAt = now
        book.memory = m
        persist()
    }

    // MARK: Account

    /// What the account snapshot carries (nil when nothing was ever told or asked).
    var forAccount: LearnerProfileBook? {
        book.isEmpty ? nil : book
    }

    /// The account's copy laid on this device's.
    func mergeAccount(_ other: LearnerProfileBook) {
        let merged = book.merged(with: other)
        guard merged != book else { return }
        book = merged
        persist()
    }

    /// Everything forgotten on this device (a reset, sign-out or another learner).
    func reset() {
        book = LearnerProfileBook()
        defaults?.removeObject(forKey: Self.defaultsKey)
    }

    private func persist() {
        guard let defaults, let data = try? JSONEncoder().encode(book) else { return }
        defaults.set(data, forKey: Self.defaultsKey)
    }
}

/// The personal evidence and schedule for one concept in one exact target language.
nonisolated struct LearnerConceptHistory: Hashable, Sendable {
    let readiness: MasteryStatus
    /// The most recent qualifying signal. Older rows may have proof without an exact timestamp.
    let lastQualifyingSignalAt: Date?
    let owedProof: [MasteryRequirement]
    /// The earliest review or check-in opportunity, which may be upcoming.
    let dueOpportunityAt: Date?
}

// MARK: - FE-17 Learner profile (AppStore; edit only inside this block)

extension AppStore {
    /// Every language's profile and Kiri's memory (built on first use; in memory for an in-memory store).
    var learnerProfiles: LearnerProfileStore {
        if let handle = learnerProfileStoreHandle { return handle }
        let made = LearnerProfileStore(defaults: learnerProfileDefaults)
        learnerProfileStoreHandle = made
        return made
    }

    /// The current target language's profile.
    var learnerProfile: LearnerProfile { learnerProfiles.profile(language: activeLanguageCode) }

    /// Read the signed-in learner's personal record without switching the active target.
    func personalConceptHistory(conceptId: String, language requestedCode: String,
                                now: Date = Date()) -> LearnerConceptHistory? {
        let code = learnerReadLanguageCode(requestedCode)
        guard isLearning(code) else { return nil }
        let targetConcepts: [Concept]
        let targetGaps: [GapItem]
        if code == activeLanguageCode {
            targetConcepts = concepts
            targetGaps = gaps
        } else {
            guard let record = parkedLanguageRecord(code) else { return nil }
            targetConcepts = record.concepts ?? []
            targetGaps = record.gaps
        }
        guard let stored = targetConcepts.first(where: { $0.id == conceptId }),
              stored.lastQualifyingEvidenceAt != nil || !stored.proof.isEmpty || stored.testedObservations > 0 else {
            return nil
        }
        // Parked rows decode before their authored taxonomy metadata is restored on activation.
        let concept = code != activeLanguageCode && code == LanguageOffer.authoredContentLanguageCode
            ? ConceptTaxonomy.refreshed([stored]).first ?? stored : stored
        let dueOnCard = targetGaps.lazy.filter { gap in
            gap.conceptId == conceptId && !gap.isProbe && !gap.needsTranslation
                && learnerReadLanguageCode(gap.language ?? TargetLanguageConfig.legacySaveLanguageCode) == code
        }.map { gap in
            gap.isDueForMasteryCheck(at: now) ? min(now, gap.nextReviewAt) : gap.nextReviewAt
        }.min()
        let dueOpportunity = [dueOnCard, concept.nextCheckInAt].compactMap { $0 }.min()
        return LearnerConceptHistory(readiness: concept.masteryStatus,
                                     lastQualifyingSignalAt: concept.lastQualifyingEvidenceAt,
                                     owedProof: MasteryRule.needs(concept), dueOpportunityAt: dueOpportunity)
    }

    /// Change a language's profile (the current one by default) and queue the account push.
    func updateLearnerProfile(language code: String? = nil, _ change: (inout LearnerProfile) -> Void) {
        let before = learnerProfiles.book
        learnerProfiles.update(language: code ?? currentTargetLanguage.code, change)
        if learnerProfiles.book != before { save() }
    }

    /// Settings: the learner's goals for the current language.
    func setLearnerGoals(_ goals: Set<LearnerGoal>, now: Date = Date()) {
        updateLearnerProfile { $0.setGoals(goals, now: now) }
    }

    /// Settings: how much of the language the learner says they know (nil clears it).
    func setLevelSelfReport(_ report: LevelSelfReport?, now: Date = Date()) {
        updateLearnerProfile { $0.setLevelSelfReport(report, now: now) }
    }

    /// Settings: drop a declared interest.
    func removeDeclaredInterest(_ node: Int, now: Date = Date()) {
        updateLearnerProfile { $0.removeInterest(node, now: now) }
    }

    /// Kiri (or the learner) remembers a fact in the current language.
    @discardableResult
    func rememberKiriFact(_ proposal: KiriFactProposal, tree: FeedTopicTree = .bundled,
                          now: Date = Date()) -> Result<KiriFact, KiriMemoryRefusal> {
        let result = learnerProfiles.remember(proposal, language: currentTargetLanguage.code, tree: tree, now: now)
        if case .success = result { save() }
        return result
    }

    /// "Kiri's memory": forget one fact of the current language.
    func forgetKiriFact(_ id: String, now: Date = Date()) {
        updateLearnerProfile { $0.forget(factId: id, now: now) }
    }

    /// "Kiri's memory": forget every fact of every language.
    func forgetAllKiriFacts(now: Date = Date()) {
        let before = learnerProfiles.book
        learnerProfiles.forgetAllFacts(now: now)
        if learnerProfiles.book != before { save() }
    }

    /// "Kiri's memory": whether Kiri may use it, and whether it may learn from journals.
    func setKiriMemory(usesMemory: Bool? = nil, remembersJournals: Bool? = nil, now: Date = Date()) {
        let before = learnerProfiles.book
        learnerProfiles.setMemory(usesMemory: usesMemory, remembersJournals: remembersJournals, now: now)
        if learnerProfiles.book != before { save() }
    }

    /// The engine's priors for the current language.
    func profilePriors(tree: FeedTopicTree, now: Date = Date()) -> ProfilePriorSet {
        ProfilePriors.make(learnerProfile, tree: tree, now: now)
    }

    /// What Kiri may say it remembers (nil without the learner's memory setting or the AI consent).
    func kiriPromptContext(consent: KiriMemoryConsent = PrivacyStoreKiriConsent(), now: Date = Date()) -> KiriPromptContext? {
        kiriPromptContext(language: activeLanguageCode, consent: consent, now: now)
    }

    /// Read Kiri's permitted prompt context for an exact personal target.
    func kiriPromptContext(language requestedCode: String, consent: KiriMemoryConsent = PrivacyStoreKiriConsent(),
                           now: Date = Date()) -> KiriPromptContext? {
        let code = learnerReadLanguageCode(requestedCode)
        guard isLearning(code) else { return nil }
        return KiriMemory.promptContext(learnerProfiles.profile(language: code), settings: learnerProfiles.memorySettings,
                                        consent: consent, now: now)
    }

    /// Read context for an in-flight Kiri request only while its learner activation is current.
    func kiriPromptContext(activation: LearnerActivation, consent: KiriMemoryConsent = PrivacyStoreKiriConsent(),
                           now: Date = Date()) -> KiriPromptContext? {
        guard isCurrentActivation(activation) else { return nil }
        return kiriPromptContext(language: activation.languageCode, consent: consent, now: now)
    }

    /// The learner's band is narrow: placed, or self-reported.
    var profileLevelKnown: Bool { hasCompletedAssessment || learnerProfile.levelSelfReport != nil }

    /// FE-23: what the ask scheduler reads about the learner in `code` (the feed adds its news share).
    /// `taste` is the feed's (nil: the active language's taste for its own code, none for another).
    func profilingFeedState(language requestedCode: String, now: Date, taste given: FeedTaste? = nil,
                            newsShare: Double = 0) -> ProfilingFeedState {
        let code = learnerReadLanguageCode(requestedCode)
        let profile = learnerProfiles.profile(language: code)
        let prefs = newsPreferences.preferences(language: code)
        let newsAnswered = profile.profiling.record(.newsWanted).answered > 0
        let taste = given ?? (code == currentTargetLanguage.code ? feedTaste : FeedTaste())
        let domains = taste.domainBandit.values.filter { $0.evidence >= Tuning.profilingDomainEvidenceMin }.count
        return ProfilingFeedState(
            dayIndex: profile.profiling.dayIndex(at: now, calendar: calendar),
            newsHidden: taste.isHidden(.news),
            newsShare: newsShare,
            newsSet: newsAnswered || !prefs.emphasis.isEmpty || prefs.countryOverride != nil,
            levelKnown: assessmentCompleted(language: code) || profile.levelSelfReport != nil,
            countryKnown: prefs.country(deviceRegion: Locale.current.region?.identifier) != nil,
            followsCount: follows.list(language: code).activeCount,
            domainsWithEvidence: domains)
    }

    private func assessmentCompleted(language code: String) -> Bool {
        if code == activeLanguageCode { return hasCompletedAssessment }
        return isLearning(code) && parkedLanguageRecord(code)?.hasCompletedAssessment == true
    }

    /// FE-23: `profileCompleteness` of `code` (0…1): taste, news, level and goals.
    func profileCompleteness(language requestedCode: String, now: Date = Date(), taste: FeedTaste? = nil) -> Double {
        let code = learnerReadLanguageCode(requestedCode)
        return ProfilingAsks.profileCompleteness(profile: learnerProfiles.profile(language: code),
                                          feed: profilingFeedState(language: code, now: now, taste: taste))
    }

    /// A reset, sign-out or another learner taking over (the account keeps its copy).
    func resetLearnerProfiles() {
        learnerProfileStoreHandle?.reset()
        if learnerProfileStoreHandle == nil { learnerProfileDefaults?.removeObject(forKey: LearnerProfileStore.defaultsKey) }
    }
}
