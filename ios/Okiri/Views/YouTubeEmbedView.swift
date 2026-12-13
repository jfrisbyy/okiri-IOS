//
//  YouTubeEmbedView.swift
//  Okiri
//
//  A lightweight embedded YouTube player built on WKWebView, with YouTube's own
//  chrome hidden. The controller bridges player state (ready / time / playing /
//  first frame / error) back to SwiftUI and forwards commands (play, pause, seek,
//  rate) into the page.
//
//  The page is a small host for the YouTube IFrame API, loaded ONCE per web view:
//  switching videos is `cueVideoById` / `loadVideoById`, never a new page, so the
//  feed keeps a small pool of these players (`YouTubePlayerPool`) and a swipe only
//  calls play on a video that is already loaded (docs/unavailable-videos.md):
//   - "prime": load muted, pause on the first frame (seek back to the start), so the
//     next card is buffered and an unavailable video reports its error BEFORE the
//     learner reaches it;
//   - "cue": thumbnail and metadata only (cards further ahead);
//   - "play": load and play (Watch).
//  The API's `onError` codes (2, 5, 100, 101, 150, 153) become `failure`; the views
//  never show YouTube's error page: the embed stays invisible until the video's first
//  real frame (`hasFrame`), and a failed one stays invisible.
//
//  If the IFrame API does not come up in `Tuning.youTubeApiReadyTimeoutSeconds`, the
//  player reloads its host page (up to `Tuning.youTubeApiLoadAttempts` times; the next
//  load tries again). There is no direct-embed fallback any more.
//
//  FE-19 (wave 5), the player identity fix (both modes; YouTube RMF "API Client
//  Identity", docs/youtube-quota-application.md §6.2 item 2): the host page is loaded
//  with the app's own origin, `https://<bundle id>` (`YouTubePlayerIdentity`), so the
//  Referer YouTube sees is the bundle ID, and the same value goes in `origin` and
//  `widget_referrer`; the web view keeps the system's own user agent; the page drives
//  the player only through documented `YT.Player` calls (never YouTube's internal
//  `movie_player`). The player parameters (`YouTubePlayerVars`) follow store mode:
//  YouTube's controls and captions in store mode, Okiri's own chrome outside it. They
//  are fixed for a page's life, so a change rebuilds the pool's pages (`configure`).
//
//  The controller OWNS a single WKWebView instance, so the same player can be
//  re-parented between the portrait layout and the fullscreen cinema view, or between
//  feed cards, without reloading.
//

import Foundation
import SwiftUI
import UIKit
import WebKit
import Observation
import os

@MainActor
@Observable
final class YouTubePlayerController {
    var isReady = false
    var isPlaying = false
    var currentTime: Double = 0
    var duration: Double = 0
    /// The rate last asked of the player (wave 4: the speed scrub and the speed pill read it).
    private(set) var playbackRate: Double = 1
    /// The web view shows a real frame of the current video (primed or playing): the
    /// poster above it may fade out. False after every load until then.
    private(set) var hasFrame = false
    /// The player refused the current video (nil while it is fine).
    private(set) var failure: PlaybackFailure? = nil
    /// The current video was primed (buffered, paused on its first frame) before it played.
    private(set) var isPrimed = false

    /// The video currently loaded ("" for a warm player that holds none yet).
    private(set) var videoId: String
    /// Whether the embed starts playing as soon as it loads (Watch); the feed's pool
    /// players never autoplay: they cue or prime, and the card plays them.
    let autoplay: Bool
    /// Seconds into the video the embed opens at (nil = the start).
    private(set) var startAt: Double?
    private(set) var watchWindow: ClipWindow?
    private(set) var webView: WKWebView!

