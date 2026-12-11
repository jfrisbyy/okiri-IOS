import Foundation
import Testing
@testable import Okiri

/// Held-out synthetic inputs. Search/catalogue attribution is intentionally typed
/// and fixture-local while the Session 12 producer is still at the pinned base.
@MainActor
struct CounterfactualReplay {
    struct Scope: Hashable {
        var target: String
        var learner: Int = 1
        var surface: Surface = .personal

        enum Surface: Hashable { case personal, school(classID: Int) }
    }

    struct Activation: Equatable {
        var scope: Scope
        var generation: Int
    }

    enum Observation {
        case openedCatalogue(Activation, itemID: String, contentTarget: String, topics: [FeedTopicWeight])
        case rawSearch
        case playbackFailure
    }

    enum Policy: String { case baseline, qualified }
    enum Supply: String { case original, expanded }

    let clock = EngineFixtures.now
    let seed: UInt64 = 17
    let tree = SimTasteTree.tree
    let config: RemoteConfig = {
        var remote = RemoteConfig.defaults
        remote.switches[RemoteSwitch.smartSearch.rawValue] = true
        remote.switches[RemoteSwitch.reverseVideos.rawValue] = false
        remote.storeMode = false
        return remote.effective(channel: .testFlight)
    }()
    let recompose = true
    let french = Scope(target: "fr")
    let spanish = Scope(target: "es")
    private var history: [Scope: FeedTaste] = [:]
    private(set) var activation = Activation(scope: Scope(target: "fr"), generation: 1)

    /// The two targets deliberately reuse candidate, creator and topic IDs.
    static let sport = FeedTopicWeight(id: SimTasteTree.nodeId(0), w: 1)
    static let music = FeedTopicWeight(id: SimTasteTree.nodeId(6), w: 1)

    mutating func activate(_ scope: Scope) {
        activation = Activation(scope: scope, generation: activation.generation + 1)
    }

    func taste(_ scope: Scope) -> FeedTaste { history[scope] ?? FeedTaste() }

    mutating func seedHistory(_ scope: Scope, topics: [FeedTopicWeight]) {
        var stored = taste(scope)
        SearchTaste.apply(topics, to: &stored, tree: tree, now: clock)
        history[scope] = stored
    }

    /// Fixture adapter for the qualified catalogue-result contract. The baseline
    /// decision arm below freezes the original profile for the policy comparison.
    @discardableResult
    mutating func receive(_ observation: Observation) -> Bool {
        guard config.isOn(.smartSearch),
              case .openedCatalogue(let origin, let itemID, let contentTarget, let topics) = observation,
              origin == activation, origin.scope.surface == .personal,
              contentTarget == origin.scope.target,
              pool(.expanded).contains(where: { $0.id == itemID && $0.topics == topics }) else { return false }
        seedHistory(origin.scope, topics: topics)
        return true
    }

    func pool(_ supply: Supply) -> [FeedItem] {
        func card(_ id: String, topic: FeedTopic, node: FeedTopicWeight, level: CEFRLevel = .A1) -> FeedItem {
            var card = FeedItem(id: id, kind: .short, topic: topic, level: level, title: "fixture-title",
                                source: FeedSource(creator: "fixture-\(id)", platform: .youtube, url: nil))
            card.topics = [node]
            card.video = FeedVideo(videoId: id, durationSeconds: 20, isShort: true, thumbnailUrl: "",
                                   isTargetLanguageAudio: true, requiresTargetTranscript: false)
            return card
        }
        let original = [card("fixture-01", topic: .sports, node: Self.sport),
                        card("fixture-02", topic: .music, node: Self.music)]
        guard supply == .expanded else { return original }
        var beginnerCard = card("fixture-03", topic: .music, node: Self.music)
        beginnerCard.publishedAt = clock
        return original + [beginnerCard]
    }

    /// These are fixed synthetic unaided comprehension answers for the 60-word
    /// fixture learner. They play no part in ranking and are not learning gains.
    func understandsUnaided(_ itemID: String) -> Bool { itemID == "fixture-01" || itemID == "fixture-03" }

    struct Decision: Equatable {
        var eligible: [String]
        var chosen: String
        var reason: String
        var relaxed: [String]
        var usedPrior: Bool
        var sportAffinity: Double
        var musicAffinity: Double
    }

