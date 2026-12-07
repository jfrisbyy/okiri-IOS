//
//  FeedPlaybackTests.swift
//  FluentFrenchIOSTests
//
//  The For You screen's view-free decisions (`FeedPlayback.swift`): which cards
//  keep a player, when the card on screen plays, the clip and Short loop, the
//  watch meter, subtitle pacing, word lookup and capture origin, the screen
//  state, chrome rules and quick-check option states. Text here is synthetic
//  ("Alpha w1 w2."), never French a learner would see.
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct FeedPlaybackTests {

    // MARK: - Fixtures

    private func videoItem(_ id: String, kind: FeedKind = .short, duration: Int = 60,
                           window: ClipWindow? = nil, targetAudio: Bool = true) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(
            id: "yt:\(id)",
            kind: kind,
            topic: .music,
            level: nil,
            title: "Title \(id)",
            source: FeedSource(creator: "Creator \(id)", platform: .youtube, url: nil),
            video: FeedVideo(
                videoId: videoId,
                durationSeconds: duration,
                clipStart: window?.start,
                clipEnd: window?.end,
                isShort: kind == .short,
                thumbnailUrl: "thumb",
                isTargetLanguageAudio: targetAudio,
                requiresTargetTranscript: kind == .clip && !targetAudio
            )
        )
    }

    private func practiceItem(_ id: String, kind: FeedKind = .quickCheck) -> FeedItem {
        FeedItem(id: id, kind: kind, topic: .learning, level: nil, title: "Practice",
                 source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
    }

    // MARK: - Players

    @Test func retainsTheCardOnScreenAndItsNeighboursOnly() {
        let items = [videoItem("a"), videoItem("b"), practiceItem("q"), videoItem("c"), videoItem("d")]
        #expect(FeedPlayerPolicy.retainedIds(in: items, currentIndex: 0) == ["yt:a", "yt:b"])
        #expect(FeedPlayerPolicy.retainedIds(in: items, currentIndex: 1) == ["yt:a", "yt:b"],
                "a practice card holds no player")
        #expect(FeedPlayerPolicy.retainedIds(in: items, currentIndex: 3) == ["yt:c", "yt:d"])
        #expect(FeedPlayerPolicy.retainedIds(in: items, currentIndex: 99) == ["yt:c", "yt:d"], "clamped to the end")
        #expect(FeedPlayerPolicy.retainedIds(in: [], currentIndex: 0).isEmpty)
    }

    @Test func aClipGetsAPlayerOnlyOnceItsWindowIsChosen() {
        #expect(FeedPlayerPolicy.canCreatePlayer(for: videoItem("s")))
        #expect(!FeedPlayerPolicy.canCreatePlayer(for: videoItem("c", kind: .clip, duration: 600)))
        #expect(FeedPlayerPolicy.canCreatePlayer(for: videoItem("c", kind: .clip, duration: 600,
                                                                window: ClipWindow(start: 100, end: 140))))
        #expect(!FeedPlayerPolicy.canCreatePlayer(for: practiceItem("q")))
        #expect(FeedPlayerPolicy.playerStart(for: videoItem("c", kind: .clip, duration: 600,
                                                           window: ClipWindow(start: 100, end: 140))) == 100)
        #expect(FeedPlayerPolicy.playerStart(for: videoItem("s")) == nil, "a Short opens at its start")
    }

    @Test func onlyTheVisibleUncoveredUnpausedCardPlays() {
        #expect(FeedPlayerPolicy.shouldPlay(isCurrent: true, screenVisible: true, overlayPresented: false, userPaused: false))
        #expect(!FeedPlayerPolicy.shouldPlay(isCurrent: false, screenVisible: true, overlayPresented: false, userPaused: false))
        #expect(!FeedPlayerPolicy.shouldPlay(isCurrent: true, screenVisible: false, overlayPresented: false, userPaused: false))
        #expect(!FeedPlayerPolicy.shouldPlay(isCurrent: true, screenVisible: true, overlayPresented: true, userPaused: false))
        #expect(!FeedPlayerPolicy.shouldPlay(isCurrent: true, screenVisible: true, overlayPresented: false, userPaused: true))
    }

    @Test func playersStayInsideTheirWindow() {
        let window = ClipWindow(start: 100, end: 140)
        #expect(FeedPlayerPolicy.seekTarget(window: window, time: 0, playerDuration: 0) == 100, "seek to the clip when ready")
        #expect(FeedPlayerPolicy.seekTarget(window: window, time: 120, playerDuration: 600) == nil, "inside: leave it")
        #expect(FeedPlayerPolicy.seekTarget(window: window, time: 140, playerDuration: 600) == 100, "loop at the end")
        #expect(FeedPlayerPolicy.seekTarget(window: window, time: .nan, playerDuration: 600) == 100)
        // A Short whose stated length rounds past the player's own end still loops.
        let short = ClipWindow(start: 0, end: 60)
        let margin = Tuning.feedLoopEndMarginSeconds
        #expect(FeedPlayerPolicy.seekTarget(window: short, time: 59.8 - margin, playerDuration: 59.8) == 0)
        #expect(FeedPlayerPolicy.seekTarget(window: short, time: 30, playerDuration: 59.8) == nil)
    }

    @Test func progressAndFullVideoStart() {
        let window = ClipWindow(start: 100, end: 140)
        #expect(FeedPlayerPolicy.progress(in: window, time: 120) == 0.5)
        #expect(FeedPlayerPolicy.progress(in: window, time: 10) == 0)
        #expect(FeedPlayerPolicy.progress(in: window, time: 500) == 1)
        let clip = videoItem("c", kind: .clip, duration: 600, window: window)
        #expect(FeedPlayerPolicy.fullVideoStart(for: clip) == 140, "the full episode opens where the clip ended")
        #expect(FeedPlayerPolicy.fullVideoStart(for: videoItem("s")) == nil)
        #expect(FeedPlayerPolicy.fullVideoStart(for: videoItem("c", kind: .clip, duration: 600)) == nil)
    }

    @Test func nextIdMovesOnOneCard() {
        let items = [videoItem("a"), videoItem("b")]
        #expect(FeedPlayerPolicy.nextId(after: "yt:a", in: items) == "yt:b")
        #expect(FeedPlayerPolicy.nextId(after: "yt:b", in: items) == nil)
        #expect(FeedPlayerPolicy.nextId(after: nil, in: items) == nil)
        #expect(FeedPlayerPolicy.nextId(after: "missing", in: items) == nil)
    }

    // MARK: - Watching

    @Test func watchMeterCountsForwardPlaybackOnly() {
        var meter = FeedWatchMeter()
        meter.observe(time: 10, isPlaying: true)
        meter.observe(time: 11, isPlaying: true)
        meter.observe(time: 12, isPlaying: true)
        #expect(meter.watchedSeconds == 2)
        meter.observe(time: 50, isPlaying: true)
        #expect(meter.watchedSeconds == 2, "a seek forward is not watching")
        meter.observe(time: 10, isPlaying: true)
        #expect(meter.watchedSeconds == 2, "a loop back is not watching")
        meter.observe(time: 11, isPlaying: false)
        #expect(meter.watchedSeconds == 2, "paused samples add nothing")
        meter.breakRun()
        meter.observe(time: 12, isPlaying: true)
        meter.observe(time: 13, isPlaying: true)
        #expect(meter.watchedSeconds == 3)
        meter.observe(time: .infinity, isPlaying: true)
        #expect(meter.watchedSeconds == 3)
    }

    // MARK: - Subtitles

    @Test func subtitleWordsArePacedOverTheLine() {
        let line = TranscriptSegment(id: "s0", text: "Alpha w1 w2 w3", start: 10, duration: 4)
        #expect(FeedSubtitleProgress.spokenWordCount(wordCount: 4, segment: line, at: 9) == 0)
        #expect(FeedSubtitleProgress.spokenWordCount(wordCount: 4, segment: line, at: 10) == 1, "the first word is being spoken")
        #expect(FeedSubtitleProgress.spokenWordCount(wordCount: 4, segment: line, at: 11.5) == 2)
        #expect(FeedSubtitleProgress.spokenWordCount(wordCount: 4, segment: line, at: 30) == 4)
        let instant = TranscriptSegment(id: "s1", text: "Alpha w1", start: 10, duration: 0)
        #expect(FeedSubtitleProgress.spokenWordCount(wordCount: 2, segment: instant, at: 10) == 2)
        #expect(FeedSubtitleProgress.spokenWordCount(wordCount: 0, segment: line, at: 11) == 0)
    }

    // MARK: - Word lookup

    @Test func lookupWordsFollowTheWatchRule() {
        #expect(FeedWordLookup.word(from: "«Alpha,") == "Alpha")
        #expect(FeedWordLookup.word(from: "a") == nil, "too short")
        #expect(FeedWordLookup.word(from: "2024") == nil, "a number is not a word")
        #expect(FeedWordLookup.word(from: "...") == nil)
    }

    @Test func captureOriginIsNativeOnlyForTargetAudio() {
        #expect(FeedWordLookup.origin(for: videoItem("s").video) == .nativeFrench)
        #expect(FeedWordLookup.origin(for: videoItem("c", kind: .clip, duration: 600, targetAudio: false).video)
                == .providerTranslated)
        #expect(FeedWordLookup.origin(for: nil) == .providerTranslated)
    }

    // MARK: - Screen state

    @Test func screenStateResolves() {
        func state(open: Bool = true, loaded: Bool = true, loading: Bool = false, count: Int = 0,
                   video: MediaServiceFailure? = nil, news: NewsFailure? = nil) -> FeedScreenState {
            FeedScreenState.resolve(isOpen: open, hasLoaded: loaded, isLoading: loading, itemCount: count,
                                    videoFailure: video, newsFailure: news)
        }
        #expect(state(open: false, count: 3) == .locked)
        #expect(state(count: 3, video: .offline) == .feed, "cards beat a failure notice")
        #expect(state(loaded: false) == .loading)
        #expect(state(loading: true) == .loading)
        #expect(state(video: .offline) == .offline)
        #expect(state(news: .offline) == .offline)
        #expect(state(video: .noKey, news: .notConfigured) == .empty)
        #expect(state() == .empty)
    }

    // MARK: - Chrome and quick checks

    @Test func chromeRules() {
        #expect(FeedChromeRules.allowsSave(.short) && FeedChromeRules.allowsSave(.clip) && FeedChromeRules.allowsSave(.news))
        #expect(!FeedChromeRules.allowsSave(.quickCheck) && !FeedChromeRules.allowsSave(.speakPrompt))
        #expect(FeedChromeRules.doubleTapLikes(isLiked: false))
        #expect(!FeedChromeRules.doubleTapLikes(isLiked: true), "a double tap never unlikes")
        #expect(FeedChromeRules.sourceLine(FeedSource(creator: " Chan ", platform: .youtube, url: nil)) == "Chan · YouTube")
        #expect(FeedChromeRules.sourceLine(FeedSource(creator: "", platform: .news, url: nil)) == "News")
    }

    @Test func quickCheckOptionsReadOnceAnswered() {
        #expect(FeedQuickCheckOptionState.state(option: 0, chosen: nil, correctIndex: 1) == .open)
        #expect(FeedQuickCheckOptionState.state(option: 1, chosen: 0, correctIndex: 1) == .correct)
        #expect(FeedQuickCheckOptionState.state(option: 0, chosen: 0, correctIndex: 1) == .wrong)
        #expect(FeedQuickCheckOptionState.state(option: 2, chosen: 0, correctIndex: 1) == .faded)
        #expect(FeedQuickCheckOptionState.state(option: 1, chosen: 1, correctIndex: 1) == .correct)
    }

    @Test func fullVideoCarriesTheCardsVideo() {
        let clip = videoItem("c", kind: .clip, duration: 600, window: ClipWindow(start: 100, end: 140))
        let full = clip.fullVideo
        #expect(full?.videoId == clip.video?.videoId)
        #expect(full?.title == clip.title && full?.channel == clip.source.creator)
        #expect(full?.durationSeconds == 600 && full?.views == 0)
        #expect(practiceItem("q").fullVideo == nil)
    }
}
