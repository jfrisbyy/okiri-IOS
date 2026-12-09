import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedSelectionTests {
    private static let attended = "UCaaaaaaaaaaaaaaaaaaaaaa"
    private static let other = "UCbbbbbbbbbbbbbbbbbbbbbb"

    @Test func draftCanBeCancelledAndAllFormatsResetsTheSelection() {
        let applied = FeedSelection(stream: .forYou, formats: [.videos, .speaking])
        var draft = applied
        draft.toggle(.news)
        draft.selectStream(.following)
        #expect(draft.formats == [.videos, .news])
        #expect(applied.formats == [.videos, .speaking])
        draft.formats.removeAll()
        #expect(draft.stream == .following && draft.formats.isEmpty)
    }

    @Test func preferencesAndPositionsReadAcrossRecreationWithinOneOwnerAndTarget() throws {
        let suite = "feed-selection-test.\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let french = FeedSelectionScope(accountID: "owner", target: "fr")
        let spanish = FeedSelectionScope(accountID: "owner", target: "es")
        let second = FeedSelectionScope(accountID: "other-owner", target: "fr")
        let guest = FeedSelectionScope(accountID: nil, target: "fr")
        let selected = FeedSelection(stream: .following, formats: [.videos, .news])
        let position = FeedSelectionPosition(itemID: "yt:position123", userPaused: true)
        french.saveSelection(selected, defaults: defaults)
        french.savePosition(position, for: selected, defaults: defaults)
        spanish.saveSelection(.init(formats: [.music]), defaults: defaults)
        second.saveSelection(.init(formats: [.news]), defaults: defaults)
        let recreated = FeedSelectionScope(accountID: "owner", target: "fr")
        #expect(recreated.loadSelection(defaults: defaults) == selected)
        #expect(recreated.loadPosition(for: selected, defaults: defaults) == position)
        #expect(recreated.loadPosition(for: .init(), defaults: defaults) == nil)
        #expect(spanish.loadPosition(for: selected, defaults: defaults) == nil)
        #expect(guest.loadSelection(defaults: defaults) == .init())
        french.invalidateOwner(defaults: defaults)
        #expect(french.loadSelection(defaults: defaults) == .init())
        #expect(spanish.loadSelection(defaults: defaults) == .init())
        #expect(second.loadSelection(defaults: defaults).formats == [.news])
    }

    @Test func followingVideosFetchPastUnfollowedAndWrongFormatCandidates() async {
        let store = AppStore(persistence: nil)
        let followed = FeedFollowHandle(kind: .channel, ref: Self.attended, label: "A")
        #expect(store.follows.follow(followed, language: store.activeLanguageCode) == .followed)
        let unrelated = Self.video("unrelated01", channel: Self.other)
        let music = Self.video("music______", channel: Self.attended, topic: .music)
        let expected = Self.video("matching001", channel: Self.attended)
        let pages = PageSource([[unrelated, music], [expected]])
        let model = FeedModel(store: store, sources: FeedSources(fetch: { await pages.fetch($0) },
                                                              transcript: { _ in .noCaptions }),
                              seed: 1, selection: .init(stream: .following, formats: [.videos]))
        await model.load()
        #expect(model.items.map(\.id) == [expected.id])
        let requests = await pages.requests
        #expect(requests.count == 2)
        #expect(requests.first?.kinds == [.short, .clip])
        #expect(requests.first?.pool?.follows.channels == [Self.attended])
        #expect(requests.last?.pool?.exclude.contains(unrelated.id) == true)
        #expect(requests.last?.pool?.exclude.contains(music.id) == true)
    }

    @Test func emptyFollowingUsesScopedFollowsAndAvoidsUnrelatedNetworkRequests() async {
        let store = AppStore(persistence: nil)
        let pages = PageSource([[]])
        let model = FeedModel(store: store, sources: FeedSources(fetch: { await pages.fetch($0) },
                                                              transcript: { _ in .noCaptions }),
                              selection: .init(stream: .following))
        await model.load()
        #expect(model.hasLoaded)
        #expect(model.items.isEmpty)
        #expect(model.emptyInventoryMessage == "Follow creators or topics to see their posts here.")
        let requests = await pages.requests
        #expect(requests.isEmpty)
    }

    @Test func restoreRevalidatesAnItemFoundOnALaterPage() async {
        let store = AppStore(persistence: nil)
        let first = Self.video("first______", channel: Self.attended)
        let wanted = Self.video("later______", channel: Self.other)
        let pages = PageSource([[first], [wanted]])
        let model = FeedModel(store: store, sources: FeedSources(fetch: { await pages.fetch($0) },
                                                              transcript: { _ in .noCaptions }),
                              seed: 2, selection: .init(formats: [.videos]))
        await model.load()
        #expect(model.item(id: wanted.id) == nil)
        await model.restorePosition(itemID: wanted.id)
        #expect(model.item(id: wanted.id) != nil)
    }

    @Test func deactivatedRequestCannotComposeOrWriteTaste() async {
        let store = AppStore(persistence: nil)
        let gate = SuspendedPage()
        let item = Self.video("stale______", channel: Self.attended)
        let model = FeedModel(store: store, sources: FeedSources(fetch: { _ in await gate.fetch() },
                                                              transcript: { _ in .noCaptions }),
                              selection: .init(formats: [.videos]))
        let loading = Task { await model.load() }
        await gate.waitForRequest()
        model.deactivate()
        await gate.resume(with: item)
        await loading.value
        model.cardDidAppear(item)
        model.record(.liked, for: item)
        #expect(model.items.isEmpty)
        #expect(!model.hasLoaded)
        #expect(!store.feedTaste.isLiked(item.id))
        #expect(!store.feedTaste.hasSeen(item.id))
    }

    @Test func returningToTheSameTargetDoesNotAdmitAnOlderRequest() async throws {
        let store = AppStore(persistence: nil, languageRegistry: [.french, .synthetic("es")], allowsSyntheticLanguages: true)
        let gate = SuspendedPage()
        let originalTarget = store.activeLanguageCode
        let scope = FeedSelectionScope(accountID: store.lastSignedInUserId, target: originalTarget)
        let model = FeedModel(store: store, sources: FeedSources(fetch: { _ in await gate.fetch() },
                                                              transcript: { _ in .noCaptions }),
                              selection: .init(formats: [.videos]), scope: scope)
        let loading = Task { await model.load() }
        await gate.waitForRequest()
        try #require(store.switchTargetLanguage(to: "es"))
        try #require(store.switchTargetLanguage(to: originalTarget))
        await gate.resume(with: Self.video("staleTarget", channel: Self.attended))
        await loading.value
        #expect(store.activeLanguageCode == originalTarget)
        #expect(!model.acceptsResults)
        #expect(model.items.isEmpty)
    }

    private static func video(_ id: String, channel: String, topic: FeedTopic = .entertainment) -> FeedItem {
        var item = FeedItem(id: "yt:\(id)", kind: .short, topic: topic, level: .A1, title: "Video",
                            source: FeedSource(creator: channel, platform: .youtube, url: nil),
                            video: FeedVideo(videoId: id, durationSeconds: 30, isShort: true, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.channelId = channel
        return item
    }

    private actor PageSource {
        let pages: [[FeedItem]]
        private(set) var requests: [FeedSourceRequest] = []

        init(_ pages: [[FeedItem]]) { self.pages = pages }

        func fetch(_ request: FeedSourceRequest) -> FeedSourceBatch {
            requests.append(request)
            let items = pages.indices.contains(request.page) ? pages[request.page] : []
            return FeedSourceBatch(items: items)
        }
    }

    private actor SuspendedPage {
        private var response: CheckedContinuation<FeedSourceBatch, Never>?
        private var started: CheckedContinuation<Void, Never>?

        func fetch() async -> FeedSourceBatch {
            await withCheckedContinuation { continuation in
                response = continuation
                started?.resume()
                started = nil
            }
        }

        func waitForRequest() async {
            if response != nil { return }
            await withCheckedContinuation { started = $0 }
        }

        func resume(with item: FeedItem) {
            response?.resume(returning: FeedSourceBatch(items: [item]))
            response = nil
        }
    }
}