    /// Every refusal, for the pool (the feed drops the card). Called once per load.
    @ObservationIgnored var onFailure: ((PlaybackFailure) -> Void)?
    /// The one view that shows this player's web view (`YouTubePlayerHostView`), while a card or Watch has it
    /// mounted. Only that view moves the web view; the pool parks a player only while nothing hosts it, so a
    /// card can never be left showing its poster while its player plays somewhere out of sight.
    @ObservationIgnored fileprivate(set) weak var host: YouTubePlayerHostView?
    /// One of the feed pool's players (they only ever play while a card shows them).
    @ObservationIgnored fileprivate var isPooled = false
    /// The web view sits in the view that hosts it: the picture is where the card is. Observed (the feed's video
    /// cards carry it in their accessibility identifier, which the UI tests read).
    private(set) var isShown = false

    /// Read again whether the web view sits in its host, once the view update under way is over: the host moves
    /// the web view while SwiftUI is making or updating views, and an observed value changed in the middle of
    /// that is not reliably redrawn.
    fileprivate func noteShown() {
        Task { @MainActor [weak self] in
            guard let self else { return }
            let shown = self.host?.showsPlayer ?? false
            if self.isShown != shown { self.isShown = shown }
        }
    }
    /// The page's player parameters (origin, controls, captions); fixed for the page's life.
    let vars: YouTubePlayerVars

    /// How a video is loaded into the page.
    enum LoadStyle: String {
        case play, prime, cue
    }

    @ObservationIgnored private var apiReady = false
    /// Host page loads that did not bring the IFrame API up (reset by every new load).
    @ObservationIgnored private var apiAttempts = 0
    /// Bumped by every load; the page tags its messages with it, so a late message about
    /// the previous video is ignored.
    @ObservationIgnored private var generation = 0
    @ObservationIgnored private var pendingStyle: LoadStyle = .cue
    @ObservationIgnored private var apiTimeout: Task<Void, Never>?
    @ObservationIgnored private var navigationProxy: NavigationProxy?

    private static let log = Logger(subsystem: "app.okiri", category: "player")

    init(videoId: String, autoplay: Bool = true, startAt: Double? = nil,
         watchWindow: ClipWindow? = nil, vars: YouTubePlayerVars? = nil) {
        self.videoId = videoId
        self.autoplay = autoplay
        let validWindow: ClipWindow? = watchWindow.flatMap { window in
            guard window.start.isFinite, window.end.isFinite, window.start >= 0, window.end > window.start else {
                return nil
            }
            return window
        }
        self.watchWindow = validWindow
        self.startAt = validWindow.map { window in
            guard let startAt, startAt.isFinite, startAt >= window.start, startAt < window.end else {
                return window.start
            }
            return startAt
        } ?? startAt
        self.vars = vars ?? YouTubePlayerPool.shared.vars
        setupWebView()
        if !videoId.isEmpty { load(videoId: videoId, startAt: self.startAt, style: autoplay ? .play : .cue) }
    }

#if DEBUG
    /// Records the Watch request for the injected source fixture without starting WebKit.
    init(dormantVideoId: String, startAt: Double?) {
        self.videoId = dormantVideoId
        self.autoplay = true
        self.startAt = startAt
        self.vars = YouTubePlayerVars.make(config: RemoteConfigState.current,
                                           bundleIdentifier: Bundle.main.bundleIdentifier, captionLanguage: nil)
    }
#endif

    /// A warm player with no video (the pool's spares): the API page loads now, so the
    /// first card does not wait for it.
    convenience init() {
        self.init(videoId: "", autoplay: false, startAt: nil)
    }

    // MARK: Commands

    func play() { command("okiriPlay()") }

    func pause() {
        if !apiReady, pendingStyle == .play { pendingStyle = .cue }
        command("okiriPause()")
    }

    func seek(to time: Double) {
        let value = max(0, time.isFinite ? time : 0)
        let t = watchWindow.map { min(max(value, $0.start), max($0.start, $0.end - 0.05)) } ?? value
        currentTime = t
        command("okiriSeek(\(t))")
    }

    func setRate(_ rate: Double) {
        playbackRate = rate
        command("okiriRate(\(rate))")
    }

    func togglePlay() { isPlaying ? pause() : play() }

