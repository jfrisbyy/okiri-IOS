//
//  FeedFlow.swift
//  Okiri
//
//  FE-12: the balance and flow controller of For you (owner direction, 8 December
//  2026: "Balance: entertainment first, learning woven in").
//
//   • The session mix. Per session the engine aims at about 55–60% comfort and
//     pure taste picks, 25–30% stretch, and 15–20% learning cards (more at A1,
//     fewer later). Every number is in `Tuning` (MARK FE-12). The learning share
//     moves with the learner's mood (the dose: down after learning cards are
//     scrolled past, up after several are answered), never by more than
//     `Tuning.feedMixLearningShareMaxShift` and never to zero.
//   • Comprehension zones come from FE-6 through `FeedZoneEstimating`. Until the
//     composer is handed FE-6's estimate, `FeedLevelZoneEstimator` is the stub: an
//     item's stated level against the learner's. Zones are estimates used to
//     choose content and are never shown as scores.
//   • Flow: about 85% success within a session (the "85% rule", Wilson et al.,
//     2019). After a hard card (many word taps), a missed answer or a fast skip of
//     a stretch or harder clip, the next few cards ease off; when the learner is
//     cruising, a stretch card is slipped in. It must never feel like an exam.
//   • Comprehension checks after a watched clip or a read article: rare, never
//     after a fast skip, favouring stretch items, counted as learning cards.
//   • Context tilt (inputs only): time of day and place type tilt the stretch
//     share toward comfort (work, commuting, late at night, just after a lesson).
//     The feed is never restricted to a context.
//
//  Pure value types and functions; `FeedModel` holds the session state and calls
//  them, `FeedRanker.compose` reads the plan.
//

import Foundation

// MARK: - Zones

/// The comprehension zone the flow controller works with: FE-6's 8 December zones
/// (comfort about 95%+ understood, stretch about 85–95%, harder below).
nonisolated enum FeedSlotZone: String, Hashable, Sendable, CaseIterable {
    case comfort, stretch, hard
}

/// Where an item's comprehension zone comes from. FE-6 supplies the real estimate
/// (known-word coverage); nil = unknown (treated as a comfort or pure taste pick).
nonisolated protocol FeedZoneEstimating: Sendable {
    func zone(for item: FeedItem) -> FeedSlotZone?
}

/// The stub until FE-6's estimate is handed to the composer: an item's stated
/// level against the learner's (at or below = comfort, one above = stretch, two
/// or more above = hard). Items with no level (most videos) have no zone.
nonisolated struct FeedLevelZoneEstimator: FeedZoneEstimating {
    let level: CEFRLevel

    func zone(for item: FeedItem) -> FeedSlotZone? {
        guard item.kind.isContent, let itemLevel = item.level else { return nil }
        let distance = itemLevel.order - level.order
        if distance <= 0 { return .comfort }
        return distance == 1 ? .stretch : .hard
    }
}

extension FeedSlotZone {
    /// FE-6's zone as the flow controller's (harder → hard).
    nonisolated init(_ zone: ComprehensionZone) {
        switch zone {
        case .comfort: self = .comfort
        case .stretch: self = .stretch
        case .harder: self = .hard
        }
    }
}

/// FE-6's estimate (wave-2 integration): an item with a usable lexical profile gets
/// the zone from its expected known-word coverage for this learner
/// (`Comprehensibility.assess`); an item without one falls back to the level stub.
/// Built once per recompose from one `VocabularySnapshot`; the zone stays an
/// internal estimate for choosing content and is never shown.
nonisolated struct FeedComprehensionZoneEstimator: FeedZoneEstimating {
    let snapshot: VocabularySnapshot
    let context: ComprehensionContext
    /// Item id → its lexical profile (from the v2 wire; FE-8 threads it through).
    let profiles: [String: FeedLexProfile]
    let fallback: FeedLevelZoneEstimator

    func zone(for item: FeedItem) -> FeedSlotZone? {
        guard item.kind.isContent else { return nil }
        if let lex = profiles[item.id],
           let zone = Comprehensibility.assess(lex: lex, itemLevel: item.level, title: item.title,
                                               snapshot: snapshot, context: context).zone {
            return FeedSlotZone(zone)
        }
        return fallback.zone(for: item)
    }
}

// MARK: - Context

/// The kind of place the learner is in (worked out on the phone; only this coarse
/// label is ever used, and only with permission).
nonisolated enum FeedPlaceType: String, Hashable, Sendable, CaseIterable {
    case home, work, commuting, other, unknown
}

