//
//  ReverseVideos.swift
//  Okiri
//
//  Wave 5, reverse videos (pass 3 notes, 8 December 2026: "Native-language help: decided",
//  "Reverse videos: how they work"), the device half. Pure and view-free; `FeedModel` calls these.
//
//   • A reverse card is familiar content in the learner's NATIVE language (famous scenes, viral
//     moments, trailers, sports moments) played with TARGET-language subtitles the server made once
//     per video and checked (`captions?…&variant=`). The server nominates it as source `reverse`
//     (`isTargetLanguageAudio == false`). It plays only with those subtitles: when none come back the
//     card is dropped, never shown with native lines. Every subtitle word taps like any caption; the
//     card shows the "EN → FR" badge (`FeedCardChrome.badges`) and "AI subtitles", and never a native
//     subtitle line.
//   • The share: the level's (first session ~35%, A1 ~25%, A2 ~15%, B1 ~7.5%, B2+ only if liked),
//     moved per learner by their likes, completed watches and fast skips on reverse cards
//     (`ReverseMemory`, on the device only, per target language) within
//     [`reverseMinMultiplier`, `reverseMaxMultiplier`]. It is sent with every pool request
//     (`reverseShare`; the server bounds it again) and applied on the device: a compose holds at most
//     the share of the recent window (`ReverseMix.candidates`) and tops up to it from the pool
//     (`ReverseMix.topUp`), with the bridge: a target-audio video on the same topic right after a
//     reverse card.
//
//  No target-language text here: the subtitle lines are the server's checked lines.
//

import Foundation

// MARK: - The card

nonisolated enum ReverseVideo {
    /// A reverse card: a video nominated by the `reverse` source whose audio is not the feed language.
    static func isReverse(_ item: FeedItem) -> Bool {
        guard let video = item.video, item.kind.isVideo, !video.isTargetLanguageAudio else { return false }
        return item.origin?.candidateSource == .reverse
    }

    /// The subtitle version a level reads: simple up to `reverseSimpleUpTo` (A2), natural above.
    static func variant(for level: CEFRLevel) -> String {
        level.order <= Tuning.reverseSimpleUpTo.order ? "simple" : "natural"
    }

    /// The label on a reverse card's subtitles, nil on every other card.
    static func subtitlesLabel(for item: FeedItem) -> String? {
        isReverse(item) ? Tuning.reverseAISubtitlesLabel : nil
    }
}

// MARK: - The learner's reverse memory (device only, per target language)

nonisolated struct ReverseMemory: Codable, Hashable, Sendable {
    /// Reverse cards left (decayed).
    var shown: Double = 0
    var liked: Double = 0
    var completed: Double = 0
    var skipped: Double = 0

    /// One signal on a reverse card. Leaving the card (a watch or a fast skip) counts it shown.
    mutating func record(_ signal: FeedSignal) {
        switch signal {
        case .watched(let fraction):
            decay()
            shown += 1
            if fraction >= Tuning.reverseCompletedFraction { completed += 1 }
        case .skippedFast:
            decay()
            shown += 1
            skipped += 1
        case .liked: liked += 1
        case .unliked: liked = max(0, liked - 1)
        default: break
        }
    }

    private mutating func decay() {
        let d = min(1, max(0, Tuning.reverseMemoryDecay))
        shown *= d
        liked *= d
        completed *= d
        skipped *= d
    }

    /// The learner's multiplier on the level's share: 1 with no evidence, up with likes and completed
    /// watches, down with fast skips, shrunk toward 1 by `reverseMemoryPrior`, within the bounds.
    var multiplier: Double {
        let evidence = shown + liked
        guard evidence > 0 else { return 1 }
        let score = (Tuning.reverseLikeWeight * liked + Tuning.reverseCompleteWeight * completed
                     - Tuning.reverseSkipWeight * skipped) / max(1, shown)
        let shrink = evidence / (evidence + max(0, Tuning.reverseMemoryPrior))
        let raw = 1 + score * shrink
        return min(Tuning.reverseMaxMultiplier, max(Tuning.reverseMinMultiplier, raw.isFinite ? raw : 1))
    }

    /// Whether the learner has liked reverse videos (B2+ get a small share only then).
    var likesThem: Bool { liked >= 1 }

    // MARK: Persistence (device only, per language; the context memory's pattern)

    static func storageKey(language code: String) -> String { "ff.reverseMemory.v1.\(code)" }

    static func load(language code: String, defaults: UserDefaults) -> ReverseMemory {
        guard let data = defaults.data(forKey: storageKey(language: code)),
              let memory = try? JSONDecoder().decode(ReverseMemory.self, from: data) else { return ReverseMemory() }
        return memory
    }

    func save(language code: String, defaults: UserDefaults) {
        guard let data = try? JSONEncoder().encode(self) else { return }
        defaults.set(data, forKey: Self.storageKey(language: code))
    }

    static func reset(language code: String, defaults: UserDefaults) {
        defaults.removeObject(forKey: storageKey(language: code))
    }
}