    /// Keep playback inside `window` (a feed clip, or a Short's whole length):
    /// once the player is ready, seek to the window's start when it is before
    /// it, and loop back when it reaches the end (`FeedPlayerPolicy.seekTarget`).
    /// Returns true when it sought.
    @discardableResult
    func hold(within window: ClipWindow) -> Bool {
        guard isReady, let target = FeedPlayerPolicy.seekTarget(window: window, time: currentTime, playerDuration: duration) else {
            return false
        }
        seek(to: target)
        return true
    }

    /// Switch the page to another video without reloading it (the pool's swap).
    func load(videoId: String, startAt: Double?, style: LoadStyle) {
        generation += 1
        self.videoId = videoId
        self.startAt = startAt
        pendingStyle = style
        isReady = false
        isPlaying = false
        hasFrame = false
        isPrimed = false
        failure = nil
        currentTime = max(0, startAt ?? 0)
        duration = 0
        guard !videoId.isEmpty else { return }
        if apiReady {
            sendLoad()
        } else if apiTimeout == nil && apiAttempts >= max(1, Tuning.youTubeApiLoadAttempts) {
            // Every attempt so far failed (offline, say): this load tries the host page again.
            apiAttempts = 0
            loadHost()
            armApiTimeout()
        } else {
            armApiTimeout()
        }
    }

    /// A cued player becomes the next card: buffer it muted and pause on its first frame.
    func prime() {
        guard !videoId.isEmpty, failure == nil, !hasFrame else { return }
        if apiReady { evaluate("okiriPrime(\(generation))") } else { pendingStyle = .prime }
    }

    /// Stop the video and keep the page warm (a pool slot nobody wants right now).
    func release() {
        generation += 1
        videoId = ""
        isReady = false
        isPlaying = false
        hasFrame = false
        isPrimed = false
        failure = nil
        if apiReady { evaluate("okiriStop()") }
    }

    /// Stop and release the page for good (memory warning, Watch closing). The
    /// controller is not reused afterwards.
    func tearDown() {
        apiTimeout?.cancel()
        pause()
        isPlaying = false
        host = nil
        noteShown()
        webView?.stopLoading()
        webView?.configuration.userContentController.removeScriptMessageHandler(forName: "bridge")
        webView?.navigationDelegate = nil
        webView?.removeFromSuperview()
    }

    // MARK: Page

    private func setupWebView() {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let userContent = WKUserContentController()
        let proxy = ScriptProxy()
        proxy.controller = self
        userContent.add(proxy, name: "bridge")
        config.userContentController = userContent

        let wv = WKWebView(frame: .zero, configuration: config)
        wv.scrollView.isScrollEnabled = false
        wv.scrollView.bounces = false
        wv.isOpaque = false
        wv.backgroundColor = .black
        wv.scrollView.backgroundColor = .black
        // FE-19: the system's own user agent (no customUserAgent): the player is told the truth about the client.
        let nav = NavigationProxy()
        nav.controller = self
        wv.navigationDelegate = nav
        navigationProxy = nav
        self.webView = wv
        loadHost()
    }

    /// The IFrame API host page, with the app's own origin as its base URL (so the Referer is the bundle ID).
    private func loadHost() {
        apiReady = false
        webView.loadHTMLString(Self.hostHTML(vars), baseURL: URL(string: vars.origin))
    }

    private func sendLoad() {
        let start = max(0, startAt ?? 0)
        let style = pendingStyle == .prime && !Tuning.feedPlayerPrimesNext ? LoadStyle.cue : pendingStyle
        let id = videoId.replacingOccurrences(of: "'", with: "")
        let end = watchWindow?.end ?? 0
        evaluate("okiriLoad(\(generation),'\(id)',\(start.isFinite ? start : 0),'\(style.rawValue)',\(end))")
        // Commands are safe from here on: the player queues them until the video is in.
        isReady = true
    }

    private func armApiTimeout() {
        guard apiTimeout == nil else { return }
        apiTimeout = Task { [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(Tuning.youTubeApiReadyTimeoutSeconds * 1_000_000_000))
            guard !Task.isCancelled else { return }
            self?.apiDidTimeOut()
        }
    }

