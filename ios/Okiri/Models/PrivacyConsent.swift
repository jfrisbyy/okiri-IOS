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
    /// Pinned before the grant request starts, including while a withdrawal is waiting to be sent.
    /// Older installs only have the server receipt above.
    var aiConsentOwner: String? = nil
    /// A withdrawal the server has not been told about yet.
    var pendingAIWithdrawal: Bool = false

    /// A prior disclosure, an unknown newer one, or an unbound grant never authorizes a request.
    var hasCurrentAIConsent: Bool {
        guard aiConsent?.version == Tuning.aiConsentVersion, !pendingAIWithdrawal,
              let owner = aiConsentOwner, !owner.isEmpty else { return false }
        return aiConsentRecordedFor == nil || aiConsentRecordedFor == owner
    }

    func permitsAI(for accountID: String?) -> Bool {
        hasCurrentAIConsent && aiConsentOwner == accountID?.lowercased()
    }

    func hasPendingWithdrawal(for accountID: String?) -> Bool {
        guard pendingAIWithdrawal, let uid = accountID?.lowercased(), !uid.isEmpty else { return false }
        // Older versions could save a pending flag without a receipt. The token must still match.
        return (aiConsentOwner ?? aiConsentRecordedFor ?? uid) == uid
    }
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
    func update<Result>(_ change: (inout PrivacyConsents) -> Result) -> Result {
        lock.lock(); defer { lock.unlock() }
        let result = change(&value)
        // A delayed earlier write must never restore a grant after a withdrawal.
        if let data = try? JSONEncoder().encode(value) { defaults?.set(data, forKey: Self.defaultsKey) }
        return result
    }

    /// The learner allowed the AI services (the sheet's "Allow AI processing").
    func grantAI(now: Date = Date(), accountID: String) {
        guard !accountID.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        update {
            $0.aiConsent = ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: now)
            $0.aiConsentOwner = accountID.lowercased()
            $0.pendingAIWithdrawal = false
            $0.aiConsentRecordedFor = nil   // the server learns of this grant on the next AI call
        }
    }

    /// The learner turned the AI services off (Settings → Privacy).
    func withdrawAI(for accountID: String? = nil) {
        update {
            let owner = $0.aiConsentOwner ?? $0.aiConsentRecordedFor
            let uid = accountID?.lowercased()
            // A signed-in learner can revoke a grant made on another device. Ignore a late
            // tap from a different session instead of overwriting the current choice.
            if let uid, uid.isEmpty || (owner != nil && uid != owner) { return }
            $0.aiConsentOwner = owner ?? uid
            $0.aiConsent = nil
            $0.aiConsentRecordedFor = nil
            $0.pendingAIWithdrawal = $0.pendingAIWithdrawal || $0.aiConsentOwner != nil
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
            $0.aiConsentOwner = nil
            $0.aiConsentRecordedFor = nil
            $0.pendingAIWithdrawal = false
        }
    }

    /// The account or the guest's data was deleted: nothing is kept.
    func clearAll() {
        update { $0 = PrivacyConsents() }
    }
}

