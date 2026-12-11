//
//  FeedRanker.swift
//  Okiri
//
//  Scores and composes the For You feed. Pure and seeded: candidates, the
//  learner's taste and level in; an ordered page of cards out.
//
//  Score = the value model's V (`FeedScorer`, FE-10: engagement predicted from
//  taste and comprehensibility, the learning value, freshness), plus a seeded
//  tie-breaking jitter. Composition then
//   • drops hidden kinds, muted topics and creators, and cards already seen
//     (seen cards come back, oldest first, only when the page would otherwise
//     hold fewer than `Tuning.feedMinimumContentCards` — a key-less feed is
//     never empty);
//   • never repeats a creator within `Tuning.feedCreatorSpacing` content cards
//     and never runs more than `Tuning.feedMaxKindRun` of one kind, relaxing
//     the kind run only when every remaining candidate would break it;
//   • inserts a quick check every `Tuning.feedQuickCheckEvery` content cards
//     (when the learner has eligible words) and a speaking prompt every
//     `Tuning.feedSpeakPromptEvery`;
//   • pins the Today card first, once per feed (pass 2), and inserts a micro
//     lesson every `Tuning.feedMicroLessonEvery` and a progress card every
//     `Tuning.feedProgressEvery` content cards. At most one insert follows a
//     content card (a proving card first — D6 — then the most overdue of those
//     due), and inserts never exceed
//     `Tuning.feedMaxInsertShare` of the content shown: For you stays mostly
//     media at every level, beginners included.
//  Each card gets a one-line English "why" from the reason that won its score.
//
//  FE-12: given a `FeedSlotPlan`, the per-kind cadences give way to the session
//  mix and the learning-slot planner (`FeedFlow`, `LearningSlotPlanner`): a
//  learning slot opens whenever learning cards fall behind the mix's share of
//  every card, the planner picks the card, and each content slot asks for a
//  comprehension zone (comfort, or stretch at its share; comfort while the flow
//  controller eases off), the zone relaxing before any other rule. Creator
//  spacing is never relaxed to re-serve seen cards; only the very first card of
//  an otherwise empty feed, or a feed's first page whose fresh cards all come
//  from one creator, may break it. Without a plan the pass-2 cadences still
//  apply.
//
//  FE-10: every content card is scored by the value model (`FeedScorer`): the
//  engagement predictions from taste (FE-9) and comprehensibility f(c) (FE-6),
//  the learning value, freshness. One scorer per compose, so the vocabulary and
//  taste snapshots are read once. The per-candidate exploration roll is gone
//  (exploration moves to FE-11's slots); a seeded jitter only breaks ties.
//  Candidates estimated ineligible (f below `Tuning.feedStretchMinFit`) wait
//  behind the rest, like seen cards, unless "Stretch me" is on.
//

import Foundation

// MARK: - Gate

/// Whether the feed is open. Owner decision (`Tuning.feedOpenBeforeWatchingUnlock`):
/// open from day one, leaning on level-appropriate content until Watching unlocks.
nonisolated enum FeedGate {
    static func isOpen(watchingUnlocked: Bool) -> Bool {
        Tuning.feedOpenBeforeWatchingUnlock || watchingUnlocked
    }
}

// MARK: - Reason

/// Why a card is in the feed.
nonisolated enum FeedReason: Hashable, Sendable {
    case topic(FeedTopic)
    case atLevel(CEFRLevel)
    case stretch(CEFRLevel)
    case fresh
    case trending
    case news
    case exploring
    case savedWord
    case metWord
    case speaking
    case today
    case microLesson
    case progress
    /// A learning card that proves a concept under the mastery rule (D6).
    case proving
    /// A Talk or Text scene (pass 3).
    case scene
    /// A skill proven before that slipped: back as a refresher, never as a loss
    /// (pass 3, "Mastery can go backwards; the level can't").
    case refresher
    /// FE-10: a neighbour of what the learner likes (the server's adjacent source).
    case adjacent(FeedTopic)
    /// FE-10: above the comfort window: an easy win at the learner's level.
    case easyWin
    /// FE-10: holds words the learner is learning.
    case wordsYoureLearning
    /// FE-10: holds this many of the core band's words not yet proven.
    case coreWords(Int)
    /// FE-10: popular with learners at this level (the server's trending source).
    case trendingAtLevel(CEFRLevel)
    /// FE-10: a news summary from the learner's news mix.
    case newsPreference(FeedNewsBucket)
    /// Wave 5: a reverse video: something the learner may already know, with target-language subtitles.
    case familiarWithSubtitles

    /// The "Why you're seeing this" line (English UI copy).
    func line(language: FeedLanguage, kind: FeedKind) -> String {
        switch self {
        case .topic(let topic):
            return "You've been enjoying \(topic.label.lowercased()) lately"
        case .atLevel(let level):
            return "Pitched at your level (\(level.rawValue))"
        case .stretch(let level):
            return "A step above your level (\(level.rawValue)), because you asked to be stretched"
        case .fresh:
            return kind == .news ? "Fresh in \(language.displayName) news" : "New from \(language.regionName)"
        case .trending:
            return "Trending in \(language.regionName) right now"
        case .news:
            return "\(language.displayName) news to read in a minute"
        case .exploring:
            return "Something new, to see if you like it"
        case .savedWord:
            return "A word you saved, to keep it fresh"
        case .metWord:
            return "A word from your lessons, to keep it fresh"
        case .speaking:
            return "Say it out loud: speaking makes words stick"
        case .today:
            return "Your day at a glance"
        case .microLesson:
            return "A one-minute lesson on a skill you're working on"
        case .progress:
            return "A look at how far you've come"
        case .proving:
            return "A skill you're close to mastering: show you've got it"
        case .scene:
            return "A short scene to use what you're learning"
        case .refresher:
            return "A skill you've learned before, back for a quick refresh"
        case .adjacent(let topic):
            return "More like what you enjoy: \(topic.label.lowercased())"
        case .easyWin:
            return "An easy win at your level"
        case .wordsYoureLearning:
            return "Uses words you're learning"
        case .coreWords(let count):
            return count == 1 ? "Has one of the most common words you haven't proven yet"
                : "Has \(count) of the most common words you haven't proven yet"
        case .trendingAtLevel(let level):
            return "Popular with \(level.rawValue) learners this week"
        case .familiarWithSubtitles:
            return "Something you may know, with \(language.displayName) subtitles"
        case .newsPreference(let bucket):
            switch bucket {
            case .intl: return "World news, in \(language.displayName)"
            case .country: return "News from your country, in \(language.displayName)"
            case .interests: return "News on what you're into, in \(language.displayName)"
            }
        }
    }
}