    func decide(policy: Policy, supply: Supply, originalTaste: FeedTaste, prior: Int? = nil,
                excluding: Set<String> = []) throws -> Decision {
        let selectedTaste = policy == .baseline ? originalTaste : taste(activation.scope)
        let language: TargetLanguageConfig = activation.scope.target == "fr" ? .french : .synthetic("es")
        var context = ComposerFixtures.context(language, taste: selectedTaste, now: clock, level: .A1)
        let pool = pool(supply)
        let candidates = pool.filter { selectedTaste.allows($0) && !excluding.contains($0.id) }
        var usedPrior = false
        if policy == .qualified, let prior, activation.scope.surface == .personal,
           let top = candidates.map({ FeedRanker.baseScore($0, context: context).total }).max(),
           let match = candidates.first(where: {
               $0.topics.contains(where: { tree.ancestors(of: $0.id).contains(prior) })
                   && FeedRanker.baseScore($0, context: context).total == top
           }), candidates.contains(where: { $0.id != match.id && FeedRanker.baseScore($0, context: context).total == top }) {
            context.declaredInterests = [match.topic]
            usedPrior = true
        }
        var ranker = FeedRanker(seed: seed)
        let composition = ranker.compose(candidates: pool, quickChecks: [], speakPrompts: [], context: context,
                                         maxContent: 1, excluding: excluding)
        let drawn = try #require(composition.items.first)
        // Engine v3: an ordinary slot is a draw among its best candidates, so one composition
        // shows one sample. What these traces compare is what the engine PREFERS: the card
        // the slot's draw makes most likely (the drawn card, or a likelier alternative).
        var card = drawn
        if let made = composition.decisions[drawn.id],
           let likelier = made.alternatives.max(by: { $0.propensity < $1.propensity }), likelier.propensity > made.propensity,
           let preferred = pool.first(where: { $0.id == likelier.itemId }) {
            card = preferred
        }
        let value = FeedRanker.baseScore(card, context: context)
        // This is an empty ordinary slot with no plan, no seen candidates and no
        // lexical holdback. Check that the winning card can meet the soft rules.
        let facts = FeedComposer.facts(for: card, value: value.value, tree: tree,
                                      taste: context.scoring?.taste, followed: false)
        let state = FeedCadence()
        let rules = FeedRanker.composerContext(taste: context.scoring?.taste, tree: tree, stretch: false)
        #expect(FeedComposer.levelMixOK(facts, state: state, context: rules))
        #expect(FeedComposer.domainOK(facts, state: state, context: rules))
        #expect(FeedComposer.newsOK(facts, state: state) && FeedComposer.sensitiveOK(facts, state: state))
        #expect(FeedComposer.topicRunOK(facts, state: state))
        let isExploration = composition.marks[drawn.id]?.exploration == true
        #expect(!isExploration)
        return Decision(eligible: candidates.map(\.id).sorted(), chosen: card.id,
                        reason: usedPrior ? "explicitBroadTieBreak" : String(describing: value.reason),
                        relaxed: [], usedPrior: usedPrior, sportAffinity: selectedTaste.affinity(for: .sports),
                        musicAffinity: selectedTaste.affinity(for: .music))
    }

    func report(_ label: String, _ decision: Decision, afterUnavailable: Decision) {
        print("F6 fixture \(label) target=\(activation.scope.target) scope=personal learner=\(activation.scope.learner) generation=\(activation.generation) level=A1 heldOutVocabulary=60 sports=\(decision.sportAffinity) music=\(decision.musicAffinity) eligible=\(decision.eligible) chosen=\(decision.chosen) reason=\(decision.reason) relaxed=\(decision.relaxed) explicitPrior=\(decision.usedPrior ? "used" : "absent") beginnerUnaided=\(understandsUnaided(decision.chosen) ? 1 : 0)/1 ifUnavailableNext=\(afterUnavailable.chosen) nextReason=\(afterUnavailable.reason)")
    }
}

