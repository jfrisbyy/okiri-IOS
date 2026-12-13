//
//  FeedSimulationRun.swift
//  OkiriTests
//
//  FE-1: runs the REAL engine — `FeedModel` (and through it `FeedRanker`,
//  `FeedPractice`, `FeedProving`, `MasteryRule`, `AppStore.recordAnswer` and the
//  rest) — day by day against a synthetic viewer and catalogue, and measures it.
//  Nothing here re-implements a ranking or a mastery rule: the runner only does
//  what the app's view does (report a card appeared, playback started and
//  stopped, a button was tapped, an answer was given) and reads the outcome.
//
//  Days advance on a simulated clock: the store's FSRS, the mastery rule's
//  "another day" and the learner's forgetting all see real day boundaries. A
//  lessons-and-feed learner also runs one full lesson a day through
//  `EngineDriver` (HeadlessDriver.swift).
//

import Foundation
@testable import Okiri

// MARK: - Configuration

struct SimRunConfig: Sendable {
    var language: TargetLanguageConfig = .french
    var mode: SimCandidateSource.Mode = .v1Compatibility
    var days: Int = 3
    var cardsPerSession: Int = 40
    var seed: UInt64 = 1
    /// Put the store on `language` first, as the app does whenever its feed is on screen. Feed taste,
    /// asks and follows are scoped to the active target, so a gate about learning from signals
    /// (G11b) must select it. Off by default: the other gates were calibrated with the store on its
    /// default target, and a selected synthetic target also receives core-word packs and checks
    /// (G12, G14 move). Recalibrating them is engine work (see the feed-line handover).
    var selectsTarget: Bool = false
}

// MARK: - Records

/// One card the viewer saw.
struct SimCardRecord: Sendable {
    let day: Int
    let session: Int
    /// Position in the session (0 = first card, usually Today).
    let position: Int
    let kind: FeedKind
    let feedId: String
    /// Ground truth for content cards.
    let node: Int?
    let creator: Int?
    let reaction: SimReaction?
    let playSeconds: Double
    /// Which v2 source nominated it (nil on the v1 path).
    let origin: FeedCandidateSource?
    /// Learning cards: tagged to prove a concept (D6).
    let proving: Bool
    let answered: Bool
    let correct: Bool
    /// The proof kinds a correct answer on this card books.
    let evidence: Set<MasteryEvidenceKind>
    /// The engine's "why" line (for the exploring count).
    let why: String?
    /// FE-12: the content card's comprehension zone as the engine estimated it.
    var zone: FeedSlotZone? = nil
    /// FE-12: a comprehension check (the sim's synthetic check source).
    var isComprehensionCheck: Bool = false
    /// FE-22: the card came from something the learner followed when it was shown.
    var followed: Bool = false
    /// A scheduled typed recall card, including offered and skipped opportunities.
    var isDiagnosticRecall = false

    var isContent: Bool { kind.isContent }
    /// Learning cards (FE-12 counts Talk and Text scenes, as the engine does).
    var isLearning: Bool {
        kind == .quickCheck || kind == .speakPrompt || kind == .microLesson || kind == .talkScene || kind == .textScene
    }
    var domain: Int? { node.map(SimTopicTree.domain(ofNode:)) }
}

/// One session of the feed.
struct SimSessionRecord: Sendable {
    let day: Int
    let index: Int
    /// The learner's level as the engine read it when the session began.
    let engineLevel: CEFRLevel
    let cards: [SimCardRecord]
    /// Wall time of each compose (load or load-more that added cards), ms.
    let composeMillis: [Double]
    /// Candidate requests made during the session.
    let fetches: Int
    /// FE-12: the flow controller's per-swipe adjustments and its success rate.
    var flowWindows: [FeedFlowWindow] = []
    var flowSuccess: Double? = nil
    var flowOutcomes: (successes: Int, total: Int) = (0, 0)
    var easeTriggers: Int = 0
    /// FE-22: the learner followed something when the session began, and how many followed
    /// cards the engine could serve then (`FeedModel.followSupply`).
    var followsAtStart = false
    var followItemsAtStart = 0
    /// FE-11: wall time of each per-swipe recompose (`FeedModel.recomposeMillis`), ms.
    var recomposeMillis: [Double] = []
    var difficulty: SimDifficultySession? = nil

    var content: [SimCardRecord] { cards.filter { $0.isContent } }
    /// Cards that count toward the shares: everything but Today.
    var counted: [SimCardRecord] { cards.filter { $0.kind != .today } }
    var mediaShare: Double {
        counted.isEmpty ? 1 : Double(counted.filter { $0.isContent }.count) / Double(counted.count)
    }
    var learningShare: Double {
        counted.isEmpty ? 0 : Double(counted.filter { $0.isLearning }.count) / Double(counted.count)
    }
}

// MARK: - The simulation

@MainActor
final class FeedSimulation {
    let config: SimRunConfig
    let archetype: SimArchetype
    let catalogue: SyntheticCatalogue
    let viewer: SyntheticViewer
    let source: SimCandidateSource
    let store: AppStore
    /// Sim day 0 at midnight.
    let dayZero: Date
    private(set) var sessions: [SimSessionRecord] = []
    /// Concepts proven (`MasteryRule`) when the run began and at the end of each day.
    private(set) var provenAtStart: Set<String> = []
    private(set) var provenByDay: [Set<String>] = []
    /// Lessons run (lessons-and-feed learner).
    private(set) var lessonsRun = 0
    /// Learned words (true vocabulary) at the end of each day.
    private(set) var learnedWordsByDay: [Int] = []
    /// FE-23: `profileCompleteness` at the end of each day.
    private(set) var completenessByDay: [Double] = []
    /// The paired evaluator can pin synthetic placement artifacts before the store applies them.
    var preparePlacement: ((PlacementResult, Date) -> PlacementResult)? = nil
    /// Runs after the placement, before day 0 (gate set-ups).
    var prepare: ((AppStore, SyntheticViewer) -> Void)? = nil
    /// FE-10: runs on each session's `FeedModel` before it loads (tuning sweeps: e.g. a `RankerConfig`).
    var configureModel: ((FeedModel) -> Void)? = nil
    /// Record diagnostic data without changing the candidate, scorer or viewer inputs.
    var recordsDifficulty = false
    /// Read an eligible card and learner evidence before the viewer reacts to it.
    var inspectBeforeDisplay: ((FeedModel, FeedItem, Date) -> Void)? = nil
    /// FE-15: FE-13's core-words track over the catalogue's lemmas, wired into every session.
    private(set) var packs: SimCorePacks
    /// FE-15: pack cards, review cards and single pack-word checks shown.
    private(set) var packCardsShown = 0
    private(set) var packReviewsShown = 0