/// All free-form model, synthesis and recognition requests require the same disclosure.
/// Direct reads of public audio, catalogue browsing and the separate web opt-in do not use these routes.
nonisolated enum AIConsentPolicy {
    static func needsConsent(_ request: URLRequest) -> Bool {
        switch request.url?.lastPathComponent {
        case Tuning.proxyLLMFunction, Tuning.proxyTTSFunction, Tuning.proxySTTFunction,
             Tuning.speakTranscribeFunction, SpeakAnalysisClient.function, Tuning.speakAssistFunction:
            return true
        default: return false
        }
    }

    /// The marker determines whether to ask now. Silent enrichment and shared voice misses fall
    /// back locally when permission is absent. Omitting the marker never bypasses enforcement.
    static func shouldPrompt(_ request: URLRequest) -> Bool {
        guard needsConsent(request), let function = request.url?.lastPathComponent else { return false }
        guard function == Tuning.proxyLLMFunction || function == Tuning.proxyTTSFunction else { return true }
        let marker = request.value(forHTTPHeaderField: Tuning.aiConsentLearnerContentHeader)?.trimmingCharacters(in: .whitespacesAndNewlines)
        return marker == "1" || marker == "true"
    }

    /// This is a local identity check. The server authenticates the token before recording a grant.
    /// Anonymous Supabase identities cannot give permission for a later signed-in learner.
    static func userId(fromAccessToken token: String, requireAccount: Bool = false) -> String? {
        let parts = token.split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count == 3, parts.allSatisfy({ !$0.isEmpty }) else { return nil }
        var payload = String(parts[1]).replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        while payload.count % 4 != 0 { payload += "=" }
        guard let data = Data(base64Encoded: payload),
              let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
              let sub = json["sub"] as? String, !sub.isEmpty,
              sub == sub.trimmingCharacters(in: .whitespacesAndNewlines) else { return nil }
        if requireAccount {
            guard json["role"] as? String == "authenticated",
                  json["is_anonymous"] == nil || json["is_anonymous"] as? Bool == false else { return nil }
        }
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

    private struct Receipt: Decodable {
        let v: Int
        let currentVersion: Int
        let consents: [Row]

        struct Row: Decodable {
            let kind: String
            let version: Int
            let grantedAt: String
            let withdrawnAt: String?

            enum CodingKeys: CodingKey { case kind, version, grantedAt, withdrawnAt }
            init(from decoder: Decoder) throws {
                let values = try decoder.container(keyedBy: CodingKeys.self)
                kind = try values.decode(String.self, forKey: .kind)
                version = try values.decode(Int.self, forKey: .version)
                grantedAt = try values.decode(String.self, forKey: .grantedAt)
                // Only an explicit null is a live row. A missing key is an invalid response.
                withdrawnAt = try values.decode(String?.self, forKey: .withdrawnAt)
            }
        }
    }

    /// Rows are keyed by (user, kind, version), so an older grant may coexist with this one.
    static func confirms(_ body: [String: Any], response: Data) -> Bool {
        guard body["kind"] as? String == "third_party_ai",
              let receipt = try? JSONDecoder().decode(Receipt.self, from: response), receipt.v == 1 else { return false }
        let rows = receipt.consents.filter { $0.kind == "third_party_ai" }
        switch body["action"] as? String {
        case "grant":
            let current = rows.filter { $0.version == Tuning.aiConsentVersion }
            guard receipt.currentVersion == Tuning.aiConsentVersion,
                  body["version"] as? Int == Tuning.aiConsentVersion, current.count == 1,
                  let row = current.first else { return false }
            return !row.grantedAt.isEmpty && row.withdrawnAt == nil
        case "withdraw":
            return rows.allSatisfy { $0.withdrawnAt?.isEmpty == false }
        default: return false
        }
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
        guard let uid = AIConsentPolicy.userId(fromAccessToken: token, requireAccount: true),
              consents.permitsAI(for: uid) else { return .refuse }
        return consents.aiConsentRecordedFor == uid ? .allow : .recordThenAllow(userId: uid)
    }

    /// The first call waits for the server receipt. On a failed grant the next call retries it.
    /// Consent can be withdrawn, replaced or cleared while the request is in flight.
    static func admit(_ request: URLRequest, token: String, store: PrivacyStore = .shared,
                      record: (String) async -> Bool = { await AIConsentSync.send(AIConsentWire.grant(), token: $0) },
                      withdraw: (String) async -> Bool = { await AIConsentSync.send(AIConsentWire.withdraw(), token: $0) },
                      ask: (() async -> Void)? = nil) async -> Bool {
        let initial = store.consents
        switch decide(request, token: token, consents: initial) {
        case .allow:
            return true
        case .refuse:
            guard AIConsentPolicy.shouldPrompt(request),
                  let uid = AIConsentPolicy.userId(fromAccessToken: token, requireAccount: true), !Task.isCancelled else { return false }
            if let ask { await ask() }
            else { await AIConsentCenter.shared.consentNeeded(accountID: uid) }
            return false
        case .recordThenAllow(let uid):
            guard !Task.isCancelled else { return false }
            let recorded = await record(token)
            let allowed = store.update { current in
                guard current.aiConsentOwner == uid else { return false }
                guard current.aiConsent == initial.aiConsent else {
                    // A withdrawal sent before a delayed grant may have arrived first.
                    if current.aiConsent == nil { current.pendingAIWithdrawal = true }
                    return false
                }
                guard current.permitsAI(for: uid) else { return false }
                if recorded { current.aiConsentRecordedFor = uid }
                return recorded
            }
            if !allowed { await AIConsentSync.flushPendingWithdrawal(store: store, token: token, withdraw: withdraw) }
            return allowed && !Task.isCancelled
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

    /// A successful HTTP response must also confirm the requested action.
    static func send(_ body: [String: Any], token: String) async -> Bool {
        guard ProxyClient.isAvailable, let request = request(body, token: token) else { return false }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            return (response as? HTTPURLResponse)?.statusCode == 200 && AIConsentWire.confirms(body, response: data)
        } catch {
            return false
        }
    }

    /// Retry on the matching session, including next foreground and before explicit sign-out.
    static func flushPendingWithdrawal(store: PrivacyStore = .shared, accountID: String? = nil) async {
        guard store.consents.pendingAIWithdrawal, let token = await SupabaseManager.accessToken() else { return }
        // Old versions queued only a boolean. Bind it only when the app record and the token agree.
        if let accountID {
            guard AIConsentPolicy.userId(fromAccessToken: token, requireAccount: true) == accountID.lowercased() else { return }
            store.update {
                if $0.hasPendingWithdrawal(for: accountID) && $0.aiConsentOwner == nil { $0.aiConsentOwner = accountID.lowercased() }
            }
        }
        await flushPendingWithdrawal(store: store, token: token) { await send(AIConsentWire.withdraw(), token: $0) }
    }

    static func flushPendingWithdrawal(store: PrivacyStore, token: String, withdraw: (String) async -> Bool) async {
        let pending = store.consents
        guard pending.pendingAIWithdrawal, let uid = AIConsentPolicy.userId(fromAccessToken: token, requireAccount: true),
              pending.aiConsentOwner == uid, await withdraw(token) else { return }
        store.update {
            guard $0.aiConsentOwner == uid else { return }
            $0.pendingAIWithdrawal = false
            // If a new grant raced this response it must be confirmed again before use.
            $0.aiConsentRecordedFor = nil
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
    private var accountID: String?

    /// An AI call was refused for want of consent: ask (once; a second refusal while asking is the same ask).
    func consentNeeded(accountID: String?) {
        guard !isAsking, let accountID, !accountID.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        self.accountID = accountID.lowercased()
        isAsking = true
    }

    /// A sign-out or switch while the sheet was up invalidates the original request.
    func allow(currentAccountID: String?, store: PrivacyStore = .shared, now: Date = Date()) -> Bool {
        guard isAsking, let accountID = self.accountID, currentAccountID?.lowercased() == accountID else { return false }
        store.grantAI(now: now, accountID: accountID)
        self.accountID = nil
        grants += 1
        isAsking = false
        return true
    }

    /// "Not now": nothing is sent; the next AI action asks again.
    func notNow() {
        accountID = nil
        isAsking = false
    }
}
