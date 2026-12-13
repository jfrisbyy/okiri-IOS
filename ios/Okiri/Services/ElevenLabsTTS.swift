//
//  ElevenLabsTTS.swift
//  Okiri
//
//  Natural, human-sounding French text-to-speech via ElevenLabs, through the
//  `tts-proxy` function (no key in the app). Audio is fetched as MP3, cached in memory per (text, voice)
//  and on disk, and played with AVAudioPlayer. Every fetch answers with a typed
//  result — audio, or an explicit `MediaServiceFailure` (no key, offline,
//  service error) — and is bounded by `Tuning.ttsFetchTimeout`, so a caller
//  can fall back to the built-in voice and SAY so (E26).
//

import AVFoundation
import CryptoKit
import Foundation
import Observation

/// Distinct ElevenLabs voices used across the app. IDs are stable public voices
/// that support the `eleven_multilingual_v2` model (good French pronunciation).
nonisolated enum NaturalVoiceID: String {
    case female = "21m00Tcm4TlvDq8ikWAM"   // Rachel — warm female
    case male = "pNInz6obpgDQGcFmaJgB"      // Adam — male
    case narrator = "EXAVITQu4vr4xnSDxMaL"  // Sarah — calm narration

    /// Voice for a listening dialogue speaker tag.
    static func forSpeaker(_ speaker: String) -> NaturalVoiceID {
        switch speaker {
        case "B": return .male
        case "narrator": return .narrator
        default: return .female
        }
    }
}