// MARK: - Context and state

nonisolated struct FeedRankContext: Sendable {
    var level: CEFRLevel
    var taste: FeedTaste
    var now: Date
    var watchingUnlocked: Bool
    var language: FeedLanguage
    /// FE-10: what the scorer reads once per recompose (taste and vocabulary snapshots,
    /// lexical profiles, the coefficients). Nil: the level-1 taste and the level prior.
    var scoring: FeedScoringInputs? = nil
    /// FE-15: the first session's script (content id → rank, lower first): scripted cards go
    /// before the value order; every composition rule still applies.
    var scriptRank: [String: Int]? = nil
    /// Context signals (wave 4): added to a content card's value per kind (this learner's habits
    /// in this context, the connection, a moving vehicle). Empty = neutral.
    var kindBias: [FeedKind: Double] = [:]
    var declaredInterests: Set<FeedTopic> = []
}

/// What composition carries from one page to the next, so spacing and insert
/// cadence hold across page boundaries.
nonisolated struct FeedCadence: Hashable, Sendable {
    /// Content cards since the last quick check.
    var sinceQuickCheck: Int = 0
    /// Content cards since the last speaking prompt.
    var sinceSpeakPrompt: Int = 0
    /// Creator keys of the most recent content cards, oldest first.
    var recentCreators: [String] = []
    /// Kinds of the most recent content cards, oldest first.
    var recentKinds: [FeedKind] = []
    /// Content cards since the last micro lesson.
    var sinceMicroLesson: Int = 0
    /// Eligible videos composed since the last script exercise.
    var videosSinceScriptTeaching: Int = 0
    /// Content cards since the last progress card.
    var sinceProgress: Int = 0
    /// Content cards composed so far (the insert-share cap counts against it).
    var contentCards: Int = 0
    /// Inserted cards composed so far (Today excluded).
    var insertCards: Int = 0
    /// The Today card has been placed in this feed.
    var todayPlaced: Bool = false
    /// Content cards since the last Talk or Text scene (pass 3).
    var sinceScene: Int = 0
    /// FE-12: learning cards composed so far (quick checks, speaking prompts, micro
    /// lessons, scenes); the learning share counts them against every card.
    var learningCards: Int = 0
    /// FE-12: content cards composed in the stretch zone (the stretch share counts them).
    var stretchCards: Int = 0
    /// FE-12: the learning-slot planner's view of the session.
    var planner = LearningPlannerSession()
    /// FE-10: level-1 domains of the most recent content cards, oldest first (diversity).
    var recentTopics: [FeedTopic] = []
    /// FE-11: the composer's memory of the most recent content cards (node, domain, coverage
    /// class, sensitive, followed, exploration, news), oldest first, for the window rules.
    var recentMarks: [FeedComposerMark] = []
    /// FE-11: news cards composed so far (the news share counts them against content).
    var newsCards: Int = 0
    /// FE-11: exploration slots filled so far.
    var explorationCards: Int = 0
}

nonisolated struct FeedScore: Hashable, Sendable {
    let total: Double
    let reason: FeedReason
    /// FE-10: the value model's breakdown (nil only for scores made outside the scorer).
    var value: FeedValue? = nil
}

nonisolated struct FeedComposition: Sendable {
    /// The page, content and inserts in display order, each with its `why`.
    let items: [FeedItem]
    let cadence: FeedCadence
    /// FE-11: each placed content card's mark for the composer's window rules (by id).
    var marks: [String: FeedComposerMark] = [:]
    /// Engine v3: what the composer knew when it placed each content card (by id).
    var decisions: [String: FeedSlotDecision] = [:]
}

