//
//  FeedDecisionLogTests.swift
//  OkiriTests
//
//  Engine v3, decision logging, device half (docs/engine-v3-design.md §6):
//   • the slot's draw: an ordinary slot is a draw among its best candidates with a known
//     probability, and an exploration slot goes to the highest posterior draw;
//   • the contract (§6.5): in a scripted feed session every `feed_card_view` has a
//     `feed_decision` with every required field, the events validate against
//     events_v2.json, the chosen card's probability plus its alternatives' never sums
//     above 1, and every later event about a card carries its decision's id;
//   • privacy: no title, creator name, search text or word travels in a decision;
//   • Okiri Kids: a build that names itself Kids records none of it.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("Feed decision log (engine v3)")
struct FeedDecisionLogTests {
    private let t0 = EngineFixtures.now

    // MARK: The slot's draw

    @Test("The draw's probabilities: the best card wins about nine times in ten, and none is negligible")
    func drawProbabilities() {
        // A page's usual gaps between the best five values.
        let p = FeedComposer.drawProbabilities(values: [1.40, 1.22, 1.15, 1.08, 1.01])
        #expect(abs(p.reduce(0, +) - 1) < 1e-12)
        #expect(p[0] > 0.8 && p[0] < 0.97)
        #expect(zip(p, p.dropFirst()).allSatisfy { $0 >= $1 }, "a better card is never less likely")
        #expect(p.allSatisfy { $0 >= 0.0099 }, "the uniform share keeps every probability loggable")
        // Equal values are equally likely; one candidate is certain.
        let tied = FeedComposer.drawProbabilities(values: [1, 1, 1, 1])
        #expect(tied.allSatisfy { abs($0 - 0.25) < 1e-12 })
        #expect(FeedComposer.drawProbabilities(values: [0.3]) == [1])
        #expect(FeedComposer.drawProbabilities(values: []).isEmpty)
        // The roll lands on each candidate in proportion.
        #expect(FeedComposer.drawIndex(p, roll: 0) == 0)
        #expect(FeedComposer.drawIndex(p, roll: 0.999_999) == 4)
        var counts = [Int](repeating: 0, count: 5)
        var rng = SeededGenerator(seed: 5)
        for _ in 0..<20_000 { counts[FeedComposer.drawIndex(p, roll: rng.uniform())] += 1 }
        for (count, expected) in zip(counts, p) { #expect(abs(Double(count) / 20_000 - expected) < 0.01) }
    }

    private func candidate(_ id: String, value: Double, creator: String? = nil, explorable: Bool = false,
                           domain: String = "d:1", seen: Double = 0, draw: Double? = nil) -> FeedComposerCandidate {
        let videoId = String((id + "___________").prefix(11))
        let item = FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(id)",
                            source: FeedSource(creator: creator ?? "c-\(id)", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: videoId, durationSeconds: 40, isShort: true, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        var facts = FeedComposerFacts(nodeKey: "", domainKey: domain)
        facts.explorable = explorable
        facts.exploreSeen = seen
        facts.exploreDraw = draw
        facts.creatorKey = item.source.creatorKey
        return FeedComposerCandidate(item: item, score: FeedScore(total: value, reason: .fresh), facts: facts)
    }

    @Test("An ordinary slot is a draw among the best five, with its probability and its alternatives")
    func ordinarySlotIsADraw() {
        let candidates = (0..<8).map { candidate("o\($0)", value: 2.0 - 0.05 * Double($0)) }
        let state = FeedCadence(), context = FeedComposerContext()
        // No roll: best first, a certain choice (the callers that have no draw).
        let plain = FeedComposer.nextChoice(in: candidates, state: state, wanted: nil, context: context)
        #expect(plain?.index == 0 && plain?.propensity == 1 && plain?.alternatives.isEmpty == true)
        // A roll: the draw over the top five.
        let expected = FeedComposer.drawProbabilities(values: candidates.prefix(5).map { $0.score.total })
        var picks = [Int: Int]()
        var rng = SeededGenerator(seed: 9)
        for _ in 0..<4_000 {
            let choice = FeedComposer.nextChoice(in: candidates, state: state, wanted: nil, context: context, roll: rng.uniform())!
            picks[choice.index, default: 0] += 1
            #expect(choice.index < 5, "never beyond the best five")
            #expect(abs(choice.propensity - expected[choice.index]) < 1e-12)
            #expect(choice.eligible == 8)
            #expect(choice.alternatives.count == 4 && !choice.alternatives.contains { $0.index == choice.index })
            #expect(abs(choice.propensity + choice.alternatives.map(\.propensity).reduce(0, +) - 1) < 1e-9)
            #expect(choice.slotPropensity == nil, "not an exploration slot")
        }
        #expect(abs(Double(picks[0] ?? 0) / 4_000 - expected[0]) < 0.03, "each card is taken as often as its probability says")
        #expect((picks[0] ?? 0) > (picks[1] ?? 0), "and the best most often")
        #expect((picks[4] ?? 0) > 0, "the fifth card is shown sometimes")
        // A clearly worse card never enters the draw, however few good ones are left.
        let thin = [candidate("good", value: 2.0), candidate("near", value: 1.9),
                    candidate("poor1", value: 1.2), candidate("poor2", value: 1.1), candidate("poor3", value: 1.0)]
        for step in 0..<200 {
            let choice = FeedComposer.nextChoice(in: thin, state: state, wanted: nil, context: context, roll: Double(step) / 200)!
            #expect(choice.index <= 1)
            #expect(choice.alternatives.count == 1 && choice.eligible == 5)
        }
        // The first session's script is not a draw.
        let scripted = FeedComposer.nextChoice(in: candidates, state: state, wanted: nil, context: context, scripted: true, roll: 0.99)
        #expect(scripted?.index == 0 && scripted?.propensity == 1)
    }

    @Test("An exploration slot goes to the domain whose posterior draw is highest, not the one seen least")
    func explorationByPosterior() {
        var state = FeedCadence()
        state.contentCards = 10   // past the early cards, and the share is behind
        let context = FeedComposerContext()
        #expect(FeedComposer.isExplorationSlot(state, context: context))
        let candidates = [
            candidate("best", value: 3.0),                                                       // not explorable
            candidate("least", value: 1.0, explorable: true, domain: "d:2", seen: 0, draw: 0.2),  // seen least, poor record
            candidate("good", value: 0.9, explorable: true, domain: "d:3", seen: 4, draw: 0.8),   // promising record
            candidate("mid", value: 0.8, explorable: true, domain: "d:4", seen: 2, draw: 0.5),
        ]
        let choice = FeedComposer.nextChoice(in: candidates, state: state, wanted: nil, context: context, exploration: true, roll: 0.1)
        #expect(choice?.index == 2, "the highest draw")
        #expect(choice?.slotPropensity != nil)
        #expect(choice?.eligible == 3)
        #expect(choice.map { Set($0.exploreDomains) } == ["d:2", "d:3", "d:4"])
        // Without draws (no taste snapshot) the least-seen rule still decides.
        let undrawn = candidates.map { c -> FeedComposerCandidate in var c = c; c.facts.exploreDraw = nil; return c }
        #expect(FeedComposer.nextChoice(in: undrawn, state: state, wanted: nil, context: context, exploration: true)?.index == 1)
        // The logged probability of the domain: its share of joint draws, smoothed.
        var turn = 0
        let half = FeedComposer.explorePropensity(of: "d:3", among: ["d:2", "d:3"]) {
            turn += 1
            return turn % 2 == 0 ? ["d:2": 0.1, "d:3": 0.9] : ["d:2": 0.9, "d:3": 0.1]
        }
        #expect(abs(half - 0.5) < 0.02)
        #expect(FeedComposer.explorePropensity(of: "d:3", among: ["d:3"]) { [:] } == 1)
        let never = FeedComposer.explorePropensity(of: "d:3", among: ["d:2", "d:3"]) { ["d:2": 0.9, "d:3": 0.1] }
        #expect(never > 0 && never < 0.05, "never zero")
    }

    // MARK: The record's pieces

    @Test("Alternatives are listed on about a fifth of decisions, the same answer for the same decision")
    func alternativesSample() {
        let ids = (0..<5_000).map { String(format: "00000000-0000-4000-8000-%012d", $0) }
        let share = Double(ids.filter { FeedDecisionLog.sendsAlternatives(decisionId: $0) }.count) / Double(ids.count)
        #expect(abs(share - Tuning.decisionLogAlternativesShare) < 0.03)
        #expect(FeedDecisionLog.sendsAlternatives(decisionId: ids[7]) == FeedDecisionLog.sendsAlternatives(decisionId: ids[7]))
    }

    @Test("The lexical profile travels as eight band shares, never as words")
    func bandShares() {
        let lex = FeedLexProfile(lemmaIds: [11, 12, 13, 14], counts: [6, 3, 2, 1], bands: [1, 1, 2, 8],
                                 forms: ["le": 11], wps: 2.345, sps: nil)
        let shares = FeedDecisionLog.bandShares(lex)
        #expect(shares?.count == 8)
        #expect(shares?[0] == 0.75 && shares?[1] == 0.1666 && shares?[7] == 0.0833)
        #expect((shares?.reduce(0, +) ?? 2) <= 1)
        #expect(FeedDecisionLog.bandShares(nil) == nil)
        #expect(FeedDecisionLog.creatorToken("le monde") == FeedDecisionLog.creatorToken("le monde"))
        #expect(FeedDecisionLog.creatorToken("le monde") != FeedDecisionLog.creatorToken("le figaro"))
        #expect(FeedDecisionLog.creatorToken("le monde")?.contains("monde") == false)
    }

    @Test("A sampled decision lists the draw's alternatives; their probabilities and the chosen card's stay within 1")
    func recordListsAlternatives() throws {
        let item = candidate("chosen", value: 1).item
        let context = FeedRankContext(level: .A2, taste: FeedTaste(), now: t0, watchingUnlocked: true, language: .french)
        let value = try #require(FeedRanker.baseScore(item, context: context).value)
        var decision = FeedSlotDecision(value: value)
        decision.propensity = 0.7
        decision.candidates = 9
        decision.alternatives = [
            .init(itemId: "yt:alt-1", value: 1.31, propensity: 0.2), .init(itemId: "yt:alt-2", value: 1.2, propensity: 0.06),
            .init(itemId: item.id, value: 9, propensity: 0.5),        // never the chosen card itself
            .init(itemId: "yt:alt-3", value: 1.1, propensity: 0.9),   // would take the sum above 1: left out
            .init(itemId: "yt:alt-4", value: 1.0, propensity: 0.04),
        ]
        let sampled = try #require((0..<200).map { String(format: "00000000-0000-4000-8000-%012d", $0) }
            .first { FeedDecisionLog.sendsAlternatives(decisionId: $0) })
        let unsampled = try #require((0..<200).map { String(format: "00000000-0000-4000-8000-%012d", $0) }
            .first { !FeedDecisionLog.sendsAlternatives(decisionId: $0) })
        func record(_ id: String) -> TelemetryRecord {
            FeedDecisionLog.record(decisionId: id, item: item, position: 4, sessionCardIndex: 4, requestId: nil,
                                   decision: decision, topics: [(node: 12, weight: 0.7), (node: 7, weight: 0.3)], lex: nil,
                                   policy: .init(build: "1.0 (1)", rankerConfigVersion: 0),
                                   learner: .init(band: .A2, tolerance: 0, flowSuccess: nil, tasteImpressions: 0), now: t0)
        }
        let listed = record(sampled).properties
        #expect(listed["alternativesSampled"] == .bool(true))
        #expect(listed["altItemIds"] == .strings(["yt:alt-1", "yt:alt-2", "yt:alt-4"]))
        #expect(listed["altPropensities"] == .doubles([0.2, 0.06, 0.04]))
        #expect(listed["altValues"] == .doubles([1.31, 1.2, 1.0]))
        #expect(listed["propensity"] == .double(0.7) && listed["candidates"] == .int(9))
        #expect(listed["topicNodes"] == .ints([12, 7]) && listed["topicWeights"] == .doubles([0.7, 0.3]))
        let plain = record(unsampled).properties
        #expect(plain["alternativesSampled"] == nil && plain["altItemIds"] == nil && plain["altPropensities"] == nil)
        #expect(plain["pred"] != nil && plain["terms"] != nil && plain["item"] != nil)
    }

