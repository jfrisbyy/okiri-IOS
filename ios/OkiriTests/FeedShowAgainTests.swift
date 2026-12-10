import Foundation
import Testing
@testable import Okiri

/// Native kit: "Show again later" requests are scoped like the learner's other feed preferences, and
/// the home's feed opens on a post (Today is not pinned first when the home says so).
@MainActor
struct FeedShowAgainTests {
    private static func video(_ id: String) -> FeedItem {
        FeedItem(id: "yt:\(id)", kind: .short, topic: .entertainment, level: .A1, title: "Video \(id)",
                 source: FeedSource(creator: "UCaaaaaaaaaaaaaaaaaaaaaa", platform: .youtube, url: nil),
                 video: FeedVideo(videoId: id, durationSeconds: 30, isShort: true, thumbnailUrl: "",
                                  isTargetLanguageAudio: true, requiresTargetTranscript: false))
    }

    @Test func requestTogglesAndStaysWithItsOwnerAndTarget() throws {
        let suite = "feed-show-again-test.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let french = FeedSelectionScope(accountID: "owner", target: "fr")
        let spanish = FeedSelectionScope(accountID: "owner", target: "es")
        let guest = FeedSelectionScope(accountID: nil, target: "fr")
        let item = Self.video("again000001")

        #expect(french.toggleShowAgain(FeedShowAgainRequest(item: item), defaults: defaults))
        #expect(french.isShowAgainRequested(item.id, defaults: defaults))
        #expect(!spanish.isShowAgainRequested(item.id, defaults: defaults))
        #expect(!guest.isShowAgainRequested(item.id, defaults: defaults))
        let stored = try #require(FeedSelectionScope(accountID: "owner", target: "fr")
            .showAgainRequests(defaults: defaults).first)
        #expect(stored.itemID == item.id && stored.assetID == "again000001" && stored.window == item.playWindow)

        // The request sits beside the selection without disturbing it.
        french.saveSelection(.init(stream: .following), defaults: defaults)
        #expect(french.isShowAgainRequested(item.id, defaults: defaults))
        #expect(french.loadSelection(defaults: defaults).stream == .following)

        // A second tap cancels; an acknowledged showing answers a request once.
        #expect(!french.toggleShowAgain(FeedShowAgainRequest(item: item), defaults: defaults))
        #expect(french.showAgainRequests(defaults: defaults).isEmpty)
        #expect(!french.acknowledgeShowAgain(itemID: item.id, defaults: defaults))
        #expect(french.toggleShowAgain(FeedShowAgainRequest(item: item), defaults: defaults))
        #expect(french.acknowledgeShowAgain(itemID: item.id, defaults: defaults))
        #expect(!french.acknowledgeShowAgain(itemID: item.id, defaults: defaults))

