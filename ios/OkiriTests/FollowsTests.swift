//
//  FollowsTests.swift
//  OkiriTests
//
//  FE-22 (build plan FE-22 "Tests"): the follow list (follow, unfollow, the limit,
//  per-language keys, tombstones and the sync merge), the shared wire fixture, the
//  account sync through a stub transport, the follow sheet for other-language
//  channels, the composer's follow share (delivered and spread across follows,
//  creator spacing still holding with a single follow), and the feed model's
//  follow actions: Cr = 1 and the topic floor at once, gone at once on unfollow,
//  "not interested" on a followed creator asks "Unfollow?", and every pool request
//  carries the follows. French and the synthetic "xx" throughout.
//
//  No target-language text: ids, numbers and placeholder labels only.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FollowsTests {
    private let now = EngineFixtures.now
    private let chA = "UCaaaaaaaaaaaaaaaaaaaaaa"
    private let chB = "UCbbbbbbbbbbbbbbbbbbbbbb"
    private let basketball = 1203, sports = 12, proBasketball = 12031, tennis = 1204

    private func tree() throws -> FeedTopicTree { try FeedTopicTreeTests.shippedTree() }

    private func channel(_ id: String, _ label: String = "Channel") -> FeedFollowHandle {
        FeedFollowHandle(kind: .channel, ref: id, label: label)
    }

    private func video(_ id: String, creator: String, channel: String?, nodes: [Int] = [], topic: FeedTopic = .sports,
                       kind: FeedKind = .short) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(id: "yt:\(videoId)", kind: kind, topic: topic, level: .A2, title: "t-\(id)",
                            source: FeedSource(creator: creator, platform: .youtube, url: nil),
                            video: FeedVideo(videoId: videoId, durationSeconds: 30, isShort: kind == .short,
                                             thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.topics = nodes.map { FeedTopicWeight(id: $0, w: 1 / Double(max(1, nodes.count))) }
        item.channelId = channel
        return item
    }

    private func summary(_ id: String, outlet: String) -> FeedItem {
        var item = FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A2, title: "t-\(id)",
                            source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        item.newsCredit = FeedNewsCredit(storyId: id, outletId: outlet, outletName: "Outlet", originalUrl: "https://\(outlet)/a",
                                         summaryLevel: .A2, sourceLanguage: "en", bucket: "intl")
        return item
    }

    // MARK: - The list

    @Test func followUnfollowAndTheLimit() {
        var list = FollowList()
        let r1 = list.follow(channel(chA, "  A\u{0}  name "), at: now)
        #expect(r1 == .followed)
        let r2 = list.follow(channel(chA), at: now)
        #expect(r2 == .alreadyFollowing)
        #expect(list.isFollowing(.channel, chA) && list.active.first?.label == "A name")
        let r3 = list.follow(FeedFollowHandle(kind: .channel, ref: "UC123", label: ""), at: now)
        #expect(r3 == .invalid)
        let r4 = list.follow(FeedFollowHandle(kind: .outlet, ref: "no-dot", label: ""), at: now)
        #expect(r4 == .invalid)
        let r5 = list.follow(FeedFollowHandle(kind: .topic, ref: "0", label: ""), at: now)
        #expect(r5 == .invalid)
        let r6 = list.follow(FeedFollowHandle(kind: .outlet, ref: "news.example", label: "Outlet"), at: now)
        #expect(r6 == .followed)
        let r7 = list.follow(FeedFollowHandle(kind: .topic, ref: "\(basketball)", label: "Basketball"), at: now)
        #expect(r7 == .followed)
        #expect(list.wireFollows == FeedV2Follows(channels: [chA], outlets: ["news.example"], topics: [basketball]))
        #expect(list.followedCreators == [chA, "news.example"] && list.followedTopics == [basketball])
        // An unfollow is a tombstone stamped after the follow, even at the same instant.
        let r8 = list.unfollow(.channel, chA, at: now)
        #expect(r8)
        let r9 = list.unfollow(.channel, chA, at: now)
        #expect(!r9)
        let tomb = list.entries[FollowList.key(.channel, chA)]
        #expect(tomb?.removed == true && (tomb?.updatedAt ?? now) > now)
        #expect(!list.isFollowing(.channel, chA) && list.pendingChanges.count == 3)
        // The limit.
        var full = FollowList()
        for i in 0..<Tuning.followMaxPerLanguage {
            let r10 = full.follow(FeedFollowHandle(kind: .topic, ref: "\(i + 1)", label: ""), at: now)
            #expect(r10 == .followed)
        }
        let r11 = full.follow(channel(chA), at: now)
        #expect(r11 == .limitReached)
    }

    @Test func theMergeKeepsTheNewestChangeAndAnUnfollowWinsATie() {
        let t0 = now, t1 = now.addingTimeInterval(60)
        let followed = FollowEntry(kind: .channel, ref: chA, label: "A", createdAt: t0, updatedAt: t0, removed: false)
        let tie = FollowEntry(kind: .channel, ref: chA, label: "", createdAt: t0, updatedAt: t0, removed: true)
        let newer = FollowEntry(kind: .channel, ref: chA, label: "", createdAt: t1, updatedAt: t1, removed: false)
        #expect(tie.wins(over: followed) && !followed.wins(over: tie))
        let a = FollowList(entries: [followed]).merged(with: [tie])
        #expect(!a.isFollowing(.channel, chA) && a.entries[tie.key]?.label == "A")
        let b = a.merged(with: [newer])
        #expect(b.isFollowing(.channel, chA) && b.entries[newer.key]?.createdAt == t0)
        // Order-independent.
        #expect(FollowList(entries: [newer]).merged(with: [tie]).entries == FollowList(entries: [tie]).merged(with: [newer]).entries)
    }

    @Test func theAccountsAnswerConfirmsSentChangesAndKeepsNewerOnes() {
        var list = FollowList()
        list.follow(channel(chA), at: now)
        list.follow(channel(chB), at: now)
        let sent = list.pendingChanges
        // While the push is out, chB is unfollowed here.
        list.unfollow(.channel, chB, at: now.addingTimeInterval(1))
        var account = sent
        account.append(FollowEntry(kind: .topic, ref: "\(tennis)", label: "", createdAt: now, updatedAt: now, removed: false))
        list.applyAccount(account, sent: sent, at: now.addingTimeInterval(2))
        #expect(list.isFollowing(.channel, chA) && !list.isFollowing(.channel, chB) && list.followedTopics == [tennis])
        #expect(list.pendingChanges.map(\.ref) == [chB], "only the unfollow made since the push waits")
        #expect(list.lastSyncedAt == now.addingTimeInterval(2))
        // A change the account refused is not pushed again.
        var refused = FollowList()
        refused.follow(channel(chA), at: now)
        refused.applyAccount([], sent: refused.pendingChanges, rejectedKeys: [FollowList.key(.channel, chA)], at: now)
        #expect(refused.pendingChanges.isEmpty && refused.isFollowing(.channel, chA))

        // Refusing the earlier follow must leave its newer tombstone pending.
        var editedWhileWaiting = FollowList()
        editedWhileWaiting.follow(channel(chA), at: now)
        let submitted = editedWhileWaiting.pendingChanges
        editedWhileWaiting.unfollow(.channel, chA, at: now.addingTimeInterval(1))
        editedWhileWaiting.applyAccount([], sent: submitted, rejectedKeys: [FollowList.key(.channel, chA)],
                                        at: now.addingTimeInterval(2))
        #expect(editedWhileWaiting.pendingChanges.count == 1)
        #expect(editedWhileWaiting.pendingChanges.first?.removed == true)
    }

    @Test func oldTombstonesAreDroppedOnceTheAccountHasThem() {
        var list = FollowList()
        list.follow(channel(chA), at: now)
        list.unfollow(.channel, chA, at: now)
        let later = now.addingTimeInterval(Double(Tuning.followTombstoneDays + 1) * 86_400)
        #expect(list.compacted(now: later).entries.count == 1, "an unsynced tombstone stays")
        list.applyAccount(list.pendingChanges, sent: list.pendingChanges, at: now)
        #expect(list.compacted(now: later).entries.isEmpty)
        #expect(list.compacted(now: now).entries.count == 1)
    }

    @Test func listsAreKeptPerTargetLanguage() throws {
        var keyed = LanguageKeyed<FollowList>()
        for (i, language) in TargetLanguageConfig.testRuns.enumerated() {
            var list = FollowList()
            list.follow(channel(i == 0 ? chA : chB), at: now)
            keyed[language.code] = list
        }
        let back = try JSONDecoder().decode(LanguageKeyed<FollowList>.self, from: JSONEncoder().encode(keyed))
        #expect(back == keyed)
        let codes = TargetLanguageConfig.testRuns.map(\.code)
        #expect(back[codes[0]]?.isFollowing(.channel, chA) == true && back[codes[0]]?.isFollowing(.channel, chB) == false)
        #expect(back[codes[1]]?.isFollowing(.channel, chB) == true && back[codes[1]]?.isFollowing(.channel, chA) == false)
    }

    @Test func aCardComesFromAFollowByChannelOutletOrTopicNode() throws {
        let tree = try tree()
        var list = FollowList()
        list.follow(channel(chA), at: now)
        list.follow(FeedFollowHandle(kind: .outlet, ref: "news.example", label: ""), at: now)
        list.follow(FeedFollowHandle(kind: .topic, ref: "\(basketball)", label: ""), at: now)
        #expect(list.follows(video("a", creator: "x", channel: chA), tree: tree))
        #expect(list.follows(summary("s1", outlet: "news.example"), tree: tree))
        #expect(list.follows(video("b", creator: "y", channel: chB, nodes: [proBasketball]), tree: tree), "a child of a followed node")
        #expect(!list.follows(video("c", creator: "z", channel: chB, nodes: [tennis]), tree: tree))
        #expect(list.followedCreatorHandle(of: video("a", creator: "x", channel: chA))?.ref == chA)
        #expect(list.followedCreatorHandle(of: video("b", creator: "y", channel: chB, nodes: [basketball])) == nil)
    }

    // MARK: - Wire and sync

    @Test func theSharedWireFixtureDecodesAndRoundTrips() throws {
        let data = try #require(FeedContractFixtures.data("follows/sync_v1.json"))
        let object = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        let requests = try #require(object["requests"] as? [[String: Any]])
        let responses = try #require(object["responses"] as? [[String: Any]])
        let sync = try JSONDecoder().decode(FollowSyncRequest.self, from: JSONSerialization.data(withJSONObject: requests[0]))
        let entries = FollowSync.entries(sync.entries)
        #expect(entries.count == 3 && entries.contains { $0.kind == .topic && $0.removed })
        #expect(entries.map(FollowSync.wire) == sync.entries, "dates and fields round-trip byte for byte")
        let check = try JSONDecoder().decode(FollowCheckRequest.self, from: JSONSerialization.data(withJSONObject: requests[2]))
        #expect(FollowSync.checkRequest(language: check.language, channelId: check.channelId) == check)
        let reply = try JSONDecoder().decode(FollowSyncResponse.self, from: JSONSerialization.data(withJSONObject: responses[0]))
        #expect(FollowSync.matches(reply, language: "fr") && !FollowSync.matches(reply, language: "xx"))
        #expect(FollowSync.rejectedKeys(reply) == [FollowList.key(.outlet, "no-dot")])
        let answer = try JSONDecoder().decode(FollowCheckResponse.self, from: JSONSerialization.data(withJSONObject: responses[1]))
        #expect(answer.check.status == "other_language" && answer.check.linked?.channelId == "UCzyxwvutsrqponmlkjihgfe")
    }

    @Test func theStoreSyncsWithTheAccountAndStaysLocalForGuests() async throws {
        for language in TargetLanguageConfig.testRuns {
            let account = StubFollowAccount()
            var signedIn = false
            let store = FollowStore(defaults: nil, transport: account, isSignedIn: { signedIn })
            store.debounceSeconds = 0
            #expect(store.follow(channel(chA), language: language.code, now: now) == .followed)
            #expect(await store.sync(language: language.code, now: now) == false, "a guest keeps follows on the device")
            #expect(account.calls == 0)
            signedIn = true
            #expect(await store.sync(language: language.code, now: now))
            #expect(account.stored(language.code).contains { $0.ref == chA && !$0.removed })
            #expect(store.list(language: language.code).pendingChanges.isEmpty)
            // Another device unfollowed it later: the next pull brings the tombstone.
            account.put(FollowEntry(kind: .channel, ref: chA, label: "", createdAt: now, updatedAt: now.addingTimeInterval(30),
                                    removed: true), language: language.code)
            #expect(await store.sync(language: language.code, now: now.addingTimeInterval(40)))
            #expect(!store.isFollowing(channel(chA), language: language.code))
            // Keyed by language: the other language's list is untouched.
            let other = language.code == "fr" ? "xx" : "fr"
            #expect(store.list(language: other).isEmpty)
            store.reset()
            #expect(store.list(language: language.code).entries.isEmpty)
        }
    }

    @Test func theStorePersistsInItsDefaultsDomain() throws {
        let suite = "okiri.follows.tests.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let a = FollowStore(defaults: defaults, transport: OfflineFollowSyncTransport(), isSignedIn: { false })
        a.follow(channel(chA), language: "xx", now: now)
        let b = FollowStore(defaults: defaults, transport: OfflineFollowSyncTransport(), isSignedIn: { false })
        #expect(b.isFollowing(channel(chA), language: "xx") && !b.isFollowing(channel(chA), language: "fr"))
        b.reset()
        #expect(defaults.data(forKey: FollowStore.defaultsKey) == nil)
    }

    @Test func aLateFollowReplyCannotRestoreAPreviousLearnersFollows() async throws {
        let transport = HeldFollowReply()
        let store = FollowStore(defaults: nil, transport: transport, isSignedIn: { true })
        let oldRequest = Task { await store.sync(language: "fr", now: now) }
        var requests = transport.requests.makeAsyncIterator()
        let received = await requests.next()
        let request = try #require(received)
        #expect(request.language == "fr")

        // Another learner now owns the same personal store and target.
        store.reset()
        let oldEntry = FollowEntry(kind: .topic, ref: String(basketball), label: "Basketball",
                                   createdAt: now, updatedAt: now, removed: false)
        await transport.complete(FollowSyncResponse(v: request.v, language: "fr", entries: [FollowSync.wire(oldEntry)],
                                                   rejected: [], max: nil))
        #expect(await oldRequest.value == false)
        #expect(store.list(language: "fr").isEmpty)
    }

    @Test func theAccountConfirmsAPreciseDeviceClockAndFastRetaps() async throws {
        let account = StubFollowAccount()
        var signedIn = false
        let store = FollowStore(defaults: nil, transport: account, isSignedIn: { signedIn })
        let precise = now.addingTimeInterval(0.123456)
        let frenchTopic = FeedFollowHandle(kind: .topic, ref: String(basketball), label: "Basketball")
        #expect(store.follow(frenchTopic, language: "fr", now: precise) == .followed)
        let firstStamp = try #require(store.list(language: "fr").pendingChanges.first?.updatedAt)
        #expect(firstStamp < precise, "rounds to the account's millisecond clock")
        signedIn = true
        #expect(await store.sync(language: "fr", now: precise))
        #expect(store.list(language: "fr").pendingChanges.isEmpty)

        signedIn = false
        #expect(store.unfollow(frenchTopic, language: "fr", now: precise.addingTimeInterval(0.0001)))
        let tombstoneStamp = try #require(store.list(language: "fr").pendingChanges.first?.updatedAt)
        #expect(store.follow(frenchTopic, language: "fr", now: precise.addingTimeInterval(0.0002)) == .followed)
        let refollowStamp = try #require(store.list(language: "fr").pendingChanges.first?.updatedAt)
        #expect(firstStamp < tombstoneStamp && tombstoneStamp < refollowStamp)
        signedIn = true
        #expect(await store.sync(language: "fr", now: precise.addingTimeInterval(1)))
        #expect(store.list(language: "fr").pendingChanges.isEmpty)
        #expect(account.stored("fr").first?.updatedAt == refollowStamp)
        #expect(account.stored("fr").first?.removed == false)
        #expect(account.stored("xx").isEmpty)
    }

    @Test func theFollowSheetOffersTheLinkedChannelOrTheTopicsForAnotherLanguagesCreator() throws {
        let tree = try tree()
        let handle = channel(chA, "Creator")
        #expect(FollowSheetPlan.plan(for: handle, check: nil, tree: tree) == .follow(handle))
        func check(_ status: String, linked: FollowChannelCheck.Linked? = nil, topics: [Int] = []) -> FollowChannelCheck {
            FollowChannelCheck(channelId: chA, status: status, channelLanguage: "en", linked: linked, topics: topics)
        }
        #expect(FollowSheetPlan.plan(for: handle, check: check("target"), tree: tree) == .follow(handle))
        #expect(FollowSheetPlan.plan(for: handle, check: check("unknown"), tree: tree) == .follow(handle))
        let other = FollowSheetPlan.plan(for: handle, check: check("other_language", linked: .init(channelId: chB, title: "Linked"),
                                                                    topics: [basketball, 999_999]), tree: tree)
        guard case .otherLanguage(let linked, let topics) = other else { Issue.record("expected other-language"); return }
        #expect(linked?.ref == chB && linked?.label == "Linked")
        #expect(topics.map(\.ref) == ["\(basketball)"], "unknown nodes are not offered")
        #expect(other.message(channel: "Creator", languageName: "Synthetic")?.contains("Synthetic channel") == true)
        let none = FollowSheetPlan.plan(for: handle, check: check("other_language", topics: [basketball]), tree: tree)
        #expect(none.message(channel: "Creator", languageName: "Synthetic")?.contains("no Synthetic videos") == true)
        guard case .unavailable(let offered) = FollowSheetPlan.plan(for: handle, check: check("unavailable", topics: [sports]), tree: tree) else {
            Issue.record("expected unavailable"); return
        }
        #expect(offered.map(\.ref) == ["\(sports)"])
        // A check about another channel is ignored.
        let stray = FollowChannelCheck(channelId: chB, status: "unavailable", channelLanguage: nil, linked: nil, topics: [])
        #expect(FollowSheetPlan.plan(for: handle, check: stray, tree: tree) == .follow(handle))
    }

    // MARK: - The composer's follow share

    private func catalogue(followed: [String], others: Int, perCreator: Int) -> [FeedItem] {
        var items: [FeedItem] = []
        let topics: [FeedTopic] = [.sports, .music, .film, .travel, .science, .comedy]
        for (c, ch) in followed.enumerated() {
            for i in 0..<perCreator {
                items.append(video("f\(c)-\(i)", creator: "fc\(c)", channel: ch, topic: topics[(c + i) % topics.count]))
            }
        }
        for c in 0..<others {
            for i in 0..<perCreator {
                let ch = "UC" + String(String(format: "%022d", 1_000 + c).suffix(22))
                items.append(video("o\(c)-\(i)", creator: "oc\(c)", channel: ch, topic: topics[(c + i + 1) % topics.count]))
            }
        }
        return items
    }

    private func compose(_ items: [FeedItem], list: FollowList, language: TargetLanguageConfig, pages: Int = 2) throws -> [FeedItem] {
        let tree = try tree()
        var ranker = FeedRanker(seed: 5)
        var cadence = FeedCadence()
        var feed: [FeedItem] = []
        for _ in 0..<pages {
            let context = FeedRankContext(level: .A2, taste: FeedTaste(), now: now, watchingUnlocked: true, language: language)
            let page = ranker.compose(candidates: items, quickChecks: [], speakPrompts: [], context: context, cadence: cadence,
                                      maxContent: 10, excluding: Set(feed.map(\.id)),
                                      follows: FollowShare(list: list, tree: tree, feed: feed))
            feed += page.items
            cadence = page.cadence
        }
        return feed.filter { $0.kind.isContent }
    }

    @Test func followsHoldTheirShareSpreadAcrossFollows() throws {
        let tree = try tree()
        for language in TargetLanguageConfig.testRuns {
            var list = FollowList()
            list.follow(channel(chA), at: now)
            list.follow(channel(chB), at: now)
            let content = try compose(catalogue(followed: [chA, chB], others: 8, perCreator: 8), list: list, language: language)
            let followed = content.filter { list.follows($0, tree: tree) }
            let share = Double(followed.count) / Double(max(1, content.count))
            #expect(content.count == 20, "\(language.code)")
            #expect(abs(share - Tuning.feedFollowShare) <= 0.05, "\(language.code): share \(share)")
            #expect(Set(followed.compactMap(\.channelId)) == [chA, chB], "\(language.code): spread across both follows")
            // Creator spacing still holds.
            for (i, item) in content.enumerated() {
                let window = content[max(0, i - Tuning.feedCreatorSpacing + 1)..<i]
                #expect(!window.contains { $0.source.creatorKey == item.source.creatorKey }, "\(language.code) at \(i)")
            }
            // Without follows the same pool composes as before (no follow rule).
            #expect(FollowShare(list: FollowList(), tree: tree, feed: []) == nil)
        }
    }

    @Test func aSingleFollowNeverBreaksCreatorSpacing() throws {
        let tree = try tree()
        for language in TargetLanguageConfig.testRuns {
            var list = FollowList()
            list.follow(channel(chA), at: now)
            let content = try compose(catalogue(followed: [chA], others: 8, perCreator: 10), list: list, language: language)
            let positions = content.enumerated().filter { list.follows($0.element, tree: tree) }.map(\.offset)
            #expect(!positions.isEmpty, "\(language.code)")
            for (a, b) in zip(positions, positions.dropFirst()) {
                #expect(b - a >= Tuning.feedCreatorSpacing, "\(language.code): \(positions)")
            }
        }
    }

    @Test func theShareScheduleAndItsCeiling() throws {
        let tree = try tree()
        var list = FollowList()
        list.follow(channel(chA), at: now)
        var share = try #require(FollowShare(list: list, tree: tree, feed: []))
        var schedule: [FollowShare.Want] = []
        for i in 0..<20 {
            schedule.append(share.want)
            let followedCard = share.want == .follow
            share.placed(video("s\(i)", creator: followedCard ? "a" : "o\(i)", channel: followedCard ? chA : nil))
        }
        let follows = schedule.filter { $0 == .follow }.count
        #expect(abs(Double(follows) / 20 - Tuning.feedFollowShare) <= 0.05)
        #expect(share.delivered.map { abs($0 - Tuning.feedFollowShare) <= 0.05 } == true)
        // Nothing else to place: a followed item may fill up to the ceiling, not past it.
        let only = [video("x", creator: "a", channel: chA)]
        let full = try #require(FollowShare(list: list, tree: tree,
                                            feed: (0..<10).map { video("y\($0)", creator: "a", channel: chA) }))
        #expect(full.want == .other && !full.followedMayFill)
        #expect(full.choose(among: only) { $0.first } == nil)
    }

    // MARK: - Through the feed model (French and "xx")

    @Test func followingALinkedCreatorDoesNotTeachTasteForTheOpeningCard() throws {
        let store = EngineFixtures.store()
        let model = FeedModel(store: store, seed: 9)
        model.tasteTree = try tree()
        let opening = video("old-source", creator: "original", channel: chA, nodes: [basketball])
        let linked = channel(chB, "Linked")
        let before = store.feedTaste
        #expect(model.follow(linked, on: opening, now: now) == .followed)
        #expect(model.isFollowing(linked))
        #expect(store.feedTaste == before)
        #expect(model.unfollow(linked, on: opening, now: now.addingTimeInterval(1)))
        #expect(store.feedTaste == before)

        #expect(model.follow(channel(chA), on: opening, now: now) == .followed)
        #expect(store.feedTaste != before, "the opening card's own canonical creator writes local taste")
    }

    @Test func aFollowReachesTheNextAuthorizedPoolRequestForItsTarget() async throws {
        let scratch = ScratchDefaults()
        let spanish = TargetLanguageConfig.synthetic("es", capabilities: Set(LanguageReadiness.feedReadyRequirements))
        let languages = [TargetLanguageConfig.french, spanish]
        let store = AppStore(persistence: scratch.defaults, languageRegistry: languages, allowsSyntheticLanguages: true)
        let tree = try tree()
        let fixture = try #require(FeedContractFixtures.data("feed_v2_response.json"))
        let transport = ScopedFixtureFeedTransport(fixture: fixture)
        let sources = transport.sources(tree: tree, now: now)
        let french = FeedModel(store: store, sources: sources, seed: 9)
        french.tasteTree = tree
        await french.refresh(now: now)
        let baseline = await transport.requests
        let first = try #require(baseline.last)
        #expect(first.language == "fr")
        #expect(first.follows == FeedV2Follows())

        let basketballHandle = FeedFollowHandle(kind: .topic, ref: String(basketball), label: "Basketball")
        let tennisHandle = FeedFollowHandle(kind: .topic, ref: String(tennis), label: "Tennis")
        let classroom = store.feedTasteScope(targetLanguageCode: "fr", context: .school(classID: "class-fixture"))
        #expect(french.follow(tennisHandle, scope: classroom, now: now) == .invalid)
        #expect(french.follow(basketballHandle, scope: french.followScope, now: now) == .followed)
        await french.refresh(now: now)
        let frenchRequests = await transport.requests
        let nextFrench = try #require(frenchRequests.last)
        #expect(frenchRequests.count == baseline.count + 1)
        #expect(nextFrench.language == "fr")
        #expect(nextFrench.follows.topics == [basketball])

        try #require(store.switchTargetLanguage(to: "es", now: now))
        let firstSpanish = FeedModel(store: store, sources: sources, seed: 9)
        firstSpanish.tasteTree = tree
        #expect(firstSpanish.follow(tennisHandle, scope: french.followScope, now: now) == .invalid)
        #expect(french.follow(tennisHandle, now: now) == .invalid, "the old model cannot mutate its parked target")
        await firstSpanish.refresh(now: now)
        let firstSpanishRequests = await transport.requests
        let firstSpanishWire = try #require(firstSpanishRequests.last)
        #expect(firstSpanishRequests.count == frenchRequests.count + 1)
        #expect(firstSpanishWire.language == "es")
        #expect(firstSpanishWire.follows == FeedV2Follows())
        #expect(firstSpanish.follow(tennisHandle, scope: firstSpanish.followScope, now: now) == .followed)

        let restarted = AppStore(persistence: scratch.defaults, languageRegistry: languages, allowsSyntheticLanguages: true)
        let restartedSpanish = FeedModel(store: restarted, sources: sources, seed: 9)
        restartedSpanish.tasteTree = tree
        await restartedSpanish.refresh(now: now)
        let spanishRequests = await transport.requests
        let nextSpanish = try #require(spanishRequests.last)
        #expect(spanishRequests.count == firstSpanishRequests.count + 1)
        #expect(nextSpanish.language == "es")
        #expect(nextSpanish.follows.topics == [tennis])

        try #require(restarted.switchTargetLanguage(to: "fr", now: now))
        let restoredFrench = FeedModel(store: restarted, sources: sources, seed: 9)
        restoredFrench.tasteTree = tree
        await restoredFrench.refresh(now: now)
        let restoredRequests = await transport.requests
        let restored = try #require(restoredRequests.last)
        #expect(restoredRequests.count == spanishRequests.count + 1)
        #expect(restored.language == "fr")
        #expect(restored.follows.topics == [basketball])
    }

    @Test func followingGivesCrOneAndTheFloorAtOnceAndUnfollowTakesThemAway() async throws {
        let tree = try tree()
        for language in TargetLanguageConfig.testRuns {
            let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
            try #require(store.switchTargetLanguage(to: language.code, now: now))
            store.probeContent = EngineFixtures.syntheticProbes
            let a = video("fm-a", creator: "ca", channel: chA, nodes: [tennis])
            let b = video("fm-b", creator: "cb", channel: chB, nodes: [basketball])
            let log = PoolRequestLog()
            let sources = FeedSources(fetch: { request in
                log.append(request.pool)
                var batch = FeedSourceBatch()
                batch.items = request.page == 0 ? [a, b] : []
                return batch
            }, transcript: { _ in .noCaptions })
            let model = FeedModel(store: store, language: language, sources: sources, seed: 9)
            model.tasteTree = tree
            await model.load(now: now)
            let handles = model.followHandles(for: a)
            #expect(handles.first == FeedFollowHandle(kind: .channel, ref: chA, label: "ca"), "\(language.code)")
            #expect(model.follow(handles[0], on: a, now: now) == .followed)
            #expect(model.follow(FeedFollowHandle(kind: .topic, ref: "\(basketball)", label: "Basketball"), now: now) == .followed)
            let snap = model.tasteSnapshot(now: now)
            #expect(snap.score(model.tasteFeatures(for: a)).creator == 1 && snap.score(model.tasteFeatures(for: a)).followedCreator)
            #expect(snap.score(model.tasteFeatures(for: b)).followedTopic && snap.score(model.tasteFeatures(for: b)).longTerm >= Tuning.tasteFollowTopicFloor - 1e-9)
            // Keyed by the feed's language; the other language follows nothing.
            #expect(store.follows.list(language: language.code).activeCount == 2)
            let other = language.code == "fr" ? "xx" : "fr"
            #expect(store.follows.list(language: other).isEmpty)
            // Every pool request carries the follows.
            await model.refresh(now: now.addingTimeInterval(5))
            if Tuning.feedPoolEnabled {
                let last = try #require(log.requests.last ?? nil)
                #expect(last.follows.channels == [chA] && last.follows.topics == [basketball], "\(language.code)")
            }
            // Unfollow removes Cr = 1 and the floor at once.
            #expect(model.unfollow(handles[0], on: a, now: now.addingTimeInterval(6)))
            #expect(model.unfollow(FeedFollowHandle(kind: .topic, ref: "\(basketball)", label: ""), now: now.addingTimeInterval(6)))
            let after = model.tasteSnapshot(now: now.addingTimeInterval(7))
            #expect(!after.score(model.tasteFeatures(for: a)).followedCreator && after.score(model.tasteFeatures(for: a)).creator < 1)
            #expect(!after.score(model.tasteFeatures(for: b)).followedTopic)
        }
    }

    @Test func notInterestedOnAFollowedCreatorAsksUnfollowFirst() async throws {
        let tree = try tree()
        for language in TargetLanguageConfig.testRuns {
            let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
            try #require(store.switchTargetLanguage(to: language.code, now: now))
            store.probeContent = EngineFixtures.syntheticProbes
            let a = video("ni-a", creator: "ca", channel: chA, nodes: [tennis])
            let sources = FeedSources(fetch: { request in
                var batch = FeedSourceBatch()
                batch.items = request.page == 0 ? [a] : []
                return batch
            }, transcript: { _ in .noCaptions })
            let model = FeedModel(store: store, language: language, sources: sources, seed: 2)
            model.tasteTree = tree
            await model.load(now: now)
            model.follow(channel(chA, "ca"), on: a, now: now)
            model.notInterested(a, now: now)
            #expect(model.unfollowAsk?.handle.ref == chA, "\(language.code)")
            #expect(store.feedTaste.allows(a), "nothing is turned down before the answer")
            model.answerUnfollowAsk(unfollow: false, now: now)
            #expect(model.unfollowAsk == nil && model.isFollowing(channel(chA)))
            model.notInterested(a, now: now)
            model.answerUnfollowAsk(unfollow: true, now: now.addingTimeInterval(1))
            #expect(!model.isFollowing(channel(chA)) && !store.feedTaste.allows(a), "\(language.code)")
        }
    }
}

