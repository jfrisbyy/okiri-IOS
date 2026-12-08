//
//  ProfilingAsks.swift
//  Okiri
//
//  FE-23 (build plan §2.14): progressive profiling over the first week. Pure and
//  view-free. No question at first open; over the first week, light optional asks
//  at natural moments, so the feed is fully tailored by about day 7. Every answer
//  stays editable in Settings.
//
//   • The catalogue: each ask has an id, the profile field it fills, a trigger (the
//     natural moment), a surface, a value of information and a cooldown.
//   • The scheduler (`nextAsk`): at most `profilingMaxAsksPerSession` per session and
//     `profilingMaxAsksPerDay` per day, only in days 1…`profilingWindowDays`; after
//     that only "More like this?" stays, at most once per `profilingLateAskEvery` days.
//     Never before `profilingQuietCards` content cards have left the screen in a session
//     (the first open included). A skipped ask comes back at most once, after
//     `profilingRetryAfterDays`. Among due asks the highest value wins.
//   • Placement: an ask is its own small card placed after a card ENDS (the one the
//     learner is on when the trigger fires), never over a playing video and never
//     before playback. Every surface of §2.14 (end-of-card chip, its own card, the
//     "why" line, the news sheet) is drawn as that card on the device for now; the goals
//     ask moves to a Kiri message when Kiri is built. An ask card is not media: it
//     counts against the media share like any non-content card.
//   • `profileCompleteness`: the taste part (a follow, or ≥ 3 domains with evidence),
//     news (preferences set or news switched off), the level (placed or self-reported)
//     and goals (set or skipped), each a quarter.
//
//  Answers are enumerated tokens, never free text; they are written through the
//  owners' APIs (`LearnerProfile`, `FollowStore`, `NewsPreferenceStore`, the feed's
//  hidden kinds) by `FeedModel` (FeedProfiling.swift).
//
//  Language-agnostic: the copy names the language through its config's display name.
//

import Foundation

// MARK: - The catalogue

/// Where §2.14 puts an ask. The device draws every one as its own small card for now.
nonisolated enum ProfilingSurface: String, Codable, Hashable, Sendable {
    case endOfCard, card, kiri, whyLine, newsSheet
}

/// What an answer fills.
nonisolated enum ProfilingField: String, Hashable, Sendable {
    case follows, newsPreferences, goals, levelBand, country
}

/// The six asks of §2.14.
nonisolated enum ProfilingAskId: String, Codable, CaseIterable, Hashable, Sendable {
    /// "More like this?" (Yes · Follow <creator> · Not really).
    case moreLikeThis
    /// "What news do you want?"
    case newsWanted
    /// "What do you want <language> for?"
    case goals
    /// "How much <language> do you already know?"
    case levelBand
    /// "Follow <topic>?"
    case followTopic
    /// "Your country for news?"
    case newsCountry

    var fills: ProfilingField {
        switch self {
        case .moreLikeThis, .followTopic: return .follows
        case .newsWanted: return .newsPreferences
        case .goals: return .goals
        case .levelBand: return .levelBand
        case .newsCountry: return .country
        }
    }

    var surface: ProfilingSurface {
        switch self {
        case .moreLikeThis: return .endOfCard
        case .newsWanted: return .endOfCard
        case .goals: return .kiri
        case .levelBand: return .card
        case .followTopic: return .whyLine
        case .newsCountry: return .newsSheet
        }
    }

    /// The telemetry token of the natural moment (`profile_ask_*.trigger`).
    var trigger: String {
        switch self {
        case .moreLikeThis: return "longWatch"
        case .newsWanted: return "firstNewsRead"
        case .goals: return "firstWeekDay"
        case .levelBand: return "levelSignals"
        case .followTopic: return "topicRun"
        case .newsCountry: return "newsWithoutCountry"
        }
    }

    /// "More like this?" may be asked again (for other creators); the others once.
    var isRepeatable: Bool { self == .moreLikeThis }

    /// The base value of information (the expected change in the feed if answered).
    var baseValue: Double {
        switch self {
        case .moreLikeThis: return Tuning.profilingValueMoreLikeThis
        case .newsWanted: return Tuning.profilingValueNews
        case .goals: return Tuning.profilingValueGoals
        case .levelBand: return Tuning.profilingValueLevel
        case .followTopic: return Tuning.profilingValueFollowTopic
        case .newsCountry: return Tuning.profilingValueNewsCountry
        }
    }

    /// Days before the same ask may be shown again (a repeatable ask's spacing).
    var cooldownDays: Int { isRepeatable ? 1 : max(1, Tuning.profilingRetryAfterDays) }
}

