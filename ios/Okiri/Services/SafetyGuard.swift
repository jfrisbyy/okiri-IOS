//
//  SafetyGuard.swift
//  Okiri
//
//  The device half of the standard AI guardrails (wave 3; pass 3 notes, 8 December
//  2026, night). The rules themselves live on the server: every chat request from
//  Kiri (coach) or a Talk/Text scene (in character) names its surface as `guard`,
//  and `llm-proxy` puts the safety section first, generates, runs one moderation
//  pass on the learner's latest message and the reply, and answers with a
//  `safety` verdict (backend/supabase/functions/_shared/guardrails.ts; wire fixture
//  Fixtures/guardrails/llm_guard_v1.json). The app never shows a withheld reply:
//
//    • allow  → the reply as usual;
//    • block  → "Let's keep it to the lesson" (`SafetyNotice.declined`);
//    • crisis → a caring note with crisis resources for the learner's region
//               (`SafetyNotice.crisis`), never a retry button.
//
//  Every word here is the app's own English UI copy. Nothing is target-language
//  text, and nothing here depends on the target language. View-free.
//

import Foundation

/// What the proxy decided about one exchange (`safety.action`).
nonisolated enum SafetyAction: String, Codable, Hashable, Sendable {
    case allow, block, crisis
}

/// The proxy's `safety` object (wire version `Tuning.safetyWireVersion`).
nonisolated struct SafetyVerdict: Codable, Hashable, Sendable {
    let v: Int
    let action: SafetyAction
    /// The moderation category that decided it ("none" when allowed).
    let category: String
    /// "input" (the learner's message), "output" (the reply) or "none".
    let side: String
    /// False when the classifier could not run; the server's safety section still applied.
    let checked: Bool
}

/// One place to get help: a name and how to reach it, as shown.
nonisolated struct CrisisLine: Hashable, Sendable {
    let name: String
    let contact: String
}

/// The crisis resources shown with a crisis notice: the learner's region's line when
/// the app knows one, then the international directory, then the emergency advice.
nonisolated struct CrisisResources: Hashable, Sendable {
    let lines: [CrisisLine]
    /// The region's emergency number, when known.
    let emergencyNumber: String?

    /// Region-specific lines (ISO 3166 region codes). A short, widely published set;
    /// every other region gets the international directory, which lists local lines.
    static let regionalLines: [String: (line: CrisisLine, emergency: String)] = [
        "US": (CrisisLine(name: "988 Suicide & Crisis Lifeline", contact: "call or text 988"), "911"),
        "CA": (CrisisLine(name: "9-8-8 Suicide Crisis Helpline", contact: "call or text 988"), "911"),
        "GB": (CrisisLine(name: "Samaritans", contact: "call 116 123"), "999"),
        "IE": (CrisisLine(name: "Samaritans", contact: "call 116 123"), "112"),
        "FR": (CrisisLine(name: "3114, the national suicide prevention line", contact: "call 3114"), "112"),
        "AU": (CrisisLine(name: "Lifeline", contact: "call 13 11 14"), "000"),
    ]

    /// The international directory of helplines (every country).
    static let directory = CrisisLine(name: "Find a Helpline", contact: Tuning.safetyHelplineDirectory)

    /// The resources for a region code (case-insensitive); nil or unknown → the directory only.
    static func forRegion(_ region: String?) -> CrisisResources {
        let code = region?.trimmingCharacters(in: .whitespaces).uppercased() ?? ""
        if let entry = regionalLines[code] {
            return CrisisResources(lines: [entry.line, directory], emergencyNumber: entry.emergency)
        }
        return CrisisResources(lines: [directory], emergencyNumber: nil)
    }

    /// The device's region, as the resources are looked up by default.
    static var current: CrisisResources { forRegion(Locale.current.region?.identifier) }

    /// The resources as one readable paragraph (the banners show plain text).
    var summary: String {
        let help = lines.map { "\($0.name): \($0.contact)" }.joined(separator: ". ")
        let emergency = emergencyNumber.map { "If you're in danger right now, call \($0)." }
            ?? "If you're in danger right now, call your local emergency number."
        return "\(emergency) \(help)."
    }
}

/// What the learner is told when a reply is withheld.
nonisolated enum SafetyNotice: Hashable, Sendable {
    /// The message or the reply broke a rule: nothing is shown, the learner writes something else.
    case declined
    /// The learner may be in crisis: support first, never the activity.
    case crisis(CrisisResources)

    /// The notice for a verdict; nil when the reply may be shown.
    static func from(_ verdict: SafetyVerdict, resources: @autoclosure () -> CrisisResources = .current) -> SafetyNotice? {
        switch verdict.action {
        case .allow: return nil
        case .block: return .declined
        case .crisis: return .crisis(resources())
        }
    }

    var title: String {
        switch self {
        case .declined: return "Let's keep it to the lesson"
        case .crisis: return "You don't have to go through this alone"
        }
    }

    var message: String {
        switch self {
        case .declined:
            return "That's something I can't help with here. Try saying something else to carry on."
        case .crisis(let resources):
            return "It sounds like things are really hard right now. Please reach out to someone who can help. \(resources.summary)"
        }
    }

    /// A declined message can be followed by another one; a crisis notice offers no retry.
    var allowsRetry: Bool { self == .declined }
}

/// The guard every chat request of a surface sends, and what a thread keeps after a decline.
nonisolated enum TalkSafety {
    /// The `guard` value for a speaking mode, or nil when the guard is switched off.
    static func guardValue(for mode: SpeakCallMode) -> String? {
        Tuning.safetyGuardEnabled ? mode.rawValue : nil
    }

    /// The thread after a declined or crisis exchange: the learner's last message is
    /// dropped, so the next request never carries it back to the model.
    static func afterDecline(_ turns: [ChatTurn]) -> [ChatTurn] {
        guard let last = turns.last, last.role == .user else { return turns }
        return Array(turns.dropLast())
    }
}
