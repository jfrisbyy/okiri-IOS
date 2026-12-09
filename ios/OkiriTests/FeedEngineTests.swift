//
//  FeedEngineTests.swift
//  OkiriTests
//
//  The For You feed engine: ClipFinder windows on synthetic transcripts, the
//  ranker's composition rules, the taste's deltas, clamps, reset and tolerant
//  decoding, the source mapping from fixture JSON (no network), and FeedModel
//  driven through stubbed sources. Transcript and word text here is synthetic
//  ("Alpha w w w."), never French a learner would see.
//

import Foundation
import Testing
@testable import Okiri

/// Records the requests a stubbed source saw.
nonisolated final class FeedRequestLog: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [FeedSourceRequest] = []

    func append(_ request: FeedSourceRequest) {
        lock.lock(); defer { lock.unlock() }
        stored.append(request)
    }

    var requests: [FeedSourceRequest] {
        lock.lock(); defer { lock.unlock() }
        return stored
    }
}

@MainActor
struct FeedEngineTests {
    private let now = EngineFixtures.now

    // MARK: - Fixtures

    /// A transcript line.
    private func line(_ index: Int, _ start: Double, _ duration: Double, _ text: String) -> TranscriptSegment {
        TranscriptSegment(id: "s\(index)", text: text, start: start, duration: duration)
    }

    /// `words` synthetic words, capitalised first, ending with `end`.
    private func sentence(_ words: Int, end: String = ".") -> String {
        let body = (0..<max(1, words)).map { $0 == 0 ? "Alpha" : "w\($0)" }.joined(separator: " ")
        return body + end
    }

    /// Consecutive 5-second lines, each a whole sentence of `words` words (2 words/s at 10).
    private func transcript(lines count: Int, from start: Double = 0, lineSeconds: Double = 5,
                            words: Int = 10, ends: (Int) -> String = { _ in "." }) -> [TranscriptSegment] {
        (0..<count).map { i in
            line(i, start + Double(i) * lineSeconds, lineSeconds, sentence(words, end: ends(i)))
        }
    }