/// Fetches + caches ElevenLabs audio. An actor so the cache is concurrency-safe.
/// Audio is cached in-memory for the session and persisted to disk so repeat
/// taps replay instantly with no network request, even across app launches.
actor ElevenLabsTTS {
    static let shared = ElevenLabsTTS()

    private var cache: [String: Data] = [:]
    private var inFlight: [String: Task<NaturalVoiceFetch, Never>] = [:]
    private var routedInFlight: [String: Task<RoutedVoiceFetch, Never>] = [:]

    private let cacheDir: URL = {
        let base = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        let dir = base.appendingPathComponent("tts", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }()

    /// Natural voices need the key proxy (the ElevenLabs key lives on the server).
    nonisolated static var hasKey: Bool { ProxyClient.isAvailable }

    /// Natural audio for the text, or the reason there is none. A cached clip is
    /// returned even without a key or a connection.
    func fetch(_ text: String, voice: NaturalVoiceID) async -> NaturalVoiceFetch {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return .unavailable(.serviceError) }
        let key = "\(voice.rawValue)|\(clean)"

        if let cached = cache[key] { return .audio(cached) }
        if let disk = readDisk(key) {
            cache[key] = disk
            return .audio(disk)
        }
        guard Self.hasKey else { return .unavailable(.noKey) }
        if let existing = inFlight[key] { return await existing.value }

        let task = Task<NaturalVoiceFetch, Never> { await Self.download(text: clean, voice: voice) }
        inFlight[key] = task
        let result = await task.value
        inFlight[key] = nil
        if case .audio(let data) = result {
            cache[key] = data
            writeDisk(key, data)
        }
        return result
    }

    /// Legacy convenience: the audio, or nil when unavailable for any reason.
    func audio(for text: String, voice: NaturalVoiceID) async -> Data? {
        if case .audio(let data) = await fetch(text, voice: voice) { return data }
        return nil
    }

    // MARK: - Routed fetch (wave 5, task #41: VoiceRouter's cloud steps)

    /// The memory and disk key of a routed clip: a shared line by its Storage path (the same for every learner), a
    /// per-learner clip by tier, language, voice and text.
    nonisolated static func routedKey(_ text: String, voice: NaturalVoiceID, tier: VoiceTier, language: String) -> String {
        let normalized = SharedLineKey.normalize(text)
        if tier == .sharedLine {
            return "shared|" + SharedLineKey.path(language: language, voice: voice.rawValue, text: normalized)
        }
        return "\(tier.rawValue)|\(SharedLineKey.languageCode(language))|\(voice.rawValue)|\(normalized)"
    }

    /// True when the shared line is already on this phone (memory or disk): free and instant.
    func hasSharedLine(_ text: String, voice: NaturalVoiceID, language: String) -> Bool {
        let key = Self.routedKey(text, voice: voice, tier: .sharedLine, language: language)
        if cache[key] != nil { return true }
        return FileManager.default.fileExists(atPath: fileURL(for: key).path)
    }

    /// One cloud step of a route. A shared line is read from the public bucket first (no token, no characters spent)
    /// and voiced through the proxy only when `voiceShared` allows it; a per-learner tier goes to the proxy. Every clip
    /// is kept on the phone, so a repeat tap never leaves it.
    func fetchRouted(_ text: String, voice: NaturalVoiceID, tier: VoiceTier, language: String, voiceShared: Bool) async -> RoutedVoiceFetch {
        let normalized = SharedLineKey.normalize(text)
        guard tier != .device, !normalized.isEmpty else { return .unavailable(.serviceError) }
        let lang = SharedLineKey.languageCode(language)
        let key = Self.routedKey(normalized, voice: voice, tier: tier, language: lang)
        if let cached = cache[key] { return .audio(cached) }
        if let disk = readDisk(key) {
            cache[key] = disk
            return .audio(disk)
        }
        if let existing = routedInFlight[key] { return await existing.value }
        let task = Task<RoutedVoiceFetch, Never> {
            if tier == .sharedLine {
                let path = SharedLineKey.path(language: lang, voice: voice.rawValue, text: normalized)
                if let stored = await Self.readStored(path: path) { return .audio(stored) }
                guard voiceShared else { return .unavailable(ProxyClient.isAvailable ? .serviceError : .noKey) }
            }
            return await Self.voice(normalized, voice: voice, tier: tier, language: lang)
        }
        routedInFlight[key] = task
        let result = await task.value
        routedInFlight[key] = nil
        if case .audio(let data) = result {
            cache[key] = data
            writeDisk(key, data)
        }
        return result
    }

    /// A stored shared line from the public bucket, or nil (a miss, offline, or no project).
    private static func readStored(path: String) async -> Data? {
        guard ProxyClient.isAvailable,
              let url = SharedLineKey.publicURL(projectURL: OkiriBackend.url, path: path) else { return nil }
        var request = URLRequest(url: url)
        request.timeoutInterval = Tuning.ttsSharedReadTimeout
        guard let (data, response) = try? await URLSession.shared.data(for: request),
              let http = response as? HTTPURLResponse, http.statusCode == 200, !data.isEmpty else { return nil }
        let type = http.value(forHTTPHeaderField: "Content-Type")?.lowercased() ?? ""
        return type.hasPrefix("audio/") || type.isEmpty ? data : nil
    }

    /// The proxy voices a routed request (`tier`): a shared line is stored for everyone on the way.
    private static func voice(_ text: String, voice: NaturalVoiceID, tier: VoiceTier, language: String) async -> RoutedVoiceFetch {
        guard let wire = tier.wireName else { return .unavailable(.serviceError) }
        let payload: [String: Any] = [
            "text": text,
            "voice_id": voice.rawValue,
            "lang": language,
            "tier": wire,
            "voice_settings": [
                "stability": Tuning.naturalVoiceStability,
                "similarity_boost": Tuning.naturalVoiceSimilarityBoost,
                "style": Tuning.naturalVoiceStyle,
                "use_speaker_boost": true,
            ],
        ]
        // The private cloud tiers can contain raw translator input or a personalized reply.
        let headers = ProxyClient.learnerContentHeaders(guard: nil, learnerContent: tier != .sharedLine)
        guard let request = await ProxyClient.post(Tuning.proxyTTSFunction, json: payload, accept: "audio/mpeg",
                                                   timeout: Tuning.ttsFetchTimeout, headers: headers) else { return .unavailable(.noKey) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return .unavailable(.serviceError) }
            if RoutedVoiceFetch.isRefusal(statusCode: http.statusCode, body: data) { return .refused }
            if let failure = MediaServiceFailure.classify(statusCode: http.statusCode) { return .unavailable(failure) }
            guard !data.isEmpty else { return .unavailable(.serviceError) }
            return .audio(data)
        } catch {
            return .unavailable(MediaServiceFailure.classify(error))
        }
    }

    // MARK: - Disk cache

    private func fileURL(for key: String) -> URL {
        let digest = SHA256.hash(data: Data(key.utf8))
        let name = digest.map { String(format: "%02x", $0) }.joined()
        return cacheDir.appendingPathComponent(name).appendingPathExtension("mp3")
    }

    private func readDisk(_ key: String) -> Data? {
        let url = fileURL(for: key)
        guard let data = try? Data(contentsOf: url), !data.isEmpty else { return nil }
        // Touch modification date so recently used clips survive trimming.
        try? FileManager.default.setAttributes([.modificationDate: Date()], ofItemAtPath: url.path)
        return data
    }

    private func writeDisk(_ key: String, _ data: Data) {
        let url = fileURL(for: key)
        try? data.write(to: url, options: .atomic)
        trimDiskIfNeeded()
    }

    /// Keeps the on-disk cache bounded by removing the least-recently-used clips.
    private func trimDiskIfNeeded() {
        let keys: [URLResourceKey] = [.contentModificationDateKey]
        let limit = Tuning.ttsDiskCacheFiles
        guard let files = try? FileManager.default.contentsOfDirectory(
            at: cacheDir, includingPropertiesForKeys: keys
        ), files.count > limit else { return }
        let sorted = files.sorted { a, b in
            let da = (try? a.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate) ?? .distantPast
            let db = (try? b.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate) ?? .distantPast
            return da < db
        }
        for url in sorted.prefix(files.count - limit) {
            try? FileManager.default.removeItem(at: url)
        }
    }

    // MARK: - Network

    /// Keep call responses out of the shared voice cache and let the reply task own cancellation.
    /// The existing proxy returns one complete MP3 via the authorized voice allow-list.
    @MainActor
    static func talkReplyProviders(voice: NaturalVoiceID = .female) -> ConverseReplyProviders {
        ConverseReplyProviders(dialogue: ConverseService.approvedDialogue) { text, _ in
            try Task.checkCancellation()
            let result = await download(text: text, voice: voice)
            try Task.checkCancellation()
            switch result {
            case .audio(let data):
                return AsyncThrowingStream { stream in
                    stream.yield(data)
                    stream.finish()
                }
            case .unavailable(let failure):
                throw failure
            }
        }
    }

    private static func download(text: String, voice: NaturalVoiceID) async -> NaturalVoiceFetch {
        let payload: [String: Any] = [
            "text": text,
            "voice_id": voice.rawValue,
            "model_id": Tuning.proxyTTSModel,
            "voice_settings": [
                "stability": Tuning.naturalVoiceStability,
                "similarity_boost": Tuning.naturalVoiceSimilarityBoost,
                "style": Tuning.naturalVoiceStyle,
                "use_speaker_boost": true,
            ],
        ]
        // Legacy Talk replies also carry personal dialogue.
        let headers = ProxyClient.learnerContentHeaders(guard: nil, learnerContent: true)
        guard let request = await ProxyClient.post(Tuning.proxyTTSFunction, json: payload, accept: "audio/mpeg",
                                                   timeout: Tuning.ttsFetchTimeout, headers: headers) else { return .unavailable(.noKey) }
        do {
            try Task.checkCancellation()
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return .unavailable(.serviceError) }
            if let failure = MediaServiceFailure.classify(statusCode: http.statusCode) { return .unavailable(failure) }
            guard !data.isEmpty else { return .unavailable(.serviceError) }
            return .audio(data)
        } catch {
            return .unavailable(MediaServiceFailure.classify(error))
        }
    }
}