/// An answer: an enumerated token (telemetry's `answer`), never free text.
nonisolated enum ProfilingAnswer: String, Codable, CaseIterable, Hashable, Sendable {
    // More like this?
    case yes, follow, notReally
    // News
    case intl, country, interests, mix, off
    // Goals (the chosen goals travel separately)
    case goals, skip
    // Level
    case noneYet, some, aLot
    // Country
    case settings
}

/// One ask to show: the catalogue entry plus what the card names.
nonisolated struct ProfilingAsk: Hashable, Sendable {
    let id: ProfilingAskId
    /// The creator, outlet or topic the ask is about ("More like this?", "Follow <topic>?").
    var handle: FeedFollowHandle? = nil
    /// The topic nodes of the card that triggered it (a "yes" declares them as interests).
    var topicIds: [Int] = []
    /// The value it won with.
    var value: Double = 0

    var trigger: String { id.trigger }

    /// The answers the card offers, in order.
    var answers: [ProfilingAnswer] {
        switch id {
        case .moreLikeThis:
            return handle.map { $0.kind == .topic } == false ? [.yes, .follow, .notReally] : [.yes, .notReally]
        case .newsWanted: return [.intl, .country, .interests, .mix, .off]
        case .goals: return [.goals, .skip]
        case .levelBand: return [.noneYet, .some, .aLot]
        case .followTopic: return [.follow, .notReally]
        case .newsCountry: return [.settings, .notReally]
        }
    }
}

// MARK: - History (persisted in the profile, synced with the account)

/// One ask's history.
nonisolated struct ProfilingAskRecord: Codable, Hashable, Sendable {
    var shown: Int = 0
    var lastShownAt: Date? = nil
    var skipped: Int = 0
    /// Skips since the last answer ("More like this?" stops after two in a row).
    var consecutiveSkips: Int = 0
    var lastSkippedAt: Date? = nil
    var answered: Int = 0
    var lastAnsweredAt: Date? = nil
    var lastAnswer: ProfilingAnswer? = nil

    init() {}

    private enum CodingKeys: String, CodingKey {
        case shown, lastShownAt, skipped, consecutiveSkips, lastSkippedAt, answered, lastAnsweredAt, lastAnswer
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        shown = max(0, (try? c.decodeIfPresent(Int.self, forKey: .shown)) ?? 0)
        lastShownAt = (try? c.decodeIfPresent(Date.self, forKey: .lastShownAt)) ?? nil
        skipped = max(0, (try? c.decodeIfPresent(Int.self, forKey: .skipped)) ?? 0)
        consecutiveSkips = max(0, (try? c.decodeIfPresent(Int.self, forKey: .consecutiveSkips)) ?? 0)
        lastSkippedAt = (try? c.decodeIfPresent(Date.self, forKey: .lastSkippedAt)) ?? nil
        answered = max(0, (try? c.decodeIfPresent(Int.self, forKey: .answered)) ?? 0)
        lastAnsweredAt = (try? c.decodeIfPresent(Date.self, forKey: .lastAnsweredAt)) ?? nil
        let raw = (try? c.decodeIfPresent(String.self, forKey: .lastAnswer)) ?? nil
        lastAnswer = raw.flatMap(ProfilingAnswer.init(rawValue:))
    }

    func merged(with other: ProfilingAskRecord) -> ProfilingAskRecord {
        func later(_ a: Date?, _ b: Date?) -> Date? {
            switch (a, b) {
            case let (a?, b?): return max(a, b)
            default: return a ?? b
            }
        }
        var out = ProfilingAskRecord()
        out.shown = max(shown, other.shown)
        out.lastShownAt = later(lastShownAt, other.lastShownAt)
        out.skipped = max(skipped, other.skipped)
        out.lastSkippedAt = later(lastSkippedAt, other.lastSkippedAt)
        out.answered = max(answered, other.answered)
        out.lastAnsweredAt = later(lastAnsweredAt, other.lastAnsweredAt)
        let otherNewer = (other.lastAnsweredAt ?? .distantPast) > (lastAnsweredAt ?? .distantPast)
        out.lastAnswer = otherNewer ? other.lastAnswer : (lastAnswer ?? other.lastAnswer)
        let otherActedLater = max(other.lastAnsweredAt ?? .distantPast, other.lastSkippedAt ?? .distantPast)
            > max(lastAnsweredAt ?? .distantPast, lastSkippedAt ?? .distantPast)
        out.consecutiveSkips = otherActedLater ? other.consecutiveSkips : consecutiveSkips
        return out
    }
}