    private func video(_ id: String, creator: String, kind: FeedKind = .short, topic: FeedTopic = .music,
                       duration: Int = 60, targetAudio: Bool = true, published: Date? = nil) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(
            id: "yt:\(videoId)", kind: kind, topic: topic, level: nil, title: "t-\(id)",
            source: FeedSource(creator: creator, platform: .youtube, url: nil),
            publishedAt: published,
            video: FeedVideo(videoId: videoId, durationSeconds: duration, isShort: kind == .short,
                             thumbnailUrl: "", isTargetLanguageAudio: targetAudio,
                             requiresTargetTranscript: kind == .clip && !targetAudio)
        )
    }

    private func news(_ id: String, creator: String = "outlet", topic: FeedTopic = .news,
                      level: CEFRLevel? = .B1) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: topic, level: level, title: "t-\(id)",
                 source: FeedSource(creator: creator, platform: .news, url: nil))
    }

    private func insert(_ id: String, kind: FeedKind) -> FeedItem {
        FeedItem(id: "\(kind.rawValue):\(id)", kind: kind, topic: .learning, level: nil, title: "t-\(id)",
                 source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil))
    }

    private func context(level: CEFRLevel = .A2, taste: FeedTaste = FeedTaste(),
                         watchingUnlocked: Bool = true) -> FeedRankContext {
        FeedRankContext(level: level, taste: taste, now: now, watchingUnlocked: watchingUnlocked, language: .french)
    }

    private func savedGap(_ id: String, meaning: String, source: SourceType = .reading) -> GapItem {
        var gap = EngineFixtures.gap(id, concept: nil, sourceType: source)
        gap.englishTranslation = meaning
        return gap
    }

    // MARK: - ClipFinder

    @Test func clipStartsAtASentenceAfterTheIntroAndEndsOnPunctuation() {
        // 40 lines of 5 s; every other line ends without punctuation, so only
        // pairs make sentences.
        var lines: [TranscriptSegment] = []
        for i in 0..<40 {
            let opens = i % 2 == 0
            let text = (opens ? "Alpha" : "w0") + " w w w w w w w w w" + (opens ? "" : ".")
            lines.append(line(i, Double(i) * 5, 5, text))
        }
        let choice = ClipFinder.choose(segments: lines, durationSeconds: 200)
        #expect(choice.method == .sentences)
        let w = choice.window
        #expect(w.start >= Tuning.feedClipIntroSkipSeconds, "never inside the intro")
        #expect(w.duration >= Tuning.feedClipMinSeconds && w.duration <= Tuning.feedClipMaxSeconds)
        let startLine = lines.first { $0.start == w.start }
        let endLine = lines.first { $0.start + $0.duration == w.end }
        #expect(startLine?.text.hasPrefix("Alpha") == true, "starts on a sentence start")
        #expect(endLine.map { ClipFinder.endsSentence($0.text) } == true, "ends on sentence-end punctuation")
        #expect(w.end <= 200 - Tuning.feedClipOutroSkipSeconds, "never into the outro")
    }

    @Test func clipPrefersTheTargetLengthAtComfortableDensity() {
        let lines = transcript(lines: 40)   // 2 words/s, every line a sentence
        let w = ClipFinder.bestWindow(segments: lines, durationSeconds: 200)
        #expect(w.duration == Tuning.feedClipTargetSeconds, "a whole-sentence window of exactly the target length exists")
    }

    @Test func clipRejectsWindowsOutsideTheReadableBand() {
        // First half far too dense (8 words/s), second half comfortable.
        let dense = transcript(lines: 20, words: 40)
        let calm = transcript(lines: 20, from: 100, words: 10)
        let w = ClipFinder.bestWindow(segments: dense + calm, durationSeconds: 220)
        #expect(w.start >= 100, "the dense stretch is never chosen")
        let sparse = transcript(lines: 40, words: 2)   // 0.4 words/s everywhere
        #expect(ClipFinder.choose(segments: sparse, durationSeconds: 200).method == .fallback)
    }

    @Test func reactionMarksBreakATieBetweenEqualWindows() {
        // Two identical stretches; the later one has "!" and "?" endings.
        let lines = transcript(lines: 40, ends: { i in i >= 24 && i < 32 ? (i % 2 == 0 ? "!" : "?") : "." })
        let w = ClipFinder.bestWindow(segments: lines, durationSeconds: 200)
        let inside = lines.filter { $0.start >= w.start && $0.start + $0.duration <= w.end }
        #expect(inside.map { ClipFinder.reactionMarks($0.text) }.reduce(0, +) >= 4, "the window takes in the reactions")
        let plain = ClipFinder.bestWindow(segments: transcript(lines: 40), durationSeconds: 200)
        #expect(plain.start == Tuning.feedClipIntroSkipSeconds, "without reactions the earliest equal window wins")
        #expect(w != plain)
    }

    @Test func unpunctuatedCaptionsFallBackToCaptionLines() {
        let lines = (0..<40).map { line($0, Double($0) * 5, 5, "alpha w w w w w w w w w") }
        let choice = ClipFinder.choose(segments: lines, durationSeconds: 200)
        #expect(choice.method == .captionLines)
        #expect(choice.window.start >= Tuning.feedClipIntroSkipSeconds)
        #expect(choice.window.duration >= Tuning.feedClipMinSeconds && choice.window.duration <= Tuning.feedClipMaxSeconds)
    }

    @Test func noTranscriptUsesTheFixedFractionWindow() {
        let w = ClipFinder.bestWindow(segments: [], durationSeconds: 600)
        #expect(w.start == 600 * Tuning.feedClipFallbackStartFraction)
        #expect(w.duration == Tuning.feedClipTargetSeconds)
        #expect(ClipFinder.fallbackWindow(durationSeconds: 15) == ClipWindow(start: 0, end: 15), "a tiny video plays whole")
        #expect(ClipFinder.fallbackWindow(durationSeconds: 0) == ClipWindow(start: 0, end: Tuning.feedClipTargetSeconds))
        let blank = [line(0, 50, 5, "   ")]
        #expect(ClipFinder.choose(segments: blank, durationSeconds: 600).method == .fallback)
    }

    @Test func aClipWindowLoopsAndSnapsBackToItsStart() {
        let w = ClipWindow(start: 100, end: 140)
        #expect(w.seekTarget(at: 120) == nil)
        #expect(w.seekTarget(at: 140) == 100, "loop at the end")
        #expect(w.seekTarget(at: 0) == 100, "seek to the start")
        #expect(w.seekTarget(at: 100 - Tuning.feedClipSeekTolerance / 2) == nil, "a moment early is tolerated")
    }

    @Test func sentenceBoundaryRulesReadQuotesAndCase() {
        #expect(ClipFinder.endsSentence("Alpha w w.»"))
        #expect(ClipFinder.endsSentence("Alpha w w ?"))
        #expect(ClipFinder.endsSentence("Alpha…"))
        #expect(!ClipFinder.endsSentence("Alpha w w,"))
        #expect(ClipFinder.startsSentence("Alpha w", after: nil))
        #expect(ClipFinder.startsSentence("« Alpha", after: "w."))
        #expect(!ClipFinder.startsSentence("alpha w", after: "w."), "lower case is a continuation")
        #expect(!ClipFinder.startsSentence("Alpha w", after: "w w"), "the line before did not end a sentence")
        #expect(ClipFinder.wordCount("Alpha  w-1 , w2") == 3)
        #expect(ClipFinder.reactionMarks("Alpha?! w!") == 3)
    }

    // MARK: - FeedTaste

    @Test func signalsMoveAffinityByTheTunedDeltas() {
        var taste = FeedTaste()
        let item = video("a", creator: "c")
        taste.record(.liked, item: item)
        #expect(abs(taste.affinity(for: .music) - Tuning.feedTasteLikeDelta) < 1e-9)
        #expect(taste.isLiked(item.id))
        taste.record(.unliked, item: item)
        #expect(abs(taste.affinity(for: .music)) < 1e-9)
        #expect(!taste.isLiked(item.id))
        taste.record(.watched(fraction: 1), item: item)
        let full = Tuning.feedTasteWatchedWeight * (1 - Tuning.feedTasteWatchedNeutralFraction)
        #expect(abs(taste.affinity(for: .music) - full) < 1e-9)
        taste.record(.watched(fraction: 7), item: item)   // clamped to 1
        #expect(abs(taste.affinity(for: .music) - 2 * full) < 1e-9)
        taste.record(.skippedFast, item: item)
        #expect(abs(taste.affinity(for: .music) - (2 * full + Tuning.feedTasteSkipDelta)) < 1e-9)
    }

    @Test func affinityIsClampedToTheTunedRange() {
        var taste = FeedTaste()
        let item = video("a", creator: "c", topic: .sports)
        for _ in 0..<20 { taste.record(.saved, item: item) }
        #expect(taste.affinity(for: .sports) == Tuning.feedTasteAffinityRange.upperBound)
        for _ in 0..<40 { taste.record(.skippedFast, item: item) }
        #expect(taste.affinity(for: .sports) == Tuning.feedTasteAffinityRange.lowerBound)
        #expect(taste.learnedTopics.first?.barFraction == 0)
    }

    /// Engine audit A3/A4: a "not interested" tap turns down the VIDEO CHANNEL (a news
    /// outlet is never blocked by one story) and lowers the level-1 bar; it takes
    /// `Tuning.tasteDomainMuteNodes` DIFFERENT sub-topics of one domain, each turned down
    /// inside `Tuning.tasteNearBlockedDays`, to mute the domain, and the mute lapses with
    /// the marks behind it. Two taps on the same sub-topic never mute it.
    @Test func notInterestedTurnsDownTheCreatorAndEventuallyTheTopic() throws {
        let tree = try FeedTopicTreeTests.shippedTree()
        let day: TimeInterval = 86_400
        let sports = try #require(tree.level1Node(for: .sports))
        let subTopics = Array(tree.children(of: sports).prefix(max(3, Tuning.tasteDomainMuteNodes)))
        #expect(subTopics.count >= Tuning.tasteDomainMuteNodes, "the shipped tree has enough sports sub-topics")
        func card(_ id: String, creator: String, node: Int, topic: FeedTopic = .sports) -> FeedItem {
            var item = video(id, creator: creator, topic: topic)
            item.topics = [FeedTopicWeight(id: node, w: 1)]
            return item
        }
        func tap(_ taste: inout FeedTaste, _ item: FeedItem, at when: Date) {
            taste.record(.notInterested, item: item, features: TasteItemFeatures(item: item, tree: tree),
                         fit: .comfort, tree: tree, now: when)
        }
        var taste = FeedTaste()
        let first = card("a", creator: "  Some Channel ", node: subTopics[0])
        tap(&taste, first, at: now)
        #expect(taste.notInterestedCreators.contains("some channel"))
        #expect(!taste.allows(first))
        #expect(!taste.allows(video("b", creator: "some channel", topic: .music)), "every card of that creator")
        #expect(taste.allows(card("c", creator: "other", node: subTopics[0])), "the topic is only lowered at first")
        // A second tap on the SAME sub-topic (another channel) is still one corner of the domain.
        tap(&taste, card("d", creator: "x", node: subTopics[0]), at: now)
        #expect(!taste.notInterestedTopics.contains(.sports), "two taps on one sub-topic do not mute the domain")
        #expect(taste.allows(card("e", creator: "y", node: subTopics[1])))
        #expect(taste.affinity(for: .sports) < 0, "the level-1 bar still drops")
        // Different sub-topics of the domain, up to the mute count, mute it.
        for (i, node) in subTopics.dropFirst().prefix(Tuning.tasteDomainMuteNodes - 1).enumerated() {
            #expect(!taste.notInterestedTopics.contains(.sports), "\(i + 1) distinct sub-topics are not enough yet")
            tap(&taste, card("m\(i)", creator: "m\(i)", node: node), at: now)
        }
        #expect(taste.notInterestedTopics.contains(.sports),
                "\(Tuning.tasteDomainMuteNodes) different sub-topics mute the topic")
        #expect(!taste.allows(card("f", creator: "z", node: subTopics[0])))
        // The mute lapses with the marks: after `tasteNearBlockedDays` any later signal re-reads it.
        let later = now.addingTimeInterval((Tuning.tasteNearBlockedDays + 1) * day)
        let other = card("g", creator: "g", node: subTopics[0], topic: .music)
        taste.record(.liked, item: other, features: TasteItemFeatures(item: other, tree: tree), fit: .comfort, tree: tree, now: later)
        #expect(taste.notInterestedTopics.isEmpty, "the mute lapses with its marks")
        #expect(taste.allows(card("h", creator: "h", node: subTopics[1])))
    }

    /// Engine audit A4: one tap on one story is about the story, not its outlet.
    @Test func aNewsNotInterestedDoesNotBlockTheOutlet() {
        var taste = FeedTaste()
        taste.record(.notInterested, item: news("n1", creator: "Some Outlet", topic: .politics))
        #expect(taste.notInterestedCreators.isEmpty, "a news card's creator is its outlet")
        #expect(taste.allows(news("n2", creator: "Some Outlet", topic: .sports)))
        #expect(taste.affinity(for: .politics) == Tuning.feedTasteNotInterestedDelta)
    }

    @Test func practiceCardsAreNotATaste() {
        var taste = FeedTaste()
        let check = insert("g1", kind: .quickCheck)
        taste.record(.liked, item: check)
        taste.record(.watched(fraction: 1), item: check)
        #expect(taste.learnedTopics.isEmpty)
        #expect(taste.isLiked(check.id), "the heart still remembers")
    }

    @Test func seenAndLikedListsAreCappedAndResetKeepsSettings() {
        var taste = FeedTaste()
        for i in 0..<(Tuning.feedSeenCap + 5) { taste.markSeen("id\(i)") }
        #expect(taste.recentlySeen.count == Tuning.feedSeenCap)
        #expect(!taste.hasSeen("id0") && taste.hasSeen("id\(Tuning.feedSeenCap + 4)"))
        taste.markSeen("id10")
        #expect(taste.recentlySeen.last == "id10", "seeing again moves it to the newest end")
        taste.hiddenKinds = [.news]
        taste.stretch = true
        taste.record(.liked, item: video("a", creator: "c"))
        taste.record(.notInterested, item: video("b", creator: "d"))
        taste.reset()
        #expect(taste.recentlySeen.isEmpty && taste.likedIds.isEmpty && taste.learnedTopics.isEmpty)
        #expect(taste.notInterestedCreators.isEmpty && taste.notInterestedTopics.isEmpty)
        #expect(taste.hiddenKinds == [.news] && taste.stretch, "the learner's own settings stay")
    }

    @Test func tasteDecodesOldAndForeignSaves() throws {
        let empty = try JSONDecoder().decode(FeedTaste.self, from: Data("{}".utf8))
        #expect(empty == FeedTaste())
        let foreign = Data("""
        {"topicAffinity":{"music":0.4,"astrology":0.9,"sports":7},"hiddenKinds":["news","hologram"],
         "stretch":true,"notInterestedTopics":["gaming","unknown"],"futureField":[1,2]}
        """.utf8)
        let taste = try JSONDecoder().decode(FeedTaste.self, from: foreign)
        #expect(taste.affinity(for: .music) == 0.4)
        #expect(taste.affinity(for: .sports) == Tuning.feedTasteAffinityRange.upperBound, "clamped on load")
        #expect(taste.hiddenKinds == [.news], "unknown kinds are dropped")
        #expect(taste.notInterestedTopics == [.gaming])
        #expect(taste.stretch)
        let wrongTypes = Data(#"{"stretch":"yes","recentlySeen":5,"topicAffinity":[]}"#.utf8)
        #expect(try JSONDecoder().decode(FeedTaste.self, from: wrongTypes) == FeedTaste(), "a wrong type is a default, not a failure")
        var full = FeedTaste()
        full.record(.liked, item: video("a", creator: "c"))
        full.markSeen("x")
        full.hiddenKinds = [.clip]
        let roundTrip = try JSONDecoder().decode(FeedTaste.self, from: JSONEncoder().encode(full))
        #expect(roundTrip == full)
    }

    @Test func savedItemsDecodeWithMissingFields() throws {
        let old = Data(#"{"id":"yt:abc"}"#.utf8)
        let saved = try JSONDecoder().decode(SavedFeedItem.self, from: old)
        #expect(saved.id == "yt:abc" && saved.title.isEmpty && saved.videoId == nil)
        let item = video("abc", creator: "c", kind: .clip, duration: 900)
        let roundTrip = try JSONDecoder().decode(SavedFeedItem.self, from: JSONEncoder().encode(SavedFeedItem(item: item, savedAt: now)))
        #expect(roundTrip == SavedFeedItem(item: item, savedAt: now))
    }

    @Test func exitSignalsAreDecidedFromDwellAndWatchTime() {
        let short = video("a", creator: "c", duration: 40)
        #expect(FeedSignal.onExit(item: short, dwellSeconds: 0.5, watchedSeconds: 0.5) == .skippedFast)
        // Attention is read over min(window, 30 s): 20 s of a 40 s window is 20/30, not 0.5.
        #expect(FeedSignal.onExit(item: short, dwellSeconds: 30, watchedSeconds: 20)
                == .watched(fraction: 20 / min(40, Tuning.tasteAttentionFullSeconds)))
        #expect(FeedSignal.onExit(item: short, dwellSeconds: 40, watchedSeconds: Tuning.tasteAttentionFullSeconds)
                == .watched(fraction: 1), "a full 30 s on a card with a longer window is a full watch")
        #expect(FeedSignal.onExit(item: news("n"), dwellSeconds: 30, watchedSeconds: nil) == nil)
        #expect(FeedSignal.onExit(item: news("n"), dwellSeconds: 0.2, watchedSeconds: nil) == .skippedFast)
        #expect(FeedSignal.onExit(item: insert("q", kind: .quickCheck), dwellSeconds: 0.1, watchedSeconds: nil) == nil)
        let clip = video("b", creator: "c", kind: .clip, duration: 900)
        #expect(FeedSignal.onExit(item: clip, dwellSeconds: 30, watchedSeconds: 20) == nil, "no window yet, no fraction")
    }

    // MARK: - FeedRanker

    @Test func compositionDropsHiddenSeenAndTurnedDownCards() {
        var taste = FeedTaste()
        taste.hiddenKinds = [.clip]
        taste.markSeen(news("seen").id)
        taste.record(.notInterested, item: video("bad", creator: "nope"))
        var candidates = (0..<8).map { news("n\($0)", creator: "o\($0)") }
        candidates += [video("clip", creator: "x", kind: .clip, duration: 900), news("seen", creator: "s"),
                       video("bad2", creator: "Nope")]
        var ranker = FeedRanker(seed: 1)
        let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context(taste: taste))
        let ids = Set(page.items.map { $0.id })
        #expect(!ids.contains { $0.contains("clip") })
        #expect(!ids.contains(news("seen").id), "seen cards stay out while the page has enough")
        #expect(!page.items.contains { $0.source.creatorKey == "nope" })
        #expect(page.items.count == 8)
        #expect(page.items.allSatisfy { !($0.why ?? "").isEmpty }, "every card says why")
    }

    @Test func seenCardsComeBackOldestFirstWhenThePageWouldBeTooThin() {
        var taste = FeedTaste()
        let cards = (0..<8).map { news("n\($0)", creator: "o\($0)") }
        for card in cards.reversed() { taste.markSeen(card.id) }   // n7 oldest … n0 newest
        var ranker = FeedRanker(seed: 2)
        let page = ranker.compose(candidates: cards, quickChecks: [], speakPrompts: [], context: context(taste: taste))
        #expect(page.items.count == Tuning.feedMinimumContentCards, "a key-less feed is never empty")
        #expect(page.items.first?.id == news("n7").id, "least recently seen first")
    }

    @Test func noCreatorRepeatsWithinTheSpacing() {
        var candidates: [FeedItem] = []
        for creator in 0..<6 {
            for n in 0..<3 { candidates.append(video("v\(creator)x\(n)", creator: "creator\(creator)")) }
        }
        var ranker = FeedRanker(seed: 3)
        let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                  context: context(), maxContent: 12)
        let creators = page.items.map { $0.source.creatorKey }
        #expect(creators.count == 12)
        for i in creators.indices {
            for j in (i + 1)..<min(creators.count, i + Tuning.feedCreatorSpacing) {
                #expect(creators[i] != creators[j], "creator repeated within \(Tuning.feedCreatorSpacing) cards at \(i),\(j)")
            }
        }
    }

    @Test func spacingRelaxesOnlyWhenEveryCandidateIsTheSameCreator() {
        let candidates = (0..<8).map { news("n\($0)", creator: "Okiri (sample)") }
        var ranker = FeedRanker(seed: 4)
        let page = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context())
        #expect(page.items.count == 8, "one creator still fills the page")
    }

    @Test func kindRunsAreBrokenUpWhenOtherKindsExist() {
        var candidates = (0..<9).map { news("n\($0)", creator: "o\($0)", level: .A2) }
        candidates += (0..<3).map { video("v\($0)", creator: "c\($0)") }
        var ranker = FeedRanker(seed: 5)
        let kinds = ranker.compose(candidates: candidates, quickChecks: [], speakPrompts: [],
                                   context: context(watchingUnlocked: false)).items.map { $0.kind }
        #expect(kinds.count == 12)
        var run = 0
        var longest = 0
        for (i, kind) in kinds.enumerated() {
            run = (i > 0 && kind == kinds[i - 1]) ? run + 1 : 1
            longest = max(longest, run)
        }
        #expect(longest <= Tuning.feedMaxKindRun, "videos break up the news runs")
    }

    @Test func quickChecksAndSpeakPromptsFollowTheirCadence() {
        let candidates = (0..<12).map { news("n\($0)", creator: "o\($0)") }
        let checks = (0..<5).map { insert("g\($0)", kind: .quickCheck) }
        let prompts = (0..<5).map { insert("p\($0)", kind: .speakPrompt) }
        var ranker = FeedRanker(seed: 6)
        let page = ranker.compose(candidates: candidates, quickChecks: checks, speakPrompts: prompts, context: context())
        var content = 0
        var sinceCheck = 0
        var sinceSpeak = 0
        for item in page.items {
            switch item.kind {
            case .quickCheck:
                #expect(sinceCheck == Tuning.feedQuickCheckEvery, "a check after exactly every N content cards")
                sinceCheck = 0
            case .speakPrompt:
                #expect(sinceSpeak >= Tuning.feedSpeakPromptEvery)
                sinceSpeak = 0
            default:
                content += 1; sinceCheck += 1; sinceSpeak += 1
            }
        }
        #expect(content == 12)
        #expect(page.items.filter { $0.kind == .quickCheck }.count == 12 / Tuning.feedQuickCheckEvery)
        #expect(page.items.contains { $0.kind == .speakPrompt })
        // The cadence carries into the next page.
        #expect(page.cadence.sinceQuickCheck == 12 % Tuning.feedQuickCheckEvery)
    }

    @Test func noWordsMeansNoQuickChecksAndHiddenInsertsStayOut() {
        let candidates = (0..<12).map { news("n\($0)", creator: "o\($0)") }
        var taste = FeedTaste()
        taste.hiddenKinds = [.speakPrompt]
        var ranker = FeedRanker(seed: 7)
        let page = ranker.compose(candidates: candidates, quickChecks: [],
                                  speakPrompts: [insert("p", kind: .speakPrompt)], context: context(taste: taste))
        #expect(page.items.allSatisfy { $0.kind == .news })
    }

    @Test func theSameSeedComposesTheSameFeed() {
        let candidates = (0..<20).map { video("v\($0)", creator: "c\($0 % 7)", topic: $0 % 2 == 0 ? .music : .sports) }
        var a = FeedRanker(seed: 42)
        var b = FeedRanker(seed: 42)
        let first = a.compose(candidates: candidates, quickChecks: [], speakPrompts: [], context: context()).items.map { $0.id }
        let second = b.compose(candidates: candidates.shuffled(), quickChecks: [], speakPrompts: [], context: context()).items.map { $0.id }
        #expect(first == second, "input order never changes the result")
    }

    @Test func scoresFollowAffinityLevelAndFreshness() {
        var taste = FeedTaste()
        for _ in 0..<3 { taste.record(.liked, item: video("a", creator: "c", topic: .sports)) }
        let ctx = context(taste: taste)
        let liked = FeedRanker.baseScore(video("s", creator: "c", topic: .sports), context: ctx)
        let neutral = FeedRanker.baseScore(video("m", creator: "c", topic: .music), context: ctx)
        #expect(liked.total > neutral.total)
        #expect(liked.reason == .topic(.sports))
        #expect(liked.reason.line(language: .french, kind: .short).contains("sports"))

        // FE-10: with no lexical profile, fit is FE-6's band fallback (one level up when stretching).
        let atLevel = FeedRanker.baseScore(news("a", level: .A2), context: context(level: .A2))
        let above = FeedRanker.baseScore(news("b", level: .B1), context: context(level: .A2))
        #expect(atLevel.total > above.total)
        var stretching = FeedTaste()
        stretching.stretch = true
        let stretched = FeedRanker.baseScore(news("b", level: .B1), context: context(level: .A2, taste: stretching))
        #expect(stretched.total > FeedRanker.baseScore(news("a", level: .A2), context: context(level: .A2, taste: stretching)).total,
                "stretch aims one band up")
        #expect(stretched.reason == .stretch(.B1))

        #expect(FeedScorer.freshness(video("f", creator: "c", published: now), now: now) == 1)
        #expect(FeedScorer.freshness(video("o", creator: "c", published: now.addingTimeInterval(-Tuning.feedVideoFreshHorizonDays * 86_400 * 2)), now: now) == 0)
        #expect(FeedScorer.freshness(video("u", creator: "c"), now: now) == Tuning.feedUnknownFreshness)
        let french = FeedRanker.baseScore(video("f", creator: "c", kind: .clip, duration: 900, targetAudio: true), context: ctx)
        let foreign = FeedRanker.baseScore(video("e", creator: "c", kind: .clip, duration: 900, targetAudio: false), context: ctx)
        #expect(french.total > foreign.total, "target-language audio is preferred on the direct path")
    }

    @Test func theFeedIsOpenFromDayOne() {
        #expect(Tuning.feedOpenBeforeWatchingUnlock)
        #expect(FeedGate.isOpen(watchingUnlocked: false))
    }

    // MARK: - Inserts

    @Test func quickChecksUseOnlyExistingMeaningsAndNeverASecondRightAnswer() throws {
        let gaps = [
            savedGap("a", meaning: "m-a"), savedGap("b", meaning: "m-b"), savedGap("c", meaning: "m-c"),
            savedGap("d", meaning: "M-A "),   // same meaning as a: never a distractor for a
        ]
        var rng = LessonRandom(seed: 9)
        let checks = FeedInserts.quickChecks(from: gaps, language: .french, limit: 10, rng: &rng)
        #expect(checks.count == 4)
        let meanings = Set(gaps.map { $0.englishTranslation.trimmingCharacters(in: .whitespaces) })
        for card in checks {
            let check = try #require(card.quickCheck)
            let gap = try #require(gaps.first { $0.id == check.gapId })
            #expect(check.options.count == 3)
            #expect(Set(check.options.map { $0.lowercased() }).count == 3, "three different meanings")
            #expect(check.options[check.correctIndex] == gap.englishTranslation.trimmingCharacters(in: .whitespaces))
            #expect(check.options.allSatisfy { meanings.contains($0) }, "nothing invented")
            #expect(card.title == gap.frenchWord)
            #expect(card.why == FeedReason.savedWord.line(language: .french, kind: .quickCheck))
        }
    }

    @Test func quickChecksSkipWordsThatCannotBeAsked() {
        var probe = savedGap("p", meaning: "m-p"); probe.isProbe = true
        var mastered = savedGap("m", meaning: "m-m"); mastered.masteredAt = now
        var pending = savedGap("t", meaning: "m-t"); pending.needsTranslation = true
        let unmet = savedGap("u", meaning: "m-u", source: .foundation)
        var met = savedGap("f", meaning: "m-f", source: .foundation); met.reviewCount = 2
        let gaps = [probe, mastered, pending, unmet, met, savedGap("a", meaning: "m-a"), savedGap("b", meaning: "m-b")]
        var rng = LessonRandom(seed: 10)
        let ids = Set(FeedInserts.quickChecks(from: gaps, language: .french, limit: 10, rng: &rng).compactMap { $0.quickCheck?.gapId })
        #expect(ids == ["f", "a", "b"])
        let lonely = [savedGap("a", meaning: "m-a"), savedGap("b", meaning: "m-b")]
        var rng2 = LessonRandom(seed: 11)
        #expect(FeedInserts.quickChecks(from: lonely, language: .french, limit: 10, rng: &rng2).isEmpty,
                "two distractors are needed")
    }

    @Test func speakingPromptsComeFromTheCatalogueAtTheLearnersLevel() {
        var rng = LessonRandom(seed: 12)
        let a1 = FeedInserts.speakPrompts(level: .A1, stretch: false, language: .french, rng: &rng)
        #expect(!a1.isEmpty, "an A1 learner still gets the lowest prompts")
        #expect(a1.allSatisfy { $0.level == .A2 })
        let catalogue = Set(SpeakingData.categories.flatMap { $0.prompts.map { $0.text } })
        #expect(a1.allSatisfy { catalogue.contains($0.title) && $0.speakPrompt?.text == $0.title })
        let b1 = FeedInserts.speakPrompts(level: .B1, stretch: false, language: .french, rng: &rng)
        #expect(!b1.contains { $0.level == .B2 })
        let stretched = FeedInserts.speakPrompts(level: .B1, stretch: true, language: .french, rng: &rng)
        #expect(stretched.contains { $0.level == .B2 })
    }

    // MARK: - Sources (fixture JSON, no network)

    private let listFixture = Data("""
    {"nextPageToken":"NEXT","items":[
      {"id":"aaaaaaaaaa1","snippet":{"title":"Short FR","channelTitle":"Chan A","categoryId":"10",
        "defaultAudioLanguage":"fr-FR","publishedAt":"2026-12-06T10:00:00Z"},
       "contentDetails":{"duration":"PT45S"},"statistics":{"viewCount":"100"},"status":{"embeddable":true}},
      {"id":"aaaaaaaaaa2","snippet":{"title":"Long FR","channelTitle":"Chan B","categoryId":"27","defaultLanguage":"fr"},
       "contentDetails":{"duration":"PT12M3S"},"status":{"embeddable":true}},
      {"id":"aaaaaaaaaa3","snippet":{"title":"Long EN","channelTitle":"Chan C","categoryId":"28","defaultAudioLanguage":"en"},
       "contentDetails":{"duration":"PT20M"}},
      {"id":"aaaaaaaaaa4","snippet":{"title":"Short EN","channelTitle":"Chan D","defaultAudioLanguage":"en"},
       "contentDetails":{"duration":"PT30S"}},
      {"id":"aaaaaaaaaa5","snippet":{"title":"Middle FR","channelTitle":"Chan E","defaultAudioLanguage":"fr"},
       "contentDetails":{"duration":"PT3M30S"}},
      {"id":"aaaaaaaaaa6","snippet":{"title":"Live FR","channelTitle":"Chan F","defaultAudioLanguage":"fr"},
       "contentDetails":{"duration":"P0D"}},
      {"id":"aaaaaaaaaa7","snippet":{"title":"Locked FR","channelTitle":"Chan G","defaultAudioLanguage":"fr"},
       "contentDetails":{"duration":"PT50S"},"status":{"embeddable":false}},
      {"id":"bad id","snippet":{"title":"Broken","channelTitle":"Chan H","defaultAudioLanguage":"fr"},
       "contentDetails":{"duration":"PT50S"}},
      {"id":"aaaaaaaaaa9","snippet":{"title":"Untagged FR?","channelTitle":"Chan I","defaultAudioLanguage":"fr-CA","categoryId":"999"},
       "contentDetails":{"duration":"PT1M"}}
    ]}
    """.utf8)

    @Test func videosMapToShortsAndClipsByDurationAndLanguage() throws {
        let page = try YouTubeService.decodePage(listFixture)
        #expect(page.nextPageToken == "NEXT")
        #expect(page.videos.count == 8, "the malformed id is dropped at decode")
        let first = try #require(page.videos.first)
        #expect(first.categoryId == "10" && first.defaultAudioLanguage == "fr-FR" && first.isEmbeddable == true)
        #expect(first.publishedAt == ISO8601DateFormatter().date(from: "2026-12-06T10:00:00Z"))

        let items = FeedSourceService.items(from: page.videos, language: .french, fallbackTopic: .education)
        let byTitle = Dictionary(uniqueKeysWithValues: items.map { ($0.title, $0) })
        #expect(Set(byTitle.keys) == ["Short FR", "Long FR", "Long EN", "Untagged FR?"])
        let short = try #require(byTitle["Short FR"])
        #expect(short.kind == .short && short.topic == .music && short.video?.isShort == true)
        #expect(short.id == "yt:aaaaaaaaaa1" && short.source.platform == .youtube)
        #expect(short.source.url == "https://www.youtube.com/watch?v=aaaaaaaaaa1")
        let longFR = try #require(byTitle["Long FR"])
        #expect(longFR.kind == .clip && longFR.topic == .education)
        #expect(longFR.video?.isTargetLanguageAudio == true && longFR.video?.requiresTargetTranscript == false)
        let longEN = try #require(byTitle["Long EN"])
        #expect(longEN.kind == .clip && longEN.topic == .science)
        #expect(longEN.video?.requiresTargetTranscript == true, "non-French only as a clip with French captions")
        #expect(byTitle["Untagged FR?"]?.topic == .education, "an unknown category takes the chart's topic")
        #expect(items.allSatisfy { $0.level == nil && $0.video?.clipWindow == nil })
    }

    @Test func searchAnswersDecodeToIds() throws {
        let data = Data(#"{"items":[{"id":{"kind":"youtube#video","videoId":"aaaaaaaaaa1"}},{"id":{"kind":"youtube#channel"}}]}"#.utf8)
        #expect(try YouTubeService.decodeSearchIds(data) == ["aaaaaaaaaa1"])
    }

    @Test func requestURLsCarryTheFeedParameters() throws {
        let chart = try #require(YouTubeService.chartURL(categoryId: "10", regionCode: "FR", maxResults: 20, pageToken: "T"))
        let chartQuery = try #require(URLComponents(url: chart, resolvingAgainstBaseURL: false)?.queryItems)
        let c = Dictionary(uniqueKeysWithValues: chartQuery.map { ($0.name, $0.value ?? "") })
        #expect(c["chart"] == "mostPopular" && c["regionCode"] == "FR" && c["videoCategoryId"] == "10")
        #expect(c["pageToken"] == "T" && c["maxResults"] == "20" && c["part"]?.contains("status") == true)
        let general = try #require(YouTubeService.chartURL(categoryId: nil, regionCode: "FR", maxResults: 20, pageToken: nil))
        #expect(!general.absoluteString.contains("videoCategoryId") && !general.absoluteString.contains("pageToken"))

        let search = try #require(YouTubeService.searchURL(query: "a b", videoDuration: "short", regionCode: "FR",
                                                           relevanceLanguage: "fr", maxResults: 25))
        let s = Dictionary(uniqueKeysWithValues: (URLComponents(url: search, resolvingAgainstBaseURL: false)?.queryItems ?? [])
            .map { ($0.name, $0.value ?? "") })
        #expect(s["type"] == "video" && s["videoDuration"] == "short" && s["relevanceLanguage"] == "fr")
        #expect(s["regionCode"] == "FR" && s["q"] == "a b")
    }

    @Test func newsArticlesMapToNewsCards() {
        let articles = NewsService.curated(for: .all)
        let items = FeedSourceService.items(from: articles)
        #expect(items.count == articles.count)
        for (item, article) in zip(items, articles) {
            #expect(item.kind == .news && item.id == "news:\(article.id)")
            #expect(item.level == article.level && item.article == article)
            #expect(item.topic == article.category.map { FeedTopic(newsCategory: $0) } ?? .news)
            #expect(item.source.creator == article.source, "the outlet as the article names it")
        }
    }

    @Test func languageTagsAndRotationArePure() {
        let fr = FeedLanguage.french
        #expect(fr.matches("fr") && fr.matches("FR-fr") && fr.matches("fr_CA"))
        #expect(!fr.matches("fra") && !fr.matches("en") && !fr.matches(nil) && !fr.matches(" "))
        let tagged = YTVideo(videoId: "aaaaaaaaaa1", title: "", channel: "", thumbnailUrl: "", durationSeconds: 1, views: 0,
                             defaultAudioLanguage: "en", defaultLanguage: "fr")
        #expect(!fr.isAudio(of: tagged), "the audio tag wins over the text language")
        let untagged = YTVideo(videoId: "aaaaaaaaaa1", title: "", channel: "", thumbnailUrl: "", durationSeconds: 1, views: 0,
                               defaultLanguage: "fr")
        #expect(fr.isAudio(of: untagged))
        #expect(fr.accepts(.french) && !fr.accepts(.english))
        #expect(FeedSourceService.shortsQueries(language: fr, offset: fr.shortsQueries.count - 1, count: 2)
                == [fr.shortsQueries.last!, fr.shortsQueries.first!])
        #expect(FeedSourceService.newsCategory(language: fr, page: fr.newsCategories.count) == fr.newsCategories.first)
        #expect(fr.shortsQueries == WatchCatalog.suggestedSearches.map { $0.query }, "existing queries, none authored")
    }

    @Test func withoutKeysTheCuratedFallbacksAnswer() async {
        guard !YouTubeService.hasKey, !NewsService.hasKey else { return }
        let batch = await FeedSourceService.fetch(FeedSourceRequest(language: .french, page: 0, shortsSearches: 1))
        #expect(batch.videoFailure == .noKey)
        #expect(batch.newsFailure == .notConfigured)
        #expect(!batch.items.isEmpty, "the curated stories keep the feed alive")
        #expect(batch.shortsSearchesUsed == 0, "no key, no quota spent")
    }

    // MARK: - FeedModel (stubbed sources)

    private func stubSources(log: FeedRequestLog, pages: [[FeedItem]],
                             transcript: @escaping @Sendable (String) -> TranscriptResult = { _ in .noCaptions }) -> FeedSources {
        FeedSources(
            fetch: { request in
                log.append(request)
                var batch = FeedSourceBatch()
                batch.items = request.page < pages.count ? pages[request.page] : []
                batch.shortsSearchesUsed = request.shortsSearches
                batch.chartTokens = request.page + 1 < pages.count ? ["all": "p\(request.page + 1)"] : [:]
                batch.newsFailure = request.page == 0 ? .notConfigured : nil
                return batch
            },
            transcript: { videoId in transcript(videoId) }
        )
    }

    private func newsPage(_ prefix: String, count: Int) -> [FeedItem] {
        (0..<count).map { news("\(prefix)\($0)", creator: "\(prefix)-outlet\($0)") }
    }

    @Test func modelLoadsAndPagesThroughTheSources() async {
        let store = EngineFixtures.store()
        let log = FeedRequestLog()
        let model = FeedModel(store: store, sources: stubSources(log: log, pages: [newsPage("a", count: 14), newsPage("b", count: 14)]), seed: 1)
        await model.load(now: now)
        #expect(model.hasLoaded && !model.isLoading)
        #expect(model.items.filter { $0.kind.isContent }.count == Tuning.feedPageSize)
        #expect(model.newsFailure == .notConfigured && model.isShowingFallback && model.fallbackNotice != nil)
        await model.loadMoreIfNeeded(currentIndex: 0, now: now)
        #expect(log.requests.count == 1, "far from the end: nothing loads")
        await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now)
        #expect(log.requests.count == 2)
        #expect(log.requests[1].page == 1 && log.requests[1].chartTokens == ["all": "p1"])
        #expect(Set(model.items.map { $0.id }).count == model.items.count, "no card twice")
        for _ in 0..<4 { await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now) }
        #expect(model.isExhausted)
        #expect(model.items.filter { $0.kind.isContent }.count == 28)
    }

    @Test func shortsSearchesRespectTheSessionCapAndHiddenShorts() async {
        let store = EngineFixtures.store()
        let log = FeedRequestLog()
        let pages = (0..<8).map { newsPage("p\($0)-", count: Tuning.feedPageSize) }
        let model = FeedModel(store: store, sources: stubSources(log: log, pages: pages), seed: 2)
        await model.load(now: now)
        for _ in 0..<7 { await model.loadMoreIfNeeded(currentIndex: model.items.count - 1, now: now) }
        let spent = log.requests.map { $0.shortsSearches }.reduce(0, +)
        #expect(spent == Tuning.feedShortsSearchSessionCap)
        #expect(log.requests.allSatisfy { $0.shortsSearches <= Tuning.feedShortsSearchesPerLoad })

        let hiddenStore = EngineFixtures.store()
        hiddenStore.feedTaste.hiddenKinds = [.short]
        let hiddenLog = FeedRequestLog()
        let hidden = FeedModel(store: hiddenStore, sources: stubSources(log: hiddenLog, pages: pages), seed: 3)
        await hidden.load(now: now)
        #expect(hiddenLog.requests.first?.shortsSearches == 0, "no quota for a hidden kind")
    }

    @Test func preparingAClipKeepsFrenchSubtitlesAndChoosesAWindow() async throws {
        let store = EngineFixtures.store()
        let clip = video("clipfr", creator: "c1", kind: .clip, duration: 200)
        let lines = transcript(lines: 40)
        let model = FeedModel(store: store, sources: stubSources(log: FeedRequestLog(), pages: [[clip]],
                                                                  transcript: { _ in .segments(lines, language: .french, origin: .nativeFrench) }), seed: 4)
        await model.load(now: now)
        // Pass 2: the feed opens on the Today card; the clip follows it.
        #expect(model.items.first?.kind == .today)
        let item = try #require(model.items.first { $0.kind.isVideo })
        #expect(model.clipWindow(for: item) == nil, "no window before preparation")
        await model.prepareAhead(currentIndex: 0)
        #expect(model.preparationState(for: item) == .ready)
        #expect(model.subtitleSegments(for: item)?.count == lines.count)
        let window = try #require(model.clipWindow(for: item))
        #expect(window == ClipFinder.bestWindow(segments: lines, durationSeconds: 200))
        #expect(model.item(id: item.id)?.video?.clipStart == window.start, "the card itself carries the window")
        let firstLine = try #require(lines.first)
        #expect(model.subtitle(for: item, at: firstLine.start + 1) == firstLine)
        #expect(model.subtitle(for: item, at: -1) == nil, "nothing before the first line")
        #expect(model.subtitle(for: item, at: 10_000) == nil, "nothing long after the last line")
    }

    @Test func aForeignClipWithoutFrenchCaptionsIsDropped() async throws {
        let store = EngineFixtures.store()
        // The news card must lead, so both clips are still ahead of the learner.
        let first = news("first", creator: "n", topic: .culture, level: store.learnerLevel)
        // FE-10: the scorer reads taste v2, so the likes go through its write path.
        for _ in 0..<4 {
            store.feedTaste.record(.liked, item: first, features: TasteItemFeatures(item: first, tree: .bundled),
                                   tree: .bundled, now: now)
        }
        let foreign = video("clipen", creator: "c2", kind: .clip, duration: 900, targetAudio: false)
        let frenchNoCaptions = video("clipfr2", creator: "c3", kind: .clip, duration: 900)
        let english = [line(0, 40, 5, "Alpha w w w.")].map {
            TranscriptSegment(id: $0.id, text: $0.text, start: $0.start, duration: $0.duration, language: .english)
        }
        let foreignId = foreign.video!.videoId
        let model = FeedModel(store: store, sources: stubSources(
            log: FeedRequestLog(), pages: [[first, foreign, frenchNoCaptions]],
            transcript: { id in id == foreignId ? .segments(english, language: .english, origin: .translatedFromEnglish) : .noCaptions }
        ), seed: 5)
        await model.load(now: now)
        // Pass 2: the Today card leads, then the three content cards.
        #expect(model.items.filter { $0.kind.isContent }.count == 3)
        let shown = try #require(model.items.first { $0.kind.isContent })
        #expect(shown.id == first.id)
        model.cardDidAppear(shown, now: now)
        for item in model.items where item.kind.isVideo { await model.prepareClip(for: item) }
        #expect(!model.items.contains { $0.id == foreign.id }, "English captions never stand in for French")
        #expect(model.preparationState(for: foreign) == .unavailable)
        let kept = model.item(id: frenchNoCaptions.id)
        #expect(kept?.video?.clipWindow == ClipFinder.fallbackWindow(durationSeconds: 900), "French audio still plays, from the fallback window")
        #expect(model.subtitleSegments(for: frenchNoCaptions) == nil)
    }

    @Test func signalsSavesAndSettingsPersistLocally() async throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        let clip = video("persist", creator: "c", kind: .clip, topic: .sports, duration: 900)
        let model = FeedModel(store: store, sources: stubSources(log: FeedRequestLog(), pages: [[clip, news("n1")]]), seed: 6)
        await model.load(now: now)
        model.toggleLike(clip)
        model.toggleSave(clip, now: now)
        model.setStretch(true)
        model.setHidden(.speakPrompt, true)
        model.cardDidAppear(clip, now: now)
        #expect(model.isLiked(clip) && model.isSaved(clip))
        #expect(model.learnedTopics.first?.topic == .sports)
        #expect(store.savedFeedItems.first?.id == clip.id)
        store.flush()

        let relaunched = AppStore(persistence: scratch.defaults)
        #expect(relaunched.feedTaste == store.feedTaste)
        #expect(relaunched.feedTaste.stretch && relaunched.feedTaste.isHidden(.speakPrompt))
        #expect(relaunched.feedTaste.hasSeen(clip.id) && relaunched.feedTaste.isLiked(clip.id))
        #expect(relaunched.savedFeedItems.map { $0.id } == [clip.id])
        // Wave 5 (first open): a saved clip is account state (it reaches the account, a guest's on
        // sign-up), so the save moves the sync clock; taste and settings travel inside that record.
        #expect(store.localUpdatedAt != nil, "a saved clip is account state")

        model.toggleSave(clip, now: now)
        #expect(!model.isSaved(clip))
        model.resetTaste()
        #expect(model.learnedTopics.isEmpty && model.stretch, "reset forgets what it learned, keeps settings")

        relaunched.clearForSignOut()
        #expect(relaunched.feedTaste == FeedTaste() && relaunched.savedFeedItems.isEmpty, "sign-out wipes feed state")
    }

    @Test func oldSavesWithoutFeedStateStillLoad() {
        let scratch = ScratchDefaults()
        scratch.defaults.set(Data("not json".utf8), forKey: "ff.feedTaste.v1")
        let store = AppStore(persistence: scratch.defaults)
        #expect(store.feedTaste == FeedTaste())
        #expect(store.savedFeedItems.isEmpty)
        #expect(store.loadError == nil && store.loadNoticeMessage == nil, "a bad feed blob is never a load error")
    }

    @Test func cardLifecycleRecordsSkipsAndWatchedFractions() async {
        let store = EngineFixtures.store()
        let a = video("life-a", creator: "c1", topic: .comedy, duration: 40)
        let b = video("life-b", creator: "c2", topic: .music, duration: 40)
        let model = FeedModel(store: store, sources: stubSources(log: FeedRequestLog(), pages: [[a, b]]), seed: 7)
        await model.load(now: now)
        model.cardDidAppear(a, now: now)
        model.cardDidDisappear(a, watchedSeconds: 0.5, now: now.addingTimeInterval(1))
        #expect(store.feedTaste.affinity(for: .comedy) == Tuning.feedTasteSkipDelta)
        model.cardDidAppear(b, now: now)
        model.cardDidDisappear(b, watchedSeconds: 40, now: now.addingTimeInterval(41))
        #expect(store.feedTaste.affinity(for: .music) > 0)
        #expect(store.feedTaste.hasSeen(a.id) && store.feedTaste.hasSeen(b.id))
        model.cardDidDisappear(b, watchedSeconds: 40, now: now)   // never appeared again: ignored
        #expect(store.feedTaste.recentlySeen.count == 2)
    }

    @Test func watchingTimeIsCreditedThroughTheActivityCredit() async {
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, sources: stubSources(log: FeedRequestLog(), pages: []), seed: 8)
        model.playbackDidStart(now: now)
        model.playbackDidStop(now: now.addingTimeInterval(70))
        model.playbackDidStop(now: now.addingTimeInterval(500))   // idempotent while paused
        model.playbackDidStart(now: now.addingTimeInterval(600))
        let minutes = model.flushWatchCredit(now: now.addingTimeInterval(660))
        #expect(minutes == 2, "130 foreground seconds floor to 2 minutes")
        #expect(store.totalMinutes(.watching) == 2)
        #expect(model.flushWatchCredit(now: now.addingTimeInterval(700)) == 0, "nothing left to credit")
    }

    @Test func quickChecksComeFromTheStoreAndAnswerOnce() async throws {
        let gaps = [savedGap("a", meaning: "m-a"), savedGap("b", meaning: "m-b"), savedGap("c", meaning: "m-c")]
        let store = EngineFixtures.store()
        store.gaps = gaps
        let content = newsPage("q", count: Tuning.feedPageSize)
        let model = FeedModel(store: store, sources: stubSources(log: FeedRequestLog(), pages: [content]), seed: 9)
        await model.load(now: now)
        let card = try #require(model.items.first { $0.kind == .quickCheck })
        let check = try #require(card.quickCheck)
        #expect(gaps.contains { $0.id == check.gapId })
        #expect(model.answerQuickCheck(card, optionIndex: check.correctIndex) == true)
        #expect(model.answerQuickCheck(card, optionIndex: 0) == nil, "one answer per card")
        #expect(model.quickCheckChoice(for: card) == check.correctIndex)
        #expect(model.answerQuickCheck(content[0], optionIndex: 0) == nil, "not a quick check")
    }

    @Test func notInterestedAndHidingPruneOnlyUpcomingCards() async throws {
        let store = EngineFixtures.store()
        let cards = [video("n-a", creator: "same", topic: .comedy), news("n-b", creator: "x"),
                     video("n-c", creator: "other"), video("n-d", creator: "same", topic: .comedy),
                     news("n-e", creator: "y"), news("n-f", creator: "z")]
        let model = FeedModel(store: store, sources: stubSources(log: FeedRequestLog(), pages: [cards]), seed: 10)
        await model.load(now: now)
        let current = try #require(model.items.first { $0.source.creatorKey == "same" })
        model.cardDidAppear(current, now: now)
        model.notInterested(current)
        #expect(model.items.contains { $0.id == current.id }, "the card on screen stays")
        let index = try #require(model.items.firstIndex { $0.id == current.id })
        #expect(!model.items.suffix(from: index + 1).contains { $0.source.creatorKey == "same" })
        model.setHidden(.news, true)
        #expect(!model.items.suffix(from: index + 1).contains { $0.kind == .news })
        #expect(model.isHidden(.news))
    }
}
