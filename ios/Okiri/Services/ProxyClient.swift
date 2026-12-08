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

nonisolated enum ProxyClient {
    /// True when the build has a Supabase project to call. It replaces the old
    /// "is there an API key" check: a signed-out learner is `.noKey`-like too, but
    /// that is only known per request (`authorized`).
    static var isAvailable: Bool {
        let url = Config.EXPO_PUBLIC_SUPABASE_URL.trimmingCharacters(in: .whitespacesAndNewlines)
        let key = Config.EXPO_PUBLIC_SUPABASE_ANON_KEY.trimmingCharacters(in: .whitespacesAndNewlines)
        return !url.isEmpty && !key.isEmpty && URL(string: url)?.host != nil
    }

    /// `<project>/functions/v1/<name>` with optional query items. Without a project URL the
    /// address is built on a placeholder host, so URL builders stay pure (and testable);
    /// nothing is ever sent there: every caller checks `isAvailable` and `authorized` needs a session.
    static func functionURL(_ name: String, query: [URLQueryItem] = []) -> URL? {
        let raw = Config.EXPO_PUBLIC_SUPABASE_URL.trimmingCharacters(in: .whitespacesAndNewlines)
        let base = raw.isEmpty ? Tuning.proxyUnconfiguredBase : raw
        let trimmed = base.hasSuffix("/") ? String(base.dropLast()) : base
        guard var components = URLComponents(string: "\(trimmed)/\(Tuning.proxyFunctionsPath)/\(name)") else { return nil }
        if !query.isEmpty { components.queryItems = query }
        return components.url
    }

    /// The request with the signed-in learner's session token (and the public
    /// project key the gateway expects) attached, or nil when nobody is signed in.
    static func authorized(_ request: URLRequest) async -> URLRequest? {
        guard let token = await SupabaseManager.accessToken() else { return nil }
        // AS-2 (App Store 5.1.2(i)): nothing the learner wrote or said leaves before they allow the AI services.
        guard await AIConsentGate.admit(request, token: token) else { return nil }
        var signed = request
        signed.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        signed.setValue(Config.EXPO_PUBLIC_SUPABASE_ANON_KEY.trimmingCharacters(in: .whitespacesAndNewlines), forHTTPHeaderField: "apikey")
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
    /// `learnerContent` (AS-2) marks a call that carries the learner's own words (a guarded call always
    /// does): it needs the AI consent, on the device (`AIConsentGate`) and on the server.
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
