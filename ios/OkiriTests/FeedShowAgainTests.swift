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
}