/// The asks' history of one language.
nonisolated struct ProfilingState: Codable, Hashable, Sendable {
    /// The first time the feed opened in this language (day 1 of the first week).
    var firstSeenAt: Date? = nil
    var records: [String: ProfilingAskRecord] = [:]
    /// Asks shown per day of the first week ("1" … "7", later days too).
    var shownByDay: [String: Int] = [:]
    var lastAskAt: Date? = nil

    init() {}

    func record(_ id: ProfilingAskId) -> ProfilingAskRecord { records[id.rawValue] ?? ProfilingAskRecord() }

    /// Day 1 is the first open's calendar day; nil before the first open.
    func dayIndex(at now: Date, calendar: Calendar) -> Int {
        guard let first = firstSeenAt else { return 1 }
        let days = calendar.dateComponents([.day], from: calendar.startOfDay(for: first), to: calendar.startOfDay(for: now)).day ?? 0
        return max(1, days + 1)
    }

    func shown(onDay day: Int) -> Int { shownByDay[String(day)] ?? 0 }

    mutating func noteOpened(at now: Date) {
        if firstSeenAt == nil || now < firstSeenAt! { firstSeenAt = now }
    }

    mutating func noteShown(_ id: ProfilingAskId, day: Int, at now: Date) {
        var r = record(id)
        r.shown += 1
        r.lastShownAt = now
        records[id.rawValue] = r
        shownByDay[String(day), default: 0] += 1
        lastAskAt = now
    }

    mutating func noteSkipped(_ id: ProfilingAskId, at now: Date) {
        var r = record(id)
        r.skipped += 1
        r.consecutiveSkips += 1
        r.lastSkippedAt = now
        records[id.rawValue] = r
    }

    mutating func noteAnswered(_ id: ProfilingAskId, answer: ProfilingAnswer, at now: Date) {
        var r = record(id)
        r.answered += 1
        r.consecutiveSkips = 0
        r.lastAnsweredAt = now
        r.lastAnswer = answer
        records[id.rawValue] = r
    }

    /// Whether `id` may be asked now (answered, skipped twice, cooling down or not).
    func isOpen(_ id: ProfilingAskId, at now: Date) -> Bool {
        let r = record(id)
        if id.isRepeatable {
            if r.consecutiveSkips >= 2 { return false }
        } else {
            if r.answered > 0 || r.skipped >= 2 { return false }
        }
        let cooldown = Double(id.cooldownDays) * 86_400
        if let shown = r.lastShownAt, now.timeIntervalSince(shown) < cooldown { return false }
        if !id.isRepeatable, r.skipped == 1, let skipped = r.lastSkippedAt,
           now.timeIntervalSince(skipped) < Double(max(0, Tuning.profilingRetryAfterDays)) * 86_400 { return false }
        return true
    }

    private enum CodingKeys: String, CodingKey { case firstSeenAt, records, shownByDay, lastAskAt }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        firstSeenAt = (try? c.decodeIfPresent(Date.self, forKey: .firstSeenAt)) ?? nil
        records = (try? c.decodeIfPresent([String: ProfilingAskRecord].self, forKey: .records)) ?? [:]
        shownByDay = ((try? c.decodeIfPresent([String: Int].self, forKey: .shownByDay)) ?? [:]).mapValues { max(0, $0) }
        lastAskAt = (try? c.decodeIfPresent(Date.self, forKey: .lastAskAt)) ?? nil
    }

    func merged(with other: ProfilingState) -> ProfilingState {
        var out = self
        switch (firstSeenAt, other.firstSeenAt) {
        case let (a?, b?): out.firstSeenAt = min(a, b)
        default: out.firstSeenAt = firstSeenAt ?? other.firstSeenAt
        }
        for (key, theirs) in other.records { out.records[key] = (records[key] ?? ProfilingAskRecord()).merged(with: theirs) }
        for (day, n) in other.shownByDay { out.shownByDay[day] = max(shownByDay[day] ?? 0, n) }
        switch (lastAskAt, other.lastAskAt) {
        case let (a?, b?): out.lastAskAt = max(a, b)
        default: out.lastAskAt = lastAskAt ?? other.lastAskAt
        }
        return out
    }
}

