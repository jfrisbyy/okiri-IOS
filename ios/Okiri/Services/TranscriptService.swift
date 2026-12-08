//
//  TranscriptService.swift
//  Okiri
//
//  Fetches time-coded French transcripts for YouTube videos. FIRST, for every
//  video, the shared captions of the clip pool (the `captions` function): the
//  server stores each pool video's native French captions once and serves them
//  to every learner with the public project key, so a learner who has not
//  signed in still gets captions to tap (docs/captions-for-everyone.md). When
//  that has no lines, a waterfall with TWO independent transport paths runs:
//   1. The caption provider through the `transcript-proxy` function (key on the server;
//      needs a signed-in learner) — fast path.
//   2. The app backend's transcript endpoints — backup path.
//
//  Each stage tries the direct path first, then the backend, and the whole
//  waterfall is retried once if the first pass finds nothing (transient
//  rate-limits used to surface as a false "no transcript"). Every caption
//  reply is checked against the language it was asked for, because both
//  transports fall back to another language on their own (talkmedia-10-1).
//  The chain is:
//   • native French captions
//   • provider auto-translated French captions
//   • English captions → AI translation to French
//
//  The answer is a typed `TranscriptResult`: segments tagged with their
//  language, an honest "no captions", or the reason nothing could be fetched
//  (no key, offline, service error). Each request is bounded by
//  `Tuning.transcriptRequestTimeout` and the caption waterfall by
//  `Tuning.transcriptTotalTimeout` (E26). The third stage returns the English
//  captions as they are; `translateToFrench` then translates them
//  progressively under its OWN budget, so a long English transcript is shown
//  and translated in place rather than timing out into a false failure (EM-1).
//

import Foundation