    init(archetype: SimArchetype, catalogue: SyntheticCatalogue, config: SimRunConfig) {
        self.config = config
        self.archetype = archetype
        self.catalogue = catalogue
        dayZero = EngineFixtures.now
        viewer = SyntheticViewer(archetype: archetype, catalogue: catalogue, seed: config.seed)
        source = SimCandidateSource(catalogue: catalogue, mode: config.mode, dayZero: dayZero)
        store = config.selectsTarget
            ? EngineFixtures.store(selecting: config.language, now: EngineFixtures.now)
            : EngineFixtures.store()
        packs = SimCorePacks(store: store, language: config.language, catalogue: catalogue)
    }

    private var offersConcepts: Bool { config.language.readiness.offersConceptCards }

    /// The store the learner arrives with: the concept map's content and a placement
    /// (a declared beginner, or the real adaptive staircase answered from the
    /// learner's truth), exactly as `SimulatedRun.place` does. A language without a
    /// concept map gets an empty store.
    func setUp() {
        guard offersConcepts else { return }
        store.foundationContent = EngineFixtures.shippedShapeContent()
        viewer.seedConceptTruth(store.concepts)
        var engine = PlacementEngine(bank: SimulatedRun.placementBank(for: store), seed: config.seed)
        if viewer.spec.level == nil {
            engine.declareBeginner()
        } else {
            while let q = engine.next() {
                engine.record(q, correct: q.conceptId.map { viewer.probe($0) } ?? false)
            }
        }
        let placement = engine.result()
        store.applyPlacement(preparePlacement?(placement, dayZero) ?? placement, isFirstRun: true, now: dayZero)
        prepare?(store, viewer)
        provenAtStart = store.provenConceptIds
    }

    func run() async {
        setUp()
        for day in 0..<config.days {
            let dayStart = dayZero.addingTimeInterval(Double(day) * 86_400)
            if offersConcepts {
                for _ in 0..<viewer.spec.lessonsPerDay { runLesson(at: dayStart.addingTimeInterval(9 * 3_600)) }
            }
            for s in 0..<viewer.spec.sessionsPerDay {
                await runSession(day: day, index: s, start: dayStart.addingTimeInterval((18 + 3 * Double(s)) * 3_600))
            }
            viewer.dayPasses()
            provenByDay.append(store.provenConceptIds)
            learnedWordsByDay.append(viewer.learnedWords)
            completenessByDay.append(store.profileCompleteness(language: config.language.code, now: dayStart.addingTimeInterval(86_399),
                                                                taste: store.feedTaste))   // FE-23
        }
    }

    /// One full lesson through the real pipeline, answered from the learner's truth.
    private func runLesson(at when: Date) {
        let driver = EngineDriver(store: store, now: when)
        if let target = driver.select(.smart).targetConceptId { viewer.teach(target) }
        let viewer = self.viewer
        if driver.runLesson(.smart(now: when), answering: { gap in viewer.answerTap(conceptId: gap.conceptId) }) != nil {
            lessonsRun += 1
        }
    }

    // MARK: Sessions

    private func context(at time: Date) -> SimRequestContext {
        let taste = store.feedTaste
        var affinity: [Int: Double] = [:]
        for (domain, topic) in SimTopicTree.domainTopics.enumerated() { affinity[domain] = taste.affinity(for: topic) }
        return SimRequestContext(day: time.timeIntervalSince(dayZero) / 86_400, level: store.learnerLevel,
                                 stretch: taste.stretch, domainAffinity: affinity,
                                 seen: Set(taste.recentlySeen),
                                 followedCreators: SimFollows.followedCreators(store: store, language: config.language.code))
    }

    private static func millis(_ d: Duration) -> Double {
        Double(d.components.seconds) * 1_000 + Double(d.components.attoseconds) / 1e15
    }