// MARK: - Moments and session

/// What one content card's end says, as the asks read it.
nonisolated struct ProfilingContentMoment: Hashable, Sendable {
    var isVideo: Bool = false
    var isNews: Bool = false
    /// Watched fraction of the window (videos); nil otherwise.
    var watchedFraction: Double? = nil
    /// The window played again.
    var looped: Bool = false
    var dwellSeconds: Double = 0
    /// The learner opened the full article or video.
    var openedFull: Bool = false
    /// The creator or outlet a "More like this?" may offer to follow (nil: none).
    var creatorHandle: FeedFollowHandle? = nil
    var creatorFollowed: Bool = false
    /// The card's domain has little bandit evidence (taste is still guessing).
    var domainLowEvidence: Bool = false
    /// The card's main level-2 node and whether it is followed.
    var level2Node: Int? = nil
    var level2Label: String? = nil
    var level2Followed: Bool = false
    /// The card's topic nodes.
    var topicIds: [Int] = []
    /// The card sat in the learner's comfort (or easy) zone.
    var comfortable: Bool = false
    /// The learner said "Too hard" on it, or it was well above their window.
    var tooHard: Bool = false

    /// Watched to the end (at least `profilingLongWatchFraction`, or looped).
    var completed: Bool { isVideo && (looped || (watchedFraction ?? 0) >= Tuning.profilingLongWatchFraction) }

    /// A news card read for real (opened, or on screen at least `profilingNewsReadSeconds`).
    var newsRead: Bool { isNews && (openedFull || dwellSeconds >= Tuning.profilingNewsReadSeconds) }
}

/// The natural moments the scheduler is asked at.
nonisolated enum ProfilingMoment: Hashable, Sendable {
    /// A content card left the screen.
    case contentLeft(ProfilingContentMoment)
    /// A learning card left the screen (`isPack`: a word, phrase or scenario pack; `answered`).
    case learningLeft(isPack: Bool, answered: Bool)
}

/// One sitting, as the scheduler counts it (never persisted).
nonisolated struct ProfilingSession: Hashable, Sendable {
    /// Content cards that left the screen this session.
    private(set) var contentCardsLeft = 0
    private(set) var asksShown = 0
    /// Completions per creator key this session.
    private(set) var creatorCompletions: [String: Int] = [:]
    /// Completions per level-2 node this session.
    private(set) var nodeCompletions: [Int: Int] = [:]
    private(set) var comfortableCompletions = 0
    private(set) var tooHardSignals = 0
    private(set) var packAnswered = false

    init() {}

    /// Book a moment (before the scheduler reads it).
    mutating func note(_ moment: ProfilingMoment) {
        switch moment {
        case .contentLeft(let m):
            contentCardsLeft += 1
            if m.completed || m.newsRead {
                if let key = m.creatorHandle?.id { creatorCompletions[key, default: 0] += 1 }
                if let node = m.level2Node { nodeCompletions[node, default: 0] += 1 }
                if m.comfortable { comfortableCompletions += 1 }
            }
            if m.tooHard { tooHardSignals += 1 }
        case .learningLeft(let isPack, let answered):
            if isPack && answered { packAnswered = true }
        }
    }

    /// A "Too hard" said on a card (the difficulty chip or the ⋯ sheet).
    mutating func noteTooHard() { tooHardSignals += 1 }

    mutating func noteShown() { asksShown += 1 }

    func completions(of handle: FeedFollowHandle) -> Int { creatorCompletions[handle.id] ?? 0 }
}