extension CounterfactualReplay {
    func pairedDecisions() throws {
        var replay = self
        let neutral = replay.taste(french)
        let control = try replay.decide(policy: .baseline, supply: .original, originalTaste: neutral)
        let same = try replay.decide(policy: .qualified, supply: .original, originalTaste: neutral)
        #expect(control == same)
        let other = try #require(pool(.original).first { $0.id != control.chosen })
        // At the pinned SHA, simply showing a result can raise topic taste.
        let video = SmartSearchVideo(videoId: other.id, title: "fixture-result", channel: "fixture-channel",
                                     thumbnailUrl: "", durationSeconds: 20)
        let shown = SmartSearchResult(id: other.id, kind: .video, title: "fixture-result", detail: "",
                                      target: .video(video), topics: other.topics)
        var legacyShownOnly = neutral
        SearchTaste.apply(SearchTaste.topics(opened: [], shown: [shown], tree: tree),
                          to: &legacyShownOnly, tree: tree, now: clock)
        let legacyDecision = try replay.decide(policy: .baseline, supply: .original, originalTaste: legacyShownOnly)
        let acceptedRaw = replay.receive(.rawSearch)
        let denied = try replay.decide(policy: .qualified, supply: .original, originalTaste: neutral)
        #expect(!acceptedRaw && denied == same && legacyDecision.chosen == other.id)
        let legacyNext = try replay.decide(policy: .baseline, supply: .original, originalTaste: legacyShownOnly,
                                          excluding: [legacyDecision.chosen])
        replay.report("baseline-shown-only", legacyDecision, afterUnavailable: legacyNext)
        let deniedNext = try replay.decide(policy: .qualified, supply: .original, originalTaste: neutral,
                                          excluding: [denied.chosen])
        replay.report("qualified-raw-denied", denied, afterUnavailable: deniedNext)

        let prior = tree.ancestors(of: try #require(other.topics.first).id).last
        let tie = try replay.decide(policy: .qualified, supply: .original, originalTaste: neutral, prior: prior)
        #expect(tie.usedPrior && tie.chosen == other.id)
        #expect(replay.taste(french) == neutral)
        let afterTie = try replay.decide(policy: .qualified, supply: .original, originalTaste: neutral)
        #expect(afterTie == same)
        let scoped = Observation.openedCatalogue(replay.activation, itemID: other.id, contentTarget: "fr", topics: other.topics)
        let accepted = replay.receive(scoped)
        #expect(accepted)
        let qualified = try replay.decide(policy: .qualified, supply: .original, originalTaste: neutral)
        #expect(qualified.eligible == control.eligible && qualified.chosen == other.id)
        let expanded = try replay.decide(policy: .qualified, supply: .expanded, originalTaste: neutral)
        #expect(expanded.eligible == qualified.eligible + ["fixture-03"])
        // The newly available music card does not outweigh the qualified sports signal.
        #expect(expanded.chosen == qualified.chosen)

        print("F6 fixture config=\(RankerConfig.tuning.version) seed=\(seed) clock=\(Int(clock.timeIntervalSince1970)) smartSearch=\(config.isOn(.smartSearch)) reverseVideos=\(config.isOn(.reverseVideos)) effectiveStoreMode=\(config.storeMode) feedPerSwipeRecompose=\(recompose) nextDecision=emptyFirstSlot")
        for (label, decision, policy, supply, fixture) in [
            ("neutral-baseline", control, Policy.baseline, Supply.original, self),
            ("neutral-qualified", same, .qualified, .original, self),
            ("coarse-personal-tie", tie, .qualified, .original, self),
            ("authorized-original", qualified, .qualified, .original, replay),
            ("authorized-expanded", expanded, .qualified, .expanded, replay),
        ] {
            let afterUnavailable = try fixture.decide(policy: policy, supply: supply, originalTaste: neutral,
                                                      excluding: [decision.chosen])
            #expect(afterUnavailable.chosen != decision.chosen)
            fixture.report(label, decision, afterUnavailable: afterUnavailable)
        }

        // Li et al., WWW 2010: a uniformly randomized logging policy permits replay
        // by keeping only matching actions. The fixture outcomes here are synthetic.
        var logger = SeededGenerator(seed: 913)
        let log = (0..<64).map { _ in control.eligible[Int.random(in: control.eligible.indices, using: &logger)] }
        for (label, decision) in [("baseline", control), ("qualified", qualified)] {
            let matched = log.filter { $0 == decision.chosen }
            #expect(!matched.isEmpty)
            print("F6 randomized fixture replay policy=\(label) loggingSeed=913 matches=\(matched.count)/\(log.count) beginnerUnaided=\(matched.filter(understandsUnaided).count)/\(matched.count)")
        }
    }

    func playbackFailureHasNoLearningEffect() async throws {
        let store = EngineFixtures.store()
        store.telemetry.flushScheduler = { _, _ in }
        let heldOut = pool(.original)
        let sources = FeedSources(fetch: { _ in FeedSourceBatch(items: heldOut) }, transcript: { _ in .noCaptions })
        let model = FeedModel(store: store, language: .french, sources: sources, seed: seed)
        model.remoteConfig = { config }
        model.recomposesPerSwipe = recompose
        model.firstCardBudgetMs = 0
        await model.load(now: clock)
        let item = try #require(model.items.first { $0.id == "fixture-01" })
        model.cardDidAppear(item, now: clock)
        let vocabulary = store.vocabularyModel
        let proof = store.provenConceptIds
        let flow = model.flowState
        var expectedTaste = store.feedTaste
        let videoID = try #require(item.video?.videoId)
        expectedTaste.markUnplayable(videoId: videoID)
        model.playbackUnavailable(item, code: 150, preloaded: false, now: clock)
        model.cardDidDisappear(item, watchedSeconds: 0, now: clock.addingTimeInterval(1))
        #expect(model.items.allSatisfy { $0.video?.videoId != videoID })
        #expect(store.feedTaste == expectedTaste)
        #expect(store.vocabularyModel == vocabulary && store.provenConceptIds == proof && model.flowState == flow)
        let events = store.telemetry.pendingEvents
        #expect(events.contains { $0.name == "playback_unavailable" && $0.properties["itemId"] == .string(item.id) })
        #expect(!events.contains { $0.name == "feed_card_exit" && $0.properties["itemId"] == .string(item.id) })
        print("F6 product playback fixture video=fixture-01 availability=excluded taste=unchanged vocabulary=unchanged proof=unchanged flow=unchanged")
    }

    func scopedDecisionsAndTelemetry() throws {
        var replay = self
        replay.seedHistory(french, topics: [Self.sport])
        let otherFrench = Scope(target: "fr", learner: 2)
        replay.seedHistory(otherFrench, topics: [Self.music])
        let fr = replay.taste(french)
        let fr2 = replay.taste(otherFrench)
        #expect(fr != fr2)
        let frDecision = try replay.decide(policy: .qualified, supply: .original, originalTaste: fr)
        let delayed = Observation.openedCatalogue(replay.activation, itemID: "fixture-02", contentTarget: "fr", topics: [Self.music])

        replay.activate(spanish)
        let es = replay.taste(spanish)
        let esDecision = try replay.decide(policy: .qualified, supply: .original, originalTaste: es)
        #expect(frDecision.eligible == esDecision.eligible)
        let esNext = try replay.decide(policy: .qualified, supply: .original, originalTaste: es, excluding: [esDecision.chosen])
        replay.report("fresh-spanish", esDecision, afterUnavailable: esNext)
        let acceptedInSpanish = replay.receive(delayed)
        let acceptedWrongContentTarget = replay.receive(.openedCatalogue(replay.activation, itemID: "fixture-02",
                                                                          contentTarget: "fr", topics: [Self.music]))
        #expect(!acceptedInSpanish && !acceptedWrongContentTarget)
        #expect(replay.taste(spanish) == es)

        replay.activate(otherFrench)
        let fr2Decision = try replay.decide(policy: .qualified, supply: .original, originalTaste: fr2)
        #expect(fr2Decision.chosen != frDecision.chosen)
        let fr2Next = try replay.decide(policy: .qualified, supply: .original, originalTaste: fr2, excluding: [fr2Decision.chosen])
        replay.report("second-french-history", fr2Decision, afterUnavailable: fr2Next)

        let school = Scope(target: "fr", surface: .school(classID: 1))
        replay.activate(school)
        let schoolBefore = replay.taste(school)
        let acceptedSchool = replay.receive(.openedCatalogue(replay.activation, itemID: "fixture-02",
                                                               contentTarget: "fr", topics: [Self.music]))
        let acceptedRawSearch = replay.receive(.rawSearch)
        #expect(!acceptedSchool && !acceptedRawSearch)
        #expect(replay.taste(school) == schoolBefore)
        replay.activate(french)
        let acceptedAfterReturn = replay.receive(delayed)
        let acceptedPlaybackFailure = replay.receive(.playbackFailure)
        #expect(!acceptedAfterReturn && !acceptedPlaybackFailure)
        #expect(replay.taste(french) == fr && replay.taste(otherFrench) == fr2 && replay.taste(spanish) == es)
        let restored = try replay.decide(policy: .qualified, supply: .original, originalTaste: fr)
        #expect(restored == frDecision)
        let next = try replay.decide(policy: .qualified, supply: .original, originalTaste: fr, excluding: [restored.chosen])
        replay.report("return-french-denied-class-raw-stale-playback", restored, afterUnavailable: next)
        print("F6 scope replay fr/personal/1 → es/personal/2 → fr/personal/3 (learner 2) → fr/school/4 → fr/personal/5; stale=denied, wrongTarget=denied, class=denied, raw=denied, playbackLearningEffect=none; frHistory1=retained frHistory2=retained es=fresh")

        let card = try #require(pool(.original).first { $0.id == restored.chosen })
        let impression = TelemetryEvents.impression(card, position: 1)
        let impressionSafe = try #require(TelemetryCatalog.sanitize(impression.name, impression.properties))
        #expect(Set(impressionSafe.keys) == ["kind", "itemId", "position", "topicL1", "slotType"])
        var submit = SearchTaste.event(intent: .meaning(term: "private-fixture-query"), resultCount: 1, topics: [Self.music])
        for key in ["query", "journal", "classPost", "classID", "media", "eligible", "generation"] {
            submit.properties[key] = .string("private-fixture-sentinel")
        }
        let searchSafe = try #require(TelemetryCatalog.sanitize(submit.name, submit.properties))
        #expect(Set(searchSafe.keys) == ["intent", "resultCount", "topicIds"])
        #expect(!String(describing: searchSafe).contains("private-fixture"))
    }
}