    private func runSession(day: Int, index: Int, start: Date) async {
        let seed = config.seed &* 10_007 &+ UInt64(viewer.spec.number) &* 101 &+ UInt64(day * 4 + index)
        let model = FeedModel(store: store, language: config.language, sources: source.feedSources, seed: seed)
        // FE-12: comprehension checks from a synthetic source (ids and tokens only),
        // where the language offers concept cards.
        if offersConcepts { model.comprehensionChecks = SimChecks.source }
        // FE-11 (wave 3 follow-up): the real topic-tree path. The bundled tree is empty on
        // Linux, so taste, the scorer and follows would run on the level-1 fallback the
        // iPhone never uses; the synthetic tree carries real node ids instead.
        model.tasteTree = SimTasteTree.tree
        packs.clock = start
        model.microPacks = packs.source()   // FE-15: the core-words track in the main run
        // FE-15: the stub source answers at once, so the first page never loses its 1 s race; the
        // wall-clock race is off here so a loaded harness cannot change the run (FirstSessionTests
        // covers a lost race).
        model.firstCardBudgetMs = 0
        configureModel?(model)
        source.beginSession(day * viewer.spec.sessionsPerDay + index)
        let fetchesBefore = source.fetchCount
        let level = store.learnerLevel
        var t = start
        var composeMillis: [Double] = []
        var cards: [SimCardRecord] = []
        let clock = ContinuousClock()
        let retrieval = recordsDifficulty ? store.vocabularySnapshot(now: t) : nil

        source.setContext(context(at: t))
        let began = clock.now
        await model.load(now: t)
        composeMillis.append(Self.millis(clock.now - began))
        let sessionIndex = day * viewer.spec.sessionsPerDay + index
        var difficulty = retrieval.map {
            SimDifficultySession(retrieval: $0, model: model, viewer: viewer, page: source.recordedSupply.pages
                .first { $0.sessionIndex == sessionIndex && $0.request.page == 0 })
        }
        // FE-22: the follows and the followed cards the engine could serve as the session began.
        let followsAtStart = !model.followList.isEmpty
        let followSupplyAtStart = model.followSupply()

        var position = 0
        while position < model.items.count && cards.count < config.cardsPerSession {
            await model.prepareAhead(currentIndex: position)
            let item = model.items[position]
            inspectBeforeDisplay?(model, item, t)
            model.cardDidAppear(item, now: t)
            let priorSuccesses = model.flowState.successes
            let priorFailures = model.flowState.failures
            let prediction = difficulty == nil ? nil : SimDifficultyPrediction(model: model, item: item)
            let record: SimCardRecord
            if item.kind.isContent {
                record = content(item, model: model, day: day, session: index, position: position, at: &t)
            } else {
                record = insert(item, model: model, day: day, session: index, position: position, at: &t)
            }
            if let prediction {
                difficulty?.displays.append(SimDifficultyDisplay(id: item.id, prediction: prediction,
                    record: record, successes: model.flowState.successes - priorSuccesses,
                    failures: model.flowState.failures - priorFailures))
            }
            cards.append(record)
            position += 1
            packs.clock = t
            source.setContext(context(at: t))
            let before = model.items.count
            let started = clock.now
            await model.loadMoreIfNeeded(currentIndex: position, now: t)
            if model.items.count != before { composeMillis.append(Self.millis(clock.now - started)) }
        }
        model.flushWatchCredit(now: t)
        followFavourites(model: model, cards: cards, at: t)   // FE-22: the heavy follower's follows
        var session = SimSessionRecord(day: day, index: index, engineLevel: level, cards: cards,
                                       composeMillis: composeMillis, fetches: source.fetchCount - fetchesBefore,
                                       flowWindows: model.flowWindows, flowSuccess: model.flowState.sessionSuccessRate,
                                       easeTriggers: model.flowState.easeTriggers)
        session.flowOutcomes = (model.flowState.successes, model.flowState.successes + model.flowState.failures)
        session.followsAtStart = followsAtStart
        session.followItemsAtStart = followSupplyAtStart
        session.recomposeMillis = model.recomposeMillis
        session.difficulty = difficulty
        sessions.append(session)
    }

    /// A content card: the viewer reacts from its truth; the runner reports what
    /// the view would (playback, taps, like, save, exit, "not interested").
    private func content(_ shown: FeedItem, model: FeedModel, day: Int, session: Int, position: Int,
                         at t: inout Date) -> SimCardRecord {
        let item = model.item(id: shown.id) ?? shown
        guard let truth = source.truthItem(for: item.id) else {
            model.cardDidDisappear(item, watchedSeconds: nil, now: t.addingTimeInterval(1))
            t = t.addingTimeInterval(1)
            return SimCardRecord(day: day, session: session, position: position, kind: item.kind, feedId: item.id,
                                 node: nil, creator: nil, reaction: nil, playSeconds: 0, origin: nil, proving: false,
                                 answered: false, correct: false, evidence: [], why: item.why)
        }
        let play = item.kind.isVideo ? (item.playWindow?.duration ?? Double(truth.durationSeconds)) : Double(truth.durationSeconds)
        let reaction = viewer.react(to: truth, playSeconds: play)
        let exit = t.addingTimeInterval(reaction.dwellSeconds)
        if item.kind.isVideo && !reaction.fastSkip {
            model.playbackDidStart(now: t)
            model.playbackDidStop(now: exit)
        }
        // Taste decays from each event's timestamp. Even one wall-clock like can change
        // the next day's ranking with the same learner, catalogue and seed.
        for _ in 0..<reaction.wordTaps { model.lookedUpWord(on: item, now: t) }
        if reaction.liked { model.toggleLike(item, now: t) }
        if reaction.saved { model.toggleSave(item, now: t) }
        let watched: Double? = item.kind.isVideo ? reaction.fraction * play : nil
        let followedWhenShown = model.followList.follows(item, tree: model.tasteTree)   // FE-22
        model.cardDidDisappear(item, watchedSeconds: watched, now: exit)
        if reaction.notInterested { model.notInterested(item, now: exit) }
        followNewIntents(model: model, after: item, truthCreator: truth.creator, at: exit)
        t = exit.addingTimeInterval(0.5)
        return SimCardRecord(day: day, session: session, position: position, kind: item.kind, feedId: item.id,
                             node: truth.node, creator: truth.creator, reaction: reaction, playSeconds: play,
                             origin: source.origin(of: item.id), proving: false, answered: false, correct: false,
                             evidence: [], why: item.why,
                             zone: model.flowZone(for: item), followed: followedWhenShown)
    }

    /// FE-22: a follow intent the viewer just formed (a creator completed twice with high
    /// true taste) becomes a follow, as a tap on Follow on that creator's card would.
    private func followNewIntents(model: FeedModel, after item: FeedItem, truthCreator: Int, at t: Date) {
        let followed = Set(SimFollows.followedCreators(store: store, language: config.language.code))
        for creator in viewer.followIntents where !followed.contains(creator) {
            let handle = FeedFollowHandle(kind: .channel, ref: SimFollows.channelId(creator: creator),
                                          label: catalogue.creators[creator].name)
            model.follow(handle, on: creator == truthCreator ? item : nil, surface: .ask, now: t)
        }
    }

