//
//  StoreModeTests.swift
//  OkiriTests
//
//  FE-19 (wave 5; owner, 8 December 2026: "YouTube compliance stance"): the store-mode presentation (unobstructed
//  player, YouTube's captions, "Watch on YouTube", touches reach the player, tap-to-learn only on Okiri's own videos),
//  the player at least 200 pt on every iPhone, the honest player identity and parameters, the kill switches in the
//  feed's compose, and FeedModel's clip preparation in store mode (no Okiri caption fetch for a YouTube video). French
//  and the synthetic "xx". Every title and line here is synthetic.
//

import Foundation
import Testing
@testable import Okiri

nonisolated final class TranscriptAskLog: @unchecked Sendable {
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

@MainActor
struct StoreModeTests {
    @Test func omittedBuildSettingsUseOkiriAndNeverMixProjects() {
        let fallback = OkiriBackend.resolve(url: "", key: "")
        #expect(fallback.url == OkiriBackend.productionURL)
        #expect(!fallback.key.isEmpty)
        let staging = OkiriBackend.resolve(url: "https://staging.example", key: "")
        #expect(staging.key.isEmpty)
        let injected = OkiriBackend.resolve(url: "https://staging.example", key: "staging-public")
        #expect(injected.key == "staging-public")
    }

    private let now = EngineFixtures.now
    private let languages: [TargetLanguageConfig] = [.french, .synthetic()]

    private func config(storeMode: Bool, off: [RemoteSwitch] = [], channel: DistributionChannel = .testFlight) -> RemoteConfig {
        var config = RemoteConfig.defaults
        config.storeMode = storeMode
        for name in off { config.switches[name.rawValue] = false }
        return config.effective(channel: channel)
    }

    @Test func nativePlaybackRequiresCurrentClearanceOutsideStoreMode() throws {
        let target = MediaReturnTarget(itemID: "clip", assetID: "direct-video", clipWindow: ClipWindow(start: 1, end: 7))
        let remote = try #require(URL(string: "https://media.example/clip.mp4"))
        let remoteClearance = NativePlaybackClearance(target: target, revision: "r1", targetLanguage: "fr",
                                                       assetURL: remote, allowsOfflinePlayback: false)
        let nonStore = config(storeMode: false)
        #expect(remoteClearance.playbackURL(config: nonStore, currentTarget: "fr", stillAuthorized: true) == remote)
        #expect(remoteClearance.playbackURL(config: nonStore, currentTarget: "es", stillAuthorized: true) == nil)
        #expect(remoteClearance.playbackURL(config: nonStore, currentTarget: "fr", stillAuthorized: false) == nil)
        #expect(remoteClearance.playbackURL(config: config(storeMode: false, channel: .appStore),
                                            currentTarget: "fr", stillAuthorized: true) == remote,
                "an App Store build follows the server's store mode too")
        #expect(remoteClearance.playbackURL(config: config(storeMode: true, channel: .appStore),
                                            currentTarget: "fr", stillAuthorized: true) == nil)

        let local = URL(fileURLWithPath: "/fixture/clip.mp4")
        for canPlayOffline in [false, true] {
            let clearance = NativePlaybackClearance(target: target, revision: "r1", targetLanguage: "fr",
                                                     assetURL: local, allowsOfflinePlayback: canPlayOffline)
            #expect(clearance.playbackURL(config: nonStore, currentTarget: "fr", stillAuthorized: true) ==
                    (canPlayOffline ? local : nil))
        }
    }

    private func video(_ id: String, short: Bool = true, official: Bool = false, targetAudio: Bool = true,
                       requiresTarget: Bool = false, reverse: Bool = false) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(
            id: "yt:\(videoId)", kind: short ? .short : .clip, topic: .film, level: nil, title: "t-\(id)",
            source: FeedSource(creator: "creator-\(id)", platform: .youtube, url: nil),
            video: FeedVideo(videoId: videoId, durationSeconds: short ? 50 : 600, isShort: short, thumbnailUrl: "",
                             isTargetLanguageAudio: reverse ? false : targetAudio, requiresTargetTranscript: requiresTarget))
        if official { item.official = FeedOfficialCredit(account: "stories", name: "Okiri Stories", followRef: "stories.okiri.app") }
        if reverse { item.origin = FeedOrigin(source: "reverse", score: 0.5, propensity: 0.2) }
        return item
    }

    private func news(_ id: String, bucket: String? = nil) -> FeedItem {
        var item = FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A2, title: "t-\(id)",
                            source: FeedSource(creator: "outlet", platform: .news, url: nil))
        if let bucket {
            item.newsCredit = FeedNewsCredit(storyId: "s-\(id)", outletId: "outlet.example", outletName: "Outlet",
                                             originalUrl: "https://outlet.example/\(id)", summaryLevel: .A2,
                                             sourceLanguage: "en", bucket: bucket)
        }
        return item
    }

    private func card(_ kind: FeedKind, _ id: String) -> FeedItem {
        FeedItem(id: "\(kind.rawValue):\(id)", kind: kind, topic: .film, level: .A1, title: "t-\(id)",
                 source: FeedSource(creator: "Okiri", platform: .youtube, url: nil))
    }

    // MARK: - Presentation

    @Test func storeModeOffIsTodaysFullExperience() {
        let off = config(storeMode: false)
        for item in [video("a"), video("b", short: false), video("c", official: true)] {
            let p = VideoPresentation.of(item, config: off)
            #expect(p.layout == .immersive)
            #expect(p.okiriSubtitles == .overlay && p.fetchesOkiriCaptions && p.sayIt && p.okiriGesturesOnPlayer)
            #expect(!p.youTubeCaptionsInPlayer && !p.playerReceivesTouches && !p.showsWatchOnYouTube)
        }
        let noOverlay = VideoPresentation.of(video("d"), config: config(storeMode: false, off: [.captionsOverlay]))
        #expect(noOverlay.okiriSubtitles == .none && !noOverlay.sayIt, "the captions-overlay kill switch")
        let noSpeech = VideoPresentation.of(video("e"), config: config(storeMode: false, off: [.speech]))
        #expect(noSpeech.okiriSubtitles == .overlay && !noSpeech.sayIt, "the speech kill switch takes Say it only")
        #expect(VideoPresentation.of(news("n"), config: off).layout == .immersive)
    }

    @Test func storeModeLeavesTheYouTubePlayerUnobstructedWithYouTubesCaptions() {
        let on = config(storeMode: true)
        for item in [video("a"), video("b", short: false)] {
            let p = VideoPresentation.of(item, config: on)
            #expect(p.layout == .unobstructed)
            #expect(p.youTubeCaptionsInPlayer && p.showsYouTubeCaptionsNote)
            #expect(p.okiriSubtitles == .none && !p.fetchesOkiriCaptions && !p.sayIt, "no Supadata or stored captions")
            #expect(p.playerReceivesTouches && !p.okiriGesturesOnPlayer, "taps reach YouTube's UI")
            #expect(p.showsWatchOnYouTube)
        }
    }

    @Test func tapToLearnStaysOnForOkirisOwnVideosBelowThePlayer() {
        let p = VideoPresentation.of(video("o", official: true), config: config(storeMode: true))
        #expect(p.layout == .unobstructed, "still YouTube's player: nothing over it")
        #expect(p.okiriSubtitles == .belowPlayer && p.fetchesOkiriCaptions && p.sayIt)
        #expect(!p.showsYouTubeCaptionsNote && p.showsWatchOnYouTube)
        #expect(ContentRights.of(video("o", official: true)) == .okiriOwned)
        #expect(ContentRights.of(video("t")) == .thirdPartyYouTube)
        #expect(ContentRights.of(news("n")) == .notYouTube)
    }

    /// Owner, 11 December 2026: "right now we need to be only showing our player with the caption overlay". The
    /// server's switch decides on every channel; nothing else leads to the store layout.
    @Test func everyChannelPresentsOkirisPlayerWhileTheServerSaysStoreModeIsOff() {
        for channel in [DistributionChannel.appStore, .testFlight, .development, .unknown] {
            for card in [video("a"), video("o", official: true)] {
                let p = VideoPresentation.of(card, config: config(storeMode: false, channel: channel))
                #expect(p.layout == .immersive && p.okiriSubtitles == .overlay, "\(channel)")
                #expect(!p.youTubeCaptionsInPlayer && !p.showsYouTubeCaptionsNote && !p.showsWatchOnYouTube
                        && !p.playerReceivesTouches && p.okiriGesturesOnPlayer, "\(channel)")
            }
            let vars = YouTubePlayerVars.make(config: config(storeMode: false, channel: channel),
                                              bundleIdentifier: "app.okiri.test", captionLanguage: "fr")
            #expect(!vars.controls && !vars.captionsOn && vars.captionLanguage == nil, "\(channel)")
            let on = VideoPresentation.of(video("a"), config: config(storeMode: true, channel: channel))
            #expect(on.layout == .unobstructed, "the server's switch still turns it on: \(channel)")
        }
    }

    /// The player identity ("honest" or the legacy origin) changes the page's origin and nothing about the layout.
    @Test func thePlayerIdentityNeverChangesTheLayout() {
        for identity in [YouTubePlayerIdentityMode.honest, .legacyOrigin] {
            var raw = RemoteConfig.defaults
            raw.storeMode = false
            raw.playerIdentity = identity
            for channel in [DistributionChannel.appStore, .testFlight, .development, .unknown] {
                let resolved = raw.effective(channel: channel)
                #expect(VideoPresentation.of(video("a"), config: resolved).layout == .immersive)
                #expect(!YouTubePlayerVars.make(config: resolved, bundleIdentifier: "app.okiri.test",
                                                captionLanguage: "fr").controls)
            }
        }
    }

    // MARK: - Player size

    @Test func thePlayerIsAtLeast200PointsOnEveryIPhone() {
        // Widths of every iPhone the app runs on (SE/mini 375 and 320-wide zoomed displays included), with and
        // without the card's side margins; heights from the smallest page.
        for width in [320.0, 343, 360, 375, 390, 393, 402, 414, 428, 430, 440] {
            for maxHeight in [150.0, 260, 420, 640] {
                let clip = StoreModeLayout.playerSize(isShort: false, width: width, maxHeight: maxHeight)
                #expect(clip.height >= Tuning.storeModePlayerMinSide && clip.width >= Tuning.storeModePlayerMinSide,
                        "clip \(width)×\(maxHeight)")
                let short = StoreModeLayout.playerSize(isShort: true, width: width, maxHeight: maxHeight)
                #expect(short.height >= Tuning.storeModePlayerMinSide && short.width >= Tuning.storeModePlayerMinSide,
                        "short \(width)×\(maxHeight)")
                #expect(short.width <= width, "never wider than the page")
            }
        }
        // The old clip card on a 375-pt phone was 193 pt tall (16 pt margins); full width it is 16:9 and taller.
        let full = StoreModeLayout.playerSize(isShort: false, width: 375, maxHeight: 800)
        #expect(full.width == 375 && abs(full.height - 375 * 9 / 16) < 0.001)
        // A Short keeps 9:16 when there is room.
        let short = StoreModeLayout.playerSize(isShort: true, width: 390, maxHeight: 520)
        #expect(short.height == 520 && abs(short.width - 520 * 9 / 16) < 0.001)
        #expect(StoreModeLayout.shortMaxHeight(pageHeight: 667, topInset: 100, bottomInset: 70) >= Tuning.storeModePlayerMinSide)
        #expect(StoreModeLayout.shortMaxHeight(pageHeight: 300, topInset: 100, bottomInset: 70) == Tuning.storeModePlayerMinSide)
    }

    // MARK: - Watch on YouTube

    @Test func watchOnYouTubeLinksToTheVideo() {
        #expect(WatchOnYouTube.url(videoId: "abcdefghijk", isShort: false)?.absoluteString == "https://www.youtube.com/watch?v=abcdefghijk")
        #expect(WatchOnYouTube.url(videoId: "abc-_fghijk", isShort: true)?.absoluteString == "https://www.youtube.com/shorts/abc-_fghijk")
        #expect(WatchOnYouTube.url(videoId: "short", isShort: false) == nil)
        #expect(WatchOnYouTube.url(videoId: "abcdefghij/", isShort: false) == nil)
    }

    // MARK: - Identity and parameters

    @Test func thePlayerNamesItselfByTheAppsBundleID() {
        #expect(YouTubePlayerIdentity.origin(bundleIdentifier: "app.rork.Apgxcsnbqfp5hbx27xamf", mode: .honest)
                == "https://app.rork.apgxcsnbqfp5hbx27xamf")
        #expect(YouTubePlayerIdentity.origin(bundleIdentifier: "app.okiri.ios", mode: .honest) == "https://app.okiri.ios")
        #expect(YouTubePlayerIdentity.origin(bundleIdentifier: nil, mode: .honest) == Tuning.youTubeAppOriginFallback)
        #expect(YouTubePlayerIdentity.origin(bundleIdentifier: "bad id/x", mode: .honest) == Tuning.youTubeAppOriginFallback)
        #expect(YouTubePlayerIdentity.origin(bundleIdentifier: "single", mode: .honest) == Tuning.youTubeAppOriginFallback)
        #expect(!YouTubePlayerIdentity.origin(bundleIdentifier: "app.okiri.ios", mode: .honest).contains("youtube.com"),
                "never YouTube's own origin")
        #expect(YouTubePlayerIdentity.origin(bundleIdentifier: "app.okiri.ios", mode: .legacyOrigin) == Tuning.youTubeEmbedOrigin)
        #expect(YouTubePlayerIdentity.isHost(String(Tuning.youTubeAppOriginFallback.dropFirst("https://".count))))
    }

    @Test func thePlayerParametersFollowStoreMode() {
        for language in languages {
            let on = YouTubePlayerVars.make(config: config(storeMode: true), bundleIdentifier: "app.okiri.ios",
                                            captionLanguage: language.code)
            #expect(on.controls && on.captionsOn && on.captionLanguage == language.code)
            let js = on.javaScriptObject
            #expect(js.contains("controls:1") && js.contains("cc_load_policy:1") && js.contains("cc_lang_pref:'\(language.code)'"))
            #expect(js.contains("origin:'https://app.okiri.ios'") && js.contains("widget_referrer:'https://app.okiri.ios'"))
            #expect(js.contains("enablejsapi:1") && js.contains("playsinline:1"))
            #expect(!js.contains("modestbranding"), "deprecated by YouTube")
            let off = YouTubePlayerVars.make(config: config(storeMode: false), bundleIdentifier: "app.okiri.ios",
                                             captionLanguage: language.code)
            #expect(!off.controls && !off.captionsOn && off.captionLanguage == nil)
            #expect(off.javaScriptObject.contains("controls:0") && off.javaScriptObject.contains("cc_load_policy:0"))
            #expect(!off.javaScriptObject.contains("cc_lang_pref"))
            #expect(on != off, "a store-mode change rebuilds the pool's pages")
        }
        #expect(YouTubePlayerVars.languageParameter("fr-CA") == "fr")
        #expect(YouTubePlayerVars.languageParameter("haw") == "haw")
        #expect(YouTubePlayerVars.languageParameter("x'); alert(1)//") == nil)
        let legacy = YouTubePlayerVars.make(config: { var c = RemoteConfig.defaults; c.playerIdentity = .legacyOrigin; return c }(),
                                            bundleIdentifier: "app.okiri.ios", captionLanguage: nil)
        #expect(legacy.origin == Tuning.youTubeEmbedOrigin, "the remote rollback outside store mode")
    }

    // MARK: - Kill switches

    @Test func killSwitchesKeepTheirCardsOutOfTheFeed() {
        let all = config(storeMode: false)
        let story = news("s", bucket: "story")
        let plain = news("p")
        #expect(RemoteKillSwitches.allows(plain, config: all) && RemoteKillSwitches.allows(story, config: all))
        let noNews = config(storeMode: false, off: [.news])
        #expect(!RemoteKillSwitches.allows(plain, config: noNews))
        #expect(RemoteKillSwitches.allows(story, config: noNews), "stories and discover stay")
        let noSpeech = config(storeMode: false, off: [.speech])
        #expect(!RemoteKillSwitches.allows(card(.speakPrompt, "1"), config: noSpeech))
        #expect(!RemoteKillSwitches.allows(card(.talkScene, "1"), config: noSpeech))
        #expect(RemoteKillSwitches.allows(card(.textScene, "1"), config: noSpeech))
        let noKiri = config(storeMode: false, off: [.kiriChat])
        #expect(!RemoteKillSwitches.allows(card(.talkScene, "1"), config: noKiri))
        #expect(!RemoteKillSwitches.allows(card(.textScene, "1"), config: noKiri))
        #expect(RemoteKillSwitches.allows(card(.microLesson, "1"), config: noKiri))
        let noReverse = config(storeMode: false, off: [.reverseVideos])
        #expect(!RemoteKillSwitches.allows(video("r", reverse: true), config: noReverse))
        #expect(RemoteKillSwitches.allows(video("v"), config: noReverse))
        #expect(RemoteKillSwitches.reverseShare(0.3, config: noReverse) == 0)
        #expect(RemoteKillSwitches.reverseShare(0.3, config: all) == 0.3)
        var inputs = FeedComposeInputs(quick: [card(.quickCheck, "q")], speak: [card(.speakPrompt, "s")], progress: [],
                                       scenes: [card(.talkScene, "t"), card(.textScene, "x")], conceptTargets: [:])
        inputs = RemoteKillSwitches.inputs(inputs, config: noSpeech)
        #expect(inputs.speak.isEmpty && inputs.scenes.map(\.kind) == [.textScene] && inputs.quick.count == 1)
    }

    @Test func storeModeShowsOnlyVideosYouTubesCaptionsCanCarry() {
        let on = config(storeMode: true)
        #expect(RemoteKillSwitches.allows(video("t"), config: on))
        #expect(!RemoteKillSwitches.allows(video("o", targetAudio: false, requiresTarget: true), config: on),
                "another audio language needs Okiri's subtitles")
        #expect(!RemoteKillSwitches.allows(video("r", reverse: true), config: on), "reverse videos are off in store mode")
        #expect(RemoteKillSwitches.allows(video("k", official: true, targetAudio: false), config: on), "Okiri's own")
        #expect(StoreModeClipPlan.plan(for: video("t"), config: on) == .youTubeCaptionsOnly)
        #expect(StoreModeClipPlan.plan(for: video("o", official: true), config: on) == .fetchCaptions)
        #expect(StoreModeClipPlan.plan(for: video("n", targetAudio: false, requiresTarget: true), config: on) == .drop)
        #expect(StoreModeClipPlan.plan(for: video("t"), config: config(storeMode: false)) == .fetchCaptions)
    }

    // MARK: - FeedModel

    private func sources(pages: [[FeedItem]], asked: TranscriptAskLog) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page < pages.count ? pages[request.page] : []
                batch.newsFailure = request.page == 0 ? .notConfigured : nil
                return batch
            },
            transcript: { videoId in
                asked.append(videoId)
                return .segments([TranscriptSegment(id: "l0", text: "Alpha w1", start: 0.5, duration: 2)], language: .french, origin: .nativeFrench)
            }
        )
    }

    @Test func inStoreModeAYouTubeCardIsReadyWithoutAnyCaptionFetch() async throws {
        for storeMode in [true, false] {
            let store = EngineFixtures.store()
            let asked = TranscriptAskLog()
            let third = video("third")
            let own = video("own", official: true)
            let model = FeedModel(store: store, sources: sources(pages: [[news("lead"), third, own]], asked: asked), seed: 5)
            model.remoteConfig = { self.config(storeMode: storeMode) }
            await model.load(now: now)
            if let placed = model.item(id: third.id) {
                await model.prepareClip(for: placed)
                #expect(model.preparationState(for: placed) == .ready)
                #expect(asked.values.contains(third.video!.videoId) == !storeMode,
                        storeMode ? "no Okiri caption fetch for a YouTube video" : "today's path fetches")
                #expect((model.subtitleSegments(for: placed) == nil) == storeMode)
            }
            if let placed = model.item(id: own.id) {
                await model.prepareClip(for: placed)
                #expect(asked.values.contains(own.video!.videoId), "Okiri's own video keeps its captions")
            }
        }
    }

    /// Missing or slow captions are a state of Okiri's own player ("loading", then "unavailable"), never a reason
    /// for YouTube's controls or the store layout (owner, 11 December 2026).
    @Test func aVideoWithoutTimedCaptionsKeepsOkirisPlayerAndSaysSo() async {
        let card = video("plain")
        let required = video("required", targetAudio: false, requiresTarget: true)
        for answer in [TranscriptResult.noCaptions, .unavailable(.noKey), .unavailable(.serviceError)] {
            var providers = sources(pages: [], asked: TranscriptAskLog())
            providers.captions = { _, _ in answer }
            let model = FeedModel(store: EngineFixtures.store(), sources: providers, seed: 5)
            model.remoteConfig = { self.config(storeMode: false) }
            #expect(model.captionState(for: card) == .loading, "before the lookup")
            await model.prepareClip(for: card)
            #expect(model.captionState(for: card) == .unavailable)
            #expect(model.captionState(for: card).note == Tuning.feedCaptionsUnavailableNote)
            #expect(model.canMountPlayer(for: card), "it still plays, in Okiri's player")
            #expect(!model.canMountPlayer(for: required))
            await model.prepareClip(for: required)
            #expect(!model.canMountPlayer(for: required), "a video that needs target captions is not shown without them")
        }

        let available = FeedModel(store: EngineFixtures.store(), sources: sources(pages: [], asked: TranscriptAskLog()), seed: 5)
        available.remoteConfig = { self.config(storeMode: false) }
        await available.prepareClip(for: card)
        #expect(available.captionState(for: card) == .ready && available.captionState(for: card).note == nil)
    }

    @Test func theCaptionStateFollowsTheLookupAlone() {
        #expect(FeedCaptionState.resolve(preparation: nil, hasLines: false) == .loading)
        #expect(FeedCaptionState.resolve(preparation: .loading, hasLines: false) == .loading)
        #expect(FeedCaptionState.resolve(preparation: .ready, hasLines: false) == .unavailable)
        #expect(FeedCaptionState.resolve(preparation: .unavailable, hasLines: false) == .unavailable)
        #expect(FeedCaptionState.resolve(preparation: .ready, hasLines: true) == .ready)
        #expect(FeedCaptionState.loading.note == Tuning.feedCaptionsLoadingNote)
    }

    @Test func theNewsKillSwitchKeepsNewsOutOfAComposedFeed() async {
        let store = EngineFixtures.store()
        let pages = [[news("n1"), news("n2"), video("v1"), video("v2"), news("s1", bucket: "story")]]
        let model = FeedModel(store: store, sources: sources(pages: pages, asked: TranscriptAskLog()), seed: 6)
        model.remoteConfig = { self.config(storeMode: false, off: [.news]) }
        await model.load(now: now)
        #expect(!model.items.contains { $0.kind == .news && $0.cardArticleKind == .news })
    }
}