/// Simple one-shot speaker for single utterances, used across every tap-to-hear
/// surface. Plays a natural ElevenLabs clip when possible, otherwise the system
/// voice in the requested language — and records WHICH voice spoke last in
/// `source`, so a surface can label the fallback. Supports a slow replay rate.
@MainActor
@Observable
final class NaturalVoice: NSObject {
    static let shared = NaturalVoice()

    /// Key ("voice|text") currently being fetched, so UI can show a spinner.
    /// Cleared within `Tuning.ttsFetchTimeout` no matter what.
    private(set) var loadingKey: String? = nil

    /// The voice that spoke (or is speaking) the last utterance.
    private(set) var source: VoiceSource = ElevenLabsTTS.hasKey ? .natural : .system(.noKey)

    /// True while an utterance is actually producing sound (natural clip or the
    /// built-in fallback voice). Cleared when it finishes, so a surface can drop
    /// its "playing" highlight instead of leaving it lit forever.
    private(set) var isSpeaking = false

    /// True while a `VoiceRecorder` holds the microphone. Playing anything moves
    /// the shared audio session to `.playback`, which silently ends the capture —
    /// a change the app makes itself posts no interruption, so the recorder
    /// would go on counting down over a dead microphone and send a truncated
    /// clip. Nothing plays while a capture runs (talkmedia-10-8). Read from the
    /// recorder itself (held weakly), so a recorder that stops — or goes away —
    /// can never leave every speaker in the app muted.
    var isCapturing: Bool { capturingRecorder?.isRecording == true }
    @ObservationIgnored private weak var capturingRecorder: VoiceRecorder?