/// Context signals the mix is tilted by (8 December 2026, "the feed knows the
/// learner's context"). Inputs only: the engine never asks for them.
nonisolated struct FeedContextSignals: Hashable, Sendable {
    /// Local hour 0…23; nil = unknown.
    var hour: Int? = nil
    var place: FeedPlaceType = .unknown
    /// The learner finished a lesson within the last few minutes.
    var justAfterLesson: Bool = false
    /// "Chill" (−1) … "Push me" (+1); 0 = default.
    var push: Double = 0
    /// Wave 4 context signals: motion, with motion permission (`.unknown` until gathered).
    var motion: FeedMotion = .unknown

    /// A context in which the feed leans toward comfort.
    var tiltsToComfort: Bool {
        if place == .work || place == .commuting || justAfterLesson { return true }
        guard let hour else { return false }
        let start = Tuning.feedFlowLateNightStartHour, end = Tuning.feedFlowLateNightEndHour
        return start <= end ? (hour >= start && hour < end) : (hour >= start || hour < end)
    }
}

// MARK: - Session mix

/// The session's target shares of ALL cards (Today excluded).
nonisolated struct FeedSessionMix: Hashable, Sendable {
    /// Learning cards (after the dose).
    let learning: Double
    /// Stretch content.
    let stretch: Double
    /// Comfort and pure taste picks: the rest.
    var comfort: Double { max(0, 1 - learning - stretch) }

    /// Stretch as a share of CONTENT cards.
    var stretchOfContent: Double {
        let content = 1 - learning
        return content > 0 ? min(1, stretch / content) : 0
    }
}

// MARK: - Flow

/// The bias the flow controller puts on the next slots.
nonisolated enum FeedFlowBias: String, Hashable, Sendable {
    /// Ease off: comfort content, no teaching or production card.
    case ease
    case neutral
    /// Cruising: slip in a stretch card (or a teaching card).
    case stretch
}

/// One thing that happened on a card, as the flow controller reads it.
nonisolated enum FeedFlowOutcome: Hashable, Sendable {
    /// A content card left: its zone, whether it was fast-skipped, whether it was hard
    /// (`Tuning.feedFlowHardWordTaps` word taps or more), and how much was watched
    /// (nil for an article).
    case content(zone: FeedSlotZone?, fastSkip: Bool, hard: Bool, watchedFraction: Double?)
    /// A graded learning answer (Say it is never one: it is unscored).
    case answer(correct: Bool)
    /// A learning card left with nothing answered.
    case learningSkipped
    /// A learning card left answered (the dose's "answered in a row").
    case learningAnswered
}