// MARK: - The mix

nonisolated enum ReverseMix {
    /// The level's (or first-open stage's) share before the learner's adjustment.
    static func baseShare(level: CEFRLevel, firstOpenStage: Int?) -> Double {
        if let stage = firstOpenStage, !Tuning.reverseStarterStageShares.isEmpty {
            let i = min(max(0, stage), Tuning.reverseStarterStageShares.count - 1)
            return Tuning.reverseStarterStageShares[i]
        }
        return Tuning.reverseLevelShares[level] ?? 0
    }

    /// This learner's share: the base × their multiplier; at a level with no base (B2+), the liked share
    /// only when they liked reverse videos. 0 when the native language is the feed's own.
    static func targetShare(level: CEFRLevel, firstOpenStage: Int?, memory: ReverseMemory,
                            nativeCode: String, targetCode: String) -> Double {
        guard !nativeCode.isEmpty, nativeCode.lowercased() != targetCode.lowercased() else { return 0 }
        let base = baseShare(level: level, firstOpenStage: firstOpenStage)
        if base <= 0 { return memory.likesThem ? Tuning.reverseLikedShare : 0 }
        return min(1, max(0, base * memory.multiplier))
    }

    /// Reverse cards the recent window may still take: at most the share of the last
    /// `reverseShareWindow` content cards, at most `reverseMaxPerCompose` per compose.
    static func room(shown: [FeedItem], share: Double) -> Int {
        let window = max(1, Tuning.reverseShareWindow)
        let recent = shown.filter { $0.kind.isContent }.suffix(window)
        let already = recent.filter { ReverseVideo.isReverse($0) }.count
        let allowed = Int((max(0, share) * Double(window)).rounded())
        return max(0, min(Tuning.reverseMaxPerCompose, allowed - already))
    }

    /// The candidates one compose sees: every other card, plus at most `room` reverse cards (pool order).
    static func candidates(_ pool: [FeedItem], shown: [FeedItem], share: Double) -> [FeedItem] {
        guard pool.contains(where: { ReverseVideo.isReverse($0) }) else { return pool }
        var left = room(shown: shown, share: share)
        return pool.filter { item in
            guard ReverseVideo.isReverse(item) else { return true }
            guard left > 0 else { return false }
            left -= 1
            return true
        }
    }

    /// A composed run topped up toward the share: reverse cards from the pool (not already placed) go
    /// after every `1/share`-th content card until the window holds its share, and each placed reverse
    /// card may be followed by a target-audio video on the same topic (the bridge). Cards the run
    /// already has keep their order; nothing is removed.
    static func topUp(_ composed: [FeedItem], pool: [FeedItem], shown: [FeedItem], share: Double) -> [FeedItem] {
        guard share > 0 else { return composed }
        let placed = Set(composed.map(\.id))
        var spare = pool.filter { ReverseVideo.isReverse($0) && !placed.contains($0.id) }
        let present = composed.filter { ReverseVideo.isReverse($0) }.count
        var add = max(0, room(shown: shown, share: share) - present)
        var out: [FeedItem] = []
        let step = max(1, Int((1 / share).rounded()))
        var sinceReverse = shown.filter { $0.kind.isContent }.reversed().prefix { !ReverseVideo.isReverse($0) }.count
        for item in composed {
            out.append(item)
            guard item.kind.isContent else { continue }
            sinceReverse = ReverseVideo.isReverse(item) ? 0 : sinceReverse + 1
            if add > 0, sinceReverse >= step, !spare.isEmpty {
                out.append(spare.removeFirst())
                add -= 1
                sinceReverse = 0
            }
        }
        return Tuning.reverseBridgeEnabled ? bridged(out, pool: pool) : out
    }

    /// After each reverse card whose next card is not on its topic, a target-audio video on the same
    /// topic from the pool (never one already placed), at most `reverseBridgeMaxPerCompose`.
    static func bridged(_ run: [FeedItem], pool: [FeedItem]) -> [FeedItem] {
        var used = Set(run.map(\.id))
        var bridges = max(0, Tuning.reverseBridgeMaxPerCompose)
        var out: [FeedItem] = []
        for (index, item) in run.enumerated() {
            out.append(item)
            guard bridges > 0, ReverseVideo.isReverse(item) else { continue }
            if index + 1 < run.count, isBridge(run[index + 1], after: item) { continue }
            guard let bridge = pool.first(where: { !used.contains($0.id) && isBridge($0, after: item) }) else { continue }
            out.append(bridge)
            used.insert(bridge.id)
            bridges -= 1
        }
        return out
    }

    /// A bridge: a target-audio video on the reverse card's topic.
    static func isBridge(_ candidate: FeedItem, after reverse: FeedItem) -> Bool {
        guard let video = candidate.video, candidate.kind.isVideo, video.isTargetLanguageAudio,
              !ReverseVideo.isReverse(candidate) else { return false }
        if candidate.topic == reverse.topic { return true }
        let nodes = Set(reverse.topics.map(\.id))
        return !nodes.isEmpty && candidate.topics.contains { nodes.contains($0.id) }
    }
}

