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
//  If the IFrame API does not come up in `Tuning.youTubeApiReadyTimeoutSeconds`, a
//  player falls back to the direct embed URL it used before (one page per video),
//  where errors are read from the page's player response and error overlay.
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
    private(set) var webView: WKWebView!

    /// Every refusal, for the pool (the feed drops the card). Called once per load.
    @ObservationIgnored var onFailure: ((PlaybackFailure) -> Void)?

    /// How a video is loaded into the page.
    enum LoadStyle: String {
        case play, prime, cue
    }

    private enum Mode { case api, direct }

    @ObservationIgnored private var mode: Mode = .api
    @ObservationIgnored private var apiReady = false
    /// Bumped by every load; the page tags its messages with it, so a late message about
    /// the previous video is ignored.
    @ObservationIgnored private var generation = 0
    @ObservationIgnored private var pendingStyle: LoadStyle = .cue
    @ObservationIgnored private var apiTimeout: Task<Void, Never>?
    @ObservationIgnored private var navigationProxy: NavigationProxy?

    /// IFrame API host pages that never came up in this run; from two on, new players
    /// start on the direct embed.
    private static var apiFailures = 0
    private static let log = Logger(subsystem: "app.okiri", category: "player")

    init(videoId: String, autoplay: Bool = true, startAt: Double? = nil) {
        self.videoId = videoId
        self.autoplay = autoplay
        self.startAt = startAt
        if Self.apiFailures >= 2 { mode = .direct }
        setupWebView()
        if !videoId.isEmpty { load(videoId: videoId, startAt: startAt, style: autoplay ? .play : .cue) }
    }

    /// A warm player with no video (the pool's spares): the API page loads now, so the
    /// first card does not wait for it.
    convenience init() {
        self.init(videoId: "", autoplay: false, startAt: nil)
    }

    // MARK: Commands

    func play() {
        command("okiriPlay()", direct: "if(p&&p.playVideo) p.playVideo();")
    }

    func pause() { command("okiriPause()", direct: "if(p&&p.pauseVideo) p.pauseVideo();") }

    func seek(to time: Double) {
        let t = max(0, time.isFinite ? time : 0)
        currentTime = t
        command("okiriSeek(\(t))", direct: "if(p&&p.seekTo) p.seekTo(\(t), true);")
    }

    func setRate(_ rate: Double) {
        playbackRate = rate
        command("okiriRate(\(rate))", direct: "if(p&&p.setPlaybackRate) p.setPlaybackRate(\(rate));")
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
        switch mode {
        case .api:
            if apiReady { sendLoad() } else { armApiTimeout() }
        case .direct:
            loadDirect()
        }
    }

    /// A cued player becomes the next card: buffer it muted and pause on its first frame.
    func prime() {
        guard !videoId.isEmpty, failure == nil, !hasFrame else { return }
        switch mode {
        case .api:
            if apiReady { evaluate("okiriPrime(\(generation))") } else { pendingStyle = .prime }
        case .direct:
            break   // the direct embed has no muted preload; the card plays it on arrival
        }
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
        if mode == .api, apiReady { evaluate("okiriStop()") } else if mode == .direct { webView?.stopLoading() }
    }

    /// Stop and release the page for good (memory warning, Watch closing). The
    /// controller is not reused afterwards.
    func tearDown() {
        apiTimeout?.cancel()
        pause()
        isPlaying = false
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
        // The direct embed's bridge; the API host page carries its own.
        let script = WKUserScript(source: Self.directBridgeJS, injectionTime: .atDocumentEnd, forMainFrameOnly: true)
        userContent.addUserScript(script)
        config.userContentController = userContent

        let wv = WKWebView(frame: .zero, configuration: config)
        wv.scrollView.isScrollEnabled = false
        wv.scrollView.bounces = false
        wv.isOpaque = false
        wv.backgroundColor = .black
        wv.scrollView.backgroundColor = .black
        wv.customUserAgent = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
        let nav = NavigationProxy()
        nav.controller = self
        wv.navigationDelegate = nav
        navigationProxy = nav
        self.webView = wv
        if mode == .api { loadHost() }
    }

    private func loadHost() {
        apiReady = false
        webView.loadHTMLString(Self.hostHTML, baseURL: URL(string: Tuning.youTubeEmbedOrigin))
    }

    private func sendLoad() {
        let start = max(0, startAt ?? 0)
        let style = pendingStyle == .prime && !Tuning.feedPlayerPrimesNext ? LoadStyle.cue : pendingStyle
        let id = videoId.replacingOccurrences(of: "'", with: "")
        evaluate("okiriLoad(\(generation),'\(id)',\(start.isFinite ? start : 0),'\(style.rawValue)')")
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
        guard mode == .api, !apiReady, !videoId.isEmpty else { return }
        Self.apiFailures += 1
        Self.log.error("IFrame API did not come up; falling back to the direct embed")
        mode = .direct
        loadDirect()
    }

    private func loadDirect() {
        let style = pendingStyle
        if let url = URL(string: Self.embedURL(videoId, autoplay: style == .play, startAt: startAt)) {
            webView.load(URLRequest(url: url))
        }
    }

    /// The web content process died (memory): bring the page back with the same video, cued.
    fileprivate func webContentDidTerminate() {
        Self.log.error("player web content terminated; reloading")
        let id = videoId, start = startAt
        apiReady = false
        if mode == .api { loadHost() }
        if !id.isEmpty { load(videoId: id, startAt: start, style: .cue) }
    }

    private func command(_ api: String, direct: String) {
        switch mode {
        case .api: if apiReady { evaluate(api) }
        case .direct: evaluate("(function(){var p=document.getElementById('movie_player');\(direct)})();")
        }
    }

    private func evaluate(_ js: String) {
        webView?.evaluateJavaScript(js + "; true;", completionHandler: nil)
    }

    private static func embedURL(_ id: String, autoplay: Bool = true, startAt: Double? = nil) -> String {
        // controls=0 + fs=0 + disablekb=1 hides YouTube's own chrome; we render
        // our own native controls on top in SwiftUI.
        let start = startAt.map { $0.isFinite ? "&start=\(Int(max(0, $0)))" : "" } ?? ""
        return "https://www.youtube.com/embed/\(id)?enablejsapi=1&playsinline=1&autoplay=\(autoplay ? 1 : 0)&controls=0&modestbranding=1&rel=0&iv_load_policy=3&cc_load_policy=0&fs=0&disablekb=1&origin=\(Tuning.youTubeEmbedOrigin)\(start)"
    }

    // MARK: Messages

    fileprivate func receive(_ body: [String: Any]) {
        guard let type = body["type"] as? String else { return }
        if type == "api" {
            apiReady = true
            apiTimeout?.cancel()
            apiTimeout = nil
            if !videoId.isEmpty { sendLoad() }
            return
        }
        // Everything else is about one load: drop what concerns an earlier one.
        if mode == .api, let gen = body["gen"] as? Int, gen != generation { return }
        switch type {
        case "ready":   // the direct embed found its player
            isReady = true
            if let d = body["duration"] as? Double, d > 0 { duration = d }
        case "time", "state":
            if let c = body["current"] as? Double, c.isFinite { currentTime = c }
            if let d = body["duration"] as? Double, d > 0 { duration = d }
            if let state = body["state"] as? Int {
                // 1 = playing, 2 = paused, 0 = ended, 5 = cued, 3 = buffering, -1 = unstarted
                if state == 1 {
                    isPlaying = true
                    hasFrame = true
                } else if state == 2 || state == 0 {
                    isPlaying = false
                }
                if mode == .direct, state >= 0 { isReady = true }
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

    /// The IFrame API host page. Commands: okiriLoad(gen, id, start, 'play'|'prime'|'cue'),
    /// okiriPrime(gen), okiriPlay(), okiriPause(), okiriSeek(t), okiriRate(r), okiriStop().
    /// Messages: api, state, time, primed, error — each tagged with the load's `gen`.
    private static let hostHTML = """
    <!DOCTYPE html><html><head><meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no">
    <style>html,body{margin:0;padding:0;width:100%;height:100%;background:#000;overflow:hidden}\
    #player{position:absolute;top:0;left:0;width:100%;height:100%}</style>
    </head><body><div id="player"></div>
    <script>
    var P=null,apiReady=false,gen=0,vid=null,priming=false,primeStart=0,pending=null,poll=null;
    function send(o){o.gen=gen;try{window.webkit.messageHandlers.bridge.postMessage(o);}catch(e){}}
    function num(f){try{var v=f();return (typeof v==='number'&&isFinite(v))?v:0;}catch(e){return 0;}}
    function tick(){if(!P||!apiReady||!vid||priming)return;var s=-1;try{s=P.getPlayerState();}catch(e){}
      if(s===1)send({type:'time',current:num(function(){return P.getCurrentTime();}),duration:num(function(){return P.getDuration();}),state:s});}
    function onYouTubeIframeAPIReady(){
      P=new YT.Player('player',{width:'100%',height:'100%',playerVars:{playsinline:1,controls:0,modestbranding:1,rel:0,
        iv_load_policy:3,cc_load_policy:0,fs:0,disablekb:1,enablejsapi:1,origin:'\(Tuning.youTubeEmbedOrigin)',
        widget_referrer:'\(Tuning.youTubeEmbedOrigin)'},
        events:{
          onReady:function(){apiReady=true;if(poll)clearInterval(poll);poll=setInterval(tick,\(Tuning.youTubeTimePollMilliseconds));
            send({type:'api'});if(pending){var a=pending;pending=null;okiriLoad(a[0],a[1],a[2],a[3]);}},
          onStateChange:function(e){var s=e.data;
            if(priming){
              if(s===1){priming=false;try{P.pauseVideo();P.seekTo(primeStart,true);}catch(x){}
                send({type:'primed',current:primeStart,duration:num(function(){return P.getDuration();})});}
              return;}
            send({type:'state',state:s,current:num(function(){return P.getCurrentTime();}),duration:num(function(){return P.getDuration();})});},
          onError:function(e){priming=false;send({type:'error',code:e.data});}
        }});
    }
    function okiriLoad(g,id,start,how){gen=g;vid=id;priming=false;
      if(!apiReady){pending=[g,id,start,how];return;}
      var a={videoId:id};if(start>0)a.startSeconds=start;
      try{
        if(how==='cue'){P.cueVideoById(a);}
        else if(how==='prime'){priming=true;primeStart=start>0?start:0;P.mute();P.loadVideoById(a);}
        else{P.unMute();P.loadVideoById(a);}
      }catch(x){send({type:'error',code:-1});}}
    function okiriPrime(g){if(g!==gen||!apiReady||!P||priming)return;var s=-1;try{s=P.getPlayerState();}catch(x){}
      if(s===5||s===-1){priming=true;primeStart=num(function(){return P.getCurrentTime();});try{P.mute();P.playVideo();}catch(x){}}}
    function okiriPlay(){if(!P)return;priming=false;try{P.unMute();P.playVideo();}catch(x){}}
    function okiriPause(){if(!P)return;priming=false;try{P.pauseVideo();}catch(x){}}
    function okiriSeek(t){try{P.seekTo(t,true);}catch(x){}}
    function okiriRate(r){try{P.setPlaybackRate(r);}catch(x){}}
    function okiriStop(){priming=false;vid=null;try{P.stopVideo();}catch(x){}}
    </script>
    <script src="https://www.youtube.com/iframe_api"></script>
    </body></html>
    """

    /// Injected into the direct embed page (the fallback): finds the page's own player,
    /// reports ready/time/state, and reads a refusal from the player response
    /// (playabilityStatus) or the error overlay, as the IFrame API's codes.
    private static let directBridgeJS = """
    (function() {
      if (!/\\/embed\\//.test(location.pathname)) return;
      var pollId = null, ready = false, failed = false;
      function send(obj) { try { window.webkit.messageHandlers.bridge.postMessage(obj); } catch(e) {} }
      function refusal(p) {
        try {
          var r = p && p.getPlayerResponse && p.getPlayerResponse();
          var s = r && r.playabilityStatus && r.playabilityStatus.status;
          if (s && s !== 'OK') return s === 'ERROR' ? 100 : 150;
        } catch(e) {}
        var el = document.querySelector('.ytp-error');
        if (el && el.offsetParent !== null) return 100;
        return 0;
      }
      function check(p) {
        if (failed) return true;
        var code = refusal(p);
        if (code) { failed = true; send({ type: 'error', code: code }); return true; }
        return false;
      }
      function setup() {
        var p = document.getElementById('movie_player');
        if (check(p)) return true;
        if (p && typeof p.getPlayerState === 'function') {
          if (!ready) {
            ready = true;
            send({ type: 'ready', duration: p.getDuration() || 0 });
            try { p.addEventListener('onError', function(c) { if (!failed) { failed = true; send({ type: 'error', code: c }); } }); } catch(e) {}
          }
          if (pollId) clearInterval(pollId);
          pollId = setInterval(function() {
            try {
              if (check(p)) { clearInterval(pollId); return; }
              send({ type: 'time', current: p.getCurrentTime(), duration: p.getDuration(), state: p.getPlayerState() });
            } catch(e) {}
          }, \(Tuning.youTubeTimePollMilliseconds));
          return true;
        }
        return false;
      }
      var finder = setInterval(function() { if (setup()) clearInterval(finder); }, \(Tuning.youTubePlayerFinderMilliseconds));
    })();
    true;
    """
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
    @ObservationIgnored private var players: [YouTubePlayerController] = []
    @ObservationIgnored private var currentCardId: String?
    @ObservationIgnored private var capacity = Tuning.feedPlayerPoolSize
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

    /// App launch: one player loads the IFrame API now, so the first card is fast too.
    func warmUp() {
        guard players.isEmpty else { return }
        add(YouTubePlayerController())
        slots = [nil]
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
        currentCardId = wants.first { $0.role == .current }?.id
        let byId = Dictionary(items.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        let next = FeedPlayerPoolPlan.assign(wanted: wants.map(\.id), slots: slots, capacity: capacity)
        while players.count < next.count { add(YouTubePlayerController()) }
        var updated = next
        if updated.count < players.count { updated += Array(repeating: nil, count: players.count - updated.count) }
        for (index, cardId) in updated.enumerated() {
            let player = players[index]
            let previous = slots.indices.contains(index) ? slots[index] : nil
            guard let cardId, let item = byId[cardId], let video = item.video,
                  let want = wants.first(where: { $0.id == cardId }) else {
                if previous != nil { player.release() }
                updated[index] = nil
                continue
            }
            if previous != cardId || player.videoId != video.videoId {
                player.load(videoId: video.videoId, startAt: FeedPlayerPolicy.playerStart(for: item),
                            style: want.primes ? .prime : .cue)
            } else if want.primes {
                player.prime()
            }
            park(player)
        }
        if updated != slots { slots = updated }
    }

    /// Every card lets go (a refresh): players stay warm, empty.
    func releaseAll() {
        for player in players { player.release() }
        currentCardId = nil
        slots = Array(repeating: nil, count: players.count)
    }

    private func add(_ player: YouTubePlayerController) {
        player.onFailure = { [weak self, weak player] failure in
            guard let self, let player, let index = self.players.firstIndex(where: { $0 === player }),
                  self.slots.indices.contains(index), let cardId = self.slots[index] else { return }
            self.onFailure?(cardId, failure, cardId != self.currentCardId)
        }
        players.append(player)
        park(player)
    }

    /// A player that no card shows still needs a window, or WebKit stops loading and
    /// playing it: it waits, invisible, behind the app's content.
    private func park(_ player: YouTubePlayerController) {
        guard let webView = player.webView, webView.window == nil, let window = Self.keyWindow() else { return }
        if parking.superview !== window {
            parking.frame = window.bounds
            window.insertSubview(parking, at: 0)
        }
        webView.frame = parking.bounds
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.translatesAutoresizingMaskIntoConstraints = true
        parking.addSubview(webView)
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
/// card), so the video never reloads when switching.
struct YouTubeEmbedView: UIViewRepresentable {
    let controller: YouTubePlayerController
    /// A value that changes whenever this view should re-claim the shared web
    /// view (e.g. when returning from fullscreen), forcing `updateUIView` to run
    /// and re-parent the player back into this container.
    var attachmentToken: AnyHashable = 0

    func makeUIView(context: Context) -> UIView {
        let container = UIView()
        container.backgroundColor = .clear
        attach(to: container)
        return container
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        if controller.webView.superview !== uiView {
            attach(to: uiView)
        }
    }

    private func attach(to container: UIView) {
        let wv = controller.webView!
        wv.removeFromSuperview()
        wv.autoresizingMask = []
        wv.translatesAutoresizingMaskIntoConstraints = false
        // YouTube's own chrome is hidden (controls=0) and the app draws its own
        // labelled transport controls, so the page's invisible buttons must not
        // reach VoiceOver; the host view supplies the accessible name.
        wv.accessibilityElementsHidden = true
        // With the only subtree hidden there would be nothing left for VoiceOver
        // to focus, so the container itself becomes the element that the SwiftUI
        // `.accessibilityLabel("Video: …")` names.
        container.isAccessibilityElement = true
        container.accessibilityTraits = .image
        container.addSubview(wv)
        NSLayoutConstraint.activate([
            wv.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            wv.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            wv.topAnchor.constraint(equalTo: container.topAnchor),
            wv.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])
    }
}