nonisolated enum TranscriptService {
    private static var base: String {
        let raw = Config.EXPO_PUBLIC_RORK_API_BASE_URL.trimmingCharacters(in: .whitespaces)
        guard !raw.isEmpty else { return "" }
        let trimmed = raw.hasSuffix("/") ? String(raw.dropLast()) : raw
        return "\(trimmed)/api"
    }

    private static var hasBackend: Bool { !base.isEmpty }
    /// The caption provider is reached through the `transcript-proxy` function (its key lives on the server).
    private static var hasProvider: Bool { ProxyClient.isAvailable }
    /// The shared captions need only the project URL and its public key (no sign-in).
    private static var hasSharedCaptions: Bool { sharedCaptionsBase != nil && !publicKey.isEmpty }

    /// True when at least one transport path is configured.
    static var isConfigured: Bool { hasSharedCaptions || hasBackend || hasProvider }

    /// Fetch a transcript for a video: French when any French captions exist,
    /// otherwise the English captions tagged `.english` for `translateToFrench`.
    /// The full waterfall runs for every video, so a mistagged one still
    /// resolves. Retries the whole chain once when the first pass found nothing.
    static func fetch(videoId: String) async -> TranscriptResult {
        guard isConfigured else { return .unavailable(.noKey) }
        let bounded = await Deadline.run(seconds: Tuning.transcriptTotalTimeout) {
            await runWithRetry(videoId: videoId)
        }
        return bounded ?? .unavailable(.serviceError)
    }

    private static func runWithRetry(videoId: String) async -> TranscriptResult {
        let first = await runWaterfall(videoId: videoId)
        if case .segments = first { return first }
        // One graceful retry — transient provider hiccups are the usual cause
        // of a false "no transcript", so don't give up on the first miss.
        try? await Task.sleep(nanoseconds: UInt64(max(0, Tuning.transcriptRetryDelay) * 1_000_000_000))
        let second = await runWaterfall(videoId: videoId)
        if case .segments = second { return second }
        // Prefer the more specific answer: a transport failure over "no captions".
        if case .unavailable = second { return second }
        return first
    }

    // MARK: - Waterfall

    /// Runs the chain. Tracks whether ANY transport actually answered: when every
    /// path failed to answer the result is a failure, not "no captions".
    private static func runWaterfall(videoId: String) async -> TranscriptResult {
        var tracker = Tracker()

        // 0) The pool's shared native French captions: one public request, no sign-in.
        if hasSharedCaptions {
            switch await sharedCaptions(videoId: videoId, lang: "fr") {
            case .lines(let lines):
                return .segments(lines, language: .french, origin: .nativeFrench)
            case .noNativeCaptions:
                // The server asked the provider for this pool video: no native French.
                // The chain below may still find translated or English captions.
                tracker.answered = true
            case .notServed(let failure):
                // Not a pool video (nil), or a limit or outage: the chain below decides.
                if let failure { _ = tracker.note(.failure(failure)) }
            }
        }

        // 1) Native French captions.
        let native = await nativeFrench(videoId: videoId, tracker: &tracker)
        if !native.isEmpty { return .segments(native, language: .french, origin: .nativeFrench) }

        // 2) Provider auto-translated French captions.
        let translated = await autoTranslatedFrench(videoId: videoId, tracker: &tracker)
        if !translated.isEmpty { return .segments(translated, language: .french, origin: .providerTranslated) }

        // 3) English captions, returned as they are: translation runs after the
        //    fetch under its own budget (`translateToFrench`), never inside it.
        let english = await englishCaptions(videoId: videoId, tracker: &tracker)
        if !english.isEmpty {
            let tagged = english.map {
                TranscriptSegment(id: $0.id, text: $0.text, start: $0.start, duration: $0.duration, language: .english)
            }
            return .segments(tagged, language: .english, origin: .translatedFromEnglish)
        }

        if tracker.answered { return .noCaptions }
        return .unavailable(tracker.failure ?? .serviceError)
    }

    /// Remembers whether any transport answered, and the worst failure seen.
    private nonisolated struct Tracker {
        var answered = false
        var failure: MediaServiceFailure? = nil

        mutating func note(_ outcome: Result<[TranscriptSegment], MediaServiceFailure>) -> [TranscriptSegment] {
            switch outcome {
            case .success(let segments):
                answered = true
                return segments
            case .failure(let f):
                // Rank the reasons: offline is the most actionable, a service
                // error next; `.noKey` only means ONE of the two paths is not
                // configured (the caller already checked that at least one is).
                switch (failure, f) {
                case (nil, _), (.noKey?, _): failure = f
                case (.serviceError?, .offline): failure = .offline
                default: break
                }
                return []
            }
        }
    }

    private static func nativeFrench(videoId: String, tracker: inout Tracker) async -> [TranscriptSegment] {
        // Direct provider first.
        if hasProvider {
            switch await providerTranscript(videoId: videoId, lang: "fr") {
            case .success(let direct):
                tracker.answered = true
                if !direct.segments.isEmpty { return direct.segments }
                // Requested French was empty but a French variant may exist.
                if let frVariant = direct.availableLangs.first(where: { $0.lowercased().hasPrefix("fr") }),
                   frVariant.lowercased() != "fr",
                   case .success(let retry) = await providerTranscript(videoId: videoId, lang: frVariant),
                   !retry.segments.isEmpty {
                    return retry.segments
                }
                // The provider answered: there is no French to find on the
                // backup path, which asks the same provider and then falls back
                // to ANY available language (talkmedia-10-1).
                return []
            case .failure(let f):
                _ = tracker.note(.failure(f))
            }
        }
        // Backend backup, used only when the provider could not answer. It does
        // its own availableLangs fallback internally, so its lines count only
        // when its `source` names French (talkmedia-10-1).
        return tracker.note(await backendTranscript(videoId: videoId, lang: "fr"))
    }

    private static func autoTranslatedFrench(videoId: String, tracker: inout Tracker) async -> [TranscriptSegment] {
        if hasProvider {
            let direct = tracker.note(await providerTranslate(videoId: videoId, lang: "fr"))
            if !direct.isEmpty { return direct }
        }
        return tracker.note(await backendTranslate(videoId: videoId))
    }

    private static func englishCaptions(videoId: String, tracker: inout Tracker) async -> [TranscriptSegment] {
        if hasProvider, case .success(let direct) = await providerTranscript(videoId: videoId, lang: "en") {
            tracker.answered = true
            if !direct.segments.isEmpty { return direct.segments }
        }
        return tracker.note(await backendTranscript(videoId: videoId, lang: "en"))
    }

    // MARK: - Shared captions (the `captions` function; public key, no sign-in)

    /// What the shared captions said about one video.
    nonisolated enum SharedCaptionsOutcome: Equatable, Sendable {
        /// The video's native lines in the requested language.
        case lines([TranscriptSegment])
        /// A pool video the provider has no native captions for.
        case noNativeCaptions
        /// Nothing to say: not a pool video (nil), or a limit, outage or unreadable reply.
        case notServed(MediaServiceFailure?)
    }

    private static var publicKey: String {
        Config.EXPO_PUBLIC_SUPABASE_ANON_KEY.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// `<project>/functions/v1`, or nil when the build has no project URL.
    private static var sharedCaptionsBase: String? {
        let raw = Config.EXPO_PUBLIC_SUPABASE_URL.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !raw.isEmpty, URL(string: raw)?.host != nil else { return nil }
        let trimmed = raw.hasSuffix("/") ? String(raw.dropLast()) : raw
        return "\(trimmed)/\(Tuning.proxyFunctionsPath)"
    }

    /// `<base>/captions?videoId=…&lang=…` (built the way ProxyClient builds function URLs).
    static func sharedCaptionsURL(base: String, videoId: String, lang: String) -> URL? {
        let trimmed = base.hasSuffix("/") ? String(base.dropLast()) : base
        guard var components = URLComponents(string: "\(trimmed)/\(Tuning.captionsFunction)") else { return nil }
        components.queryItems = [URLQueryItem(name: "videoId", value: videoId), URLQueryItem(name: "lang", value: lang)]
        return components.url
    }

    /// The public request: the project key in `apikey` (and as the bearer when it is a legacy JWT
    /// anon key; a publishable key goes in `apikey` only). No user session is attached.
    static func sharedCaptionsRequest(base: String, key: String, videoId: String, lang: String) -> URLRequest? {
        guard !key.isEmpty, let url = sharedCaptionsURL(base: base, videoId: videoId, lang: lang) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = Tuning.captionsRequestTimeout
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(key, forHTTPHeaderField: "apikey")
        if key.hasPrefix("eyJ") { request.setValue("Bearer \(key)", forHTTPHeaderField: "Authorization") }
        return request
    }

    private static func sharedCaptions(videoId: String, lang: String) async -> SharedCaptionsOutcome {
        guard let base = sharedCaptionsBase,
              let request = sharedCaptionsRequest(base: base, key: publicKey, videoId: videoId, lang: lang) else {
            return .notServed(.noKey)
        }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return .notServed(.serviceError) }
            return sharedCaptionsOutcome(statusCode: http.statusCode, data: data, requested: lang, videoId: videoId)
        } catch {
            return .notServed(MediaServiceFailure.classify(error))
        }
    }

    /// A `captions` reply read for the requested language. 404 = not a pool video (no failure:
    /// the rest of the chain decides); any other non-2xx = a limit or outage; a 200 whose lines
    /// are in another language, or empty, is "no native captions" (talkmedia-10-1).
    static func sharedCaptionsOutcome(statusCode: Int, data: Data, requested lang: String, videoId: String) -> SharedCaptionsOutcome {
        if statusCode == 404 { return .notServed(nil) }
        if let failure = MediaServiceFailure.classify(statusCode: statusCode) { return .notServed(failure) }
        guard let decoded = try? JSONDecoder().decode(SharedCaptionsResponse.self, from: data) else { return .notServed(.serviceError) }
        let reported = decoded.trackLang ?? decoded.lang
        guard decoded.status == "ok", CaptionLanguage.matches(reported, requested: lang) else { return .noNativeCaptions }
        let lines: [TranscriptSegment] = (decoded.segments ?? []).enumerated().compactMap { idx, seg in
            let text = TranscriptText.cleanHTML(seg.text)
            guard !text.isEmpty else { return nil }
            return TranscriptSegment(id: seg.id ?? "captions-\(videoId)-\(idx)", text: text,
                                     start: max(0, seg.start), duration: max(0, seg.duration))
        }
        return lines.isEmpty ? .noNativeCaptions : .lines(lines)
    }

    // MARK: - Direct provider transport

    private static func providerTranscript(videoId: String, lang: String) async
        -> Result<(segments: [TranscriptSegment], availableLangs: [String]), MediaServiceFailure> {
        let langParam = lang.split(separator: "-").first.map(String.init) ?? lang
        guard let request = await providerRequest(endpoint: "transcript", videoId: videoId, lang: langParam) else {
            return .failure(.noKey)
        }

        switch await providerGET(request) {
        case .failure(let f): return .failure(f)
        case .success(let data):
            guard let reply = providerReply(data, requested: lang, videoId: videoId) else { return .failure(.serviceError) }
            return .success(reply)
        }
    }

    /// A provider transcript reply, read for the language that was requested.
    /// The provider returns its first available track when the requested
    /// language is missing: lines in another language are no lines for this
    /// request (talkmedia-10-1). nil for an unreadable reply.
    static func providerReply(_ data: Data, requested lang: String, videoId: String)
        -> (segments: [TranscriptSegment], availableLangs: [String])? {
        guard let decoded = try? JSONDecoder().decode(ProviderResponse.self, from: data) else { return nil }
        let segments = CaptionLanguage.matches(decoded.lang, requested: lang)
            ? mapProvider(decoded.content ?? [], videoId: videoId) : []
        return (segments, decoded.availableLangs ?? [])
    }

    private static func providerTranslate(videoId: String, lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure> {
        guard let request = await providerRequest(endpoint: "transcript/translate", videoId: videoId, lang: lang) else {
            return .failure(.noKey)
        }
        switch await providerGET(request) {
        case .failure(let f): return .failure(f)
        case .success(let data):
            guard let decoded = try? JSONDecoder().decode(ProviderResponse.self, from: data) else { return .failure(.serviceError) }
            return .success(mapProvider(decoded.content ?? [], videoId: videoId))
        }
    }

    /// The signed request to the `transcript-proxy` function; nil when signed out or unconfigured.
    private static func providerRequest(endpoint: String, videoId: String, lang: String) async -> URLRequest? {
        guard var request = await ProxyClient.get(Tuning.proxyTranscriptFunction, query: [
            URLQueryItem(name: "endpoint", value: endpoint),
            URLQueryItem(name: "videoId", value: videoId),
            URLQueryItem(name: "lang", value: lang),
        ], timeout: Tuning.transcriptRequestTimeout) else { return nil }
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        return request
    }

    private static func providerGET(_ request: URLRequest) async -> Result<Data, MediaServiceFailure> {
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return .failure(.serviceError) }
            // 404 = the provider answered: this video has no such captions.
            if http.statusCode == 404 { return .success(Data("{}".utf8)) }
            if let failure = MediaServiceFailure.classify(statusCode: http.statusCode) { return .failure(failure) }
            return .success(data)
        } catch {
            return .failure(MediaServiceFailure.classify(error))
        }
    }

    private static func mapProvider(_ items: [ProviderResponse.Item], videoId: String) -> [TranscriptSegment] {
        items.enumerated().compactMap { idx, item in
            let text = TranscriptText.cleanHTML(item.text)
            guard !text.isEmpty else { return nil }
            return TranscriptSegment(
                id: "provider-\(videoId)-\(idx)",
                text: text,
                start: (item.offset ?? 0) / 1000.0,
                duration: (item.duration ?? 0) / 1000.0
            )
        }
    }

    // MARK: - Backend transport (backup)

    private static func backendTranscript(videoId: String, lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure> {
        guard hasBackend else { return .failure(.noKey) }
        guard let encoded = videoId.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(base)/youtube-transcript?videoId=\(encoded)&lang=\(lang)")
        else { return .failure(.serviceError) }
        return await decodeBackend(url, requiredLanguage: lang)
    }

    private static func backendTranslate(videoId: String) async -> Result<[TranscriptSegment], MediaServiceFailure> {
        guard hasBackend else { return .failure(.noKey) }
        guard let encoded = videoId.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(base)/youtube-transcript-translate?videoId=\(encoded)&lang=fr")
        else { return .failure(.serviceError) }
        return await decodeBackend(url, requiredLanguage: nil)
    }

    /// `requiredLanguage`: when set, the reply's lines count only if its
    /// `source` names that language — the transcript endpoint falls back to the
    /// first available language on its own (talkmedia-10-1).
    private static func decodeBackend(_ url: URL, requiredLanguage: String?) async -> Result<[TranscriptSegment], MediaServiceFailure> {
        var request = URLRequest(url: url)
        request.timeoutInterval = Tuning.transcriptRequestTimeout
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return .failure(.serviceError) }
            if http.statusCode == 404 { return .success([]) }
            if let failure = MediaServiceFailure.classify(statusCode: http.statusCode) { return .failure(failure) }
            return .success(try backendReply(data, requiredLanguage: requiredLanguage))
        } catch {
            // A decoding error is not a URLError, so it classifies as the service's fault.
            return .failure(MediaServiceFailure.classify(error))
        }
    }

    /// A backend transcript reply's lines. With `requiredLanguage` set they
    /// count only when the reply's `source` names that language: the endpoint
    /// retries with the first available language on its own, so a French
    /// request for an English-only video answers with English lines
    /// (talkmedia-10-1). Throws on an unreadable reply.
    static func backendReply(_ data: Data, requiredLanguage: String?) throws -> [TranscriptSegment] {
        let decoded = try JSONDecoder().decode(BackendTranscriptResponse.self, from: data)
        if let requiredLanguage,
           !CaptionLanguage.matches(CaptionLanguage.fromBackendSource(decoded.source), requested: requiredLanguage) {
            return []
        }
        return decoded.segments.compactMap { seg in
            let text = TranscriptText.cleanHTML(seg.text)
            guard !text.isEmpty else { return nil }
            return TranscriptSegment(id: seg.id, text: text, start: seg.start, duration: seg.duration)
        }
    }

    // MARK: - AI translation fallback (llm-proxy)

    /// English caption lines rendered into French progressively, in numbered
    /// batches, each snapshot carrying the lines as they stand and the coverage
    /// (translating / partly English / English) so the panel can show lines
    /// straight away and say exactly what is still English. Bounded by
    /// `Tuning.transcriptTranslationTimeout` and `transcriptTranslationMaxBatches`;
    /// no key is reported, not skipped, and a batch the service could not answer
    /// counts as a failure (EM-1 / EM-2). Cancel the consumer to stop the pass.
    static func translateToFrench(_ segments: [TranscriptSegment]) -> AsyncStream<TranscriptTranslationProgress> {
        return TranscriptTranslation.stream(
            segments,
            batchSize: Tuning.transcriptTranslationBatch,
            maxBatches: Tuning.transcriptTranslationMaxBatches,
            budget: Tuning.transcriptTranslationTimeout,
            maxConsecutiveFailures: Tuning.transcriptTranslationMaxConsecutiveFailures
        ) { numbered in
            guard ProxyClient.isAvailable else { return .failure(.noKey) }
            return await translateBatch(numbered)
        }
    }

    private static func translateBatch(_ numbered: String) async -> Result<String, MediaServiceFailure> {
        let prompt = "Translate each numbered subtitle line below into French. Return ONLY the translated lines in the exact same [number] format. Keep translations natural and conversational. Do not add any extra text.\n\n\(numbered)"
        guard let request = await ProxyClient.chat(messages: [["role": "user", "content": prompt]],
                                                   temperature: Tuning.transcriptTranslationTemperature,
                                                   timeout: Tuning.transcriptRequestTimeout) else { return .failure(.noKey) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return .failure(.serviceError) }
            if let failure = MediaServiceFailure.classify(statusCode: http.statusCode) { return .failure(failure) }
            let decoded = try JSONDecoder().decode(OpenRouterResponse.self, from: data)
            guard let content = decoded.choices.first?.message.content, !content.isEmpty else { return .failure(.serviceError) }
            return .success(content)
        } catch {
            return .failure(MediaServiceFailure.classify(error))
        }
    }
}

private nonisolated struct ProviderResponse: Decodable {
    struct Item: Decodable {
        let text: String
        let offset: Double?
        let duration: Double?
    }
    let content: [Item]?
    let lang: String?
    let availableLangs: [String]?
}

/// The `captions` function's reply (backend/supabase/functions/_shared/captions.ts); seconds.
private nonisolated struct SharedCaptionsResponse: Decodable {
    struct Segment: Decodable {
        let id: String?
        let text: String
        let start: Double
        let duration: Double
    }
    let status: String
    let lang: String?
    let trackLang: String?
    let segments: [Segment]?
}

private nonisolated struct BackendTranscriptResponse: Decodable {
    struct Segment: Decodable {
        let id: String
        let text: String
        let start: Double
        let duration: Double
    }
    let segments: [Segment]
    let source: String?
}
