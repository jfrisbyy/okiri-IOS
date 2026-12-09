//
//  FeedItem.swift
//  Okiri
//
//  The For You feed's value types: what a card is (`FeedKind`), what it is about
//  (`FeedTopic`), where it comes from (`FeedSource`), the video it plays
//  (`FeedVideo`), the quick check it asks (`FeedQuickCheck`), the language the
//  feed is built for (`FeedLanguage`), and the saved-card record the Profile grid
//  shows (`SavedFeedItem`). Pure data: no networking, no views, so the Linux
//  harness compiles and tests every rule here.
//
//  No French is authored in this file. Every French string a card carries comes
//  from a video's metadata, a news article, the learner's own saved words or the
//  bundled speaking prompts.
//

import Foundation

// MARK: - Kind

/// The card types the feed composes.
nonisolated enum FeedKind: String, Codable, CaseIterable, Hashable, Sendable, Identifiable {
    /// A vertical YouTube Short, played whole.
    case short
    /// A window cut from a long YouTube video (`ClipFinder`).
    case clip
    /// A news snap opening the existing reader.
    case news
    /// A word the learner saved or met, with three meanings to choose from.
    case quickCheck
    /// A bundled speaking prompt that opens Speak.
    case speakPrompt
    /// The daily card pinned first: continue the lesson, reviews due, the level ring
    /// and one highlight (pass 2). Exactly one per feed; never hidden.
    case today
    /// A one-minute lesson: one concept's rule and 3–4 of its authored items (pass 2).
    case microLesson
    /// A progress moment: a concept mastered, the week's words, a level-up (pass 2).
    case progress
    /// A short spoken scene: a situation, a character's opening line, "Answer out
    /// loud" (pass 3, `FeedScenes`).
    case talkScene
    /// An incoming message thread the learner answers by typing or with a
    /// suggested reply (pass 3, `FeedScenes`).
    case textScene

    var id: String { rawValue }

    /// English label for the feed-settings toggles.
    var label: String {
        switch self {
        case .short: return "Shorts"
        case .clip: return "Clips from long videos"
        case .news: return "News"
        case .quickCheck: return "Quick checks"
        case .speakPrompt: return "Speaking prompts"
        case .today: return "Today"
        case .microLesson: return "Mini lessons"
        case .progress: return "Progress"
        case .talkScene: return "Talk scenes"
        case .textScene: return "Text scenes"
        }
    }

    /// SF Symbol for the feed-settings toggles.
    var systemImage: String {
        switch self {
        case .short: return "play.rectangle.on.rectangle"
        case .clip: return "film"
        case .news: return "newspaper"
        case .quickCheck: return "checkmark.circle"
        case .speakPrompt: return "mic"
        case .today: return "sun.max"
        case .microLesson: return "graduationcap"
        case .progress: return "chart.line.uptrend.xyaxis"
        case .talkScene: return "waveform"
        case .textScene: return "message"
        }
    }

    /// Content cards come from sources and are ranked; every other kind is
    /// inserted by `FeedRanker` (the Today card pinned first, the rest at a cadence).
    var isContent: Bool {
        switch self {
        case .short, .clip, .news: return true
        case .quickCheck, .speakPrompt, .today, .microLesson, .progress, .talkScene, .textScene: return false
        }
    }

    /// Cards that play a video.
    var isVideo: Bool { self == .short || self == .clip }

    /// Whether the learner can turn this kind off in feed settings. The Today card
    /// is the feed's front door and is never hidden.
    var isHideable: Bool { self != .today }

    /// The kinds the feed-settings "What to show" toggles list, in order.
    static var hideableCases: [FeedKind] { allCases.filter { $0.isHideable } }
}

// MARK: - Topic

