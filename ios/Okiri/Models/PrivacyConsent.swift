//
//  PrivacyConsent.swift
//  Okiri
//
//  The learner's privacy choices on this device (docs/app-store-submission-kit.md §4.6, §7 Y2):
//  - the third-party AI consent (App Store 5.1.2(i)): nothing the learner writes or says reaches
//    OpenRouter or ElevenLabs before they allow it. `AIConsentGate` enforces it at the one door to
//    those services (`ProxyClient.authorized`), and the server's key proxies check it too (403
//    consent_required) once it is recorded there by the `consent` function;
//  - the audio-training opt-in (18+, off by default; not offered yet, `Tuning.aiTrainingConsentOffered`);
//  - the version of the Terms and Privacy Policy the learner accepted on the first screen
//    (YouTube Developer Policies III.A.2: agree to a privacy policy before access).
//
//  Why a store of its own rather than fields on `UserPreferences`: `AppStore.preferences` is nil until
//  the onboarding asks for practice preferences, and setting it early would skip that ask. Consent is
//  also per person, not per learning record: the server's `user_consents` row is the record that
//  follows an account across devices, and this device copy is cleared when the account on the
//  device changes (`clearPersonal`) or is deleted (`clearAll`).
//
//  View-free and Foundation-only, except `AIConsentCenter`, the observable flag the root view
//  presents the consent sheet from.
//

import Foundation
import Observation

/// One consent: which version of the text the learner agreed to, and when.
nonisolated struct ConsentRecord: Codable, Hashable, Sendable {
    var version: Int
    var grantedAt: Date
}

/// Everything privacy-related this device keeps.
nonisolated struct PrivacyConsents: Codable, Hashable, Sendable {
    var aiConsent: ConsentRecord? = nil
    var trainingConsent: ConsentRecord? = nil
    /// The Terms / Privacy Policy version accepted on the first screen (`Tuning.legalTermsVersion`).
    var legalAcceptedVersion: Int? = nil
    /// The account the server has recorded the current AI consent for (nil: not recorded yet).
    var aiConsentRecordedFor: String? = nil
    /// A withdrawal the server has not been told about yet.
    var pendingAIWithdrawal: Bool = false

    /// The current consent text was agreed to.
    var hasCurrentAIConsent: Bool { (aiConsent?.version ?? 0) >= Tuning.aiConsentVersion }
    /// The current Terms and Privacy Policy were accepted.
    var hasAcceptedCurrentLegal: Bool { (legalAcceptedVersion ?? 0) >= Tuning.legalTermsVersion }
}

/// The device's privacy choices, persisted in the standard defaults. Thread-safe: `ProxyClient`
/// reads it off the main actor.
nonisolated final class PrivacyStore: @unchecked Sendable {
    static let shared = PrivacyStore(defaults: .standard)
    static let defaultsKey = "okiri.privacy.v1"

    private let lock = NSLock()
    private let defaults: UserDefaults?
    private var value: PrivacyConsents

    init(defaults: UserDefaults?) {
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.defaultsKey),
           let saved = try? JSONDecoder().decode(PrivacyConsents.self, from: data) {
            value = saved
        } else {
            value = PrivacyConsents()
        }
    }

    var consents: PrivacyConsents {
        lock.lock(); defer { lock.unlock() }
        return value
    }

    /// Applies a change and persists it.
    func update(_ change: (inout PrivacyConsents) -> Void) {
        lock.lock()
        change(&value)
        let snapshot = value
        lock.unlock()
        if let data = try? JSONEncoder().encode(snapshot) { defaults?.set(data, forKey: Self.defaultsKey) }
    }

    /// The learner allowed the AI services (the sheet's "Allow and continue").
    func grantAI(now: Date = Date()) {
        update {
            $0.aiConsent = ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: now)
            $0.pendingAIWithdrawal = false
            $0.aiConsentRecordedFor = nil   // the server learns of this grant on the next AI call
        }
    }

    /// The learner turned the AI services off (Settings → Privacy).
    func withdrawAI() {
        update {
            let wasRecorded = $0.aiConsentRecordedFor != nil
            $0.aiConsent = nil
            $0.aiConsentRecordedFor = nil
            $0.pendingAIWithdrawal = $0.pendingAIWithdrawal || wasRecorded
        }
    }

    /// The first screen's "continue" (the footer names the Terms and Privacy Policy).
    func acceptLegal(version: Int = Tuning.legalTermsVersion) {
        update { $0.legalAcceptedVersion = max($0.legalAcceptedVersion ?? 0, version) }
    }

    /// Another person may use the device next (an explicit sign-out, or another account signing in):
    /// their consents are theirs to give. The accepted Terms version stays (it belongs to the install).
    func clearPersonal() {
        update {
            $0.aiConsent = nil
            $0.trainingConsent = nil
            $0.aiConsentRecordedFor = nil
            $0.pendingAIWithdrawal = false
        }
    }

    /// The account or the guest's data was deleted: nothing is kept.
    func clearAll() {
        update { $0 = PrivacyConsents() }
    }
}