    /// A recording took the microphone: silence any voice, drop any clip still
    /// loading, and refuse playback while it records (talkmedia-10-8).
    func beginCapture(by recorder: VoiceRecorder) {
        stop()
        capturingRecorder = recorder
    }

    /// Who asked for the utterance that is loading or sounding now, so a surface
    /// with several speak controls can light up exactly the one that started it.
    /// Observable, so those controls re-render when the owner changes.
    private(set) var owner: UUID? = nil

    private var player: AVAudioPlayer?
    private var token = 0

    var isLoading: Bool { loadingKey != nil }

    /// True from the moment `speak` is called until the sound has stopped —
    /// fetching included, so a caller can set a highlight synchronously.
    var isBusy: Bool { isLoading || isSpeaking }

    /// Speaks `text` with a natural voice.
    /// - Parameters:
    ///   - voice: which natural voice to use.
    ///   - rate: playback speed (1.0 normal, `Tuning.slowVoiceRate` for a slow replay).
    ///   - fallbackLanguage: BCP-47 language for the system-voice fallback.
    ///   - owner: identifies the control that started this utterance.
    ///   - surface: where the line is spoken from; the voice router (`VoiceRouter`, task #41) picks the voice by it.
    ///     The default (`.personal`) never stores the text.
    /// The language is `fallbackLanguage` when given, else the active target language's speech locale.
    func speak(_ text: String, voice: NaturalVoiceID = .female, rate: Float = 1.0, fallbackLanguage: String? = nil,
               surface: VoiceSurface = .personal, owner: UUID? = nil) {
        let clean = text.trimmingCharacters(in: .whitespacesAndNewlines)
        // A tap on a speaker mid-recording would end the capture (talkmedia-10-8).
        guard !clean.isEmpty, !isCapturing else { return }
        stop()
        self.owner = owner
        token += 1
        let current = token
        let key = "\(voice.rawValue)|\(clean)"
        loadingKey = key
        // Task #41: route by cost. The phone's own voice when it is good enough; a stored shared line for fixed content;
        // the cheap cloud voice for a per-learner sentence; the premium voice only for premium Kiri.
        let context = VoiceRoutingState.current
        let locale = fallbackLanguage ?? context.ttsLocale ?? context.languageCode
        let language = SharedLineKey.languageCode(locale)
        let now = Date()
        let request = VoiceRouteRequest(surface: surface, languageCode: language, textLength: clean.count,
                                        device: DeviceVoices.quality(for: locale), access: context.access,
                                        switches: VoiceSwitches(RemoteConfigState.resolved(language: context.languageCode)),
                                        standardExhausted: allowance.isSpent(.cloudStandard, now: now),
                                        premiumExhausted: allowance.isSpent(.cloudPremium, now: now))
        Task {
            var routed = request
            if surface.isFixedContent {
                routed.sharedLineOnDevice = await ElevenLabsTTS.shared.hasSharedLine(clean, voice: voice, language: language)
            }
            let route = VoiceRouter.route(routed)
            var reason: SystemVoiceReason = context.access.signedIn ? .serviceError : .noKey
            for step in route.steps where step != .device {
                guard current == token else { return }
                let wait = step == .sharedLine && !route.voicesSharedLine ? Tuning.ttsSharedReadTimeout : Tuning.ttsFetchTimeout
                let fetched = await Deadline.run(seconds: wait) {
                    await ElevenLabsTTS.shared.fetchRouted(clean, voice: voice, tier: step, language: language,
                                                           voiceShared: route.voicesSharedLine)
                }
                guard current == token else { return }
                switch fetched {
                case .audio(let data)?:
                    loadingKey = nil
                    if play(data, rate: rate) {
                        source = .natural
                        isSpeaking = true
                        watchPlayback(for: current)
                        return
                    }
                    reason = .serviceError
                case .refused?:
                    allowance.markSpent(step, now: Date())
                case .unavailable(let failure)?:
                    reason = SystemVoiceReason(failure)
                case nil:
                    reason = .serviceError
                }
            }
            guard current == token else { return }
            loadingKey = nil
            source = .system(reason)
            // No voice for this language on the phone and no cloud voice: stay silent rather than read it in another
            // language's voice.
            guard route.steps.contains(.device) else {
                self.owner = nil
                return
            }
            FrenchSpeech.shared.speakAny(clean, language: locale, rate: synthRate(for: rate))
            isSpeaking = true
            watchPlayback(for: current)
        }
    }