    private func apiDidTimeOut() {
        apiTimeout = nil
        guard !apiReady else { return }
        apiAttempts += 1
        guard apiAttempts < max(1, Tuning.youTubeApiLoadAttempts) else {
            // No direct-embed fallback (FE-19): the card keeps its poster; the next load tries again.
            Self.log.error("IFrame API did not come up after \(self.apiAttempts) attempts")
            return
        }
        Self.log.notice("IFrame API did not come up; reloading the host page")
        loadHost()
        if !videoId.isEmpty { armApiTimeout() }
    }

    /// The web content process died (memory): bring the page back with the same video, cued.
    fileprivate func webContentDidTerminate() {
        Self.log.error("player web content terminated; reloading")
        let id = videoId, start = startAt
        apiReady = false
        loadHost()
        if !id.isEmpty { load(videoId: id, startAt: start, style: .cue) }
    }

    private func command(_ api: String) {
        if apiReady { evaluate(api) }
    }

    private func evaluate(_ js: String) {
        webView?.evaluateJavaScript(js + "; true;", completionHandler: nil)
    }

    // MARK: Messages

    fileprivate func receive(_ body: [String: Any]) {
        guard let type = body["type"] as? String else { return }
        if type == "api" {
            apiReady = true
            apiAttempts = 0
            apiTimeout?.cancel()
            apiTimeout = nil
            if !videoId.isEmpty { sendLoad() }
            return
        }
        // Everything else is about one load: drop what concerns an earlier one.
        if let gen = body["gen"] as? Int, gen != generation { return }
        switch type {
        case "time", "state":
            if let c = body["current"] as? Double, c.isFinite { currentTime = c }
            if let d = body["duration"] as? Double, d > 0 { duration = d }
            if let state = body["state"] as? Int {
                // 1 = playing, 2 = paused, 0 = ended, 5 = cued, 3 = buffering, -1 = unstarted
                if state == 1 {
                    isPlaying = true
                    hasFrame = true
                    // Sound always goes with a picture: a feed player no card is showing does not play.
                    if isPooled, host == nil { command("okiriPause()") }
                } else if state == 2 || state == 0 {
                    isPlaying = false
                }
            }
        case "primed":
            if let d = body["duration"] as? Double, d > 0 { duration = d }
            if let c = body["current"] as? Double, c.isFinite { currentTime = c }
            hasFrame = true
            isPrimed = true
            isPlaying = false
        case "error":
            let code = (body["code"] as? Int) ?? -1
            guard failure == nil, !videoId.isEmpty else { return }
            let refusal = PlaybackFailure(videoId: videoId, code: code)
            failure = refusal
            isPlaying = false
            Self.log.notice("video \(refusal.videoId, privacy: .public) unavailable: \(code) (\(refusal.reason, privacy: .public))")
            onFailure?(refusal)
        default:
            break
        }
    }