/// Which calls need the AI consent: the same rule as the server's `aiConsentGate`
/// (`_shared/ai_consent.ts`). A call carrying the learner's own words (a guarded Kiri or scene call,
/// or any call marked with `Tuning.aiConsentLearnerContentHeader`) to the chat model, and every
/// speech-to-text upload. Translating a caption or tagging a clip sends no learner data.
nonisolated enum AIConsentPolicy {
    static func needsConsent(function: String, carriesLearnerContent: Bool) -> Bool {
        if function == Tuning.proxySTTFunction { return true }
        if function == SpeakAnalysisClient.function || function == Tuning.speakAssistFunction { return true }
        return function == Tuning.proxyLLMFunction && carriesLearnerContent
    }

    static func needsConsent(_ request: URLRequest) -> Bool {
        let function = request.url?.lastPathComponent ?? ""
        let marked = request.value(forHTTPHeaderField: Tuning.aiConsentLearnerContentHeader) == "1"
        return needsConsent(function: function, carriesLearnerContent: marked)
    }

    /// The `sub` claim of a Supabase access token (the user id), without verifying it: the device only
    /// uses it to remember which account the server recorded the consent for.
    static func userId(fromAccessToken token: String) -> String? {
        let parts = token.split(separator: ".")
        guard parts.count == 3 else { return nil }
        var payload = String(parts[1]).replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        while payload.count % 4 != 0 { payload += "=" }
        guard let data = Data(base64Encoded: payload),
              let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
              let sub = json["sub"] as? String, !sub.isEmpty else { return nil }
        return sub.lowercased()
    }
}

/// The `consent` function's request bodies.
nonisolated enum AIConsentWire {
    static func grant(version: Int = Tuning.aiConsentVersion) -> [String: Any] {
        ["v": 1, "action": "grant", "kind": "third_party_ai", "version": version]
    }

    static func withdraw() -> [String: Any] {
        ["v": 1, "action": "withdraw", "kind": "third_party_ai"]
    }
}

/// The gate `ProxyClient.authorized` runs before signing a request.
nonisolated enum AIConsentGate {
    enum Decision: Equatable, Sendable {
        /// Not an AI call with learner data, or consent is in place.
        case allow
        /// Consent is in place, but the server has not recorded it for this account yet: record, then send.
        case recordThenAllow(userId: String)
        /// No consent: nothing is sent; the app asks.
        case refuse
    }

    static func decide(_ request: URLRequest, token: String, consents: PrivacyConsents) -> Decision {
        guard AIConsentPolicy.needsConsent(request) else { return .allow }
        guard consents.hasCurrentAIConsent else { return .refuse }
        if let uid = AIConsentPolicy.userId(fromAccessToken: token), consents.aiConsentRecordedFor != uid {
            return .recordThenAllow(userId: uid)
        }
        return .allow
    }

    /// Runs the decision. `record` posts the grant to the server with this token; a failure (offline)
    /// still lets the call through: the device holds the learner's consent, and the server refuses with
    /// 403 only if it really has none, after which the next call records it again.
    static func admit(_ request: URLRequest, token: String, store: PrivacyStore = .shared,
                      record: (String) async -> Bool = { await AIConsentSync.send(AIConsentWire.grant(), token: $0) },
                      ask: () async -> Void = { @MainActor in AIConsentCenter.shared.consentNeeded() }) async -> Bool {
        switch decide(request, token: token, consents: store.consents) {
        case .allow:
            return true
        case .refuse:
            await ask()
            return false
        case .recordThenAllow(let uid):
            if await record(token) {
                store.update { $0.aiConsentRecordedFor = uid }
            }
            return true
        }
    }
}

/// Talks to the `consent` function with a token the caller already holds (so it never passes back
/// through `ProxyClient.authorized`).
nonisolated enum AIConsentSync {
    static func request(_ body: [String: Any], token: String) -> URLRequest? {
        guard let url = ProxyClient.functionURL(Tuning.aiConsentFunction),
              let data = try? JSONSerialization.data(withJSONObject: body) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = Tuning.aiConsentTimeout
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue(OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines), forHTTPHeaderField: "apikey")
        request.httpBody = data
        return request
    }

    /// True when the server answered 200.
    static func send(_ body: [String: Any], token: String) async -> Bool {
        guard ProxyClient.isAvailable, let request = request(body, token: token) else { return false }
        do {
            let (_, response) = try await URLSession.shared.data(for: request)
            return (response as? HTTPURLResponse)?.statusCode == 200
        } catch {
            return false
        }
    }

    /// Tells the server about a withdrawal made while it could not be reached. Called when Settings →
    /// Privacy opens and right after the toggle.
    static func flushPendingWithdrawal(store: PrivacyStore = .shared) async {
        guard store.consents.pendingAIWithdrawal, let token = await SupabaseManager.accessToken() else { return }
        if await send(AIConsentWire.withdraw(), token: token) {
            store.update { $0.pendingAIWithdrawal = false }
        }
    }
}

/// The root view presents the consent sheet while `isAsking` is true (`AIConsentSheet`).
@MainActor
@Observable
final class AIConsentCenter {
    static let shared = AIConsentCenter()

    /// The sheet is up.
    var isAsking = false
    /// Bumped on every grant, so a surface that was refused can offer to try again.
    private(set) var grants = 0

    /// An AI call was refused for want of consent: ask (once; a second refusal while asking is the same ask).
    func consentNeeded() {
        isAsking = true
    }

    /// "Allow and continue".
    func allow(store: PrivacyStore = .shared, now: Date = Date()) {
        store.grantAI(now: now)
        grants += 1
        isAsking = false
    }

    /// "Not now": nothing is sent; the next AI action asks again.
    func notNow() {
        isAsking = false
    }
}
