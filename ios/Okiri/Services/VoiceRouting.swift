//
//  VoiceRouting.swift
//  Okiri
//
//  Text-to-speech routed by cost (wave 5, task #41; docs/tts-routing.md, docs/costs-and-pricing.md §2.3, pass 3 notes
//  "ElevenLabs is the voice, used carefully"). A pure router decides, per utterance, which voices to try in order:
//
//  - the phone's own voice (AVSpeechSynthesizer, the best one installed for the language) for word taps, caption
//    replays and most learning cards, whenever that voice is good enough for the text's length;
//  - a SHARED LINE for fixed content (lesson lines, pack words, dialogues, story and news lines, hero moments): the same
//    text in the same voice is voiced once on the server, stored in Supabase Storage under its hash, and read by every
//    app from then on (free after the first ask);
//  - the cheap cloud voice for a per-learner sentence where quality matters (Kiri's replies, scene lines) and the
//    phone has no decent voice, on a paid plan, inside a daily allowance;
//  - the premium voice (ElevenLabs' quality model, per learner) only for premium Kiri on a plan that includes it.
//
//  Inputs: the surface, the language, the text's length, the device voice's quality, the learner's access (signed in,
//  paid layer, premium voice, kid-safe), the remote kill switches and what is already cached. Output: the ordered steps
//  the player tries; the phone's own voice is always the last resort when it has one for the language.
//
//  `SharedLineKey` computes the stored line's path exactly as the server does (_shared/tts_routing.ts), with its own
//  SHA-256 so the key is the same on every platform. View-free and Foundation-only.
//

import Foundation

// MARK: - Inputs

/// The best device voice installed for a language, as AVSpeechSynthesisVoice reports it.
nonisolated enum DeviceVoiceQuality: Int, Codable, Comparable, CaseIterable, Sendable {
    /// No voice for the language at all.
    case none = 0
    /// The compact default voice: robotic on sentences.
    case basic = 1
    /// An enhanced voice the learner downloaded in Settings.
    case enhanced = 2
    /// A premium (Siri-grade) voice the learner downloaded in Settings.
    case premium = 3

    static func < (a: DeviceVoiceQuality, b: DeviceVoiceQuality) -> Bool { a.rawValue < b.rawValue }
}

/// Where a line is spoken from. It decides whether the text is the same for everyone (and so may be stored and shared)
/// and how much its quality matters.
nonisolated enum VoiceSurface: String, CaseIterable, Codable, Sendable {
    /// A tapped word or short phrase (a gloss, a looked-up term).
    case wordTap
    /// A caption line replayed from a video (YouTube text: never stored, so never shared).
    case captionReplay
    /// An authored line on a learning card (gap cards, review cards, quick checks, examples).
    case learningCard
    /// A micro-lesson or course line, a "Say it" target, a teaching example.
    case lessonLine
    /// A pack's word or phrase.
    case packWord
    /// A line of an authored listening dialogue.
    case dialogueLine
    /// A line of a shared original: an A1 story, a news or discover piece (level versions are shared, not personal).
    case storyLine
    /// A whole shared article or story read aloud.
    case readAloud
    /// A fixed hero line (a first-session greeting, a milestone): voiced once with the quality model.
    case heroMoment
    /// Kiri's spoken reply (written for this learner).
    case kiriReply
    /// A Talk or Text scene character's line (written for this learner).
    case sceneLine
    /// The learner's own text (translator input) or anything unclassified: never stored.
    case personal

    /// The same text for every learner: it may be voiced once and stored for everyone.
    var isFixedContent: Bool {
        switch self {
        case .wordTap, .learningCard, .lessonLine, .packWord, .dialogueLine, .storyLine, .readAloud, .heroMoment:
            return true
        case .captionReplay, .kiriReply, .sceneLine, .personal:
            return false
        }
    }

    /// Fixed content whose stored line is tried before the device voice (quality matters and the cost is paid once).
    var prefersSharedLine: Bool {
        switch self {
        case .lessonLine, .packWord, .dialogueLine, .storyLine, .readAloud, .heroMoment: return true
        default: return false
        }
    }

    /// The premium voice may speak it (premium Kiri only).
    var allowsPremium: Bool { self == .kiriReply }
}