    @MainActor
    final class ScriptProxy: NSObject, WKScriptMessageHandler {
        weak var controller: YouTubePlayerController?

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard let controller, let body = message.body as? [String: Any] else { return }
            controller.receive(body)
        }
    }

    @MainActor
    final class NavigationProxy: NSObject, WKNavigationDelegate {
        weak var controller: YouTubePlayerController?

        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            controller?.webContentDidTerminate()
        }
    }

    // MARK: Scripts

    /// The IFrame API host page. Commands: okiriLoad(gen, id, start, 'play'|'prime'|'cue', end),
    /// okiriPrime(gen), okiriPlay(), okiriPause(), okiriSeek(t), okiriRate(r), okiriStop().
    /// A pause asked while the video is still loading is kept (`held`) until playback first begins and
    /// is then applied once: YouTube ignores `pauseVideo` before playback begins, and the video would
    /// otherwise start, with sound, after its card had gone. Applied once only, so in store mode the
    /// learner's own tap on YouTube's play control is never undone.
    /// Messages: api, state, time, primed, error — each tagged with the load's `gen`.
    private static func hostHTML(_ vars: YouTubePlayerVars) -> String { """
    <!DOCTYPE html><html><head><meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no">
    <style>html,body{margin:0;padding:0;width:100%;height:100%;background:#000;overflow:hidden}\
    #player{position:absolute;top:0;left:0;width:100%;height:100%}</style>
    </head><body><div id="player"></div>
    <script>
    var P=null,apiReady=false,gen=0,vid=null,priming=false,primeStart=0,pending=null,poll=null,held=false;
    function send(o){o.gen=gen;try{window.webkit.messageHandlers.bridge.postMessage(o);}catch(e){}}
    function num(f){try{var v=f();return (typeof v==='number'&&isFinite(v))?v:0;}catch(e){return 0;}}
    function tick(){if(!P||!apiReady||!vid||priming)return;var s=-1;try{s=P.getPlayerState();}catch(e){}
      if(s===1)send({type:'time',current:num(function(){return P.getCurrentTime();}),duration:num(function(){return P.getDuration();}),state:s});}
    function onYouTubeIframeAPIReady(){
      P=new YT.Player('player',{width:'100%',height:'100%',playerVars:\(vars.javaScriptObject),
        events:{
          onReady:function(){apiReady=true;if(poll)clearInterval(poll);poll=setInterval(tick,\(Tuning.youTubeTimePollMilliseconds));
            send({type:'api'});if(pending){var a=pending;pending=null;okiriLoad(a[0],a[1],a[2],a[3],a[4]);}},
          onStateChange:function(e){var s=e.data;
            if(priming){
              if(s===1){priming=false;var t=num(function(){return P.getCurrentTime();});
                try{P.pauseVideo();if(Math.abs(t-primeStart)>0.25){P.seekTo(primeStart,true);t=primeStart;}}catch(x){}
                send({type:'primed',current:t,duration:num(function(){return P.getDuration();})});}
              return;}
            if(s===2){held=false;}
            if(held&&s===1){held=false;try{P.pauseVideo();}catch(x){}}
            send({type:'state',state:s,current:num(function(){return P.getCurrentTime();}),duration:num(function(){return P.getDuration();})});},
          onError:function(e){priming=false;send({type:'error',code:e.data});}
        }});
    }
    function okiriLoad(g,id,start,how,end){gen=g;vid=id;priming=false;held=false;
      if(!apiReady){pending=[g,id,start,how,end];return;}
      primeStart=start>0?start:0;var a={videoId:id};if(start>0)a.startSeconds=start;if(end>start)a.endSeconds=end;
      try{
        if(how==='cue'){P.cueVideoById(a);}
        else if(how==='prime'){priming=true;P.mute();P.loadVideoById(a);}
        else{P.unMute();P.loadVideoById(a);}
      }catch(x){send({type:'error',code:-1});}}
    function okiriPrime(g){if(g!==gen||!apiReady||!P||priming)return;var s=-1;try{s=P.getPlayerState();}catch(x){}
      if(s===5||s===-1){priming=true;held=false;try{P.mute();P.playVideo();}catch(x){}}}
    function okiriPlay(){if(!P)return;priming=false;held=false;try{P.unMute();P.playVideo();}catch(x){}}
    function okiriPause(){if(!P)return;priming=false;held=true;try{P.pauseVideo();}catch(x){}}
    function okiriSeek(t){try{P.seekTo(t,true);}catch(x){}}
    function okiriRate(r){try{P.setPlaybackRate(r);}catch(x){}}
    function okiriStop(){priming=false;held=false;vid=null;try{P.stopVideo();}catch(x){}}
    </script>
    <script src="https://www.youtube.com/iframe_api"></script>
    </body></html>
    """
    }
}

// MARK: - Pool

/// The feed's reusable players (docs/unavailable-videos.md): a few web views that load
/// the IFrame API once and switch videos by id. `FeedPlayerPoolPlan` decides which cards
/// hold one; this keeps the web views, loads, primes and releases, parks unattached
/// players in the window so they keep loading, forwards refusals, and sheds players on
/// a memory warning.
@MainActor
@Observable
final class YouTubePlayerPool {
    static let shared = YouTubePlayerPool()