/// The flow controller's session state.
nonisolated struct FeedFlowState: Hashable, Sendable {
    /// The last `Tuning.feedFlowWindow` successes (true) and failures (false).
    private(set) var outcomes: [Bool] = []
    /// Cards (counted as they leave the screen) still to ease off after a hard moment.
    private(set) var easeRemaining: Int = 0
    /// An ease-off lasts until the eased cards themselves have gone by: the card on
    /// screen, the locked ones after it, then `Tuning.feedFlowEaseCards`.
    static var easeSpan: Int { Tuning.feedFlowEaseCards + 1 + max(0, Tuning.feedFlowLockedAhead) }
    /// The learning dose multiplier (1 = the level's share).
    private(set) var dose: Double = 1
    private(set) var learningSkipsInRow: Int = 0
    private(set) var learningAnsweredInRow: Int = 0
    /// Every success and failure booked this session.
    private(set) var successes: Int = 0
    private(set) var failures: Int = 0
    /// Ease-offs triggered this session.
    private(set) var easeTriggers: Int = 0
    /// Content cards since the last comprehension check, and checks this session.
    private(set) var contentSinceCheck: Int = 0
    private(set) var checksShown: Int = 0

    /// Success rate over the window; nil before `Tuning.feedFlowMinOutcomes` outcomes.
    var recentSuccessRate: Double? {
        guard outcomes.count >= max(1, Tuning.feedFlowMinOutcomes) else { return nil }
        return Double(outcomes.filter { $0 }.count) / Double(outcomes.count)
    }

    /// The whole session's success rate (nil before any outcome).
    var sessionSuccessRate: Double? {
        let n = successes + failures
        return n == 0 ? nil : Double(successes) / Double(n)
    }

    var isEasing: Bool { easeRemaining > 0 }

    /// Cruising: comfortably above the 85% target over the window, not easing.
    var isCruising: Bool {
        guard !isEasing, let rate = recentSuccessRate else { return false }
        return rate >= min(1, Tuning.feedFlowTargetSuccess + Tuning.feedFlowCruiseMargin)
    }

    /// Below the target band over the window.
    var isStruggling: Bool {
        guard let rate = recentSuccessRate else { return false }
        return rate < Tuning.feedFlowTargetSuccess - Tuning.feedFlowCruiseMargin
    }

    var bias: FeedFlowBias { isEasing || isStruggling ? .ease : (isCruising ? .stretch : .neutral) }

    /// Book one outcome. Returns true when it STARTS (or restarts) an ease-off.
    @discardableResult
    mutating func record(_ outcome: FeedFlowOutcome) -> Bool {
        switch outcome {
        case .content(let zone, let fastSkip, let hard, let watched):
            easeRemaining = max(0, easeRemaining - 1)
            contentSinceCheck += 1
            let aboveComfort = zone == .stretch || zone == .hard
            if hard || (fastSkip && aboveComfort) { return fail() }
            // A fast skip of a comfort or unknown card is taste, not difficulty.
            if fastSkip { return false }
            if let watched, watched < Tuning.feedFlowSuccessWatchedFraction && aboveComfort { return fail() }
            succeed()
            return false
        case .answer(let correct):
            // Answers are not cards: a micro lesson's items all land on one card.
            if correct { succeed(); return false }
            return fail()
        case .learningSkipped:
            easeRemaining = max(0, easeRemaining - 1)
            learningAnsweredInRow = 0
            learningSkipsInRow += 1
            if learningSkipsInRow >= max(1, Tuning.feedMixSkipsToBackOff) {
                dose *= Tuning.feedMixDoseDown
                learningSkipsInRow = 0
            }
            return false
        case .learningAnswered:
            easeRemaining = max(0, easeRemaining - 1)
            learningSkipsInRow = 0
            learningAnsweredInRow += 1
            if learningAnsweredInRow >= max(1, Tuning.feedMixAnswersToStepUp) {
                dose *= Tuning.feedMixDoseUp
                learningAnsweredInRow = 0
            }
            return false
        }
    }

    /// A comprehension check was shown.
    mutating func checkShown() {
        contentSinceCheck = 0
        checksShown += 1
    }

    private mutating func succeed() {
        successes += 1
        push(true)
    }

    private mutating func fail() -> Bool {
        failures += 1
        push(false)
        easeRemaining = max(easeRemaining, Self.easeSpan)
        easeTriggers += 1
        return true
    }

    private mutating func push(_ ok: Bool) {
        outcomes.append(ok)
        let keep = max(1, Tuning.feedFlowWindow)
        if outcomes.count > keep { outcomes.removeFirst(outcomes.count - keep) }
    }
}

