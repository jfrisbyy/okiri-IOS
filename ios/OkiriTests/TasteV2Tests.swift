//
//  TasteV2Tests.swift
//  OkiriTests
//
//  FE-9: taste v2 on the device (build plan FE-9 "Tests"). The parent write rule
//  writes the parent and never the siblings; the back-off read; decay halves at
//  the half-life; the session layer resets after idle and halves per cards; the
//  bandit follows design §7.1's table; a skip on a card below the learner's
//  window is down-weighted and moves τ instead; a word tap never raises taste;
//  old saves migrate and unknown nodes decode; "Reset what it learned" clears
//  everything but the settings. Music (owner, 8 December 2026): YouTube category
//  10 or the music domain tags a video as music; taste learns the genres and
//  artists a learner likes and how much music they want, and request hints keep
//  places for the genres. Follows give Cr = 1 and floor a followed topic; a skip
//  never lowers a follow. Everything runs on the shipped (language-neutral) tree
//  and, through the feed model, for French and the synthetic "xx".
//
//  No target-language text: ids, numbers and "t-…" titles only.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct TasteV2Tests {
    private let now = EngineFixtures.now
    private let day: TimeInterval = 86_400

    // Shipped tree ids (stable forever, Appendix B): music 20 (pop 2001, hip hop 2002 → rap 20021,
    // rock 2003), sports 12 (football 1201, basketball 1203 → pro basketball 12031, tennis 1204).
    private let music = 20, pop = 2001, hipHop = 2002, rap = 20021, rock = 2003
    private let sports = 12, football = 1201, basketball = 1203, proBasketball = 12031, tennis = 1204

    private func tree() throws -> FeedTopicTree { try FeedTopicTreeTests.shippedTree() }

    private func video(_ id: String, creator: String = "c", channel: String? = nil, nodes: [Int] = [],
                       topic: FeedTopic = .sports, kind: FeedKind = .short, duration: Int = 30) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(id: "yt:\(videoId)", kind: kind, topic: topic, level: nil, title: "t-\(id)",
                            source: FeedSource(creator: creator, platform: .youtube, url: nil),
                            video: FeedVideo(videoId: videoId, durationSeconds: duration, isShort: kind == .short,
                                             thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.topics = nodes.map { FeedTopicWeight(id: $0, w: 1 / Double(max(1, nodes.count))) }
        item.channelId = channel
        return item
    }

    private func news(_ id: String, outlet: String = "outlet", topic: FeedTopic = .news) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: topic, level: .B1, title: "t-\(id)",
                 source: FeedSource(creator: outlet, platform: .news, url: nil))
    }

    private func learn(_ taste: inout FeedTaste, _ signal: FeedSignal, _ item: FeedItem, fit: TasteFitClass = .comfort,
                       tree: FeedTopicTree, at: Date? = nil) {
        taste.record(signal, item: item, features: TasteItemFeatures(item: item, tree: tree), fit: fit, tree: tree, now: at ?? now)
    }

    // MARK: - Topic tree: write rule, back-off, decay

    @Test func aSignalWritesTheNodeAndItsParentNeverTheSiblings() throws {
        let tree = try tree()
        var taste = FeedTaste()
        learn(&taste, .liked, video("a", nodes: [basketball]), tree: tree)
        let like = Tuning.feedTasteLikeDelta
        #expect(taste.nodeEvidence[basketball]?.sum == like && taste.nodeEvidence[sports]?.sum == like * Tuning.feedTasteParentShare)
        let node = taste.nodeValue(basketball, now: now)
        #expect(abs(node - Tuning.tasteNodeMeanScale * like / Tuning.tasteNodeEvidenceShrink) < 1e-9)
        #expect(abs(taste.nodeValue(sports, now: now) - node * Tuning.feedTasteParentShare) < 1e-9)
        #expect(taste.nodeValue(football, now: now) == 0 && taste.nodeValue(tennis, now: now) == 0, "siblings never written")
        #expect(taste.nodeValue(proBasketball, now: now) == 0, "children are not written either")
        // The level-1 view (the bars) moved as before.
        #expect(abs(taste.affinity(for: .sports) - like) < 1e-9)
    }

    @Test func theBackOffReadLetsASiblingGainOnlyThroughTheParent() throws {
        let tree = try tree()
        var taste = FeedTaste()
        learn(&taste, .liked, video("a", nodes: [basketball]), tree: tree)
        let snap = TasteSnapshot(taste: taste, tree: tree, now: now)
        let node = taste.nodeValue(basketball, now: now), parent = taste.nodeValue(sports, now: now)
        let own = snap.score(TasteItemFeatures(item: video("b", nodes: [basketball]), tree: tree)).longTerm
        let sibling = snap.score(TasteItemFeatures(item: video("c", nodes: [football]), tree: tree)).longTerm
        let niche = snap.score(TasteItemFeatures(item: video("d", nodes: [proBasketball]), tree: tree)).longTerm
        #expect(abs(own - (node + Tuning.feedTasteParentShare * parent)) < 1e-9)
        #expect(abs(sibling - Tuning.feedTasteParentShare * parent) < 1e-9)
        #expect(abs(niche - (Tuning.feedTasteParentShare * node + Tuning.feedTasteGrandShare * parent)) < 1e-9)
        #expect(own > niche && niche > sibling && sibling > 0)
        // A direct-path card with no nodes falls back to its FeedTopic's domain.
        let domainOnly = snap.score(TasteItemFeatures(item: video("e", topic: .sports), tree: tree)).longTerm
        #expect(abs(domainOnly - parent) < 1e-9)
    }

    @Test func longTermValuesHalveAtTheHalfLife() throws {
        let tree = try tree()
        var taste = FeedTaste()
        learn(&taste, .saved, video("a", creator: "maker", nodes: [rock]), tree: tree)
        let start = taste.nodeValue(rock, now: now)
        let later = now.addingTimeInterval(Tuning.feedTasteHalfLifeDays * day)
        let evidence = try #require(taste.nodeEvidence[rock])
        #expect(abs(evidence.decayed(to: later).sum - evidence.sum / 2) < 1e-12)
        #expect(abs(taste.nodeValue(rock, now: later) - start / 2) < 1e-9)
        #expect(abs(taste.creatorValue("maker", now: later) - taste.creatorValue("maker", now: now) / 2) < 1e-9)
        // A write at a later time adds to the decayed value, not the stored one.
        learn(&taste, .saved, video("b", creator: "maker", nodes: [rock]), tree: tree, at: later)
        #expect(abs(taste.nodeValue(rock, now: later)
                    - (start / 2 + Tuning.tasteNodeMeanScale * Tuning.feedTasteSaveDelta / Tuning.tasteNodeEvidenceShrink)) < 1e-9)
    }

    @Test func withoutATreeTasteFallsBackToTheLevelOneView() {
        var taste = FeedTaste()
        let item = video("a", nodes: [basketball])
        taste.record(.liked, item: item, features: TasteItemFeatures(item: item, tree: .empty), tree: .empty, now: now)
        #expect(taste.nodeEvidence.isEmpty, "no tree, no nodes")
        let snap = TasteSnapshot(taste: taste, tree: .empty, now: now)
        let s = snap.score(TasteItemFeatures(item: video("b", topic: .sports), tree: .empty))
        #expect(abs(s.longTerm - Tuning.feedTasteLikeDelta) < 1e-9 && s.combined == s.longTerm)
        #expect(snap.score(TasteItemFeatures(item: video("c", topic: .music), tree: .empty)).longTerm == 0)
    }

    // MARK: - Session layer

    @Test func theSessionLayerHalvesPerCardsAndResetsAfterIdle() throws {
        let tree = try tree()
        var session = FeedSession()
        let item = video("a", nodes: [pop])
        session.learn(.liked, features: TasteItemFeatures(item: item, tree: tree), tree: tree, now: now)
        #expect(abs(session.value(pop) - Tuning.feedTasteLikeDelta) < 1e-9)
        for i in 0..<Int(Tuning.feedSessionHalfLifeCards) {
            session.contentCardLeft(FeedSessionOutcome(fastSkip: false, tooHard: false), now: now.addingTimeInterval(Double(i)))
        }
        #expect(abs(session.value(pop) - Tuning.feedTasteLikeDelta / 2) < 1e-6)
        #expect(session.contentCards == Int(Tuning.feedSessionHalfLifeCards))
        let idle = now.addingTimeInterval((Tuning.feedSessionIdleResetMinutes + 1) * 60)
        #expect(session.isIdle(at: idle))
        session.touch(idle)
        #expect(session.value(pop) == 0 && session.contentCards == 0, "a new sitting starts afresh")
        // The snapshot ignores an idle session, and reads a live one at its weight.
        var live = FeedSession()
        live.learn(.liked, features: TasteItemFeatures(item: item, tree: tree), tree: tree, now: now)
        let snap = TasteSnapshot(taste: FeedTaste(), session: live, tree: tree, now: now)
        let s = snap.score(TasteItemFeatures(item: item, tree: tree))
        #expect(s.session > 0 && abs(s.combined - Tuning.feedSessionAffinityWeight * s.session) < 1e-9)
        let stale = TasteSnapshot(taste: FeedTaste(), session: live, tree: tree, now: idle)
        #expect(stale.score(TasteItemFeatures(item: item, tree: tree)).session == 0)
    }

    @Test func boredAndStrugglingSessionsAreDetected() {
        var session = FeedSession()
        for i in 0..<Tuning.feedBoredSkipRun {
            #expect(!session.isBored)
            session.contentCardLeft(FeedSessionOutcome(fastSkip: true, tooHard: false), now: now.addingTimeInterval(Double(i)))
        }
        #expect(session.isBored && session.state.isBored)
        session.contentCardLeft(FeedSessionOutcome(fastSkip: false, tooHard: true), now: now.addingTimeInterval(10))
        #expect(!session.isBored && !session.isStruggling, "one too-hard card is not a struggle")
        session.contentCardLeft(FeedSessionOutcome(fastSkip: false, tooHard: true), now: now.addingTimeInterval(11))
        #expect(session.isStruggling && session.easyCardsLeft == Tuning.feedStruggleEasyCards)
        for i in 0..<Tuning.feedStruggleEasyCards {
            session.contentCardLeft(FeedSessionOutcome(fastSkip: false, tooHard: false), now: now.addingTimeInterval(Double(20 + i)))
        }
        #expect(!session.isStruggling)
    }

    // MARK: - Bandit, skips, τ

    @Test func theDomainBanditFollowsTheDesignTable() throws {
        let tree = try tree()
        var taste = FeedTaste()
        let item = video("a", nodes: [basketball])
        learn(&taste, .watched(fraction: 1), item, tree: tree)                      // completed: α + 1
        #expect(taste.domainBandit[sports] == TasteBeta(successes: 1, failures: 0))
        learn(&taste, .watched(fraction: 0.5), item, tree: tree)                    // 30–80%: none
        #expect(taste.domainBandit[sports]?.successes == 1)
        learn(&taste, .liked, item, tree: tree)                                     // α + 1
        learn(&taste, .saved, item, tree: tree)                                     // α + 2
        learn(&taste, .shared, item, tree: tree)                                    // α + 2
        #expect(taste.domainBandit[sports]?.successes == 6)
        learn(&taste, .skippedFast, item, fit: .comfort, tree: tree)                // β + 1
        learn(&taste, .skippedFast, item, fit: .stretch, tree: tree)                // β + 0.3
        learn(&taste, .notInterested, item, tree: tree)                             // β + 3
        #expect(abs((taste.domainBandit[sports]?.failures ?? 0) - (1 + Tuning.feedSkipBelowWindowTasteFactor + 3)) < 1e-9)
        let snap = TasteSnapshot(taste: taste, tree: tree, now: now)
        let posterior = snap.posterior(sports)
        #expect(abs(posterior.alpha - (1 + Tuning.feedBanditPriorStrength * Tuning.tasteBanditPriorCompletion + 6)) < 1e-9)
        #expect(snap.hasLowEvidence(domain: music) && snap.hasLowEvidence(domain: sports))
        var rng = SeededGenerator(seed: 3)
        let samples = snap.domainSamples(using: &rng)
        #expect(samples.keys.contains(sports) && samples.values.allSatisfy { $0 >= 0 && $0 <= 1 })
        #expect(!samples.keys.contains(90), "Okiri's practice domain is not a taste")
    }

    @Test func aSkipOnACardBelowTheWindowIsMostlyADifficultySignal() throws {
        let tree = try tree()
        var comfort = FeedTaste(), stretch = FeedTaste()
        let item = video("a", creator: "maker", nodes: [tennis])
        learn(&comfort, .skippedFast, item, fit: .comfort, tree: tree)
        learn(&stretch, .skippedFast, item, fit: .stretch, tree: tree)
        // A fast skip is a rejection written un-centred at `tasteSkipTopicScale` times its delta
        // (engine audit A2); a skip on a card below the window counts `feedSkipBelowWindowTasteFactor` of it.
        let skip = Tuning.feedTasteSkipDelta * Tuning.tasteSkipTopicScale
        #expect(abs((comfort.nodeEvidence[tennis]?.sum ?? 0) - skip) < 1e-9)
        #expect(abs((stretch.nodeEvidence[tennis]?.sum ?? 0) - skip * Tuning.feedSkipBelowWindowTasteFactor) < 1e-9)
        #expect(comfort.nodeEvidence[tennis]?.weight == 1 && stretch.nodeEvidence[tennis]?.weight == 1, "one impression each")
        #expect(comfort.difficultyTolerance == 0)
        #expect(abs(stretch.difficultyTolerance + Tuning.feedToleranceStep) < 1e-12)
        // τ stays inside its range.
        for _ in 0..<50 { learn(&stretch, .tooHard, item, tree: tree) }
        #expect(stretch.difficultyTolerance == Tuning.feedToleranceRange.lowerBound)
        for _ in 0..<50 { learn(&stretch, .tooEasy, item, tree: tree) }
        #expect(stretch.difficultyTolerance == Tuning.feedToleranceRange.upperBound)
    }

    @Test func aWordTapNeverRaisesTaste() throws {
        let tree = try tree()
        var taste = FeedTaste()
        let item = video("a", nodes: [pop], topic: .music)
        for _ in 0..<5 { learn(&taste, .lookedUpWord, item, tree: tree) }
        #expect(taste.nodeEvidence.isEmpty && taste.affinity(for: .music) == 0, "a word tap is difficulty, not taste")
        // Beyond two taps on a card inside the window, each tap nudges τ down.
        taste.learnWordTaps(2, fit: .comfort, now: now)
        #expect(taste.difficultyTolerance == 0)
        taste.learnWordTaps(4, fit: .comfort, now: now)
        #expect(abs(taste.difficultyTolerance + 2 * Tuning.tasteToleranceTapStep) < 1e-12)
        taste.learnWordTaps(9, fit: .stretch, now: now)
        #expect(abs(taste.difficultyTolerance + 2 * Tuning.tasteToleranceTapStep) < 1e-12, "taps on a stretch card are expected")
    }

    // MARK: - Creators, formats, follows

    @Test func creatorAndFormatAffinityAreLearnedAndFollowsWin() throws {
        let tree = try tree()
        var taste = FeedTaste()
        let item = video("a", creator: "Some Channel", channel: "UCaaaaaaaaaaaaaaaaaaaaaa", nodes: [football])
        learn(&taste, .watched(fraction: 1), item, tree: tree)
        #expect(abs(taste.creatorValue("UCaaaaaaaaaaaaaaaaaaaaaa", now: now) - Tuning.feedCreatorDeltaWatched) < 1e-9,
                "the channel id is the creator key when the card carries one")
        #expect(abs(taste.formatValue(.short, now: now) - Tuning.feedFormatDelta) < 1e-9)
        for _ in 0..<30 { learn(&taste, .skippedFast, item, tree: tree) }
        #expect(taste.creatorValue("UCaaaaaaaaaaaaaaaaaaaaaa", now: now) < 0)
        #expect(taste.formatValue(.short, now: now) < 0)
        // A follow reads as Cr = 1 whatever the skips said, and floors a followed topic.
        let context = TasteReadContext(followedCreators: ["UCaaaaaaaaaaaaaaaaaaaaaa"], followedTopics: [tennis])
        let snap = TasteSnapshot(taste: taste, context: context, tree: tree, now: now)
        let s = snap.score(TasteItemFeatures(item: item, tree: tree))
        #expect(s.followedCreator && s.creator == 1)
        let followedTopic = snap.score(TasteItemFeatures(item: video("b", nodes: [tennis]), tree: tree))
        #expect(followedTopic.followedTopic && snap.longTermBackOff(tennis) == followedTopic.longTerm)
        let fresh = TasteSnapshot(taste: FeedTaste(), context: context, tree: tree, now: now)
        #expect(fresh.score(TasteItemFeatures(item: video("b2", nodes: [tennis]), tree: tree)).longTerm >= Tuning.tasteFollowTopicFloor,
                "a followed topic is floored")
        let unfollowed = TasteSnapshot(taste: taste, tree: tree, now: now)
        #expect(unfollowed.score(TasteItemFeatures(item: item, tree: tree)).creator < 0, "unfollow removes Cr = 1 at once")
        // Learning card kinds are formats too: answered raises, scrolled past lowers.
        let lesson = FeedItem(id: "lesson:1", kind: .textScene, topic: .learning, level: nil, title: "t",
                              source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        learn(&taste, .learningCardSkipped(kind: .textScene), lesson, tree: tree)
        learn(&taste, .learningCardSkipped(kind: .textScene), lesson, tree: tree)
        learn(&taste, .learningCardAnswered(kind: .microLesson), lesson, tree: tree)
        #expect(taste.formatValue(.textScene, now: now) < 0 && taste.formatValue(.microLesson, now: now) > 0)
        #expect(snap.score(TasteItemFeatures(item: lesson, tree: tree)).creator == 0, "Okiri's own cards have no creator taste")
    }

    @Test func notInterestedMarksNearbyItemsForThirtyDays() throws {
        let tree = try tree()
        var taste = FeedTaste()
        learn(&taste, .notInterested, video("a", creator: "loud", nodes: [proBasketball]), tree: tree)
        let snap = TasteSnapshot(taste: taste, tree: tree, now: now)
        #expect(snap.score(TasteItemFeatures(item: video("b", creator: "other", nodes: [basketball]), tree: tree)).nearBlocked,
                "a niche marks its level-2 node")
        #expect(snap.score(TasteItemFeatures(item: video("c", creator: "loud", nodes: [tennis]), tree: tree)).nearBlocked)
        #expect(!snap.score(TasteItemFeatures(item: video("d", creator: "other", nodes: [tennis]), tree: tree)).nearBlocked)
        let later = TasteSnapshot(taste: taste, tree: tree, now: now.addingTimeInterval((Tuning.tasteNearBlockedDays + 1) * day))
        #expect(!later.score(TasteItemFeatures(item: video("b", creator: "other", nodes: [basketball]), tree: tree)).nearBlocked)
    }

    // MARK: - Music

    @Test func musicIsCategoryTenOrTheMusicDomainAndOnlyVideos() throws {
        let tree = try tree()
        #expect(TasteMusic.domain(in: tree) == music)
        #expect(TasteMusic.isMusic(topics: [], fallback: .entertainment, youTubeCategoryId: "10", tree: tree))
        #expect(TasteMusic.isMusic(topics: [FeedTopicWeight(id: rap, w: 1)], fallback: .entertainment, youTubeCategoryId: nil, tree: tree))
        #expect(!TasteMusic.isMusic(topics: [FeedTopicWeight(id: tennis, w: 1)], fallback: .music, youTubeCategoryId: nil, tree: tree),
                "known nodes decide over the level-1 fallback")
        #expect(TasteMusic.isMusic(topics: [FeedTopicWeight(id: 999_999, w: 1)], fallback: .music, youTubeCategoryId: nil, tree: tree),
                "an unknown node falls back to the level-1 topic")
        #expect(TasteItemFeatures(item: video("a", topic: .music), tree: tree).isMusic, "the direct path's category 10 reads as .music")
        #expect(TasteItemFeatures(item: video("b", nodes: [pop]), tree: tree).isMusic)
        #expect(!TasteItemFeatures(item: news("n", topic: .music), tree: tree).isMusic, "music news is news, not a music video")
        #expect(TasteMusic.genres(of: [FeedTopicWeight(id: music, w: 0.5), FeedTopicWeight(id: rap, w: 0.5)], in: tree).map(\.id) == [rap])
        // FE-8's label and taste agree on a tagged card.
        var tagged = video("c", topic: .entertainment)
        tagged.isMusicTagged = true
        #expect(tagged.isMusic && TasteItemFeatures(item: tagged, tree: tree).isMusic)
    }

    @Test func tasteRemembersTheGenresArtistsAndHowMuchMusic() throws {
        let tree = try tree()
        var taste = FeedTaste()
        #expect(taste.musicShareValue(now: now) == Tuning.tasteMusicSharePrior)
        let rapSong = video("r", creator: "Rapper", channel: "UCrrrrrrrrrrrrrrrrrrrrrr", nodes: [rap])
        let rockSong = video("k", creator: "Band", channel: "UCkkkkkkkkkkkkkkkkkkkkkk", nodes: [rock])
        let tennisClip = video("t", nodes: [tennis])
        for i in 0..<12 {
            let at = now.addingTimeInterval(Double(i))
            learn(&taste, .watched(fraction: 1), rapSong, tree: tree, at: at)
            learn(&taste, .rewatched(loops: 1), rapSong, tree: tree, at: at)
            learn(&taste, .skippedFast, rockSong, tree: tree, at: at)
            learn(&taste, .watched(fraction: 0.2), tennisClip, tree: tree, at: at)
            learn(&taste, .skippedFast, tennisClip, tree: tree, at: at)
        }
        let snap = TasteSnapshot(taste: taste, tree: tree, now: now.addingTimeInterval(20))
        let m = snap.music
        #expect(m.appetite > 0 && m.evidence > 0)
        #expect(m.preferredShare > Tuning.tasteMusicSharePrior, "everything this learner enjoyed was music")
        #expect(m.genres.first?.id == rap || m.genres.first?.id == hipHop)
        #expect(m.genres.contains { $0.id == rap } && !m.genres.contains { $0.id == rock }, "a skipped genre is not liked")
        #expect(m.artists.map(\.key) == ["UCrrrrrrrrrrrrrrrrrrrrrr"], "only liked artists are listed")
        #expect(snap.score(TasteItemFeatures(item: rapSong, tree: tree)).music == m.appetite)
        #expect(snap.score(TasteItemFeatures(item: video("x", nodes: [tennis]), tree: tree)).music == 0)
        // Enjoying other things lowers the share of music the learner wants.
        var other = taste
        for i in 0..<60 {
            let item = video("t\(i)", nodes: [tennis])
            for signal in [FeedSignal.watched(fraction: 1), .liked, .shared] { learn(&other, signal, item, tree: tree, at: now.addingTimeInterval(30)) }
        }
        #expect(other.musicShareValue(now: now.addingTimeInterval(30)) < taste.musicShareValue(now: now.addingTimeInterval(30)))
    }

    @Test func requestHintsKeepPlacesForMusicGenresAndCarryArtists() throws {
        let tree = try tree()
        var taste = FeedTaste()
        // A learner who usually loves what they see (one gaming node), then skips 22 sports
        // nodes, each three times: those 22 are stronger (negative) than a liked genre, so
        // they would fill the 20 places on their own. (Node values are centred at read, and
        // one skip of a node is now weaker than a watched-and-liked genre, hence the repeats.)
        for i in 0..<30 {
            let item = video("g\(i)", nodes: [1301])
            for signal in [FeedSignal.watched(fraction: 1), .saved, .shared] { learn(&taste, signal, item, tree: tree) }
        }
        let sportsNodes = tree.children(of: sports)
        #expect(sportsNodes.count >= FeedContract.maxRequestTopics)
        for (i, node) in sportsNodes.enumerated() {
            for _ in 0..<3 { learn(&taste, .skippedFast, video("s\(i)", nodes: [node]), tree: tree) }
        }
        let song = video("m", channel: "UCmmmmmmmmmmmmmmmmmmmmmm", nodes: [pop])
        for signal in [FeedSignal.watched(fraction: 1), .liked] { learn(&taste, signal, song, tree: tree) }
        #expect(taste.nodeValue(pop, now: now) > 0)
        #expect(taste.decayedNodes(now: now).filter { abs($0.value) > taste.nodeValue(pop, now: now) }.count >= FeedContract.maxRequestTopics)
        let snap = TasteSnapshot(taste: taste, tree: tree, now: now)
        var rng = SeededGenerator(seed: 9)
        let hints = snap.requestHints(using: &rng)
        #expect(hints.topics.count <= FeedContract.maxRequestTopics)
        #expect(hints.topics.contains { $0.id == pop }, "a liked genre keeps a place")
        #expect(hints.musicGenres == [pop] && hints.musicArtists == ["UCmmmmmmmmmmmmmmmmmmmmmm"])
        #expect(hints.domainSamples[tree.node(sports)?.slug ?? ""] != nil)
        #expect(hints.musicShare == taste.musicShareValue(now: now))
        // A learner who skips music gets no genre places and no artist hints.
        var skipper = FeedTaste()
        for _ in 0..<10 { learn(&skipper, .skippedFast, video("q", channel: "UCqqqqqqqqqqqqqqqqqqqqqq", nodes: [pop]), tree: tree) }
        let none = TasteSnapshot(taste: skipper, tree: tree, now: now).requestHints(using: &rng)
        #expect(none.musicGenres.isEmpty && none.musicArtists.isEmpty)
    }

    // MARK: - Persistence, migration, reset, merge

    @Test func taste2RoundTripsAndOldOrForeignSavesLoad() throws {
        let tree = try tree()
        var taste = FeedTaste()
        learn(&taste, .liked, video("a", creator: "maker", nodes: [rap]), tree: tree)
        learn(&taste, .notInterested, video("b", creator: "noisy", nodes: [tennis]), tree: tree)
        learn(&taste, .tooHard, video("c"), tree: tree)
        let data = try JSONEncoder().encode(taste)
        let back = try JSONDecoder().decode(FeedTaste.self, from: data)
        #expect(back == taste)
        // A v1 save (level-1 map only) loads with taste v2 empty.
        let v1 = try JSONDecoder().decode(FeedTaste.self, from: Data(#"{"topicAffinity":{"music":0.4},"stretch":true}"#.utf8))
        #expect(v1.affinity(for: .music) == 0.4 && v1.nodeEvidence.isEmpty && v1.domainBandit.isEmpty && v1.stretch)
        // Unknown nodes, kinds and malformed entries are tolerated.
        let foreign = Data("""
        {"nodeEvidence":{"999999":[0.5,1,786000000],"2001":[7,2,786000000],"x":[0.1,1,1],"1201":[0.2,1],"1203":[0.1,-1,1]},
         "formatAffinity":{"hologram":[0.3,786000000],"short":[0.1,786000000]},
         "domainBandit":{"12":[3,1],"20":[-1,2]},"difficultyTolerance":9,"musicEngagement":[2,1,786000000],
         "notInterestedMarks":[{"n":[1203],"c":"x","t":786000000},{"bad":true}],"futureField":1}
        """.utf8)
        let decoded = try JSONDecoder().decode(FeedTaste.self, from: foreign)
        #expect(decoded.nodeEvidence[999_999]?.sum == 0.5, "an unknown node is kept for a newer tree")
        #expect(decoded.nodeEvidence.count == 2, "malformed entries are dropped")
        #expect(decoded.nodeValue(pop, now: now) <= 1, "read values are clamped")
        #expect(Set(decoded.formatAffinity.keys) == [.short])
        #expect(decoded.domainBandit == [sports: TasteBeta(successes: 3, failures: 1)])
        #expect(decoded.difficultyTolerance == Tuning.feedToleranceRange.upperBound && decoded.musicEngagement?.sum == 2)
        #expect(decoded.notInterestedMarks.count == 1)
        // The unknown node is ignored by a read on this tree.
        let snap = TasteSnapshot(taste: decoded, tree: tree, now: now)
        #expect(snap.score(TasteItemFeatures(item: video("u", nodes: [999_999], topic: .gaming), tree: tree)).longTerm == 0)
    }

    @Test func resetForgetsEverythingButTheSettings() throws {
        let tree = try tree()
        var taste = FeedTaste()
        taste.hiddenKinds = [.news]
        taste.stretch = true
        learn(&taste, .liked, video("a", creator: "maker", nodes: [rap]), tree: tree)
        learn(&taste, .notInterested, video("b", creator: "noisy", nodes: [tennis]), tree: tree)
        learn(&taste, .tooHard, video("c"), tree: tree)
        taste.reset()
        var expected = FeedTaste()
        expected.hiddenKinds = [.news]
        expected.stretch = true
        #expect(taste == expected)
    }

    @Test func theAccountMergeKeepsTheNewerEntry() throws {
        let tree = try tree()
        var phone = FeedTaste(), tablet = FeedTaste()
        learn(&phone, .liked, video("a", nodes: [rap]), tree: tree, at: now)
        learn(&tablet, .skippedFast, video("b", nodes: [rap]), tree: tree, at: now.addingTimeInterval(60))
        learn(&tablet, .saved, video("c", nodes: [tennis]), tree: tree, at: now.addingTimeInterval(60))
        let merged = phone.merged(with: tablet)
        #expect(merged.nodeEvidence[rap] == tablet.nodeEvidence[rap], "the newer entry wins")
        #expect(merged.nodeEvidence[tennis] == tablet.nodeEvidence[tennis])
        #expect(merged.nodeEvidence[hipHop] == tablet.nodeEvidence[hipHop])
        #expect(merged.kindTotals == tablet.kindTotals)
        #expect(phone.merged(with: FeedTaste()) == phone)
        #expect(merged.likedIds == phone.likedIds, "lists stay this device's")
    }

    // MARK: - Through the feed model (French and "xx")

    @Test func theFeedModelTeachesTasteV2InEveryLanguage() async throws {
        let tree = try tree()
        for language in TargetLanguageConfig.testRuns {
            let store = EngineFixtures.store(selecting: language)
            let a = video("life-a", creator: "c1", channel: "UCaaaaaaaaaaaaaaaaaaaaaa", nodes: [rap], duration: 40)
            let b = video("life-b", creator: "c2", nodes: [tennis], duration: 40)
            let n = news("life-n", outlet: "o1", topic: .politics)
            let sources = FeedSources(fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page == 0 ? [a, b, n] : []
                return batch
            }, transcript: { _ in .noCaptions })
            let model = FeedModel(store: store, language: language, sources: sources, seed: 7)
            model.tasteTree = tree
            await model.load(now: now)
            // A watched-twice music clip: completion plus a replay; the next card is skipped.
            model.cardDidAppear(a, now: now)
            model.replayedLine(on: a)
            model.cardDidDisappear(a, watchedSeconds: 80, now: now.addingTimeInterval(81))
            model.cardDidAppear(b, now: now.addingTimeInterval(82))
            model.cardDidDisappear(b, watchedSeconds: 0.5, now: now.addingTimeInterval(83))
            model.cardDidAppear(n, now: now.addingTimeInterval(84))
            model.cardDidDisappear(n, now: now.addingTimeInterval(84 + Tuning.tasteNewsReadFullSeconds))
            let taste = store.feedTaste
            #expect(taste.nodeValue(rap, now: now) > 0 && taste.nodeValue(tennis, now: now) < 0, "\(language.code)")
            #expect(taste.musicAppetiteValue(now: now) > 0 && taste.artistValues(now: now)["UCaaaaaaaaaaaaaaaaaaaaaa"] ?? 0 > 0)
            #expect((taste.domainBandit[music]?.successes ?? 0) >= 2, "a completion and a replay: \(language.code)")
            #expect(taste.creatorValue("o1", now: now) > 0, "a news card read is a dwell signal")
            // Difficulty answers and the translation toggle move τ, never taste.
            let before = taste.nodeEvidence
            model.difficultyAnswered(b, .tooHard, now: now.addingTimeInterval(90))
            model.subtitlesToggled(b, on: true, now: now.addingTimeInterval(91))
            #expect(store.feedTaste.nodeEvidence == before)
            #expect(store.feedTaste.difficultyTolerance < 0)
            // Sharing is a taste signal and still the share action.
            model.shared(b, now: now.addingTimeInterval(92))
            #expect(store.feedTaste.nodeValue(tennis, now: now) > taste.nodeValue(tennis, now: now))
            // The snapshot and the request hints read it; the session layer is live.
            let snap = model.tasteSnapshot(now: now.addingTimeInterval(93))
            #expect(snap.score(model.tasteFeatures(for: a)).combined > snap.score(model.tasteFeatures(for: b)).combined)
            #expect(model.tasteSession.contentCards == 3)
            var rng = SeededGenerator(seed: 1)
            let hints = model.tasteRequestHints(now: now.addingTimeInterval(93), using: &rng)
            #expect(hints.topics.contains { $0.id == rap } && hints.musicGenres.contains(rap))
            // Reset forgets taste v2 and the session.
            model.resetTaste(now: now.addingTimeInterval(94))
            #expect(store.feedTaste.nodeEvidence.isEmpty && model.tasteSession.contentCards == 0)
        }
    }

    @Test func theRequestCarriesTasteV2HintsOnceTheTreeIsLoaded() async throws {
        let tree = try tree()
        for language in TargetLanguageConfig.testRuns {
            let store = EngineFixtures.store(selecting: language)
            let a = video("hint-a", channel: "UCaaaaaaaaaaaaaaaaaaaaaa", nodes: [rap], duration: 40)
            let log = PoolRequestLog()
            let sources = FeedSources(fetch: { request in
                log.append(request.pool)
                var batch = FeedSourceBatch()
                batch.items = [a]
                return batch
            }, transcript: { _ in .noCaptions })
            let model = FeedModel(store: store, language: language, sources: sources, seed: 3)
            model.tasteTree = tree
            await model.load(now: now)
            model.cardDidAppear(a, now: now)
            model.cardDidDisappear(a, watchedSeconds: 40, now: now.addingTimeInterval(41))
            model.toggleLike(a, now: now.addingTimeInterval(42))
            await model.refresh(now: now.addingTimeInterval(43))
            guard Tuning.feedPoolEnabled else { continue }
            let last = try #require(log.requests.last ?? nil, "\(language.code): a pool request was built")
            #expect(last.topics.contains { $0.id == rap && $0.a > 0 }, "\(language.code): the liked genre is a request topic")
            #expect(last.domainSamples[tree.node(music)?.slug ?? ""] != nil, "\(language.code): bandit samples by slug")
        }
    }

    @Test func tasteV2IsKeptPerTargetLanguage() throws {
        let tree = try tree()
        var keyed = LanguageKeyed<FeedTaste>()
        for (i, language) in TargetLanguageConfig.testRuns.enumerated() {
            var taste = FeedTaste()
            learn(&taste, .liked, video("a\(i)", nodes: [i == 0 ? rap : tennis]), tree: tree)
            keyed[language.code] = taste
        }
        let back = try JSONDecoder().decode(LanguageKeyed<FeedTaste>.self, from: JSONEncoder().encode(keyed))
        #expect(back == keyed)
        let codes = TargetLanguageConfig.testRuns.map(\.code)
        #expect(back[codes[0]]?.nodeValue(rap, now: now) ?? 0 > 0 && back[codes[0]]?.nodeValue(tennis, now: now) == 0)
        #expect(back[codes[1]]?.nodeValue(tennis, now: now) ?? 0 > 0 && back[codes[1]]?.nodeValue(rap, now: now) == 0)
    }
}

/// The pool requests a stub source saw.
final class PoolRequestLog: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [FeedV2Request?] = []
    func append(_ request: FeedV2Request?) { lock.lock(); stored.append(request); lock.unlock() }
    var requests: [FeedV2Request?] { lock.lock(); defer { lock.unlock() }; return stored }
}