    /// The card each player holds (nil = warm, empty). Observed: the feed re-renders
    /// when a card gains or loses its player.
    private(set) var slots: [String?] = []
    private var players: [YouTubePlayerController] = []
    @ObservationIgnored private var currentCardId: String?
    @ObservationIgnored private var capacity = Tuning.feedPlayerPoolSize
    /// FE-19: the parameters every new player page gets (store mode, identity, caption language).
    @ObservationIgnored private(set) var vars = YouTubePlayerVars.make(
        config: RemoteConfigState.current, bundleIdentifier: Bundle.main.bundleIdentifier, captionLanguage: nil)
    /// The learner's target language, for YouTube's captions in store mode (`cc_lang_pref`).
    @ObservationIgnored private var captionLanguage: String?
    /// The last `sync` (a reconfiguration hands the cards new players at once).
    @ObservationIgnored private var lastWants: [FeedPlayerPoolPlan.Want] = []
    @ObservationIgnored private var lastItems: [FeedItem] = []
    @ObservationIgnored private var memoryObserver: NSObjectProtocol?
    private let parking: UIView

    /// (card id, refusal, the card was not on screen) — the feed drops the card.
    @ObservationIgnored var onFailure: ((String, PlaybackFailure, Bool) -> Void)?

    private init() {
        parking = UIView()
        parking.isUserInteractionEnabled = false
        parking.alpha = 0.01
        parking.accessibilityElementsHidden = true
        memoryObserver = NotificationCenter.default.addObserver(
            forName: UIApplication.didReceiveMemoryWarningNotification, object: nil, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated { self?.shed() }
        }
    }

    /// Start the current and next hosts together while the first page is loading.
    func warmUp() {
        while players.count < min(2, capacity) {
            add(YouTubePlayerController(videoId: "", autoplay: false, startAt: nil, vars: vars))
            slots.append(nil)
        }
    }

    /// The player holding `cardId`, if any.
    func controller(for cardId: String) -> YouTubePlayerController? {
        guard let index = slots.firstIndex(where: { $0 == cardId }), players.indices.contains(index) else { return nil }
        return players[index]
    }

    /// Whether `cardId`'s player already shows its first frame (a swipe to it is instant).
    func isPrimed(_ cardId: String) -> Bool { controller(for: cardId)?.isPrimed ?? false }

