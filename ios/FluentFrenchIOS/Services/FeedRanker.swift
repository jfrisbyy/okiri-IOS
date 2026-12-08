//
//  FeedRanker.swift
//  FluentFrenchIOS
//
//  Scores and composes the For You feed. Pure and seeded: candidates, the
//  learner's taste and level in; an ordered page of cards out.
//
//  Score = topic affinity + level fit (or stretch) + freshness + a target-audio
//  bonus, plus an exploration bonus for a `Tuning.feedExplorationShare` of
//  candidates so the feed keeps learning. Composition then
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
}

nonisolated struct FeedScore: Hashable, Sendable {
    let total: Double
    let reason: FeedReason
}

nonisolated struct FeedComposition: Sendable {
    /// The page, content and inserts in display order, each with its `why`.
    let items: [FeedItem]
    let cadence: FeedCadence
}

// MARK: - Ranker

nonisolated struct FeedRanker {
    private var rng: LessonRandom

    /// A seed makes every roll reproducible (tests); nil uses the system generator.
    init(seed: UInt64?) {
        rng = LessonRandom(seed: seed)
    }

    // MARK: Scoring

    private static func levelIndex(_ level: CEFRLevel) -> Int {
        CEFRLevel.allCases.firstIndex(of: level) ?? 0
    }

    /// 0…1: how well a card's level fits the learner (one level above when stretching).
    static func levelFit(_ level: CEFRLevel?, context: FeedRankContext) -> Double {
        guard let level else {
            return context.watchingUnlocked ? Tuning.feedUnknownLevelFit : Tuning.feedUnknownLevelFitBeforeUnlock
        }
        let target = levelIndex(context.level) + (context.taste.stretch ? Tuning.feedStretchLevelOffset : 0)
        let distance = abs(levelIndex(level) - target)
        return max(0, 1 - Double(distance) * Tuning.feedLevelFitFalloff)
    }

    /// 0…1: how recent a card is (unknown dates get `feedUnknownFreshness`).
    static func freshness(_ publishedAt: Date?, now: Date) -> Double {
        guard let publishedAt else { return Tuning.feedUnknownFreshness }
        let hours = max(0, now.timeIntervalSince(publishedAt)) / 3600
        guard Tuning.feedFreshnessHorizonHours > 0 else { return 0 }
        return max(0, 1 - hours / Tuning.feedFreshnessHorizonHours)
    }

    /// The deterministic part of a card's score and the reason that won it.
    static func baseScore(_ item: FeedItem, context: FeedRankContext) -> FeedScore {
        let affinity = context.taste.affinity(for: item.topic)
        let affinityPart = affinity * Tuning.feedRankAffinityWeight
        let fit = levelFit(item.level, context: context)
        let levelWeight = Tuning.feedRankLevelWeight
            * (context.watchingUnlocked ? 1 : Tuning.feedPreUnlockLevelWeightMultiplier)
        let levelPart = fit * levelWeight
        let fresh = freshness(item.publishedAt, now: context.now)
        let freshPart = fresh * Tuning.feedRankFreshnessWeight
        let audioPart = (item.video?.isTargetLanguageAudio ?? false) ? Tuning.feedTargetAudioBonus : 0
        let total = affinityPart + levelPart + freshPart + audioPart

        var reason: FeedReason = item.kind == .news ? .news : .trending
        var strongest = 0.0
        if affinity >= Tuning.feedWhyAffinityThreshold && affinityPart > strongest {
            reason = .topic(item.topic)
            strongest = affinityPart
        }
        if let level = item.level, fit >= 1, levelPart > strongest {
            let above = levelIndex(level) > levelIndex(context.level)
            reason = (context.taste.stretch && above) ? .stretch(level) : .atLevel(level)
            strongest = levelPart
        }
        if item.publishedAt != nil, fresh >= Tuning.feedWhyFreshThreshold, freshPart > strongest {
            reason = .fresh
        }
        return FeedScore(total: total, reason: reason)
    }

    /// The full score: the base plus a seeded exploration roll and jitter.
    mutating func score(_ item: FeedItem, context: FeedRankContext) -> FeedScore {
        let base = Self.baseScore(item, context: context)
        let explore = Double.random(in: 0..<1, using: &rng) < Tuning.feedExplorationShare
        let jitter = Double.random(in: 0..<1, using: &rng) * Tuning.feedRankJitter
        let total = base.total + jitter + (explore ? Tuning.feedExplorationBonus : 0)
        return FeedScore(total: total, reason: explore ? .exploring : base.reason)
    }

    // MARK: Composition

    private struct Ranked {
        let item: FeedItem
        let score: FeedScore
        /// FE-12: the item's comprehension zone (nil = unknown, or no plan).
        var zone: FeedSlotZone? = nil
    }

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
                          plan: FeedSlotPlan? = nil) -> FeedComposition {
        let taste = context.taste
        var unique = Set<String>()
        let pool = candidates
            .filter { $0.kind.isContent && taste.allows($0) && !excluding.contains($0.id) && unique.insert($0.id).inserted }
            .sorted { $0.id < $1.id }

        var unseen: [Ranked] = []
        var seen: [Ranked] = []
        for item in pool {
            let ranked = Ranked(item: item, score: score(item, context: context), zone: plan?.zones.zone(for: item))
            if taste.hasSeen(item.id) { seen.append(ranked) } else { unseen.append(ranked) }
        }
        unseen.sort { $0.score.total != $1.score.total ? $0.score.total > $1.score.total : $0.item.id < $1.item.id }
        // Seen cards come back least-recently seen first.
        let seenOrder = Dictionary(taste.recentlySeen.enumerated().map { ($1, $0) }, uniquingKeysWith: { a, _ in a })
        seen.sort { (seenOrder[$0.item.id] ?? 0) < (seenOrder[$1.item.id] ?? 0) }

        var quickPool = Self.insertPool(quickChecks, kind: .quickCheck, taste: taste, excluding: excluding)
        var speakPool = Self.insertPool(speakPrompts, kind: .speakPrompt, taste: taste, excluding: excluding)
        var microPool = Self.insertPool(microLessons, kind: .microLesson, taste: taste, excluding: excluding)
        var progressPool = Self.insertPool(progress, kind: .progress, taste: taste, excluding: excluding)
            .filter { !taste.hasSeen($0.id) }
        // Talk and Text scenes share one slot (pass 3), each kind hideable on its own.
        var scenePool = Self.interleave(Self.insertPool(scenes, kind: .talkScene, taste: taste, excluding: excluding),
                                        Self.insertPool(scenes, kind: .textScene, taste: taste, excluding: excluding))

        var state = cadence
        var out: [FeedItem] = []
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
            let fresh = offered.filter { !taste.hasSeen($0.candidate.id) }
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

        func append(_ ranked: Ranked) {
            var item = ranked.item
            item.why = ranked.score.reason.line(language: context.language, kind: item.kind)
            out.append(item)
            contentCount += 1
            state.recentCreators.append(item.source.creatorKey)
            state.recentKinds.append(item.kind)
            let keep = max(Tuning.feedCreatorSpacing, Tuning.feedMaxKindRun)
            if state.recentCreators.count > keep { state.recentCreators.removeFirst(state.recentCreators.count - keep) }
            if state.recentKinds.count > keep { state.recentKinds.removeFirst(state.recentKinds.count - keep) }
            state.sinceQuickCheck += 1
            state.sinceSpeakPrompt += 1
            state.sinceMicroLesson += 1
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
            guard insertAllowed() else { return }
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
        let unseenCreators = Set(unseen.map { $0.item.source.creatorKey }).count
        let unseenCannotSpace = firstPage && unseenCreators <= 1
        while contentCount < limit,
              let index = Self.nextIndex(in: unseen, state: state, wanted: wantedZone(),
                                         lastResort: emptyFeed() || unseenCannotSpace) {
            append(unseen.remove(at: index))
        }
        let floor = min(limit, Tuning.feedMinimumContentCards)
        while contentCount < floor,
              let index = Self.nextIndex(in: seen, state: state, wanted: wantedZone(), lastResort: emptyFeed()) {
            append(seen.remove(at: index))
        }
        return FeedComposition(items: out, cadence: state)
    }

    /// Inserts not hidden, not already in the feed, unseen first (in the given
    /// order), then seen ones least-recently seen first.
    private static func insertPool(_ inserts: [FeedItem], kind: FeedKind, taste: FeedTaste,
                                   excluding: Set<String>) -> [FeedItem] {
        guard !taste.isHidden(kind) else { return [] }
        var unique = Set<String>()
        let allowed = inserts.filter { $0.kind == kind && !excluding.contains($0.id) && unique.insert($0.id).inserted }
        let fresh = allowed.filter { !taste.hasSeen($0.id) }
        let seenOrder = Dictionary(taste.recentlySeen.enumerated().map { ($1, $0) }, uniquingKeysWith: { a, _ in a })
        let stale = allowed.filter { taste.hasSeen($0.id) }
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

    /// The best-ranked candidate that keeps creator spacing and the kind-run
    /// limit; failing that, one that keeps creator spacing. With a wanted zone
    /// (FE-12), the zone relaxes first: the exact zone, then the neighbouring one,
    /// then any, all before the kind run relaxes. Creator spacing never relaxes:
    /// nil when every candidate would break it, unless `lastResort` (see `compose`),
    /// when the best-ranked one is taken.
    private static func nextIndex(in ranked: [Ranked], state: FeedCadence, wanted: FeedSlotZone? = nil,
                                  lastResort: Bool = false) -> Int? {
        guard !ranked.isEmpty else { return nil }
        let recentCreators = Set(state.recentCreators.suffix(max(0, Tuning.feedCreatorSpacing - 1)))
        let runKind = trailingRunKind(state.recentKinds)
        func spaced(_ r: Ranked) -> Bool { !recentCreators.contains(r.item.source.creatorKey) }
        func varied(_ r: Ranked) -> Bool { runKind == nil || r.item.kind != runKind }
        let zoneSteps: [Int] = wanted == nil ? [2] : [0, 1, 2]
        func zoned(_ r: Ranked, _ step: Int) -> Bool {
            guard let wanted else { return true }
            return FeedFlow.zoneRank(r.zone, wanted: wanted) <= step
        }
        for step in zoneSteps {
            if let i = ranked.firstIndex(where: { zoned($0, step) && spaced($0) && varied($0) }) { return i }
        }
        for step in zoneSteps {
            if let i = ranked.firstIndex(where: { zoned($0, step) && spaced($0) }) { return i }
        }
        return lastResort ? 0 : nil
    }

    /// The kind that has run `Tuning.feedMaxKindRun` times at the tail, if any.
    private static func trailingRunKind(_ kinds: [FeedKind]) -> FeedKind? {
        guard Tuning.feedMaxKindRun > 0, kinds.count >= Tuning.feedMaxKindRun, let last = kinds.last else { return nil }
        return kinds.suffix(Tuning.feedMaxKindRun).allSatisfy { $0 == last } ? last : nil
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
                            rng: inout LessonRandom) -> [FeedItem] {
        let eligible = gaps.filter(isEligible)
        var saved = eligible.filter { $0.sourceType != .foundation }
        var met = eligible.filter { $0.sourceType == .foundation }
        saved.sort { $0.id < $1.id }
        met.sort { $0.id < $1.id }
        saved.shuffle(using: &rng)
        met.shuffle(using: &rng)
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