// MARK: - Ranker

nonisolated struct FeedRanker {
    private var rng: LessonRandom

    /// A seed makes every roll reproducible (tests); nil uses the system generator.
    init(seed: UInt64?) {
        rng = LessonRandom(seed: seed)
    }

    // MARK: Scoring

    /// The deterministic part of a card's score and the reason that won it: the value
    /// model (`FeedScorer`, FE-10). Builds a scorer for this one call; `compose`
    /// builds one per page.
    static func baseScore(_ item: FeedItem, context: FeedRankContext) -> FeedScore {
        baseScore(item, scorer: FeedScorer(context: context))
    }

    static func baseScore(_ item: FeedItem, scorer: FeedScorer) -> FeedScore {
        let value = scorer.value(item)
        return FeedScore(total: value.total, reason: value.reason, value: value)
    }

    /// The full score: the value plus a seeded jitter that only breaks near-ties.
    /// (FE-10: the per-candidate exploration roll is gone; FE-11 reserves slots.)
    mutating func score(_ item: FeedItem, scorer: FeedScorer) -> FeedScore {
        let base = Self.baseScore(item, scorer: scorer)
        let jitter = Double.random(in: 0..<1, using: &rng) * Tuning.feedRankJitter
        return FeedScore(total: base.total + jitter, reason: base.reason, value: base.value)
    }

    mutating func score(_ item: FeedItem, context: FeedRankContext) -> FeedScore {
        score(item, scorer: FeedScorer(context: context))
    }

    // MARK: Composition

    /// FE-11: a scored candidate with the facts the composition rules read.
    private typealias Ranked = FeedComposerCandidate

    /// Compose one page of at most `maxContent` content cards plus inserts.
    /// `excluding` holds ids already in the feed this session. `today` is pinned
    /// first unless the cadence says it was already placed; progress cards the
    /// learner has seen never come back.
    mutating func compose(candidates: [FeedItem],
                          quickChecks: [FeedItem],
                          speakPrompts: [FeedItem],
                          context: FeedRankContext,
                          cadence: FeedCadence = FeedCadence(),
                          maxContent: Int = Tuning.feedPageSize,
                          excluding: Set<String> = [],
                          today: FeedItem? = nil,
                          microLessons: [FeedItem] = [],
                          progress: [FeedItem] = [],
                          scenes: [FeedItem] = [],
                          plan: FeedSlotPlan? = nil,
                          follows: FollowShare? = nil,
                          scriptTeaching: FeedItem? = nil,
                          afterContent: Bool = false) -> FeedComposition {
        let taste = context.taste
        var unique = Set<String>()
        let allowed = candidates
            .filter { $0.kind.isContent && taste.allows($0) && !excluding.contains($0.id) && unique.insert($0.id).inserted }
        // FE-11: sorted through their indices (a card is a large value; moving 200 of them costs).
        let pool = allowed.indices.sorted { allowed[$0].id < allowed[$1].id }.map { allowed[$0] }
        let seenIds = Set(taste.recentlySeen)   // FE-11: one set per compose (the list is long)
        // Seen cards come back least-recently seen first (one map per compose).
        let seenOrder = Dictionary(taste.recentlySeen.enumerated().map { ($1, $0) }, uniquingKeysWith: { a, _ in a })

        // FE-10: one scorer per page (one vocabulary and one taste snapshot).
        let scorer = FeedScorer(context: context,
                                needsVocabulary: !(context.scoring?.profiles.isEmpty ?? true) || pool.contains { $0.lex != nil })
        var unseen: [Ranked] = []
        var seen: [Ranked] = []
        var ineligible: [Ranked] = []
        let holdBack = Tuning.feedValueHoldsBackIneligible && !taste.stretch
        // Engine v3: one draw from each domain's posterior per compose (exploration by posterior).
        let exploreDraws: [Int: Double] = Tuning.feedExploreByPosterior
            ? (scorer.taste?.domainSamples(using: &rng) ?? [:]) : [:]
        for item in pool {
            // Engine v3: with the slot's own draw (`FeedComposer.nextChoice`) the order is the
            // value's, with no jitter: the draw is the only randomness, and it is logged.
            var scored = Tuning.feedChoiceSampled ? Self.baseScore(item, scorer: scorer) : score(item, scorer: scorer)
            if let bias = context.kindBias[item.kind], bias != 0 {   // context signals
                scored = FeedScore(total: scored.total + bias, reason: scored.reason, value: scored.value)
            }
            // FE-11: the facts the composition rules read (node, domain, class, follows, explore).
            let facts = FeedComposer.facts(for: item, value: scored.value, tree: scorer.tree, taste: scorer.taste,
                                           followed: follows?.isFollowed(item) ?? false, exploreDraws: exploreDraws)
            let zone: FeedSlotZone? = plan.flatMap { plan in
                plan.zonesFromScorer ? (scored.value?.zone ?? plan.zones.zone(for: item)) : plan.zones.zone(for: item)
            }
            let ranked = Ranked(item: item, score: scored, zone: zone, facts: facts)
            if seenIds.contains(item.id) {
                seen.append(ranked)
            } else if holdBack, ranked.score.value?.comprehension.coverageClass == .ineligible {
                ineligible.append(ranked)
            } else {
                unseen.append(ranked)
            }
        }
        func byScore(_ a: Ranked, _ b: Ranked) -> Bool {
            a.score.total != b.score.total ? a.score.total > b.score.total : a.item.id < b.item.id
        }
        unseen = unseen.indices.sorted { byScore(unseen[$0], unseen[$1]) }.map { unseen[$0] }
        ineligible = ineligible.indices.sorted { byScore(ineligible[$0], ineligible[$1]) }.map { ineligible[$0] }
        if let script = context.scriptRank, !script.isEmpty {
            // FE-15: the first session's order first (stable: the value order breaks ties).
            unseen = unseen.enumerated().sorted { a, b in
                let ra = script[a.element.item.id] ?? Int.max, rb = script[b.element.item.id] ?? Int.max
                return ra != rb ? ra < rb : a.offset < b.offset
            }.map(\.element)
        }
        seen.sort { (seenOrder[$0.item.id] ?? 0) < (seenOrder[$1.item.id] ?? 0) }

        var quickPool = Self.insertPool(quickChecks, kind: .quickCheck, taste: taste, excluding: excluding, seen: seenIds, seenOrder: seenOrder)
        var speakPool = Self.insertPool(speakPrompts, kind: .speakPrompt, taste: taste, excluding: excluding, seen: seenIds, seenOrder: seenOrder)
        var microPool = Self.insertPool(microLessons, kind: .microLesson, taste: taste, excluding: excluding, seen: seenIds, seenOrder: seenOrder)
            .filter { $0.scriptTeaching == nil }
        var scriptCard = scriptTeaching.flatMap { card in
            card.kind == .microLesson && card.scriptTeaching != nil
                && card.scriptTeachingScope?.targetCode == context.language.code
                && taste.allows(card) && !excluding.contains(card.id) ? card : nil
        }
        var progressPool = Self.insertPool(progress, kind: .progress, taste: taste, excluding: excluding, seen: seenIds, seenOrder: seenOrder)
            .filter { !seenIds.contains($0.id) }
        // Talk and Text scenes share one slot (pass 3), each kind hideable on its own.
        var scenePool = Self.interleave(Self.insertPool(scenes, kind: .talkScene, taste: taste, excluding: excluding, seen: seenIds, seenOrder: seenOrder),
                                        Self.insertPool(scenes, kind: .textScene, taste: taste, excluding: excluding, seen: seenIds, seenOrder: seenOrder))

        var state = cadence
        var out: [FeedItem] = []
        var marks: [String: FeedComposerMark] = [:]
        var decisions: [String: FeedSlotDecision] = [:]
        var contentCount = 0
        let limit = max(0, maxContent)

        if !state.todayPlaced, let today, today.kind == .today, !excluding.contains(today.id) {
            out.append(today)
            state.todayPlaced = true
        }

        /// One insert may follow a content card while inserts stay under the share cap.
        func insertAllowed() -> Bool {
            Double(state.insertCards + 1) <= Tuning.feedMaxInsertShare * Double(state.contentCards)
        }

        // FE-12: the flow controller's ease-off and cruising carry into the page's first slots.
        var easeLeft = plan?.easeCards ?? 0
        var cruiseLeft = (plan?.cruising ?? false) ? 1 : 0
        var slotBias: FeedFlowBias {
            easeLeft > 0 ? .ease : (cruiseLeft > 0 ? .stretch : .neutral)
        }
        func wantedZone() -> FeedSlotZone? {
            guard let plan else { return nil }
            return FeedFlow.contentZone(stretchCards: state.stretchCards, contentCards: state.contentCards,
                                        mix: plan.mix, bias: slotBias)
        }

        /// FE-12: the learning slot is filled by the planner (build plan §2.7) from
        /// every learning card on offer; unseen cards first. Returns whether a card
        /// was placed.
        func placeLearningCard(_ plan: FeedSlotPlan) -> Bool {
            var session = state.planner
            session.bias = slotBias
            var offered: [(pool: Int, index: Int, candidate: LearningCardCandidate)] = []
            for (p, list) in [quickPool, speakPool, microPool, scenePool].enumerated() {
                for (i, item) in list.enumerated() {
                    if let candidate = LearningCardCandidate.from(item) { offered.append((p, i, candidate)) }
                }
            }
            let fresh = offered.filter { !seenIds.contains($0.candidate.id) }
            let tiers = fresh.isEmpty ? [offered] : [fresh, offered]
            for tier in tiers {
                guard let pick = LearningSlotPlanner.pick(tier.map(\.candidate), targets: plan.targets,
                                                          session: session, profile: plan.profile) else { continue }
                let chosen = tier[pick]
                let item: FeedItem
                switch chosen.pool {
                case 0: item = quickPool.remove(at: chosen.index); state.sinceQuickCheck = 0
                case 1: item = speakPool.remove(at: chosen.index); state.sinceSpeakPrompt = 0
                case 2: item = microPool.remove(at: chosen.index); state.sinceMicroLesson = 0
                default: item = scenePool.remove(at: chosen.index); state.sinceScene = 0
                }
                out.append(item)
                session.shown(chosen.candidate)
                state.planner = session
                state.insertCards += 1
                state.learningCards += 1
                return true
            }
            return false
        }

        func append(_ ranked: Ranked, slotPropensity: Double? = nil, decision: FeedSlotDecision? = nil) {
            var item = ranked.item
            let exploration = slotPropensity != nil
            // FE-11: an exploration slot says so honestly (the value read on the slot).
            let reason = exploration ? scorer.value(item, explorationSlot: true).reason : ranked.score.reason
            item.why = reason.line(language: context.language, kind: item.kind)
            FeedComposer.book(ranked, exploration: exploration, slotPropensity: slotPropensity, into: &state)
            marks[item.id] = state.recentMarks.last
            if let value = ranked.score.value {
                // Engine v3: what the composer knew when it placed the card (calibration, the decision log).
                var made = decision ?? FeedSlotDecision(value: value)
                made.value = value
                made.calibration = taste.calibration.logit(for: item.kind)
                made.loadBudget = scorer.loadBudget
                made.easing = slotBias == .ease
                decisions[item.id] = made
            }
            out.append(item)
            contentCount += 1
            state.recentCreators.append(item.source.creatorKey)
            state.recentKinds.append(item.kind)
            state.recentTopics.append(item.topic)
            let window = max(1, Tuning.feedValueDomainWindowCards)
            if state.recentTopics.count > window { state.recentTopics.removeFirst(state.recentTopics.count - window) }
            let keep = max(Tuning.feedCreatorSpacing, Tuning.feedMaxKindRun)
            if state.recentCreators.count > keep { state.recentCreators.removeFirst(state.recentCreators.count - keep) }
            if state.recentKinds.count > keep { state.recentKinds.removeFirst(state.recentKinds.count - keep) }
            state.sinceQuickCheck += 1
            state.sinceSpeakPrompt += 1
            state.sinceMicroLesson += 1
            if item.kind.isVideo, item.video != nil { state.videosSinceScriptTeaching += 1 }
            state.sinceProgress += 1
            state.sinceScene += 1
            state.contentCards += 1
            if plan != nil {
                if ranked.zone == .stretch {
                    state.stretchCards += 1
                    cruiseLeft = 0
                }
                easeLeft = max(0, easeLeft - 1)
            }
            insertAfterContent()
        }

        /// One insert may follow a content card (the one just placed, or — FE-11 — the last
        /// card of the feed before a recomposed tail).
        func insertAfterContent() {
            guard insertAllowed() else { return }
            if let plan, state.contentCards < plan.firstLearningAfter { return }   // FE-15
            if let card = scriptCard, state.videosSinceScriptTeaching >= Tuning.feedScriptTeachingEvery {
                out.append(card)
                scriptCard = nil
                state.videosSinceScriptTeaching = 0
                state.insertCards += 1
                state.learningCards += 1
                return
            }
            if let plan {
                // FE-12: one learning slot opens whenever the learning cards fall behind
                // the session mix's share of every card so far; progress cards keep their
                // own cadence in the slots the planner leaves.
                let counted = state.contentCards + state.insertCards
                if FeedFlow.learningSlotDue(learningCards: state.learningCards, counted: counted, share: plan.mix.learning),
                   placeLearningCard(plan) {
                    return
                }
                if Tuning.feedProgressEvery > 0, state.sinceProgress >= Tuning.feedProgressEvery, !progressPool.isEmpty {
                    out.append(progressPool.removeFirst())
                    state.sinceProgress = 0
                    state.insertCards += 1
                }
                return
            }
            // Of the inserts that are due (and have a card), the most overdue
            // relative to its own cadence goes first, so none starves while the
            // share cap holds the others back; ties go to quick check, speaking
            // prompt, micro lesson, progress, in that order.
            //
            // Proving cards (D6) win among the kinds that are due: a quick check,
            // Say-it or micro lesson that proves a concept close to mastery goes
            // before one that does not. Cadence and the share cap are untouched, so
            // the feed stays mostly media.
            var due: [(kind: FeedKind, overdue: Double, proving: Bool)] = []
            func consider(_ kind: FeedKind, since: Int, every: Int, next: FeedItem?) {
                guard every > 0, let next, since >= every else { return }
                due.append((kind, Double(since) / Double(every), next.proving != nil))
            }
            consider(.quickCheck, since: state.sinceQuickCheck, every: Tuning.feedQuickCheckEvery, next: quickPool.first)
            consider(.speakPrompt, since: state.sinceSpeakPrompt, every: Tuning.feedSpeakPromptEvery, next: speakPool.first)
            consider(.microLesson, since: state.sinceMicroLesson, every: Tuning.feedMicroLessonEvery, next: microPool.first)
            consider(.progress, since: state.sinceProgress, every: Tuning.feedProgressEvery, next: progressPool.first)
            consider(scenePool.first?.kind ?? .talkScene, since: state.sinceScene, every: Tuning.feedSceneEvery,
                     next: scenePool.first)
            var chosen: (kind: FeedKind, overdue: Double, proving: Bool)? = nil
            for entry in due {
                guard let best = chosen else { chosen = entry; continue }
                if entry.proving != best.proving {
                    if entry.proving { chosen = entry }
                } else if entry.overdue > best.overdue {
                    chosen = entry
                }
            }
            switch chosen?.kind {
            case .quickCheck?:
                out.append(quickPool.removeFirst())
                state.sinceQuickCheck = 0
            case .speakPrompt?:
                out.append(speakPool.removeFirst())
                state.sinceSpeakPrompt = 0
            case .microLesson?:
                out.append(microPool.removeFirst())
                state.sinceMicroLesson = 0
            case .progress?:
                out.append(progressPool.removeFirst())
                state.sinceProgress = 0
            case .talkScene?, .textScene?:
                out.append(scenePool.removeFirst())
                state.sinceScene = 0
            default:
                return
            }
            state.insertCards += 1
            if FeedFlow.isLearning(out[out.count - 1]) { state.learningCards += 1 }
        }

        // Creator spacing is not relaxed to fill a page (build plan §2.5). FE-1's defect:
        // once the unseen pool ran dry, the last resort re-served seen items from a few
        // creators back to back. Now a seen item never breaks the spacing (only the
        // very first card of an otherwise empty feed may), and fresh items break it only
        // on a feed's first page whose fresh cards all come from one creator (a
        // one-outlet fallback). Any other page ends early instead; the next fetch
        // brings other creators.
        func emptyFeed() -> Bool { contentCount == 0 && state.contentCards == 0 }
        let firstPage = state.contentCards == 0
        let unseenCreators = Set((unseen + ineligible).map { $0.facts.creatorKey }).count   // FE-11: keys worked out once
        let unseenCannotSpace = firstPage && unseenCreators <= 1
        // FE-11: the composer's rules (§2.5) and exploration slots (§2.4 item 6) replace
        // FE-10's page guards: the news share, the domain window (followed items at half
        // weight), the topic run, the level mix and the sensitive cap, relaxed in a fixed
        // order; creator spacing never.
        let composerContext = Self.composerContext(taste: scorer.taste, tree: scorer.tree, stretch: taste.stretch)
        // FE-22: the follow share (`FollowShare`) picks which candidates a slot looks at
        // first; every rule above still decides among them.
        var followShare = follows
        let scripted = context.scriptRank?.isEmpty == false
        let declaredInterests = scripted ? [] : context.declaredInterests
        // FE-11: a recomposed tail follows the locked cards; when the last of them is a content
        // card, a learning card that is due may open the tail (else it would be pushed back on
        // every swipe and never reach the learner).
        if afterContent && state.contentCards > 0 { insertAfterContent() }
        func nextUnseen() -> (choice: FeedComposerChoice, decision: FeedSlotDecision?)? {
            let explore = FeedComposer.isExplorationSlot(state, context: composerContext)
            let wantsFollow = followShare?.want == .follow
            // Engine v3: the ordinary slot's draw (one roll per slot, from the ranker's seeded generator).
            let roll = Double.random(in: 0..<1, using: &rng)
            var selected: FeedComposerChoice?
            var selectedPositions: [Int] = []
            func pick(_ positions: [Int]) -> Int? {
                guard !positions.isEmpty else { return nil }
                let subset = positions.count == unseen.count ? unseen : positions.map { unseen[$0] }
                let wanted = composerContext.bored && explore ? FeedSlotZone.comfort : wantedZone()
                guard let choice = FeedComposer.nextChoice(in: subset, state: state, wanted: wanted, context: composerContext,
                                              exploration: explore, lastResort: emptyFeed() || unseenCannotSpace,
                                              slotsLeft: limit - contentCount, zoneFirm: slotBias == .ease,
                                              declaredInterests: declaredInterests, scripted: scripted, roll: roll,
                                              exempt: { follows?.isFollowed($0) ?? false }) else { return nil }
                selected = choice
                selectedPositions = positions
                return positions[choice.index]
            }
            let index: Int?
            if let share = followShare {
                index = share.choose(among: unseen.map(\.item), pick: pick)
            } else {
                index = pick(Array(unseen.indices))
            }
            guard let index, let made = selected else { return nil }
            let chosen = unseen[index]
            guard let value = chosen.score.value else {
                return (FeedComposerChoice(index: index, slotPropensity: made.slotPropensity), nil)
            }
            // What the slot was, how likely this card was, and what else the draw could have taken.
            var decision = FeedSlotDecision(value: value)
            decision.candidates = max(1, made.eligible)
            decision.propensity = made.propensity
            if made.slotPropensity != nil {
                decision.slot = .explore
                // The chance this domain's posterior draw was the highest among the domains on offer.
                let posteriors = scorer.taste
                var samples: [String: Int] = [:]
                for position in selectedPositions where unseen[position].facts.explorable {
                    if let id = FeedSlotDecision.domainId(unseen[position].facts.domainKey) { samples[unseen[position].facts.domainKey] = id }
                }
                if Tuning.feedExploreByPosterior, let posteriors, chosen.facts.exploreDraw != nil, !samples.isEmpty {
                    let domain = FeedComposer.explorePropensity(of: chosen.facts.domainKey, among: made.exploreDomains) {
                        let drawn = posteriors.domainSamples(using: &rng)
                        return samples.mapValues { drawn[$0] ?? 0 }
                    }
                    decision.propensity = min(1, max(1e-6, domain * made.propensity))
                }
            } else if scripted {
                decision.slot = .script
            } else if wantsFollow, follows?.isFollowed(chosen.item) == true {
                decision.slot = .follow
            }
            decision.alternatives = made.alternatives.compactMap { alternative in
                guard selectedPositions.indices.contains(alternative.index) else { return nil }
                let other = unseen[selectedPositions[alternative.index]]
                return FeedSlotDecision.Alternative(itemId: other.item.id, value: other.score.total, propensity: alternative.propensity)
            }
            return (FeedComposerChoice(index: index, slotPropensity: made.slotPropensity), decision)
        }
        while contentCount < limit, let next = nextUnseen() {
            let ranked = unseen.remove(at: next.choice.index)
            followShare?.placed(ranked.item)
            append(ranked, slotPropensity: next.choice.slotPropensity, decision: next.decision)
        }
        let floor = min(limit, Tuning.feedMinimumContentCards)
        // FE-10: what the learner would not understand comes back only to avoid a
        // short page, before anything already seen.
        while contentCount < floor,
              let choice = FeedComposer.nextChoice(in: ineligible, state: state, wanted: wantedZone(), context: composerContext,
                                                 lastResort: emptyFeed() || unseenCannotSpace) {
            append(ineligible.remove(at: choice.index))
        }
        while contentCount < floor,
              let choice = FeedComposer.nextChoice(in: seen, state: state, wanted: wantedZone(), context: composerContext,
                                                 lastResort: emptyFeed()) {
            append(seen.remove(at: choice.index))
        }
        return FeedComposition(items: out, cadence: state, marks: marks, decisions: decisions)
    }

    /// Inserts not hidden, not already in the feed, unseen first (in the given
    /// order), then seen ones least-recently seen first.
    private static func insertPool(_ inserts: [FeedItem], kind: FeedKind, taste: FeedTaste,
                                   excluding: Set<String>, seen: Set<String>, seenOrder: [String: Int]) -> [FeedItem] {
        guard !taste.isHidden(kind) else { return [] }
        var unique = Set<String>()
        let allowed = inserts.filter { $0.kind == kind && !excluding.contains($0.id) && unique.insert($0.id).inserted }
        let fresh = allowed.filter { !seen.contains($0.id) }
        let stale = allowed.filter { seen.contains($0.id) }
            .sorted { (seenOrder[$0.id] ?? 0) < (seenOrder[$1.id] ?? 0) }
        return fresh + stale
    }

    /// Two pools taken in turn, a first (Talk and Text scenes alternate).
    private static func interleave(_ a: [FeedItem], _ b: [FeedItem]) -> [FeedItem] {
        var out: [FeedItem] = []
        for index in 0..<max(a.count, b.count) {
            if index < a.count { out.append(a[index]) }
            if index < b.count { out.append(b[index]) }
        }
        return out
    }

    /// FE-11: what the composer reads beyond the cadence: "Stretch me", how many domains
    /// the learner likes (the domain cap applies from `feedDomainCapMinPositiveDomains`), and
    /// the session's bored and struggling states (FE-9's session layer).
    static func composerContext(taste: (any TasteScoring)?, tree: FeedTopicTree, stretch: Bool) -> FeedComposerContext {
        // Without taste v2 and a tree nothing says which domains the learner likes: no domain cap.
        var context = FeedComposerContext(stretchMode: stretch, positiveDomains: 0)
        guard let taste else { return context }
        context.bored = taste.session.isBored
        context.struggling = taste.session.isStruggling
        if let snapshot = taste as? TasteSnapshot, tree.count > 0 {
            context.positiveDomains = tree.roots.filter { tree.isTaste($0) && snapshot.longTermBackOff($0) > 0 }.count
        }
        return context
    }
}