    /// FE-22: the heavy follower (archetype 9, "5 follows by day 2") taps Follow, after a
    /// session, on the creators of the items it completed there that it truly likes most
    /// (the "More like this? · Follow" moment FE-23 will ask at), until it follows
    /// `spec.followIntents`. Other archetypes follow only their two-completion intents.
    private func followFavourites(model: FeedModel, cards: [SimCardRecord], at t: Date) {
        let want = viewer.spec.followIntents
        guard want > SimBehaviour.defaultFollowIntentCap else { return }
        var followed = Set(SimFollows.followedCreators(store: store, language: config.language.code))
        guard followed.count < want else { return }
        var best: [Int: Double] = [:]
        for card in cards where card.isContent && card.reaction?.completed == true {
            guard let creator = card.creator, !followed.contains(creator),
                  let truth = source.truthItem(for: card.feedId) else { continue }
            best[creator] = max(best[creator] ?? -.infinity, viewer.taste(truth))
        }
        let ranked = best.filter { $0.value > 0 }.sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
        for (creator, _) in ranked.prefix(SimFollows.followsPerSession) where followed.count < want {
            let handle = FeedFollowHandle(kind: .channel, ref: SimFollows.channelId(creator: creator),
                                          label: catalogue.creators[creator].name)
            if model.follow(handle, surface: .ask, now: t) == .followed { followed.insert(creator) }
        }
    }

    /// A learning, Today or progress card: answered (or scrolled past) as the
    /// learner would, through the same `FeedModel` calls the card views make.
    private func insert(_ shown: FeedItem, model: FeedModel, day: Int, session: Int, position: Int,
                        at t: inout Date) -> SimCardRecord {
        let item = model.item(id: shown.id) ?? shown
        var answered = false, correct = false
        var evidence: Set<MasteryEvidenceKind> = []
        let isLearning = FeedFlow.isLearning(item)
        let engaged = isLearning && viewer.engagesWithLearningCard()
        let now = t
        let wordCard = MicroPackFlow.isPackCard(item) || PackReview.isReviewCard(item) || MicroPackFlow.isPackWordCheck(item)
        if MicroPackFlow.isPackCard(item) { packCardsShown += 1 }
        if PackReview.isReviewCard(item) { packReviewsShown += 1 }
        if engaged && wordCard {
            // FE-15: pack words are answered from the viewer's true vocabulary.
            (answered, correct) = answerWords(item, model: model, now: now)
        } else if engaged {
            if let lesson = item.microLesson {
                viewer.teach(lesson.conceptId)
                var allRight = true
                for (i, question) in lesson.items.enumerated() {
                    if let typed = question.typed {
                        let ok = viewer.answerProduced(conceptId: lesson.conceptId)
                        model.answerMicroLessonTyped(item, itemIndex: i, typed: ok ? typed.answer : Self.wrongAnswer, now: now)
                        if ok { evidence.formUnion([.recall, .productive]) }
                        allRight = allRight && ok
                    } else if !question.options.isEmpty {
                        let ok = viewer.answerTap(conceptId: lesson.conceptId)
                        let pick = ok ? question.correctIndex : (question.correctIndex + 1) % question.options.count
                        model.answerMicroLesson(item, itemIndex: i, optionIndex: pick, now: now)
                        if ok { evidence.insert(.recognition) }
                        allRight = allRight && ok
                    }
                }
                answered = true
                correct = allRight
            } else if let check = item.quickCheck {
                if let recall = check.recall {
                    let ok = viewer.answerProduced(conceptId: check.conceptId ?? recall.conceptId)
                    model.answerRecallCheck(item, typed: ok ? recall.answer : Self.wrongAnswer, now: now)
                    if ok { evidence = [.recall, .productive] }
                    correct = ok
                } else if !check.options.isEmpty {
                    let ok = viewer.answerTap(conceptId: check.conceptId)
                    model.answerQuickCheck(item, optionIndex: ok ? check.correctIndex : (check.correctIndex + 1) % check.options.count,
                                           now: now)
                    if ok && check.conceptId != nil { evidence = [.recognition] }
                    correct = ok
                }
                answered = true
            } else if let sayIt = item.sayIt {
                let ok = viewer.answerProduced(conceptId: sayIt.conceptId)
                model.recordSayItAttempt(item, transcript: ok ? sayIt.line : Self.wrongAnswer, now: now)
                if ok { evidence = [.productive] }
                answered = true
                correct = ok
            }
        }
        if ProfilingCards.isAskCard(item) { answered = SimAsks.answer(item, model: model, viewer: viewer, now: now) }   // FE-23
        let dwell = engaged ? viewer.uniform(in: 15...40) : (isLearning ? 1.0 : 2.0)
        t = t.addingTimeInterval(dwell)
        model.cardDidDisappear(item, watchedSeconds: nil, now: t)
        return SimCardRecord(day: day, session: session, position: position, kind: item.kind, feedId: item.id,
                             node: nil, creator: nil, reaction: nil, playSeconds: 0, origin: nil,
                             proving: item.proving != nil, answered: answered, correct: correct,
                             evidence: evidence, why: item.why,
                             isComprehensionCheck: item.id.hasPrefix(SimChecks.prefix),
                             isDiagnosticRecall: item.quickCheck?.isRecall == true
                                || (PackReview.isReviewCard(item) && item.microLesson?.items.contains { $0.isTyped } == true))
    }

    /// What a learner types or says when they get it wrong: a token, not a word.
    static let wrongAnswer = "zzq"

