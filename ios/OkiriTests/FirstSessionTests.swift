//
//  FirstSessionTests.swift
//  OkiriTests
//
//  FE-15: the first session (build plan §2.8), the graded review of pack words (wave 3
//  follow-up), and the context signals (wave 4). Ids, node ids and placeholder tokens
//  only; French and the synthetic language "xx".
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FirstSessionTests {
    /// Candidates the server tagged as the starter set (the script orders only those).
    private func candidates(_ language: TargetLanguageConfig, count: Int = 120) -> [FeedItem] {
        ComposerFixtures.candidates(SimWorld.catalogue(for: language), count: count, seed: 3, band: .A1).map {
            var item = $0
            item.starterBand = .A1
            return item
        }
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theScriptIsDeterministicOpensBroadAndNeverRepeatsADomain(_ language: TargetLanguageConfig) {
        let pool = candidates(language)
        let a = FirstSession.scriptOrder(pool, tree: SimTasteTree.tree)
        let b = FirstSession.scriptOrder(pool.reversed(), tree: SimTasteTree.tree)
        #expect(a == b, "same order for the same candidates")
        let ordered = pool.filter { a[$0.id] != nil }.sorted { a[$0.id]! < a[$1.id]! }
        let openers = ordered.prefix(Tuning.firstSessionOpeners)
        #expect(openers.allSatisfy { FirstSession.isOpener($0, tree: SimTasteTree.tree) }, "broad-appeal openers first")
        let domains = ordered.map { FirstSession.domainKey($0, tree: SimTasteTree.tree) }
        let repeats = zip(domains, domains.dropFirst()).filter { $0 == $1 }.count
        // Only once every other domain has run out may one domain follow itself.
        #expect(repeats <= max(0, ordered.count - Set(domains).count * 6), "never two from one domain in a row while others remain")
        #expect(Set(domains.prefix(12)).count >= 8, "the first dozen cards span the domains")
    }

    @Test func theBandMovesUpAtMostOnceASession() {
        var state = FirstSessionState(band: .beginner)
        var moves = 0
        for _ in 0..<12 {
            let moved = state.contentLeft(completed: true, wordTaps: 0)
            if moved { moves += 1 }
        }
        #expect(moves == 1 && state.band == .a2 && state.movedUp)
        var struggling = FirstSessionState(band: .beginner)
        struggling.contentLeft(completed: true, wordTaps: 0)
        struggling.contentLeft(completed: true, wordTaps: 0)
        struggling.struggled()
        struggling.contentLeft(completed: true, wordTaps: 0)
        #expect(struggling.band == .beginner, "a word looked up restarts the count")
        var top = FirstSessionState(band: .b1Plus)
        for _ in 0..<5 { top.contentLeft(completed: true, wordTaps: 0) }
        #expect(top.band == .b1Plus, "nothing above the top band")
        var pack = FirstSessionState(band: .beginner)
        pack.contentLeft(completed: true, wordTaps: 0)
        pack.contentLeft(completed: true, wordTaps: 0)
        let aced = pack.packScored(correct: 3, total: 3)
        #expect(aced, "an aced first pack is the third signal")
        let again = pack.packScored(correct: 3, total: 3)
        #expect(!again, "only the first pack counts")
    }

    @Test func banditPriorsComeFromTheCandidatesPriors() {
        var items = candidates(.french, count: 60)
        for i in items.indices {
            items[i].priors = FeedItemPriors(complete: items[i].topic == .music ? 0.8 : 0.3, like: 0.1, save: 0.05,
                                             share: 0.02, fastSkip: 0.3, notInterested: 0.01, n: 40)
        }
        let priors = FirstSession.banditPriors(items, tree: SimTasteTree.tree)
        let music = SimTasteTree.domainId(SimTopicTree.domain(of: .music)!)
        if let p = priors[music] { #expect(abs(p - 0.8) < 1e-9) }
        #expect(priors.values.allSatisfy { $0 >= 0 && $0 <= 1 })
        #expect(FirstSession.banditPriors(items, tree: .empty).isEmpty, "no tree: the flat prior")
        let snapshot = TasteSnapshot(taste: FeedTaste(), context: TasteReadContext(), tree: SimTasteTree.tree, now: EngineFixtures.now)
        var context = TasteReadContext()
        context.domainPriors = [music: 0.9]
        let primed = TasteSnapshot(taste: FeedTaste(), context: context, tree: SimTasteTree.tree, now: EngineFixtures.now)
        #expect(primed.posterior(music).alpha > snapshot.posterior(music).alpha, "a popular domain starts ahead")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theFirstSessionAsksTheStarterSetAndHoldsLearningBack(_ language: TargetLanguageConfig) async throws {
        let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        store.probeContent = EngineFixtures.syntheticProbes
        try #require(store.switchTargetLanguage(to: language.code, now: EngineFixtures.now))
        let source = SimCandidateSource(catalogue: SimWorld.catalogue(for: language), mode: .v2Quotas, dayZero: EngineFixtures.now)
        source.setContext(SimRequestContext(day: 1, level: store.learnerLevel))
        let model = FeedModel(store: store, language: language, sources: source.feedSources, seed: 5)
        model.tasteTree = SimTasteTree.tree
        await model.load(now: EngineFixtures.now)
        #expect(model.firstSession != nil, "nothing seen yet: the first session")
        let content = model.items.filter { $0.kind.isContent }
        #expect(!content.isEmpty)
        // Wave 5 (first open): the first page is the first-open mix — the starter set with the broader
        // sources — and the composer interleaves them from the first card (a starter-only script was
        // measured worse in FE-1: G9 failed and G17b fell; docs/first-open.md).
        let band = FirstSessionBand(level: store.learnerLevel).level
        #expect(source.starterSet(level: band).contains { source.origin(of: $0.feedId) == .starter },
                "the first request asked the starter set and got it")
        let firstLearning = model.items.firstIndex { FeedFlow.isLearning($0) }
        if let firstLearning {
            let before = model.items[..<firstLearning].filter { $0.kind.isContent }.count
            #expect(before >= Tuning.firstSessionPackAfterCard, "no learning card before content card \(Tuning.firstSessionPackAfterCard)")
        }
        // A second feed for the same learner is no longer a first session.
        model.cardDidAppear(content[0], now: EngineFixtures.now)
        let again = FeedModel(store: store, language: language, sources: source.feedSources, seed: 6)
        await again.load(now: EngineFixtures.now.addingTimeInterval(60))
        #expect(again.firstSession == nil)
    }

    @Test func aLostRaceShowsOkirisCardsFirstThenTheStarterSet() async throws {
        let store = EngineFixtures.store()
        let slow = FeedSources(fetch: { _ in
            try? await Task.sleep(nanoseconds: 300_000_000)
            var batch = FeedSourceBatch()
            batch.items = (0..<12).map { i in
                FeedItem(id: "news:slow-\(i)", kind: .news, topic: .news, level: .A1, title: "t",
                         source: FeedSource(creator: "o\(i)", platform: .news, url: nil))
            }
            return batch
        }, transcript: { _ in .noCaptions })
        let model = FeedModel(store: store, language: .french, sources: slow, seed: 1)
        model.firstCardBudgetMs = 20
        await model.load(now: EngineFixtures.now)
        #expect(model.firstSessionRaceLost)
        #expect(model.items.first?.kind == .today, "Okiri's own card first")
        #expect(model.items.contains { $0.kind.isContent }, "the starter set follows")
        let quick = FeedSources(fetch: { _ in
            var batch = FeedSourceBatch()
            batch.items = (0..<12).map { i in
                FeedItem(id: "news:quick-\(i)", kind: .news, topic: .news, level: .A1, title: "t",
                         source: FeedSource(creator: "o\(i)", platform: .news, url: nil))
            }
            return batch
        }, transcript: { _ in .noCaptions })
        let fast = FeedModel(store: EngineFixtures.store(), language: .french, sources: quick, seed: 1)
        fast.firstCardBudgetMs = 5_000
        await fast.load(now: EngineFixtures.now)
        #expect(!fast.firstSessionRaceLost)
    }
}

// MARK: - The graded review of pack words

@MainActor
struct PackReviewTests {
    private func checks(_ n: Int, recall: Set<Int> = []) -> [FeedItem] {
        (0..<n).map { i in
            let gap = "lib-sim-w\(i)"
            var item: FeedItem
            if recall.contains(i) {
                let prompt = FeedTypedPrompt(gapId: gap, conceptId: nil, kind: .translation, prompt: "sim-prompt",
                                             statement: "m-\(i)", hint: nil, answer: "tok-\(i)", explanation: nil)
                item = FeedItem(id: "check:\(gap)\(MicroPackFlow.recallCheckSuffix)", kind: .quickCheck, topic: .learning, level: .A1,
                                title: "m-\(i)", source: FeedSource(creator: "Okiri", platform: .okiri, url: nil),
                                quickCheck: FeedQuickCheck(gapId: gap, french: "", options: [], correctIndex: -1, conceptId: nil, recall: prompt))
            } else {
                item = FeedItem(id: "check:\(gap)\(MicroPackFlow.recognitionCheckSuffix)", kind: .quickCheck, topic: .learning, level: .A1,
                                title: "tok-\(i)", source: FeedSource(creator: "Okiri", platform: .okiri, url: nil),
                                quickCheck: FeedQuickCheck(gapId: gap, french: "tok-\(i)", options: ["m-\(i)", "m-x", "m-y"], correctIndex: 0))
            }
            item.lex = FeedLexProfile(lemmaIds: [100 + i], counts: [1], bands: [1], forms: ["tok-\(i)": 100 + i], wps: nil, sps: nil)
            return item
        }
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func wordsDueAreGroupedIntoGradedReviewCards(_ language: TargetLanguageConfig) throws {
        let split = PackReview.split(checks(12, recall: [1, 4, 7]), day: 3, language: language)
        // 12 words: 5 + 5 + 2 (a remainder of at least `packReviewMinWords` is a card of its own).
        #expect(split.cards.count == 3 && split.singles.isEmpty)
        let card = try #require(split.cards.first)
        #expect(PackReview.isReviewCard(card) && card.kind == .microLesson)
        let lesson = try #require(card.microLesson)
        #expect(lesson.items.count == Tuning.packReviewWordsPerCard)
        let firstTyped = lesson.items.firstIndex { $0.isTyped } ?? lesson.items.count
        #expect(lesson.items[firstTyped...].allSatisfy { $0.isTyped }, "recognition first, then recall")
        #expect(card.lex?.lemmaIds.count == Tuning.packReviewWordsPerCard)
        let candidate = try #require(LearningCardCandidate.from(card))
        #expect(candidate.kind == .reviewStack && candidate.evidenceKinds.contains(.recognition))
        #expect(PackReview.split(checks(1), day: 3, language: language).cards.isEmpty, "one word stays a single check")
    }
}

// MARK: - Context signals

@MainActor
struct FeedContextTests {
    private let key = FeedContextKey(daypart: .evening, weekend: false, place: .home)
    private let work = FeedContextKey(daypart: .morning, weekend: false, place: .work)

    @Test func theMemoryLearnsWhatThisLearnerDoesInAContext() {
        var memory = FeedContextMemory()
        for _ in 0..<20 {
            memory.learningCard(answered: true, in: key)
            memory.learningCard(answered: false, in: work)
            memory.contentCard(kind: .clip, completed: false, in: work)
            memory.contentCard(kind: .short, completed: true, in: work)
            memory.contentCard(kind: .clip, completed: true, in: key)
            memory.contentCard(kind: .short, completed: false, in: key)   // a kind seen in one context only tilts nothing
        }
        let home = FeedContextTilt.make(memory: memory, key: key, connectivity: .unmetered, sessionMinutes: 2)
        let office = FeedContextTilt.make(memory: memory, key: work, connectivity: .unmetered, sessionMinutes: 2)
        #expect(home.learningShare > 1 && office.learningShare < 1, "learning tilts to where it gets done")
        #expect(home.learningShare <= 1 + Tuning.feedContextLearningTiltMax && office.learningShare >= 1 - Tuning.feedContextLearningTiltMax)
        #expect((office.kindBias[.clip] ?? 0) < 0 && (office.kindBias[.short] ?? 0) > 0, "Shorts at work")
        let fresh = FeedContextTilt.make(memory: FeedContextMemory(), key: key, connectivity: .unknown, sessionMinutes: 0)
        #expect(fresh == .neutral, "no history: no tilt")
    }

    /// A learner who has only ever used the feed in one context has no "here" to compare
    /// with "overall": whatever they answer and finish, the moment tilts nothing. (The
    /// overall rate used to be smoothed toward one half and the bucket was not, so a
    /// learner who answered most learning cards got 5–10 % more of them everywhere.)
    @Test func oneContextIsNoEvidenceAboutTheMoment() {
        for answered in [1, 4, 9, 10] {
            var memory = FeedContextMemory()
            for i in 0..<10 {
                memory.learningCard(answered: i < answered, in: key)
                memory.contentCard(kind: .clip, completed: i < answered, in: key)
                memory.contentCard(kind: .short, completed: i >= answered, in: key)
            }
            let tilt = FeedContextTilt.make(memory: memory, key: key, connectivity: .unmetered, sessionMinutes: 2)
            #expect(abs(tilt.learningShare - 1) < 1e-9, "answered \(answered) of 10: \(tilt.learningShare)")
            #expect(tilt.kindBias.values.allSatisfy { abs($0) < 1e-9 }, "answered \(answered) of 10: \(tilt.kindBias)")
            // A context never seen before reads the learner's overall habits: no tilt either.
            let elsewhere = FeedContextTilt.make(memory: memory, key: work, connectivity: .unmetered, sessionMinutes: 2)
            #expect(abs(elsewhere.learningShare - 1) < 1e-9 && elsewhere.kindBias.isEmpty)
        }
    }

    @Test func fixedRulesForTheConnectionTheSittingAndAMovingVehicle() {
        let memory = FeedContextMemory()
        let constrained = FeedContextTilt.make(memory: memory, key: key, connectivity: .constrained, sessionMinutes: 1)
        #expect((constrained.kindBias[.clip] ?? 0) <= Tuning.feedContextConstrainedClipBias + 1e-9)
        let long = FeedContextTilt.make(memory: memory, key: key, connectivity: .unmetered, sessionMinutes: 40)
        let mix = FeedFlow.sessionMix(level: .A2)
        #expect(long.comfort && long.apply(to: mix).stretch < mix.stretch, "a long sitting leans to comfort")
        var car = key
        car.motion = .vehicle
        let driving = FeedContextTilt.make(memory: memory, key: car, connectivity: .metered, sessionMinutes: 1)
        #expect(driving.handsFreeOnly && driving.apply(to: mix).learning == 0, "no learning card in a moving vehicle")
        #expect((driving.kindBias[.news] ?? 0) < -1_000, "no reading in a moving vehicle")
        #expect(FeedContextKey(date: EngineFixtures.now, calendar: Calendar(identifier: .gregorian)).id.contains("|"))
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theMemoryIsPerLanguageAndResets(_ language: TargetLanguageConfig) throws {
        let defaults = try #require(UserDefaults(suiteName: "fe-context-\(language.code)-\(UUID().uuidString)"))
        var memory = FeedContextMemory()
        memory.learningCard(answered: true, in: key)
        memory.save(language: language.code, defaults: defaults)
        #expect(FeedContextMemory.load(language: language.code, defaults: defaults) == memory)
        #expect(FeedContextMemory.load(language: language.code == "fr" ? "xx" : "fr", defaults: defaults) == FeedContextMemory(),
                "another language reads nothing")
        FeedContextMemory.reset(language: language.code, defaults: defaults)
        #expect(FeedContextMemory.load(language: language.code, defaults: defaults) == FeedContextMemory())
    }

    /// A starter set the owner has not curated yet answers an empty page: the client asks once
    /// more as an ordinary request, so a learner's very first page never rests the pool (which
    /// would send the whole first session down the fallback path).
    @Test(arguments: TargetLanguageConfig.testRuns)
    func anUncuratedStarterSetAsksAgainWithoutRestingThePool(_ language: TargetLanguageConfig) async throws {
        let full = try FeedContractFixtures.decode(FeedV2Response.self,
                                                   language.code == "xx" ? "feed_v2_response_xx.json" : "feed_v2_response.json")
        let empty = try JSONDecoder().decode(FeedV2Response.self, from: Data("""
        {"v":2,"requestId":"\(full.requestId)","language":"\(language.code)","level":"A2","seed":1,
         "rankerConfigVersion":1,"lexiconVersion":null,"countsBySource":{},"items":[],"packs":[]}
        """.utf8))
        var inputs = PoolFeedInputs(requestId: full.requestId, language: language, nativeLanguageCode: "en",
                                    level: .A1, taste: FeedTaste(), learningLemmaIds: [], exclude: [],
                                    entitlement: .guest, countryCode: nil, seed: 7)
        inputs.starter = true
        var request = FeedSourceRequest(language: language, page: 0)
        request.pool = PoolFeedRequests.request(inputs)
        let transport = StubPoolTransport([.response(empty), .response(full)])
        let circuit = PoolFeedCircuit(retryAfter: 300)
        let fetch = PoolFeedService.poolFirst(
            transport: transport, circuit: circuit, tree: try FeedTopicTreeTests.shippedTree(), enabled: true,
            directFallback: false, direct: { _ in FeedSourceBatch() }, curated: { _ in FeedSourceBatch() })
        let batch = await fetch(request)
        #expect(batch.poolFailure == nil && !batch.items.isEmpty, "the ordinary request's page is served")
        #expect(transport.requests.map(\.starter) == [true, false], "one starter ask, then one ordinary ask")
        #expect(circuit.allows(Date(), scope: PoolFeedScope(languageCode: language.code)), "the pool is not rested")
        // A curated starter set answers at once: no second ask.
        let curated = StubPoolTransport([.response(full)])
        let again = PoolFeedService.poolFirst(
            transport: curated, circuit: PoolFeedCircuit(retryAfter: 300), tree: try FeedTopicTreeTests.shippedTree(), enabled: true,
            directFallback: false, direct: { _ in FeedSourceBatch() }, curated: { _ in FeedSourceBatch() })
        _ = await again(request)
        #expect(curated.requests.map(\.starter) == [true])
    }

    /// "Fit the feed to the moment" is on until the learner turns it off, and stays off.
    @Test func theContextSwitchIsOnByDefaultAndRemembered() throws {
        let defaults = try #require(UserDefaults(suiteName: "FirstSessionTests.contextSwitch"))
        defaults.removePersistentDomain(forName: "FirstSessionTests.contextSwitch")
        #expect(FeedContextPreference.isEnabled(defaults: defaults))
        FeedContextPreference.setEnabled(false, defaults: defaults)
        #expect(!FeedContextPreference.isEnabled(defaults: defaults))
        FeedContextPreference.setEnabled(true, defaults: defaults)
        #expect(FeedContextPreference.isEnabled(defaults: defaults))
        defaults.removePersistentDomain(forName: "FirstSessionTests.contextSwitch")
    }
}