// MARK: - The AI subtitles (`captions?videoId=&lang=&variant=`, public key, no sign-in)

nonisolated enum ReverseSubtitles {
    /// `<base>/captions?videoId=…&lang=…&variant=…`.
    static func url(base: String, videoId: String, lang: String, variant: String) -> URL? {
        let trimmed = base.hasSuffix("/") ? String(base.dropLast()) : base
        guard var components = URLComponents(string: "\(trimmed)/\(Tuning.captionsFunction)") else { return nil }
        components.queryItems = [URLQueryItem(name: "videoId", value: videoId), URLQueryItem(name: "lang", value: lang),
                                 URLQueryItem(name: "variant", value: variant)]
        return components.url
    }

    /// The public request: the project key in `apikey` (and as the bearer for a legacy JWT key).
    static func request(base: String, key: String, videoId: String, lang: String, variant: String) -> URLRequest? {
        guard !key.isEmpty, YouTubeVideoID.isValid(videoId), let url = url(base: base, videoId: videoId, lang: lang, variant: variant) else {
            return nil
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = Tuning.reverseSubtitlesTimeout
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(key, forHTTPHeaderField: "apikey")
        if key.hasPrefix("eyJ") { request.setValue("Bearer \(key)", forHTTPHeaderField: "Authorization") }
        return request
    }

    /// Only the checked track for this video and language. A natural request can use the simpler track.
    static func lines(statusCode: Int, data: Data, lang: String, videoId: String, variant: String = "simple") -> [TranscriptSegment] {
        guard statusCode == 200, let reply = try? JSONDecoder().decode(Reply.self, from: data),
              reply.status == "ok", reply.source == "ai", reply.videoId == videoId,
              reply.lang.lowercased() == lang.lowercased(), reply.trackLang.lowercased() == lang.lowercased(),
              variant == "simple" || variant == "natural",
              reply.variant == variant || reply.variant == "simple" else { return [] }
        return (reply.segments ?? []).enumerated().compactMap { index, seg in
            let text = seg.text.trimmingCharacters(in: .whitespacesAndNewlines)
            let line = TranscriptSegment(id: seg.id ?? "ai-\(videoId)-\(index)", text: text, start: seg.start,
                                         duration: seg.duration, language: .target(code: lang))
            return usable(line, lang: lang) ? line : nil
        }
    }

    static func usable(_ line: TranscriptSegment, lang: String, durationSeconds: Int? = nil) -> Bool {
        line.language == .target(code: lang) && line.text.contains(where: \.isLetter)
            && line.start.isFinite && line.start >= 0 && line.duration.isFinite && line.duration > 0
            && (durationSeconds.map { line.start < Double($0) } ?? true)
    }

    /// The live fetch (no sign-in): empty when the build has no project, on any failure or none ready.
    static func fetch(videoId: String, lang: String, variant: String) async -> [TranscriptSegment] {
        let raw = OkiriBackend.url.trimmingCharacters(in: .whitespacesAndNewlines)
        let key = OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !raw.isEmpty, URL(string: raw)?.host != nil else { return [] }
        let base = "\(raw.hasSuffix("/") ? String(raw.dropLast()) : raw)/\(Tuning.proxyFunctionsPath)"
        guard let request = request(base: base, key: key, videoId: videoId, lang: lang, variant: variant) else { return [] }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else { return [] }
            return lines(statusCode: http.statusCode, data: data, lang: lang, videoId: videoId, variant: variant)
        } catch {
            return []
        }
    }

    private struct Reply: Decodable {
        struct Segment: Decodable {
            let id: String?
            let text: String
            let start: Double
            let duration: Double
        }
        let status: String
        let source: String
        let videoId: String
        let lang: String
        let trackLang: String
        let variant: String
        let segments: [Segment]?
    }
}