nonisolated enum FeedFlow {
    // MARK: Mix

    /// The session mix at `level`, after the dose (bounded) and the context tilt.
    static func sessionMix(level: CEFRLevel, dose: Double = 1, context: FeedContextSignals = FeedContextSignals()) -> FeedSessionMix {
        let target = Tuning.feedMixLearningShare(level)
        let shift = Tuning.feedMixLearningShareMaxShift
        let dosed = target * max(0, dose)
        let learning = min(max(dosed, target - shift, Tuning.feedMixLearningShareFloor), target + shift)
        var stretch = Tuning.feedMixStretchShare
        if context.tiltsToComfort { stretch *= max(0, 1 - Tuning.feedFlowComfortTilt) }
        let push = min(1, max(-1, context.push))
        stretch *= max(0, 1 + push * Tuning.feedFlowPushStretchBoost)
        return FeedSessionMix(learning: min(learning, Tuning.feedMaxInsertShare / (1 + Tuning.feedMaxInsertShare)),
                              stretch: min(max(0, stretch), max(0, 1 - learning)))
    }

    /// Whether a learning slot opens after a content card: the slot is due once the
    /// share of every card counted so far plus this slot, rounded to the nearest
    /// card, calls for another learning card. Rounding to the nearest card (not
    /// down) keeps a session of 40 cards within half a card of the share.
    /// `counted` excludes Today and includes every insert.
    static func learningSlotDue(learningCards: Int, counted: Int, share: Double) -> Bool {
        Double(learningCards) + 0.5 <= share * Double(counted + 1) + 1e-9
    }

    /// The zone the next content slot asks for: comfort while easing; stretch when
    /// cruising or when stretch is behind its share of content; comfort otherwise.
    static func contentZone(stretchCards: Int, contentCards: Int, mix: FeedSessionMix,
                            bias: FeedFlowBias) -> FeedSlotZone {
        switch bias {
        case .ease: return .comfort
        case .stretch: return .stretch
        case .neutral:
            let due = Double(stretchCards + 1) <= mix.stretchOfContent * Double(contentCards + 1) + 1e-9
            return due ? .stretch : .comfort
        }
    }

    /// How well an item's zone serves a requested zone: lower is better (0 = exact).
    /// Unknown counts as comfort (a pure taste pick); hard is only ever a last resort.
    static func zoneRank(_ zone: FeedSlotZone?, wanted: FeedSlotZone) -> Int {
        let z = zone ?? .comfort
        if z == wanted { return 0 }
        switch (wanted, z) {
        case (.stretch, .comfort): return 1
        case (.comfort, .stretch): return 1
        default: return 2
        }
    }

    // MARK: Comprehension checks

    /// Whether the card after a content item should be its comprehension check
    /// (8 December 2026): rare (`Tuning.feedCheckChance`), never after a fast skip,
    /// never while easing off, only after enough of it was watched or read, at most
    /// `Tuning.feedCheckMaxPerSession` a session and `Tuning.feedCheckMinGapCards`
    /// content cards apart, favouring stretch items over comfort ones, never on a
    /// hard item. `roll` is a uniform draw in 0..<1.
    static func shouldOfferCheck(zone: FeedSlotZone?, fastSkip: Bool, watchedFraction: Double?,
                                 state: FeedFlowState, roll: Double) -> Bool {
        guard !fastSkip, !state.isEasing, state.checksShown < Tuning.feedCheckMaxPerSession,
              state.contentSinceCheck >= Tuning.feedCheckMinGapCards else { return false }
        if let watchedFraction, watchedFraction < Tuning.feedCheckMinWatchedFraction { return false }
        let chance: Double
        switch zone {
        case .stretch?: chance = Tuning.feedCheckChance
        case .comfort?, nil: chance = Tuning.feedCheckChance * Tuning.feedCheckComfortFactor
        case .hard?: chance = 0
        }
        return roll < chance
    }

    // MARK: Per-swipe tail adjustments

    /// Whether an upcoming card is one to ease off: stretch or hard content, or a
    /// learning card that teaches or asks for production.
    static func isDemanding(_ item: FeedItem, zones: any FeedZoneEstimating) -> Bool {
        if item.kind.isContent {
            let zone = zones.zone(for: item)
            return zone == .stretch || zone == .hard
        }
        guard let candidate = LearningCardCandidate.from(item) else { return false }
        return candidate.teaches || candidate.kind.isProduction || candidate.kind == .recallCheck
    }

    /// Ease off: within `count` cards from `start`, swap each stretch or hard content
    /// card with the nearest later comfort (or unknown-zone) content card, keeping
    /// creator spacing, and each demanding learning card (one that teaches or asks
    /// for production or typed recall) with the nearest later learning card that is
    /// not. Content and learning cards keep their slots, so the mix and the "no two
    /// learning cards in a row" rule hold. Locked cards before `start` never move.
    static func easeTail(_ items: [FeedItem], start: Int, count: Int, zones: any FeedZoneEstimating) -> [FeedItem] {
        var out = items
        guard start >= 0, start < out.count, count > 0 else { return out }
        let end = min(out.count, start + count)
        for i in start..<end {
            if out[i].kind.isContent {
                let zone = zones.zone(for: out[i])
                guard zone == .stretch || zone == .hard else { continue }
                if let j = (end..<out.count).first(where: { j in
                    out[j].kind.isContent && (zones.zone(for: out[j]) ?? .comfort) == .comfort
                        && swapKeepsSpacing(out, i, j)
                }) {
                    out.swapAt(i, j)
                }
            } else if isLearning(out[i]), isDemanding(out[i], zones: zones) {
                if let j = (end..<out.count).first(where: { j in
                    isLearning(out[j]) && !isDemanding(out[j], zones: zones)
                }) {
                    out.swapAt(i, j)
                }
            }
        }
        return out
    }

    /// Cruising: when no stretch content sits within `count` cards from `start`,
    /// bring the nearest later stretch content card to the first comfort content
    /// position in that window, keeping creator spacing.
    static func slipStretch(_ items: [FeedItem], start: Int, count: Int, zones: any FeedZoneEstimating) -> [FeedItem] {
        var out = items
        guard start >= 0, start < out.count, count > 0 else { return out }
        let end = min(out.count, start + count)
        let window = start..<end
        guard !window.contains(where: { out[$0].kind.isContent && zones.zone(for: out[$0]) == .stretch }) else { return out }
        for i in window where out[i].kind.isContent && zones.zone(for: out[i]) != .stretch {
            if let j = (end..<out.count).first(where: { j in
                out[j].kind.isContent && zones.zone(for: out[j]) == .stretch && swapKeepsSpacing(out, i, j)
            }) {
                out.swapAt(i, j)
                return out
            }
        }
        return out
    }

    /// Swapping content cards `i` and `j` keeps every content card's creator at least
    /// `Tuning.feedCreatorSpacing` content cards from its last appearance.
    static func swapKeepsSpacing(_ items: [FeedItem], _ i: Int, _ j: Int) -> Bool {
        var trial = items
        trial.swapAt(i, j)
        return creatorSpacingHolds(trial, around: [i, j])
    }

    /// Creator spacing holds for the content cards at `positions` (each against the
    /// content cards within the spacing on both sides).
    static func creatorSpacingHolds(_ items: [FeedItem], around positions: [Int]) -> Bool {
        let content = items.indices.filter { items[$0].kind.isContent }
        let spacing = max(1, Tuning.feedCreatorSpacing)
        for p in positions {
            guard let k = content.firstIndex(of: p) else { continue }
            let key = items[p].source.creatorKey
            let lo = max(0, k - (spacing - 1)), hi = min(content.count - 1, k + (spacing - 1))
            for m in lo...hi where m != k && items[content[m]].source.creatorKey == key { return false }
        }
        return true
    }

    /// Whether the content card at `index` repeats a creator of the content cards
    /// within the spacing BEFORE it.
    static func repeatsCreatorBefore(_ items: [FeedItem], _ index: Int) -> Bool {
        guard items.indices.contains(index), items[index].kind.isContent else { return false }
        let key = items[index].source.creatorKey
        var seen = 0
        var i = index - 1
        while i >= 0 && seen < max(1, Tuning.feedCreatorSpacing) - 1 {
            if items[i].kind.isContent {
                if items[i].source.creatorKey == key { return true }
                seen += 1
            }
            i -= 1
        }
        return false
    }

    /// After cards left the feed (a prune, an unplayable clip, an eased-off card), the
    /// content cards that close up may repeat a creator within the spacing. From
    /// `start` on, each such card is swapped with a later content card that fits both
    /// places, or else taken out (returned so it can go back to the pool).
    static func repairSpacing(_ items: [FeedItem], from start: Int) -> (kept: [FeedItem], removed: [FeedItem]) {
        var out = items
        var removed: [FeedItem] = []
        var i = max(0, start)
        while i < out.count {
            guard repeatsCreatorBefore(out, i) else { i += 1; continue }
            if let j = ((i + 1)..<out.count).first(where: { j in
                out[j].kind.isContent && swapKeepsSpacing(out, i, j) && {
                    var trial = out
                    trial.swapAt(i, j)
                    return !repeatsCreatorBefore(trial, i)
                }()
            }) {
                out.swapAt(i, j)
                i += 1
            } else {
                removed.append(out.remove(at: i))
            }
        }
        return (out, removed)
    }

    // MARK: Repair after a prune ("not interested")

    /// Whether a card is an insert that counts against the media majority (Today excluded).
    static func isInsert(_ item: FeedItem) -> Bool { !item.kind.isContent && item.kind != .today }

    /// Learning cards (the learning share): quick checks, speaking prompts, micro
    /// lessons, Talk and Text scenes.
    static func isLearning(_ item: FeedItem) -> Bool {
        switch item.kind {
        case .quickCheck, .speakPrompt, .microLesson, .talkScene, .textScene: return true
        case .short, .clip, .news, .today, .progress: return false
        }
    }

    /// After upcoming content cards were removed ("not interested", a hidden kind),
    /// drop the upcoming inserts that no longer sit after a content card or that would
    /// push inserts above `maxInsertShare` × the content cards before them. Cards up
    /// to and including `lockedThrough` never move. Returns the kept cards and the
    /// dropped inserts (FE-1's defect: the inserts already placed outlived the prune,
    /// so the media share fell below 70%).
    static func repairInserts(_ items: [FeedItem], lockedThrough: Int,
                              maxInsertShare: Double = Tuning.feedMaxInsertShare) -> (kept: [FeedItem], dropped: [FeedItem]) {
        var kept: [FeedItem] = []
        var dropped: [FeedItem] = []
        var content = 0
        var inserts = 0
        for (index, item) in items.enumerated() {
            if item.kind.isContent {
                content += 1
                kept.append(item)
                continue
            }
            guard isInsert(item) else { kept.append(item); continue }
            if index > lockedThrough {
                let afterContent = kept.last.map { $0.kind.isContent } ?? false
                if !afterContent || Double(inserts + 1) > maxInsertShare * Double(content) + 1e-9 {
                    dropped.append(item)
                    continue
                }
            }
            inserts += 1
            kept.append(item)
        }
        return (kept, dropped)
    }
}

