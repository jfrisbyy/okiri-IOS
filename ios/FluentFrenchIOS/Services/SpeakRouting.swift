//
//  SpeakRouting.swift
//  FluentFrenchIOS
//
//  Which pipeline runs a speaking activity in a language (pass 3, "voice models and
//  live-call routing", 8 December 2026), and the two speaking modes as a config
//  contract ("two different speaking modes").
//
//  Routing:
//   • Kiri calls and scenarios: ElevenLabs Agents for every language it accepts as a
//     conversation language; otherwise Okiri's own pipeline — live where the speech
//     worker is hosted warm for the language, else record-then-recap (no warm GPU yet
//     for Lingala, Haitian Creole and Igbo: "speaking in those languages is
//     record-then-recap").
//   • The journal always uses the own pipeline, because it needs code-switch
//     detection: streaming with live bridges when the recogniser code-switches between
//     the target and the learner's language; streaming without live bridges when it
//     covers only the target (the spans are found after the session); otherwise the
//     worker, live or batch.
//   • Anything else is `unavailable`: the feature is simply off for that language.
//
//  The table is the SERVER's (`CONFIG.speak.routing`, served by `speak-route`), so
//  routing changes without a release; the phone holds no language list. Offline,
//  the empty table routes everything to `unavailable` (live speech needs the network
//  anyway). The fixture `speak/routing_v1.json` pins both sides to the same answers.
//  Pure.
//

import Foundation

// MARK: - Routing

/// The routing table, as `speak-route` serves it.
nonisolated struct SpeakRoutingTable: Codable, Hashable, Sendable {
    let version: Int
    /// Languages ElevenLabs Agents accepts as a conversation language.
    let agentLanguages: [String]
    /// Languages the streaming recogniser code-switches between (both of a pair must be in it for live bridges).
    let codeSwitchStreamingLanguages: [String]
    /// Languages the speech worker serves live (a warm GPU). Empty until hosting is decided.
    let workerLiveLanguages: [String]
    /// Languages the speech worker serves in batch (record, then recap).
    let workerBatchLanguages: [String]

    /// No table (offline, not fetched yet): nothing is routed.
    static let empty = SpeakRoutingTable(version: 0, agentLanguages: [], codeSwitchStreamingLanguages: [],
                                         workerLiveLanguages: [], workerBatchLanguages: [])
}

/// What recognises the learner on a route.
nonisolated enum SpeakRecogniser: String, Codable, Hashable, Sendable {
    /// ElevenLabs Agents' own recognition (its post-call transcript feeds the analysis).
    case agent
    /// A streaming provider from the phone (code-switching where the pair allows).
    case providerStreaming
    /// The speech worker, chunked live.
    case workerLive
    /// The speech worker's batch captioning on the recording.
    case workerBatch
    case none
}

nonisolated struct SpeakRouteDecision: Hashable, Sendable {
    let route: SpeakRoute
    let recogniser: SpeakRecogniser
    /// The quiet bridge can appear while the learner speaks.
    let liveBridges: Bool

    static let unavailable = SpeakRouteDecision(route: .unavailable, recogniser: .none, liveBridges: false)
}

nonisolated enum SpeakRouting {
    static func resolve(language rawLanguage: String, nativeLanguage rawNative: String, activity: SpeakActivity,
                        table: SpeakRoutingTable) -> SpeakRouteDecision {
        let language = normalised(rawLanguage)
        let native = normalised(rawNative)
        let has = { (list: [String], code: String) in list.contains { normalised($0) == code } }
        switch activity {
        case .kiriCall, .scenario:
            if has(table.agentLanguages, language) {
                return SpeakRouteDecision(route: .elevenLabsAgent, recogniser: .agent, liveBridges: false)
            }
            if has(table.workerLiveLanguages, language) {
                return SpeakRouteDecision(route: .ownPipelineLive, recogniser: .workerLive, liveBridges: false)
            }
            if has(table.workerBatchLanguages, language) {
                return SpeakRouteDecision(route: .recordThenRecap, recogniser: .workerBatch, liveBridges: false)
            }
            return .unavailable
        case .journal:
            let streams = has(table.codeSwitchStreamingLanguages, language)
            if streams && has(table.codeSwitchStreamingLanguages, native) {
                return SpeakRouteDecision(route: .ownPipelineLive, recogniser: .providerStreaming, liveBridges: true)
            }
            if has(table.workerLiveLanguages, language) {
                return SpeakRouteDecision(route: .ownPipelineLive, recogniser: .workerLive, liveBridges: true)
            }
            if has(table.workerBatchLanguages, language) {
                return SpeakRouteDecision(route: .recordThenRecap, recogniser: .workerBatch, liveBridges: false)
            }
            if streams {
                return SpeakRouteDecision(route: .ownPipelineLive, recogniser: .providerStreaming, liveBridges: false)
            }
            return .unavailable
        }
    }

    private static func normalised(_ code: String) -> String {
        let base = code.trimmingCharacters(in: .whitespaces).lowercased()
        return String(base.split(whereSeparator: { $0 == "-" || $0 == "_" }).first ?? Substring(base))
    }
}

// MARK: - The two speaking modes (a config contract)

/// Kiri conversation (a friend who coaches) or a scenario mission (in character).
nonisolated enum SpeakCallMode: String, Codable, CaseIterable, Hashable, Sendable {
    case coach
    case inCharacter
}

