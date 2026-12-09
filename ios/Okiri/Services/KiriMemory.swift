//
//  KiriMemory.swift
//  Okiri
//
//  FE-17: the Kiri memory interface (build plan §2.11; owner decision 9 recommended
//  "facts only"). Kiri's memory is a small, learner-visible, deletable set of facts
//  (`KiriFact`, kept per target language in `LearnerProfile`, synced with the account).
//   • Writing: `KiriMemory.remember` takes a proposal (from Kiri's conversation once Kiri
//     is built, from the learner in "Kiri's memory", or from a journal), validates it
//     (tree nodes only, a label within `kiriFactLabelMaxChars`, a life of 1…
//     `kiriFactMaxDays` days) and keeps at most `kiriMemoryMaxFacts` (the soonest to
//     expire goes first). A journal fact needs the learner's opt-in (pass 3, 8 December:
//     "Kiri remembers journals only if the learner opts in").
//   • Reading for the engine: `ProfilePriors` reads ids, weights and dates only, on the
//     device, whatever the consent (nothing leaves the phone that way).
//   • Reading for Kiri's own words: `KiriMemory.promptContext` gives the labels Kiri may
//     put in its prompt, only when the learner lets Kiri use its memory AND has given the
//     third-party AI consent (App Store 5.1.2(i)). The consent is read through
//     `KiriMemoryConsent`, so this works with the App Store package's `PrivacyStore`
//     (`PrivacyStoreKiriConsent`) or any other source.
//  Pure apart from the consent adapter; view-free.
//

import Foundation

// MARK: - Consent

/// What Kiri may do with its memory, as far as consent goes.
nonisolated protocol KiriMemoryConsent: Sendable {
    /// The learner allowed the third-party AI services (what Kiri's words are made with).
    var allowsAI: Bool { get }
}

/// The App Store package's consent store (`PrivacyStore`): the device's current AI consent.
nonisolated struct PrivacyStoreKiriConsent: KiriMemoryConsent {
    let store: PrivacyStore

    init(store: PrivacyStore = .shared) { self.store = store }

    var allowsAI: Bool { store.consents.hasCurrentAIConsent }
}

/// A fixed answer (tests, previews).
nonisolated struct FixedKiriConsent: KiriMemoryConsent {
    let allowsAI: Bool
}

// MARK: - Proposals

/// A fact someone wants Kiri to remember: topic slugs or node ids, scenario themes or
/// pack ids, and how long it holds.
nonisolated struct KiriFactProposal: Hashable, Sendable {
    var label: String
    var topicIds: [Int] = []
    var topicSlugs: [String] = []
    var scenarioPackIds: [String] = []
    var days: Int = Tuning.kiriFactDefaultDays
    var weight: Double = Tuning.kiriFactDefaultWeight
    var source: KiriFactSource = .kiri
}

/// Why a proposal was not kept.
nonisolated enum KiriMemoryRefusal: String, Hashable, Sendable, Error {
    /// The learner turned Kiri's memory off.
    case memoryOff
    /// A journal fact without the learner's opt-in.
    case journalNotAllowed
    /// No label, or nothing the engine can read (no known node and no scenario).
    case empty
}

/// The facts Kiri may name in its own prompt.
nonisolated struct KiriPromptContext: Hashable, Sendable {
    /// The learner-visible labels of the active facts, newest first.
    let facts: [String]
    /// The learner's goals (English labels).
    let goals: [String]

    var isEmpty: Bool { facts.isEmpty && goals.isEmpty }

    /// A prompt section (English, for the model; never shown, never target-language text).
    var promptSection: String {
        var lines = ["What the learner has told Kiri (use it naturally, never list it back):"]
        if !goals.isEmpty { lines.append("- Learning for: \(goals.joined(separator: ", "))") }
        for fact in facts { lines.append("- \(fact)") }
        return lines.joined(separator: "\n")
    }
}

// MARK: - The interface