/// What the learner may use.
nonisolated struct VoiceAccess: Equatable, Sendable {
    /// A session token exists: the proxy (voicing, cloud tiers) can be called. Guests only read stored lines.
    var signedIn: Bool
    /// The plan opens the paid layer (the cheap cloud voice for per-learner text).
    var paidLayer: Bool
    /// The plan includes premium voice minutes (Max).
    var premiumVoice: Bool
    /// Kid-safe voices only (Okiri Kids, under-18 speaking): the device voice, never a cloud voice.
    var kidSafe: Bool = false

    static let guest = VoiceAccess(signedIn: false, paidLayer: false, premiumVoice: false)
}

/// The remote kill switches (remote config `features`; each defaults on).
nonisolated struct VoiceSwitches: Equatable, Sendable {
    var cloud: Bool = true
    var sharedCache: Bool = true
    var premium: Bool = true

    static let allOn = VoiceSwitches()

    /// The switches as the remote config sets them.
    init(cloud: Bool = true, sharedCache: Bool = true, premium: Bool = true) {
        self.cloud = cloud
        self.sharedCache = sharedCache
        self.premium = premium
    }

    init(_ config: RemoteConfig) {
        self.init(cloud: config.feature(Tuning.ttsRemoteFeatureCloud, default: true),
                  sharedCache: config.feature(Tuning.ttsRemoteFeatureSharedCache, default: true),
                  premium: config.feature(Tuning.ttsRemoteFeaturePremium, default: true))
    }
}

nonisolated struct VoiceRouteRequest: Equatable, Sendable {
    var surface: VoiceSurface
    /// The language's base code ("fr", "xx").
    var languageCode: String
    /// The text's length in characters (after trimming).
    var textLength: Int
    var device: DeviceVoiceQuality
    var access: VoiceAccess
    var switches: VoiceSwitches = .allOn
    /// The stored line is already on this phone (free and instant).
    var sharedLineOnDevice: Bool = false
    /// The server said today that the cheap cloud voice's allowance is spent.
    var standardExhausted: Bool = false
    /// The server said today that the premium allowance is spent.
    var premiumExhausted: Bool = false
}

// MARK: - Output

/// One way to voice a line.
nonisolated enum VoiceTier: String, CaseIterable, Codable, Sendable {
    /// The phone's own voice.
    case device
    /// The stored shared line (read from Storage; voiced on the server first when `VoiceRoute.voicesSharedLine`).
    case sharedLine
    /// The cheap cloud voice, per learner, never stored.
    case cloudStandard
    /// The quality cloud voice, per learner (premium Kiri).
    case cloudPremium

    /// The tts-proxy `tier` value (nil for the device).
    var wireName: String? {
        switch self {
        case .device: return nil
        case .sharedLine: return Tuning.ttsTierShared
        case .cloudStandard: return Tuning.ttsTierStandard
        case .cloudPremium: return Tuning.ttsTierPremium
        }
    }
}

nonisolated struct VoiceRoute: Equatable, Sendable {
    /// The voices to try, in order; the first that produces audio speaks. Empty: nothing can voice this line.
    var steps: [VoiceTier]
    /// A shared line missing from Storage may be voiced on the server (signed in, cloud on); else it is only read.
    var voicesSharedLine: Bool

    var first: VoiceTier? { steps.first }
}

// MARK: - The router

nonisolated enum VoiceRouter {
    /// Whether the device voice is good enough for this text in this language.
    static func deviceIsGood(_ quality: DeviceVoiceQuality, textLength: Int, languageCode: String) -> Bool {
        let short = textLength <= Tuning.ttsShortTextMaxChars
        let needed = short ? Tuning.ttsDeviceQualityForShortText : Tuning.ttsDeviceQualityForSentences
        if quality >= needed { return true }
        return short && quality == .basic && Tuning.ttsBasicVoiceAcceptableLanguages.contains(languageCode)
    }

    static func route(_ r: VoiceRouteRequest) -> VoiceRoute {
        let hasDevice = r.device != .none
        guard r.textLength > 0 else { return VoiceRoute(steps: [], voicesSharedLine: false) }
        // Kid-safe: the phone's own voice only (no cloud voice's terms cover minors).
        if r.access.kidSafe { return VoiceRoute(steps: hasDevice ? [.device] : [], voicesSharedLine: false) }

        let deviceGood = deviceIsGood(r.device, textLength: r.textLength, languageCode: r.languageCode)
        let fitsCloud = r.textLength <= Tuning.ttsCloudMaxChars
        let cloudOn = r.switches.cloud && fitsCloud
        let readShared = r.surface.isFixedContent && r.switches.sharedCache && fitsCloud
        let voiceShared = readShared && cloudOn && r.access.signedIn
        let standard = cloudOn && r.access.signedIn && r.access.paidLayer && !r.standardExhausted
        let premium = cloudOn && r.switches.premium && r.access.signedIn && r.access.premiumVoice
            && r.surface.allowsPremium && !r.premiumExhausted

        var steps: [VoiceTier] = []
        if r.surface.isFixedContent {
            // A stored line is free: try it first when the surface wants quality, when it is already on the phone,
            // or when the phone has no decent voice for this text.
            if readShared && (r.surface.prefersSharedLine || r.sharedLineOnDevice || !deviceGood) {
                steps.append(.sharedLine)
            }
            // Fixed text that cannot be shared (too long, sharing off) and no decent device voice: the cheap voice.
            if !readShared && !deviceGood && standard { steps.append(.cloudStandard) }
        } else {
            if premium { steps.append(.cloudPremium) }
            if !deviceGood && standard { steps.append(.cloudStandard) }
        }
        if hasDevice { steps.append(.device) }
        return VoiceRoute(steps: steps, voicesSharedLine: voiceShared && steps.contains(.sharedLine))
    }
}