/// How the live partner nudges while the learner speaks.
nonisolated enum SpeakLiveNudges: String, Codable, Hashable, Sendable {
    /// Never: the character behaves like the real person and does not teach.
    case never
    /// Only when the learner is clearly way off ("Tu veux dire… ?"); small slips pass.
    case wayOffOnly
}

/// What the partner does when the learner uses their own language or asks "how do I say…".
nonisolated enum SpeakOwnLanguageResponse: String, Codable, Hashable, Sendable {
    /// Helps inside the target language: gives the words, rephrases simply, a short example, then carries on.
    case helpInTarget
    /// Reacts as the real person would (does not understand, asks again); never teaches.
    case reactAsRealPerson
}

/// The standard AI-app guardrails for Kiri and the scenes (pass 3, 8 December 2026, night).
nonisolated enum SpeakGuardrail: String, Codable, CaseIterable, Hashable, Sendable {
    case refuseHarmful, crisisSupport, noSexualContent, noRomanticRoleplay, ageAppropriate
}

/// The rules of one mode: what Okiri's LLM endpoint (Kiri's brain behind ElevenLabs
/// Agents, or the own pipeline) is told.
nonisolated struct SpeakCallModeRules: Codable, Hashable, Sendable {
    let persona: String
    let targetLanguageOnly: Bool
    let usesLanguageRamp: Bool
    let liveNudges: SpeakLiveNudges
    let helpsWhenAsked: Bool
    let onOwnLanguage: SpeakOwnLanguageResponse
    /// No corrections during any call; they all come in the recap.
    let correctionsDuringCall: Bool
    /// A mission is judged on whether the learner got it done.
    let judgedOnGoal: Bool
    let unlocksByLevel: Bool
    /// Every call gets the full analysis and recap afterwards.
    let analysisAfter: Bool
    let guardrails: [SpeakGuardrail]

    /// Kiri: coaches, nudges only when way off, helps when asked, ramps from the learner's own language.
    static let coach = SpeakCallModeRules(
        persona: "kiri", targetLanguageOnly: false, usesLanguageRamp: true, liveNudges: .wayOffOnly,
        helpsWhenAsked: true, onOwnLanguage: .helpInTarget, correctionsDuringCall: false,
        judgedOnGoal: false, unlocksByLevel: false, analysisAfter: true, guardrails: SpeakGuardrail.allCases)

    /// A scenario character: target language only, behaves like the real person, never teaches.
    static let inCharacter = SpeakCallModeRules(
        persona: "scenarioCharacter", targetLanguageOnly: true, usesLanguageRamp: false, liveNudges: .never,
        helpsWhenAsked: false, onOwnLanguage: .reactAsRealPerson, correctionsDuringCall: false,
        judgedOnGoal: true, unlocksByLevel: true, analysisAfter: true, guardrails: SpeakGuardrail.allCases)

    static func rules(for mode: SpeakCallMode) -> SpeakCallModeRules {
        switch mode {
        case .coach: return .coach
        case .inCharacter: return .inCharacter
        }
    }
}

/// A scenario mission: an authored goal (by id; its lines are content) and the level it unlocks at.
nonisolated struct SpeakMission: Codable, Hashable, Sendable {
    let scenarioId: String
    let goalId: String
    let unlockLevel: CEFRLevel

    /// Scenarios unlock by level: at the learner's level or below.
    func isUnlocked(for level: CEFRLevel?) -> Bool {
        guard let level, let learner = CEFRLevel.allCases.firstIndex(of: level),
              let needed = CEFRLevel.allCases.firstIndex(of: unlockLevel) else { return false }
        return learner >= needed
    }
}

/// Everything a call starts with: the mode's rules, the route, the language mix
/// (coach only) and the mission (in character only).
nonisolated struct SpeakCallConfig: Codable, Hashable, Sendable {
    var v: Int = SpeakSession.contractVersion
    let mode: SpeakCallMode
    let language: String
    let nativeLanguage: String
    let level: CEFRLevel?
    let route: SpeakRoute
    let rules: SpeakCallModeRules
    let languageMix: KiriLanguageMix?
    let mission: SpeakMission?

    /// Nil when the call cannot happen: no route, or a mission still locked at this level.
    static func make(mode: SpeakCallMode, language: String, nativeLanguage: String, level: CEFRLevel?,
                     table: SpeakRoutingTable, ramp: KiriRampInput?, previousStage: KiriRampStage?,
                     mission: SpeakMission?) -> SpeakCallConfig? {
        let activity: SpeakActivity = mode == .coach ? .kiriCall : .scenario
        let decision = SpeakRouting.resolve(language: language, nativeLanguage: nativeLanguage, activity: activity, table: table)
        guard decision.route != .unavailable else { return nil }
        let rules = SpeakCallModeRules.rules(for: mode)
        if mode == .inCharacter {
            guard let mission, mission.isUnlocked(for: level) else { return nil }
        }
        let mix = rules.usesLanguageRamp
            ? KiriLanguageRamp.mix(ramp ?? KiriRampInput(level: level), previous: previousStage)
            : nil
        return SpeakCallConfig(mode: mode, language: language, nativeLanguage: nativeLanguage, level: level,
                               route: decision.route, rules: rules, languageMix: mix,
                               mission: mode == .inCharacter ? mission : nil)
    }
}