private actor HeldFollowReply: FollowSyncTransport {
    nonisolated let requests: AsyncStream<FollowSyncRequest>
    private let newRequest: AsyncStream<FollowSyncRequest>.Continuation
    private var reply: CheckedContinuation<FollowSyncResponse?, Never>?

    init() {
        (requests, newRequest) = AsyncStream.makeStream(of: FollowSyncRequest.self)
    }

    func sync(_ request: FollowSyncRequest) async -> FollowSyncResponse? {
        await withCheckedContinuation {
            reply = $0
            newRequest.yield(request)
        }
    }

    func complete(_ response: FollowSyncResponse) {
        reply?.resume(returning: response)
        reply = nil
        newRequest.finish()
    }

    func check(_ request: FollowCheckRequest) async -> FollowCheckResponse? { nil }
}

/// The account side of the `follows` function, in memory (the server's merge rule).
final class StubFollowAccount: FollowSyncTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var lists: [String: [String: FollowEntry]] = [:]
    private(set) var calls = 0

    func stored(_ code: String) -> [FollowEntry] {
        lock.lock(); defer { lock.unlock() }
        return Array((lists[code] ?? [:]).values)
    }

    func put(_ e: FollowEntry, language code: String) {
        lock.lock(); defer { lock.unlock() }
        lists[code, default: [:]][e.key] = e
    }

    func sync(_ request: FollowSyncRequest) async -> FollowSyncResponse? {
        locked {
            calls += 1
            var list = lists[request.language] ?? [:]
            for e in FollowSync.entries(request.entries) {
                if let held = list[e.key], !e.wins(over: held) { continue }
                list[e.key] = e
            }
            lists[request.language] = list
            return FollowSyncResponse(v: request.v, language: request.language,
                                      entries: list.values.sorted { $0.key < $1.key }.map(FollowSync.wire), rejected: [], max: 200)
        }
    }

    func check(_ request: FollowCheckRequest) async -> FollowCheckResponse? { nil }

    private func locked<T>(_ body: () -> T) -> T {
        lock.lock(); defer { lock.unlock() }
        return body()
    }
}