    // MARK: A scripted session against the contract

    private func sources() -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard request.page < 3 else { return batch }
                batch.items = (0..<Tuning.feedPageSize).map { i in
                    let id = "dl\(request.page)x\(i)"
                    if i % 4 == 3 {
                        return FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A1, title: "SECRET-TITLE \(id)",
                                        source: FeedSource(creator: "Outlet Name \(i % 3)", platform: .news, url: nil))
                    }
                    let videoId = String((id + "___________").prefix(11))
                    var item = FeedItem(id: "yt:\(videoId)", kind: .short, topic: i % 2 == 0 ? .music : .sports, level: .A2,
                                        title: "SECRET-TITLE \(id)",
                                        source: FeedSource(creator: "Creator Name \(i)", platform: .youtube, url: nil),
                                        video: FeedVideo(videoId: videoId, durationSeconds: 40, isShort: true,
                                                         thumbnailUrl: "", isTargetLanguageAudio: true,
                                                         requiresTargetTranscript: false))
                    item.lex = FeedLexProfile(lemmaIds: [1, 2, 3], counts: [5, 3, 2], bands: [1, 2, 3], forms: [:], wps: 2.2, sps: nil)
                    item.publishedAt = EngineFixtures.now.addingTimeInterval(-3 * EngineFixtures.day)
                    return item
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    private func learnerStore() throws -> AppStore {
        let store = EngineFixtures.store(selecting: .french, now: t0)
        store.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 6)
        store.gaps = store.foundationContent(t0)
        return store
    }

    private func string(_ value: TelemetryValue?) -> String? {
        if case .string(let s)? = value { return s }
        return nil
    }

    private func number(_ value: TelemetryValue?) -> Double? {
        switch value {
        case .double(let d)?: return d
        case .int(let i)?: return Double(i)
        default: return nil
        }
    }

    @Test("Every impression has a decision with every required field, and the session conforms to the contract")
    func everyImpressionHasADecision() async throws {
        let contract = try FeedContractFixtures.eventsContract()
        let store = try learnerStore()
        let transport = StubTelemetryTransport()
        let ids = TelemetryIds()
        store.telemetry.transport = { await transport.send($0) }
        store.telemetry.makeId = { ids.next() }
        store.telemetry.flushScheduler = { _, _ in }
        let model = FeedModel(store: store, language: .french, sources: sources(), seed: 11)
        await model.load(now: t0)

        var t = t0
        var shown = 0
        var position = 0
        while position < model.items.count, shown < 40 {
            let item = model.items[position]
            t = t.addingTimeInterval(1)
            model.cardDidAppear(item, now: t)
            if item.kind == .short, shown % 3 == 0 { model.toggleLike(item, now: t.addingTimeInterval(1)) }
            t = t.addingTimeInterval(5)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isVideo ? (shown % 2 == 0 ? 38 : 6) : nil, now: t)
            shown += 1
            position += 1
            await model.loadMoreIfNeeded(currentIndex: position, now: t)
        }
        while case .sent = await store.telemetry.flush(now: t.addingTimeInterval(3)) {}

        let events = transport.events
        try TelemetryContractCheck.expectConforming(transport.batches, contract: contract, language: "fr")
        let views = events.filter { $0.name == "feed_card_view" }
        let decisions = events.filter { $0.name == "feed_decision" }
        #expect(views.count == shown && shown >= 30)
        // One decision per impression of a card that filled a slot (content or learning).
        func kind(_ event: TelemetryEvent) -> FeedKind { FeedKind(rawValue: string(event.properties["kind"]) ?? "") ?? .today }
        let slotted = views.filter { kind($0).isContent || TelemetryEvents.defaultSlot(for: kind($0)) == .learning }
        #expect(decisions.count == slotted.count && slotted.count >= shown - 2, "one decision per slotted impression")
        #expect(views.filter { !slotted.contains($0) }.allSatisfy { $0.properties["decisionId"] == nil })
        let required = try #require(contract.catalog["feed_decision"]?.required).keys

        var byId: [String: TelemetryEvent] = [:]
        for decision in decisions { byId[string(decision.properties["decisionId"]) ?? ""] = decision }
        #expect(byId.count == decisions.count, "a decision id names one decision")
        var drawn = 0, withAlternatives = 0, contentDecisions = 0, sampledDraws = 0
        for (index, view) in views.enumerated() {
            guard slotted.contains(view) else { continue }
            let id = try #require(string(view.properties["decisionId"]))
            let decision = try #require(byId[id], "the impression's decision was recorded")
            // Sent with the impression it belongs to: the very next event.
            let at = try #require(events.firstIndex { $0.eventId == view.eventId })
            #expect(events[at + 1].eventId == decision.eventId)
            #expect(decision.properties["itemId"] == view.properties["itemId"])
            #expect(decision.properties["position"] == view.properties["position"])
            #expect(view.properties["sessionCardIndex"] == .int(index + 1))
            #expect(decision.properties["sessionCardIndex"] == .int(index + 1))
            for key in required { #expect(decision.properties[key] != nil, "\(key) is required") }
            let p = try #require(number(decision.properties["propensity"]))
            #expect(p > 0 && p <= 1)
            #expect((number(decision.properties["candidates"]) ?? 0) >= 1)
            guard case .scalars(let policy)? = decision.properties["policy"] else { Issue.record("policy is a map"); continue }
            #expect(policy["rankerConfigVersion"] != nil && policy["arm"] == .string("control"))
            let slot = string(decision.properties["slotType"]) ?? ""
            let kind = FeedKind(rawValue: string(decision.properties["kind"]) ?? "") ?? .today
            if kind.isContent {
                contentDecisions += 1
                #expect(["content", "explore", "follow", "script"].contains(slot))
                // A scored slot carries what it was scored on.
                for key in ["item", "value", "terms", "pred", "taste", "comprehension", "learner"] {
                    #expect(decision.properties[key] != nil, "\(key) on a \(slot) slot")
                }
                if case .numbers(let pred)? = decision.properties["pred"] {
                    #expect(Set(pred.keys) == ["complete", "like", "save", "share", "fastSkip", "notInterested", "hard"])
                    #expect(pred.values.allSatisfy { $0 >= 0 && $0 <= 1 })
                }
                if p < 1 { drawn += 1 }
                // A drawn ordinary slot on a sampled decision lists what the draw could have taken.
                if p < 1, slot == "content" || slot == "follow", FeedDecisionLog.sendsAlternatives(decisionId: id) { sampledDraws += 1 }
            } else {
                #expect(slot == "learning" && p == 1)
            }
            // The alternatives: parallel lists, on sampled decisions only, never the chosen card,
            // and one draw's probabilities never sum above 1.
            if case .strings(let alternatives)? = decision.properties["altItemIds"] {
                withAlternatives += 1
                #expect(decision.properties["alternativesSampled"] == .bool(true))
                guard case .doubles(let values)? = decision.properties["altValues"],
                      case .doubles(let shares)? = decision.properties["altPropensities"] else { Issue.record("three parallel lists"); continue }
                #expect(alternatives.count == values.count && values.count == shares.count)
                #expect(alternatives.count <= Tuning.decisionLogMaxAlternatives)
                #expect(Set(alternatives).count == alternatives.count)
                #expect(!alternatives.contains(string(decision.properties["itemId"]) ?? ""))
                #expect(p + shares.reduce(0, +) <= 1 + 1e-9)
                #expect((number(decision.properties["candidates"]) ?? 0) >= Double(alternatives.count + 1))
            } else {
                #expect(decision.properties["altValues"] == nil && decision.properties["altPropensities"] == nil)
            }
        }
        #expect(contentDecisions >= 20)
        #expect(drawn > 0, "ordinary slots were drawn, with a probability under 1")
        #expect(withAlternatives == sampledDraws, "a sampled draw lists what was not chosen")
        #expect(Double(withAlternatives) <= 0.6 * Double(decisions.count), "and only a sample of decisions do")

        // Outcomes join the decision: every exit and action carries its card's decision id.
        let outcomes = events.filter { ["feed_card_exit", "feed_card_action"].contains($0.name) }
        #expect(!outcomes.isEmpty)
        for event in outcomes {
            let id = try #require(string(event.properties["decisionId"]), "\(event.name) names its decision")
            #expect(byId[id]?.properties["itemId"] == event.properties["itemId"])
        }

        // Privacy: no title and no creator name anywhere, and nothing under a forbidden name.
        let wire = String(decoding: try JSONEncoder().encode(TelemetryBatch(events: decisions)), as: UTF8.self)
        #expect(!wire.contains("SECRET-TITLE"))
        #expect(!wire.contains("Creator Name") && !wire.contains("creator name") && !wire.contains("Outlet Name") && !wire.contains("outlet name"))
        for decision in decisions {
            #expect(Set(decision.properties.keys).isDisjoint(with: TelemetryCatalog.neverSent))
            if case .scalars(let item)? = decision.properties["item"] {
                #expect(Set(item.keys).isSubset(of: ["kind", "level", "levelIsEstimate", "windowSec", "ageDays", "creatorKey", "source",
                                                     "sourceScore", "sourcePropensity", "hasLex", "tokens", "difficultyScore", "wps"]))
            }
        }
    }

    // MARK: Kids

    @Test("A build that names itself Kids records no decision log; everything else is unchanged")
    func neverInKids() {
        #expect(FeedDecisionLog.isAllowed(appVersion: "1.0 (1)", platform: "ios"))
        #expect(!FeedDecisionLog.isAllowed(appVersion: "1.0 (1) Kids", platform: "ios"))
        #expect(!FeedDecisionLog.isAllowed(appVersion: "1.0 (1)", platform: "ios-kids"))
        for name in TelemetryEventName.allCases {
            let allowedInKids = TelemetryCatalog.isAllowed(name, appVersion: "OkiriKids 1.0", platform: "ios")
            #expect(allowedInKids == !FeedDecisionLog.events.contains(name), "\(name.rawValue)")
            #expect(TelemetryCatalog.isAllowed(name, appVersion: "1.0 (1)", platform: "ios"))
        }
        // Through the recorder: the decision and the level belief are dropped, the impression is kept.
        func recorder(appVersion: String) -> Telemetry {
            let telemetry = Telemetry(storage: TelemetryStorage(defaults: nil), transport: { _ in .delivered(rejected: []) },
                                      context: { Telemetry.Context(targetLanguage: "fr", learnerBand: .A2) },
                                      appVersion: appVersion, makeInstallId: { "00000000-0000-4000-8000-000000000001" })
            telemetry.flushScheduler = { _, _ in }
            return telemetry
        }
        let decision = TelemetryRecord(name: .feedDecision, properties: ["decisionId": .string("d"), "itemId": .string("yt:a")])
        let belief = FeedDecisionLog.levelBelief(LevelBelief(around: .A2), probesAsked: 3, now: t0)
        let view = TelemetryRecord(name: .feedCardView, properties: ["kind": .string("short"), "itemId": .string("yt:a"), "position": .int(1)])
        let kids = recorder(appVersion: "1.0 (1) kids")
        #expect(kids.record(decision, now: t0) == nil)
        #expect(kids.record(belief, now: t0) == nil)
        #expect(kids.record(view, now: t0) != nil)
        #expect(kids.droppedCount == 2)
        let adult = recorder(appVersion: "1.0 (1)")
        #expect(adult.record(decision, now: t0) != nil)
        #expect(adult.record(belief, now: t0) != nil)
    }

    // MARK: The level belief event

    @Test("The level belief is reported at most once a day, as a distribution that sums to 1")
    func levelBeliefEvent() throws {
        var belief = LevelBelief(around: .A2)
        for i in 0..<5 { belief.observe(key: "k\(i)", band: .B1, correct: i % 2 == 0, guess: 0.25, now: t0) }
        let record = FeedDecisionLog.levelBelief(belief, probesAsked: 5, now: t0)
        guard case .numbers(let map)? = record.properties["belief"] else { Issue.record("belief is a map"); return }
        #expect(Set(map.keys) == Set(CEFRLevel.allCases.map(\.rawValue)))
        #expect(abs(map.values.reduce(0, +) - 1) < 0.02)
        #expect(map.values.allSatisfy { $0 >= 0 && $0 <= 1 })
        #expect(record.properties["levelRead"] == .string("A2"))
        #expect(record.properties["probesAsked"] == .int(5))

        // In the store: a check day's belief is sent when the next check day begins, once.
        let (store, driver) = LevelCheckTests.beginnerStore()
        var recorded: [TelemetryEvent] = []
        let transport = StubTelemetryTransport()
        store.telemetry.transport = { await transport.send($0) }
        store.telemetry.flushScheduler = { _, _ in }
        func beliefs() -> Int { store.telemetry.pendingEvents.filter { $0.name == "level_belief" }.count }
        _ = recorded.count
        _ = driver.runSmartLesson { _ in true }
        driver.advance(days: 0.1)
        _ = driver.runLesson(.smart(now: driver.now), answering: { gap in LevelCheck.isCheckGapId(gap.id) || true })
        #expect(beliefs() == 0, "nothing on the first check day")
        driver.advance(days: 1)
        _ = driver.runLesson(.smart(now: driver.now), answering: { _ in true })
        #expect(beliefs() == 1, "the first check day's belief, sent as the second begins")
        driver.advance(days: 0.1)
        _ = driver.runLesson(.smart(now: driver.now), answering: { _ in true })
        #expect(beliefs() == 1, "at most one a day")
        recorded = store.telemetry.pendingEvents.filter { $0.name == "level_belief" }
        #expect(recorded.first?.properties["probesAsked"] == .int(Tuning.levelCheckPerLesson))
    }
}