    /// FE-15: a pack card (intro, then its drill), a graded review card or a single pack-word
    /// check, answered through the calls the card views make, from the true vocabulary.
    private func answerWords(_ item: FeedItem, model: FeedModel, now: Date) -> (answered: Bool, correct: Bool) {
        func rank(_ lemmaId: Int?) -> Int? { lemmaId.flatMap { packs.rankOf[$0] } }
        func lemma(ofGap id: String) -> Int? { store.gaps.first { $0.id == id }?.lemmaId }
        if let lesson = item.microLesson {
            if MicroPackFlow.isPackCard(item) { viewer.meetWords(ranks: (item.lex?.lemmaIds ?? []).compactMap { rank($0) }) }
            var allRight = true
            for (i, question) in lesson.items.enumerated() {
                let r = rank(lemma(ofGap: question.gapId))
                if let typed = question.typed {
                    let ok = viewer.answerWord(rank: r, recall: true)
                    model.answerMicroLessonTyped(item, itemIndex: i, typed: ok ? typed.answer : Self.wrongAnswer, now: now)
                    allRight = allRight && ok
                } else if !question.options.isEmpty {
                    let ok = viewer.answerWord(rank: r, recall: false)
                    model.answerMicroLesson(item, itemIndex: i, optionIndex: ok ? question.correctIndex : (question.correctIndex + 1) % question.options.count, now: now)
                    allRight = allRight && ok
                }
            }
            return (true, allRight)
        }
        guard let check = item.quickCheck else { return (false, false) }
        let r = rank(item.lex?.lemmaIds.first ?? lemma(ofGap: check.gapId))
        if let recall = check.recall {
            let ok = viewer.answerWord(rank: r, recall: true)
            model.answerRecallCheck(item, typed: ok ? recall.answer : Self.wrongAnswer, now: now)
            return (true, ok)
        }
        guard !check.options.isEmpty else { return (false, false) }
        let ok = viewer.answerWord(rank: r, recall: false)
        model.answerQuickCheck(item, optionIndex: ok ? check.correctIndex : (check.correctIndex + 1) % check.options.count, now: now)
        return (true, ok)
    }

}

// MARK: - Comprehension checks

/// FE-12: the synthetic comprehension-check source: a meaning-style check on the
/// item just watched, with token options (no target-language text, no concept).
nonisolated enum SimChecks {
    static let prefix = "simcheck:"
    static let source = FeedComprehensionCheckSource { item, level in
        let check = FeedQuickCheck(gapId: "\(prefix)\(item.id)", french: "sim-check",
                                   options: ["sim-a", "sim-b", "sim-c"], correctIndex: 0)
        return FeedItem(id: "\(prefix)\(item.id)", kind: .quickCheck, topic: .learning, level: level,
                        title: "sim-check", source: FeedSource(creator: "Okiri", platform: .okiri, url: nil),
                        quickCheck: check)
    }
}

// MARK: - Metrics

/// Everything FE-1 measures for one run (one archetype, language, mode, seed).
struct SimMetrics: Sendable {
    let archetype: SimArchetype
    let languageCode: String
    let mode: SimCandidateSource.Mode
    let seed: UInt64
    let days: Int
    let sessions: Int

    // Shares
    let mediaShareMin: Double
    let mediaShareMean: Double
    let learningShareMean: Double
    /// The engine's level for the learner at the first and last session.
    let engineLevels: (first: CEFRLevel?, last: CEFRLevel?)
    /// Whether the store read Watching as unlocked at the end (it shapes today's level fit).
    let watchingUnlocked: Bool
    /// Per session: learning share and the engine's level then.
    let learningShares: [(share: Double, level: CEFRLevel)]
    let newsShare: Double
    /// News cards among the first page (12 content cards) of session 1 (§1.1's crowding check).
    let newsInFirstPage: Int
    let contentCards: Int
    let emptySessions: Int
    let conceptCardsShown: Int

    // Comprehensibility (video impressions)
    let videoImpressions: Int
    let comfortShare: Double
    let belowFloorShare: Double
    let comprehensibleMinutesPerSession: Double

    // Taste
    let tasteRecallSession1To15: Double
    let tasteRecallFromSession3: Double?
    let tasteRecallBySession: [Double]
    /// First session (1-based) whose content is ≥ 10% the hidden interest.
    let hiddenInterestHitSession: Int?
    let exploringLines: Int

    // Diversity
    let distinctNodesPer20Min: Int?
    let distinctNodesPer20Mean: Double?
    let creatorRepeatsWithin4: Int
    let creatorGiniMax: Double
    let longestDomainRun: Int

    // Mastery and vocabulary
    let evidenceByKindPerSession: [MasteryEvidenceKind: Double]
    let provenNew: Int
    let provenPer14Days: Double
    let certNeedOpened: Int
    let certNeedFilled: Int
    let lessonsRun: Int
    let learnedWordsPerWeek: Double

    // Negative experience
    let tooHardRate: Double
    let fastSkipRate: Double
    let notInterestedRate: Double

    // Cost
    let composeMillisMean: Double
    let composeMillisMax: Double
    /// FE-11: per-swipe recomposes (the main-actor path), ms: mean and count.
    let recomposeMillisMean: Double
    let recomposes: Int
    /// FE-15: core lemmas (the track's) proven per sim week, and the pack and review cards shown.
    let coreLemmasProvenPerWeek: Double
    let packCards: Int
    let packReviews: Int
    /// FE-22/FE-11: the follow items the engine could serve at the start of each session that began with follows.
    let followSupplies: [Int]
    let fetchesPerSession: Double