/// What a card is about. Mapped from YouTube's category id and from the news
/// category, so the learner's taste is learned across both.
nonisolated enum FeedTopic: String, Codable, CaseIterable, Hashable, Sendable, Identifiable {
    case education, music, entertainment, comedy, film, gaming, sports, travel, lifestyle
    case news, politics, culture, science, technology, economy, society, environment
    /// Quick checks and speaking prompts: the learner's own practice.
    case learning

    var id: String { rawValue }

    /// English label for the "What it learned about you" bars and the details sheet.
    var label: String {
        switch self {
        case .education: return "Education"
        case .music: return "Music"
        case .entertainment: return "Entertainment"
        case .comedy: return "Comedy"
        case .film: return "Film & animation"
        case .gaming: return "Gaming"
        case .sports: return "Sports"
        case .travel: return "Travel"
        case .lifestyle: return "Lifestyle"
        case .news: return "News"
        case .politics: return "Politics"
        case .culture: return "Culture"
        case .science: return "Science"
        case .technology: return "Tech"
        case .economy: return "Economy"
        case .society: return "Society"
        case .environment: return "Environment"
        case .learning: return "Practice"
        }
    }

    /// The topic for a YouTube Data API category id (nil for an unknown id).
    init?(youTubeCategoryId id: String?) {
        guard let id else { return nil }
        switch id.trimmingCharacters(in: .whitespaces) {
        case "1": self = .film
        case "2", "15", "22", "26": self = .lifestyle
        case "10": self = .music
        case "17": self = .sports
        case "19": self = .travel
        case "20": self = .gaming
        case "23": self = .comedy
        case "24": self = .entertainment
        case "25": self = .politics
        case "27": self = .education
        case "28": self = .science
        case "29": self = .society
        default: return nil
        }
    }

    /// The topic for a news category (`.all` reads as general news).
    init(newsCategory: NewsCategory) {
        switch newsCategory {
        case .all: self = .news
        case .politics: self = .politics
        case .culture: self = .culture
        case .sports: self = .sports
        case .science: self = .science
        case .economy: self = .economy
        case .society: self = .society
        case .environment: self = .environment
        case .technology: self = .technology
        }
    }

    /// Topics a learner's taste is learned for (practice cards are not a taste).
    static var tasteTopics: [FeedTopic] { allCases.filter { $0 != .learning } }
}

// MARK: - Source

/// Where a card's content lives.
nonisolated enum FeedPlatform: String, Codable, Hashable, Sendable {
    case youtube, news, okiri

    /// English label for the source pill ("creator · YouTube").
    var label: String {
        switch self {
        case .youtube: return "YouTube"
        case .news: return "News"
        case .okiri: return "Okiri"
        }
    }
}