        // Cleared with the owner's other feed preferences.
        #expect(french.toggleShowAgain(FeedShowAgainRequest(item: item), defaults: defaults))
        french.invalidateOwner(defaults: defaults)
        #expect(!french.isShowAgainRequested(item.id, defaults: defaults))
    }

    @Test func onlyTheNewestRequestsAreKept() throws {
        let suite = "feed-show-again-cap.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let scope = FeedSelectionScope(accountID: "owner", target: "fr")
        let start = Date(timeIntervalSince1970: 1_800_000_000)
        let total = Tuning.feedShowAgainMaxPending + 3
        for index in 0..<total {
            let item = Self.video(String(format: "cap%08d", index))
            scope.toggleShowAgain(FeedShowAgainRequest(item: item, now: start.addingTimeInterval(Double(index))),
                                  defaults: defaults)
        }
        let kept = scope.showAgainRequests(defaults: defaults)
        #expect(kept.count == Tuning.feedShowAgainMaxPending)
        #expect(kept.first?.itemID == "yt:" + String(format: "cap%08d", 3))
        #expect(kept.last?.itemID == "yt:" + String(format: "cap%08d", total - 1))
    }

    @Test func homeFeedOpensOnAPostWhenTodayIsNotPinned() async {
        let store = AppStore(persistence: nil)
        let post = Self.video("first000001")
        let sources = FeedSources(fetch: { request in
            var batch = FeedSourceBatch()
            if request.page == 0 { batch.items = [post] }
            return batch
        }, transcript: { _ in .noCaptions })

        let pinned = FeedModel(store: store, sources: sources, seed: 3)
        await pinned.load()
        let home = FeedModel(store: store, sources: sources, seed: 3)
        home.pinsTodayCard = false
        await home.load()

        #expect(!home.items.contains { $0.kind == .today })
        #expect(home.today == nil)
        #expect(home.items.first?.kind != .today)
        // The standalone feed keeps its Today card where it had one.
        #expect(pinned.items.contains { $0.kind == .today } == (pinned.today != nil))
    }
    // MARK: The ranker answers a request (engine phase B)

    /// A feed whose pool never sends a post twice, as the shared pool does for a seen post.
    private actor OncePool {
        private var next = 0
        func fetch(_ request: FeedSourceRequest) -> FeedSourceBatch {
            var batch = FeedSourceBatch()
            batch.items = (0..<Tuning.feedPageSize).map { _ in
                next += 1
                let id = String(format: "pool%07d", next)
                var item = FeedItem(id: "yt:\(id)", kind: .short, topic: .entertainment, level: .A1, title: "Video \(id)",
                                    source: FeedSource(creator: "channel-\(next)", platform: .youtube, url: nil),
                                    video: FeedVideo(videoId: id, durationSeconds: 30, isShort: true, thumbnailUrl: "",
                                                     isTargetLanguageAudio: true, requiresTargetTranscript: false))
                item.channelId = "channel-\(next)"
                return item
            }
            return batch
        }
    }

    /// Scroll `count` cards from the top, watching each to the end.
    private func scroll(_ model: FeedModel, cards count: Int, from start: Date) async -> [String] {
        var seen: [String] = []
        var t = start
        var index = 0
        while index < model.items.count, index < count {
            let item = model.items[index]
            model.cardDidAppear(item, now: t)
            t = t.addingTimeInterval(30)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isVideo ? 30 : nil, now: t)
            seen.append(item.id)
            index += 1
            await model.loadMoreIfNeeded(currentIndex: index, now: t)
        }
        return seen
    }

    @Test func aPostAskedForLeadsATailOfALaterSessionAndNeverOpensIt() async throws {
        let suite = "feed-show-again-ranker.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = AppStore(persistence: defaults)
        let scope = FeedSelectionScope(accountID: store.lastSignedInUserId, target: store.activeLanguageCode)
        let pool = OncePool()
        let sources = FeedSources(fetch: { await pool.fetch($0) }, transcript: { _ in .noCaptions })
        let start = Date(timeIntervalSince1970: 1_800_000_000)

        // Session 1: the learner watches a few posts and asks to see the second again later.
        let first = FeedModel(store: store, sources: sources, seed: 3, scope: scope)
        await first.load(now: start)
        let watched = await scroll(first, cards: 4, from: start)
        let wanted = try #require(first.items.first { $0.kind.isContent && watched.dropFirst().contains($0.id) })
        #expect(scope.toggleShowAgain(FeedShowAgainRequest(item: wanted, now: start.addingTimeInterval(120)), defaults: defaults))
        #expect(store.feedTaste.hasSeen(wanted.id))
        // The same sitting, and a feed opened an hour later: it is not shown again yet.
        let more = await scroll(first, cards: 12, from: start.addingTimeInterval(200))
        #expect(more.filter { $0 == wanted.id }.count == 1, "only the first showing")
        let soon = FeedModel(store: store, sources: sources, seed: 4, scope: scope)
        await soon.load(now: start.addingTimeInterval(3_600))
        let soonSeen = await scroll(soon, cards: 10, from: start.addingTimeInterval(3_600))
        #expect(!soonSeen.contains(wanted.id), "later means later")

        // The next day: the pool does not send the seen post, the request's own copy does.
        let nextDay = start.addingTimeInterval(24 * 3_600)
        let second = FeedModel(store: store, sources: sources, seed: 5, scope: scope)
        await second.load(now: nextDay)
        #expect(second.items.first { $0.kind.isContent }?.id != wanted.id, "a session never opens on it")
        let again = await scroll(second, cards: 10, from: nextDay)
        let position = try #require(again.firstIndex(of: wanted.id), "the post is shown again: \(again)")
        #expect(position >= 1 && position <= 6, "early in the session: \(position)")
        #expect(again.filter { $0 == wanted.id }.count == 1, "once")
        let shown = try #require(second.items.first { $0.id == wanted.id })
        #expect(shown.video?.videoId == wanted.video?.videoId && shown.playWindow == wanted.playWindow, "the same material")

        // The view answers the request when the post is seen; after that it is an ordinary seen post.
        #expect(scope.acknowledgeShowAgain(itemID: wanted.id, defaults: defaults))
        let third = FeedModel(store: store, sources: sources, seed: 6, scope: scope)
        await third.load(now: nextDay.addingTimeInterval(24 * 3_600))
        let after = await scroll(third, cards: 10, from: nextDay.addingTimeInterval(24 * 3_600))
        #expect(!after.contains(wanted.id))
    }

    @Test func aPostTheLearnerTurnedDownIsNotBroughtBackAndAnOldRequestWithoutItsPostWaitsForThePool() async throws {
        let suite = "feed-show-again-guards.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let store = AppStore(persistence: defaults)
        let scope = FeedSelectionScope(accountID: store.lastSignedInUserId, target: store.activeLanguageCode)
        let pool = OncePool()
        let sources = FeedSources(fetch: { await pool.fetch($0) }, transcript: { _ in .noCaptions })
        let start = Date(timeIntervalSince1970: 1_800_000_000)
        let first = FeedModel(store: store, sources: sources, seed: 3, scope: scope)
        await first.load(now: start)
        let post = try #require(first.items.first { $0.kind.isContent })
        first.cardDidAppear(post, now: start)
        scope.toggleShowAgain(FeedShowAgainRequest(item: post, now: start), defaults: defaults)
        // Then "Not interested": the request stays, the post does not come back.
        first.record(.notInterested, for: post, now: start.addingTimeInterval(5))
        first.cardDidDisappear(post, watchedSeconds: 5, now: start.addingTimeInterval(6))
        let nextDay = start.addingTimeInterval(24 * 3_600)
        let second = FeedModel(store: store, sources: sources, seed: 5, scope: scope)
        await second.load(now: nextDay)
        let seen = await scroll(second, cards: 10, from: nextDay)
        #expect(!seen.contains(post.id))
        // A request is due only after `Tuning.feedShowAgainAfterHours`.
        let request = FeedShowAgainRequest(item: post, now: start)
        #expect(!request.isDue(now: start.addingTimeInterval(Tuning.feedShowAgainAfterHours * 3_600 - 1)))
        #expect(request.isDue(now: start.addingTimeInterval(Tuning.feedShowAgainAfterHours * 3_600)))
        #expect(request.card?.item?.id == post.id, "the request carries the post")
    }
}
