//
//  TranscriptService.swift
//  Okiri
//
//  Fetches time-coded transcripts for YouTube videos IN THE LEARNER'S TARGET
//  LANGUAGE (wave 5: keyed by `TargetLanguageConfig.code`, never French by
//  assumption; the synthetic "xx" language runs through the same code).
//  FIRST, for every video, the shared captions of the clip pool (the
//  `captions` function): the server stores each pool video's native captions
//  once and serves them to every learner with the public project key, so a
//  learner who has not signed in still gets captions to tap
//  (docs/captions-for-everyone.md). When that has no lines, a waterfall with
//  TWO independent transport paths runs:
//   1. The caption provider through the `transcript-proxy` function (key on the server;
//      needs a signed-in learner) — fast path.
//   2. The app backend's transcript endpoints — backup path.
//
//  Each stage tries the direct path first, then the backend, and the whole
//  waterfall is retried once if the first pass finds nothing (transient
//  rate-limits used to surface as a false "no transcript"). Every caption
//  reply is checked against the language it was asked for, because both
//  transports fall back to another language on their own (talkmedia-10-1).
//  The chain, for target language T:
//   • native T captions
//   • provider auto-translated T captions
//   • English captions → AI translation to T (skipped when T is English)
//
//  The answer is a typed `TranscriptResult`: segments tagged with their
//  language (`.target(T)` or `.english`), an honest "no captions", or the
//  reason nothing could be fetched (no key, offline, service error). Each
//  request is bounded by `Tuning.transcriptRequestTimeout` and the caption
//  waterfall by `Tuning.transcriptTotalTimeout` (E26). The third stage returns
//  the English captions as they are; `translateToTarget` then translates them
//  progressively under its OWN budget, so a long English transcript is shown
//  and translated in place rather than timing out into a false failure (EM-1).
//  The transports are injectable (`Transport`) so the order and the language
//  rules are tested without the network.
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
    static var isConfigured: Bool { Transport.live.isConfigured }

    // MARK: - Transports (injectable)

    /// A provider transcript reply, read for the requested language.
    nonisolated struct ProviderTranscript: Equatable, Sendable {
        let segments: [TranscriptSegment]
        let availableLangs: [String]
    }

    /// The waterfall's transport paths. `live` talks to the real services; tests pass stubs.
    nonisolated struct Transport: Sendable {
        var hasShared: Bool
        var hasProvider: Bool
        var hasBackend: Bool
        /// The pool's shared native captions for (video, language code).
        var shared: @Sendable (_ videoId: String, _ lang: String) async -> SharedCaptionsOutcome
        /// The provider's captions in a language (lines in another language are none: `providerReply`).
        var providerTranscript: @Sendable (_ videoId: String, _ lang: String) async -> Result<ProviderTranscript, MediaServiceFailure>
        /// The provider's auto-translation into a language.
        var providerTranslate: @Sendable (_ videoId: String, _ lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure>
        /// The backend's captions in a language (checked against its `source`).
        var backendTranscript: @Sendable (_ videoId: String, _ lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure>
        /// The backend's auto-translation into a language.
        var backendTranslate: @Sendable (_ videoId: String, _ lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure>

        var isConfigured: Bool { hasShared || hasBackend || hasProvider }

        static var live: Transport {
            Transport(
                hasShared: TranscriptService.hasSharedCaptions,
                hasProvider: TranscriptService.hasProvider,
                hasBackend: TranscriptService.hasSharedCaptions && TranscriptService.hasBackend,
                shared: { videoId, lang in await TranscriptService.sharedCaptions(videoId: videoId, lang: lang) },
                providerTranscript: { videoId, lang in await TranscriptService.liveProviderTranscript(videoId: videoId, lang: lang) },
                providerTranslate: { videoId, lang in await TranscriptService.liveProviderTranslate(videoId: videoId, lang: lang) },
                backendTranscript: { videoId, lang in await TranscriptService.liveBackendTranscript(videoId: videoId, lang: lang) },
                backendTranslate: { videoId, lang in await TranscriptService.liveBackendTranslate(videoId: videoId, lang: lang) }
            )
        }
    }

    // MARK: - Fetch

    /// Fetch a transcript for a video in `language` (the learner's active target
    /// language): its lines when any captions in that language exist, otherwise
    /// the English captions tagged `.english` for `translateToTarget`. The full
    /// waterfall runs for every video, so a mistagged one still resolves.
    /// Retries the whole chain once when the first pass found nothing.
    static func fetch(videoId: String, language: TargetLanguageConfig) async -> TranscriptResult {
        await fetch(videoId: videoId, languageCode: language.code, transport: .live)
    }

    /// The fetch with an explicit transport (tests) and retry delay.
    static func fetch(videoId: String, languageCode: String, transport: Transport,
                      retryDelay: TimeInterval = Tuning.transcriptRetryDelay) async -> TranscriptResult {
        guard transport.isConfigured else { return .unavailable(.noKey) }
        let target = TranscriptLanguage.target(code: languageCode)
        guard !target.code.isEmpty else { return .unavailable(.serviceError) }
        let bounded = await Deadline.run(seconds: Tuning.transcriptTotalTimeout) {
            await runWithRetry(videoId: videoId, target: target, transport: transport, retryDelay: retryDelay)
        }
        return bounded ?? .unavailable(.serviceError)
    }

    private static func runWithRetry(videoId: String, target: TranscriptLanguage, transport: Transport,
                                     retryDelay: TimeInterval) async -> TranscriptResult {
        guard let first = await runWaterfall(videoId: videoId, target: target, transport: transport) else { return .noCaptions }
        if case .segments = first { return first }
        // One graceful retry — transient provider hiccups are the usual cause
        // of a false "no transcript", so don't give up on the first miss.
        try? await Task.sleep(nanoseconds: UInt64(max(0, retryDelay) * 1_000_000_000))
        guard !Task.isCancelled, let second = await runWaterfall(videoId: videoId, target: target, transport: transport) else { return .noCaptions }
        if case .segments = second { return second }
        // Prefer the more specific answer: a transport failure over "no captions".
        if case .unavailable = second { return second }
        return first
    }

    // MARK: - Waterfall

    /// Runs the chain for the target language. Tracks whether ANY transport
    /// actually answered: when every path failed to answer the result is a
    /// failure, not "no captions". Every line comes back tagged: `.target(code)`
    /// for the target-language stages, `.english` for the last one.
    /// A nil result is a final refusal. No retry or alternate service is authorized.
    private static func runWaterfall(videoId: String, target: TranscriptLanguage, transport: Transport) async -> TranscriptResult? {
        var tracker = Tracker()
        let lang = target.code

        // 0) The pool's shared native captions: one public request, no sign-in.
        if transport.hasShared {
            switch await transport.shared(videoId, lang) {
            case .lines(let lines):
                return .segments(lines.map { $0.tagged(target) }, language: target, origin: .nativeFrench)
            case .noNativeCaptions:
                // The server asked the provider for this pool video: no native captions in the language.
                // The chain below may still find translated or English captions.
                tracker.answered = true
            case .refused:
                // A withdrawn or unapproved source cannot be recovered through another provider.
                return nil
            case .notServed(let failure):
                // Retry the shared gate on an outage. A failed check cannot authorize a direct request.
                if let failure { return .unavailable(failure) }
            }
        }

        // 1) Native captions in the target language.
        let native = await nativeCaptions(videoId: videoId, lang: lang, transport: transport, tracker: &tracker)
        if !native.isEmpty { return .segments(native.map { $0.tagged(target) }, language: target, origin: .nativeFrench) }

        // 2) Provider auto-translated captions in the target language.
        let translated = await autoTranslated(videoId: videoId, lang: lang, transport: transport, tracker: &tracker)
        if !translated.isEmpty { return .segments(translated.map { $0.tagged(target) }, language: target, origin: .providerTranslated) }

        // 3) English captions, returned as they are: translation runs after the
        //    fetch under its own budget (`translateToTarget`), never inside it.
        //    For an English target the first stage already asked for English.
        if target != .english, lang != TranscriptLanguage.english.code {
            let english = await englishCaptions(videoId: videoId, transport: transport, tracker: &tracker)
            if !english.isEmpty {
                return .segments(english.map { $0.tagged(.english) }, language: .english, origin: .translatedFromEnglish)
            }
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

    private static func nativeCaptions(videoId: String, lang: String, transport: Transport, tracker: inout Tracker) async -> [TranscriptSegment] {
        // Direct provider first.
        if transport.hasProvider {
            switch await transport.providerTranscript(videoId, lang) {
            case .success(let direct):
                tracker.answered = true
                if !direct.segments.isEmpty { return direct.segments }
                // The requested language was empty but a regional variant of it may exist ("pt-BR" for "pt").
                if let variant = regionalVariant(of: lang, in: direct.availableLangs),
                   case .success(let retry) = await transport.providerTranscript(videoId, variant),
                   !retry.segments.isEmpty {
                    return retry.segments
                }
                // The provider answered: there is nothing in this language to find
                // on the backup path, which asks the same provider and then falls
                // back to ANY available language (talkmedia-10-1).
                return []
            case .failure(let f):
                _ = tracker.note(.failure(f))
            }
        }
        // Backend backup, used only when the provider could not answer. It does
        // its own availableLangs fallback internally, so its lines count only
        // when its `source` names the language (talkmedia-10-1).
        guard transport.hasBackend else { _ = tracker.note(.failure(.noKey)); return [] }
        return tracker.note(await transport.backendTranscript(videoId, lang))
    }

    /// A regional tag of `lang` the provider lists ("fr-CA" for "fr"), other than `lang` itself; nil when none.
    static func regionalVariant(of lang: String, in available: [String]) -> String? {
        available.first { CaptionLanguage.matches($0, requested: lang) && $0.lowercased() != lang.lowercased() }
    }

    private static func autoTranslated(videoId: String, lang: String, transport: Transport, tracker: inout Tracker) async -> [TranscriptSegment] {
        if transport.hasProvider {
            let direct = tracker.note(await transport.providerTranslate(videoId, lang))
            if !direct.isEmpty { return direct }
        }
        guard transport.hasBackend else { _ = tracker.note(.failure(.noKey)); return [] }
        return tracker.note(await transport.backendTranslate(videoId, lang))
    }

    private static func englishCaptions(videoId: String, transport: Transport, tracker: inout Tracker) async -> [TranscriptSegment] {
        let lang = TranscriptLanguage.english.code
        if transport.hasProvider, case .success(let direct) = await transport.providerTranscript(videoId, lang) {
            tracker.answered = true
            if !direct.segments.isEmpty { return direct.segments }
        }
        guard transport.hasBackend else { _ = tracker.note(.failure(.noKey)); return [] }
        return tracker.note(await transport.backendTranscript(videoId, lang))
    }

    // MARK: - Shared captions (the `captions` function; public key, no sign-in)

    /// What the shared captions said about one video.
    nonisolated enum SharedCaptionsOutcome: Equatable, Sendable {
        /// The video's native lines in the requested language.
        case lines([TranscriptSegment])
        /// A pool video the provider has no native captions for.
        case noNativeCaptions
        /// No authorized source for this id. Stop before the signed-in and backup paths.
        case refused
        /// A limit, outage or unreadable reply. Nil is a transport without a shared answer.
        case notServed(MediaServiceFailure?)
    }

    private static var publicKey: String {
        OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// `<project>/functions/v1`, or nil when the build has no project URL.
    private static var sharedCaptionsBase: String? {
        let raw = OkiriBackend.url.trimmingCharacters(in: .whitespacesAndNewlines)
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

    /// Only an authorized pool response can fall back to other caption sources.
    static func sharedCaptionsOutcome(statusCode: Int, data: Data, requested lang: String, videoId: String) -> SharedCaptionsOutcome {
        if [401, 403, 404, 410].contains(statusCode) { return .refused }
        if let failure = MediaServiceFailure.classify(statusCode: statusCode) { return .notServed(failure) }
        guard let decoded = try? JSONDecoder().decode(SharedCaptionsResponse.self, from: data) else { return .notServed(.serviceError) }
        guard decoded.status == "ok" || decoded.status == "none" else { return .notServed(.serviceError) }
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

    private static func liveProviderTranscript(videoId: String, lang: String) async
        -> Result<ProviderTranscript, MediaServiceFailure> {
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
    static func providerReply(_ data: Data, requested lang: String, videoId: String) -> ProviderTranscript? {
        guard let decoded = try? JSONDecoder().decode(ProviderResponse.self, from: data) else { return nil }
        let segments = CaptionLanguage.matches(decoded.lang, requested: lang)
            ? mapProvider(decoded.content ?? [], videoId: videoId) : []
        return ProviderTranscript(segments: segments, availableLangs: decoded.availableLangs ?? [])
    }

    private static func liveProviderTranslate(videoId: String, lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure> {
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

    private static func liveBackendTranscript(videoId: String, lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure> {
        guard hasBackend else { return .failure(.noKey) }
        guard let url = backendURL(base: base, endpoint: "youtube-transcript", videoId: videoId, lang: lang)
        else { return .failure(.serviceError) }
        return await decodeBackend(url, requiredLanguage: lang)
    }

    private static func liveBackendTranslate(videoId: String, lang: String) async -> Result<[TranscriptSegment], MediaServiceFailure> {
        guard hasBackend else { return .failure(.noKey) }
        guard let url = backendURL(base: base, endpoint: "youtube-transcript-translate", videoId: videoId, lang: lang)
        else { return .failure(.serviceError) }
        return await decodeBackend(url, requiredLanguage: nil)
    }

    /// `<base>/<endpoint>?videoId=…&lang=…`, the language being the one asked for (never a fixed one).
    static func backendURL(base: String, endpoint: String, videoId: String, lang: String) -> URL? {
        guard !base.isEmpty, var components = URLComponents(string: "\(base)/\(endpoint)") else { return nil }
        components.queryItems = [URLQueryItem(name: "videoId", value: videoId), URLQueryItem(name: "lang", value: lang)]
        return components.url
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

    /// English caption lines rendered into the target language progressively,
    /// in numbered batches, each snapshot carrying the lines as they stand and
    /// the coverage (translating / partly English / English) so the panel can
    /// show lines straight away and say exactly what is still English. Bounded by
    /// `Tuning.transcriptTranslationTimeout` and `transcriptTranslationMaxBatches`;
    /// no key is reported, not skipped, and a batch the service could not answer
    /// counts as a failure (EM-1 / EM-2). Cancel the consumer to stop the pass.
    static func translateToTarget(_ segments: [TranscriptSegment], language: TargetLanguageConfig) -> AsyncStream<TranscriptTranslationProgress> {
        let target = TranscriptLanguage.target(code: language.code)
        let languageName = language.displayName
        return TranscriptTranslation.stream(
            segments,
            target: target,
            batchSize: Tuning.transcriptTranslationBatch,
            maxBatches: Tuning.transcriptTranslationMaxBatches,
            budget: Tuning.transcriptTranslationTimeout,
            maxConsecutiveFailures: Tuning.transcriptTranslationMaxConsecutiveFailures
        ) { numbered in
            guard ProxyClient.isAvailable else { return .failure(.noKey) }
            return await translateBatch(numbered, languageName: languageName)
        }
    }

    /// The generation prompt for one batch, naming the target language by its English name.
    static func translationPrompt(_ numbered: String, languageName: String) -> String {
        "Translate each numbered subtitle line below into \(languageName). Return ONLY the translated lines in the exact same [number] format. Keep translations natural and conversational. Do not add any extra text.\n\n\(numbered)"
    }

    private static func translateBatch(_ numbered: String, languageName: String) async -> Result<String, MediaServiceFailure> {
        let prompt = translationPrompt(numbered, languageName: languageName)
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