/// Who made a card and where the original is.
nonisolated struct FeedSource: Codable, Hashable, Sendable {
    /// Channel, outlet or "Okiri" — never invented.
    let creator: String
    let platform: FeedPlatform
    /// The original (a YouTube watch URL or the article URL), when there is one.
    let url: String?
    /// FE-8: what spacing and "not interested" group the card under when it is not
    /// its `creator`. An Okiri summary's creator is always "Okiri" (it is never
    /// attributed to the outlet), so its outlet ("outlet:<id>") keys it instead:
    /// turning one outlet down never mutes every summary.
    var groupKey: String? = nil

    /// Lower-cased, trimmed creator (or `groupKey`) used for spacing and "not interested".
    var creatorKey: String { FeedSource.key(for: groupKey ?? creator) }

    static func key(for creator: String) -> String {
        creator.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
}

// MARK: - Video

/// The part of a window of a long video the feed plays.
nonisolated struct ClipWindow: Codable, Hashable, Sendable {
    let start: Double
    let end: Double
    var duration: Double { max(0, end - start) }

    func contains(_ time: Double) -> Bool { time >= start && time <= end }

    /// Where the player must seek to keep playing only this window: the start
    /// when playback reached the end (loop) or is before the start by more than
    /// `Tuning.feedClipSeekTolerance`; nil while inside it.
    func seekTarget(at time: Double) -> Double? {
        if time >= end || time < start - Tuning.feedClipSeekTolerance { return start }
        return nil
    }
}

/// The video a Short or clip card plays.
nonisolated struct FeedVideo: Hashable, Sendable {
    let videoId: String
    let durationSeconds: Int
    /// Start of the chosen window (clips only; nil until `ClipFinder` has run).
    var clipStart: Double? = nil
    /// End of the chosen window (clips only; nil until `ClipFinder` has run).
    var clipEnd: Double? = nil
    /// True for a vertical Short played whole.
    let isShort: Bool
    let thumbnailUrl: String
    /// The video's metadata says its audio is in the feed language.
    let isTargetLanguageAudio: Bool
    /// A non-target-language video, allowed only as a clip once the transcript
    /// service yields captions in the feed language (`FeedModel.prepareClip`).
    let requiresTargetTranscript: Bool
    var reviewedScriptLocator: ReviewedScriptMediaLocator? = nil
    /// A choice for this presentation only. It has no saved-excerpt grant.
    var hasPreparedWindow = false

    /// The chosen window, once both ends are known.
    var clipWindow: ClipWindow? {
        guard let clipStart, let clipEnd, clipEnd > clipStart else { return nil }
        return ClipWindow(start: clipStart, end: clipEnd)
    }

    /// Whole minutes of the full video, at least 1 ("Full episode · N min").
    var fullMinutes: Int { max(1, Int((Double(durationSeconds) / 60).rounded())) }
}

// MARK: - Quick check

/// A word the learner saved or met, with three meanings: the correct one and two
/// distractors drawn from OTHER saved words' existing translations.
nonisolated struct FeedQuickCheck: Hashable, Sendable {
    let gapId: String
    /// The French word, exactly as saved.
    let french: String
    /// Three English meanings in display order.
    let options: [String]
    /// Index of the gap's own meaning in `options`.
    let correctIndex: Int
    /// The concept the word belongs to, when it is linked (authored content, a
    /// placement, or a confident tag): its answer is then concept evidence (D6).
    var conceptId: String? = nil
    /// A typed RECALL check instead of a meaning pick: the learner produces the
    /// form from one of a concept's authored items (`options` is then empty).
    var recall: FeedTypedPrompt? = nil

    func isCorrect(_ index: Int) -> Bool { index == correctIndex }
    /// True for a typed recall check.
    var isRecall: Bool { recall != nil }
}

// MARK: - Typed recall

/// A typed recall question built by `LessonScheduler` from one of a concept's
/// authored items: a fill-blank on its example sentence, or a translation of its
/// meaning into French. Graded by `AnswerGrader`, exactly as in a lesson.
nonisolated struct FeedTypedPrompt: Hashable, Sendable {
    let gapId: String
    let conceptId: String?
    /// `.fillBlank` or `.translation`.
    let kind: QuestionKind
    /// The blanked example sentence, or "Translate to French:".
    let prompt: String
    /// Translation only: the English to put into French; empty for a fill-blank.
    let statement: String
    /// The example's English for a fill-blank, when it does not give the answer away.
    let hint: String?
    /// The answer as the content prints it.
    let answer: String
    /// What the learner reads once answered (the completed sentence, the note).
    let explanation: String?
    /// Lenient forms accepted as close enough, with the exact `answer` shown alongside
    /// (a library item's checked `closeEnough` list; empty for authored content).
    var closeEnough: [String] = []
    /// A staged contextual recall must still belong to an eligible need at grading time.
    var practiceOrigin: SpeakEvidenceOrigin? = nil
}

// MARK: - Say it (a concept line, said from the English)

/// One of a concept's authored example sentences to SAY: the card shows the English,
/// the learner says it in French, and the transcript is compared with the authored
/// line (`SayItGrader`) for light feedback. Practice, not scoring (pass 3): nothing
/// counts toward mastery or the level. No French is authored: the line, its English and its
/// target forms (the item's blank and accepted alternatives) are the content's own.
nonisolated struct FeedSayIt: Hashable, Sendable {
    let conceptId: String
    let conceptName: String
    let gapId: String
    /// The English the learner puts into French (the authored example's translation).
    let english: String
    /// The authored French line, shown after the attempt or on request.
    let line: String
    /// The concept's form inside the line (the item's blank) and its accepted alternatives.
    let targetForms: [String]
}

/// Why a learning card is in the feed when it is there to PROVE a concept: the
/// concept and the requirement of the mastery rule it serves (`MasteryRule`).
nonisolated struct FeedProvingTag: Hashable, Sendable {
    let conceptId: String
    let requirement: MasteryRequirement
}

// MARK: - Today

/// One line the Today card leads with, changing day to day.
nonisolated enum FeedTodayHighlight: Hashable, Sendable {
    /// A concept mastered through practice in the last few days (its existing name).
    case conceptMastered(name: String)
    /// Words that reached mastery in the last seven days.
    case wordsLearned(count: Int)
    /// Words the learner saved in the last seven days.
    case wordsSaved(count: Int)
    /// The current practice streak, in days.
    case streak(days: Int)

    /// The highlight as one English line.
    var line: String {
        switch self {
        case .conceptMastered(let name):
            return "You mastered \(name)"
        case .wordsLearned(let count):
            return count == 1 ? "1 word learned this week" : "\(count) words learned this week"
        case .wordsSaved(let count):
            return count == 1 ? "1 word saved this week" : "\(count) words saved this week"
        case .streak(let days):
            return "\(days)-day streak — keep it going"
        }
    }

    /// SF Symbol for the highlight.
    var systemImage: String {
        switch self {
        case .conceptMastered: return "star.fill"
        case .wordsLearned: return "checkmark.seal.fill"
        case .wordsSaved: return "bookmark.fill"
        case .streak: return "flame.fill"
        }
    }
}

/// What the Today card shows, read from the store once per load (`FeedPractice.today`).
nonisolated struct FeedToday: Hashable, Sendable {
    /// The day this card is for ("yyyy-MM-dd").
    let dayKey: String
    /// The concept the next full lesson teaches ("Continue your lesson"), nil when
    /// nothing is ready to teach.
    let nextLessonConceptId: String?
    /// That concept's existing name, nil with no next lesson.
    let nextLessonTitle: String?
    /// Cards due for review now (`AppStore.dueNowCount`).
    let reviewsDue: Int
    /// The level ring's fill, 0…1 (`LevelRingSummary`).
    let levelFraction: Double
    /// Inside the ring: the level, or "—" before placement.
    let levelBadge: String
    /// What the ring counts toward, one English line.
    let levelLine: String
    /// Current practice streak, in days.
    let streak: Int
    /// True when there is anything to mix ("Mix it up").
    let canMixItUp: Bool
    /// Today's highlight, nil when there is nothing to celebrate yet.
    let highlight: FeedTodayHighlight?

    /// "Continue your lesson" is offered.
    var hasNextLesson: Bool { nextLessonConceptId != nil }
    /// "N to review" is offered.
    var hasReviews: Bool { reviewsDue > 0 }
}

// MARK: - Micro lesson

/// One question of a micro lesson: a tap format (multiple choice or true/false)
/// or a typed recall format (fill-blank or translation), built by `LessonScheduler`
/// from one of the concept's authored items.
nonisolated struct FeedMicroItem: Hashable, Sendable, Identifiable {
    let gapId: String
    /// `.multipleChoice` or `.trueFalse`; `.fillBlank` or `.translation` when typed.
    let kind: QuestionKind
    /// The question line ("What does “…” mean?", "True or false?").
    let prompt: String
    /// The true/false statement; empty for multiple choice.
    let statement: String
    /// The options in display order ("True", "False" for true/false).
    let options: [String]
    /// Index of the right option in `options`.
    let correctIndex: Int
    /// What the learner reads once answered (the content's own note or meaning).
    let explanation: String?
    /// True/false only: the meaning the statement claims (for the mistake log).
    let claimedMeaning: String?
    /// A typed recall item (`.fillBlank` / `.translation`): the learner types the
    /// answer instead of tapping (`options` is then empty). Nil for a tap item.
    var typed: FeedTypedPrompt? = nil

    var id: String { gapId }

    func isCorrect(_ index: Int) -> Bool { typed == nil && index == correctIndex }
    /// True for a typed recall item.
    var isTyped: Bool { typed != nil }
}

/// A one-minute lesson: one concept, its one-line rule, one worked example and
/// 3–4 items. Every string is existing content: the rule and example from the
/// concept's skill card (or its description), the items from its authored gaps.
nonisolated struct FeedMicroLesson: Hashable, Sendable {
    let conceptId: String
    /// The concept's existing name.
    let conceptName: String
    /// The one-line rule (skill card rule, else the concept description).
    let rule: String
    /// One worked example from the skill card, French then English; never the
    /// sentence or headword of an item this lesson asks.
    let exampleFrench: String?
    let exampleEnglish: String?
    /// The skill card's common mistake, when it has one.
    let commonMistake: String?
    let items: [FeedMicroItem]
    var exampleSourceReference: SourceTextReference? = nil
    /// Reviewed annotation of the worked example, supplied by its content adapter.
    var exampleReadingAid: ScriptReadingAid? = nil

    @MainActor
    func readingPresentation(in store: AppStore) -> ScriptReadingAidPresentation {
        guard let source = exampleFrench, let reference = exampleSourceReference,
              let aid = exampleReadingAid else { return .unavailable }
        return aid.presentation(for: SourceTextCue(reference: reference, text: source), conceptId: conceptId, in: store)
    }
}

/// The learner's answers on one micro lesson card.
nonisolated struct FeedMicroScore: Hashable, Sendable {
    let correct: Int
    let answered: Int
    let total: Int

    var isFinished: Bool { total > 0 && answered >= total }
}

// MARK: - Progress

/// A progress moment the feed celebrates now and then (pass 2: they replace goals).
nonisolated enum FeedProgressMoment: Hashable, Sendable {
    /// A concept mastered through practice (its existing name).
    case conceptMastered(conceptId: String, name: String)
    /// Words saved and words learned (mastered) in the last seven days.
    case week(saved: Int, learned: Int)
    /// The learner reached a new level.
    case levelUp(CEFRLevel)
    /// A concept the rule had counted mastered slipped (wave 2): "Needs a refresh".
    /// `sinceDay` is the day key of the slip, so each slip earns one card.
    case conceptSlipping(conceptId: String, name: String, sinceDay: String)
}

/// A progress card's moment and its English copy.
nonisolated struct FeedProgress: Hashable, Sendable {
    let moment: FeedProgressMoment

    /// Short title ("Skill mastered").
    var headline: String {
        switch moment {
        case .conceptMastered: return "Skill mastered"
        case .week: return "Your week"
        case .levelUp: return "Level up"
        case .conceptSlipping: return "Needs a refresh"
        }
    }

    /// One English line under the title.
    var detail: String {
        switch moment {
        case .conceptMastered(_, let name):
            return "You've mastered \(name). It will come back now and then so it stays yours."
        case .week(let saved, let learned):
            func words(_ n: Int) -> String { n == 1 ? "1 word" : "\(n) words" }
            switch (saved > 0, learned > 0) {
            case (true, true): return "\(words(saved)) saved and \(words(learned)) learned this week."
            case (true, false): return "\(words(saved)) saved this week."
            default: return "\(words(learned)) learned this week."
            }
        case .levelUp(let level):
            return "You've reached \(level.rawValue). The feed now matches your new level."
        case .conceptSlipping(_, let name, _):
            return "Time for a quick refresh of \(name). Your feed will bring it back until it's yours again."
        }
    }

    /// SF Symbol for the card.
    var systemImage: String {
        switch moment {
        case .conceptMastered: return "star.circle.fill"
        case .week: return "calendar"
        case .levelUp: return "arrow.up.circle.fill"
        case .conceptSlipping: return "arrow.clockwise.circle.fill"
        }
    }
}

// MARK: - Item

/// One card of the For You feed.
nonisolated struct FeedItem: Identifiable, Hashable, Sendable {
    let id: String
    let kind: FeedKind
    let topic: FeedTopic
    /// CEFR level when the source states or estimates one (nil for YouTube videos).
    let level: CEFRLevel?
    let title: String
    let source: FeedSource
    /// When the content was published, for freshness (nil when unknown).
    var publishedAt: Date? = nil
    var video: FeedVideo? = nil
    var article: NewsArticle? = nil
    var quickCheck: FeedQuickCheck? = nil
    var speakPrompt: SpeakingPrompt? = nil
    /// The ranker's reason, as one English line ("Why you're seeing this").
    var why: String? = nil
    /// The Today card's day (`.today` only).
    var today: FeedToday? = nil
    /// The micro lesson's rule and items (`.microLesson` only).
    var microLesson: FeedMicroLesson? = nil
    /// A local script exercise carried by the existing Mini lessons filter and renderer slot.
    var scriptTeaching: ScriptTeachingItem? = nil
    var scriptTeachingScope: ScriptTeachingScope? = nil
    /// The progress moment (`.progress` only).
    var progress: FeedProgress? = nil
    /// A concept line to say from the English (`.speakPrompt` only, instead of a catalog prompt).
    var sayIt: FeedSayIt? = nil
    /// A Talk or Text scene (`.talkScene` / `.textScene` only).
    var scene: FeedScene? = nil
    /// Set when the card is there to prove a concept under the mastery rule (D6):
    /// the ranker prefers it among the learning cards that are due.
    var proving: FeedProvingTag? = nil

    // FE-8 (FeedItem v2): what a pool item carries (build plan §2.3, Appendix A).
    // All optional, so direct-YouTube, curated and cached v1 cards still work.
    /// ≤ 3 topic-tree nodes, weights summing to 1 (empty off the pool).
    var topics: [FeedTopicWeight] = []
    /// The lexical profile of the played window, Short or summary (lemma ids and bands, never ranks).
    var lex: FeedLexProfile? = nil
    /// Smoothed engagement rates for the learner's band (aggregates across learners).
    var priors: FeedItemPriors? = nil
    /// Which server source nominated the card, its score and propensity.
    var origin: FeedOrigin? = nil
    /// `level` is an estimate (shown as "≈").
    var levelIsEstimate: Bool = false
    /// The band this item is a first-session starter for.
    var starterBand: CEFRLevel? = nil
    /// The card touches a sensitive topic node.
    var sensitive: Bool = false
    /// The YouTube channel id (a channel follow handle).
    var channelId: String? = nil
    /// Made for learners (clear speech, captions).
    var learnerFriendly: Bool = false
    /// An Okiri summary's structured credit (outlet, original, image); nil otherwise.
    var newsCredit: FeedNewsCredit? = nil
    /// Tagged music by the topic tree (YouTube's music category also reads as `topic == .music`).
    var isMusicTagged: Bool = false
    /// Task #35: the official Okiri account a card comes from (shown "By Okiri"); nil for everything else.
    var official: FeedOfficialCredit? = nil
    /// Wave 5, the headline sandwich (`HeadlineSandwich`): the headline in the learner's native
    /// language and one short A1 target-language line, both from the server; nil when absent.
    var nativeHeadline: String? = nil
    var targetLine: String? = nil

    static func scriptLesson(_ item: ScriptTeachingItem, scope: ScriptTeachingScope) -> FeedItem {
        FeedItem(id: "script-teaching:\(scope.targetCode):\(scope.revision):\(item.id)",
                 kind: .microLesson, topic: .learning, level: .A1, title: "Script practice",
                 source: FeedSource(creator: "Okiri", platform: .okiri, url: nil),
                 scriptTeaching: item, scriptTeachingScope: scope)
    }

    /// The time window the card plays: a clip's window, a Short's whole length.
    var playWindow: ClipWindow? {
        guard let video else { return nil }
        if video.isShort { return ClipWindow(start: 0, end: Double(video.durationSeconds)) }
        return video.clipWindow
    }

    /// Fraction (0…1) of the card's window the learner watched.
    func watchedFraction(seconds: Double) -> Double {
        guard let length = playWindow?.duration, length > 0 else { return 0 }
        return min(1, max(0, seconds / length))
    }

    /// How much ATTENTION a watch showed, 0…1, for taste (engine audit A2): the
    /// seconds watched against the window or `Tuning.tasteAttentionFullSeconds`,
    /// whichever is shorter. The watched fraction of the whole window made the length
    /// of a video decide taste: the same 35 seconds read as a completion of a 15-second
    /// Short and as a near-skip of a 3-minute one.
    func attentionFraction(seconds: Double) -> Double {
        guard let length = playWindow?.duration, length > 0 else { return 0 }
        let full = min(length, max(1, Tuning.tasteAttentionFullSeconds))
        return min(1, max(0, seconds / full))
    }
}

// Engine accuracy tuning (audit A2); beside its reader while `Tuning.swift` is a shared hot file.
nonisolated extension Tuning {
    /// Seconds of watching that count as full attention to a card, however long its window.
    static let tasteAttentionFullSeconds: Double = 30
}

// MARK: - Language

// The feed's language config lives in `TargetLanguageConfig.swift` (FE-21);
// `FeedLanguage` is a type alias for it.

// MARK: - Saved cards

/// A card the learner saved, as the Profile grid shows it. Codable with every
/// field but the id optional on decode, so older saves always load.
nonisolated struct SavedFeedItem: Codable, Identifiable, Hashable, Sendable {
    let id: String
    var kind: FeedKind
    var title: String
    var creator: String
    var platform: FeedPlatform
    var url: String?
    var videoId: String?
    var thumbnailUrl: String?
    var clipStart: Double?
    var clipEnd: Double?
    var durationSeconds: Int?
    var articleId: String?
    var sourcePageRef: SourceRef?
    /// Pool-backed entries can be rechecked against the current source catalogue.
    var checksSourceEntryOnOpen: Bool?
    var topic: FeedTopic
    var savedAt: Date

    init(item: FeedItem, savedAt: Date) {
        id = item.id
        kind = item.kind
        title = item.title
        creator = item.source.creator
        platform = item.source.platform
        url = item.source.url
        videoId = item.video?.videoId
        thumbnailUrl = item.video?.thumbnailUrl ?? item.article?.imageUrl
        clipStart = item.video?.clipStart
        clipEnd = item.video?.clipEnd
        durationSeconds = item.video?.durationSeconds
        articleId = item.article?.id
        sourcePageRef = SourceRef.of(item)
        checksSourceEntryOnOpen = item.origin != nil && sourcePageRef != nil
        topic = item.topic
        self.savedAt = savedAt
    }

    init?(sourceVideo target: SourcePlayTarget, source: SourceRef, savedAt: Date) {
        let video = target.video
        guard (source.kind == .video || source.kind == .official),
              let original = WatchOnYouTube.url(videoId: video.videoId, isShort: false) else { return nil }
        if let window = target.moment {
            guard window.start.isFinite, window.end.isFinite,
                  window.start >= 0, window.end > window.start else { return nil }
            let start = window.start == 0 ? 0 : window.start
            id = "source:\(source.key):episode:\(video.videoId)@\(start)-\(window.end)"
        } else {
            id = "source:\(source.key):episode:\(video.videoId)"
        }
        kind = .clip
        title = video.title
        creator = video.channel
        platform = .youtube
        url = original.absoluteString
        videoId = video.videoId
        thumbnailUrl = video.thumbnailUrl
        clipStart = target.moment?.start
        clipEnd = target.moment?.end
        durationSeconds = video.durationSeconds
        articleId = nil
        sourcePageRef = source
        checksSourceEntryOnOpen = true
        topic = .entertainment
        self.savedAt = savedAt
    }

    var videoWindow: ClipWindow? {
        guard kind == .clip, let clipStart, let clipEnd,
              clipStart.isFinite, clipEnd.isFinite, clipStart >= 0, clipEnd > clipStart else { return nil }
        return ClipWindow(start: clipStart, end: clipEnd)
    }

    private enum CodingKeys: String, CodingKey {
        case id, kind, title, creator, platform, url, videoId, thumbnailUrl
        case clipStart, clipEnd, durationSeconds, articleId, sourcePageRef, checksSourceEntryOnOpen, topic, savedAt
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        kind = (try? c.decodeIfPresent(FeedKind.self, forKey: .kind)) ?? .clip
        title = (try? c.decodeIfPresent(String.self, forKey: .title)) ?? ""
        creator = (try? c.decodeIfPresent(String.self, forKey: .creator)) ?? ""
        platform = (try? c.decodeIfPresent(FeedPlatform.self, forKey: .platform)) ?? .youtube
        url = try? c.decodeIfPresent(String.self, forKey: .url)
        videoId = try? c.decodeIfPresent(String.self, forKey: .videoId)
        thumbnailUrl = try? c.decodeIfPresent(String.self, forKey: .thumbnailUrl)
        clipStart = try? c.decodeIfPresent(Double.self, forKey: .clipStart)
        clipEnd = try? c.decodeIfPresent(Double.self, forKey: .clipEnd)
        durationSeconds = try? c.decodeIfPresent(Int.self, forKey: .durationSeconds)
        articleId = try? c.decodeIfPresent(String.self, forKey: .articleId)
        sourcePageRef = try? c.decodeIfPresent(SourceRef.self, forKey: .sourcePageRef)
        checksSourceEntryOnOpen = try? c.decodeIfPresent(Bool.self, forKey: .checksSourceEntryOnOpen)
        topic = (try? c.decodeIfPresent(FeedTopic.self, forKey: .topic)) ?? .entertainment
        savedAt = (try? c.decodeIfPresent(Date.self, forKey: .savedAt)) ?? Date(timeIntervalSince1970: 0)
    }
}