nonisolated enum KiriMemory {
    /// Keep `proposal` in `profile`, or say why not. Returns the kept fact.
    @discardableResult
    static func remember(_ proposal: KiriFactProposal, in profile: inout LearnerProfile, settings: KiriMemorySettings,
                         tree: FeedTopicTree, now: Date) -> Result<KiriFact, KiriMemoryRefusal> {
        guard settings.usesMemory else { return .failure(.memoryOff) }
        if proposal.source == .journal && !settings.remembersJournals { return .failure(.journalNotAllowed) }
        let label = cleanLabel(proposal.label)
        var nodes: [Int] = []
        for id in proposal.topicIds + proposal.topicSlugs.compactMap(tree.id(forSlug:))
            where tree.contains(id) && tree.isTaste(id) && !nodes.contains(id) {
            nodes.append(id)
        }
        let scenarios = proposal.scenarioPackIds.map { $0.trimmingCharacters(in: .whitespaces).lowercased() }.filter { !$0.isEmpty }
        guard !label.isEmpty, !nodes.isEmpty || !scenarios.isEmpty else { return .failure(.empty) }
        let days = min(max(1, Tuning.kiriFactMaxDays), max(1, proposal.days))
        let weight = proposal.weight.isFinite ? min(1, max(0, proposal.weight)) : Tuning.kiriFactDefaultWeight
        let fact = KiriFact(label: label, topicIds: nodes, scenarioPackIds: scenarios, weight: weight, createdAt: now,
                            expiresAt: now.addingTimeInterval(Double(days) * 86_400), source: proposal.source, updatedAt: now)
        profile.compact(now: now)
        profile.facts.append(fact)
        let cap = max(1, Tuning.kiriMemoryMaxFacts)
        while profile.facts.count > cap {
            // The soonest to expire goes first (the oldest of equals).
            guard let drop = profile.facts.min(by: { $0.expiry != $1.expiry ? $0.expiry < $1.expiry : $0.createdAt < $1.createdAt })
            else { break }
            profile.forget(factId: drop.id, now: now)
        }
        return .success(fact)
    }

    /// Facts the learner can inspect and forget, including when memory use is paused.
    static func inspectableFacts(_ profile: LearnerProfile, now: Date) -> [KiriFact] {
        profile.activeFacts(at: now).filter { fact in
            profile.forgottenFacts[fact.id].map { $0 < fact.updatedAt } ?? true
        }
    }

    /// What Kiri may say it remembers: nothing unless the learner lets Kiri use its memory and
    /// has given the AI consent.
    static func promptContext(_ profile: LearnerProfile, settings: KiriMemorySettings, consent: KiriMemoryConsent,
                              now: Date) -> KiriPromptContext? {
        guard settings.usesMemory, consent.allowsAI else { return nil }
        let facts = inspectableFacts(profile, now: now)
            .filter { $0.source != .journal || settings.remembersJournals }
            .map(\.label)
            .filter { !$0.isEmpty }
        let goals = LearnerGoal.allCases.filter { profile.goals.contains($0) }.map(\.label)
        let context = KiriPromptContext(facts: facts, goals: goals)
        return context.isEmpty ? nil : context
    }

    /// One line, trimmed, at most `kiriFactLabelMaxChars` characters.
    static func cleanLabel(_ raw: String) -> String {
        let oneLine = raw.components(separatedBy: .newlines).joined(separator: " ")
        let collapsed = oneLine.split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
        return String(collapsed.prefix(max(1, Tuning.kiriFactLabelMaxChars)))
    }
}

// MARK: - Quick facts the learner can tell Kiri (English UI copy)

/// "Tell Kiri" presets in "Kiri's memory": a goal-shaped fact with a duration.
nonisolated enum KiriQuickFact: String, CaseIterable, Hashable, Sendable, Identifiable {
    case trip, exam, newJob, family, studies

    var id: String { rawValue }

    var label: String {
        switch self {
        case .trip: return "I have a trip coming up"
        case .exam: return "I'm preparing for an exam"
        case .newJob: return "I'm starting a new job"
        case .family: return "I'm seeing family soon"
        case .studies: return "I'm starting a course"
        }
    }

    var goal: LearnerGoal {
        switch self {
        case .trip: return .travel
        case .exam: return .exams
        case .newJob: return .work
        case .family: return .family
        case .studies: return .studies
        }
    }

    /// The proposal for a fact lasting `days`.
    func proposal(days: Int) -> KiriFactProposal {
        KiriFactProposal(label: label, topicSlugs: goal.topicSlugs, scenarioPackIds: goal.scenarioThemes, days: days,
                         source: .learner)
    }

    /// How long the learner can say it lasts.
    static let durations: [KiriFactDuration] = [
        KiriFactDuration(label: "2 weeks", days: 14), KiriFactDuration(label: "A month", days: 30),
        KiriFactDuration(label: "3 months", days: 90),
    ]
}

/// One "for how long?" choice (English UI copy).
nonisolated struct KiriFactDuration: Hashable, Sendable, Identifiable {
    let label: String
    let days: Int

    var id: Int { days }
}