    /// Give the wanted cards their players: a card that keeps its player is not
    /// reloaded (a cued one ahead becomes primed once it is next); freed players load
    /// the newly wanted cards.
    func sync(_ wants: [FeedPlayerPoolPlan.Want], items: [FeedItem]) {
        let priorWants = lastWants
        lastWants = wants
        lastItems = items
        currentCardId = wants.first { $0.role == .current }?.id
        let byId = Dictionary(items.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        let next = FeedPlayerPoolPlan.assign(wanted: wants.map(\.id), slots: slots, capacity: capacity)
        while players.count < next.count { add(YouTubePlayerController(videoId: "", autoplay: false, startAt: nil, vars: vars)) }
        var updated = next
        if updated.count < players.count { updated += Array(repeating: nil, count: players.count - updated.count) }
        for (index, cardId) in updated.enumerated() {
            var player = players[index]
            let previous = slots.indices.contains(index) ? slots[index] : nil
            guard let cardId, let item = byId[cardId], let video = item.video,
                  let want = wants.first(where: { $0.id == cardId }) else {
                if previous != nil { player.release() }
                updated[index] = nil
                continue
            }
            // Every pool player runs on the pool's own parameters (the resolved store mode, the identity): a card
            // whose captions are missing or slow keeps the same player, never one with YouTube's controls.
            var start = FeedPlayerPolicy.playerStart(for: item)
            if player.vars != vars {
                if previous == cardId, player.hasFrame { start = player.currentTime }
                player.tearDown()
                player = YouTubePlayerController(videoId: "", autoplay: false, startAt: nil, vars: vars)
                observeFailures(of: player)
                players[index] = player
            }
            if previous != cardId || player.videoId != video.videoId {
                player.load(videoId: video.videoId, startAt: start,
                            style: want.primes ? .prime : .cue)
            } else if want.role == .next, Tuning.feedPlayerPrimesNext,
                      priorWants.first(where: { $0.id == cardId })?.role != .next {
                // Only promote a newly upcoming card. Repeated caption updates must never
                // interrupt the current player's first play with another muted prime.
                player.prime()
            }
            park(player)
        }
        if updated != slots { slots = updated }
    }

    /// FE-19: the parameters for a config and the learner's target language (nil keeps the last one). The pages are
    /// fixed for their life, so when the parameters change (store mode switched, another identity, another caption
    /// language in store mode) every player is torn down and the cards get new ones at once; otherwise a no-op.
    func configure(config: RemoteConfig, captionLanguage: String?) {
        if let captionLanguage { self.captionLanguage = captionLanguage }
        let next = YouTubePlayerVars.make(config: config, bundleIdentifier: Bundle.main.bundleIdentifier,
                                          captionLanguage: self.captionLanguage)
        guard next != vars else { return }
        vars = next
        let wasWarm = !players.isEmpty
        for player in players { player.tearDown() }
        players = []
        slots = []
        if !lastWants.isEmpty {
            sync(lastWants, items: lastItems)
        } else if wasWarm {
            warmUp()
        }
    }

    /// A new feed generation must never receive a previous iframe's callbacks.
    func resetFeedControllers() {
        releaseAll()
        for player in players { player.tearDown() }
        players = []
        slots = []
        warmUp()
    }

    /// Every card lets go (a refresh): players stay warm, empty.
    func releaseAll() {
        lastWants = []
        lastItems = []
        for player in players { player.release() }
        currentCardId = nil
        slots = Array(repeating: nil, count: players.count)
    }

    private func add(_ player: YouTubePlayerController) {
        observeFailures(of: player)
        players.append(player)
        park(player)
    }

    private func observeFailures(of player: YouTubePlayerController) {
        player.isPooled = true
        player.onFailure = { [weak self, weak player] failure in
            guard let self, let player, let index = self.players.firstIndex(where: { $0 === player }),
                  self.slots.indices.contains(index), let cardId = self.slots[index] else { return }
            self.onFailure?(cardId, failure, cardId != self.currentCardId)
        }
    }

    /// A card let go of `player`'s web view (it scrolled away, or its page was taken down). Sound always goes
    /// with a picture: a player nobody shows is paused, and waits in the window like the other spares.
    func reclaim(_ player: YouTubePlayerController) {
        guard player.host == nil, players.contains(where: { $0 === player }) else { return }
        if player.isPlaying { player.pause() }
        park(player, evenInWindow: true)
    }

    /// A player that no card shows still needs a window, or WebKit stops loading and
    /// playing it: it waits, invisible, behind the app's content. A player a card is
    /// showing is never touched (`YouTubePlayerController.host`).
    private func park(_ player: YouTubePlayerController, evenInWindow: Bool = false) {
        guard player.host == nil, let webView = player.webView, evenInWindow || webView.window == nil,
              webView.superview !== parking, let window = Self.keyWindow() else { return }
        if parking.superview !== window {
            parking.frame = window.bounds
            window.insertSubview(parking, at: 0)
        }
        webView.frame = parking.bounds
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.translatesAutoresizingMaskIntoConstraints = true
        parking.addSubview(webView)
        player.noteShown()
        #if DEBUG
        FeedDebugTrail.shared.note("pool parks \(FeedDebugTrail.short(player.videoId))")
        #endif
    }

    /// Memory warning: keep only the player of the card on screen, and keep the pool at
    /// two (on screen and next) for the rest of the run.
    private func shed() {
        capacity = min(capacity, 2)
        var keptPlayers: [YouTubePlayerController] = []
        var keptSlots: [String?] = []
        for (index, player) in players.enumerated() {
            let cardId = slots.indices.contains(index) ? slots[index] : nil
            if let cardId, cardId == currentCardId {
                keptPlayers.append(player)
                keptSlots.append(cardId)
            } else {
                player.tearDown()
            }
        }
        players = keptPlayers
        slots = keptSlots
    }

    private static func keyWindow() -> UIWindow? {
        let windows = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.flatMap(\.windows)
        return windows.first { $0.isKeyWindow } ?? windows.first
    }
}

// MARK: - View

/// Hosts the controller's shared WKWebView. Re-parents the same web view into
/// whichever container is currently mounted (portrait or fullscreen, or another feed
/// card), so the video never reloads when switching. The container claims the player
/// (`YouTubePlayerController.host`) for as long as it is mounted and gives it back when
/// it goes (`YouTubePlayerPool.reclaim`).
struct YouTubeEmbedView: UIViewRepresentable {
    let controller: YouTubePlayerController
    /// A value that changes whenever this view should re-claim the shared web
    /// view (e.g. when returning from fullscreen), forcing `updateUIView` to run
    /// and re-parent the player back into this container.
    var attachmentToken: AnyHashable = 0