// MARK: - Inserts

/// Builds the practice cards the ranker inserts: quick checks from the learner's
/// words and speaking prompts from the bundled catalogue. No French is authored:
/// the word, its meaning and both distractors are existing saved translations,
/// and prompts are `SpeakingData`'s own.
nonisolated enum FeedInserts {
    /// The creator a practice card shows (English UI copy).
    static let practiceCreator = "Okiri"

    private static func normalized(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    /// Whether a gap can be asked as a quick check: a learner-facing, testable
    /// word with a resolved meaning that the learner saved or has already met.
    static func isEligible(_ gap: GapItem) -> Bool {
        guard !gap.isProbe, !gap.isMastered, gap.isTestable, !gap.needsTranslation else { return false }
        guard !normalized(gap.frenchWord).isEmpty, !normalized(gap.englishTranslation).isEmpty else { return false }
        return gap.sourceType != .foundation || gap.reviewCount > 0
    }

    /// Quick-check cards, saved words first then words met in lessons (each tier
    /// shuffled), at most `limit`. A word with fewer than two usable distractors
    /// is skipped.
    static func quickChecks(from gaps: [GapItem], language: FeedLanguage, limit: Int,
                            rng: inout LessonRandom, lookAlikesFirst: Bool = false) -> [FeedItem] {
        let eligible = gaps.filter(isEligible)
        var saved = eligible.filter { $0.sourceType != .foundation }
        var met = eligible.filter { $0.sourceType == .foundation }
        saved.sort { $0.id < $1.id }
        met.sort { $0.id < $1.id }
        saved.shuffle(using: &rng)
        met.shuffle(using: &rng)
        if lookAlikesFirst { met = LookAlikeWords.preferring(met) }   // wave 5: look-alike words first for beginners
        // Distractor meanings come from every learner-facing word with a resolved meaning.
        let meaningPool = gaps.filter { !$0.isProbe && !$0.needsTranslation && !normalized($0.englishTranslation).isEmpty }
            .sorted { $0.id < $1.id }

        var out: [FeedItem] = []
        for gap in saved + met {
            guard out.count < limit else { break }
            guard let check = quickCheck(for: gap, meaningPool: meaningPool, rng: &rng) else { continue }
            let reason: FeedReason = gap.sourceType == .foundation ? .metWord : .savedWord
            out.append(FeedItem(
                id: "check:\(gap.id)",
                kind: .quickCheck,
                topic: .learning,
                level: gap.cefrLevel,
                title: gap.frenchWord,
                source: FeedSource(creator: practiceCreator, platform: .okiri, url: nil),
                quickCheck: check,
                why: reason.line(language: language, kind: .quickCheck)
            ))
        }
        return out
    }

    /// One quick check: the gap's meaning plus two distractors from other words
    /// whose French and meaning both differ from it (so no distractor is also right).
    static func quickCheck(for gap: GapItem, meaningPool: [GapItem], rng: inout LessonRandom) -> FeedQuickCheck? {
        let correct = gap.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines)
        let correctKey = normalized(correct)
        let wordKey = normalized(gap.frenchWord)
        var used: Set<String> = [correctKey]
        var candidates: [String] = []
        for other in meaningPool where other.id != gap.id && normalized(other.frenchWord) != wordKey {
            let meaning = other.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines)
            let key = normalized(meaning)
            guard !key.isEmpty, used.insert(key).inserted else { continue }
            candidates.append(meaning)
        }
        guard candidates.count >= 2 else { return nil }
        candidates.shuffle(using: &rng)
        var options = [correct] + candidates.prefix(2)
        options.shuffle(using: &rng)
        guard let correctIndex = options.firstIndex(of: correct) else { return nil }
        return FeedQuickCheck(gapId: gap.id, french: gap.frenchWord, options: options, correctIndex: correctIndex,
                              conceptId: linkedConceptId(gap))
    }

    /// The concept a quick check's answer is evidence of (D6): the word's concept
    /// when the link is trusted — authored content, a placement or a tutor link
    /// (no tagger confidence), or a tag at `Tuning.feedQuickCheckConceptTagFloor` or
    /// above. A shaky heuristic tag links nothing: trust is spent on what counts,
    /// never on the evidence weight.
    static func linkedConceptId(_ gap: GapItem) -> String? {
        guard let conceptId = gap.conceptId, !conceptId.isEmpty else { return nil }
        if gap.sourceType == .foundation { return conceptId }
        guard let confidence = gap.tagConfidence else { return conceptId }
        return confidence >= Tuning.feedQuickCheckConceptTagFloor ? conceptId : nil
    }

    /// Speaking-prompt cards from categories at or below the learner's level (one
    /// above when stretching); the lowest-level categories when none qualify.
    static func speakPrompts(categories: [PromptCategory] = SpeakingData.categories, level: CEFRLevel,
                             stretch: Bool, language: FeedLanguage, rng: inout LessonRandom) -> [FeedItem] {
        let levels = CEFRLevel.allCases
        func index(_ category: PromptCategory) -> Int? {
            CEFRLevel(rawValue: category.cefr).flatMap { levels.firstIndex(of: $0) }
        }
        let ceiling = (levels.firstIndex(of: level) ?? 0) + (stretch ? Tuning.feedStretchLevelOffset : 0)
        var chosen = categories.filter { (index($0) ?? Int.max) <= ceiling }
        if chosen.isEmpty, let lowest = categories.compactMap(index).min() {
            chosen = categories.filter { index($0) == lowest }
        }
        var items: [FeedItem] = []
        for category in chosen {
            for prompt in category.prompts {
                items.append(FeedItem(
                    id: "speak:\(prompt.id)",
                    kind: .speakPrompt,
                    topic: .learning,
                    level: CEFRLevel(rawValue: category.cefr),
                    title: prompt.text,
                    source: FeedSource(creator: practiceCreator, platform: .okiri, url: nil),
                    speakPrompt: prompt,
                    why: FeedReason.speaking.line(language: language, kind: .speakPrompt)
                ))
            }
        }
        items.shuffle(using: &rng)
        return items
    }
}