    // Flow (FE-12)
    /// Content cards inside ease-off windows, and how many were stretch or harder.
    let easeWindowContent: Int
    let easeWindowAboveComfort: Int
    /// Cruising moments with a stretch card available, and how many got one within the window.
    let cruiseMoments: Int
    let cruiseHits: Int
    /// Comprehension checks shown, those right after a fast skip, the most in one session.
    let checksShown: Int
    let checksAfterFastSkip: Int
    let checksMaxPerSession: Int
    /// Checks per watched (not fast-skipped) stretch item and comfort (or unknown-zone) item.
    let checkRateStretch: Double?
    let checkRateComfort: Double?
    /// The flow controller's own session success rate, mean over sessions.
    let flowSuccessMean: Double?
    let flowOutcomes: [(successes: Int, total: Int)]
    let easeTriggers: Int
    /// Content cards per zone (the stub estimate; most v1 videos have none).
    let zoneShares: [String: Double]

    // Follows (FE-22) and tailoring (no engine support yet: FE-23)
    let followIntents: Int
    /// Follows made through the engine.
    let follows: Int
    /// Share of content from follows over the sessions that began with follows and at least
    /// `SimFollows.needed` followed cards the engine could serve (the gate's "whenever unseen
    /// follow items exist": enough of them to fill the share over the session).
    let followShare: Double?
    let followSessions: Int
    let asksShown: Int
    let asksInFirst6Cards: Int
    let profileCompletenessDay7: Double?

    /// Share of these content cards whose node is one of `top`.
    static func recall(_ content: [SimCardRecord], top: Set<Int>) -> Double {
        guard !content.isEmpty else { return 0 }
        return Double(content.filter { $0.node.map(top.contains) ?? false }.count) / Double(content.count)
    }

    /// Gini coefficient of positive counts (0 = even, → 1 = concentrated).
    static func gini(_ counts: [Int]) -> Double {
        let xs = counts.filter { $0 > 0 }.map(Double.init)
        guard xs.count > 1 else { return 0 }
        let mean = xs.reduce(0, +) / Double(xs.count)
        var sum = 0.0
        for a in xs { for b in xs { sum += abs(a - b) } }
        return sum / (2 * Double(xs.count * xs.count) * mean)
    }