/// One per-swipe adjustment the flow controller made to the feed's tail (for
/// measurement: FE-1's flow gates read them).
nonisolated struct FeedFlowWindow: Hashable, Sendable {
    /// `.ease` (eased off) or `.stretch` (a cruising learner's stretch slot).
    let bias: FeedFlowBias
    /// The positions in the feed the adjustment covered.
    let range: Range<Int>
    /// A stretch content card existed anywhere in the tail when it was made.
    let stretchAvailable: Bool
}

// MARK: - The plan the composer reads

/// What `FeedRanker.compose` needs from FE-12 to fill one page: the session mix,
/// the flow state at compose time, the zone estimate, and the planner's inputs.
/// With no plan the composer keeps its pass-2 per-kind cadences (the fallback
/// kept for one release, build plan FE-12).
nonisolated struct FeedSlotPlan: Sendable {
    var mix: FeedSessionMix
    /// Content slots still to ease off (comfort only) at the start of the page.
    var easeCards: Int = 0
    /// The learner is cruising: the page's first content slot asks for stretch.
    var cruising: Bool = false
    var zones: any FeedZoneEstimating
    var targets: [String: ConceptTarget] = [:]
    var profile: LearningPlannerProfile
    /// FE-15: no learning card before this many content cards (the first session's word pack
    /// comes after its first clips).
    var firstLearningAfter: Int = 0
    /// FE-11: the zone estimate reads the scorer's own basis, so a candidate's zone is the one
    /// its value already worked out (no second coverage pass per recompose).
    var zonesFromScorer: Bool = false

    /// The plan the store and flow state call for (`FeedModel` builds it per compose).
    static func make(level: CEFRLevel, flow: FeedFlowState, context: FeedContextSignals,
                     zones: any FeedZoneEstimating, targets: [String: ConceptTarget],
                     profile: LearningPlannerProfile) -> FeedSlotPlan {
        FeedSlotPlan(mix: FeedFlow.sessionMix(level: level, dose: flow.dose, context: context),
                     easeCards: flow.isStruggling ? max(flow.easeRemaining, Tuning.feedFlowEaseCards) : flow.easeRemaining,
                     cruising: flow.isCruising, zones: zones, targets: targets, profile: profile)
    }
}

// MARK: - Comprehension checks

extension FeedFlow {
    /// Id prefix of a comprehension-check card (`ccheck:<content item id>…`), kept
    /// apart from the meaning check's `check:<gap id>`. A check belongs to the item
    /// before it: when it leaves the feed it is dropped, never pooled as a micro lesson.
    nonisolated static let comprehensionCheckIdPrefix = "ccheck:"

    nonisolated static func isComprehensionCheck(_ item: FeedItem) -> Bool {
        item.id.hasPrefix(comprehensionCheckIdPrefix)
    }
}

/// Where a comprehension check for an item comes from: 2–3 questions generated
/// once per clip window or article version and level, saved to the shared library
/// (owner direction, 8 December 2026). The service does not exist yet: `.none`
/// is the stub. A check is a learning card (it counts toward the learning share)
/// built as an existing card kind.
nonisolated struct FeedComprehensionCheckSource: Sendable {
    let check: @Sendable (_ item: FeedItem, _ level: CEFRLevel) -> FeedItem?

    init(check: @escaping @Sendable (_ item: FeedItem, _ level: CEFRLevel) -> FeedItem?) {
        self.check = check
    }

    static let none = FeedComprehensionCheckSource { _, _ in nil }
}
