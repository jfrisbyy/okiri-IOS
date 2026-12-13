//
//  StoreMode.swift
//  Okiri
//
//  FE-19 (wave 5): the YouTube "store mode" presentation, the player's identity and the kill switches' effect on the
//  feed (owner, 8 December 2026: "YouTube compliance stance"; docs/youtube-quota-application.md §6.2). Pure and
//  view-free; the views (`StoreModeViews.swift`, `YouTubeEmbedView.swift`) only draw what these decide.
//
//  Store mode ON (a YouTube video):
//   • the player is a rectangle nothing overlaps, at least `Tuning.storeModePlayerMinSide` on each side, with
//     YouTube's own controls and captions (`controls=1`, `cc_load_policy=1`, `cc_lang_pref=<target>`); touches reach
//     YouTube (its logo, links and ads); Okiri's tap, double tap and speed scrub never sit on it;
//   • Okiri's learning panel sits below the player, with "Watch on YouTube";
//   • no Supadata or stored captions for a YouTube video, so no Okiri subtitles, Say it or tap-to-learn on it — except
//     on content Okiri has rights to (the official Okiri accounts' own uploads), whose tappable lines sit in the panel,
//     labelled "Okiri subtitles";
//   • reverse videos and videos that need target subtitles to be understood (another audio language) are not shown.
//  Store mode OFF: today's full experience (`.immersive`).
//
//  The player identity (both modes): the IFrame API host page is loaded with the app's own origin,
//  `https://<bundle id>` (YouTube RMF "API Client Identity": the Referer is the bundle ID), the same value as the
//  `origin` and `widget_referrer` player parameters, the system's own user agent, and only documented `YT.Player` calls.
//

import Foundation

// MARK: - Rights

/// Who may caption a video card (and so whether tap-to-learn can run on it in store mode).
nonisolated enum ContentRights: Equatable, Sendable {
    /// Not a video (news, practice cards): store mode does not touch it.
    case notYouTube
    /// A YouTube video Okiri does not own: in store mode only YouTube's own captions.
    case thirdPartyYouTube
    /// Okiri's own upload (an official Okiri account): Okiri's subtitles may be shown, below the player.
    case okiriOwned

    static func of(_ item: FeedItem) -> ContentRights {
        guard item.kind.isVideo, item.video != nil else { return .notYouTube }
        return item.official != nil ? .okiriOwned : .thirdPartyYouTube
    }
}

// MARK: - Timed captions on a video post

/// Where a video post's own timed captions stand. With none (yet) the post still plays in Okiri's player with no
/// overlay and says so; it never falls back to YouTube's controls or the store layout (owner, 11 December 2026:
/// "only showing our player with the caption overlay"). The layout follows the resolved store mode alone.
nonisolated enum FeedCaptionState: Equatable, Sendable {
    /// The lookup has not finished.
    case loading
    /// Lines in the feed's language are in hand.
    case ready
    /// The lookup finished without usable lines (none exist, the service did not answer, or the card was dropped).
    case unavailable

    static func resolve(preparation: FeedPreparation?, hasLines: Bool) -> FeedCaptionState {
        if hasLines { return .ready }
        switch preparation {
        case .ready, .unavailable: return .unavailable
        case .loading, nil: return .loading
        }
    }

    /// What the post says in place of its captions (nil once it has them).
    var note: String? {
        switch self {
        case .loading: return Tuning.feedCaptionsLoadingNote
        case .unavailable: return Tuning.feedCaptionsUnavailableNote
        case .ready: return nil
        }
    }
}

// MARK: - Presentation

nonisolated struct VideoPresentation: Equatable, Sendable {
    enum Layout: Equatable, Sendable {
        /// Today's full experience: full-bleed, chrome and subtitles over the video.
        case immersive
        /// Store mode: the player rectangle stands alone; everything Okiri draws is below it.
        case unobstructed
    }

    enum OkiriSubtitles: Equatable, Sendable {
        case overlay, belowPlayer, none
    }

    let layout: Layout
    let okiriSubtitles: OkiriSubtitles
    /// The page asks Okiri's caption services (shared captions, transcript-proxy) for this video.
    let fetchesOkiriCaptions: Bool
    /// YouTube's own captions are on in the player.
    let youTubeCaptionsInPlayer: Bool
    /// The panel says the captions are YouTube's (no Okiri lines on this video).
    let showsYouTubeCaptionsNote: Bool
    let showsWatchOnYouTube: Bool
    /// Touches on the video reach YouTube's player (its controls, logo, links and ads).
    let playerReceivesTouches: Bool
    /// Okiri's tap-to-pause, double-tap-to-like and speed scrub sit on the video.
    let okiriGesturesOnPlayer: Bool
    /// "Say it" on the subtitle line (needs Okiri lines and the speech switch).
    let sayIt: Bool

    static func make(rights: ContentRights, config: RemoteConfig) -> VideoPresentation {
        let speech = config.isOn(.speech)
        if rights == .notYouTube || !config.storeMode {
            let overlay = rights != .notYouTube && config.isOn(.captionsOverlay)
            return VideoPresentation(layout: .immersive, okiriSubtitles: overlay ? .overlay : .none,
                                     fetchesOkiriCaptions: rights != .notYouTube, youTubeCaptionsInPlayer: false,
                                     showsYouTubeCaptionsNote: false, showsWatchOnYouTube: false,
                                     playerReceivesTouches: false, okiriGesturesOnPlayer: rights != .notYouTube,
                                     sayIt: overlay && speech)
        }
        let owned = rights == .okiriOwned
        return VideoPresentation(layout: .unobstructed, okiriSubtitles: owned ? .belowPlayer : .none,
                                 fetchesOkiriCaptions: owned, youTubeCaptionsInPlayer: true,
                                 showsYouTubeCaptionsNote: !owned, showsWatchOnYouTube: true,
                                 playerReceivesTouches: true, okiriGesturesOnPlayer: false,
                                 sayIt: owned && speech)
    }

    static func of(_ item: FeedItem, config: RemoteConfig) -> VideoPresentation {
        make(rights: .of(item), config: config)
    }
}