/// What the scheduler reads about the learner and their feed.
nonisolated struct ProfilingFeedState: Hashable, Sendable {
    /// Day of the first week (1 = the first open's day).
    var dayIndex: Int = 1
    /// News switched off in the feed settings.
    var newsHidden: Bool = false
    /// The share of news the feed carries for this learner (0 when none).
    var newsShare: Double = 0
    /// News preferences already stated (an emphasis, a country, or the news ask answered).
    var newsSet: Bool = false
    /// The learner's band is narrow: placed, or self-reported.
    var levelKnown: Bool = false
    /// A country is known for "My country" news (picked, or the device region).
    var countryKnown: Bool = true
    var followsCount: Int = 0
    /// Level-1 domains whose bandit holds `profilingDomainEvidenceMin`.
    var domainsWithEvidence: Int = 0
}

// MARK: - The scheduler

nonisolated enum ProfilingAsks {
    /// The ask to show at this moment, or nil.
    static func nextAsk(state: ProfilingState, profile: LearnerProfile, session: ProfilingSession,
                        feed: ProfilingFeedState, moment: ProfilingMoment, now: Date) -> ProfilingAsk? {
        guard session.asksShown < max(0, Tuning.profilingMaxAsksPerSession),
              session.contentCardsLeft >= max(0, Tuning.profilingQuietCards),
              state.shown(onDay: feed.dayIndex) < max(0, Tuning.profilingMaxAsksPerDay) else { return nil }
        let inWindow = feed.dayIndex <= max(1, Tuning.profilingWindowDays)
        if !inWindow, let last = state.lastAskAt,
           now.timeIntervalSince(last) < Double(max(1, Tuning.profilingLateAskEvery)) * 86_400 { return nil }
        var due: [ProfilingAsk] = []
        for id in ProfilingAskId.allCases where (inWindow || id == .moreLikeThis) && state.isOpen(id, at: now) {
            if let ask = candidate(id, profile: profile, session: session, feed: feed, moment: moment, state: state) {
                due.append(ask)
            }
        }
        return due.enumerated().max { a, b in
            a.element.value != b.element.value ? a.element.value < b.element.value : a.offset > b.offset
        }?.element
    }

    /// `id`'s ask if its trigger holds now, with its value.
    static func candidate(_ id: ProfilingAskId, profile: LearnerProfile, session: ProfilingSession,
                          feed: ProfilingFeedState, moment: ProfilingMoment, state: ProfilingState) -> ProfilingAsk? {
        let content: ProfilingContentMoment?
        if case .contentLeft(let m) = moment { content = m } else { content = nil }
        switch id {
        case .moreLikeThis:
            guard let m = content, m.completed, !m.creatorFollowed else { return nil }
            let byCreator = m.creatorHandle.map { session.completions(of: $0) >= max(1, Tuning.profilingCreatorCompletions) } ?? false
            guard m.domainLowEvidence || byCreator else { return nil }
            let value = id.baseValue + (m.domainLowEvidence ? Tuning.profilingValueLowEvidenceBonus : 0)
            return ProfilingAsk(id: id, handle: m.creatorHandle, topicIds: m.topicIds, value: value)
        case .newsWanted:
            guard let m = content, m.newsRead, !feed.newsHidden, !feed.newsSet else { return nil }
            let value = feed.newsShare > 0 ? id.baseValue : Tuning.profilingValueNewsNoShare
            return ProfilingAsk(id: id, handle: nil, topicIds: [], value: value)
        case .goals:
            guard feed.dayIndex >= max(1, Tuning.profilingGoalsFromDay), !profile.goalsAnswered else { return nil }
            return ProfilingAsk(id: id, value: id.baseValue)
        case .levelBand:
            guard !feed.levelKnown, profile.levelSelfReport == nil else { return nil }
            let signals = session.packAnswered
                || session.comfortableCompletions >= max(1, Tuning.profilingLevelEasyCompletions)
                || session.tooHardSignals >= max(1, Tuning.profilingLevelTooHardSignals)
            guard signals else { return nil }
            return ProfilingAsk(id: id, value: id.baseValue)
        case .followTopic:
            guard let m = content, let node = m.level2Node, !m.level2Followed,
                  (session.nodeCompletionsCount(node)) >= max(1, Tuning.profilingTopicCompletions) else { return nil }
            let handle = FeedFollowHandle(kind: .topic, ref: String(node), label: m.level2Label ?? "")
            return ProfilingAsk(id: id, handle: handle, topicIds: [node], value: id.baseValue)
        case .newsCountry:
            let news = state.record(.newsWanted)
            guard !feed.countryKnown, !feed.newsHidden, news.lastAnswer == .country || news.lastAnswer == .mix else { return nil }
            return ProfilingAsk(id: id, value: id.baseValue)
        }
    }

    // MARK: Completeness

    /// The taste part: a follow makes it whole; otherwise domains with evidence, up to `profilingCompletenessDomains`.
    static func tastePart(_ feed: ProfilingFeedState) -> Double {
        if feed.followsCount > 0 { return 1 }
        let need = Double(max(1, Tuning.profilingCompletenessDomains))
        return min(1, Double(max(0, feed.domainsWithEvidence)) / need)
    }

    /// `profileCompleteness` (§2.14): taste, news, level and goals, a quarter each, 0…1.
    static func profileCompleteness(profile: LearnerProfile, feed: ProfilingFeedState) -> Double {
        let news: Double = (feed.newsSet || feed.newsHidden) ? 1 : 0
        let level: Double = (feed.levelKnown || profile.levelSelfReport != nil) ? 1 : 0
        let goals: Double = profile.goalsAnswered ? 1 : 0
        return (tastePart(feed) + news + level + goals) / 4
    }

    /// Whether the learner counts as fully tailored.
    static func isTailored(profile: LearnerProfile, feed: ProfilingFeedState) -> Bool {
        profileCompleteness(profile: profile, feed: feed) >= Tuning.profilingCompletenessTarget - 1e-9
    }
}