    @MainActor
    init(_ sim: FeedSimulation) {
        archetype = sim.archetype
        languageCode = sim.config.language.code
        mode = sim.config.mode
        seed = sim.config.seed
        days = sim.config.days
        let sessions = sim.sessions
        self.sessions = sessions.count
        let shares = sessions.map { $0.mediaShare }
        mediaShareMin = shares.min() ?? 1
        mediaShareMean = shares.isEmpty ? 1 : shares.reduce(0, +) / Double(shares.count)
        learningShares = sessions.map { ($0.learningShare, $0.engineLevel) }
        engineLevels = (sessions.first?.engineLevel, sessions.last?.engineLevel)
        watchingUnlocked = sim.store.readiness(for: .watching) == .unlocked
        learningShareMean = learningShares.isEmpty ? 0 : learningShares.map(\.share).reduce(0, +) / Double(learningShares.count)
        let content = sessions.flatMap { $0.content }
        contentCards = content.count
        newsShare = content.isEmpty ? 0 : Double(content.filter { $0.kind == .news }.count) / Double(content.count)
        emptySessions = sessions.filter { $0.content.isEmpty }.count
        newsInFirstPage = sessions.first.map { $0.content.prefix(Tuning.feedPageSize).filter { $0.kind == .news }.count } ?? 0
        let allCards: [SimCardRecord] = sessions.flatMap { $0.cards }
        conceptCardsShown = allCards.filter { (card: SimCardRecord) -> Bool in
            if card.kind == .microLesson || card.kind == .quickCheck { return true }
            return card.kind == .speakPrompt && card.proving
        }.count

        let videos = content.filter { $0.kind.isVideo && $0.reaction != nil }
        videoImpressions = videos.count
        comfortShare = videos.isEmpty ? 0 : Double(videos.filter { $0.reaction?.coverageClass == .comfort }.count) / Double(videos.count)
        belowFloorShare = videos.isEmpty ? 0 : Double(videos.filter { ($0.reaction?.fit ?? 0) <= 0 }.count) / Double(videos.count)
        let comprehensibleSeconds = videos.filter { ($0.reaction?.fit ?? 0) >= 0.8 && !($0.reaction?.fastSkip ?? true) }
            .map { ($0.reaction?.fraction ?? 0) * $0.playSeconds }.reduce(0, +)
        comprehensibleMinutesPerSession = sessions.isEmpty ? 0 : comprehensibleSeconds / 60 / Double(sessions.count)

        let top = Set(sim.viewer.topNodes(3))
        let first = sessions.first.map { Array($0.content.prefix(15)) } ?? []
        tasteRecallSession1To15 = Self.recall(first, top: top)
        let later = sessions.dropFirst(2).flatMap { $0.content }
        tasteRecallFromSession3 = later.isEmpty ? nil : Self.recall(later, top: top)
        tasteRecallBySession = sessions.map { Self.recall($0.content, top: top) }
        let hidden = sim.viewer.hiddenNode
        hiddenInterestHitSession = sessions.firstIndex { s in
            !s.content.isEmpty && Double(s.content.filter { $0.node == hidden }.count) / Double(s.content.count) >= 0.10
        }.map { $0 + 1 }
        exploringLines = content.filter { $0.why == FeedReason.exploring.line(language: sim.config.language, kind: $0.kind) }.count

        // Diversity: windows of 20 content cards, creator spacing, Gini per 100, domain runs.
        let nodes = content.compactMap { $0.node }
        var distinct: [Int] = []
        var start = 0
        while start + 20 <= nodes.count {
            distinct.append(Set(nodes[start..<(start + 20)]).count)
            start += 20
        }
        distinctNodesPer20Min = distinct.min()
        distinctNodesPer20Mean = distinct.isEmpty ? nil : Double(distinct.reduce(0, +)) / Double(distinct.count)
        var repeats = 0
        var longestRun = 0
        for s in sessions {
            let creators = s.content.map { $0.creator }
            for (i, c) in creators.enumerated() where c != nil {
                if creators[max(0, i - 3)..<i].contains(c) { repeats += 1 }
            }
            var run = 0
            var last: Int? = nil
            for d in s.content.map({ $0.domain }) {
                run = (d != nil && d == last) ? run + 1 : 1
                last = d
                longestRun = max(longestRun, run)
            }
        }
        creatorRepeatsWithin4 = repeats
        longestDomainRun = longestRun
        let creatorsInOrder = content.compactMap { $0.creator }
        var giniMax = 0.0
        var block = 0
        repeat {
            let slice = creatorsInOrder[min(block, creatorsInOrder.count)..<min(block + 100, creatorsInOrder.count)]
            var counts: [Int: Int] = [:]
            for c in slice { counts[c, default: 0] += 1 }
            giniMax = max(giniMax, Self.gini(Array(counts.values)))
            block += 100
        } while block < creatorsInOrder.count
        creatorGiniMax = giniMax

        // Mastery and vocabulary.
        let learning = sessions.flatMap { $0.cards }.filter { $0.isLearning }
        var evidence: [MasteryEvidenceKind: Double] = [:]
        for kind in MasteryEvidenceKind.allCases {
            let n = learning.filter { $0.evidence.contains(kind) }.count
            evidence[kind] = sessions.isEmpty ? 0 : Double(n) / Double(sessions.count)
        }
        evidenceByKindPerSession = evidence
        let provenEnd = sim.provenByDay.last ?? sim.provenAtStart
        provenNew = provenEnd.subtracting(sim.provenAtStart).count
        provenPer14Days = sim.config.days > 0 ? Double(provenNew) * 14 / Double(sim.config.days) : 0
        certNeedOpened = learning.filter { $0.proving }.count
        certNeedFilled = learning.filter { $0.proving && $0.answered && $0.correct }.count
        lessonsRun = sim.lessonsRun
        learnedWordsPerWeek = sim.config.days > 0 ? Double(sim.learnedWordsByDay.last ?? 0) * 7 / Double(sim.config.days) : 0

        // Negative experience.
        let reacted = content.compactMap { $0.reaction }
        let n = Double(max(1, reacted.count))
        tooHardRate = Double(reacted.filter { $0.tooHard }.count) / n
        fastSkipRate = Double(reacted.filter { $0.fastSkip }.count) / n
        notInterestedRate = Double(reacted.filter { $0.notInterested }.count) / n

        // Cost.
        let composes = sessions.flatMap { $0.composeMillis }
        composeMillisMean = composes.isEmpty ? 0 : composes.reduce(0, +) / Double(composes.count)
        composeMillisMax = composes.max() ?? 0
        let recomposeTimes = sessions.flatMap { $0.recomposeMillis }
        recomposes = recomposeTimes.count
        recomposeMillisMean = recomposeTimes.isEmpty ? 0 : recomposeTimes.reduce(0, +) / Double(recomposeTimes.count)
        coreLemmasProvenPerWeek = sim.config.days > 0 ? Double(sim.packs.provenServed) * 7 / Double(sim.config.days) : 0
        packCards = sim.packCardsShown
        packReviews = sim.packReviewsShown
        followSupplies = sessions.filter(\.followsAtStart).map(\.followItemsAtStart)
        fetchesPerSession = sessions.isEmpty ? 0 : Double(sessions.map { $0.fetches }.reduce(0, +)) / Double(sessions.count)

        // Flow (FE-12): the controller's windows judged against what was shown.
        var easeContent = 0, easeAbove = 0, cruiseN = 0, cruiseHit = 0
        var checks = 0, checksSkip = 0, checksMax = 0
        var stretchSeen = 0, stretchChecked = 0, comfortSeen = 0, comfortChecked = 0
        for s in sessions {
            let byPosition = Dictionary(s.cards.map { ($0.position, $0) }, uniquingKeysWith: { a, _ in a })
            for (w, window) in s.flowWindows.enumerated() {
                let shown = window.range.compactMap { byPosition[$0] }
                guard shown.count == window.range.count else { continue }
                // A later ease-off may rightly take a slipped-in stretch card back out.
                if window.bias == .stretch, s.flowWindows[(w + 1)...].contains(where: {
                    $0.bias == .ease && $0.range.overlaps(window.range)
                }) { continue }
                switch window.bias {
                case .ease:
                    for card in shown where card.isContent {
                        easeContent += 1
                        if card.zone == .stretch || card.zone == .hard { easeAbove += 1 }
                    }
                case .stretch:
                    guard window.stretchAvailable else { continue }
                    cruiseN += 1
                    if shown.contains(where: { $0.isContent && $0.zone == .stretch }) { cruiseHit += 1 }
                case .neutral:
                    break
                }
            }
            var inSession = 0
            for (i, card) in s.cards.enumerated() {
                if card.isComprehensionCheck {
                    checks += 1
                    inSession += 1
                    if i > 0, s.cards[i - 1].reaction?.fastSkip == true { checksSkip += 1 }
                }
                guard card.isContent, let reaction = card.reaction, !reaction.fastSkip else { continue }
                let checked = i + 1 < s.cards.count && s.cards[i + 1].isComprehensionCheck
                if card.zone == .stretch {
                    stretchSeen += 1
                    if checked { stretchChecked += 1 }
                } else if card.zone != .hard {
                    comfortSeen += 1
                    if checked { comfortChecked += 1 }
                }
            }
            checksMax = max(checksMax, inSession)
        }
        easeWindowContent = easeContent
        easeWindowAboveComfort = easeAbove
        cruiseMoments = cruiseN
        cruiseHits = cruiseHit
        checksShown = checks
        checksAfterFastSkip = checksSkip
        checksMaxPerSession = checksMax
        checkRateStretch = stretchSeen == 0 ? nil : Double(stretchChecked) / Double(stretchSeen)
        checkRateComfort = comfortSeen == 0 ? nil : Double(comfortChecked) / Double(comfortSeen)
        let successes = sessions.compactMap(\.flowSuccess)
        flowSuccessMean = successes.isEmpty ? nil : successes.reduce(0, +) / Double(successes.count)
        flowOutcomes = sessions.map(\.flowOutcomes)
        easeTriggers = sessions.map(\.easeTriggers).reduce(0, +)
        var zoneCounts: [String: Int] = [:]
        for card in content { zoneCounts[card.zone?.rawValue ?? "unknown", default: 0] += 1 }
        zoneShares = zoneCounts.mapValues { Double($0) / Double(max(1, content.count)) }

        // Follows (FE-22): intents become follows; the share is measured where follow items exist.
        followIntents = sim.viewer.followIntents.count
        follows = SimFollows.followedCreators(store: sim.store, language: sim.config.language.code).count
        let qualifying = sessions.filter { $0.followsAtStart && $0.followItemsAtStart >= SimFollows.needed(cards: sim.config.cardsPerSession) }
        let followContent = qualifying.flatMap(\.content)
        followSessions = qualifying.count
        followShare = sim.config.mode == .v2Quotas && !followContent.isEmpty
            ? Double(followContent.filter(\.followed).count) / Double(followContent.count) : nil
        let asks = SimAsks.counts(sessions)   // FE-23
        asksShown = asks.shown
        asksInFirst6Cards = asks.early
        profileCompletenessDay7 = sim.completenessByDay.count >= 7 ? sim.completenessByDay[6] : nil
    }
}

