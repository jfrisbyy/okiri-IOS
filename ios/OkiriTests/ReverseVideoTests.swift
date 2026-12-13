//
//  ReverseVideoTests.swift
//  OkiriTests
//
//  Wave 5, reverse videos and look-alike words first (pass 3 notes, 8 December 2026, "Native-language
//  help: decided", "Reverse videos: how they work"): the card, the learner's share and memory, the
//  compose cap, top-up and bridge, the AI-subtitle reply, the request field, FeedModel's reverse path,
//  and the computed look-alike ordering. French and the synthetic "xx". Every word and line here is
//  synthetic ("Alpha w1", "zorblat"), never target text a learner would see.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct ReverseVideoTests {
    private let now = EngineFixtures.now
    private let languages: [TargetLanguageConfig] = [.french, .synthetic()]

    private func video(_ id: String, reverse: Bool = false, topic: FeedTopic = .film, targetAudio: Bool = true) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(
            id: "yt:\(videoId)", kind: .short, topic: topic, level: nil, title: "t-\(id)",
            source: FeedSource(creator: "creator-\(id)", platform: .youtube, url: nil),
            video: FeedVideo(videoId: videoId, durationSeconds: 60, isShort: true, thumbnailUrl: "",
                             isTargetLanguageAudio: reverse ? false : targetAudio, requiresTargetTranscript: false))
        item.origin = FeedOrigin(source: reverse ? "reverse" : "interest", score: 0.5, propensity: 0.2)
        return item
    }

    private func news(_ id: String) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .B1, title: "t-\(id)",
                 source: FeedSource(creator: "outlet", platform: .news, url: nil))
    }

    // MARK: - The card

    @Test func aReverseCardIsANativeAudioVideoFromTheReverseSource() {
        #expect(ReverseVideo.isReverse(video("r1", reverse: true)))
        #expect(!ReverseVideo.isReverse(video("t1")), "an ordinary target-audio video")
        var targetAudio = video("r2", targetAudio: true)
        targetAudio.origin = FeedOrigin(source: "reverse", score: 0, propensity: 0)
        #expect(!ReverseVideo.isReverse(targetAudio), "the reverse source with target audio is not reverse")
        var otherSource = video("o1", targetAudio: false)
        otherSource.origin = FeedOrigin(source: "explore", score: 0, propensity: 0)
        #expect(!ReverseVideo.isReverse(otherSource), "other-audio clips from other sources keep their own path")
        #expect(ReverseVideo.subtitlesLabel(for: video("r3", reverse: true)) == Tuning.reverseAISubtitlesLabel)
        #expect(ReverseVideo.subtitlesLabel(for: video("t2")) == nil)
        #expect(ReverseVideo.variant(for: .A1) == "simple" && ReverseVideo.variant(for: .A2) == "simple")
        #expect(ReverseVideo.variant(for: .B1) == "natural" && ReverseVideo.variant(for: .C2) == "natural")
        // The badge from the card overhaul names the pair from the config's codes; the why line is honest.
        for language in languages {
            #expect(FeedReason.familiarWithSubtitles.line(language: language, kind: .short).contains(language.displayName))
            let badges = FeedCardChrome.badges(for: video("r4", reverse: true), nativeCode: "en", targetCode: language.code)
            #expect(badges.first == .reverse("EN → \(language.code.uppercased())"))
        }
    }

    // MARK: - The share

    @Test func theShareFollowsTheLevelAndTheFirstSessionsWithinBounds() {
        let none = ReverseMemory()
        for language in languages {
            let share = { (level: CEFRLevel, stage: Int?, memory: ReverseMemory) in
                ReverseMix.targetShare(level: level, firstOpenStage: stage, memory: memory, nativeCode: "en", targetCode: language.code)
            }
            #expect(share(.A1, 0, none) == 0.35, "the first session ~35%")
            #expect(share(.A1, nil, none) == 0.25)
            #expect(share(.A2, nil, none) == 0.15)
            #expect(share(.B1, nil, none) == 0.075)
            #expect(share(.B2, nil, none) == 0, "B2+ only if liked")
            var liked = ReverseMemory()
            liked.record(.liked)
            #expect(share(.B2, nil, liked) == Tuning.reverseLikedShare)
            #expect(ReverseMix.targetShare(level: .A1, firstOpenStage: nil, memory: none, nativeCode: language.code,
                                           targetCode: language.code) == 0, "never when the native language is the target")
        }
    }

    @Test func skipsLowerAndLikesRaiseTheShareWithinItsBounds() {
        var skipper = ReverseMemory()
        for _ in 0..<40 { skipper.record(.skippedFast) }
        #expect(skipper.multiplier == Tuning.reverseMinMultiplier, "floored")
        var fan = ReverseMemory()
        for _ in 0..<40 {
            fan.record(.watched(fraction: 1))
            fan.record(.liked)
        }
        #expect(fan.multiplier == Tuning.reverseMaxMultiplier, "capped")
        var one = ReverseMemory()
        one.record(.skippedFast)
        #expect(one.multiplier < 1 && one.multiplier > Tuning.reverseMinMultiplier, "one skip moves it a little (shrunk)")
        #expect(ReverseMemory().multiplier == 1)
        var ignored = ReverseMemory()
        ignored.record(.lookedUpWord)
        #expect(ignored == ReverseMemory(), "a word tap is not taste")

        let scratch = ScratchDefaults()
        fan.save(language: "xx", defaults: scratch.defaults)
        #expect(ReverseMemory.load(language: "xx", defaults: scratch.defaults) == fan)
        #expect(ReverseMemory.load(language: "fr", defaults: scratch.defaults) == ReverseMemory(), "per target language")
        ReverseMemory.reset(language: "xx", defaults: scratch.defaults)
        #expect(ReverseMemory.load(language: "xx", defaults: scratch.defaults) == ReverseMemory())
    }

    // MARK: - The mix

    @Test func aComposeIsCappedAtTheShareAndToppedUpToIt() {
        let pool = (0..<10).map { video("r\($0)", reverse: true) } + (0..<20).map { video("t\($0)") }
        // 25% of a 20-card window: 5 reverse cards, at most `reverseMaxPerCompose` per compose.
        let capped = ReverseMix.candidates(pool, shown: [], share: 0.25)
        #expect(capped.filter { ReverseVideo.isReverse($0) }.count == min(5, Tuning.reverseMaxPerCompose))
        #expect(capped.filter { !ReverseVideo.isReverse($0) }.count == 20, "nothing else is touched")
        let shownFull = (0..<5).map { video("s\($0)", reverse: true) }
        #expect(ReverseMix.room(shown: shownFull, share: 0.25) == 0, "the window already holds its share")
        #expect(ReverseMix.candidates(pool, shown: shownFull, share: 0.25).allSatisfy { !ReverseVideo.isReverse($0) })

        // A composed run with no reverse card is topped up every 1/share content cards.
        let composed = (0..<8).map { video("c\($0)", topic: .sports) }
        let topped = ReverseMix.topUp(composed, pool: pool, shown: [], share: 0.25)
        let reverse = topped.filter { ReverseVideo.isReverse($0) }
        #expect(reverse.count >= 1 && reverse.count <= Tuning.reverseMaxPerCompose)
        #expect(Array(topped.filter { !ReverseVideo.isReverse($0) && $0.topic == .sports }.map(\.id)) == composed.map(\.id),
                "the composed cards keep their order")
        #expect(Set(topped.map(\.id)).count == topped.count, "no card twice")
        #expect(ReverseMix.topUp(composed, pool: pool, shown: [], share: 0) == composed)
    }

    @Test func aReverseCardIsBridgedToATargetAudioVideoOnItsTopic() {
        let rev = video("rv", reverse: true, topic: .sports)
        let onTopic = video("sp", topic: .sports)
        let offTopic = video("mu", topic: .music)
        let run = ReverseMix.bridged([rev, offTopic], pool: [offTopic, onTopic])
        #expect(run.map(\.id) == [rev.id, onTopic.id, offTopic.id], "the bridge follows the reverse card")
        #expect(ReverseMix.bridged([rev, onTopic], pool: [onTopic]).count == 2, "already bridged: nothing added")
        #expect(!ReverseMix.isBridge(video("rv2", reverse: true, topic: .sports), after: rev), "never another reverse card")
        #expect(!ReverseMix.isBridge(news("n"), after: rev))
    }

    // MARK: - The AI subtitles

    @Test func theAISubtitleReplyIsReadOnlyForTheAskedLanguage() throws {
        for language in languages {
            let body: [String: Any] = [
                "status": "ok", "source": "ai", "lang": language.code, "trackLang": language.code,
                "videoId": "AAAAAAAAAAA", "variant": "simple", "label": "AI subtitles",
                "segments": [["id": "a0", "text": "Alpha w1", "start": 1.0, "duration": 2.0], ["text": "  ", "start": 3, "duration": 1]],
            ]
            let data = try JSONSerialization.data(withJSONObject: body)
            let lines = ReverseSubtitles.lines(statusCode: 200, data: data, lang: language.code, videoId: "AAAAAAAAAAA")
            #expect(lines.allSatisfy { $0.language == .target(code: language.code) }, "AI lines are tagged with the feed language")
            #expect(lines.map(\.text) == ["Alpha w1"] && lines.first?.start == 1 && lines.first?.duration == 2)
            #expect(ReverseSubtitles.lines(statusCode: 200, data: data, lang: language.code,
                                           videoId: "AAAAAAAAAAA", variant: "natural") == lines)
            for (field, value) in [("videoId", "BBBBBBBBBBB"), ("trackLang", "en"), ("variant", "natural"), ("source", "native")] {
                var wrong = body
                wrong[field] = value
                let invalid = try JSONSerialization.data(withJSONObject: wrong)
                #expect(ReverseSubtitles.lines(statusCode: 200, data: invalid, lang: language.code,
                                               videoId: "AAAAAAAAAAA", variant: "simple").isEmpty)
            }
            #expect(ReverseSubtitles.lines(statusCode: 200, data: data, lang: language.code == "xx" ? "fr" : "xx", videoId: "AAAAAAAAAAA").isEmpty,
                    "lines in another language are no lines")
            #expect(ReverseSubtitles.lines(statusCode: 404, data: data, lang: language.code, videoId: "AAAAAAAAAAA").isEmpty)
            let none = try JSONSerialization.data(withJSONObject: ["status": "none", "source": "ai", "lang": language.code, "segments": []])
            #expect(ReverseSubtitles.lines(statusCode: 200, data: none, lang: language.code, videoId: "AAAAAAAAAAA").isEmpty)
            let native = try JSONSerialization.data(withJSONObject: ["status": "ok", "source": "native", "lang": language.code,
                                                                     "segments": [["text": "Alpha", "start": 0, "duration": 1]]])
            #expect(ReverseSubtitles.lines(statusCode: 200, data: native, lang: language.code, videoId: "AAAAAAAAAAA").isEmpty,
                    "only the AI version is a reverse card's subtitles")
            let url = try #require(ReverseSubtitles.url(base: "https://p.example/functions/v1/", videoId: "AAAAAAAAAAA",
                                                        lang: language.code, variant: "natural"))
            #expect(url.absoluteString == "https://p.example/functions/v1/\(Tuning.captionsFunction)?videoId=AAAAAAAAAAA&lang=\(language.code)&variant=natural")
            #expect(ReverseSubtitles.request(base: "https://p.example", key: "", videoId: "AAAAAAAAAAA", lang: language.code, variant: "simple") == nil)
        }
    }

    @Test func theRequestCarriesTheLearnersShare() throws {
        for language in languages {
            var inputs = PoolFeedInputs(requestId: "6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10", language: language, nativeLanguageCode: "en",
                                        level: .A2, taste: FeedTaste())
            #expect(PoolFeedRequests.request(inputs)?.reverseShare == nil, "absent: the server's default")
            inputs.reverseShare = 0.12
            let request = try #require(PoolFeedRequests.request(inputs))
            #expect(request.reverseShare == 0.12)
            let json = try #require(JSONSerialization.jsonObject(with: JSONEncoder().encode(request)) as? [String: Any])
            #expect(json["reverseShare"] as? Double == 0.12)
            inputs.reverseShare = 7
            #expect(PoolFeedRequests.request(inputs)?.reverseShare == 1, "clamped")
        }
        #expect(FeedCandidateSource(rawValue: "reverse") == .reverse)
    }

    // MARK: - FeedModel

    private func sources(pages: [[FeedItem]], reverseLines: [TranscriptSegment], asked: ReverseAskLog) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page < pages.count ? pages[request.page] : []
                batch.newsFailure = request.page == 0 ? .notConfigured : nil
                return batch
            },
            transcript: { _ in .noCaptions },
            reverseSubtitles: { videoId, lang, variant in
                asked.append("\(videoId)/\(lang)/\(variant)")
                return reverseLines
            }
        )
    }

    @Test func releaseRejectsReverseSupplyEvenWhenACachedRolloutIsFullyOn() async throws {
        var raw = RemoteConfig.defaults
        raw.storeMode = false
        raw.switches["reverse_videos"] = true
        raw.rollouts["reverse_videos"] = RolloutRule(on: true, pct: 100)
        let context = RolloutContext(language: "fr", installId: "fixture")
        let release = raw.effective(channel: .testFlight, reverseEnabledInBuild: false)
        #expect(!release.resolved(for: context).isOn(.reverseVideos))
        #expect(!release.storeMode && release.isOn(.captionsOverlay))
        #expect(raw.effective(channel: .development, reverseEnabledInBuild: true).isOn(.reverseVideos))
        let rev = video("rev", reverse: true)
        let plain = video("plain")
        let asked = ReverseAskLog()
        let model = FeedModel(store: EngineFixtures.store(),
                              sources: sources(pages: [[rev, plain, news("lead")]], reverseLines: [], asked: asked), seed: 3)
        model.remoteConfig = { release }
        await model.load(now: now)
        #expect(model.composeReverseShare == 0)
        #expect(model.item(id: rev.id) == nil && !model.canMountPlayer(for: rev))
        #expect(model.item(id: plain.id) != nil)
        await model.prepareClip(for: rev)
        #expect(asked.values.isEmpty)
    }

    @Test func aReverseCardPlaysWithItsAISubtitlesOrNotAtAll() async throws {
        for withLines in [true, false] {
            let store = EngineFixtures.store()
            let lead = news("lead")
            let rev = video("rev", reverse: true)
            let plain = video("plain")
            let lines = withLines ? [TranscriptSegment(id: "a0", text: "Alpha w1", start: 0.5, duration: 2)] : []
            let asked = ReverseAskLog()
            let model = FeedModel(store: store, sources: sources(pages: [[lead, rev, plain]], reverseLines: lines, asked: asked), seed: 3)
            await model.load(now: now)
            let shown = try #require(model.items.first { $0.kind.isContent })
            model.cardDidAppear(shown, now: now)
            guard let placed = model.item(id: rev.id) else {
                Issue.record("the reverse card was composed in (A-level share)")
                continue
            }
            await model.prepareClip(for: placed)
            #expect(asked.values == ["\(rev.video!.videoId)/fr/\(ReverseVideo.variant(for: store.learnerLevel))"],
                    "the feed language and the level's version")
            if withLines {
                #expect(model.subtitleSegments(for: placed) == lines, "the checked target lines, tappable like any caption")
                #expect(model.preparationState(for: placed) == .ready)
            } else {
                #expect(model.preparationState(for: placed) == .unavailable, "never played without target subtitles")
                #expect(model.subtitleSegments(for: placed) == nil, "and never with other lines")
                if placed.id != shown.id { #expect(model.item(id: rev.id) == nil, "a card ahead of the learner leaves the feed") }
            }
        }
    }

    @Test func reversePlaybackRequiresTheOverlayAndBothRollouts() async {
        let rev = video("rev", reverse: true)
        let lines = [TranscriptSegment(id: "a0", text: "Alpha w1", start: 1, duration: 2)]
        let inputs = PoolFeedInputs(requestId: "6f1c2a7e-0b4d-4c39-9a51-2e8f7d3b9c10", language: .french,
                                    nativeLanguageCode: "en", level: .A1, taste: FeedTaste())
        for name in [RemoteSwitch.reverseVideos, .captionsOverlay] {
            let asked = ReverseAskLog()
            let model = FeedModel(store: EngineFixtures.store(), sources: sources(pages: [], reverseLines: lines, asked: asked), seed: 4)
            var disabled = RemoteConfig.defaults
            disabled.switches[name.rawValue] = false
            model.remoteConfig = { disabled }
            #expect(!RemoteKillSwitches.allows(rev, config: disabled))
            #expect(RemoteKillSwitches.allows(video("plain"), config: disabled))
            #expect(model.reverseShare(for: inputs) == 0)
            await model.prepareClip(for: rev)
            #expect(asked.values.isEmpty && !model.canMountPlayer(for: rev))

            let next = video("rev2", reverse: true)
            model.remoteConfig = { .defaults }
            await model.prepareClip(for: next)
            #expect(model.canMountPlayer(for: next))
            var narrowed = RemoteConfig.defaults
            narrowed.rollouts[name.rawValue] = RolloutRule(on: false, pct: 0)
            model.remoteConfig = { narrowed }
            #expect(model.reverseShare(for: inputs) == 0 && model.composeReverseShare == 0)
            #expect(!model.canMountPlayer(for: next), "a switch change also applies to prepared cards")
        }
    }

    @Test func unusableReverseLinesNeverMountAPlayer() async {
        for line in [
            TranscriptSegment(id: "a0", text: "Alpha", start: 0, duration: 2, language: .english),
            TranscriptSegment(id: "a0", text: "  ", start: 0, duration: 2),
            TranscriptSegment(id: "a0", text: "Alpha", start: 60, duration: 2),
            TranscriptSegment(id: "a0", text: "Alpha", start: 0, duration: 0)
        ] {
            let rev = video("rev", reverse: true)
            let model = FeedModel(store: EngineFixtures.store(),
                                  sources: sources(pages: [], reverseLines: [line], asked: ReverseAskLog()), seed: 4)
            await model.prepareClip(for: rev)
            #expect(model.preparationState(for: rev) == .unavailable)
            #expect(!model.canMountPlayer(for: rev))
        }
    }

    @Test func signalsOnReverseCardsMoveTheLearnersShare() async throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        let rev = video("rev", reverse: true)
        let model = FeedModel(store: store, sources: sources(pages: [[news("lead"), rev]], reverseLines: [], asked: ReverseAskLog()), seed: 4)
        await model.load(now: now)
        let before = model.composeReverseShare
        for _ in 0..<6 { model.record(.skippedFast, for: rev, now: now) }
        model.record(.skippedFast, for: video("plain"), now: now)
        #expect(model.reverseMemory.skipped > 0)
        #expect(model.composeReverseShare <= before, "skips lower it")
        model.resetReverseMemory()
        #expect(model.reverseMemory == ReverseMemory())
    }

    // MARK: - Look-alike words first

    @Test func lookAlikesAreComputedFromTheGlossNeverAList() {
        #expect(LookAlikeWords.isLookAlike(target: "la zorblat", gloss: "the zorblat"))
        #expect(LookAlikeWords.isLookAlike(target: "zorblatte", gloss: "zorblat (masculine)"), "close spelling, accents folded, notes ignored")
        #expect(LookAlikeWords.isLookAlike(target: "zórblat", gloss: "zorblat"))
        #expect(!LookAlikeWords.isLookAlike(target: "quimbo", gloss: "zorblat"))
        #expect(!LookAlikeWords.isLookAlike(target: "le", gloss: "le"), "short words never count")
        #expect(!LookAlikeWords.isLookAlike(target: "ζορμπλατ", gloss: "zorblat"), "another script has none")
        #expect(LookAlikeWords.similarity("abcd", "abcd") == 1 && LookAlikeWords.similarity("abcd", "wxyz") == 0)
        for language in languages {
            #expect(LookAlikeWords.applies(level: .A1, nativeCode: "en", targetCode: language.code))
            #expect(!LookAlikeWords.applies(level: .B1, nativeCode: "en", targetCode: language.code), "beginners only")
            #expect(!LookAlikeWords.applies(level: .A1, nativeCode: language.code, targetCode: language.code))
        }
    }

    @Test func beginnersMicroLessonsAndChecksLeadWithLookAlikes() {
        var gaps: [GapItem] = []
        for (i, pair) in [("quimbo", "house"), ("dravel", "station"), ("zorblat", "zorblat"), ("plenk", "door"), ("mirodan", "mirodan")].enumerated() {
            var gap = EngineFixtures.gap("g\(i)", concept: nil, sourceType: .foundation)
            gap.frenchWord = pair.0
            gap.englishTranslation = pair.1
            gaps.append(gap)
        }
        let ordered = LookAlikeWords.preferring(gaps)
        #expect(ordered.prefix(2).map(\.id) == ["g2", "g4"], "look-alikes first")
        #expect(ordered.suffix(3).map(\.id) == ["g0", "g1", "g3"], "the rest keep their order")
        #expect(ordered.count == gaps.count, "nothing added or removed")

        var rng = LessonRandom(seed: 1)
        let checks = FeedInserts.quickChecks(from: gaps, language: .french, limit: 5, rng: &rng, lookAlikesFirst: true)
        if checks.count >= 2 {
            #expect(Set(checks.prefix(2).map(\.title)) == ["zorblat", "mirodan"], "a beginner's checks lead with look-alikes")
        }
    }
}

/// The reverse-subtitle requests a stubbed source saw.
nonisolated final class ReverseAskLog: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [String] = []
    func append(_ value: String) {
        lock.lock(); defer { lock.unlock() }
        stored.append(value)
    }
    var values: [String] {
        lock.lock(); defer { lock.unlock() }
        return stored
    }
}