nonisolated extension ProfilingSession {
    /// Completions of a level-2 node this session.
    func nodeCompletionsCount(_ node: Int) -> Int { nodeCompletions[node] ?? 0 }
}

// MARK: - English copy

nonisolated enum ProfilingCopy {
    static func title(_ ask: ProfilingAsk, languageName: String) -> String {
        switch ask.id {
        case .moreLikeThis: return "More like this?"
        case .newsWanted: return "What news do you want?"
        case .goals: return "What are you learning \(languageName) for?"
        case .levelBand: return "How much \(languageName) do you already know?"
        case .followTopic: return "Follow \(ask.handle?.label ?? "this topic")?"
        case .newsCountry: return "Which country's news?"
        }
    }

    static func detail(_ ask: ProfilingAsk) -> String {
        switch ask.id {
        case .moreLikeThis:
            if let name = ask.handle?.label, !name.isEmpty { return "You watched \(name) to the end." }
            return "You watched that one to the end."
        case .newsWanted: return "Okiri rewrites stories from any outlet at your level."
        case .goals: return "Pick any that fit. It shapes your feed and the scenarios you practise."
        case .levelBand: return "So the feed starts at the right level. A placement test is always in Learn."
        case .followTopic: return "You keep finishing these. Following keeps them coming."
        case .newsCountry: return "Pick a country for \"My country\" news."
        }
    }

    static func label(_ answer: ProfilingAnswer, ask: ProfilingAsk) -> String {
        switch answer {
        case .yes: return "Yes, more like this"
        case .follow:
            if let name = ask.handle?.label, !name.isEmpty { return "Follow \(name)" }
            return "Follow"
        case .notReally: return ask.id == .moreLikeThis ? "Not really" : "Not now"
        case .intl: return "World news"
        case .country: return "My country"
        case .interests: return "My interests"
        case .mix: return "A mix"
        case .off: return "No news"
        case .goals: return "Done"
        case .skip: return "Skip"
        case .noneYet: return LevelSelfReport.noneYet.label
        case .some: return LevelSelfReport.some.label
        case .aLot: return LevelSelfReport.aLot.label
        case .settings: return "Choose a country"
        }
    }

    static let headline = "Quick question"
    static let skipHint = "Optional. Change it any time in Settings."
}
