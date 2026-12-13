//
//  ProxyClient.swift
//  Okiri
//
//  The one door to every third-party service the app uses (chat model, voice,
//  speech recognition, YouTube, news, transcripts). No third-party key ships in
//  the app: each call goes to a Supabase Edge Function that holds the key, checks
//  the signed-in user's session token, rate-limits per user and allow-lists what
//  may be asked (backend/supabase/functions/*-proxy, docs/backend-key-proxies.md).
//
//  This type builds and authorises the requests; the services keep their own
//  parsing, caching and error handling. View-free and Foundation-only.
//

import Foundation

/// Project URL and public anonymous client key. Protected routes still require a user JWT.
nonisolated enum OkiriBackend {
    static let productionURL = "https://ubclvjqvddglcsvgxlaz.supabase.co"
    static let productionKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InViY2x2anF2ZGRnbGNzdmd4bGF6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMwODIwMjUsImV4cCI6MjA4ODY1ODAyNX0.cTrafAYEUjXNPo_xwRXZr1Kj0IudkIaLQE4et6VVVc4"

    static func resolve(url: String, key: String) -> (url: String, key: String) {
        let url = url.trimmingCharacters(in: .whitespacesAndNewlines)
        let key = key.trimmingCharacters(in: .whitespacesAndNewlines)
        if url.isEmpty && key.isEmpty { return (productionURL, productionKey) }
        if url == productionURL && key.isEmpty { return (url, productionKey) }
        return (url, key)
    }

    private static let settings = resolve(url: Config.allValues["EXPO_PUBLIC_SUPABASE_URL"] ?? "",
                                          key: Config.allValues["EXPO_PUBLIC_SUPABASE_ANON_KEY"] ?? "")
    static var url: String { settings.url }
    static var key: String { settings.key }
}

nonisolated enum ProxyClient {
    /// True when the build has a Supabase project to call. It replaces the old
    /// "is there an API key" check: a signed-out learner is `.noKey`-like too, but
    /// that is only known per request (`authorized`).
    static var isAvailable: Bool {
        let url = OkiriBackend.url.trimmingCharacters(in: .whitespacesAndNewlines)
        let key = OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines)
        return !url.isEmpty && !key.isEmpty && URL(string: url)?.host != nil
    }

    /// `<project>/functions/v1/<name>` with optional query items. Without a project URL the
    /// address is built on a placeholder host, so URL builders stay pure (and testable);
    /// nothing is ever sent there: every caller checks `isAvailable` and `authorized` needs a session.
    static func functionURL(_ name: String, query: [URLQueryItem] = []) -> URL? {
        let raw = OkiriBackend.url.trimmingCharacters(in: .whitespacesAndNewlines)
        let base = raw.isEmpty ? Tuning.proxyUnconfiguredBase : raw
        let trimmed = base.hasSuffix("/") ? String(base.dropLast()) : base
        guard var components = URLComponents(string: "\(trimmed)/\(Tuning.proxyFunctionsPath)/\(name)") else { return nil }
        if !query.isEmpty { components.queryItems = query }
        return components.url
    }

    /// The request with the signed-in learner's session token (and the public
    /// project key the gateway expects) attached, or nil when nobody is signed in.
    static func authorized(_ request: URLRequest, expectedUserID: String? = nil, store: PrivacyStore = .shared,
                           accessToken: () async -> String? = { await SupabaseManager.accessToken() }) async -> URLRequest? {
        let initial = AIConsentPolicy.needsConsent(request) ? store.consents : nil
        guard var token = await accessToken() else { return nil }
        if let expectedUserID, AIConsentPolicy.userId(fromAccessToken: token) != expectedUserID.lowercased() { return nil }
        if let initial {
            // Neither the access-token read nor the server grant may transfer a pending request
            // to another account or carry it across a withdrawal and a fresh grant.
            let current = store.consents
            guard current.aiConsent == initial.aiConsent, current.aiConsentOwner == initial.aiConsentOwner,
                  await AIConsentGate.admit(request, token: token, store: store),
                  let latest = await accessToken(), !Task.isCancelled else { return nil }
            let final = store.consents
            guard final.aiConsent == initial.aiConsent, final.aiConsentOwner == initial.aiConsentOwner,
                  AIConsentGate.decide(request, token: latest, consents: final) == .allow else { return nil }
            token = latest
        }
        var signed = request
        signed.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        signed.setValue(OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines), forHTTPHeaderField: "apikey")
        return signed
    }

    /// A signed GET to a proxy function.
    static func get(_ name: String, query: [URLQueryItem], timeout: TimeInterval) async -> URLRequest? {
        guard let url = functionURL(name, query: query) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = timeout
        return await authorized(request)
    }

    /// A signed JSON POST to a proxy function.
    static func post(_ name: String, json: [String: Any], accept: String? = nil, timeout: TimeInterval,
                     headers: [String: String] = [:]) async -> URLRequest? {
        guard let url = functionURL(name),
              let body = try? JSONSerialization.data(withJSONObject: json) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = timeout
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if let accept { request.setValue(accept, forHTTPHeaderField: "Accept") }
        for (field, value) in headers { request.setValue(value, forHTTPHeaderField: field) }
        request.httpBody = body
        return await authorized(request)
    }

    /// A chat-completion request (the `llm-proxy` function). The proxy accepts only
    /// allow-listed models; the reply is `{"choices":[{"message":{"content":…}}]}`.
    /// `guard` (wave 3 guardrails) names the surface — "coach" (Kiri) or "inCharacter"
    /// (a scene character) — so the proxy applies the safety section and moderation.
    /// `learnerContent` marks interactive requests that should prompt when permission is missing.
    /// Every chat request requires AI consent, including unmarked background work.
    static func chat(messages: [[String: String]], temperature: Double, timeout: TimeInterval,
                     guard guardValue: String? = nil, learnerContent: Bool = false) async -> URLRequest? {
        await post(Tuning.proxyLLMFunction, json: chatPayload(messages: messages, temperature: temperature, guard: guardValue),
                   timeout: timeout, headers: learnerContentHeaders(guard: guardValue, learnerContent: learnerContent))
    }

    /// The AS-2 marker header for a call with the learner's own words, else none.
    static func learnerContentHeaders(guard guardValue: String?, learnerContent: Bool) -> [String: String] {
        guardValue != nil || learnerContent ? [Tuning.aiConsentLearnerContentHeader: "1"] : [:]
    }

    /// The `llm-proxy` body: the allow-listed model, the messages, the temperature and, when
    /// set, the guard.
    static func chatPayload(messages: [[String: String]], temperature: Double, guard guardValue: String?) -> [String: Any] {
        var payload: [String: Any] = ["model": Tuning.proxyChatModel, "messages": messages, "temperature": temperature]
        if let guardValue { payload["guard"] = guardValue }
        return payload
    }

    /// A `{system, user}` chat request.
    static func chat(system: String, user: String, temperature: Double, timeout: TimeInterval,
                     learnerContent: Bool = false) async -> URLRequest? {
        await chat(messages: [["role": "system", "content": system], ["role": "user", "content": user]],
                   temperature: temperature, timeout: timeout, learnerContent: learnerContent)
    }
}