    /// The tiers the server said are spent today (task #41): not asked again until the UTC day turns.
    @ObservationIgnored private var allowance = VoiceAllowanceMemory()

    /// Polls until the utterance `watched` started has stopped making sound, then
    /// clears `isSpeaking`. A newer utterance (or `stop()`) bumps the token and
    /// this watcher retires without touching the flag it no longer owns.
    private func watchPlayback(for watched: Int) {
        Task {
            while token == watched {
                try? await Task.sleep(nanoseconds: UInt64(Tuning.voicePlaybackPollInterval * 1_000_000_000))
                guard token == watched else { return }
                if player?.isPlaying == true { continue }
                if FrenchSpeech.shared.isSpeaking { continue }
                isSpeaking = false
                owner = nil
                return
            }
        }
    }

    /// Silence whichever voice is speaking and drop any clip still loading.
    func stop() {
        token += 1
        player?.stop()
        player = nil
        loadingKey = nil
        isSpeaking = false
        owner = nil
        FrenchSpeech.shared.stop()
    }

    @discardableResult
    private func play(_ data: Data, rate: Float) -> Bool {
        try? AVAudioSession.sharedInstance().setCategory(.playback, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
        do {
            let p = try AVAudioPlayer(data: data)
            p.enableRate = true
            p.rate = min(max(rate, Tuning.voicePlaybackRateRange.lowerBound), Tuning.voicePlaybackRateRange.upperBound)
            p.prepareToPlay()
            p.play()
            player = p
            return true
        } catch {
            return false
        }
    }

    /// Maps a playback-speed multiplier to an AVSpeechUtterance rate.
    private func synthRate(for rate: Float) -> Float {
        rate < 1.0 ? AVSpeechUtteranceDefaultSpeechRate * Tuning.slowSystemVoiceRateFactor : AVSpeechUtteranceDefaultSpeechRate
    }
}