    func makeUIView(context: Context) -> YouTubePlayerHostView {
        let container = YouTubePlayerHostView()
        container.backgroundColor = .clear
        container.show(controller)
        return container
    }

    func updateUIView(_ uiView: YouTubePlayerHostView, context: Context) {
        uiView.show(controller)
    }

    static func dismantleUIView(_ uiView: YouTubePlayerHostView, coordinator: ()) {
        uiView.letGo()
    }
}

/// The view a card (or Watch) shows a player in. It is the only thing that moves the player's web view while
/// it is mounted: it takes the web view in when it is given a player, again whenever it finds the web view
/// elsewhere as it joins a window or lays out (so a claim can never be left without its picture), and hands the
/// player back to the pool when it is taken down.
final class YouTubePlayerHostView: UIView {
    private weak var controller: YouTubePlayerController?

    /// Show `next` here (idempotent). The last view asked to show a player holds it.
    func show(_ next: YouTubePlayerController) {
        if controller !== next { letGo() }
        controller = next
        next.host = self
        attachIfNeeded()
    }

    /// This view is going away, or shows another player now.
    func letGo() {
        guard let previous = controller else { return }
        controller = nil
        guard previous.host === self else { return }
        previous.host = nil
        previous.noteShown()
        #if DEBUG
        FeedDebugTrail.shared.note("host lets go \(FeedDebugTrail.short(previous.videoId))")
        #endif
        YouTubePlayerPool.shared.reclaim(previous)
    }

    /// Whether the player's web view sits in this view (the picture is where the card is).
    var showsPlayer: Bool {
        guard let controller, controller.host === self, let webView = controller.webView else { return false }
        return webView.superview === self
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        if window != nil { attachIfNeeded() }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        attachIfNeeded()
    }

    private func attachIfNeeded() {
        guard let controller, controller.host === self, let wv = controller.webView, wv.superview !== self else { return }
        wv.removeFromSuperview()
        wv.autoresizingMask = []
        wv.translatesAutoresizingMaskIntoConstraints = false
        // YouTube's own chrome is hidden (controls=0) and the app draws its own
        // labelled transport controls, so the page's invisible buttons must not
        // reach VoiceOver; the host view supplies the accessible name.
        // FE-19 store mode (controls=1): YouTube's own controls are the player's UI, so
        // VoiceOver reaches them and the container is not one opaque element.
        let youTubeControls = controller.vars.controls
        wv.accessibilityElementsHidden = !youTubeControls
        // With the only subtree hidden there would be nothing left for VoiceOver
        // to focus, so the container itself becomes the element that the SwiftUI
        // `.accessibilityLabel("Video: …")` names.
        isAccessibilityElement = !youTubeControls
        accessibilityTraits = youTubeControls ? [] : .image
        addSubview(wv)
        NSLayoutConstraint.activate([
            wv.leadingAnchor.constraint(equalTo: leadingAnchor),
            wv.trailingAnchor.constraint(equalTo: trailingAnchor),
            wv.topAnchor.constraint(equalTo: topAnchor),
            wv.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
        controller.noteShown()
        #if DEBUG
        FeedDebugTrail.shared.note("host takes \(FeedDebugTrail.short(controller.videoId)) window \(window == nil ? 0 : 1)")
        #endif
    }
}