// MARK: - The shared line's key

/// The stored line's key and path, computed exactly as the server does (`sharedLineKey`, _shared/tts_routing.ts):
/// SHA-256 of "okiri-tts-v1\n<lang>\n<voice>\n<normalised text>", stored at "<version>/<lang>/<voice>/<hex>.mp3".
nonisolated enum SharedLineKey {
    /// Whitespace folded to one space (the same explicit list as the server's, code point for code point).
    static let spaces: Set<UInt32> = [
        0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x20, 0x85, 0xA0, 0x1680,
        0x2000, 0x2001, 0x2002, 0x2003, 0x2004, 0x2005, 0x2006, 0x2007, 0x2008, 0x2009, 0x200A,
        0x2028, 0x2029, 0x202F, 0x205F, 0x3000, 0xFEFF,
    ]

    /// NFC, every whitespace run one space, trimmed (the text a line is keyed and voiced by).
    static func normalize(_ text: String) -> String {
        var out = String.UnicodeScalarView()
        var pendingSpace = false
        for scalar in text.precomposedStringWithCanonicalMapping.unicodeScalars {
            if spaces.contains(scalar.value) {
                pendingSpace = !out.isEmpty
                continue
            }
            if pendingSpace { out.append(" ") }
            pendingSpace = false
            out.append(scalar)
        }
        return String(out)
    }

    /// The base language code a key uses ("fr-FR" → "fr").
    static func languageCode(_ tag: String) -> String {
        let lower = tag.trimmingCharacters(in: .whitespaces).lowercased()
        return String(lower.split(whereSeparator: { $0 == "-" || $0 == "_" }).first ?? "")
    }

    /// The hex SHA-256 of an already normalised text.
    static func hash(language: String, voice: String, normalizedText: String) -> String {
        SHA256Hex.hex(Array("okiri-tts-v1\n\(language)\n\(voice)\n\(normalizedText)".utf8))
    }

    /// The object's path inside the bucket.
    static func path(language: String, voice: String, text: String, version: String = Tuning.ttsSharedCacheVersion) -> String {
        let lang = languageCode(language)
        return "\(version)/\(lang)/\(voice)/\(hash(language: lang, voice: voice, normalizedText: normalize(text))).mp3"
    }

    /// The public URL every app reads the line from (no token needed), or nil without a project URL.
    static func publicURL(projectURL: String, path: String) -> URL? {
        let base = projectURL.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !base.isEmpty, URL(string: base)?.host != nil else { return nil }
        let trimmed = base.hasSuffix("/") ? String(base.dropLast()) : base
        return URL(string: "\(trimmed)/\(Tuning.ttsStoragePublicPath)/\(Tuning.ttsSharedCacheBucket)/\(path)")
    }
}