// MARK: - Report

enum SimReport {
    static func pct(_ x: Double?) -> String { x.map { String(format: "%5.1f%%", $0 * 100) } ?? "   n/a" }
    static func num(_ x: Double?, _ digits: Int = 2) -> String { x.map { String(format: "%.\(digits)f", $0) } ?? "n/a" }

    /// A fixed-width table: one row per run.
    static func table(_ rows: [SimMetrics], title: String) -> String {
        func pad(_ s: String, _ w: Int) -> String { s.count >= w ? s : s + String(repeating: " ", count: w - s.count) }
        var lines = ["=== \(title) ==="]
        lines.append([pad("#  archetype", 34), pad("lang", 4), pad("lvl", 5), pad("media min/mean", 15), pad("learn", 6),
                      pad("news", 6), pad("comfort", 7), pad("<floor", 7), pad("recall s1/s3+", 14),
                      pad("hidden", 6), pad("nodes/20", 9), pad("gini", 5), pad("domRun", 6),
                      pad("ev rec/rcl/prd", 15), pad("proven", 6), pad("cert o/f", 8),
                      pad("tooHard", 7), pad("fskip", 6), pad("ms", 6), pad("fetch", 5)].joined(separator: " "))
        for m in rows {
            let spec = m.archetype.spec
            let ev = [MasteryEvidenceKind.recognition, .recall, .productive]
                .map { num(m.evidenceByKindPerSession[$0], 1) }.joined(separator: "/")
            let lvl = "\(m.engineLevels.first?.rawValue ?? "-")>\(m.engineLevels.last?.rawValue ?? "-")\(m.watchingUnlocked ? "" : "*")"
            lines.append([pad("\(spec.number) \(spec.label)", 34), pad(m.languageCode, 4), pad(lvl, 5),
                          pad("\(pct(m.mediaShareMin))/\(pct(m.mediaShareMean))", 15), pad(pct(m.learningShareMean), 6),
                          pad(pct(m.newsShare), 6), pad(pct(m.comfortShare), 7), pad(pct(m.belowFloorShare), 7),
                          pad("\(pct(m.tasteRecallSession1To15))/\(pct(m.tasteRecallFromSession3))", 14),
                          pad(m.hiddenInterestHitSession.map(String.init) ?? "never", 6),
                          pad(m.distinctNodesPer20Mean.map { num($0, 1) } ?? "n/a", 9), pad(num(m.creatorGiniMax), 5),
                          pad(String(m.longestDomainRun), 6), pad(ev, 15), pad(String(m.provenNew), 6),
                          pad("\(m.certNeedOpened)/\(m.certNeedFilled)", 8), pad(pct(m.tooHardRate), 7),
                          pad(pct(m.fastSkipRate), 6), pad(num(m.composeMillisMean, 1), 6),
                          pad(num(m.fetchesPerSession, 1), 5)].joined(separator: " "))
        }
        lines.append("lvl: the engine's level for the learner, first > last session (* = Watching still locked: today's ranker then weighs level fit ×\(Tuning.feedPreUnlockLevelWeightMultiplier) and unknown-level videos at \(Tuning.feedUnknownLevelFitBeforeUnlock))")
        return lines.joined(separator: "\n")
    }

    /// Means over rows (for the plan's baseline section).
    static func mean(_ rows: [SimMetrics], _ value: (SimMetrics) -> Double?) -> Double? {
        let xs = rows.compactMap(value)
        return xs.isEmpty ? nil : xs.reduce(0, +) / Double(xs.count)
    }
}

// MARK: - Shared worlds

/// Catalogues are deterministic and read-only: built once per language and seed.
enum SimWorld {
    static let catalogueSeed: UInt64 = 20_261_207
    static let french = SyntheticCatalogue(language: .french, seed: catalogueSeed)
    static let synthetic = SyntheticCatalogue(language: .synthetic(), seed: catalogueSeed)

    static func catalogue(for language: TargetLanguageConfig) -> SyntheticCatalogue {
        language.code == french.language.code ? french : (language.code == synthetic.language.code
            ? synthetic : SyntheticCatalogue(language: language, seed: catalogueSeed))
    }

    /// Run one archetype and measure it.
    @MainActor
    static func run(_ archetype: SimArchetype, config: SimRunConfig) async -> SimMetrics {
        let sim = FeedSimulation(archetype: archetype, catalogue: catalogue(for: config.language), config: config)
        await sim.run()
        return SimMetrics(sim)
    }
}
