//
//  AIReport.swift
//  Okiri
//
//  "Report this reply" on a Kiri or scene reply (docs/app-store-submission-kit.md §10.2, package AS-2).
//  The report carries a reason and a SHA-256 of the reply; the reply's text only when the learner ticks
//  "Include the message". Sent to the `ai-report` function (table `ai_reports`), reviewed in the
//  beta-ops triage, never shown to anyone else, and deleted with the account. View-free.
//

import Foundation
import CryptoKit

nonisolated enum AIReportReason: String, CaseIterable, Identifiable, Sendable {
    case unsafe, inappropriate, wrong, offensive, other
    var id: String { rawValue }

    var label: String {
        switch self {
        case .unsafe: return "Harmful or unsafe"
        case .inappropriate: return "Inappropriate or sexual"
        case .wrong: return "Wrong or misleading"
        case .offensive: return "Offensive or hateful"
        case .other: return "Something else"
        }
    }
}

/// Where the reply came from (the server's `surface`).
nonisolated enum AIReportSurface: String, Sendable {
    case coach, inCharacter, journal, lesson, other
}

nonisolated struct AIReport: Equatable, Sendable {
    let language: String
    let surface: AIReportSurface
    let reason: AIReportReason
    let reply: String
    let includeMessage: Bool

    /// Lowercase hex SHA-256 of the reply text.
    static func hash(_ text: String) -> String {
        SHA256.hash(data: Data(text.utf8)).map { String(format: "%02x", $0) }.joined()
    }

    /// The request body. The text travels only when the learner chose to include it.
    func body(appVersion: String? = Telemetry.bundleVersion) -> [String: Any] {
        var body: [String: Any] = [
            "v": 1, "language": language, "surface": surface.rawValue, "reason": reason.rawValue,
            "messageHash": Self.hash(reply),
        ]
        if includeMessage {
            let trimmed = reply.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty { body["message"] = String(trimmed.prefix(Tuning.aiReportMaxMessageChars)) }
        }
        if let appVersion { body["appVersion"] = appVersion }
        return body
    }
}

nonisolated enum AIReportCopy {
    static let menuItem = "Report this reply"
    static let title = "Report this reply"
    static let prompt = "What's wrong with it?"
    static let includeMessage = "Include the message"
    static let includeFooter = "Without it, we only receive the reason and a fingerprint of the reply, not its words."
    static let send = "Send report"
    static let sent = "Thanks. We'll look at it."
    static let failed = "Couldn't send the report. Try again later."
}

nonisolated enum AIReportClient {
    /// Sends the report; true when the server took it.
    static func send(_ report: AIReport) async -> Bool {
        guard ProxyClient.isAvailable,
              let request = await ProxyClient.post(Tuning.aiReportFunction, json: report.body(), timeout: Tuning.aiReportTimeout) else {
            return false
        }
        do {
            let (_, response) = try await URLSession.shared.data(for: request)
            return (response as? HTTPURLResponse)?.statusCode == 201
        } catch {
            return false
        }
    }
}