// MARK: - Player size

nonisolated enum StoreModeLayout {
    /// The player rectangle of a store-mode card: a Short at 9:16 within `maxHeight`, a clip at 16:9 across `width`;
    /// never under `minSide` on either side (YouTube letterboxes inside when the aspect cannot hold).
    static func playerSize(isShort: Bool, width: Double, maxHeight: Double,
                           minSide: Double = Tuning.storeModePlayerMinSide) -> (width: Double, height: Double) {
        let w = max(0, width.isFinite ? width : 0)
        let cap = max(minSide, maxHeight.isFinite ? maxHeight : minSide)
        if isShort {
            let height = max(minSide, min(cap, w * 16 / 9))
            return (min(w, max(minSide, height * 9 / 16)), height)
        }
        return (w, max(minSide, min(cap, w * 9 / 16)))
    }

    /// Height left for a Short's player on a page: the page minus the top chrome, the bottom chrome and the panel.
    static func shortMaxHeight(pageHeight: Double, topInset: Double, bottomInset: Double,
                               panelHeight: Double = Tuning.storeModePanelMinHeight) -> Double {
        max(Tuning.storeModePlayerMinSide, pageHeight - topInset - bottomInset - panelHeight)
    }
}

// MARK: - Watch on YouTube

nonisolated enum WatchOnYouTube {
    /// The video's page on YouTube (a Short's Shorts page); nil for an id that is not an 11-character YouTube id.
    static func url(videoId: String, isShort: Bool) -> URL? {
        guard isVideoId(videoId) else { return nil }
        return URL(string: isShort ? "https://www.youtube.com/shorts/\(videoId)" : "https://www.youtube.com/watch?v=\(videoId)")
    }

    static func isVideoId(_ id: String) -> Bool {
        id.count == 11 && id.unicodeScalars.allSatisfy {
            ("a"..."z").contains($0) || ("A"..."Z").contains($0) || ("0"..."9").contains($0) || $0 == "-" || $0 == "_"
        }
    }
}

// MARK: - Player identity and parameters

nonisolated enum YouTubePlayerIdentity {
    /// The page origin, Referer and `origin` parameter: `https://<bundle id>` (lower-cased) for the honest identity,
    /// the fallback when the bundle ID is missing or not a valid host; the old origin only for the legacy rollback.
    static func origin(bundleIdentifier: String?, mode: YouTubePlayerIdentityMode) -> String {
        if mode == .legacyOrigin { return Tuning.youTubeEmbedOrigin }
        guard let raw = bundleIdentifier?.trimmingCharacters(in: .whitespacesAndNewlines).lowercased(),
              isHost(raw) else { return Tuning.youTubeAppOriginFallback }
        return "https://\(raw)"
    }

    /// A DNS-style host: dot-separated labels of letters, digits and hyphens.
    static func isHost(_ value: String) -> Bool {
        let labels = value.split(separator: ".", omittingEmptySubsequences: false)
        guard labels.count >= 2, value.count <= 253 else { return false }
        return labels.allSatisfy { label in
            !label.isEmpty && label.count <= 63 && label.first != "-" && label.last != "-"
                && label.unicodeScalars.allSatisfy { ("a"..."z").contains($0) || ("0"..."9").contains($0) || $0 == "-" }
        }
    }
}