/// A small, dependency-free SHA-256 (FIPS 180-4), so the shared key is identical on every platform and in tests.
nonisolated enum SHA256Hex {
    private static let k: [UInt32] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
        0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
        0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
        0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
        0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
        0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
        0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
    ]

    private static func rotr(_ x: UInt32, _ n: UInt32) -> UInt32 { (x >> n) | (x << (32 - n)) }

    static func digest(_ message: [UInt8]) -> [UInt8] {
        var h: [UInt32] = [0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19]
        var data = message
        let bitLength = UInt64(message.count) &* 8
        data.append(0x80)
        while data.count % 64 != 56 { data.append(0) }
        for shift in stride(from: 56, through: 0, by: -8) { data.append(UInt8(truncatingIfNeeded: bitLength >> UInt64(shift))) }
        var w = [UInt32](repeating: 0, count: 64)
        for chunk in stride(from: 0, to: data.count, by: 64) {
            for i in 0..<16 {
                let b = chunk + i * 4
                w[i] = UInt32(data[b]) << 24 | UInt32(data[b + 1]) << 16 | UInt32(data[b + 2]) << 8 | UInt32(data[b + 3])
            }
            for i in 16..<64 {
                let s0 = rotr(w[i - 15], 7) ^ rotr(w[i - 15], 18) ^ (w[i - 15] >> 3)
                let s1 = rotr(w[i - 2], 17) ^ rotr(w[i - 2], 19) ^ (w[i - 2] >> 10)
                w[i] = w[i - 16] &+ s0 &+ w[i - 7] &+ s1
            }
            var a = h[0], b = h[1], c = h[2], d = h[3], e = h[4], f = h[5], g = h[6], hh = h[7]
            for i in 0..<64 {
                let s1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25)
                let ch = (e & f) ^ (~e & g)
                let t1 = hh &+ s1 &+ ch &+ k[i] &+ w[i]
                let s0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22)
                let maj = (a & b) ^ (a & c) ^ (b & c)
                let t2 = s0 &+ maj
                hh = g; g = f; f = e; e = d &+ t1
                d = c; c = b; b = a; a = t1 &+ t2
            }
            h[0] = h[0] &+ a; h[1] = h[1] &+ b; h[2] = h[2] &+ c; h[3] = h[3] &+ d
            h[4] = h[4] &+ e; h[5] = h[5] &+ f; h[6] = h[6] &+ g; h[7] = h[7] &+ hh
        }
        return h.flatMap { word in (0..<4).map { UInt8(truncatingIfNeeded: word >> UInt32(24 - $0 * 8)) } }
    }

    static func hex(_ message: [UInt8]) -> String {
        digest(message).map { byte in
            let digits = Array("0123456789abcdef")
            return String([digits[Int(byte >> 4)], digits[Int(byte & 0x0f)]])
        }.joined()
    }
}

// MARK: - The learner context the player routes with

/// What the router needs to know about the learner, read at speak time.
nonisolated struct VoiceRoutingContext: Equatable, Sendable {
    /// The target language's speech locale ("fr-FR"), nil when it has none.
    var ttsLocale: String?
    /// The target language's base code.
    var languageCode: String
    var access: VoiceAccess

    static let fallback = VoiceRoutingContext(ttsLocale: TargetLanguageConfig.default.ttsLocale,
                                              languageCode: TargetLanguageConfig.default.code, access: .guest)
}

/// Daily refusals the player remembers, so it stops asking a tier the server said is spent until the UTC day turns.
nonisolated struct VoiceAllowanceMemory: Equatable, Sendable {
    private(set) var standardSpentDay: String?
    private(set) var premiumSpentDay: String?

    static func utcDay(_ date: Date) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC") ?? .current
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    mutating func markSpent(_ tier: VoiceTier, now: Date) {
        switch tier {
        case .cloudStandard: standardSpentDay = Self.utcDay(now)
        case .cloudPremium: premiumSpentDay = Self.utcDay(now)
        default: break
        }
    }

    func isSpent(_ tier: VoiceTier, now: Date) -> Bool {
        switch tier {
        case .cloudStandard: return standardSpentDay == Self.utcDay(now)
        case .cloudPremium: return premiumSpentDay == Self.utcDay(now)
        default: return false
        }
    }
}

// MARK: - A cloud step's answer

/// What one cloud step of a route produced.
nonisolated enum RoutedVoiceFetch: Equatable, Sendable {
    case audio(Data)
    /// The server refused this tier for this learner today (the plan does not include it, or its daily allowance is
    /// spent): the next step speaks, and the player stops asking this tier until the UTC day turns.
    case refused
    case unavailable(MediaServiceFailure)

    /// A tts-proxy answer that means "not for you today" (403 `plan`, 429 `daily limit reached`), as opposed to a
    /// per-minute rate limit or a fault, which may clear on the next tap.
    static func isRefusal(statusCode: Int, body: Data) -> Bool {
        guard statusCode == 403 || statusCode == 429,
              let json = (try? JSONSerialization.jsonObject(with: body)) as? [String: Any],
              let error = json["error"] as? String else { return false }
        return error == "plan" || error == "daily limit reached"
    }
}