/// The IFrame API player's parameters (fixed for a page's life: a change rebuilds the pool's pages).
nonisolated struct YouTubePlayerVars: Equatable, Sendable {
    var origin: String
    /// YouTube's own controls are shown (store mode: the learner reaches the player's UI).
    var controls: Bool
    /// YouTube's captions are on by default (`cc_load_policy=1`), in `captionLanguage` when it has them.
    var captionsOn: Bool
    var captionLanguage: String?

    /// The parameters for a config, the app's bundle ID and the learner's target language.
    static func make(config: RemoteConfig, bundleIdentifier: String?, captionLanguage: String?) -> YouTubePlayerVars {
        let store = config.storeMode
        let lang = captionLanguage.flatMap(languageParameter)
        return YouTubePlayerVars(origin: YouTubePlayerIdentity.origin(bundleIdentifier: bundleIdentifier, mode: config.playerIdentity),
                                 controls: store, captionsOn: store, captionLanguage: store ? lang : nil)
    }

    /// The `playerVars` object of `new YT.Player(…)`, as JavaScript (documented parameters only; no
    /// `modestbranding`, which YouTube deprecated).
    var javaScriptObject: String {
        var parts = [
            "playsinline:1", "controls:\(controls ? 1 : 0)", "rel:0", "iv_load_policy:3",
            "cc_load_policy:\(captionsOn ? 1 : 0)", "fs:0", "disablekb:1", "enablejsapi:1",
            "origin:'\(Self.escaped(origin))'", "widget_referrer:'\(Self.escaped(origin))'",
        ]
        if let captionLanguage { parts.append("cc_lang_pref:'\(Self.escaped(captionLanguage))'") }
        return "{" + parts.joined(separator: ",") + "}"
    }

    /// A two- or three-letter language code (the ISO 639-1/639-3 part of a tag), lower-cased; nil otherwise.
    static func languageParameter(_ code: String) -> String? {
        let base = code.split(separator: "-").first.map(String.init)?.lowercased() ?? ""
        guard (2...3).contains(base.count), base.unicodeScalars.allSatisfy({ ("a"..."z").contains($0) }) else { return nil }
        return base
    }

    /// Single quotes, backslashes and line breaks removed (values here are hosts and codes; nothing else may pass).
    private static func escaped(_ value: String) -> String {
        String(value.unicodeScalars.filter { $0 != "'" && $0 != "\\" && $0 != "\n" && $0 != "\r" && $0 != "<" && $0 != ">" })
    }
}

// MARK: - Kill switches in the feed

nonisolated enum RemoteKillSwitches {
    /// Reverse cards depend on the checked target-language overlay throughout playback.
    static func allowsReverse(config: RemoteConfig) -> Bool {
        !config.storeMode && config.isOn(.reverseVideos) && config.isOn(.captionsOverlay)
    }

    /// Whether a card may be composed under the config: news behind `news`, reverse videos behind `reverse_videos`,
    /// speak prompts behind `speech`, Talk scenes behind `speech` and `kiri_chat`, Text scenes behind `kiri_chat`; in
    /// store mode a third-party YouTube video whose audio is not the target language (it needs Okiri's subtitles).
    static func allows(_ item: FeedItem, config: RemoteConfig) -> Bool {
        if ReverseVideo.isReverse(item) && !allowsReverse(config: config) { return false }
        switch item.kind {
        case .news:
            return item.cardArticleKind != .news || config.isOn(.news)
        case .speakPrompt:
            return config.isOn(.speech)
        case .talkScene:
            return config.isOn(.speech) && config.isOn(.kiriChat)
        case .textScene:
            return config.isOn(.kiriChat)
        case .short, .clip:
            guard config.storeMode, ContentRights.of(item) == .thirdPartyYouTube, let video = item.video else { return true }
            return video.isTargetLanguageAudio && !video.requiresTargetTranscript
        default:
            return true
        }
    }

    static func candidates(_ pool: [FeedItem], config: RemoteConfig) -> [FeedItem] {
        pool.filter { allows($0, config: config) }
    }

    /// The compose's insert pools without what the switches keep out.
    static func inputs(_ inputs: FeedComposeInputs, config: RemoteConfig) -> FeedComposeInputs {
        var kept = inputs
        kept.quick = inputs.quick.filter { allows($0, config: config) }
        kept.speak = inputs.speak.filter { allows($0, config: config) }
        kept.progress = inputs.progress.filter { allows($0, config: config) }
        kept.scenes = inputs.scenes.filter { allows($0, config: config) }
        kept.reviews = inputs.reviews.filter { allows($0, config: config) }
        return kept
    }

    /// The reverse share a compose may use (0 when reverse videos are off, store mode included).
    static func reverseShare(_ share: Double, config: RemoteConfig) -> Double {
        allowsReverse(config: config) ? share : 0
    }
}

// MARK: - Clip preparation in store mode

/// What `FeedModel.prepareClip` does for a card under the config.
nonisolated enum StoreModeClipPlan: Equatable, Sendable {
    /// Fetch Okiri's captions as before (store mode off, or Okiri's own video).
    case fetchCaptions
    /// Play with YouTube's captions only: no fetch; a clip without a window gets the fallback window.
    case youTubeCaptionsOnly
    /// The card cannot be shown (it needs target subtitles Okiri may not fetch, or it is a reverse video).
    case drop

    static func plan(for item: FeedItem, config: RemoteConfig) -> StoreModeClipPlan {
        if ReverseVideo.isReverse(item) && !RemoteKillSwitches.allowsReverse(config: config) { return .drop }
        let presentation = VideoPresentation.of(item, config: config)
        if presentation.fetchesOkiriCaptions || presentation.layout == .immersive { return .fetchCaptions }
        guard let video = item.video, !ReverseVideo.isReverse(item), video.isTargetLanguageAudio,
              !video.requiresTargetTranscript else { return .drop }
        return .youTubeCaptionsOnly
    }
}
