//
//  AppStore.swift
//  Okiri
//
//  Central observable state: gaps, errors, learner ability (IRT), persistence,
//  and the computed analytics the UI reads (schedule, retention, streak).
//

import Foundation
import SwiftUI
import Observation

/// Captured before starting work that may write into the active learner record.
nonisolated struct LearnerActivation: Hashable, Sendable {
    let languageCode: String
    let epoch: UUID
}

/// Why a persisted blob could not be read at launch. The raw blob is always kept
/// under "<key>.corrupt" so nothing is lost. A BLOCKING error (learner progress:
/// gaps, skills, mistakes) also stops every write and push and puts the UI in a
/// recovery state until `AppStore.acknowledgeLoadError(discard:)` is called. A
/// non-blocking one (preferences, practice history) only starts that blob over
/// from defaults and surfaces a dismissible notice — a lost plan preference must
/// never force a cloud restore that discards real learning (store-1-5).
nonisolated enum StoreLoadError: Error, Equatable {
    case corruptGaps
    case corruptConcepts
    case corruptErrors
    case corruptPreferences
    case corruptActivityProgress

    /// User-facing description of what could not be read.
    var message: String {
        switch self {
        case .corruptGaps: return "Your saved words couldn't be read from this device."
        case .corruptConcepts: return "Your skill progress couldn't be read from this device."
        case .corruptErrors: return "Your mistake history couldn't be read from this device."
        case .corruptPreferences: return "Your plan preferences couldn't be read from this device."
        case .corruptActivityProgress: return "Your practice history couldn't be read from this device."
        }
    }

    /// True when the unreadable blob holds the learner's actual record, so the app
    /// must not continue on a gutted copy. Preferences and practice history are
    /// low-stakes: they start over from defaults behind a notice.
    var isBlocking: Bool {
        switch self {
        case .corruptGaps, .corruptConcepts, .corruptErrors: return true
        case .corruptPreferences, .corruptActivityProgress: return false
        }
    }
}

/// Calendar-correct "yyyy-MM-dd" day keys (no 86 400-second arithmetic, so streaks and
/// day buckets survive DST transitions). Locale-independent by construction.
nonisolated enum DayKey {
    static func key(for date: Date, calendar: Calendar) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    /// Start of the day a key names, in the calendar's time zone.
    static func date(from key: String, calendar: Calendar) -> Date? {
        let parts = key.split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3 else { return nil }
        return calendar.date(from: DateComponents(year: parts[0], month: parts[1], day: parts[2]))
    }
}

@MainActor
@Observable
final class AppStore {
    /// Installed by a host with current source revisions, rights and workspace
    /// authority. The pinned app has no approved contextual producer yet.
    var maySaveContextualSelection: ((ContextualCaptureSelection, LibraryAccess) -> Bool)?
    /// Resolves current source identity and return rights for the active personal Library.
    var libraryMediaReturnPolicy: ((String, MediaReturnCue?, LibraryAccess) -> MediaReturnTarget?)?
    private var reviewedScriptSurfaces: [ReviewedScriptSurface] = []
    private var managedReviewedScriptRoutes: [LibraryAccess: [ReviewedScriptRoute]] = [:]
    @ObservationIgnored private var reviewedScriptLoads: [UUID: UUID] = [:]

    /// Installed by the active, reviewed script pack host. A missing pack leaves its
    /// reading milestone pending while ordinary practice and watching stay available.
    var scriptTeachingMilestone: ((String) -> Bool)?
    var gaps: [GapItem] = []
    var concepts: [Concept] = []
    var errors: [ErrorRecord] = []
    var abilityTheta: Double = Tuning.defaultAbilityTheta {
        // The REPORTED band moves only once θ clears an edge by
        // `Tuning.levelHysteresis` (engine-10-2); see `learnerLevel`.
        didSet { latchedLevel = ConceptSelector.level(forTheta: abilityTheta, previous: latchedLevel) }
    }
    /// The band last reported for `abilityTheta`, latched with hysteresis and
    /// persisted, so a steady learner's level does not flip on θ noise around a
    /// band edge — from one answer to the next or from one launch to the next
    /// (engine-10-2). Read it through `learnerLevel`.
    private(set) var latchedLevel: CEFRLevel = ConceptSelector.level(forTheta: Tuning.defaultAbilityTheta)
    /// The level belief of each target language, fed by cold answers (`LevelBelief`):
    /// the only thing that moves the level read after placement.
    @ObservationIgnored private var levelBeliefs = LevelBeliefLedger()
    /// ISO "yyyy-MM-dd" days the learner did a learning action (pass 2: any answer,
    /// lesson, quick check, micro lesson or speaking prompt) — a
    /// PRACTICE record, not a mastery one (a gap is mastered by `Tuning.gapMasteryStreak`
    /// correct answers in a row, which this never checks). The streak surfaces say so.
    /// The stored key and the cloud field keep the historical `masteryDays` name.
    var masteryDays: Set<String> = []
    var hasCompletedAssessment: Bool = false
    var assessedLevel: CEFRLevel = .A1
    /// Monotonic counter incremented per lesson; used to damp recently-taught concepts.
    var sessionIndex: Int = 0
    /// The learner's plan constraints (the "floor"). Nil until onboarding sets it.
    var preferences: UserPreferences? = nil
    var hasSetPreferences: Bool { preferences != nil }

    /// Minutes practiced per activity, keyed "yyyy-MM-dd|modality" (today's plan progress).
    /// Pruned beyond `Tuning.activityHistoryDays`; lifetime totals live in `lifetimeMinutes`.
    var activityProgress: [String: Int] = [:]
    /// Cumulative minutes ever practiced per modality (never pruned; feeds readiness).
    var lifetimeMinutes: [String: Int] = [:]
    /// Lesson minutes per day, keyed "yyyy-MM-dd" (lessons are not a `LearningModality`).
    var lessonMinutes: [String: Int] = [:]
    /// Cumulative lesson minutes ever credited (never pruned).
    var totalLessonMinutes: Int = 0
    /// Lessons completed (not abandoned) per day, keyed "yyyy-MM-dd".
    var lessonsCompletedByDay: [String: Int] = [:]
    /// Count of gaps captured since the last consolidated lesson was offered (trigger).
    var gapsSinceLastLesson: Int = 0
    /// Lessons completed since the last capstone quiz (capstone cadence).
    var lessonsSinceCapstone: Int = 0

    /// Experience points. Real and persisted: awarded per correct answer
    /// (`Tuning.xpPerCorrect`, the lesson calls `awardXP`) and per completed lesson.
    var xp: Int = 0
    /// Personal bests keyed by lesson kind (`LessonBestKind.rawValue`).
    var personalBests: [String: LessonBest] = [:]

    /// Today's plan of record (D14): computed once per day and cached so Home never
    /// re-rolls the plan mid-day. `dailyPlanDayKey` says which day it belongs to.
    var dailyPlanOfRecord: DailyPlan? = nil
    var dailyPlanDayKey: String? = nil

    /// Set when a persisted blob holding the learner's record could not be read at
    /// launch (see `StoreLoadError.isBlocking`). While non-nil, `save()`/`flush()`
    /// refuse to write and nothing is pushed to the cloud.
    var loadError: StoreLoadError? = nil
    /// Low-stakes blobs that could not be read at launch (preferences, practice
    /// history). They start over from defaults, the app keeps working, and the UI
    /// shows a dismissible notice; the unreadable copy is preserved either way.
    private(set) var loadNotices: [StoreLoadError] = []
    /// One learner-facing sentence for `loadNotices`, or nil when there is nothing to say.
    var loadNoticeMessage: String? {
        guard !loadNotices.isEmpty else { return nil }
        return loadNotices.map { $0.message }.joined(separator: " ")
            + " Your words, skills and mistake history are unaffected."
    }
    /// True when the store may be serialized and pushed (no unresolved load error).
    var canPushToCloud: Bool { loadError == nil }

    /// True while the learner is inside a lesson. The foreground reconcile checks
    /// this: replacing `gaps`/`concepts` mid-lesson would silently discard every
    /// answer already recorded and make the rest of the lesson no-op (store-1-3).
    private(set) var isLessonInProgress = false

    /// True while Home has a sheet or full-screen cover of its own up (profile,
    /// CEFR sheet, a section, a resource, a lesson). Transient, never persisted:
    /// the onboarding preferences cover waits for it (`shouldAskPreferences`), so
    /// it never collides with a presentation already on screen (UX-06).
    private(set) var isHomePresenting = false

    /// The account whose record is on this device, remembered across launches.
    /// A wipe only happens when a DIFFERENT learner signs in — an involuntary
    /// sign-out (expired/revoked refresh token) must never destroy unsynced
    /// progress (store-1-2).
    private(set) var lastSignedInUserId: String? = nil {
        didSet {
            if lastSignedInUserId != oldValue { invalidateLearnerActivation() }
        }
    }

    /// Identifies this feed's learner record and target activation for async work. One token
    /// with `learnerActivation` (s01): the feed, its taste scope and follows are invalidated by
    /// exactly what invalidates every other piece of delayed learner work.
    var feedActivationID: UUID { learnerActivation.epoch }

    /// Timestamp of the last real, user-driven mutation. Drives newest-wins cloud
    /// reconciliation. Nil until the learner has actually changed something.
    var localUpdatedAt: Date? = nil

    /// Trace of every selection that became a lesson (mode, target, item roles).
    /// In-memory instrumentation; not part of the persisted snapshot.
    var selectionLog = SelectionLog()

    /// Rolling outcomes of the last `Tuning.governorWindow` check-ins (true = pass).
    /// The retention governor reads this (Pass 3 F6). Persisted locally.
    var checkInHistory: [Bool] = []
    /// Modalities that have EVER read as unlocked. The governor holds the gate on
    /// anything not in here; it never re-locks what was already opened.
    var unlockedModalities: Set<String> = []
    /// Per-lesson engine metric snapshots (Package B14), capped. Persisted locally.
    var metricsLog = MetricsLog()
    /// When the learner's record started (first placement or first lesson).
    var journeyStartedAt: Date? = nil
    /// Where probe content comes from (B13): the bundled content by default;
    /// tests inject synthetic probes here. Not observable state.
    /// Optional current authority for placement. An installed provider can deny eligibility.
    @ObservationIgnored var placementInventory: ((String) -> PlacementInput?)?
    @ObservationIgnored var probeContent: (String) -> [FoundationProbeContent] = { FoundationContentLoader.probes(for: $0) }

    /// Cloud backup coordinator. Set once the learner is signed in; nil otherwise.
    /// Mutations notify it (debounced) so the cloud always holds the latest.
    weak var cloud: CloudSync?

    // MARK: - Package C stored state (edit only inside this block)
    // (lesson-loop stored properties go here)

    // MARK: - Package D-home stored state (edit only inside this block)
    // (Home screen / daily plan / gate stored properties go here)

    // MARK: - Package D-flow stored state (edit only inside this block)
    /// Where the Foundation curriculum comes from (D3): the bundled content by
    /// default; tests inject a file loaded from an explicit URL. Not observable state.
    @ObservationIgnored var foundationContent: (Date) -> [GapItem] = { FoundationContentLoader.gaps(now: $0) } {
        didSet { teachableConceptIdCache = nil; contentKeyCache = nil }
    }
    /// Memoised `FoundationSeeder.contentKeys` of the content (engine-11-1): whether a
    /// concept already holds its curriculum is asked on every answer, and like
    /// `teachableConceptIds` the answer does not depend on `now`.
    @ObservationIgnored private var contentKeyCache: [String: [FoundationSeeder.ContentKey]]?
    /// Memoised `teachableConceptIds` (store-7-3). Every call to `foundationContent`
    /// rebuilds the whole curriculum — 598 `GapItem`s over the 181-concept taxonomy —
    /// and one `select(.smart)` asks whether a concept is teachable once per
    /// candidate and once more per selected item, which put about half of
    /// lesson-start latency into re-decoding content that never changes. WHICH
    /// concepts have items does not depend on `now` (only the FSRS dates on the
    /// items do), so the answer is cached until the content closure itself is
    /// replaced.
    @ObservationIgnored private var teachableConceptIdCache: Set<String>?

    // MARK: - Package E-read stored state (edit only inside this block)
    /// The tail of the tagging queue (E3): every `tagConcept(for:)` request awaits
    /// the previous one, so each sees the concepts the last may have created.
    @ObservationIgnored private var tagChain: Task<Void, Never>? = nil
    /// The matcher `tagConcept(for:)` runs. Defaults to `ConceptTagger` (AI when a
    /// key is present, on-device heuristic otherwise); tests inject a fake.
    @ObservationIgnored var conceptTagger: @MainActor (GapItem, [Concept], [String: String]) async -> ConceptTagResult? = { gap, concepts, lexicon in
        await ConceptTagger.tag(gap: gap, concepts: concepts, lexicon: lexicon)
    }
    /// Headword → concept map built from the bundled content the first time the
    /// tagger needs it (`HeuristicTagger.lexicon(from:)`); tests inject their own.
    @ObservationIgnored var tagLexiconProvider: () -> [String: String] = { HeuristicTagger.lexicon(from: FoundationContentLoader.file) }
    @ObservationIgnored private var cachedTagLexicon: [String: String]? = nil
    /// True while `resolvePendingTranslations(using:)` is running (re-entrancy guard).
    @ObservationIgnored private(set) var isResolvingTranslations = false

    /// How many times each pending gap's translation has been asked for and come
    /// back unusable. Transient (this session only): it exists so a term the
    /// service reliably chokes on sinks to the back of the retry queue instead of
    /// sitting at its head forever.
    @ObservationIgnored private(set) var translationAttempts: [String: Int] = [:]

    // MARK: - Package E-talk stored state (edit only inside this block)
    /// The learner line + correction the last round of speaking feedback recorded,
    /// and when. Transient (this session only): re-submitting the same answer
    /// within `Tuning.speakFeedbackRepeatWindow` is the same attempt, and must not
    /// book a second miss on the same card (talkmedia-4-4).
    @ObservationIgnored private var lastSpeakFeedbackKey: String? = nil
    @ObservationIgnored private var lastSpeakFeedbackAt: Date? = nil

    // MARK: - Package E-media stored state (edit only inside this block)
    // (listening / watching stored properties go here)

    // MARK: - Feed stored state (For You — local only, not in the cloud snapshot yet)
    /// What the For You feed has learned (topics, hidden kinds, stretch, seen and
    /// liked cards). Persisted locally; an unreadable blob starts over.
    var feedTaste = FeedTaste()
    /// The feed tastes of the OTHER target languages this learner has used (FE-21):
    /// `feedTaste` is always the current language's, and a language switch swaps them.
    @ObservationIgnored private var otherLanguageFeedTastes = LanguageKeyed<FeedTaste>()
    @ObservationIgnored private var declaredFeedInterestsCache: [String: DeclaredFeedInterests] = [:]
    /// The target language `feedTaste` belongs to (FE-21).
    @ObservationIgnored private(set) var feedTasteLanguageCode: String = TargetLanguageConfig.legacySaveLanguageCode
    /// Cards saved from the feed, newest first, for the Profile grid.
    var savedFeedItems: [SavedFeedItem] = []
    /// The last ranked feed page, on this device (`FeedCache`, pass 2 speed). Lives
    /// in the store's own defaults domain; an in-memory store caches nothing.
    var feedCache: FeedCache { FeedCache(defaults: persistence) }

    // MARK: - FE-2 Telemetry stored state (edit only inside this block)
    /// The event recorder, built on first use (`telemetry`, FE-2 block below). Not observable.
    @ObservationIgnored var telemetryRecorder: Telemetry? = nil

    // MARK: - FE-6 Vocabulary stored state (edit only inside this block)
    /// Every language's vocabulary model, loaded on first use (nil = not read yet).
    /// Device-only: never in the cloud snapshot (known words never leave the device).
    @ObservationIgnored fileprivate var vocabularyModelsStore: LanguageKeyed<VocabularyModel>? = nil
    /// The vocabulary models changed since the last write.
    @ObservationIgnored fileprivate var vocabularyDirty: Bool = false
    /// `FoundationLemmaBands.json` for the current language, read on first use.
    @ObservationIgnored fileprivate var foundationLemmaBandsCache: FoundationLemmaBands? = nil

    // MARK: - FE-22 Follows stored state (edit only inside this block)
    /// Every language's follow list and its account sync, built on first use (`follows`,
    /// FE-22 block below). The store itself is observable; this handle is not.
    @ObservationIgnored fileprivate var followStoreHandle: FollowStore? = nil

    // MARK: - FE-17 Learner profile stored state (edit only inside this block)
    /// Every language's learner profile and Kiri's memory, built on first use (`learnerProfiles`,
    /// Services/LearnerProfileStore.swift). The store itself is observable; this handle is not.
    @ObservationIgnored var learnerProfileStoreHandle: LearnerProfileStore? = nil
    /// The defaults domain the profile lives in (nil for an in-memory store).
    var learnerProfileDefaults: UserDefaults? { persistence }

    // MARK: - FE-14 News preferences stored state (edit only inside this block)
    /// Every language's news preferences (mix, country, what the learner's signals taught), built on
    /// first use (`newsPreferences`, FE-14 block below).
    @ObservationIgnored fileprivate var newsPreferenceStoreHandle: NewsPreferenceStore? = nil

    // MARK: - FE-18 Vocabulary in level-up stored state (edit only inside this block)
    /// Per language, the highest displayed level the vocabulary part has let through (nil = not
    /// read yet). Bands below it always hold, so a word that regresses never lowers the level.
    @ObservationIgnored fileprivate var vocabularyLevelHoldsStore: LanguageKeyed<CEFRLevel>? = nil
    /// Tests and the simulation switch the vocabulary part on or off; nil = `Tuning.levelUpVocabularyEnabled`.
    @ObservationIgnored var levelUpVocabularyOverride: Bool? = nil

    // MARK: - Speaking engine stored state (wave 2, SE-6; edit only inside this block)
    /// Every language's speaking-evidence ledger (`SpeakEvidenceLedger`), loaded on first
    /// use (nil = not read yet). Device-only, written through on each booking.
    @ObservationIgnored fileprivate var speakEvidenceLedgersStore: LanguageKeyed<SpeakEvidenceLedger>? = nil
    /// Idempotency receipts encoded with the corresponding local concept record.
    /// Current reviewed edition for each target. A withdrawn edition resolves to nil.
    @ObservationIgnored var speakPackInventory: ((String) -> SpeakEvidencePack?)?
    @ObservationIgnored private var speakEvidenceReceipts = LanguageKeyed<[SpeakEvidenceReceipt]>()

    // MARK: - First open stored state (wave 5; edit only inside this block)
    /// The account ask's device state (`SignUpPrompt.swift`), made on first use (`signUpPrompt`).
    @ObservationIgnored var signUpPromptHandle: SignUpPromptTracker? = nil
    /// This record's guest id and the guest records folded into its account (`GuestMigration.swift`),
    /// cached from the defaults domain (the only copy for an in-memory store).
    @ObservationIgnored var guestRecordIdCache: String? = nil
    @ObservationIgnored var mergedGuestRecordIdsCache: [String]? = nil
    /// The account a guest record signed in to and still owes its merge (`GuestMigration.swift`).
    @ObservationIgnored var guestMergeOwedCache: String? = nil
    @ObservationIgnored var stagedGuestCounters: GuestRecordMerge.GuestCounters?

    // MARK: - Monetization stored state (MZ-7; edit only inside this block)
    /// The entitlement store (the server's last `entitlements` row, persisted), built on first use
    /// (`entitlements`, Services/EntitlementClient.swift). The store itself is observable; this handle is not.
    @ObservationIgnored var entitlementStoreHandle: EntitlementStore? = nil
    /// The defaults domain the entitlement row lives in (nil for an in-memory store).
    var entitlementDefaults: UserDefaults? { persistence }

    // MARK: - Multi-language stored state (task #36; edit only inside this block)
    /// The learner's target languages and the active one. The live properties above hold
    /// the ACTIVE language's record (under the keys every earlier build used); the other
    /// languages' records wait in `parkedLanguageRecords` (multi-language block below).
    var learnerLanguages = LearnerLanguages(active: TargetLanguageConfig.legacySaveLanguageCode) {
        didSet {
            // Any route that changes the active target (switch, relabel, restore) is a new activation.
            if learnerLanguages.active != oldValue.active { invalidateLearnerActivation() }
        }
    }
    private var learnerActivationEpoch = UUID()
    /// Every non-active language's record, keyed by code.
    @ObservationIgnored fileprivate var parkedLanguageRecords = LanguageKeyed<LanguageRecord>()
    /// The parked records or the language list changed since the last write.
    @ObservationIgnored fileprivate var learnerLanguagesDirty = false
    /// The languages this store may run on: the shipped configs (tests add "xx").
    let languageRegistry: [TargetLanguageConfig]
    private let allowsSyntheticLanguages: Bool

    // MARK: - Pass 2 rules stored state (languages, guest, level-up)
    /// The learner's own language and the one they learn; nil until onboarding asks.
    /// A device choice, not progress: a sign-out or reset keeps it (pass 2).
    var languagePair: LanguagePair? = nil
    /// Concepts with a passed full lesson → when first passed. The displayed level
    /// and the level-up moment read this (`certifiedLevel`, pass 2). Local; an old
    /// save without it decodes as no passes.
    var fullLessonPasses: [String: Date] = [:]
    /// The guest was already asked to create an account after their first save, so
    /// `needsAccount` is raised only once per guest record (pass 2).
    private(set) var hasAskedForAccount: Bool = false
    /// Raised the first time a guest saves a word, clip or phrase: the UI asks them
    /// to create an account, then calls `acknowledgeAccountPrompt()`. The save itself
    /// is already kept locally. Transient.
    private(set) var needsAccount: Bool = false
    /// A level-up the UI has not celebrated yet (`acknowledgeLevelUp()` clears it). Transient.
    private(set) var pendingLevelUp: LevelUpEvent? = nil

    /// Calendar used for every day key (streaks, activity buckets). Injectable so
    /// tests can pin a time zone and walk a DST transition.
    var calendar: Calendar = .current

    private let gapsKey = "ff.gaps.v1"
    private let conceptsKey = "ff.concepts.v1"
    private let errorsKey = "ff.errors.v1"
    private let thetaKey = "ff.theta.v1"
    /// The latched level band (engine-10-2).
    private let latchedLevelKey = "ff.latchedLevel.v1"
    private let masteryKey = "ff.masteryDays.v1"
    private let assessmentKey = "ff.assessmentDone.v1"
    private let levelKey = "ff.assessedLevel.v1"
    private let sessionKey = "ff.sessionIndex.v1"
    private let preferencesKey = "ff.preferences.v1"
    private let activityProgressKey = "ff.activityProgress.v1"
    private let lifetimeMinutesKey = "ff.lifetimeMinutes.v1"
    private let lessonMinutesKey = "ff.lessonMinutes.v1"
    private let totalLessonMinutesKey = "ff.totalLessonMinutes.v1"
    private let lessonsCompletedKey = "ff.lessonsCompleted.v1"
    private let gapsSinceLessonKey = "ff.gapsSinceLesson.v1"
    private let lessonsSinceCapstoneKey = "ff.lessonsSinceCapstone.v1"
    private let localUpdatedAtKey = "ff.localUpdatedAt.v1"
    private let xpKey = "ff.xp.v1"
    private let personalBestsKey = "ff.personalBests.v1"
    /// v2: the plan of record is stored as `DailyPlan` itself (Codable); the v1
    /// key held a private mirror and is left to expire — a stale cache only.
    private let dailyPlanKey = "ff.dailyPlan.v2"
    private let dailyPlanDayKey_ = "ff.dailyPlanDay.v1"
    private let checkInHistoryKey = "ff.checkInHistory.v1"
    private let unlockedModalitiesKey = "ff.unlockedModalities.v1"
    private let metricsLogKey = "ff.metricsLog.v1"
    private let journeyStartedAtKey = "ff.journeyStartedAt.v1"
    private let lastSignedInUserKey = "ff.lastSignedInUserId.v1"
    /// For You feed taste and saved cards (local only).
    private let feedTasteKey = "ff.feedTaste.v1"
    /// FE-21: the feed tastes keyed by target language (`LanguageKeyed<FeedTaste>`);
    /// a v1 blob migrates under `TargetLanguageConfig.legacySaveLanguageCode`.
    private let feedTastesByLanguageKey = "ff.feedTaste.v2"
    private let savedFeedItemsKey = "ff.savedFeedItems.v1"
    /// Pass 2 rules: language pair, full-lesson passes, the guest's account ask (local only).
    private let languagePairKey = "ff.languagePair.v1"
    private let fullLessonPassesKey = "ff.fullLessonPasses.v1"
    private let accountAskedKey = "ff.accountAsked.v1"
    /// Suffix under which an unreadable blob is preserved (never overwritten).
    private let corruptSuffix = ".corrupt"
    private let libraryReviewSetsKey = "ff.libraryReviewSets.v1"

    /// Where state persists. `nil` means in-memory only: nothing is read from or
    /// written to UserDefaults. The headless driver and tests use that so the
    /// REAL engine runs on synthetic gaps/concepts without touching a device.
    private let persistence: UserDefaults?
    @ObservationIgnored private(set) lazy var libraryMediaReturns = persistence.map { MediaReturnStore(defaults: $0) }

    /// Local personal memberships only. Card schedules live in the learner's gaps.
    private(set) var libraryReviewSetsByLanguage = LanguageKeyed<[LibraryReviewSet]>()
    private(set) var libraryReviewRecordID = UUID()
    private let continuousPlacement: ContinuousPlacementStore
    /// The content seeded gaps are refreshed against (engine-10-6): on launch, and
    /// whenever a cloud row is applied (store-11-4). The bundled file in the app;
    /// nil (the inline fallback) refreshes nothing. Tests inject a file.
    @ObservationIgnored var seededContentFile: FoundationContentFile? = FoundationContentLoader.file

    // MARK: - Codex integration: per-language curriculum (stored state; edit only inside this block)
    /// Where a language's own curriculum pack comes from: the bundle's target-qualified
    /// `FoundationContent.<code>.<variety>.json` by default; tests inject a pack. French is
    /// never asked: it keeps its bundled taxonomy and content. Not observable state.
    @ObservationIgnored var curriculumProvider: (String) -> LanguageCurriculum? = { LanguageCurriculum.bundled(code: $0) } {
        didSet {
            invalidateCurriculumCaches()
            // A record nothing has been learned on yet takes the new provider's map at once
            // (a provider is injected after `init` has already seeded the concepts).
            if gaps.isEmpty, concepts.allSatisfy({ $0.observationCount == 0 }) { concepts = curriculumSeedConcepts() }
        }
    }
    /// One lookup per language per process: a pack is a megabyte of immutable JSON.
    @ObservationIgnored private var curriculumPacks: [String: LanguageCurriculum?] = [:]

    // Coalesced persistence (A9): `save()` only marks the store dirty and schedules a
    // write; `flush()` performs it. The cloud push rides on the flush.
    @ObservationIgnored private var isDirty = false
    @ObservationIgnored private var pendingCloudPush = false
    @ObservationIgnored private var saveTask: Task<Void, Never>? = nil
    // store-5-1: the coalesced write encodes the three large blobs off the
    // MainActor. `blobWriteTask` chains those encodes so writes stay ordered, and
    // `blobWriteGeneration` lets a later (or inline) write invalidate an earlier
    // one that is still encoding.
    @ObservationIgnored private var blobWriteTask: Task<Void, Never>? = nil
    @ObservationIgnored private var blobWriteGeneration = 0
    /// Bumped by every `save()`, i.e. by every persisted change. Render-time memos
    /// (`nextSmartTargetConcept`) key on it so they can never outlive the data they
    /// were computed from (firstrun-9-3).
    @ObservationIgnored private(set) var mutationGeneration = 0
    /// The memoised answer to "what would a Smart lesson teach next", with the
    /// generation and the clock reading it was computed at.
    @ObservationIgnored private var smartTargetMemo: (generation: Int, at: Date, concept: Concept?)? = nil
    /// Foreground seconds an activity session earned short of a whole minute, per
    /// modality raw value, carried into that modality's next session so floored
    /// credit never overstates or loses real time (firstrun-11-4). In memory only:
    /// a relaunch drops under a minute per modality, an undercount, never an overcount.
    @ObservationIgnored var activityCreditCarrySeconds: [String: TimeInterval] = [:]

    init(persistence: UserDefaults? = .standard,
         languageRegistry: [TargetLanguageConfig] = TargetLanguageConfig.shipped,
         allowsSyntheticLanguages: Bool = false) {
        self.persistence = persistence
        if persistence === UserDefaults.standard { _ = TranslationCache.shared }   // retire the legacy mixed cache on upgrade
        self.continuousPlacement = ContinuousPlacementStore(defaults: persistence)
        self.languageRegistry = languageRegistry   // task #36
        self.allowsSyntheticLanguages = allowsSyntheticLanguages
        load()
    }

    func writeLibraryReviewSets(_ sets: [LibraryReviewSet]) {
        guard loadError == nil else { return }
        var updated = libraryReviewSetsByLanguage
        updated[activeLanguageCode] = sets.isEmpty ? nil : sets
        guard let data = try? Self.makeEncoder().encode(updated) else { return }
        persistence?.set(data, forKey: libraryReviewSetsKey)
        libraryReviewSetsByLanguage = updated
    }

    // MARK: - Derived collections

    /// Learner-facing gaps: unmastered and not a probe (A13). Every list, count,
    /// deck and retention surface reads this one, so probes never show up as
    /// cards or inflate an "active gaps" number.
    var activeGaps: [GapItem] {
        gaps.filter { !$0.isMastered && !$0.isProbe }
    }

    /// Alias of `activeGaps` kept for call sites written against the earlier name.
    var visibleGaps: [GapItem] { activeGaps }

    /// Every card Speak and Converse banked, mastered ones included (probes are
    /// not cards). A "saved" total counts what the learner has KEPT, so it must
    /// not go down as they master the phrases they saved (talkmedia-7-3);
    /// counts of what is still to review read `activeGaps` instead.
    var speechGaps: [GapItem] { gaps.filter { $0.sourceType == .speech && !$0.isProbe } }

    /// How many gaps the LEARNER saved — everything they captured while reading,
    /// speaking or listening, mastered ones included. Authored curriculum
    /// (`.foundation`: the placement slice, the bridge slice, the on-demand concept
    /// slices, probes) is not something the learner "saved", so a "you saved N
    /// things" number must diff this, never `gaps.count`: one Speak round whose
    /// feedback names a B1 concept seeds a dozen curriculum items and would
    /// otherwise be reported back as a dozen captures (firstrun-9-1).
    var capturedGapCount: Int {
        gaps.reduce(0) { $0 + ($1.sourceType == .foundation ? 0 : 1) }
    }

    /// Active gaps the learner has actually been asked at least once. Day one seeds
    /// the whole Foundation slice, so `activeGaps` is hundreds of items the learner
    /// has never met — counts that claim to describe the LEARNER (weak spots,
    /// practice history) read this, and counts that describe the CURRICULUM AHEAD
    /// read `newGaps`. Same split GapsView and Retention already draw.
    var practisedGaps: [GapItem] { activeGaps.filter { !$0.isNew } }

    /// Active gaps never yet answered — seeded curriculum, not diagnosed weaknesses.
    var newGaps: [GapItem] { activeGaps.filter { $0.isNew } }

    /// Every unmastered gap INCLUDING probe items — the opt-in evidence view the
    /// selector and concept bookkeeping use. Views must not list or count this.
    var evidenceGaps: [GapItem] {
        gaps.filter { !$0.isMastered }
    }

    var masteredGaps: [GapItem] {
        gaps.filter { $0.isMastered && !$0.isProbe }
    }

    /// Mastered gaps whose FSRS schedule wants a check now (due, or recall below
    /// `Tuning.masteredRecallFloor`). Mastery is a badge, not retirement (B3).
    func dueMasteredGaps(at now: Date) -> [GapItem] {
        masteredGaps.filter { $0.isDueForMasteryCheck(at: now) }
    }

    /// Everything the schedule can offer right now — the evidence view (probes
    /// included, see `evidenceGaps`) of every unmastered gap plus the mastered
    /// gaps due for a check. The selector's pools read this, never `activeGaps`,
    /// so mastered material comes back when FSRS says it should.
    func schedulableGaps(at now: Date) -> [GapItem] {
        gaps.filter { $0.isPracticable(at: now) }
    }

    func gaps(in category: GapCategory) -> [GapItem] {
        visibleGaps.filter { $0.category == category }
    }

    // MARK: - Concept helpers

    func concept(_ id: String?) -> Concept? {
        guard let id else { return nil }
        return concepts.first { $0.id == id }
    }

    func gaps(forConcept id: String) -> [GapItem] {
        gaps.filter { $0.conceptId == id }
    }

    /// Concepts that list `id` as a prerequisite (its direct dependents).
    func dependents(of id: String) -> [Concept] {
        concepts.filter { $0.prerequisites.contains(id) }
    }

    func arePrerequisitesMet(_ concept: Concept) -> Bool {
        concept.prerequisites.allSatisfy { pid in
            self.concept(pid)?.isMastered ?? false
        }
    }

    /// Capture a freshly built gap and kick off background concept tagging.
    ///
    /// `gapsSinceLastLesson` counts material a lesson can actually ask about, so a
    /// word saved without a meaning (offline, no key, service down) is NOT counted
    /// here: `dueNow` excludes it and `ConceptSelector.isPracticable` refuses it, so
    /// counting it would size the day's lessons — and light Home's "Lesson ready"
    /// card — from words the lesson would then have to skip (read-9-5). It joins the
    /// count in `applyResolvedTranslation`, the moment it has a meaning.
    func addGap(_ gap: GapItem) {
        gaps.insert(gap, at: 0)
        if !gap.needsTranslation { gapsSinceLastLesson += 1 }
        save()
        tagConcept(for: gap.id)
    }

    /// True when the content has at least one usable diagnostic probe for a concept.
    func hasProbeContent(for conceptId: String) -> Bool {
        !curriculumProbes(conceptId).isEmpty
    }

    /// The concepts the app can actually TEACH: those the content file has items
    /// for, since an item is what becomes a gap and then a question. The concept
    /// map spans A1-C2 (D6.1, curriculum-map.md) while content is authored band by
    /// band (D6.5), so 152 of the 234 concepts have no items today. Announcing one
    /// of those as unlocked, promising it as a reward, or diagnosing it tells the learner
    /// about a skill the app cannot deliver (store-6-2 / engine-6-1 / engine-6-2).
    /// Read from the same injected content the seeder uses, so there is one
    /// definition of teachable and tests can move it.
    func teachableConceptIds(now: Date = Date()) -> Set<String> {
        if let teachableConceptIdCache { return teachableConceptIdCache }
        let ids = Set(curriculumContent(now).compactMap { $0.conceptId })
        teachableConceptIdCache = ids
        return ids
    }

    /// True when the content file can supply at least one item for this concept.
    /// Reads the memoised set rather than rebuilding the curriculum per call: this
    /// runs once per candidate concept inside selection (store-7-3).
    func isTeachable(_ conceptId: String, now: Date = Date()) -> Bool {
        teachableConceptIds(now: now).contains(conceptId)
    }

    /// True when the app has something it can actually put in front of the learner
    /// for this concept: an item of its own already in the deck (a Foundation seed,
    /// or a card captured from reading / Converse), or content it can still seed one
    /// from. Concept-level evidence from Speak or Converse names a skill without
    /// leaving any material behind, so it can move a concept the content file has
    /// never heard of out of `.neverObserved` — and with 132 of the 181 concepts
    /// unauthored today, `seedConceptContentIfNeeded` has nothing to open for it
    /// (store-6-3). Such a concept KEEPS its evidence — it is real, and it counts the
    /// day the band is authored — but until then it must not be ranked, targeted or
    /// named as a gap: that diagnoses a weakness the app cannot act on. A probe gap
    /// is not material: it is a one-item diagnostic, never a lesson spine.
    func hasTeachableMaterial(_ conceptId: String, now: Date = Date()) -> Bool {
        if gaps.contains(where: { $0.conceptId == conceptId && !$0.isProbe }) { return true }
        return isTeachable(conceptId, now: now)
    }

    /// Give a blind-spot probe (or a gap-less check-in) a gap record to be scored
    /// against. The selector decides THAT a concept is probed; this only creates (or
    /// reuses) the one-item diagnostic so its answer lands on the concept like any
    /// other evidence. The item is a REAL French multiple-choice probe from the
    /// content's `probes` (B13): `frenchWord` is the prompt, `englishTranslation`
    /// the answer and `probeOptions` the distractors. Returns nil — and creates
    /// nothing — when the concept has no probe content.
    @discardableResult
    func materializeProbeGap(id: String, for concept: Concept, now: Date = Date()) -> GapItem? {
        if let existing = gaps.first(where: { $0.id == id }) { return existing }
        let probes = curriculumProbes(concept.id)
        guard !probes.isEmpty else { return nil }
        // Rotate through the concept's probes across sessions so a re-probe is not
        // the same item again.
        let content = probes[((sessionIndex % probes.count) + probes.count) % probes.count]
        var probe = GapItem(
            id: id,
            frenchWord: content.fr,
            englishTranslation: content.en,
            explanation: concept.description,
            exampleSentence: content.ex,
            exampleTranslation: content.exEn,
            pronunciation: nil,
            sourceType: .foundation,
            category: concept.category,
            difficulty: .okay,
            reviewCount: 0,
            consecutiveCorrect: 0,
            lastReviewedAt: nil,
            nextReviewAt: now,
            masteredAt: nil,
            createdAt: now,
            cefrLevel: concept.cefrLevel,
            easeFactor: 2.5,
            currentInterval: 0,
            irtDifficulty: Tuning.irtDifficulty(for: concept.cefrLevel),
            fsrs: nil,
            originalContext: nil,
            confusionLinks: [],
            conceptId: concept.id
        )
        probe.isProbe = true
        probe.probeOptions = content.options
        // A probe whose answer is a claim about the French rather than its meaning
        // carries its own question stem; the scheduler asks it instead of "What does
        // “<fr>” mean?".
        probe.probePrompt = content.ask
        // Stable content id (engine-10-6), so the probe card is traceable to its source.
        probe.contentItemId = content.id
        // Like every gap the store creates, a probe starts with a schedule (B4).
        probe.fsrs = FSRS.makeUnseenState(now: now)
        gaps.insert(probe, at: 0)
        return probe
    }

    // MARK: - Selection (one request in, one output out)

    /// The learner's level as the ONE ranker sees it (IRT ability → CEFR band).
    /// Surfaces that gate by level read this; none derive their own. It calls the
    /// ranker's mapping directly rather than building a selector: the mapping reads
    /// only θ, so a view that shows the level badge no longer indexes the taxonomy
    /// per read nor re-renders on every concept mutation (store-8-4).
    ///
    /// It is the LATCHED band (engine-10-2): θ for a learner of steady ability
    /// settles near a band edge, and the bare threshold flipped the badge, the
    /// ranking and every level-gated surface between A2 and B1 every few days.
    var learnerLevel: CEFRLevel {
        latchedLevel
    }

    /// Resolve a declared intent into the candidate gap ids of a scoped request.
    /// This is the only place candidate sets are built — never in a View. The
    /// selector still applies eligibility, ordering, reasons and the size cap.
    func candidateGapIds(for scope: SelectionScope, now: Date = Date()) -> [String] {
        let pool: [GapItem]
        switch scope {
        case .category(let category):
            pool = gaps(in: category)
        case .dueInCategory(let category):
            // The same pool Home's category cards count ("Due now", D13): unmastered
            // gaps at or past their review plus mastered gaps due for a check.
            pool = dueNow(at: now).filter { $0.category == category }
        case .reviewQueue:
            pool = reviewQueue(at: now)
        case .critical:
            pool = criticalGaps(at: now)
        case .dueNow:
            pool = dueNow(at: now)
        case .mixed:
            pool = visibleGaps
        case .retention(let bucket):
            let buckets = retention(at: now)
            switch bucket {
            case .atRisk: pool = buckets.atRisk
            case .fading: pool = buckets.fading
            case .fresh: pool = buckets.fresh
            // "Review these now" on the Mastered tab checks only what the schedule
            // wants back; mastered gaps at high recall are not re-drilled (B3).
            case .mastered: pool = dueMasteredGaps(at: now)
            // Never-reviewed gaps: practicable as a scope (a learner may tap into the
            // list), taught in due order — the stagger's first batch leads (D3/B4).
            case .new: pool = buckets.new.sorted { $0.nextReviewAt < $1.nextReviewAt }
            }
        case .errorPattern(let id):
            let records = errorPatterns.first(where: { $0.id == id })?.records ?? []
            let ids = Set(records.map { $0.gapId })
            pool = gaps.filter { ids.contains($0.id) }
        case .gapIds(let ids, _):
            return ids
        }
        return pool.map { $0.id }
    }

    /// The scoped request for a declared intent (label included).
    func selectionRequest(for scope: SelectionScope, now: Date = Date()) -> SelectionRequest {
        var name = scope.name
        if case .errorPattern(let id) = scope, let pattern = errorPatterns.first(where: { $0.id == id }) {
            name = pattern.conceptLabel
        }
        return SelectionRequest(mode: .scoped(candidateGapIds: candidateGapIds(for: scope, now: now)),
                                now: now, scopeName: name)
    }

    /// Post-lesson bookkeeping for the Update/Expand stage: advance the session
    /// counter, damp the concept just taught, keep the capstone cadence, then
    /// recompute frontier unlocks. Returns the names of newly selectable concepts
    /// so the UI can celebrate "New: ready for X". Lives here — not in a View — so
    /// the headless driver runs the same loop the app does.
    ///
    /// `abandoned` with `answered > 0` runs the same bookkeeping (evidence was
    /// gathered) but awards no completion XP, does not count as a lesson done
    /// today and does not advance the capstone cadence; abandoned with nothing
    /// answered is a no-op. The lesson trigger (`markLessonOffered`) is reset here,
    /// and the write is flushed immediately.
    ///
    /// `accuracy` (pass 2) is the lesson's first-attempt accuracy (`LessonSummary.accuracy`).
    /// A completed, non-capstone lesson on a target concept at or above
    /// `Tuning.fullLessonPassAccuracy` is that concept's full-lesson pass, which is
    /// what moves the displayed level (`certifiedLevel`). Nil records no pass.
    /// Any lesson with an answer counts the day toward the streak.
    @discardableResult
    func completeLesson(targetConceptId: String?, isCapstone: Bool, abandoned: Bool = false,
                        answered: Int = 0, accuracy: Double? = nil, now: Date = Date()) -> [String] {
        if abandoned && answered <= 0 { return [] }
        masteryDays.insert(dayKey(now))
        if let accuracy, let targetConceptId,
           LevelProgress.isPass(accuracy: accuracy, completed: !abandoned, isCapstone: isCapstone) {
            noteFullLessonPass(conceptId: targetConceptId, now: now)
        }
        sessionIndex += 1
        if journeyStartedAt == nil { journeyStartedAt = now }
        if let targetConceptId,
           let idx = concepts.firstIndex(where: { $0.id == targetConceptId }) {
            concepts[idx].lastTaughtSession = sessionIndex
            // Stall bookkeeping (B14/B15): a target lesson that left the concept in
            // the state it was selected in counts as an attempt; a state change resets.
            let stateNow = concepts[idx].state
            if let before = concepts[idx].lastTaughtState, before == stateNow {
                concepts[idx].stallAttempts += 1
            } else {
                concepts[idx].stallAttempts = 0
            }
            concepts[idx].lastTaughtState = stateNow
        }
        // Capstone resets the cadence counter unconditionally; only a lesson played
        // to the end advances it (firstrun-5-1). The capstone is a delayed mixed test
        // of what stuck, so quitting or running out of hearts must not bring it
        // forward — four hearts-out lessons used to offer a capstone to a learner who
        // had completed nothing that day.
        if isCapstone { lessonsSinceCapstone = 0 }
        if !abandoned {
            if !isCapstone { lessonsSinceCapstone += 1 }
            let key = dayKey(now)
            lessonsCompletedByDay[key] = (lessonsCompletedByDay[key] ?? 0) + 1
            xp += Tuning.xpPerLessonComplete + (isCapstone ? Tuning.xpCapstoneBonus : 0)
        }
        markLessonOffered()
        // No flag reset here: `newlyUnlocked` IS the "already celebrated" bit, and
        // clearing it before `expandFrontier` made every lesson re-announce the same
        // unlock list (engine-5-2). `expandFrontier` retires the flag itself once the
        // concept has actually been observed.
        let unlocked = expandFrontier()
        refreshUnlocks(now: now)
        pruneHistory(now: now)
        metricsLog.record(metricsSnapshot(now: now))
        save()
        flushToCloud()
        return unlocked
    }

    /// The pipeline calls this when a selection becomes a lesson: remember the
    /// target's state so `completeLesson` can tell whether the lesson moved it (B15).
    func noteLessonSelected(_ output: SelectionOutput) {
        guard let targetId = output.targetConceptId,
              let idx = concepts.firstIndex(where: { $0.id == targetId }) else { return }
        concepts[idx].lastTaughtState = concepts[idx].state
    }

    /// Stalled concepts: the target of `Tuning.stallAttempts` lessons with no state change.
    var stalledConcepts: [Concept] {
        concepts.filter { $0.isStalled }
    }

    /// Lessons completed (not abandoned) on the given day (Foundation pacing, B10).
    func lessonsCompleted(on date: Date) -> Int {
        lessonsCompletedByDay[dayKey(date)] ?? 0
    }

    var lessonsCompletedToday: Int { lessonsCompleted(on: Date()) }

    // MARK: - Daily plan progress (Today screen)

    private func progressKey(_ modality: LearningModality, _ date: Date = Date()) -> String {
        "\(dayKey(date))|\(modality.rawValue)"
    }

    /// Minutes practiced for an activity today.
    func minutesToday(_ modality: LearningModality) -> Int {
        activityProgress[progressKey(modality)] ?? 0
    }

    /// Progress toward a plan item today: minutes for a `.minutes` item, lessons
    /// completed for the Foundation `.lessons` item (B10). Views read this; they
    /// never compute it.
    func planProgress(for item: DailyPlanItem, now: Date = Date()) -> Int {
        switch item.kind {
        case .minutes:
            guard let modality = item.modality else { return 0 }
            return activityProgress[progressKey(modality, now)] ?? 0
        case .lessons:
            return lessonsCompleted(on: now)
        case .unlock:
            // Progress toward an unlock item is the lifetime minutes in its modality.
            guard let modality = item.modality else { return 0 }
            return totalMinutes(modality)
        }
    }

    /// Credit time spent in an activity surface to today's plan progress.
    func recordActivityMinutes(_ modality: LearningModality, minutes: Int, now: Date = Date()) {
        guard minutes > 0 else { return }
        let key = progressKey(modality, now)
        activityProgress[key] = (activityProgress[key] ?? 0) + minutes
        lifetimeMinutes[modality.rawValue] = (lifetimeMinutes[modality.rawValue] ?? 0) + minutes
        pruneHistory(now: now)
        save()
    }

    /// Credit lesson time. Lessons are not a `LearningModality`, so they keep their
    /// own day-keyed bucket (`lessonMinutes`) and lifetime total.
    func recordLessonMinutes(_ minutes: Int, now: Date = Date()) {
        guard minutes > 0 else { return }
        let key = dayKey(now)
        lessonMinutes[key] = (lessonMinutes[key] ?? 0) + minutes
        totalLessonMinutes += minutes
        pruneHistory(now: now)
        save()
    }

    /// Lesson minutes credited today.
    var lessonMinutesToday: Int { lessonMinutes[dayKey(Date())] ?? 0 }

    /// Drop per-day history older than `Tuning.activityHistoryDays`. Lifetime totals
    /// are kept separately, so pruning never changes readiness or profile totals.
    func pruneHistory(now: Date = Date()) {
        guard let cutoffDate = calendar.date(byAdding: .day, value: -Tuning.activityHistoryDays, to: now) else { return }
        let cutoff = dayKey(cutoffDate)
        // Keys are "yyyy-MM-dd" (optionally "|modality"), so a string compare on the
        // first 10 characters is a date compare.
        func isStale(_ key: String) -> Bool { String(key.prefix(10)) < cutoff }
        activityProgress = activityProgress.filter { !isStale($0.key) }
        lessonMinutes = lessonMinutes.filter { !isStale($0.key) }
        lessonsCompletedByDay = lessonsCompletedByDay.filter { !isStale($0.key) }
    }

    // MARK: - Lesson trigger accounting (Prompt F)

    /// New + due material that could feed a consolidated lesson right now.
    var pendingLessonMaterial: Int {
        gapsSinceLastLesson + reviewQueue.count
    }

    func shouldOfferConsolidatedLesson(threshold: Int) -> Bool {
        pendingLessonMaterial >= threshold
    }

    /// Called once a consolidated lesson has been offered/started.
    func markLessonOffered() {
        gapsSinceLastLesson = 0
        save()
    }

    /// Asynchronously map a gap to its best-matching concept (creating a new one
    /// only when nothing fits). Non-blocking — capture stays instant. Requests are
    /// serialised (E3): each one waits for the previous tag to land and then reads
    /// the CURRENT gap and concept list, so two captures that both propose "past
    /// tense" produce one concept, not two. A gap that already carries a concept,
    /// or a probe, is never re-tagged.
    func tagConcept(for gapId: String) {
        guard let gap = gaps.first(where: { $0.id == gapId }), gap.conceptId == nil, !gap.isProbe else { return }
        let access = personalLibraryAccess
        let previous = tagChain
        tagChain = Task { [weak self] in
            await previous?.value
            guard let self,
                  access == self.personalLibraryAccess,
                  let current = self.gaps.first(where: { $0.id == gapId }),
                  current.conceptId == nil else { return }
            let result: ConceptTagResult?
            if current.contextualSelection != nil {
                result = HeuristicTagger.tag(gap: current, concepts: self.concepts, lexicon: self.tagLexicon)
            } else {
                result = await self.conceptTagger(current, self.concepts, self.tagLexicon)
            }
            guard access == self.personalLibraryAccess else { return }
            guard let result else { return }
            self.applyConceptTag(result, to: gapId)
        }
    }

    /// Land a tag on a gap. `.existing` links it (recording the matcher's
    /// confidence); `.untagged` leaves `conceptId` nil but records how close the
    /// best candidate came (E1); `.new` is folded into an existing concept whose
    /// name means the same thing before anything is created (E3).
    private func applyConceptTag(_ result: ConceptTagResult, to gapId: String) {
        guard let idx = gaps.firstIndex(where: { $0.id == gapId }) else { return }
        switch result {
        case .existing(let cid, let confidence):
            guard concepts.contains(where: { $0.id == cid }) else { return }
            gaps[idx].conceptId = cid
            gaps[idx].tagConfidence = confidence
        case .untagged(let confidence):
            gaps[idx].tagConfidence = confidence
        case .new(let concept):
            if let existing = HeuristicTagger.nearDuplicate(named: concept.name, id: concept.id, among: concepts) {
                gaps[idx].conceptId = existing.id
            } else {
                concepts.append(concept)
                gaps[idx].conceptId = concept.id
            }
            gaps[idx].tagConfidence = Tuning.tagNewConceptConfidence
        }
        save()
    }

    // MARK: - Per-concept mastery

    /// Update a concept's Beta evidence when a lesson item tied to it is answered.
    ///
    /// Pass 3 F3: before the observation lands, the evidence decays toward the
    /// prior by `Tuning.evidenceRecency` (alpha = 1 + (alpha − 1)·λ, same for beta)
    /// so recent answers dominate; the raw `observationCount` is never decayed.
    /// Pass 3 F6: a miss on a check-in (`isCheckIn`) weighs `Tuning.checkInMissWeight`×.
    /// A concept that crosses into `.mastered` here gets its first check-in scheduled
    /// `Tuning.checkInInitialDays` out.
    /// `untested` evidence (a model's opinion, not an answer the app graded) moves
    /// the estimate but is booked as `Concept.inferredObservations`, so it can never
    /// pay for the `Tuning.minObservations` floor (talkmedia-11-3, the engine-9-3 rule).
    ///
    /// `evidence` (D6, `MasteryRule`): the kinds of proof a CORRECT, tested answer
    /// shows — recognition, recall, a productive use — booked on its original day in
    /// the concept's proof ledger. Untested evidence and misses never write proof, and
    /// evidence with no kinds (a swipe, a watched clip) proves nothing. When the
    /// concept crosses into mastery under the rule its `provenAt` is stamped, and a
    /// level the rule now grants raises `pendingLevelUp` — whichever path the answer
    /// came from (lesson, feed card, scene).
    func recordConceptAnswer(conceptId: String?, correct: Bool, weight: Double = 1,
                             isCheckIn: Bool = false, untested: Bool = false,
                             evidence: Set<MasteryEvidenceKind> = [], now: Date = Date(),
                             originalDayKey: String? = nil, guessRate: Double? = nil) {
        guard let conceptId, weight.isFinite, weight > 0,
              let idx = concepts.firstIndex(where: { $0.id == conceptId }) else { return }
        var concept = concepts[idx]
        concept.applyMasteryAnswer(correct: correct, weight: weight, isCheckIn: isCheckIn,
                                   untested: untested, evidence: evidence, at: now,
                                   dayKey: originalDayKey ?? dayKey(now), guessRate: guessRate)
        commitConcept(concept, at: idx, now: now)
        // Whatever surface produced this evidence (lesson, probe, placement retake,
        // Speak, Converse), the concept is now observed — so it leaves the frontier
        // and can never be probed again. If nothing has ever seeded its curriculum,
        // that would close the only door to its content: the concept would rank in
        // the plan forever with an empty spine and could never become a lesson target
        // (engine-5-1). The first evidence therefore opens the skill's material too.
        seedConceptContentIfNeeded(conceptId, now: now)
    }

    /// Apply a grade after intake has authorized the learner and personal scope.
    /// A missing grade exposes what is still required without changing the estimate or proof.
    /// Intake saves this mutation together with its receipt.
    @discardableResult
    func recordAuthorizedPersonalConceptAnswer(conceptId: String, correct: Bool?, weight: Double,
                                               evidence: Set<MasteryEvidenceKind>,
                                               targetLanguageCode: String, occurredAt: Date,
                                               originalDayKey: String? = nil) -> [MasteryRequirement]? {
        let code = targetLanguageCode.trimmingCharacters(in: .whitespaces).lowercased()
        guard isLearning(code) else { return nil }
        let day = originalDayKey ?? dayKey(occurredAt)
        if code == activeLanguageCode {
            if let correct {
                recordConceptAnswer(conceptId: conceptId, correct: correct, weight: weight,
                                    evidence: evidence, now: occurredAt, originalDayKey: day)
            }
            return concept(conceptId).map(MasteryRule.needs)
        }
        guard var record = parkedLanguageRecords[code] else { return nil }
        var parkedConcepts = refreshedConcepts(record.concepts ?? [], language: code)
        guard let idx = parkedConcepts.firstIndex(where: { $0.id == conceptId }) else { return nil }
        if let correct, weight.isFinite, weight > 0 {
            parkedConcepts[idx].applyMasteryAnswer(correct: correct, weight: weight, isCheckIn: false,
                                                  untested: false, evidence: evidence, at: occurredAt, dayKey: day)
            if parkedConcepts[idx].provenAt == nil && parkedConcepts[idx].isProvenMastered {
                parkedConcepts[idx].provenAt = occurredAt
            }
            record.concepts = parkedConcepts
            parkedLanguageRecords[code] = record
            learnerLanguagesDirty = true
        }
        return MasteryRule.needs(parkedConcepts[idx])
    }

    /// Store an updated concept. The first time the rule counts it mastered
    /// (`MasteryRule`), stamp `provenAt` and let the displayed level follow: a level
    /// the rule now grants raises `pendingLevelUp` once. The stamp is kept if the
    /// skill later slips — the level is earned, as a passed lesson was, and never
    /// goes down; the slip itself sends the concept back to the selector (lapsed)
    /// and to the feed's proving cards, since it no longer reads as mastered.
    private func commitConcept(_ updated: Concept, at idx: Int, now: Date) {
        var concept = updated
        guard concept.provenAt == nil, concept.isProvenMastered else {
            concepts[idx] = concept
            return
        }
        let levelBefore = certifiedLevel
        concept.provenAt = now
        concepts[idx] = concept
        if let event = LevelProgress.levelUp(from: levelBefore, to: certifiedLevel, at: now) {
            pendingLevelUp = event
        }
    }

    // MARK: - Check-ins and the retention governor (Pass 3 F4/F6)

    /// Record the outcome of a check-in on a mastered concept: the adaptive interval
    /// grows `Tuning.checkInGrowth`× on a pass and shrinks `Tuning.checkInMissDivisor`×
    /// on a miss (bounded by `checkInMinDays` … `checkInMaxDays`), the next check-in is
    /// scheduled from `now`, and the outcome enters the governor's rolling window
    /// (`Tuning.governorWindow`). A PROVISIONAL seed is re-checked every
    /// `Tuning.seedVerificationDays` until it has passed `Tuning.seedVerificationPasses`
    /// check-ins in a row; only then is it verified and put on the normal ladder.
    func recordCheckIn(conceptId: String, passed: Bool, now: Date = Date()) {
        // Record what was open BEFORE this outcome can flip the governor, so an
        // already-unlocked modality is never re-locked.
        refreshUnlocks(now: now)
        if let idx = concepts.firstIndex(where: { $0.id == conceptId }) {
            var concept = concepts[idx]
            let next: Double
            if concept.isProvisional && concept.state == .mastered {
                if passed {
                    concept.provisionalPasses += 1
                    if concept.provisionalPasses >= Tuning.seedVerificationPasses {
                        concept.isProvisional = false
                        concept.provisionalPasses = 0
                        next = Tuning.checkInInitialDays
                    } else {
                        next = Tuning.seedVerificationDays
                    }
                } else {
                    concept.provisionalPasses = 0
                    next = Tuning.seedVerificationDays
                }
            } else {
                let current = concept.checkInIntervalDays
                if passed {
                    next = min(Tuning.checkInMaxDays, current.map { $0 * Tuning.checkInGrowth } ?? Tuning.checkInInitialDays)
                } else {
                    next = max(Tuning.checkInMinDays, (current ?? Tuning.checkInInitialDays) / Tuning.checkInMissDivisor)
                }
            }
            concept.checkInIntervalDays = next
            concept.nextCheckInAt = now.addingTimeInterval(next * 86_400)
            // A verified seed may complete the rule here (it stops being provisional).
            commitConcept(concept, at: idx, now: now)
        }
        checkInHistory.append(passed)
        if checkInHistory.count > Tuning.governorWindow {
            checkInHistory.removeFirst(checkInHistory.count - Tuning.governorWindow)
        }
        save()
    }

    /// Pass rate over the rolling check-in window; nil before any check-in.
    var checkInPassRate: Double? {
        guard !checkInHistory.isEmpty else { return nil }
        return Double(checkInHistory.filter { $0 }.count) / Double(checkInHistory.count)
    }

    /// The retention governor (Pass 3 F6): active once the window holds at least
    /// `Tuning.governorMinSamples` check-ins and the pass rate is below
    /// `Tuning.governorPassFloor`. While active the selector stops expanding the
    /// frontier and the readiness gate holds anything not yet unlocked.
    var isGovernorActive: Bool {
        guard checkInHistory.count >= Tuning.governorMinSamples, let rate = checkInPassRate else { return false }
        return rate < Tuning.governorPassFloor
    }

    /// Recompute frontier unlocks after a lesson. Returns the names of concepts that
    /// became newly selectable so the UI can celebrate "New: ready for X" — each one
    /// ONCE: `newlyUnlocked` persists as the "already celebrated" bit, so a concept
    /// that is still waiting on the frontier is not re-announced after every lesson
    /// (engine-5-2). The flag is retired here as soon as the concept has actually been
    /// observed, so the lesson copy stops calling a skill in progress a new one.
    @discardableResult
    func expandFrontier() -> [String] {
        var unlocked: [String] = []
        var changed = false
        // "Unlocked" has to mean the learner can now DO it. Prerequisites being met
        // is only half of that: with the map at 181 concepts and content at 49, the
        // frontier is full of skills with nothing behind them, and announcing those
        // celebrated up to twenty things the app can never teach (store-6-2 /
        // engine-6-2). A concept becomes announceable when its content lands.
        let teachable = teachableConceptIds()
        let inFoundation = isInFoundation
        let carded = Set(gaps.compactMap { $0.isProbe ? nil : $0.conceptId })
        for i in concepts.indices {
            let concept = concepts[i]
            guard concept.state == .neverObserved, !concept.prerequisites.isEmpty,
                  teachable.contains(concept.id) else {
                if concept.newlyUnlocked {
                    concepts[i].newlyUnlocked = false
                    changed = true
                }
                continue
            }
            // ...and only within the learner's band (engine-10-5): a B1 skill whose
            // prerequisites are A1 basics was announced to a beginner as unlocked on
            // day two, while the ranker gives it no level fit at all. It stays
            // unflagged until the learner's band reaches it, and is announced then.
            // ...and only once a lesson can actually offer it (engine-11-3): inside
            // Foundation an A2 skill has no card until the bridge seeds it at unlock,
            // and a probe opens nothing above A1, so the latched band reaching A2
            // announced up to eight skills no lesson could hold for two weeks.
            if arePrerequisitesMet(concept) && !concept.newlyUnlocked
                && concept.cefrLevel.order <= learnerLevel.order
                && ConceptSelector.canOfferNow(level: concept.cefrLevel,
                                               hasOwnCard: carded.contains(concept.id),
                                               isInFoundation: inFoundation) {
                concepts[i].newlyUnlocked = true
                unlocked.append(concept.name)
                changed = true
            }
        }
        if changed { save() }
        return unlocked
    }

    // MARK: - Readiness gate (per modality)

    /// Base-concept coverage — the fraction of A1 root skills the learner has
    /// VERIFIED mastery of: earned through practice, or a placement seed that has
    /// passed its verification check-ins. A provisional seed never counts (B8), so
    /// reading opens on evidence, not on what placement guessed. Stands in for
    /// lexical coverage: the readiness gate keys off it.
    var baseCoverage: Double {
        let base = concepts.filter { curriculumBaseConceptIds.contains($0.id) }
        guard !base.isEmpty else { return 1 }
        return Double(base.filter { $0.isVerifiedMastered }.count) / Double(base.count)
    }

    /// Cumulative minutes ever practiced in a modality (proof of demonstrated
    /// performance, summed across days).
    func totalMinutes(_ modality: LearningModality) -> Int {
        lifetimeMinutes[modality.rawValue] ?? 0
    }

    /// Lifetime minutes derived from the per-day buckets (migration for stores that
    /// predate `lifetimeMinutes`, and a floor whenever the buckets say more).
    private func minutesFromBuckets(_ modality: LearningModality) -> Int {
        let suffix = "|\(modality.rawValue)"
        return activityProgress.filter { $0.key.hasSuffix(suffix) }.values.reduce(0, +)
    }

    /// Make sure lifetime totals are at least what the (unpruned) buckets hold.
    private func reconcileLifetimeMinutes() {
        for modality in LearningModality.allCases {
            let fromBuckets = minutesFromBuckets(modality)
            if fromBuckets > (lifetimeMinutes[modality.rawValue] ?? 0) {
                lifetimeMinutes[modality.rawValue] = fromBuckets
            }
        }
        let lessonFromBuckets = lessonMinutes.values.reduce(0, +)
        if lessonFromBuckets > totalLessonMinutes { totalLessonMinutes = lessonFromBuckets }
    }

    /// The readiness verdict for a modality. Reading gates on coverage (self-paced);
    /// higher modalities gate on Reading being open PLUS demonstrated performance.
    /// A modality recorded in `unlockedModalities` reads `.unlocked` no matter what
    /// coverage says right now — it is re-locked only at a bookkeeping point, and
    /// only once coverage has fallen below the bridge (`refreshUnlocks`, B8), so
    /// the gate never flip-flops day to day. While the retention governor is active
    /// (Pass 3 F6) a modality that has not yet been unlocked is HELD one step below
    /// what coverage says — consolidate first. Held never means "less than the
    /// learner already had": Reading falls back to the bridge (`.foundation`), the
    /// state its coverage passed through on the way up, so getting better at the
    /// base can never close a surface that was open a moment ago. Every other
    /// modality has no bridge state, so it is held `.locked`.
    ///
    /// Pass 2 (`Tuning.modulesOpenFromStart`): every module is open from day one.
    /// Listening, Speaking and Watching read `.unlocked` whatever the coverage, the
    /// Reading minutes or the governor say; Reading is never `.locked` — below its
    /// coverage bar it is open in the bridge state (`.foundation`, short pieces at
    /// the learner's level), so its content is matched by level, not gated.
    func readiness(for modality: LearningModality, config: ReadinessConfig = .tuning) -> ModalityReadiness {
        if Tuning.modulesOpenFromStart && modality != .reading { return .unlocked }
        if unlockedModalities.contains(modality.rawValue) { return .unlocked }
        let verdict = baseReadiness(for: modality, config: config)
        guard verdict == .unlocked, isGovernorActive else { return verdict }
        return governorHeldVerdict(for: modality)
    }

    /// What an `.unlocked` verdict becomes while the governor holds it: the highest
    /// state below `.unlocked` the modality actually has.
    private func governorHeldVerdict(for modality: LearningModality) -> ModalityReadiness {
        modality == .reading ? .foundation : .locked
    }

    /// True when Reading is closed ONLY because the retention governor is holding it:
    /// coverage already clears `readingUnlock`, nothing is recorded open yet, and the
    /// governor is active. The basics are built in that state, so the gate copy for the
    /// higher modalities must blame the governor, not the Foundation track (firstrun-9-2).
    var isReadingHeldByGovernor: Bool {
        guard isGovernorActive,
              !unlockedModalities.contains(LearningModality.reading.rawValue) else { return false }
        return baseReadiness(for: .reading, config: .tuning) == .unlocked
    }

    /// The gate with no governor and no recorded unlocks applied — what coverage
    /// and demonstrated minutes say on their own.
    private func baseReadiness(for modality: LearningModality, config: ReadinessConfig) -> ModalityReadiness {
        let cov = baseCoverage
        switch modality {
        case .reading:
            if cov >= config.readingUnlock { return .unlocked }
            if cov >= config.readingBridge || Tuning.modulesOpenFromStart { return .foundation }
            return .locked
        default:
            // Reading as the learner actually has it — recorded open counts (hysteresis,
            // B8): once Reading is open, its demonstrated minutes really do open the
            // higher modalities, exactly as the unlock item promises (D2). The
            // governor still holds a never-opened modality in `readiness(for:)`.
            guard readiness(for: .reading, config: config) == .unlocked else { return .locked }
            if cov >= config.higherUnlock || totalMinutes(.reading) >= config.higherDemonstratedMinutes {
                return .unlocked
            }
            return .locked
        }
    }

    /// The bookkeeping-point decision about the gate (lesson end, check-in, load,
    /// snapshot). Records every modality that currently reads as unlocked (governor
    /// applied) so the governor can hold the gate without re-locking an opened one;
    /// and applies the coverage gate's hysteresis (B8): an opened modality is
    /// re-locked only once verified coverage has fallen below `readingBridge` —
    /// not merely below `readingUnlock` — and only here, never live.
    func refreshUnlocks(config: ReadinessConfig = .tuning, now: Date = Date()) {
        if !unlockedModalities.isEmpty, baseCoverage < config.readingBridge {
            unlockedModalities.removeAll()   // reading closes, and everything gated behind it
        }
        let readingWasOpen = unlockedModalities.contains(LearningModality.reading.rawValue)
        // Pass 2: the other modules are open from day one (`readiness(for:)`), so
        // only Reading — whose content level still follows coverage — is recorded.
        for modality in LearningModality.allCases where readiness(for: modality, config: config) == .unlocked {
            if Tuning.modulesOpenFromStart && modality != .reading { continue }
            unlockedModalities.insert(modality.rawValue)
        }
        // The unlock path (D3): the moment Reading is first recorded open, the A2
        // bridge slice joins the learner's gaps so the open surfaces have material.
        // Only on the transition — a load or a snapshot never re-seeds.
        if !readingWasOpen, unlockedModalities.contains(LearningModality.reading.rawValue) {
            seedBridgeContentIfNeeded(now: now)
        }
    }

    /// True while the learner hasn't yet cleared the Reading bar — Home shows the
    /// Foundation track instead of the open daily plan.
    var isInFoundation: Bool { readiness(for: .reading) != .unlocked }

    /// Predict whether placement results would land the learner in Foundation —
    /// used by the results screen BEFORE the results are applied to state. Seeds
    /// are provisional and never count toward coverage (B8), so a seed-only learner
    /// always starts in Foundation; only mastery already VERIFIED on this record
    /// (a retake by a learner whose reading is open) predicts otherwise.
    /// A retake never re-locks reading or resets coverage (see the retake branch of
    /// `applyPlacement`), so an already-open learner stays open even if the retake
    /// bottomed out and reported `isTrueBeginner` — the unlock check comes first.
    func willEnterFoundation(after result: PlacementResult, config: ReadinessConfig = .tuning) -> Bool {
        if unlockedModalities.contains(LearningModality.reading.rawValue) { return false }
        if result.isTrueBeginner { return true }
        return baseCoverage < config.readingUnlock
    }

    // The Foundation "next concept" is whatever the selector would teach next
    // (SelectionOutput.targetConceptId) — there is no separate CEFR-ordered spine.

    /// Base concepts with VERIFIED mastery — the same count coverage is built from.
    var foundationMastered: Int {
        concepts.filter { curriculumBaseConceptIds.contains($0.id) && $0.isVerifiedMastered }.count
    }

    var foundationTotal: Int { curriculumBaseConceptIds.count }

    /// How many base concepts must be VERIFIED before Reading opens — the gate's own
    /// arithmetic (`baseCoverage >= ReadinessConfig.readingUnlock`) expressed as a
    /// count. `foundationMastered >= foundationUnlockTarget` is exactly the gate,
    /// because an integer count clears a fractional bar precisely at its ceiling.
    func foundationUnlockTarget(config: ReadinessConfig = .tuning) -> Int {
        let needed = (Double(foundationTotal) * config.readingUnlock).rounded(.up)
        return max(1, min(foundationTotal, Int(needed)))
    }

    /// The Foundation progress bar (D10): verified base concepts against the number
    /// the gate actually asks for. The track ENDS when reading opens, so the bar
    /// counts to that finish line — a learner shown a goal always reaches it.
    func foundationProgress(config: ReadinessConfig = .tuning) -> (done: Int, target: Int) {
        let target = foundationUnlockTarget(config: config)
        return (min(foundationMastered, target), target)
    }

    // MARK: - Engine metrics (Package B14)

    /// The calibration proxies the app can measure about its own engine right now.
    /// `completeLesson` appends one of these to `metricsLog`.
    func metricsSnapshot(now: Date = Date()) -> EngineMetrics {
        let selector = ConceptSelector(store: self)
        var frontier = 0, learning = 0, mastered = 0, provisional = 0
        for concept in concepts {
            switch concept.state {
            case .neverObserved:
                if selector.isFrontier(concept) { frontier += 1 }
            case .learning:
                learning += 1
            case .mastered:
                mastered += 1
                if concept.isProvisional { provisional += 1 }
            }
        }
        let days: Int
        if let started = journeyStartedAt {
            days = max(0, calendar.dateComponents([.day], from: started, to: now).day ?? 0)
        } else {
            days = 0
        }
        return EngineMetrics(
            at: now,
            sessionIndex: sessionIndex,
            frontierSize: frontier,
            learningCount: learning,
            masteredCount: mastered,
            provisionalCount: provisional,
            checkInPassRate: checkInPassRate,
            checkInCount: checkInHistory.count,
            checkInMisses: checkInHistory.filter { !$0 }.count,
            governorActive: isGovernorActive,
            stalledConceptIds: stalledConcepts.map { $0.id },
            daysSinceStart: days,
            readingUnlocked: readiness(for: .reading) == .unlocked,
            lessonsToday: lessonsCompleted(on: now)
        )
    }

#if DEBUG
    /// The metric history for the DEBUG diagnostics screen, oldest first.
    var diagnosticsMetrics: [EngineMetrics] { metricsLog.entries }
#endif

    func stats(for category: GapCategory) -> (active: Int, mastered: Int) {
        let all = gaps.filter { $0.category == category && !$0.isProbe }
        return (all.filter { !$0.isMastered }.count, all.filter { $0.isMastered }.count)
    }

    // MARK: - Scheduling (FSRS-driven)

    /// Gaps that are overdue by more than a day — "critical".
    var criticalGaps: [GapItem] { criticalGaps(at: Date()) }

    /// Gaps due now (within tolerance).
    var dueGaps: [GapItem] { dueGaps(at: Date()) }

    var reviewQueue: [GapItem] { reviewQueue(at: Date()) }

    // The same schedule views evaluated against an explicit clock, so scope
    // resolution and the headless driver see one consistent "now".

    // Probe items are one-shot diagnostics, never "due" material — every schedule
    // view below reads `visibleGaps`.

    func criticalGaps(at now: Date) -> [GapItem] {
        visibleGaps.filter { $0.nextReviewAt < now.addingTimeInterval(-86_400) }
    }

    func dueGaps(at now: Date) -> [GapItem] {
        // Engine audit B8: everything reviewed and due, however long overdue. The
        // 24-hour window dropped the backlog from the reminder's count exactly when
        // it was largest. Never-answered items are not reviews (B6).
        visibleGaps.filter { $0.nextReviewAt <= now && !$0.isNew }
    }

    /// The spaced-repetition queue: everything due within the window, weakest first.
    /// Mastered gaps ride along when their schedule wants a check — that is what
    /// spaced repetition means (B3). Gaps still waiting for a meaning are left out
    /// for the same reason `dueNow` leaves them out: a lesson scoped to this queue
    /// could not ask them.
    func reviewQueue(at now: Date) -> [GapItem] {
        (visibleGaps.filter { !$0.needsTranslation } + dueMasteredGaps(at: now))
            .filter { $0.nextReviewAt <= now.addingTimeInterval(Tuning.dueWindowDays * 86_400) }
            .sorted { $0.retrievability(at: now) < $1.retrievability(at: now) }
    }

    /// Gaps with recall evidence: reviewed at least once. Averages read this so a
    /// fresh seed of never-answered items cannot masquerade as "at risk" (B4).
    private var reviewedVisibleGaps: [GapItem] { practisedGaps }

    var gapHealth: (score: Int, label: String) {
        gapHealth(at: Date())
    }

    func gapHealth(at now: Date) -> (score: Int, label: String) {
        guard !visibleGaps.isEmpty else { return (100, "All clear") }
        let pool = reviewedVisibleGaps
        guard !pool.isEmpty else { return (100, "No reviews yet") }
        let avg = pool.map { $0.retrievability(at: now) }.reduce(0, +) / Double(pool.count)
        let score = Int((avg * 100).rounded())
        let label: String
        if score >= Tuning.gapHealthHealthyFloor { label = "Healthy" }
        else if score >= Tuning.gapHealthAttentionFloor { label = "Needs attention" }
        else { label = "At risk" }
        return (score, label)
    }

    // MARK: - Retention analytics

    struct RetentionBuckets {
        var fresh: [GapItem] = []     // reviewed, r >= Tuning.retentionFreshFloor
        var fading: [GapItem] = []    // reviewed, retentionFadingFloor <= r < retentionFreshFloor
        var atRisk: [GapItem] = []    // reviewed, r < Tuning.retentionFadingFloor
        var mastered: [GapItem] = []
        /// Never reviewed: no recall evidence, so no bucket is honest for it yet (B4).
        var new: [GapItem] = []
    }

    var retention: RetentionBuckets { retention(at: Date()) }

    /// Retention buckets over learner-visible gaps (probes excluded). Never-reviewed
    /// gaps go to `new`, never to `atRisk`: a bucket is a claim about recall, and a
    /// gap that was never answered has given no evidence either way.
    func retention(at now: Date) -> RetentionBuckets {
        var b = RetentionBuckets()
        for gap in gaps where !gap.isProbe {
            if gap.isMastered { b.mastered.append(gap); continue }
            if gap.isNew { b.new.append(gap); continue }
            let r = gap.retrievability(at: now)
            if r >= Tuning.retentionFreshFloor { b.fresh.append(gap) }
            else if r >= Tuning.retentionFadingFloor { b.fading.append(gap) }
            else { b.atRisk.append(gap) }
        }
        return b
    }

    var overallRetention: Int { overallRetention(at: Date()) }

    /// Mean recall (0…100) over reviewed, unmastered gaps; 100 with no evidence.
    func overallRetention(at now: Date) -> Int {
        let pool = reviewedVisibleGaps
        guard !pool.isEmpty else { return 100 }
        let avg = pool.map { $0.retrievability(at: now) }.reduce(0, +) / Double(pool.count)
        return Int((avg * 100).rounded())
    }

    var masteredThisWeek: Int {
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date()) ?? Date().addingTimeInterval(-7 * 86_400)
        return gaps.filter { !$0.isProbe && ($0.masteredAt ?? .distantPast) >= weekAgo }.count
    }

    // MARK: - Practice streak

    /// Day key in the current calendar (module-wide default; the store instance
    /// method below honours an injected calendar).
    static func dayKey(_ date: Date) -> String { DayKey.key(for: date, calendar: .current) }

    /// "yyyy-MM-dd" for a date in this store's calendar/time zone.
    func dayKey(_ date: Date) -> String { DayKey.key(for: date, calendar: calendar) }

    var currentStreak: Int { currentStreak(now: Date()) }

    /// Consecutive days with a learning action (pass 2: any answer, lesson, check or
    /// prompt) ending today or yesterday (today may still be empty). Walks calendar days, so DST changes never skip or double a day.
    func currentStreak(now: Date) -> Int {
        var streak = 0
        var cursor = now
        if !masteryDays.contains(dayKey(cursor)) {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: cursor) else { return 0 }
            cursor = yesterday
        }
        while masteryDays.contains(dayKey(cursor)) {
            streak += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: cursor) else { break }
            cursor = previous
        }
        return streak
    }

    var longestStreak: Int {
        let days = masteryDays.compactMap { DayKey.date(from: $0, calendar: calendar) }.sorted()
        guard !days.isEmpty else { return 0 }
        var longest = 1, run = 1
        for i in 1..<days.count {
            let apart = calendar.dateComponents([.day], from: days[i - 1], to: days[i]).day ?? 0
            if apart == 1 { run += 1 } else { run = 1 }
            longest = max(longest, run)
        }
        return longest
    }

    /// Did the learner do any learning action on the given day (the 7-day grid)?
    func practisedOn(_ date: Date) -> Bool {
        masteryDays.contains(dayKey(date))
    }

    /// Pass 2 streak rule: a day counts when the learner did anything that teaches
    /// French — a quick check, a micro lesson, a lesson, a speaking prompt or a
    /// review. Graded answers already count through `recordReview`; the feed and
    /// any surface without a graded item (a micro lesson's teaching card, a speaking
    /// prompt) call this. Idempotent per day; writes only when the day is new.
    func recordLearningActivity(now: Date = Date()) {
        let key = dayKey(now)
        guard !masteryDays.contains(key) else { return }
        masteryDays.insert(key)
        if journeyStartedAt == nil { journeyStartedAt = now }
        save()
    }

    // MARK: - Error patterns

    struct ErrorPattern: Identifiable {
        /// Stable: the concept id, or "word:<french>" for records without a concept.
        var id: String
        var category: GapCategory
        var conceptLabel: String
        var count: Int
        var share: Double          // fraction of all errors
        var records: [ErrorRecord]
        var headline: String
    }

    /// Grouping key for an error record: its concept (falling back to the gap's
    /// current concept, then to the word itself).
    private func errorGroupKey(_ record: ErrorRecord) -> String {
        if let cid = record.conceptId { return cid }
        if let cid = gaps.first(where: { $0.id == record.gapId })?.conceptId { return cid }
        return "word:\(record.frenchWord.lowercased())"
    }

    /// Mistakes grouped by the underlying skill (`conceptId`), labelled with the
    /// concept's name; records with no concept group by word. The headline states
    /// counts only — it never claims a shared rule the data doesn't show.
    var errorPatterns: [ErrorPattern] {
        guard !errors.isEmpty else { return [] }
        let total = Double(errors.count)
        let grouped = Dictionary(grouping: errors, by: { errorGroupKey($0) })
        return grouped.map { key, records in
            let share = Double(records.count) / total
            let pct = Int((share * 100).rounded())
            let label = concept(key)?.name
                ?? records.first?.frenchWord
                ?? key
            let noun = records.count == 1 ? "mistake" : "mistakes"
            return ErrorPattern(
                id: key,
                category: records.first?.category ?? .grammar,
                conceptLabel: label,
                count: records.count,
                share: share,
                records: records.sorted { $0.occurredAt > $1.occurredAt },
                headline: "\(label) — \(records.count) \(noun) (\(pct)% of all)"
            )
        }
        .sorted { $0.count != $1.count ? $0.count > $1.count : $0.id < $1.id }
    }

    // MARK: - Reviewing

    /// The evidence entry point for an answered item. `now` is injectable so the
    /// headless driver can run multi-day sessions against the real schedule.
    ///
    /// `grade` defaults to good/again from `correct`; the lesson passes a format-
    /// derived grade through `recordAnswer`. A `.again` is a lapse: it clears the
    /// mastery badge and the streak so the gap is back on the active schedule (B3).
    ///
    /// `isCheckIn` (Pass 3 F6): true when the item was selected as a check-in on a
    /// mastered concept (`SelectedItemRole.checkIn`) — a miss then weighs double and
    /// the outcome feeds the concept's check-in interval and the governor. Nil
    /// derives it from the concept's state right now (mastered → check-in) — which is
    /// only ever right for a GRADED item: the format-aware entry points pin Speak and
    /// Converse evidence to `false` first (`checkInRole`, talkmedia-6-2).
    ///
    /// `format` is how the item was asked: it decides the proof the answer shows
    /// (`Tuning.masteryEvidence`, D6). Nil — a self-judged swipe, or a caller that
    /// does not know — books concept evidence but proves nothing.
    /// A correct retry keeps its review grade and can move the concept estimate.
    /// It cannot qualify as independent proof, a vocabulary sample or a passed check-in.
    func recordReview(gapId: String, correct: Bool, grade: ReviewGrade? = nil, conceptWeight: Double = 1,
                      isCheckIn: Bool? = nil, format: AnswerFormat? = nil, now: Date = Date(),
                      independentAnswer: Bool = true) {
        guard let idx = gaps.firstIndex(where: { $0.id == gapId }) else { return }
        // The level check (owner decision D1): its answer is a fact about the level and nothing else.
        if LevelCheck.isCheckGapId(gapId) {
            recordLevelCheckAnswer(at: idx, correct: correct, grade: grade, format: format, now: now,
                                   independentAnswer: independentAnswer)
            return
        }
        var gap = gaps[idx]
        let g = grade ?? (correct ? .good : .again)
        let checkIn = isCheckIn ?? (concept(gap.conceptId)?.state == .mastered)

        let firstAnswer = gap.reviewCount == 0
        let spacedAnswer = gap.fsrs.map { $0.reps == 0 || FSRS.spacingCredit(retrievability: FSRS.retrievability(state: $0, now: now)) >= Tuning.gapMasterySpacingCredit } ?? true
        gap.fsrs = FSRS.review(state: gap.fsrs, grade: g, now: now)
        gap.lastReviewedAt = now
        if correct, independentAnswer, gap.reviewedSense != nil, let format,
           Tuning.masteryEvidence(for: format).contains(.recall) {
            gap.lastIndependentRecallAt = max(gap.lastIndependentRecallAt ?? now, now)
        }
        gap.nextReviewAt = gap.fsrs?.dueAt ?? now.addingTimeInterval(86_400)
        gap.reviewCount += 1
        // Pass 2: any answered item is a learning action, so the day counts toward
        // the streak whether or not the answer was right (`recordLearningActivity`).
        masteryDays.insert(dayKey(now))

        let levelEvidence: AbilityEstimate.Independence =
            (checkIn || format == .probe) ? .cold : firstAnswer ? .justTaught : spacedAnswer ? .spaced : .sameSitting
        if correct {
            gap.consecutiveCorrect += 1
            // The working level follows the evidence (`AbilityEstimate`, engine audit
            // C4–C5): gain and loss are symmetric around the success rate a band means,
            // and a correct answer never carries ability past the centre of the item's
            // own band, so easy material answered well is not a promotion.
            abilityTheta = LevelBelief.held(AbilityEstimate.updated(theta: abilityTheta, correct: true,
                                                                    level: gap.cefrLevel, difficulty: gap.irtDifficulty,
                                                                    independence: levelEvidence), in: latchedLevel)
            // Engine audit B11: the badge is not earned inside one sitting. The streak's
            // closing answer must be a spaced one (`FSRS.spacingCredit`).
            if gap.consecutiveCorrect >= Tuning.gapMasteryStreak && gap.masteredAt == nil && spacedAnswer {
                gap.masteredAt = now
            }
        } else {
            gap.consecutiveCorrect = 0
            abilityTheta = LevelBelief.held(AbilityEstimate.updated(theta: abilityTheta, correct: false,
                                                                    level: gap.cefrLevel, difficulty: gap.irtDifficulty,
                                                                    independence: levelEvidence), in: latchedLevel)
        }
        // The level READ follows cold answers only (`LevelBelief`): the nudges above stay
        // inside the band it reads, so a lesson's successes on what it has just taught
        // cannot carry the level back up after cold checks brought it down. A correct
        // retry is not a cold answer.
        if levelEvidence == .cold, !(correct && !independentAnswer) {
            noteColdLevelEvidence(gap, correct: correct, format: format, now: now)
        }
        if g == .again {
            // A lapse un-masters: the badge is earned again with a fresh streak.
            gap.consecutiveCorrect = 0
            gap.masteredAt = nil
        }
        gaps[idx] = gap
        let assistedSuccess = correct && !independentAnswer
        if !assistedSuccess {
            recordGapVocabularyEvidence(gap, correct: correct, format: format, now: now)
        }
        // Concept mastery moves only when the concept is actually re-tested here
        // (no timer-based decay) — weight scales slightly with item difficulty.
        let weight: Double
        switch gap.difficulty {
        case .hard: weight = Tuning.hardItemEvidenceWeight
        case .easy: weight = Tuning.easyItemEvidenceWeight
        case .okay: weight = 1.0
        }
        recordConceptAnswer(conceptId: gap.conceptId, correct: correct, weight: weight * conceptWeight,
                            isCheckIn: checkIn, untested: assistedSuccess,
                            evidence: format.map(Tuning.masteryEvidence(for:)) ?? [], now: now,
                            guessRate: format.flatMap { Tuning.masteryGuessRate(format: $0, options: optionCount) })
        if checkIn, !assistedSuccess, let cid = gap.conceptId {
            recordCheckIn(conceptId: cid, passed: correct, now: now)
        }
        save()
    }

    /// One cold answer as a fact about the level (`LevelBelief`): the skill, the item's
    /// band and its guess rate. When the belief's read level moves, ability moves to the
    /// centre of the new band (which re-latches `learnerLevel`).
    private func noteColdLevelEvidence(_ gap: GapItem, correct: Bool, format: AnswerFormat?, now: Date) {
        let band = AbilityEstimate.band(level: gap.cefrLevel, difficulty: gap.irtDifficulty)
        let guess = format.flatMap { Tuning.masteryGuessRate(format: $0, options: optionCount) } ?? 0
        guard let moved = levelBeliefs.observe(language: activeLanguageCode, level: latchedLevel,
                                               key: gap.conceptId ?? gap.id, band: band, correct: correct,
                                               guess: guess, now: now, defaults: persistence) else { return }
        abilityTheta = AbilityEstimate.centre(of: moved)
    }

    /// One level-check answer (`LevelCheck`, owner decision D1). The item's own record
    /// is marked answered and the day counts as practised; the answer becomes a fact
    /// in the level belief. It books no mastery evidence and seeds no curriculum, so a
    /// check above A1 teaches nothing inside Foundation (engine-10-1 holds for
    /// everything except the level read). A correct retry is not a cold answer.
    private func recordLevelCheckAnswer(at idx: Int, correct: Bool, grade: ReviewGrade?, format: AnswerFormat?,
                                        now: Date, independentAnswer: Bool) {
        var gap = gaps[idx]
        let firstAnswer = gap.reviewCount == 0
        gap.fsrs = FSRS.review(state: gap.fsrs, grade: grade ?? (correct ? .good : .again), now: now)
        gap.lastReviewedAt = now
        gap.nextReviewAt = gap.fsrs?.dueAt ?? now.addingTimeInterval(86_400)
        gap.reviewCount += 1
        gaps[idx] = gap
        masteryDays.insert(dayKey(now))
        if firstAnswer, !(correct && !independentAnswer) {
            // The decision log (`level_belief`, at most one a day): the first check of a new
            // day reports the belief as the last check day left it. Dropped in a Kids build.
            if let before = levelBelief(), let day = before.checkDayKey, day != dayKey(now) {
                telemetry.record(FeedDecisionLog.levelBelief(before, probesAsked: before.checksAnswered(on: day), now: now),
                                 language: activeLanguageCode, now: now)
            }
            levelBeliefs.noteLevelCheck(language: activeLanguageCode, level: latchedLevel, dayKey: dayKey(now),
                                        now: now, defaults: persistence)
            noteColdLevelEvidence(gap, correct: correct, format: format ?? .probe, now: now)
        }
        // A level-check record has done its work once the belief holds its fact: older
        // ones (answered, or made for a lesson that was never finished) are dropped.
        let stale = now.addingTimeInterval(-Tuning.levelCheckRecordDays * 86_400)
        gaps.removeAll { LevelCheck.isCheckGapId($0.id) && ($0.lastReviewedAt ?? $0.createdAt) < stale }
        save()
    }

    /// The level belief for the active target, if cold answers have begun one (diagnostics, tests).
    func levelBelief() -> LevelBelief? {
        levelBeliefs.belief(for: activeLanguageCode, defaults: persistence)
    }

    /// The lesson's evidence entry point: derives the FSRS grade from HOW the item
    /// was answered (`Tuning.gradeMapping`) and the concept weight from the format
    /// (`Tuning.formatEvidenceWeight`), then records the review. `conceptWeight`
    /// multiplies on top (the capstone passes `Tuning.capstoneWeight`); `isCheckIn`
    /// is the selected item's role (`.checkIn`), nil to derive it from the concept.
    func recordAnswer(gapId: String, correct: Bool, format: AnswerFormat, firstTry: Bool,
                      conceptWeight: Double = 1, isCheckIn: Bool? = nil, now: Date = Date()) {
        let grade = Tuning.gradeMapping(format: format, correct: correct, firstTry: firstTry)
        let weight = Tuning.formatEvidenceWeight(format) * conceptWeight
        recordReview(gapId: gapId, correct: correct, grade: grade, conceptWeight: weight,
                     isCheckIn: Self.checkInRole(isCheckIn, format: format), format: format, now: now,
                     independentAnswer: firstTry)
    }

    /// The check-in role an answer in this format is allowed to carry. A format that
    /// is not check-in evidence (`Tuning.isCheckInFormat` — Speak and Converse) is
    /// pinned to `false` rather than left to the concept's state: otherwise a slip
    /// while talking about a MASTERED concept books a failed check-in, doubles its
    /// weight, shortens the concept's check-in interval and enters the retention
    /// governor's window, so free conversation alone can stop new material
    /// (talkmedia-6-2). Every other format keeps what the caller asked for — nil
    /// still means "derive it from the concept".
    nonisolated static func checkInRole(_ requested: Bool?, format: AnswerFormat) -> Bool? {
        Tuning.isCheckInFormat(format) ? requested : false
    }

    // MARK: - Evidence from speaking and conversation (E13 / E10)

    /// Speaking feedback named a concept: count it as concept evidence at the
    /// speaking format's weight. No gap is involved, so no schedule moves.
    ///
    /// A strength is the model's opinion of free speech (or of a transcription of
    /// it), not an answer the app graded: four "Solid" rounds made a concept
    /// VERIFIED mastered — out of the selector, counted in coverage and Foundation
    /// progress — with none of its items ever answered, while a Speak slip is not
    /// even trusted to fail a check-in (`Tuning.isCheckInFormat`). It still moves
    /// the estimate, but as untested evidence that cannot pay for
    /// `Tuning.minObservations`, so certifying it takes graded answers
    /// (talkmedia-11-3, the engine-9-3 rule). A slip stays tested evidence: a miss
    /// can only pull mastery down.
    func recordSpeakingEvidence(conceptId: String?, correct: Bool, now: Date = Date()) {
        guard let conceptId, concept(conceptId) != nil else { return }
        recordConceptAnswer(conceptId: conceptId, correct: correct,
                            weight: Tuning.formatEvidenceWeight(.speaking), untested: correct, now: now)
        save()
    }

    /// A tutor correction in Converse: the corrected French becomes a gap (through
    /// the capture factory, deduped on the headword) and the slip is recorded as a
    /// `.again` on it at the converse format's weight. Returns the gap the evidence
    /// landed on, or nil when there was nothing to correct — including when the
    /// correction is longer than a card and nothing card-sized survives it
    /// (talkmedia-4-1); the concept still hears about the slip in that case.
    @discardableResult
    func recordConverseCorrection(originalFrench: String, correctedFrench: String, explanation: String,
                                  conceptId: String?, englishTranslation: String? = nil,
                                  now: Date = Date()) -> GapItem? {
        switch applyConverseCorrection(originalFrench: originalFrench, correctedFrench: correctedFrench,
                                       explanation: explanation, conceptId: conceptId,
                                       englishTranslation: englishTranslation, now: now) {
        case .saved(let gap), .duplicate(let gap): return gap
        case .rejected: return nil
        }
    }

    /// The same correction, reported as a capture outcome: `.saved` when the
    /// corrected phrase became a NEW card, `.duplicate` when it landed on one the
    /// deck already held, `.rejected` when nothing card-sized survived. The recap
    /// cannot work this out for itself — it only sees the full corrected line,
    /// while the store shortens a long correction to the part that changed and
    /// dedupes on THAT — so it asks here instead of guessing (talkmedia-7-2).
    private func applyConverseCorrection(originalFrench: String, correctedFrench: String, explanation: String,
                                         conceptId: String?, englishTranslation: String?,
                                         now: Date) -> CaptureOutcome {
        let corrected = correctedFrench.trimmingCharacters(in: .whitespacesAndNewlines)
        let original = originalFrench.trimmingCharacters(in: .whitespacesAndNewlines)
        // Punctuation and apostrophe style are not a correction; an accent is
        // (talkmedia-10-3) — the same rule as the recap and Speak.
        guard !corrected.isEmpty, !PhraseKey.same(corrected, original) else { return .rejected }
        // A card holds a word or a short phrase, so a rewritten paragraph is cut
        // down to the part the tutor changed. A shortened card cannot keep the
        // tutor's English — that described the whole line — so it waits for a lookup.
        let card = CorrectionCard.from(original: original, corrected: corrected, limit: 1)
        guard let headword = card.phrases.first else {
            // Nothing savable, but the learner still got it wrong: keep the evidence.
            if let conceptId, concept(conceptId) != nil {
                recordConceptAnswer(conceptId: conceptId, correct: false,
                                    weight: Tuning.formatEvidenceWeight(.converse), now: now)
                save()
            }
            return .rejected
        }
        let english = card.shortened ? nil : englishTranslation

        let gapId: String
        let wasAlreadyInTheDeck: Bool
        if let existing = existingTalkGap(forPhrase: headword) {   // talkmedia-11-5
            gapId = existing.id
            wasAlreadyInTheDeck = true
        } else {
            wasAlreadyInTheDeck = false
            let linked = concept(conceptId)
            var gap = makeCapturedGap(
                frenchWord: headword,
                englishTranslation: english ?? "",
                explanation: explanation,
                exampleSentence: card.shortened ? corrected : headword,
                exampleTranslation: english ?? "",
                sourceType: .speech,
                category: linked?.category ?? .phrasing,
                cefrLevel: linked?.cefrLevel,
                originalContext: OriginalContext(sentence: original, translation: nil, sourceTab: "converse",
                                                 capturedAt: now, reExposureCount: 0,
                                                 isLearnerAuthored: true),
                conceptId: linked?.id,
                now: now
            )
            gap.needsTranslation = english == nil
            guard captureGap(gap) else { return .rejected }
            gapId = gap.id
        }
        recordAnswer(gapId: gapId, correct: false, format: .converse, firstTry: true, now: now)
        guard let landed = gaps.first(where: { $0.id == gapId }) else { return .rejected }
        return wasAlreadyInTheDeck ? .duplicate(landed) : .saved(landed)
    }

    /// Record a confusion miss between two gaps (places pressure on the concept).
    func recordConfusion(gapId: String, partnerGapId: String) {
        guard let idx = gaps.firstIndex(where: { $0.id == gapId }) else { return }
        var links = gaps[idx].confusionLinks
        if let lidx = links.firstIndex(where: { $0.partnerGapId == partnerGapId }) {
            links[lidx].wrongPicks += 1
            links[lidx].lastConfusedAt = Date()
            links[lidx].strength = min(1, links[lidx].strength + 0.2)
        } else {
            links.append(ConfusionLink(partnerGapId: partnerGapId, wrongPicks: 1, lastConfusedAt: Date(), strength: 0.4))
        }
        gaps[idx].confusionLinks = links
        save()
    }

    func recordError(gap: GapItem, userAnswer: String, correctAnswer: String, now: Date = Date()) {
        let record = ErrorRecord(
            id: UUID().uuidString,
            gapId: gap.id,
            category: gap.category,
            frenchWord: gap.frenchWord,
            userAnswer: userAnswer,
            correctAnswer: correctAnswer,
            conceptLabel: concept(gap.conceptId)?.name ?? gap.conceptLabelForError,
            occurredAt: now,
            conceptId: gap.conceptId
        )
        errors.insert(record, at: 0)
        if errors.count > Tuning.errorHistoryCap {
            errors.removeLast(errors.count - Tuning.errorHistoryCap)
        }
        save()
    }

    // MARK: - XP and personal bests (real, persisted)

    /// Add experience points (never negative). The lesson awards
    /// `Tuning.xpPerCorrect` per correct answer; completion XP is awarded by
    /// `completeLesson`.
    func awardXP(_ amount: Int) {
        guard amount > 0 else { return }
        xp += amount
        save()
    }

    /// Record a finished lesson's result against the best for its kind. Returns
    /// true when it is a new best (accuracy first, then streak).
    @discardableResult
    func recordLessonBest(kind: LessonBestKind, accuracy: Double, streak: Int, now: Date = Date()) -> Bool {
        let clamped = min(1, max(0, accuracy))
        let key = kind.rawValue
        if let existing = personalBests[key],
           existing.accuracy > clamped || (existing.accuracy == clamped && existing.streak >= streak) {
            return false
        }
        personalBests[key] = LessonBest(accuracy: clamped, streak: streak, achievedAt: now)
        save()
        return true
    }

    func personalBest(for kind: LessonBestKind) -> LessonBest? {
        personalBests[kind.rawValue]
    }

    // MARK: - Capture (learner-created gaps)

    /// Build a learner-captured gap the way the Foundation loader builds seeded ones:
    /// fresh id and timestamps, an initial FSRS state due now, and an IRT difficulty
    /// derived from the level (defaulting to the learner's own level) via `Tuning`.
    /// Every capture site (reading, listening, converse, speak) goes through here
    /// and then `captureGap(_:)` so gaps never start without a schedule.
    func makeCapturedGap(
        frenchWord: String,
        englishTranslation: String,
        explanation: String = "",
        exampleSentence: String = "",
        exampleTranslation: String = "",
        pronunciation: String? = nil,
        sourceType: SourceType,
        category: GapCategory = .vocabulary,
        cefrLevel: CEFRLevel? = nil,
        difficulty: GapDifficulty = .okay,
        partOfSpeech: String? = nil,
        gender: String? = nil,
        article: String? = nil,
        baseForm: String? = nil,
        register: String? = nil,
        relatedWords: [String]? = nil,
        originalContext: OriginalContext? = nil,
        conceptId: String? = nil,
        now: Date = Date()
    ) -> GapItem {
        let level = cefrLevel ?? learnerLevel
        let bump: Double
        switch difficulty {
        case .hard: bump = Tuning.irtHardBump
        case .easy: bump = Tuning.irtEasyBump
        case .okay: bump = 0
        }
        var gap = GapItem(
            id: UUID().uuidString,
            frenchWord: frenchWord.trimmingCharacters(in: .whitespacesAndNewlines),
            englishTranslation: englishTranslation,
            explanation: explanation,
            exampleSentence: exampleSentence,
            exampleTranslation: exampleTranslation,
            pronunciation: pronunciation,
            sourceType: sourceType,
            category: category,
            difficulty: difficulty,
            reviewCount: 0,
            consecutiveCorrect: 0,
            lastReviewedAt: nil,
            nextReviewAt: now,
            masteredAt: nil,
            createdAt: now,
            cefrLevel: level,
            easeFactor: 2.5,
            currentInterval: 0,
            irtDifficulty: Tuning.irtDifficulty(for: level) + bump,
            fsrs: nil,
            originalContext: originalContext,
            confusionLinks: [],
            partOfSpeech: partOfSpeech,
            gender: gender,
            article: article,
            baseForm: baseForm,
            register: register,
            relatedWords: relatedWords,
            conceptId: conceptId
        )
        gap.fsrs = FSRS.makeUnseenState(now: now)
        return gap
    }

    /// Normalised headword used for capture de-duplication: case-folded, with the
    /// typographic apostrophe mapped to the straight one and runs of whitespace
    /// collapsed, so "l’eau" tapped in a live headline is the same card as the
    /// deck's "l'eau". Diacritics are deliberately KEPT — "ou" and "où" are
    /// different words and must stay different cards.
    nonisolated static func captureKey(_ word: String) -> String {
        let normalised = word
            .replacingOccurrences(of: "\u{2019}", with: "'")
            .replacingOccurrences(of: "\u{2018}", with: "'")
            .replacingOccurrences(of: "\u{02bc}", with: "'")
            .lowercased()
        return normalised.split(whereSeparator: { $0.isWhitespace }).joined(separator: " ")
    }

    /// The (non-probe) gap with the same headword, if one is already saved.
    func existingGap(forWord word: String) -> GapItem? {
        let key = Self.captureKey(word)
        return gaps.first { !$0.isProbe && Self.captureKey($0.frenchWord) == key }
    }

    /// True when a (non-probe) gap with the same headword already exists.
    func hasGap(forWord word: String) -> Bool {
        existingGap(forWord: word) != nil
    }

    /// The card a phrase from a talk surface (Speak, Converse) already has. The
    /// talk surfaces treat punctuation as no change (`PhraseKey`, talkmedia-10-3),
    /// but `captureKey` keeps it, so "Je suis allé au cinéma." from Speak and "je
    /// suis allé au cinéma" from Converse became two cards with two schedules, and
    /// the second slip's lapse landed on a fresh card instead of the one holding
    /// the learner's history (talkmedia-11-5). The exact headword wins; otherwise
    /// the first card whose headword is the same phrase.
    func existingTalkGap(forPhrase phrase: String) -> GapItem? {
        if let exact = existingGap(forWord: phrase) { return exact }
        let key = PhraseKey.normalized(phrase)
        guard !key.isEmpty else { return nil }
        return gaps.first { !$0.isProbe && PhraseKey.normalized($0.frenchWord) == key }
    }

    /// Every (non-probe) headword the deck holds, under the same key `capture`
    /// de-duplicates on. A surface that asks "is this already saved?" about many
    /// words at once — the reader marks every word it draws — reads this once and
    /// then tests each word with `AppStore.captureKey`, instead of scanning the
    /// whole deck per word (read-6-3).
    func savedHeadwordKeys() -> Set<String> {
        var keys = Set<String>(minimumCapacity: gaps.count)
        for gap in gaps where !gap.isProbe { keys.insert(Self.captureKey(gap.frenchWord)) }
        return keys
    }

    /// The same index, but carrying each headword's MEANING — for a surface that
    /// must ask more than "is it saved?" about many words at once. The conjugation
    /// tables ask whether the saved card covers the tense on screen (read-4-2), one
    /// question per row and per distinct form; asking it through `existingGap`
    /// re-scanned the whole deck about a hundred times per render (read-9-4).
    /// First match wins, exactly as `existingGap(forWord:)` returns the first.
    func savedHeadwordMeanings() -> [String: String] {
        var meanings = [String: String](minimumCapacity: gaps.count)
        for gap in gaps where !gap.isProbe {
            let key = Self.captureKey(gap.frenchWord)
            if meanings[key] == nil { meanings[key] = gap.englishTranslation }
        }
        return meanings
    }

    /// Store a captured gap unless the same headword is already saved (case-
    /// insensitive). Returns false when it was a duplicate and nothing changed.
    @discardableResult
    func captureGap(_ gap: GapItem) -> Bool {
        guard !hasGap(forWord: gap.frenchWord) else { return false }
        addGap(gap)
        return true
    }

    // MARK: - Daily plan of record (D14)

    /// Today's plan, computed at most once per calendar day. `compute` runs only when
    /// no plan is cached for today (first open, or day rollover); `refreshPlan()`
    /// forces a recompute on the next call.
    func planForToday(now: Date = Date(), compute: () -> DailyPlan) -> DailyPlan {
        let today = dayKey(now)
        if let plan = dailyPlanOfRecord, dailyPlanDayKey == today { return plan }
        let plan = compute()
        dailyPlanOfRecord = plan
        dailyPlanDayKey = today
        // A cache, not learner data: persist locally, do not bump the sync clock.
        save(pushToCloud: false)
        return plan
    }

    /// Drop the cached plan so the next `planForToday` recomputes it.
    func refreshPlan() {
        dailyPlanOfRecord = nil
        dailyPlanDayKey = nil
        save(pushToCloud: false)
    }

    /// Recompute today's plan right now and make it the plan of record.
    @discardableResult
    func refreshPlan(now: Date = Date(), compute: () -> DailyPlan) -> DailyPlan {
        refreshPlan()
        return planForToday(now: now, compute: compute)
    }

    /// IRT 1-PL success probability used to size the lesson's difficulty.
    func successProbability(theta: Double, b: Double) -> Double {
        1.0 / (1.0 + exp(-(theta - b)))
    }

    /// Number of multiple-choice options to present, flexed off ability: the
    /// minimum, plus one for every threshold the ability has reached (store-10-4).
    var optionCount: Int {
        Tuning.mcOptionCountMin + Tuning.mcOptionCountThresholds.filter { abilityTheta >= $0 }.count
    }

    // MARK: - Persistence

    private static func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }

    private nonisolated static func makeEncoder() -> JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }

    /// Keep an unreadable blob next to its key so nothing is lost; the first
    /// preserved copy is never overwritten by a later one.
    private func preserveCorrupt(_ data: Data, key: String, in defaults: UserDefaults) {
        let corruptKey = key + corruptSuffix
        if defaults.data(forKey: corruptKey) == nil {
            defaults.set(data, forKey: corruptKey)
        }
    }

    /// Decode a persisted array element-by-element: a bad element is dropped, the
    /// rest survive. The blob is `.corrupt` only when it is unreadable as a whole
    /// (or every element failed, which is the same loss).
    private func decodeArray<T: Decodable>(_ type: T.Type, key: String,
                                           defaults: UserDefaults, decoder: JSONDecoder) -> BlobResult<[T]> {
        guard let data = defaults.data(forKey: key) else { return .absent }
        guard let wrapped = try? decoder.decode([FailableDecodable<T>].self, from: data) else {
            preserveCorrupt(data, key: key, in: defaults)
            return .corrupt
        }
        let values = wrapped.compactMap { $0.value }
        if !wrapped.isEmpty && values.isEmpty {
            preserveCorrupt(data, key: key, in: defaults)
            return .corrupt
        }
        return .decoded(values)
    }

    private func decodeValue<T: Decodable>(_ type: T.Type, key: String,
                                           defaults: UserDefaults, decoder: JSONDecoder) -> BlobResult<T> {
        guard let data = defaults.data(forKey: key) else { return .absent }
        guard let value = try? decoder.decode(T.self, from: data) else {
            preserveCorrupt(data, key: key, in: defaults)
            return .corrupt
        }
        return .decoded(value)
    }

    /// Read persisted state. A fresh install (no keys) is an honest empty state:
    /// no gaps, no errors, no streak — never sample data. Presence of a key is
    /// authoritative, so a legitimately empty list stays empty. Unreadable blobs set
    /// `loadError` and are preserved; nothing is written until it is acknowledged.
    private func load() {
        guard let defaults = persistence else {
            // In-memory: the seed taxonomy and nothing else, so fixtures are explicit.
            concepts = curriculumSeedConcepts()
            abilityTheta = Tuning.defaultAbilityTheta
            return
        }
        let decoder = Self.makeDecoder()
        var firstError: StoreLoadError? = nil
        var notices: [StoreLoadError] = []
        /// Blocking errors stop the app; low-stakes ones only raise a notice.
        func fail(_ error: StoreLoadError) {
            if error.isBlocking {
                if firstError == nil { firstError = error }
            } else if !notices.contains(error) {
                notices.append(error)
            }
        }

        // Task #36: which language the live keys hold, before anything reads the active language.
        loadLearnerLanguages(from: defaults, decoder: decoder)
        if let data = defaults.data(forKey: libraryReviewSetsKey),
           let sets = try? decoder.decode(LanguageKeyed<[LibraryReviewSet]>.self, from: data) {
            libraryReviewSetsByLanguage = sets
        }
        switch decodeArray(GapItem.self, key: gapsKey, defaults: defaults, decoder: decoder) {
        case .absent: gaps = []
        case .decoded(let items):
            // Content corrections reach gaps already seeded from the bundled
            // curriculum (engine-10-6). Only against the real content file: the
            // inline fallback must never overwrite what the learner was seeded with.
            // Seeded cards also follow a re-levelled concept to its new band.
            gaps = packSeededGaps(items) ?? FoundationContentLoader.relevelledSeeded(refreshedSeededGaps(items))
        case .corrupt: gaps = []; fail(.corruptGaps)
        }

        switch loadConcepts(from: defaults, decoder: decoder) {
        case .absent: concepts = curriculumSeedConcepts()
        case .decoded(let items): concepts = items
        case .corrupt: concepts = curriculumSeedConcepts(); fail(.corruptConcepts)
        }
        syncConceptsWithTaxonomy()
        sessionIndex = defaults.integer(forKey: sessionKey)

        switch decodeArray(ErrorRecord.self, key: errorsKey, defaults: defaults, decoder: decoder) {
        case .absent: errors = []
        case .decoded(let items): errors = items
        case .corrupt: errors = []; fail(.corruptErrors)
        }
        if errors.count > Tuning.errorHistoryCap {
            errors.removeLast(errors.count - Tuning.errorHistoryCap)
        }

        abilityTheta = defaults.object(forKey: thetaKey) as? Double ?? Tuning.defaultAbilityTheta
        // The band reported last session, re-latched against the stored θ, so a
        // relaunch never re-reads a θ near an edge with no memory (engine-10-2).
        let storedLevel = defaults.string(forKey: latchedLevelKey).flatMap { CEFRLevel(rawValue: $0) }
        latchedLevel = ConceptSelector.level(forTheta: abilityTheta, previous: storedLevel)
        masteryDays = Set((defaults.array(forKey: masteryKey) as? [String]) ?? [])
        hasCompletedAssessment = defaults.bool(forKey: assessmentKey)
        if let raw = defaults.string(forKey: levelKey), let level = CEFRLevel(rawValue: raw) {
            assessedLevel = level
        }

        switch decodeValue(UserPreferences.self, key: preferencesKey, defaults: defaults, decoder: decoder) {
        case .absent: preferences = nil
        case .decoded(let prefs): preferences = prefs
        case .corrupt: preferences = nil; fail(.corruptPreferences)
        }

        switch decodeValue([String: Int].self, key: activityProgressKey, defaults: defaults, decoder: decoder) {
        case .absent: activityProgress = [:]
        case .decoded(let progress): activityProgress = progress
        case .corrupt: activityProgress = [:]; fail(.corruptActivityProgress)
        }
        // Low-stakes counters: an unreadable blob just starts over (totals are re-derived).
        lifetimeMinutes = (try? decodeDict(lifetimeMinutesKey, defaults, decoder)) ?? [:]
        lessonMinutes = (try? decodeDict(lessonMinutesKey, defaults, decoder)) ?? [:]
        lessonsCompletedByDay = (try? decodeDict(lessonsCompletedKey, defaults, decoder)) ?? [:]
        totalLessonMinutes = defaults.integer(forKey: totalLessonMinutesKey)
        xp = defaults.integer(forKey: xpKey)
        if let data = defaults.data(forKey: personalBestsKey),
           let bests = try? decoder.decode([String: LessonBest].self, from: data) {
            personalBests = bests
        }
        if let data = defaults.data(forKey: dailyPlanKey),
           let stored = try? decoder.decode(DailyPlan.self, from: data) {
            dailyPlanOfRecord = stored
            dailyPlanDayKey = defaults.string(forKey: dailyPlanDayKey_)
        }

        gapsSinceLastLesson = defaults.integer(forKey: gapsSinceLessonKey)
        lessonsSinceCapstone = defaults.integer(forKey: lessonsSinceCapstoneKey)
        if let ts = defaults.object(forKey: localUpdatedAtKey) as? Double {
            localUpdatedAt = Date(timeIntervalSince1970: ts)
        }
        // Pass 3 bookkeeping (low stakes: an unreadable blob just starts over).
        checkInHistory = Array(((defaults.array(forKey: checkInHistoryKey) as? [Bool]) ?? []).suffix(Tuning.governorWindow))
        unlockedModalities = Set((defaults.array(forKey: unlockedModalitiesKey) as? [String]) ?? [])
        if let data = defaults.data(forKey: metricsLogKey),
           let log = try? decoder.decode(MetricsLog.self, from: data) {
            metricsLog = log
        }
        if let ts = defaults.object(forKey: journeyStartedAtKey) as? Double {
            journeyStartedAt = Date(timeIntervalSince1970: ts)
        }
        lastSignedInUserId = defaults.string(forKey: lastSignedInUserKey)
        // For You feed (low stakes: an unreadable blob just starts over; every field decodes optionally).
        // FE-21: keyed by target language (v2); a v1 single-language save migrates.
        var keyedFeedTastes = LanguageKeyed<FeedTaste>()
        if let data = defaults.data(forKey: feedTastesByLanguageKey),
           let keyed = try? decoder.decode(LanguageKeyed<FeedTaste>.self, from: data) {
            keyedFeedTastes = keyed
        } else if let data = defaults.data(forKey: feedTasteKey),
                  let taste = try? decoder.decode(FeedTaste.self, from: data) {
            keyedFeedTastes = .migrating(legacy: taste, to: TargetLanguageConfig.legacySaveLanguageCode)
        }
        if let data = defaults.data(forKey: savedFeedItemsKey),
           let saved = try? decoder.decode([SavedFeedItem].self, from: data) {
            savedFeedItems = saved
        }
        // Pass 2 rules (low stakes, decoded optionally: an old save has none of them).
        if let data = defaults.data(forKey: languagePairKey),
           let pair = try? decoder.decode(LanguagePair.self, from: data) {
            languagePair = pair
            syncLanguagePairTarget()
        }
        if languagePair != nil { syncLanguagePairTarget() }
        // The current language's taste is live; the others wait (FE-21).
        installFeedTastes(keyedFeedTastes)
        if let data = defaults.data(forKey: fullLessonPassesKey),
           let passes = try? decoder.decode([String: Date].self, from: data) {
            fullLessonPasses = passes
        }
        hasAskedForAccount = defaults.bool(forKey: accountAskedKey)

        reconcileLifetimeMinutes()
        pruneHistory()
        loadError = firstError
        loadNotices = notices
        refreshUnlocks()
    }

    private func decodeDict(_ key: String, _ defaults: UserDefaults, _ decoder: JSONDecoder) throws -> [String: Int] {
        guard let data = defaults.data(forKey: key) else { return [:] }
        return try decoder.decode([String: Int].self, from: data)
    }

    /// Bring the stored concepts in line with the taxonomy shipped in this build:
    /// concepts added in an update are appended, and every taxonomy concept's
    /// name, category, level, prerequisites and description are refreshed while its
    /// learner evidence is kept (`ConceptTaxonomy.refreshed`). Appending alone left a
    /// re-levelled concept at its old band on every device that had saved it.
    private func syncConceptsWithTaxonomy() {
        concepts = activePack?.refreshed(concepts) ?? ConceptTaxonomy.refreshed(concepts)
    }

    /// Clear a launch-time load error so writes resume. `discard: true` deletes the
    /// preserved "<key>.corrupt" blobs; `false` keeps them on the device for later
    /// recovery/support while the app proceeds with the state it has now. Either way
    /// the learner has made the call — the store never overwrites silently.
    func acknowledgeLoadError(discard: Bool) {
        guard loadError != nil || !loadNotices.isEmpty else { return }
        if discard { removeCorruptBlobs() }
        loadError = nil
        loadNotices = []
        if isDirty { scheduleWrite() }
    }

    /// Dismiss the non-blocking load notice. The preserved ".corrupt" copies stay
    /// on the device for support; only the message goes away.
    func acknowledgeLoadNotices() {
        loadNotices = []
    }

    private func removeCorruptBlobs() {
        guard let defaults = persistence else { return }
        for key in [gapsKey, conceptsKey, errorsKey, preferencesKey, activityProgressKey] {
            defaults.removeObject(forKey: key + corruptSuffix)
        }
    }

    /// Raw preserved blob for a corrupt key, if any (recovery/support screens).
    func corruptBlob(for error: StoreLoadError) -> Data? {
        guard let defaults = persistence else { return nil }
        let key: String
        switch error {
        case .corruptGaps: key = gapsKey
        case .corruptConcepts: key = conceptsKey
        case .corruptErrors: key = errorsKey
        case .corruptPreferences: key = preferencesKey
        case .corruptActivityProgress: key = activityProgressKey
        }
        return defaults.data(forKey: key + corruptSuffix)
    }

    // MARK: - Cloud snapshot (account sync)

    /// Build a full snapshot of the persisted learner state for cloud backup.
    func makeSnapshot() -> ProgressSnapshot {
        withFirstOpenFields(ProgressSnapshot(   // wave 5: saved clips, passes, taste, packs, the guest record (GuestMigration.swift)
            clientUpdatedAt: localUpdatedAt ?? Date(),
            gaps: gaps,
            concepts: concepts,
            errors: errors,
            abilityTheta: abilityTheta,
            masteryDays: Array(masteryDays),
            hasCompletedAssessment: hasCompletedAssessment,
            assessedLevel: assessedLevel.rawValue,
            sessionIndex: sessionIndex,
            preferences: preferences,
            activityProgress: activityProgress,
            gapsSinceLastLesson: gapsSinceLastLesson,
            lessonsSinceCapstone: lessonsSinceCapstone,
            xp: xp,
            personalBests: personalBests,
            lifetimeMinutes: lifetimeMinutes,
            totalLessonMinutes: totalLessonMinutes,
            lessonMinutes: lessonMinutes,
            lessonsCompletedByDay: lessonsCompletedByDay,
            checkInHistory: checkInHistory,
            unlockedModalities: Array(unlockedModalities).sorted(),
            journeyStartedAt: journeyStartedAt,
            savedScenarios: savedScenariosData,
            latchedLevel: latchedLevel.rawValue,
            vocabulary: vocabularyForAccount,
            learnerProfile: learnerProfiles.forAccount,   // FE-17: profile, asks and Kiri's memory
            activeLanguage: learnerLanguages.active,            // task #36
            learnerLanguages: learnerLanguages.codes,
            languages: languagesForAccount
        ))
    }

    /// `items` with the engine-10-6 content refresh applied: corrections by
    /// content id, unstamped gaps stamped, added items topped up. Only against the
    /// real content file (`seededContentFile`); the inline fallback must never
    /// overwrite what the learner was seeded with.
    private func refreshedSeededGaps(_ items: [GapItem], now: Date = Date()) -> [GapItem] {
        // Task #36: the bundled content is one language's; another language's cards are never refreshed from it.
        guard activeLanguageHasAuthoredContent, let file = seededContentFile else { return items }
        return FoundationContentLoader.refreshSeeded(items, content: FoundationContentLoader.gaps(from: file, now: now),
                                                     now: now)
    }

    /// Learner-saved scenario guides, written by `ScenarioStore` under the shared
    /// key. The store carries them as an opaque blob so they survive a reinstall
    /// and reach a second device without the snapshot depending on the scenario
    /// models (store-1-4).
    private var savedScenariosData: Data? {
        get { persistence?.data(forKey: ScenarioStorage.defaultsKey) }
        set {
            guard let defaults = persistence else { return }
            if let newValue {
                defaults.set(newValue, forKey: ScenarioStorage.defaultsKey)
            } else {
                defaults.removeObject(forKey: ScenarioStorage.defaultsKey)
            }
        }
    }

    /// Persist the learner's saved scenario guides. Goes through the store — not
    /// straight to `UserDefaults` — so the write marks the record dirty, moves the
    /// sync clock and reaches the account; otherwise the device looks clean and the
    /// next reconcile applies the account's older blob over the guide just saved
    /// (store-2-3).
    func setSavedScenarios(_ data: Data?) {
        savedScenariosData = data
        save()
    }

    /// Apply a snapshot pulled from the cloud, replacing local state. Persists
    /// locally without re-pushing to the cloud (this state already lives there).
    /// A known-good cloud snapshot supersedes an unreadable local blob, so any
    /// launch-time load error is acknowledged here (the corrupt copy is kept).
    func apply(snapshot: ProgressSnapshot) {
        invalidateLearnerActivation()
        // store-11-4: the same content refresh as `load()`. A row written by an
        // older build, or by a device that had not saved since its content update,
        // otherwise put the pre-correction headword, example and blank back on
        // this device until the next cold launch (engine-10-6).
        prepareAccountLanguages(for: snapshot)   // task #36: the row's top-level record is its active language's
        gaps = packSeededGaps(snapshot.gaps) ?? FoundationContentLoader.relevelledSeeded(refreshedSeededGaps(snapshot.gaps))
        concepts = snapshot.concepts
        errors = snapshot.errors
        if errors.count > Tuning.errorHistoryCap {
            errors.removeLast(errors.count - Tuning.errorHistoryCap)
        }
        abilityTheta = snapshot.abilityTheta
        // store-11-3: the band travels with θ. Re-latching against THIS device's
        // band reported A2 on a restored phone for a θ the writing phone reported
        // as B1 (engine-10-2). A row from an earlier build takes the bare mapping.
        latchedLevel = ConceptSelector.level(
            forTheta: snapshot.abilityTheta,
            previous: snapshot.latchedLevel.flatMap { CEFRLevel(rawValue: $0) }
        )
        masteryDays = Set(snapshot.masteryDays)
        hasCompletedAssessment = snapshot.hasCompletedAssessment
        if let level = CEFRLevel(rawValue: snapshot.assessedLevel) { assessedLevel = level }
        sessionIndex = snapshot.sessionIndex
        preferences = snapshot.preferences
        activityProgress = snapshot.activityProgress
        gapsSinceLastLesson = snapshot.gapsSinceLastLesson
        lessonsSinceCapstone = snapshot.lessonsSinceCapstone
        // Rows written before XP existed carry nil; keep what the device has.
        if let cloudXP = snapshot.xp { xp = cloudXP }
        // A6: the fields sign-out wipes. Absent on rows from earlier builds → keep
        // the device value (never zero a learner's bests because a row is old).
        if let bests = snapshot.personalBests { personalBests = bests }
        if let minutes = snapshot.lifetimeMinutes { lifetimeMinutes = minutes }
        if let total = snapshot.totalLessonMinutes { totalLessonMinutes = total }
        if let minutes = snapshot.lessonMinutes { lessonMinutes = minutes }
        if let completed = snapshot.lessonsCompletedByDay { lessonsCompletedByDay = completed }
        if let history = snapshot.checkInHistory { checkInHistory = Array(history.suffix(Tuning.governorWindow)) }
        if let unlocked = snapshot.unlockedModalities { unlockedModalities = Set(unlocked) }
        if let started = snapshot.journeyStartedAt { journeyStartedAt = started }
        if let scenarios = snapshot.savedScenarios { savedScenariosData = scenarios }
        // Wave 2: the account's vocabulary merges in per lemma (absent on old rows → keep).
        if let vocabulary = snapshot.vocabulary { mergeAccountVocabulary(vocabulary) }
        if let book = snapshot.learnerProfile { learnerProfiles.mergeAccount(book) }   // FE-17
        finishAccountLanguages(from: snapshot)   // task #36: the other languages' records and the list
        applyFirstOpenFields(snapshot)   // wave 5: saved clips, passes, taste, packs (GuestMigration.swift)
        // A row written before a taxonomy change carries the old levels: the
        // taxonomy wins for every id it defines, the learner's evidence is the row's.
        syncConceptsWithTaxonomy()
        reconcileLifetimeMinutes()
        pruneHistory()
        // The plan of record is device-local; a new snapshot invalidates it.
        dailyPlanOfRecord = nil
        dailyPlanDayKey = nil
        localUpdatedAt = snapshot.clientUpdatedAt
        refreshUnlocks()
        acknowledgeLoadError(discard: false)
        save(pushToCloud: false)
        flush()
    }

    /// Put EVERY field back to the honest empty state of a fresh install.
    ///
    /// `discardCorruptBlobs` says whether the preserved "<key>.corrupt" copies go
    /// too. They belong to the device rather than to an account, they are never
    /// read back into the app, and they are the last remaining trace of a record
    /// that could not be decoded — so a sign-out KEEPS them (store-9-1); only a
    /// deliberate wipe (`resetProgress`) or another learner taking over the device
    /// removes them.
    private func resetAllState(discardCorruptBlobs: Bool) {
        if persistence === UserDefaults.standard { TranslationCache.shared.clear() }
        if let libraryMediaReturns, let context = libraryMediaReturnContext {
            try? libraryMediaReturns.removePersonalRequests(learnerID: context.learnerID)
        }
        continuousPlacement.discard(learner: speakEvidenceLearner)
        reviewedScriptSurfaces = []
        managedReviewedScriptRoutes = [:]
        reviewedScriptLoads = [:]
        invalidateLearnerActivation()
        speakPackInventory = nil   // learning loop: the reviewed edition is re-installed for the next record
        saveTask?.cancel()
        saveTask = nil
        // A background encode of the OLD record must never land after the wipe.
        cancelPendingBlobWrite()
        pendingCloudPush = false
        gaps = []
        concepts = curriculumSeedConcepts()
        errors = []
        abilityTheta = Tuning.defaultAbilityTheta
        levelBeliefs.reset(defaults: persistence)
        // A fresh record has no band history: the bare mapping, never one latched
        // from the previous learner's θ (store-11-3, engine-10-2).
        latchedLevel = ConceptSelector.level(forTheta: abilityTheta)
        masteryDays = []
        hasCompletedAssessment = false
        assessedLevel = .A1
        sessionIndex = 0
        preferences = nil
        activityProgress = [:]
        lifetimeMinutes = [:]
        activityCreditCarrySeconds = [:]
        lessonMinutes = [:]
        totalLessonMinutes = 0
        lessonsCompletedByDay = [:]
        gapsSinceLastLesson = 0
        lessonsSinceCapstone = 0
        xp = 0
        personalBests = [:]
        dailyPlanOfRecord = nil
        dailyPlanDayKey = nil
        selectionLog = SelectionLog()
        checkInHistory = []
        unlockedModalities = []
        metricsLog = MetricsLog()
        journeyStartedAt = nil
        feedTaste = FeedTaste()
        otherLanguageFeedTastes = LanguageKeyed()
        clearDeclaredFeedInterestsForOutgoingRecord()
        resetVocabularyModels()   // FE-6: a learner's words go with their record
        resetSpeakEvidenceLedgers()   // wave 2 speaking: the speaking ledger goes with the record
        resetFollows()   // FE-22: the follow list goes with the record (the account keeps its copy)
        resetNewsPreferences()   // FE-14: the news mix and what it learned go with the record
        resetLearnerProfiles()   // FE-17: the profile and Kiri's memory go with the record (the account keeps its copy)
        resetLearnerLanguages()   // task #36: the other languages' records go with the record
        entitlements.reset()   // discard this account's cached row and any pending refresh
        resetFirstOpenRecord()   // wave 5: a new guest record (its id, the account ask)
        libraryReviewSetsByLanguage = LanguageKeyed()
        libraryReviewRecordID = UUID()
        persistence?.removeObject(forKey: libraryReviewSetsKey)
        maySaveContextualSelection = nil
        libraryMediaReturnPolicy = nil
        savedFeedItems = []
        // `languagePair` stays: it is the device's choice, not the learner's record.
        fullLessonPasses = [:]
        hasAskedForAccount = false
        needsAccount = false
        pendingLevelUp = nil
        localUpdatedAt = nil
        isLessonInProgress = false
        // Saved scenario guides live outside the store's own blobs but are just as
        // personal (they include the learner's free-text queries), so they go too
        // (store-1-4).
        persistence?.removeObject(forKey: ScenarioStorage.defaultsKey)
        persistence?.removeObject(forKey: FeedCache.defaultsKey)
        if discardCorruptBlobs { removeCorruptBlobs() }
        loadError = nil
        loadNotices = []
    }

    /// Reset to a clean signed-out state so the next account starts fresh and no
    /// data bleeds between users on a shared device. Writes immediately and never
    /// pushes (the account that owned this state is gone). Only ever called for a
    /// sign-out the learner asked for — see `beginSession(userId:)` for the
    /// involuntary case.
    func clearForSignOut() {
        // The unreadable copies stay: they are the only remaining trace of a record
        // the app could not decode, they cost a few kilobytes, and a learner signing
        // out from the recovery screen (offline, unable to restore) must not lose
        // them (store-9-1).
        resetAllState(discardCorruptBlobs: false)
        telemetry.accountChanged()   // FE-2: queued events belong to the account that left
        lastSignedInUserId = nil
        persistence?.removeObject(forKey: lastSignedInUserKey)
        save(pushToCloud: false)
        flush()
    }

    /// A session was established for `userId`. The device record is wiped ONLY when
    /// it belongs to a different learner; the same learner signing back in (after an
    /// expired token, say) keeps everything that had not been uploaded yet, and a
    /// first-ever sign-in keeps the pre-login record so it can be migrated up.
    /// The wipe itself never asks: the coordinator must not call this for a
    /// different account while the record is not fully backed up until the learner
    /// has confirmed (`CloudSync.switchingAccountWouldDiscardUnsyncedProgress`,
    /// store-10-2).
    /// Returns true when another learner's record was cleared.
    @discardableResult
    func beginSession(userId: String) -> Bool {
        noteGuestRecordSigningIn(userId: userId)   // wave 5: a guest's record owes the account a merge
        defer {
            lastSignedInUserId = userId
            persistence?.set(userId, forKey: lastSignedInUserKey)
            needsAccount = false        // pass 2: the account the guest was asked for now exists
        }
        guard let previous = lastSignedInUserId else {
            invalidateLearnerActivation()
            return false
        }
        guard previous != userId else { return false }
        // A different learner is taking over the device: nothing of the previous
        // one may linger, the preserved unreadable copies included.
        resetAllState(discardCorruptBlobs: true)
        telemetry.accountChanged()   // FE-2: never credit the previous learner's events to this one
        save(pushToCloud: false)
        flush()
        return true
    }

    // MARK: - Lesson lifecycle

    /// A lesson opened. While this holds, a foreground cloud reconcile is deferred
    /// so the lesson's evidence can never be replaced underneath it (store-1-3).
    func beginLesson() {
        isLessonInProgress = true
    }

    /// The lesson cover closed (finished, quit or dismissed). Idempotent.
    func endLesson() {
        isLessonInProgress = false
    }

    /// Home reports whether it has a presentation of its own on screen. Idempotent.
    func setHomePresenting(_ presenting: Bool) {
        if isHomePresenting != presenting { isHomePresenting = presenting }
    }

    // MARK: - Placement assessment

    /// Map a CEFR level to a starting IRT ability estimate. The table lives in
    /// Tuning with every other learning parameter (store-10-4).
    private func theta(for level: CEFRLevel) -> Double {
        Tuning.placementTheta(for: level)
    }

    /// Mark a concept as known from placement (Pass 3 F5 / B9): the learner
    /// answered every one of its `Tuning.placementProbesPerConcept` items. The seed
    /// BLENDS with whatever evidence the concept has: alpha gains
    /// `Tuning.placementSeedAlpha` (capped at `Tuning.placementSeedAlphaCap`), beta
    /// is never lowered, and the raw observation count grows by the alpha actually
    /// gained — a retake at the cap adds no observations. A fresh concept reads as
    /// mastered (5 / 1, four observations), PROVISIONALLY: its first check-in is
    /// scheduled `Tuning.seedVerificationDays` out. Mastery that was already held
    /// (earned through practice, or an earlier seed on its ladder) is left as it is —
    /// a retake never demotes verified mastery to a provisional one.
    private func seedMastered(_ conceptId: String, now: Date) {
        guard let idx = concepts.firstIndex(where: { $0.id == conceptId }) else { return }
        var concept = concepts[idx]
        let wasMastered = concept.state == .mastered
        let gain = min(Tuning.placementSeedAlpha, max(0, Tuning.placementSeedAlphaCap - concept.alpha))
        concept.alpha += gain
        concept.observationCount += gain
        concept.lastTestedAt = now
        if !wasMastered && concept.state == .mastered {
            concept.isProvisional = true
            concept.provisionalPasses = 0
            concept.checkInIntervalDays = nil
            concept.nextCheckInAt = now.addingTimeInterval(Tuning.seedVerificationDays * 86_400)
            concept.stallAttempts = 0
        }
        concepts[idx] = concept
    }

    /// Give a base concept the placement only INFERRED (at or below a cleared band,
    /// but not fully probed) a `.learning` head start (B9): alpha and the raw
    /// observation count gain `Tuning.placementInferredAlpha`. The gain is recorded
    /// as INFERRED (`Concept.inferredObservations`) so it can never pay for the
    /// `Tuning.minObservations` floor: it used to supply half of it, and a concept
    /// the placement never actually asked about became verified mastery — and
    /// coverage toward the reading unlock — after two correct answers, while a
    /// concept it probed three times clean was provisional and had to survive
    /// `Tuning.seedVerificationPasses` check-ins days apart (engine-9-3). The head
    /// start is still real: the concept reads `.learning` rather than untouched, and
    /// the alpha it carries makes mastery arrive sooner once answers do.
    /// Only a never-observed concept takes it — real evidence already speaks
    /// for itself, and a retake must not stack inferences into mastery.
    private func seedInferred(_ conceptId: String, now: Date) {
        guard let idx = concepts.firstIndex(where: { $0.id == conceptId }),
              concepts[idx].state == .neverObserved else { return }
        var concept = concepts[idx]
        concept.alpha += Tuning.placementInferredAlpha
        concept.observationCount += Tuning.placementInferredAlpha
        concept.inferredObservations += Tuning.placementInferredAlpha
        concept.lastTestedAt = now
        concepts[idx] = concept
    }

    /// Apply adaptive placement results: seed (provisional) mastery on demonstrated
    /// concepts, route the learner, and lay down the right starting gaps. A
    /// knower lands on their shaky spots; a beginner gets the Foundation slice.
    /// Seeded concepts keep their Foundation gaps too: they are the items the
    /// verification check-ins ride on, and what gets taught if a seed fails.
    func applyPlacement(_ result: PlacementResult, isFirstRun: Bool, now: Date = Date()) {
        guard result.targetLanguageCode == activeLanguageCode else { return }
        if let activation = result.activation, !isCurrentActivation(activation) { return }
        let scopedInput = placementInventory == nil ? nil : authorizedPlacementInput()
        if let identity = result.packIdentity {
            guard identity == (scopedInput?.identity ?? (placementInventory == nil ? bundledPlacementIdentity : nil)) else { return }
        } else {
            // A declared beginner answered nothing, so no pack has to vouch for the
            // result: any offered target can start at A1 without a placement pack
            // (Foundation seeding still only reaches the authored language).
            guard result.isDeclaredBeginner || (placementInventory == nil && bundledPlacementIdentity != nil) else { return }
        }
        guard result.isDeclaredBeginner || result.askedCount > 0 else { return }
        let scopedConceptIDs = scopedInput.map { Set($0.concepts.map(\.id)) }
        if let scopedInput {
            for authored in scopedInput.concepts {
                if let index = concepts.firstIndex(where: { $0.id == authored.id }) {
                    concepts[index].name = authored.name
                    concepts[index].category = authored.category
                    concepts[index].cefrLevel = authored.cefrLevel
                    concepts[index].prerequisites = authored.prerequisites
                    concepts[index].description = authored.description
                    concepts[index].productive = authored.productive
                } else {
                    concepts.append(authored)
                }
            }
        }
        // A7: a "first run" is only a first run while nothing has placed this
        // learner yet. If a reconcile applied an account snapshot that already
        // completed placement (another device) while the first-run assessment was
        // on screen, the wipe below would destroy that record and push the empty
        // state over the account — so the result is applied as a retake instead.
        let isFirstRun = isFirstRun && !hasCompletedAssessment

        if isFirstRun {
            assessedLevel = result.estimatedLevel
            abilityTheta = theta(for: result.estimatedLevel)
        } else {
            // D8: a retake only ADDS evidence. The assessment intro and results
            // screens promise it "never lowers what you've earned", so ability
            // grown through practice and the level already displayed are only ever
            // raised — a bad day cannot demote a learner from B1 back to A1.
            abilityTheta = max(abilityTheta, theta(for: result.estimatedLevel))
            if result.estimatedLevel.order > assessedLevel.order {
                assessedLevel = result.estimatedLevel
            }
        }

        let missedConcepts = Set(result.missedConceptIds)
        // Two tiers (B9): fully probed → provisional mastery; band-inferred → learning.
        // A seed above the base set (an A2 learner's A2 concepts, firstrun-10-1) is
        // taken only for a concept the content can teach: its gaps are the vehicles
        // for the check-ins that confirm or reject the guess, and a concept with no
        // material is never ranked, targeted or announced (store-6-2).
        let seeds = result.masteredConceptIds.filter { cid in
            !missedConcepts.contains(cid) && (scopedConceptIDs?.contains(cid) ?? true)
                && (scopedInput.map { $0.baseConceptIds.contains(cid) || !($0.items[cid] ?? []).isEmpty }
                    ?? (curriculumBaseConceptIds.contains(cid) || isTeachable(cid, now: now)))
        }
        let mastered = Set(seeds)
        for cid in seeds { seedMastered(cid, now: now) }
        for cid in result.inferredConceptIds
            where !missedConcepts.contains(cid) && !mastered.contains(cid) && (scopedConceptIDs?.contains(cid) ?? true) {
            seedInferred(cid, now: now)
        }

        if isFirstRun {
            // Pass 2 guest-first: the learner reaches placement only after using the
            // app as a guest, so everything already on the record — saved words and
            // phrases, answered cards, mistakes, the streak, XP, lesson counters — is
            // theirs and is kept (it used to be wiped, when placement came first and
            // nothing could exist before it). Placement only adds to it.
            let kept = gaps
            let keptHeadwords = Set(kept.map { FoundationSeeder.headwordKey($0.frenchWord) })
            var seeded = result.missedGaps.filter {
                !keptHeadwords.contains(FoundationSeeder.headwordKey($0.frenchWord))
            }
            // Below the reading bar → seed the Foundation slice (D3): the BASE
            // concepts only, plus the gaps of every concept placement seeded as
            // provisional mastery (the vehicles for its verification check-ins and
            // what gets taught if the seed fails — B7). Staggered in concept order so
            // day one shows `Tuning.foundationSeedBatch` items as due, not the whole
            // curriculum. An item the placement already captured as missed, or the
            // guest already holds, is not seeded a second time.
            let excluded = keptHeadwords.union(seeded.map { FoundationSeeder.headwordKey($0.frenchWord) })
            let existing = Set((kept + seeded).map(\.id))
            if let scopedInput {
                let ids = scopedInput.concepts.map(\.id).filter {
                    mastered.contains($0) || (isInFoundation && scopedInput.baseConceptIds.contains($0))
                }
                let slice = FoundationSeeder.slice(from: scopedInput.reviewGaps(now: now), conceptIds: ids,
                                                  excludedHeadwords: excluded, existingIds: existing)
                seeded += FoundationSeeder.staggered(slice, batch: Tuning.foundationSeedBatch, now: now, calendar: calendar)
            } else if isInFoundation {
                seeded += foundationSlice(conceptIds: curriculumFirstRunConceptIds(seededMastered: seeds),
                                          excludedHeadwords: excluded, existingIds: existing, now: now)
            }
            gaps = kept + seeded
            journeyStartedAt = min(journeyStartedAt ?? now, now)
            // Derived bookkeeping is recomputed from the placed record.
            unlockedModalities = []
            dailyPlanOfRecord = nil
            dailyPlanDayKey = nil
        } else {
            // A retake only adds what the record does not already hold. A missed
            // probe now seeds a REAL Foundation item, which carries that item's own
            // stable id, so the id check matters as much as the headword one.
            let existingIds = Set(gaps.map { $0.id })
            let existing = Set(gaps.map { FoundationSeeder.headwordKey($0.frenchWord) })
            let fresh = result.missedGaps.filter {
                !existingIds.contains($0.id) && !existing.contains(FoundationSeeder.headwordKey($0.frenchWord))
            }
            gaps.insert(contentsOf: fresh, at: 0)
            // firstrun-5-2: "anything you miss becomes something to teach" has to be
            // true even when the missed item is already in the record — and for a
            // seeded base concept it always is, so the insert above is a no-op there.
            // A miss is real evidence: it lands on the concept, a concept that
            // survives the miss gets its verification brought forward to now, and its
            // material is brought forward so the next lesson can teach it. Nothing is
            // lowered by hand: the level and ability above still only rise (D8).
            // Only a PROVISIONAL seed — a guess placement itself made — takes the
            // check-in miss weight. Mastery earned through practice takes the miss as
            // one plain answer (firstrun-10-2): at check-in weight a single retake slip
            // pulled an ordinarily practised skill (alpha ≈ 7.7, the ceiling of an
            // unbroken weight-1 streak) out of mastery, while the screen promised that
            // practice outweighs one bad answer. The next graded check-in decides.
            for cid in result.missedConceptIds where scopedConceptIDs?.contains(cid) ?? true {
                guard let idx = concepts.firstIndex(where: { $0.id == cid }) else { continue }
                let wasMastered = concepts[idx].state == .mastered
                let isSeedGuess = wasMastered && concepts[idx].isProvisional
                if scopedInput == nil {
                    recordConceptAnswer(conceptId: cid, correct: false, isCheckIn: isSeedGuess, now: now)
                } else {
                    concepts[idx].applyMasteryAnswer(correct: false, weight: 1, isCheckIn: isSeedGuess,
                                                     untested: false, evidence: [], at: now, dayKey: dayKey(now))
                }
                if wasMastered && concepts[idx].state == .mastered { concepts[idx].nextCheckInAt = now }
                // Bring its material forward — the same dose a first placement seeds
                // for a missed probe (`Tuning.placementMissSeedItems`), earliest
                // first, so a retake teaches what was missed without dumping the
                // concept's whole staggered curriculum onto one day.
                let ownIndices = gaps.indices.filter { gaps[$0].conceptId == cid && !gaps[$0].isProbe }
                let alreadyDue = ownIndices.filter { gaps[$0].nextReviewAt <= now }.count
                let wanted = Tuning.placementMissSeedItems - alreadyDue
                if wanted > 0 {
                    for gi in ownIndices.filter({ gaps[$0].nextReviewAt > now })
                        .sorted(by: { gaps[$0].nextReviewAt < gaps[$1].nextReviewAt })
                        .prefix(wanted) {
                        gaps[gi].nextReviewAt = now
                        gaps[gi].fsrs?.dueAt = now
                    }
                }
            }
            if journeyStartedAt == nil { journeyStartedAt = now }
        }
        hasCompletedAssessment = true
        // A learner whose reading is open gets the A2 bridge slice (D4) — a
        // straight-to-reading placement never ends with zero gaps and no-op buttons.
        if scopedInput == nil { seedBridgeContentIfNeeded(now: now) }
        // No `refreshUnlocks()` here (B8): placement seeds are provisional and never
        // count toward coverage, so the first check-in that verifies one is the first
        // bookkeeping point that can record an open modality.
        save()
        flush()
    }

    /// Persist the learner's plan preferences (the "floor").
    func setPreferences(_ prefs: UserPreferences) {
        preferences = prefs
        save()
    }

    // MARK: - Save / flush (coalesced)

    /// Mark the store dirty and schedule a write after `Tuning.saveCoalesceInterval`.
    /// `pushToCloud: true` (the default for learner-driven changes) also bumps the
    /// sync clock and queues a debounced cloud push that fires on the next `flush()`.
    /// Cheap enough to call on every answer: nothing is encoded here.
    func save(pushToCloud: Bool = true) {
        // Every persisted change passes through here, so this is the one place that
        // can retire a render-time memo (`nextSmartTargetConcept`, firstrun-9-3).
        mutationGeneration &+= 1
        stampGapLanguages()   // task #36: every card carries its language
        if pushToCloud {
            localUpdatedAt = Date()
            pendingCloudPush = true
        }
        isDirty = true
        scheduleWrite()
    }

    private func scheduleWrite() {
        guard saveTask == nil, loadError == nil else { return }
        saveTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(Tuning.saveCoalesceInterval))
            guard !Task.isCancelled, let self else { return }
            self.saveTask = nil
            self.flushCoalesced()
        }
    }

    /// True while a coalesced write is still pending (tests and lifecycle hooks) —
    /// including a blob encode that has been handed to the background but not yet
    /// written back.
    var hasPendingWrite: Bool { isDirty || blobWriteTask != nil }

    /// Write pending state now (lesson end, placement, app backgrounding). Refused —
    /// and left pending — while a load error is unresolved, so a bad read can never
    /// be persisted over the learner's real data. The cloud push rides on this.
    /// Fully synchronous: when this returns every value has been handed to
    /// UserDefaults, so the app can suspend immediately afterwards with nothing
    /// still encoding in the background.
    func flush() { performFlush(encodeBlobsInline: true) }

    /// The write the 250 ms coalescing timer performs. Identical to `flush()`
    /// except that the three large blobs (gaps, concepts, errors) are encoded off
    /// the MainActor: every answer in a lesson schedules one of these and the
    /// record is a few hundred KB from day one, so encoding it on the answer frame
    /// is a visible hitch — the same reason `CloudSync.encodeForUpload` moved the
    /// identical encode off the main actor (store-5-1). Explicit flushes stay
    /// inline so nothing is ever in flight when the app suspends.
    private func flushCoalesced() { performFlush(encodeBlobsInline: false) }

    private func performFlush(encodeBlobsInline: Bool) {
        saveTask?.cancel()
        saveTask = nil
        guard isDirty || blobWriteTask != nil else { return }
        guard loadError == nil else { return }
        isDirty = false
        writeToPersistence(encodeBlobsInline: encodeBlobsInline)
        if pendingCloudPush {
            pendingCloudPush = false
            cloud?.progressDidChange(self)
        }
    }

    /// Write pending state AND upload it now, without waiting out the cloud
    /// debounce. Called at the boundaries that matter — a finished lesson — so the
    /// account is current within a second of the learner stopping, while ordinary
    /// answers ride the long debounce instead of uploading the whole record each
    /// time (store-2-2).
    func flushToCloud() {
        flush()
        guard let cloud else { return }
        Task { [weak self] in
            guard let self else { return }
            _ = await cloud.flushPending(store: self)
        }
    }

    private func writeToPersistence(encodeBlobsInline: Bool) {
        guard let defaults = persistence else { return }
        let encoder = Self.makeEncoder()
        writeVocabularyModels(to: defaults)   // FE-6: only when changed
        if let ts = localUpdatedAt {
            defaults.set(ts.timeIntervalSince1970, forKey: localUpdatedAtKey)
        } else {
            defaults.removeObject(forKey: localUpdatedAtKey)
        }
        if let prefs = preferences {
            if let data = try? encoder.encode(prefs) { defaults.set(data, forKey: preferencesKey) }
        } else {
            defaults.removeObject(forKey: preferencesKey)
        }
        if let data = try? encoder.encode(activityProgress) { defaults.set(data, forKey: activityProgressKey) }
        if let data = try? encoder.encode(lifetimeMinutes) { defaults.set(data, forKey: lifetimeMinutesKey) }
        if let data = try? encoder.encode(lessonMinutes) { defaults.set(data, forKey: lessonMinutesKey) }
        if let data = try? encoder.encode(lessonsCompletedByDay) { defaults.set(data, forKey: lessonsCompletedKey) }
        defaults.set(totalLessonMinutes, forKey: totalLessonMinutesKey)
        defaults.set(gapsSinceLastLesson, forKey: gapsSinceLessonKey)
        defaults.set(lessonsSinceCapstone, forKey: lessonsSinceCapstoneKey)
        defaults.set(sessionIndex, forKey: sessionKey)
        defaults.set(abilityTheta, forKey: thetaKey)
        defaults.set(latchedLevel.rawValue, forKey: latchedLevelKey)
        defaults.set(Array(masteryDays), forKey: masteryKey)
        defaults.set(hasCompletedAssessment, forKey: assessmentKey)
        defaults.set(assessedLevel.rawValue, forKey: levelKey)
        defaults.set(xp, forKey: xpKey)
        if let data = try? encoder.encode(personalBests) { defaults.set(data, forKey: personalBestsKey) }
        if let plan = dailyPlanOfRecord, let day = dailyPlanDayKey,
           let data = try? encoder.encode(plan) {
            defaults.set(data, forKey: dailyPlanKey)
            defaults.set(day, forKey: dailyPlanDayKey_)
        } else {
            defaults.removeObject(forKey: dailyPlanKey)
            defaults.removeObject(forKey: dailyPlanDayKey_)
        }
        defaults.set(checkInHistory, forKey: checkInHistoryKey)
        defaults.set(Array(unlockedModalities).sorted(), forKey: unlockedModalitiesKey)
        if let data = try? encoder.encode(metricsLog) { defaults.set(data, forKey: metricsLogKey) }
        if let started = journeyStartedAt {
            defaults.set(started.timeIntervalSince1970, forKey: journeyStartedAtKey)
        } else {
            defaults.removeObject(forKey: journeyStartedAtKey)
        }
        _ = writeFeedTastes(allFeedTastes, to: defaults, encoder: encoder)
        if let data = try? encoder.encode(savedFeedItems) { defaults.set(data, forKey: savedFeedItemsKey) }
        writeLearnerLanguages(to: defaults, encoder: encoder)   // task #36
        if let languagePair, let data = try? encoder.encode(languagePair) {
            defaults.set(data, forKey: languagePairKey)
        } else {
            defaults.removeObject(forKey: languagePairKey)
        }
        if let data = try? encoder.encode(fullLessonPasses) { defaults.set(data, forKey: fullLessonPassesKey) }
        defaults.set(hasAskedForAccount, forKey: accountAskedKey)
        // The three big blobs last, either here or off the MainActor (store-5-1).
        let receipts = speakEvidenceReceipts[activeLanguageCode] ?? []
        if encodeBlobsInline {
            cancelPendingBlobWrite()
            write(Self.encodeBlobs(gaps: gaps, concepts: concepts, errors: errors,
                                   language: activeLanguageCode, receipts: receipts), to: defaults)
        } else {
            scheduleBlobWrite(gaps: gaps, concepts: concepts, errors: errors,
                              language: activeLanguageCode, receipts: receipts)
        }
    }

    /// Encode gaps/concepts/errors off the MainActor and write the resulting
    /// `Data` back here. Chained behind any encode already in flight so writes
    /// land in the order they were requested; a generation stamp lets a newer
    /// request (or an inline `flush()`) drop an older one, whose data it already
    /// supersedes.
    private func scheduleBlobWrite(gaps: [GapItem], concepts: [Concept], errors: [ErrorRecord],
                                   language: String, receipts: [SpeakEvidenceReceipt]) {
        blobWriteGeneration &+= 1
        let generation = blobWriteGeneration
        let previous = blobWriteTask
        blobWriteTask = Task { [weak self] in
            await previous?.value
            guard !Task.isCancelled, let self, self.blobWriteGeneration == generation,
                  let defaults = self.persistence else { return }
            let blobs = await Self.encodeBlobsOffMainActor(gaps: gaps, concepts: concepts, errors: errors,
                                                          language: language, receipts: receipts)
            guard !Task.isCancelled, self.blobWriteGeneration == generation else { return }
            self.write(blobs, to: defaults)
            self.blobWriteTask = nil
        }
    }

    /// Drop any background encode: the caller is about to write newer data itself.
    private func cancelPendingBlobWrite() {
        blobWriteGeneration &+= 1
        blobWriteTask?.cancel()
        blobWriteTask = nil
    }

    private func write(_ blobs: EncodedBlobs, to defaults: UserDefaults) {
        if let data = blobs.gaps { defaults.set(data, forKey: gapsKey) }
        if let data = blobs.concepts { defaults.set(data, forKey: conceptsKey) }
        if let data = blobs.errors { defaults.set(data, forKey: errorsKey) }
    }

    private nonisolated static func encodeBlobs(gaps: [GapItem], concepts: [Concept], errors: [ErrorRecord],
                                               language: String, receipts: [SpeakEvidenceReceipt]) -> EncodedBlobs {
        let encoder = makeEncoder()
        let savedConcepts = receipts.isEmpty ? try? encoder.encode(concepts)
            : try? encoder.encode(SpeakEvidenceConceptsBlob(language: language, concepts: concepts, receipts: receipts))
        return EncodedBlobs(gaps: try? encoder.encode(gaps),
                            concepts: savedConcepts,
                            errors: try? encoder.encode(errors))
    }

    private nonisolated static func encodeBlobsOffMainActor(gaps: [GapItem], concepts: [Concept], errors: [ErrorRecord],
                                                           language: String, receipts: [SpeakEvidenceReceipt]) async -> EncodedBlobs {
        await Task.detached(priority: .utility) {
            encodeBlobs(gaps: gaps, concepts: concepts, errors: errors, language: language, receipts: receipts)
        }.value
    }

    /// Wipe all progress back to a fresh install (DEBUG tooling only — the release
    /// UI never offers it). Persists and pushes so the account matches the device.
    func resetProgress() {
        // A deliberate "erase everything" — the unreadable copies go too.
        resetAllState(discardCorruptBlobs: true)
        save()
        flush()
    }

#if DEBUG
    /// An in-memory store filled with sample content for SwiftUI previews. This is
    /// the ONLY place sample data enters a store; real users never see it.
    static var preview: AppStore {
        let store = AppStore(persistence: nil)
        store.gaps = SampleData.makeGaps()
        store.errors = SampleData.makeErrors()
        store.masteryDays = Set((1...4).compactMap { offset in
            store.calendar.date(byAdding: .day, value: -offset, to: Date()).map { store.dayKey($0) }
        })
        store.hasCompletedAssessment = true
        store.xp = 340
        return store
    }
#endif
}

// MARK: - Persistence helpers

/// The three large persisted blobs, already encoded. Encoding them off the
/// MainActor and handing back plain `Data` keeps everything MainActor-isolated
/// on this side of the boundary (store-5-1).
private nonisolated struct EncodedBlobs: Sendable {
    var gaps: Data?
    var concepts: Data?
    var errors: Data?
}

/// Local envelopes that commit the updated concepts and their idempotency receipts in one value.
private nonisolated struct SpeakEvidenceConceptsBlob: Codable {
    let language: String
    let concepts: [Concept]
    let receipts: [SpeakEvidenceReceipt]

    init(language: String, concepts: [Concept], receipts: [SpeakEvidenceReceipt]) {
        self.language = language
        self.concepts = concepts
        self.receipts = receipts
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        language = try container.decode(String.self, forKey: .language)
        receipts = try container.decode([SpeakEvidenceReceipt].self, forKey: .receipts)
        let wrapped = try container.decode([FailableDecodable<Concept>].self, forKey: .concepts)
        concepts = wrapped.compactMap(\.value)
        if !wrapped.isEmpty && concepts.isEmpty {
            throw DecodingError.dataCorruptedError(forKey: .concepts, in: container,
                                                   debugDescription: "No saved concepts could be read")
        }
    }
}

private nonisolated struct SpeakEvidenceParkedBlob: Codable {
    let records: LanguageKeyed<LanguageRecord>
    let receipts: LanguageKeyed<[SpeakEvidenceReceipt]>
}

/// Outcome of reading one persisted blob.
private nonisolated enum BlobResult<T> {
    case absent
    case decoded(T)
    case corrupt
}

nonisolated extension GapItem {
    var conceptLabelForError: String {
        switch category {
        case .grammar: return "\(frenchWord) usage"
        case .pronunciation: return "\(frenchWord) sound"
        default: return "\(frenchWord) meaning"
        }
    }
}

// MARK: - Per-package extension blocks (concurrent editing: each package edits ONLY its own block)

extension AppStore {
    // MARK: Package C — lesson-loop store methods

    /// Record an answer whose FSRS grade the lesson has already decided — the
    /// accent slip that counts as a `.hard` success (C3) — at the format's evidence
    /// weight, exactly as `recordAnswer` does for a format-derived grade. `.again`
    /// is a miss; every other grade is a correct answer.
    func recordGradedAnswer(gapId: String, grade: ReviewGrade, format: AnswerFormat,
                            conceptWeight: Double = 1, isCheckIn: Bool? = nil, now: Date = Date(),
                            firstTry: Bool = true) {
        let weight = Tuning.formatEvidenceWeight(format) * conceptWeight
        recordReview(gapId: gapId, correct: grade != .again, grade: grade, conceptWeight: weight,
                     isCheckIn: Self.checkInRole(isCheckIn, format: format), format: format, now: now,
                     independentAnswer: firstTry)
    }
}

extension AppStore {
    // MARK: Package D-home — Home screen / daily plan / gate store methods

    // MARK: Plan of record (D14)

    /// Today's plan of record: the plan engine runs at most once per calendar day
    /// (`planForToday`), so Home never re-rolls the plan mid-day. Progress toward
    /// each item is read live through `planProgress(for:)`.
    ///
    /// Pass 2: the plan sets no goals. A plan cached by an older build (lesson
    /// counts, minute rows, an unlock row) is replaced on first read.
    func todaysPlan(now: Date = Date()) -> DailyPlan {
        let plan = planForToday(now: now) { DailyPlanEngine(store: self).makePlan(now: now) }
        return plan.items.isEmpty ? plan : recomputePlan(now: now)
    }

    /// What the Today card and Learn offer next (pass 2): the next lesson, the
    /// reviews due, the level ring and the day's highlight.
    func whatsNext(now: Date = Date()) -> WhatsNext {
        DailyPlanEngine(store: self).whatsNext(now: now)
    }

    /// Recompute today's plan right now — for a preference change or an unlock,
    /// the two events that change the plan's shape rather than its progress.
    @discardableResult
    func recomputePlan(now: Date = Date()) -> DailyPlan {
        refreshPlan(now: now) { DailyPlanEngine(store: self).makePlan(now: now) }
    }

    /// The concept a Smart lesson would teach next — the name the Foundation card
    /// puts on today's target, and the same answer `startSmartLesson` will act on.
    ///
    /// Memoised, because Home asks on EVERY body pass and the answer is expensive:
    /// the selector ranks the whole taxonomy and filters the gap list once per
    /// concept (firstrun-9-3). The memo is retired by any `save()` (every persisted
    /// change bumps `mutationGeneration`) and, because a review can fall due with no
    /// mutation at all, by `Tuning.smartTargetCacheSeconds` of wall clock. Previewing
    /// records nothing, so this is safe to call from a view body.
    func nextSmartTargetConcept(now: Date = Date()) -> Concept? {
        if let memo = smartTargetMemo, memo.generation == mutationGeneration {
            let age = now.timeIntervalSince(memo.at)
            if age >= 0 && age < Tuning.smartTargetCacheSeconds { return memo.concept }
        }
        let target = concept(LessonPipeline(store: self).preview(.smart(now: now)).targetConceptId)
        smartTargetMemo = (generation: mutationGeneration, at: now, concept: target)
        return target
    }

    // MARK: Entry-point gate (D1 / D5)

    /// Whether Home may open a modality's surface. Reading opens in the bridge
    /// state too (`.foundation` — the surface caps itself to short, level-capped
    /// pieces); every other modality opens only when unlocked.
    func canOpen(_ modality: LearningModality) -> Bool {
        switch readiness(for: modality) {
        case .unlocked: return true
        case .foundation: return modality == .reading
        case .locked: return false
        }
    }

    /// The learner-facing unlock condition for a modality, worded in ONE place
    /// (`ReadinessCopy`) from this store's real readings; nil when unlocked. For
    /// Reading in the bridge state this is the bridge note, not a lock.
    func unlockCondition(for modality: LearningModality) -> String? {
        ReadinessCopy.unlockCondition(for: modality,
                                      readiness: readiness(for: modality),
                                      readingReadiness: readiness(for: .reading),
                                      readingMinutes: totalMinutes(.reading),
                                      governorActive: isGovernorActive,
                                      readingHeldByGovernor: isReadingHeldByGovernor)
    }

    /// Modalities the learner chose in Preferences that are still locked — Home
    /// lists them as disabled plan rows with their unlock condition (D1/D2).
    var lockedChosenModalities: [LearningModality] {
        let prefs = preferences ?? .default
        // Pass 2: "locked" means the entry point cannot open (`canOpen`); Reading's
        // bridge is open at the learner's level, so nothing is listed any more.
        return LearningModality.allCases.filter { prefs.modalities.contains($0) && !canOpen($0) }
    }

    // MARK: Activity credit (D9)

    /// The plan target one activity session is measured against: today's minutes
    /// row for the modality, the unlock item's bar when that is the day's action,
    /// otherwise the time budget (an activity outside the plan still counts, but
    /// no more than a day's worth).
    func planTargetMinutes(for modality: LearningModality, now: Date = Date()) -> Int {
        let plan = todaysPlan(now: now)
        if let row = plan.minuteItems.first(where: { $0.modality == modality }) { return row.target }
        if let unlock = plan.unlockItem, unlock.modality == modality { return unlock.target }
        return (preferences ?? .default).timeBudget.minutes
    }

    /// Credit one activity session's FOREGROUND seconds to the modality, capped at
    /// the plan target × `Tuning.activityCreditCapMultiplier` (a surface left open
    /// never pads the day). Returns the minutes credited.
    @discardableResult
    func creditActivity(_ modality: LearningModality, activeSeconds: TimeInterval, now: Date = Date()) -> Int {
        let cap = ActivityCredit.capMinutes(planTargetMinutes: planTargetMinutes(for: modality, now: now))
        // Floored, with the sub-minute remainder carried, so the lifetime minutes the
        // unlock gate reads never exceed the time really spent (firstrun-11-4).
        let earned = ActivityCredit.credit(activeSeconds: activeSeconds,
                                           carriedSeconds: activityCreditCarrySeconds[modality.rawValue] ?? 0,
                                           capMinutes: cap)
        activityCreditCarrySeconds[modality.rawValue] = earned.carrySeconds
        let minutes = earned.minutes
        guard minutes > 0 else { return 0 }
        recordActivityMinutes(modality, minutes: minutes, now: now)
        // Crossing the demonstrated-minutes bar keeps its promise the moment it is
        // met (D2), whether or not the day's plan happened to carry an `.unlock`
        // row: with Reading already open the plan is a lessons spine plus a Reading
        // minutes row, and the Listening promise is only a locked row — so gating
        // this on `unlockItem` left the learner who did exactly what they were told
        // with no acknowledgement until the next lesson end (firstrun-8-4).
        // `refreshUnlocks` is the bookkeeping point that records what the live gate
        // now reads, and it is what makes Home's onChange(unlockedModalities) fire;
        // the day is re-planned only when the set actually changed, so an ordinary
        // session never churns the plan of record.
        let openBefore = unlockedModalities
        refreshUnlocks(now: now)
        if unlockedModalities != openBefore { recomputePlan(now: now) }
        return minutes
    }

    // MARK: Retention evidence (D19)

    /// True once at least one learner-visible gap has been reviewed. Before that
    /// `overallRetention` / `gapHealth` have nothing to average and return 100 as a
    /// neutral default — a value no screen should draw as a full ring or "Healthy".
    var hasRetentionEvidence: Bool {
        visibleGaps.contains { !$0.isNew }
    }
}

extension AppStore {
    // MARK: Package D-flow — placement / preferences / deck / retention store methods

    // MARK: Due now / coming up (D13) — the ONLY two "due" numbers any screen shows

    /// "Due now": every learner-visible gap whose schedule wants it at `now` — unmastered
    /// gaps at or past `nextReviewAt`, plus mastered gaps due for a check
    /// (`dueMasteredGaps`). Probes never count, and neither do gaps a lesson cannot
    /// ask yet: ones still waiting for a meaning (`needsTranslation`, E4) and
    /// Foundation items of a prerequisite-blocked concept (firstrun-5-3). The
    /// selector rejects both (`ConceptSelector.isPracticable`), so counting them
    /// would promise a lesson that opens on "Nothing is ready to practice" — and a
    /// blocked Foundation item can sit there for weeks. They are surfaced separately
    /// as `waitingForMeaning` and `blockedByPrerequisite`.
    func dueNow(at now: Date) -> [GapItem] {
        let blocked = prerequisiteBlockedConceptIds
        return visibleGaps.filter {
            $0.nextReviewAt <= now && !$0.needsTranslation && !isPrerequisiteBlocked($0, blocked: blocked)
        } + dueMasteredGaps(at: now).filter { !isPrerequisiteBlocked($0, blocked: blocked) }
    }

    /// Words saved without a meaning (offline, no key, service down) that a lesson
    /// cannot ask about until `resolvePendingTranslations` fills them in — the
    /// honest home for what `dueNow` leaves out.
    var waitingForMeaning: [GapItem] {
        visibleGaps.filter { $0.needsTranslation }
    }

    /// Curriculum items whose concept the learner is not ready for yet: the second
    /// honest home for what `dueNow` leaves out. A Foundation gap is only
    /// practicable once its concept's prerequisites are mastered — the same rule
    /// `ConceptSelector.isPracticable` applies, kept here so the "due" numbers and
    /// the selector never disagree. A gap the learner captured themselves is never
    /// blocked (E2), and an untagged gap carries no prerequisite chain.
    func isPrerequisiteBlocked(_ gap: GapItem) -> Bool {
        guard gap.sourceType == .foundation, let cid = gap.conceptId,
              let concept = concept(cid) else { return false }
        return concept.state == .neverObserved && !arePrerequisitesMet(concept)
    }

    /// Every concept id whose Foundation items are prerequisite-blocked right now,
    /// resolved in ONE pass over the taxonomy. The per-gap form above does a linear
    /// concept lookup per gap and another per prerequisite, so a scan over a day-one
    /// slice of hundreds of gaps costs hundreds of thousands of string comparisons —
    /// three times per Home render (firstrun-9-3). Same rule, same answer.
    var prerequisiteBlockedConceptIds: Set<String> {
        var mastered = Set<String>()
        for concept in concepts where concept.isMastered { mastered.insert(concept.id) }
        var blocked = Set<String>()
        for concept in concepts where concept.state == .neverObserved {
            if !concept.prerequisites.allSatisfy(mastered.contains) { blocked.insert(concept.id) }
        }
        return blocked
    }

    /// `isPrerequisiteBlocked` against a set resolved once by the caller. An untagged
    /// gap and a gap the learner captured themselves are never blocked, exactly as in
    /// the per-gap form; a gap tagged with a concept the taxonomy does not know is not
    /// in the set, so it is not blocked either.
    func isPrerequisiteBlocked(_ gap: GapItem, blocked: Set<String>) -> Bool {
        guard gap.sourceType == .foundation, let cid = gap.conceptId else { return false }
        return blocked.contains(cid)
    }

    /// Gaps `dueNow` and `upcoming` leave out because their concept is still
    /// prerequisite-blocked (`isPrerequisiteBlocked`).
    func blockedByPrerequisite(at now: Date) -> [GapItem] {
        let blocked = prerequisiteBlockedConceptIds
        return visibleGaps.filter {
            $0.nextReviewAt <= now && !$0.needsTranslation && isPrerequisiteBlocked($0, blocked: blocked)
        }
    }

    var dueNow: [GapItem] { dueNow(at: Date()) }

    /// How many gaps are due now — the same rule as `dueNow`, counted in one pass
    /// without materialising the list. Home draws this number in three places per
    /// render and never needs the items (firstrun-9-3).
    func dueNowCount(at now: Date = Date()) -> Int {
        let blocked = prerequisiteBlockedConceptIds
        var count = 0
        for gap in gaps where !gap.isProbe {
            guard !isPrerequisiteBlocked(gap, blocked: blocked) else { continue }
            if gap.isMastered {
                if gap.isDueForMasteryCheck(at: now) { count += 1 }
            } else if gap.nextReviewAt <= now && !gap.needsTranslation && !gap.isNew {
                // Engine audit B6: a never-answered item is not a review. Forty seeded
                // items used to read "50 reviews due" beside ten real ones. `dueNow`
                // still lists them, after the reviews (`ConceptSelector.selectScoped`),
                // so a Review lesson with room left tops up with them.
                count += 1
            }
        }
        return count
    }

    /// "Coming up": gaps due within `Tuning.upcomingWindowDays` that are not due now —
    /// unmastered gaps scheduled inside the window, and mastered gaps whose next
    /// check falls inside it. Disjoint from `dueNow`.
    func upcoming(at now: Date) -> [GapItem] {
        let horizon = now.addingTimeInterval(Tuning.upcomingWindowDays * 86_400)
        let blocked = prerequisiteBlockedConceptIds
        let unmastered = visibleGaps.filter {
            $0.nextReviewAt > now && $0.nextReviewAt <= horizon && !$0.needsTranslation
                && !isPrerequisiteBlocked($0, blocked: blocked)
        }
        let mastered = masteredGaps.filter {
            !$0.isDueForMasteryCheck(at: now) && $0.nextReviewAt > now && $0.nextReviewAt <= horizon
                && !isPrerequisiteBlocked($0, blocked: blocked)
        }
        return unmastered + mastered
    }

    var upcoming: [GapItem] { upcoming(at: Date()) }

    // MARK: Foundation seeding (D3 / D4 / D10)

    /// The Foundation gaps of `conceptIds` from the curriculum content, in concept
    /// order, staggered so about `Tuning.foundationSeedBatch` items come due per day
    /// from `now`. Skips items already present (`existingIds`) and headwords the
    /// placement captured as missed items (`excludedHeadwords`).
    func foundationSlice(conceptIds: [String], excludedHeadwords: Set<String> = [],
                         existingIds: Set<String> = [], now: Date = Date()) -> [GapItem] {
        // Task #36: the bundled curriculum is one language's; it never seeds another's record.
        guard activeLanguageHasAuthoredContent || activePack != nil else { return [] }
        let slice = FoundationSeeder.slice(from: curriculumContent(now), conceptIds: conceptIds,
                                           excludedHeadwords: excludedHeadwords, existingIds: existingIds)
        return FoundationSeeder.staggered(slice, batch: Tuning.foundationSeedBatch, now: now, calendar: calendar)
    }

    /// True once the bridge slice (every non-base concept up to A2) has been seeded.
    /// Measured per concept, not on the first bridge gap: a single skill can be seeded
    /// on demand long before reading opens (a blind-spot probe, or the first Speak /
    /// Converse evidence on it — engine-4-4 / engine-5-1), and one such concept must
    /// not cancel the whole A2 slice. The slice itself dedupes, so this only decides
    /// whether there is anything left to add.
    var hasBridgeContent: Bool {
        let seeded = Set(gaps.compactMap { gap -> String? in
            guard gap.sourceType == .foundation, !gap.isProbe else { return nil }
            return gap.conceptId
        })
        return curriculumBridgeConceptIds.allSatisfy { seeded.contains($0) }
    }

    /// Seed the A2 bridge slice once reading is open (D3/D4): the Foundation gaps of
    /// every non-base concept up to A2, staggered like the first-run slice. A no-op
    /// while reading is locked or when the slice is already present, so it is safe
    /// to call from any bookkeeping point (placement, lesson end, unlock refresh).
    /// Returns how many gaps were added.
    @discardableResult
    func seedBridgeContentIfNeeded(now: Date = Date()) -> Int {
        guard readiness(for: .reading) == .unlocked, !hasBridgeContent else { return 0 }
        let existingHeadwords = Set(gaps.map { FoundationSeeder.headwordKey($0.frenchWord) })
        let slice = foundationSlice(conceptIds: curriculumBridgeConceptIds,
                                    excludedHeadwords: existingHeadwords,
                                    existingIds: Set(gaps.map { $0.id }), now: now)
        guard !slice.isEmpty else { return 0 }
        gaps.append(contentsOf: slice)
        save()
        return slice.count
    }

    /// Seed ONE concept's own Foundation items on demand, when a blind-spot probe
    /// lands on it (engine-4-4). The probe deliberately picks a frontier concept with
    /// no gaps, and above the seeded bands that is the only kind of concept left: its
    /// curriculum is in the content file but no seeding path ever reaches it. Without
    /// this the probe answer moves the concept to `.learning` with an empty spine, so
    /// it can never become a lesson target — the app diagnoses a skill it can never
    /// teach. Seeding turns the probe into the door to that skill instead. A no-op when
    /// the concept already has curriculum (Foundation) gaps of its own, or has no
    /// content to seed. Returns how many gaps were added.
    ///
    /// Only CURRICULUM gaps close the door, as in `hasBridgeContent`: one card the
    /// learner saved (an idiom from Idioms, an imparfait form from Tenses, a word
    /// the tagger filed on the skill) used to count, so the skill's twelve authored
    /// items were never seeded and its whole spine and mastery estimate were that
    /// one card (read-11-2). The slice skips headwords and ids already in the deck,
    /// so the saved card is never duplicated.
    ///
    /// Nor does the ONE curriculum item a placement miss seeds
    /// (`Tuning.placementMissSeedItems`): the door now closes only once the concept
    /// holds its curriculum (`holdsCurriculum`), or a missed imparfait probe left the
    /// learner one of twelve items for good, certified mastered on it (engine-11-1).
    @discardableResult
    func seedConceptContentIfNeeded(_ conceptId: String, now: Date = Date()) -> Int {
        guard !holdsCurriculum(conceptId, now: now) else { return 0 }
        let existingHeadwords = Set(gaps.map { FoundationSeeder.headwordKey($0.frenchWord) })
        let slice = foundationSlice(conceptIds: [conceptId], excludedHeadwords: existingHeadwords,
                                    existingIds: Set(gaps.map { $0.id }), now: now)
        guard !slice.isEmpty else { return 0 }
        gaps.append(contentsOf: slice)
        save()
        return slice.count
    }

    /// True when the learner's cards already hold this concept's curriculum (at least
    /// `Tuning.foundationTopUpSeededShare` of its content items), or it has none to
    /// seed. A single card — a placement-miss item, a captured word — does not
    /// (engine-11-1). The seeding door and the blind-spot probe both read this.
    func holdsCurriculum(_ conceptId: String, now: Date = Date()) -> Bool {
        let keys: [String: [FoundationSeeder.ContentKey]]
        if let contentKeyCache {
            keys = contentKeyCache
        } else {
            keys = FoundationSeeder.contentKeys(curriculumContent(now))
            contentKeyCache = keys
        }
        return FoundationSeeder.holdsCurriculum(keys[conceptId] ?? [], conceptGaps: gaps(forConcept: conceptId))
    }

    /// Base concepts the Foundation track has actually seeded content for — the
    /// denominator of the Foundation progress bar (D10). Every base concept when
    /// nothing has been seeded yet, so the bar never divides by zero.
    var foundationSeedConceptIds: [String] {
        let seeded = Set(gaps.compactMap { gap -> String? in
            guard gap.sourceType == .foundation, !gap.isProbe, let cid = gap.conceptId,
                  curriculumBaseConceptIds.contains(cid) else { return nil }
            return cid
        })
        let ordered = curriculumBaseOrder.filter { seeded.contains($0) }
        return ordered.isEmpty ? curriculumBaseOrder : ordered
    }

    /// Denominator of the Foundation progress bar: seeded base concepts (D10).
    var foundationSeedTotal: Int { foundationSeedConceptIds.count }

    /// Numerator of the Foundation progress bar: seeded base concepts with VERIFIED
    /// mastery — the same standard `foundationMastered` and coverage use.
    var foundationSeededMastered: Int {
        let ids = Set(foundationSeedConceptIds)
        return concepts.filter { ids.contains($0.id) && $0.isVerifiedMastered }.count
    }

    // MARK: Weekly goal (D11)

    /// Days this calendar week with a completed lesson against the learner's
    /// `daysPerWeekGoal`; nil when no goal is set.
    func weeklyGoalProgress(now: Date) -> (done: Int, goal: Int)? {
        guard let goal = preferences?.daysPerWeekGoal, goal > 0 else { return nil }
        guard let week = calendar.dateInterval(of: .weekOfYear, for: now) else { return (0, goal) }
        var done = 0
        var cursor = week.start
        while cursor < week.end {
            if lessonsCompleted(on: cursor) > 0 { done += 1 }
            guard let next = calendar.date(byAdding: .day, value: 1, to: cursor) else { break }
            cursor = next
        }
        return (min(done, goal), goal)
    }

    var weeklyGoalProgress: (done: Int, goal: Int)? { weeklyGoalProgress(now: Date()) }
}

extension AppStore {
    // MARK: Package E-read — reading / capture / tagger store methods

    /// The content lexicon the tagger reads (built once, on first use).
    var tagLexicon: [String: String] {
        if let cachedTagLexicon { return cachedTagLexicon }
        let built = activePack.map { HeuristicTagger.lexicon(from: $0.file) } ?? tagLexiconProvider()
        cachedTagLexicon = built
        return built
    }

    /// Wait until every queued tag request has landed (tests and diagnostics).
    func awaitPendingTags() async {
        var pending = tagChain
        while let chain = pending {
            await chain.value
            pending = tagChain == chain ? nil : tagChain
        }
    }

    // MARK: Capture from a draft (E4 / E6 / E7)

    /// The context of the caller opening its own on-device Library. Classroom
    /// contexts have no access to the learner's private Library.
    var personalLibraryAccess: LibraryAccess { libraryAccess(in: .personal) }

    func libraryAccess(in scope: ContextualCaptureScope) -> LibraryAccess {
        LibraryAccess(ownerID: lastSignedInUserId, guestRecordID: lastSignedInUserId == nil ? guestRecordId : nil,
                      targetLanguageCode: activeLanguageCode, scope: scope, activationEpoch: learnerActivation.epoch)
    }

    private func isInPersonalLibrary(_ gap: GapItem) -> Bool {
        LibraryCatalog.hasMet(gap)
            && (gap.language ?? LanguageOffer.authoredContentLanguageCode) == activeLanguageCode
    }

    func libraryMatches(query: String, access: LibraryAccess,
                        limit: Int = Tuning.smartSearchMaxOnDevice) -> [LibraryCardMatch] {
        guard access == personalLibraryAccess else { return [] }
        let folded = SmartSearchText.fold(query)
        guard !folded.isEmpty else { return [] }
        let matches = gaps.filter {
            isInPersonalLibrary($0) && (SmartSearchLocal.matches($0.frenchWord, query: query)
                                        || SmartSearchLocal.matches($0.englishTranslation, query: query))
        }.sorted { lhs, rhs in
            let leftExact = SmartSearchText.fold(lhs.frenchWord) == folded
            let rightExact = SmartSearchText.fold(rhs.frenchWord) == folded
            if leftExact != rightExact { return leftExact }
            if lhs.frenchWord.count != rhs.frenchWord.count { return lhs.frenchWord.count < rhs.frenchWord.count }
            return lhs.id < rhs.id
        }
        return matches.prefix(max(0, limit)).map { gap in
            LibraryCardMatch(reference: LibraryCardReference(cardID: gap.id, access: access),
                             surfaceForm: gap.frenchWord, meaning: gap.englishTranslation, isMastered: gap.isMastered)
        }
    }

    func openLibraryCard(_ reference: LibraryCardReference, access: LibraryAccess) -> GapItem? {
        guard access == personalLibraryAccess, reference.access == access else { return nil }
        return gaps.first { $0.id == reference.cardID && isInPersonalLibrary($0) }
    }

    /// Replace the item's current approved projection. A cleared or replaced
    /// cue is checked again before an open sheet can show meaning or save.
    func setReviewedScriptSurface(_ surface: ReviewedScriptSurface?, for route: ReviewedScriptRoute) {
        let access = personalLibraryAccess
        if managedReviewedScriptRoutes[access]?.contains(where: { $0.exactlyMatches(route) }) != true {
            managedReviewedScriptRoutes[access, default: []].append(route)
        }
        reviewedScriptSurfaces.removeAll { $0.route.exactlyMatches(route) }
        if let surface, surface.route.exactlyMatches(route), surface.access == personalLibraryAccess {
            reviewedScriptSurfaces.append(surface)
        }
    }

    func reviewedScriptSurface(for route: ReviewedScriptRoute) -> ReviewedScriptSurface? {
        let access = personalLibraryAccess
        return reviewedScriptSurfaces.first { $0.access == access && $0.route.exactlyMatches(route) }
    }

    func managesReviewedScriptRoute(_ route: ReviewedScriptRoute) -> Bool {
        managedReviewedScriptRoutes[personalLibraryAccess]?.contains { $0.exactlyMatches(route) } == true
    }

    /// A return from the shared analysis endpoint may only enrich the same
    /// registered authority, while the same account and pack remain current.
    @discardableResult
    func loadReviewedScriptSurface(
        for route: ReviewedScriptRoute, onlyCue reference: ReviewedSourceAnalysis.Reference? = nil
    ) async -> Bool {
        guard var snapshot = reviewedScriptSurface(for: route), let pack = reviewedScriptPackVersion else { return false }
        let indices = snapshot.cues.indices.filter {
            reference == nil || snapshot.cues[$0].authority?.reference == reference
        }
        if reference != nil && indices.count != 1 { return false }
        let surfaceID = snapshot.id
        let loadID = UUID()
        reviewedScriptLoads[surfaceID] = loadID
        defer {
            if reviewedScriptLoads[surfaceID] == loadID { reviewedScriptLoads[surfaceID] = nil }
        }
        for index in indices {
            guard let authority = snapshot.cues[index].authority,
                  authority.reference.packVersion.utf8.elementsEqual(pack.utf8) else { continue }
            let analysis = await ReviewedSourceAnalysis.load(authority.reference)
            guard !Task.isCancelled, reviewedScriptLoads[surfaceID] == loadID,
                  reviewedScriptSurface(for: route)?.id == surfaceID,
                  reviewedScriptPackVersion?.utf8.elementsEqual(pack.utf8) == true else { return false }
            snapshot.cues[index].analysis = analysis.flatMap {
                $0.matches(snapshot.cues[index].original, active: authority) ? $0 : nil
            }
        }
        guard reviewedScriptLoads[surfaceID] == loadID,
              let index = reviewedScriptSurfaces.firstIndex(where: { $0.id == surfaceID }),
              reviewedScriptSurface(for: route)?.id == surfaceID else { return false }
        reviewedScriptSurfaces[index] = snapshot
        return true
    }

    var reviewedScriptPackVersion: String? {
        currentTargetLanguage.profile?.packVersion
    }

    func reviewedScriptMeaning(for selection: ContextualCaptureSelection) -> ReviewedCaptureGloss? {
        guard let route = selection.reviewedRoute, let pack = reviewedScriptPackVersion else { return nil }
        return reviewedScriptSurface(for: route)?.meaning(for: selection, activePack: pack)
    }

    func reviewedScriptReading(for selection: ContextualCaptureSelection) -> String? {
        guard let route = selection.reviewedRoute, let pack = reviewedScriptPackVersion else { return nil }
        return reviewedScriptSurface(for: route)?.reading(for: selection, activePack: pack)
    }

    func canSaveContextualSelection(_ selection: ContextualCaptureSelection, access: LibraryAccess) -> Bool {
        guard selection.isValid, access == libraryAccess(in: selection.scope),
              selection.targetLanguageCode == activeLanguageCode else { return false }
        if selection.reviewedRoute != nil || selection.spans.contains(where: { $0.reviewedReference != nil }) {
            guard let route = selection.reviewedRoute, let pack = reviewedScriptPackVersion,
                  let surface = reviewedScriptSurface(for: route) else { return false }
            return surface.allowsSave(selection, activePack: pack)
        }
        if case .classroom = selection.scope, access.ownerID == nil { return false }
        return maySaveContextualSelection?(selection, access) == true
    }

    func reviewedContextualGloss(for selection: ContextualCaptureSelection, access: LibraryAccess?,
                                 reviewed: ReviewedCaptureGloss?) -> ReviewedCaptureGloss? {
        guard let access, canSaveContextualSelection(selection, access: access) else { return nil }
        if selection.reviewedRoute != nil { return reviewedScriptMeaning(for: selection) }
        guard let reviewed, reviewed.attests(selection) else { return nil }
        return reviewed
    }

    func isCaptureSaved(_ draft: CaptureDraft) -> Bool {
        if let selection = draft.contextualSelection {
            guard let access = draft.captureAccess, canSaveContextualSelection(selection, access: access) else { return false }
        }
        return existingCard(matching: draft) != nil
    }

    /// A saved expression leads a short recognition drill. All three prompts
    /// are due in this learner's active deck, so normal grading can schedule them.
    func savedPracticeCard(for draft: CaptureDraft, access: LibraryAccess, now: Date = Date()) -> FeedItem? {
        guard access == personalLibraryAccess, loadError == nil, !draft.needsTranslation,
              draft.captureAccess == nil || draft.captureAccess == access,
              isCaptureSaved(draft), let focus = existingCard(matching: draft),
              focus.englishTranslation == draft.englishTranslation else { return nil }

        let blocked = prerequisiteBlockedConceptIds
        func eligible(_ gap: GapItem) -> Bool {
            !gap.isProbe && !gap.needsTranslation && !gap.isMastered && gap.nextReviewAt <= now
                && (gap.language ?? LanguageOffer.authoredContentLanguageCode) == access.targetLanguageCode
                && (gap.contextualSelection?.scope ?? .personal) == .personal
                && !CaptureBuilder.isSelfGlossed(headword: gap.frenchWord, meaning: gap.englishTranslation)
                && !isPrerequisiteBlocked(gap, blocked: blocked)
        }
        guard eligible(focus) else { return nil }
        var words = LessonScheduler.distractorSides(of: focus.frenchWord)
        var meanings = LessonScheduler.distractorSides(of: focus.englishTranslation)
        guard !words.isEmpty, !meanings.isEmpty else { return nil }
        var cards = [focus]
        for gap in gaps where gap.id != focus.id && eligible(gap) {
            let word = LessonScheduler.distractorSides(of: gap.frenchWord)
            let meaning = LessonScheduler.distractorSides(of: gap.englishTranslation)
            guard !word.isEmpty, !meaning.isEmpty, !LessonScheduler.sidesCollide(words, word),
                  !LessonScheduler.sidesCollide(meanings, meaning) else { continue }
            cards.append(gap)
            words.formUnion(word)
            meanings.formUnion(meaning)
            if cards.count == 3 { break }
        }
        guard cards.count == 3 else { return nil }

        let scheduler = LessonScheduler()
        var rng = LessonRandom(seed: nil)
        let options = Set(cards.map(\.englishTranslation))
        var questions: [FeedMicroItem] = []
        for gap in cards {
            guard let question = scheduler.question(for: gap, kind: .multipleChoice, role: .target,
                                                     pool: cards, optionCount: cards.count, rng: &rng),
                  let item = FeedPractice.microItem(from: question),
                  Set(item.options) == options else { return nil } // Never use fallback distractors.
            questions.append(item)
        }
        let lesson = FeedMicroLesson(conceptId: "", conceptName: "Quick practice",
                                     rule: "Choose the meaning of each word or phrase.",
                                     exampleFrench: nil, exampleEnglish: nil, commonMistake: nil, items: questions)
        return FeedPractice.microItem(lesson, level: focus.cefrLevel, dayKey: dayKey(now), language: currentTargetLanguage)
    }

    private func existingCard(matching draft: CaptureDraft) -> GapItem? {
        if let selection = draft.contextualSelection {
            return savedContextualCard(selection: selection, sense: draft.reviewedGloss?.sense)
        }
        let key = Self.captureKey(draft.frenchWord)
        // Legacy cards were keyed by headword within their personal target record.
        return gaps.first { !$0.isProbe && $0.contextualSelection == nil && Self.captureKey($0.frenchWord) == key }
    }

    private func savedContextualCard(selection: ContextualCaptureSelection, sense: ReviewedSense?) -> GapItem? {
        gaps.first { gap in
            guard isInPersonalLibrary(gap), let original = gap.contextualSelection else { return false }
            if let sense, let saved = gap.reviewedSense {
                return sense.inventoryID == saved.inventoryID && sense.senseID == saved.senseID
            }
            return sense == nil && original.exactlyMatches(selection)
        }
    }

    /// Turn a capture draft into a scheduled, deduped gap. Category, level and
    /// difficulty come from `CaptureBuilder` (gloss detail + source level + the
    /// learner's level); `irtDifficulty` and the FSRS state from the store
    /// factory. A draft with no meaning is saved with `needsTranslation = true`
    /// and an empty `englishTranslation` — never a placeholder string — and is
    /// resolved later by `resolvePendingTranslations(using:)`. A draft that names
    /// a concept the learner has is linked to it directly (content-known, no
    /// confidence); otherwise tagging is queued. Returns what happened so the
    /// surface can say "Saved" / "Already in your deck".
    @discardableResult
    func capture(_ requested: CaptureDraft, currentCue: SourceTextCue? = nil, now: Date = Date()) -> CaptureOutcome {
        var draft = requested
        if let selection = draft.contextualSelection {
            guard let access = draft.captureAccess, canSaveContextualSelection(selection, access: access) else { return .rejected }
            if selection.reviewedRoute != nil, let gloss = draft.reviewedGloss, gloss != reviewedScriptMeaning(for: selection) {
                return .rejected
            }
            if let reviewed = draft.reviewedGloss {
                guard let attested = CaptureBuilder.contextualDraft(selection: selection, access: access,
                    sourceType: draft.sourceType, sourceTab: draft.sourceTab, lookup: .gloss(reviewed.gloss),
                    reviewed: reviewed, sourceLevel: draft.sourceLevel, note: draft.note) else { return .rejected }
                draft = attested
            }
            draft.frenchWord = selection.surfaceForm
            draft.contextSentence = selection.spans.map(\.sourceText).joined(separator: "\n")
        } else if draft.reviewedGloss != nil {
            return .rejected
        }
        if let span = draft.sourceSpan {
            // Use the host's current cue. A pending draft carries its old snapshot.
            guard let currentCue,
                  span.reference.targetLanguage == activeLanguageCode,
                  span.reference.targetLanguage == currentTargetLanguage.code,
                  currentCue.text.utf8.elementsEqual(draft.contextSentence.utf8),
                  let selected = span.text(in: currentCue),
                  selected.utf8.elementsEqual(draft.frenchWord.utf8) else { return .rejected }
            if let existing = gaps.first(where: { !$0.isProbe && $0.originalContext?.sourceSpan == span }) {
                guard existing.originalContext?.sentence.utf8.elementsEqual(currentCue.text.utf8) == true else {
                    return .rejected
                }
                return .duplicate(existing)
            }
        }
        let word = draft.frenchWord.trimmingCharacters(in: .whitespacesAndNewlines)
        // A headword has to be a word or a short phrase: "2030" or "%" picked out
        // of an article body is text, not vocabulary, and a whole paragraph swept
        // up by a long drag in the reader is not a card either — a lesson could
        // only ever ask "What does <paragraph> mean?" and never grade it.
        guard CaptureBuilder.isAcceptableHeadword(word) else { return .rejected }
        // A card also has to have something to ask. A French–English cognate saved
        // with itself as its meaning ("restaurant" → "restaurant") gives the answer
        // away in every format the scheduler can build for it, while still booking
        // FSRS progress and concept evidence — so it is never a card (read-8-2).
        guard !CaptureBuilder.isSelfGlossed(headword: word, meaning: draft.englishTranslation) else { return .rejected }
        if draft.sourceSpan == nil, let existing = existingCard(matching: draft) {
            // A form that two tenses spell the same way is ONE card in a deck
            // keyed by headword, so the conjugation tables ask for the second
            // reading to be folded into the card that already holds it (read-4-2)
            // rather than the page claiming the tense on screen is already saved.
            if draft.contextualSelection == nil, draft.mergeIntoExisting, let extended = extendCard(existing, with: draft) {
                return .saved(extended)
            }
            return .duplicate(existing)
        }

        let level = CaptureBuilder.level(sourceLevel: draft.sourceLevel, learnerLevel: learnerLevel)
        let category = CaptureBuilder.category(explicit: draft.category, partOfSpeech: draft.partOfSpeech,
                                               register: draft.register, frenchWord: word)
        let difficulty = CaptureBuilder.difficulty(explicit: draft.difficulty, level: level,
                                                   learnerLevel: learnerLevel, register: draft.register)
        let note = draft.note.trimmingCharacters(in: .whitespacesAndNewlines)
        let explanation = [draft.explanation.trimmingCharacters(in: .whitespacesAndNewlines),
                           note.isEmpty ? "" : "Note: \(note)"]
            .filter { !$0.isEmpty }.joined(separator: " · ")
        let context = draft.sourceSpan == nil && draft.contextualSelection == nil
            ? draft.contextSentence.trimmingCharacters(in: .whitespacesAndNewlines)
            : draft.contextSentence
        // The example is the gloss's own sentence, else the sentence the word was
        // met in — never the bare term.
        let example = draft.exampleSentence.trimmingCharacters(in: .whitespacesAndNewlines)
        let exampleSentence = example.isEmpty ? context : example
        let exampleTranslation = example.isEmpty ? "" : draft.exampleTranslation
        let translation = draft.needsTranslation ? "" : draft.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines)
        let linked = concept(draft.conceptId)

        var gap = makeCapturedGap(
            frenchWord: word,
            englishTranslation: translation,
            explanation: explanation,
            exampleSentence: exampleSentence,
            exampleTranslation: exampleTranslation,
            pronunciation: draft.pronunciation,
            sourceType: draft.sourceType,
            category: category,
            cefrLevel: level,
            difficulty: difficulty,
            partOfSpeech: draft.partOfSpeech,
            gender: draft.gender,
            article: draft.article,
            baseForm: draft.baseForm,
            register: draft.register,
            relatedWords: draft.relatedWords,
            originalContext: context.isEmpty ? nil : OriginalContext(sentence: context, translation: nil,
                                                                      sourceTab: draft.sourceTab, capturedAt: now,
                                                                      reExposureCount: 0, sourceSpan: draft.sourceSpan),
            conceptId: linked?.id,
            now: now
        )
        gap.needsTranslation = translation.isEmpty
        gap.isTestable = draft.isTestable
        if let span = draft.sourceSpan { gap.language = span.reference.targetLanguage }
        if let selection = draft.contextualSelection {
            gap.contextualSelection = selection
            gap.language = selection.targetLanguageCode
            gap.reviewedSense = draft.reviewedGloss?.sense
        }
        let alternatives = (draft.acceptedAnswers ?? [])
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty && $0 != word }
        gap.acceptedAnswers = alternatives.isEmpty ? nil : alternatives
        if let selection = gap.contextualSelection, gap.reviewedSense != nil,
           let index = gaps.firstIndex(where: {
               $0.needsTranslation && isInPersonalLibrary($0) && $0.contextualSelection?.exactlyMatches(selection) == true
           }) {
            finishContextualCapture(gap, at: index)
            return .saved(gaps[index])
        }
        addGap(gap)
        noteLearnerSave()
        return .saved(gaps.first { $0.id == gap.id } ?? gap)
    }

    /// A newly reviewed lookup may complete an offline save for this exact
    /// selection. Keep the original identity, encounter and review state.
    private func finishContextualCapture(_ resolved: GapItem, at index: Int) {
        gaps[index].englishTranslation = resolved.englishTranslation
        if !resolved.explanation.isEmpty {
            let previous = gaps[index].explanation
            gaps[index].explanation = [resolved.explanation, previous].filter { !$0.isEmpty }.joined(separator: " · ")
        }
        gaps[index].exampleSentence = resolved.exampleSentence
        gaps[index].exampleTranslation = resolved.exampleTranslation
        gaps[index].pronunciation = resolved.pronunciation
        gaps[index].category = resolved.category
        gaps[index].partOfSpeech = resolved.partOfSpeech
        gaps[index].gender = resolved.gender
        gaps[index].article = resolved.article
        gaps[index].baseForm = resolved.baseForm
        gaps[index].register = resolved.register
        gaps[index].relatedWords = resolved.relatedWords
        gaps[index].reviewedSense = resolved.reviewedSense
        gaps[index].needsTranslation = false
        gapsSinceLastLesson += 1
        save()
        tagConcept(for: gaps[index].id)
    }

    /// Fold a second reading of a headword the deck already holds into that card:
    /// the meaning gains the new reading, the explanation the new rule, and the
    /// new phrase becomes an accepted answer. Returns the updated card, or nil
    /// when the card already says all of it (nothing changed).
    private func extendCard(_ existing: GapItem, with draft: CaptureDraft) -> GapItem? {
        guard let idx = gaps.firstIndex(where: { $0.id == existing.id }) else { return nil }
        var changed = false
        if let meaning = ConjugationCard.joinedMeaning(gaps[idx].englishTranslation,
                                                       adding: draft.englishTranslation) {
            gaps[idx].englishTranslation = meaning
            gaps[idx].needsTranslation = meaning.isEmpty
            changed = true
        }
        if let explanation = ConjugationCard.joinedExplanation(gaps[idx].explanation,
                                                              adding: draft.explanation) {
            gaps[idx].explanation = explanation
            changed = true
        }
        var answers = gaps[idx].acceptedAnswers ?? []
        for answer in (draft.acceptedAnswers ?? []).map({ $0.trimmingCharacters(in: .whitespacesAndNewlines) })
        where !answer.isEmpty && answer != gaps[idx].frenchWord && !answers.contains(answer) {
            answers.append(answer)
            changed = true
        }
        // An untagged card adopts the concept this reading names (the same link
        // `capture` makes for a new gap), so the second tense is at least filed
        // somewhere. A card that already names a concept keeps it: one card can
        // only be evidence for one concept.
        if gaps[idx].conceptId == nil, let linked = concept(draft.conceptId) {
            gaps[idx].conceptId = linked.id
            changed = true
        }
        guard changed else { return nil }
        gaps[idx].acceptedAnswers = answers.isEmpty ? nil : answers
        save()
        return gaps[idx]
    }

    // MARK: Pending translations (E4)

    /// Gaps captured without a meaning that still need one.
    var pendingTranslations: [GapItem] {
        gaps.filter { $0.needsTranslation && !$0.isProbe }
    }

    /// Fill a pending gap in from a real gloss: meaning, example (when it had
    /// none), pronunciation and dictionary detail. A gloss with no meaning is
    /// ignored. Once the gap has English the tagger has something to work with,
    /// so tagging is queued if it is still untagged. Returns true when the gap is
    /// no longer pending — filled in, or dropped as self-glossed (below).
    @discardableResult
    func applyResolvedTranslation(gapId: String, gloss: WordGloss) -> Bool {
        guard gloss.isUsable,
              let idx = gaps.firstIndex(where: { $0.id == gapId && $0.needsTranslation && $0.contextualSelection == nil })
        else { return false }
        // The meaning came back as the headword itself ("situation" → "situation").
        // `capture` refuses such a draft outright and the save buttons grey out for
        // it (read-8-2), but a word saved offline is only glossed later — and a live
        // French feed is full of cognates the reader offers as taps. Every format a
        // lesson could build from the finished card would hand the answer over while
        // still booking FSRS progress and concept evidence, so the card is dropped
        // rather than completed; leaving it pending would only have every later
        // batch look the same word up again, for ever (read-9-1).
        guard !CaptureBuilder.isSelfGlossed(headword: gaps[idx].frenchWord, meaning: gloss.translation) else {
            gaps.remove(at: idx)
            translationAttempts[gapId] = nil
            save()
            return true
        }
        gaps[idx].englishTranslation = gloss.translation.trimmingCharacters(in: .whitespacesAndNewlines)
        gaps[idx].needsTranslation = false
        // It is askable material now, so it joins the lesson-trigger count it was
        // deliberately kept out of at capture (read-9-5).
        gapsSinceLastLesson += 1
        if gaps[idx].explanation.isEmpty || gaps[idx].explanation.hasPrefix("Note:") {
            let note = gaps[idx].explanation
            gaps[idx].explanation = [gloss.explanation, note].filter { !$0.isEmpty }.joined(separator: " · ")
        }
        if !gloss.example.isEmpty, gaps[idx].exampleSentence.isEmpty || gaps[idx].exampleSentence == gaps[idx].originalContext?.sentence {
            gaps[idx].exampleSentence = gloss.example
            gaps[idx].exampleTranslation = gloss.exampleTranslation
        }
        if gaps[idx].pronunciation == nil, !gloss.pronunciation.isEmpty { gaps[idx].pronunciation = gloss.pronunciation }
        if gaps[idx].partOfSpeech == nil, !gloss.partOfSpeech.isEmpty { gaps[idx].partOfSpeech = gloss.partOfSpeech }
        if gaps[idx].gender == nil, !gloss.gender.isEmpty { gaps[idx].gender = gloss.gender }
        if gaps[idx].article == nil, !gloss.article.isEmpty { gaps[idx].article = gloss.article }
        if gaps[idx].baseForm == nil, !gloss.baseForm.isEmpty { gaps[idx].baseForm = gloss.baseForm }
        if gaps[idx].register == nil, !gloss.register.isEmpty { gaps[idx].register = gloss.register }
        if gaps[idx].relatedWords == nil, !gloss.relatedWords.isEmpty { gaps[idx].relatedWords = gloss.relatedWords }
        // The category may have been a guess without dictionary detail; re-derive
        // from what the gloss says (an explicit concept link keeps its category).
        if gaps[idx].conceptId == nil {
            gaps[idx].category = CaptureBuilder.category(explicit: nil, partOfSpeech: gaps[idx].partOfSpeech,
                                                         register: gaps[idx].register, frenchWord: gaps[idx].frenchWord)
        }
        save()
        tagConcept(for: gapId)
        return true
    }

    /// Retry the pending captures now that a lookup has just succeeded (so the
    /// network is evidently reachable). At most `limit` gaps per pass, least-tried
    /// first and oldest first within that. The pass stops early ONLY when the
    /// device is offline or the build has no key — nothing else could succeed
    /// either. A per-term `.serviceError` (or a gloss that came back without a
    /// meaning) is counted against that gap and skipped, so one word the service
    /// cannot parse never blocks every other word saved offline —
    /// `Tuning.pendingTranslationFailureStreak` failures in a row do end the pass,
    /// because that is the service being down rather than one odd word. Returns how
    /// many left the queue (a word whose meaning turns out to be the word itself is
    /// dropped, not filled in — see `applyResolvedTranslation`). `resolver` is
    /// `TranslationService.lookup` in the app and a fake in tests.
    @discardableResult
    func resolvePendingTranslations(using resolver: (String, String) async -> GlossLookup,
                                    limit: Int = Tuning.pendingTranslationBatch) async -> Int {
        guard !isResolvingTranslations else { return 0 }
        isResolvingTranslations = true
        defer { isResolvingTranslations = false }
        let access = personalLibraryAccess
        // The original contextual source may be private, synthetic or in a
        // different language than the legacy French lookup supports.
        let batch = pendingTranslations.filter { $0.contextualSelection == nil }
            .sorted { a, b in
                let ta = translationAttempts[a.id] ?? 0, tb = translationAttempts[b.id] ?? 0
                if ta != tb { return ta < tb }
                return a.createdAt < b.createdAt
            }
            .prefix(max(0, limit))
        var resolved = 0
        var failureStreak = 0
        for gap in batch {
            let context = gap.originalContext?.sentence ?? ""
            let lookup = await resolver(gap.frenchWord, context)
            guard access == personalLibraryAccess else { return resolved }
            switch lookup {
            case .gloss(let g):
                if applyResolvedTranslation(gapId: gap.id, gloss: g) {
                    resolved += 1
                    failureStreak = 0
                    translationAttempts[gap.id] = nil
                } else {
                    failureStreak += 1
                    translationAttempts[gap.id, default: 0] += 1
                }
            case .unavailable(let failure):
                // Offline / no key: the rest of the batch would fail the same way.
                guard failure == .serviceError else { return resolved }
                // This one term failed. Note it so it goes last next time, and
                // carry on with the words behind it.
                failureStreak += 1
                translationAttempts[gap.id, default: 0] += 1
            }
            // Several in a row is the service being down, not one odd word.
            if failureStreak >= Tuning.pendingTranslationFailureStreak { return resolved }
        }
        return resolved
    }
}

extension AppStore {
    // MARK: Package E-talk — converse / speaking store methods

    /// Minutes practiced in a modality over the last `Tuning.speakStatsWindowDays`
    /// days, today included (the Speak header's "this week").
    func minutesThisWeek(_ modality: LearningModality, now: Date = Date()) -> Int {
        let days = max(1, Tuning.speakStatsWindowDays)
        var total = 0
        for offset in 0..<days {
            guard let day = calendar.date(byAdding: .day, value: -offset, to: now) else { continue }
            total += activityProgress["\(dayKey(day))|\(modality.rawValue)"] ?? 0
        }
        return total
    }

    /// What one round of speaking feedback left behind (E13).
    nonisolated struct SpeakFeedbackOutcome: Equatable {
        /// Gaps newly saved to the deck (the corrected line and/or the natural phrasing).
        var savedGaps: [GapItem] = []
        /// Planned gaps that were already in the deck (nothing re-added).
        var duplicateCount: Int = 0
        /// Concepts that received a miss. Every one of them KEEPS that evidence,
        /// whether or not the app has anything to teach for it yet.
        var missedConceptIds: [String] = []
        /// The misses the recap may actually name — those the app has material for
        /// (`AppStore.hasTeachableMaterial`). A concept whose band is not authored yet
        /// would otherwise be announced as something to "work on" with no lesson,
        /// probe or card behind it: a diagnosed weakness the learner cannot act on
        /// (store-6-3). The evidence above is kept for the day its content lands.
        var surfacedMissedConceptIds: [String] = []
        /// Concepts that received a hit.
        var strongConceptIds: [String] = []
        /// The hits the result may name ("Solid:"), filtered like the misses: a
        /// concept with no material is never announced (talkmedia-10-7).
        var surfacedStrongConceptIds: [String] = []
        /// True when what was saved is the part of the correction that changed,
        /// not the whole corrected line (it was too long for a card).
        var shortened: Bool = false
        /// True when there was a correction but none of it was card-sized.
        var tooLongToSave: Bool = false
        /// True when this was the same answer as the last round: nothing was
        /// recorded a second time (talkmedia-4-4).
        var repeatedSubmission: Bool = false

        var savedCount: Int { savedGaps.count }
        var recordedEvidence: Bool { !missedConceptIds.isEmpty || !strongConceptIds.isEmpty }
    }

    /// The note a speaking gap carries: the feedback's explanation plus the
    /// prompt the learner was answering, so the card keeps why the phrase exists.
    nonisolated static func speakGapExplanation(_ explanation: String, promptText: String) -> String {
        let prompt = promptText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !prompt.isEmpty else { return explanation }
        return explanation.isEmpty ? "Prompt: \(prompt)" : "\(explanation) · Prompt: \(prompt)"
    }

    /// Speaking feedback → deck and evidence (E13): the corrected and the natural
    /// phrasing become gaps through the capture factory (deduped on the headword),
    /// carrying the English the feedback supplied — or waiting for a translation
    /// when it gave none, never an empty answer that is treated as a meaning. The
    /// corrected gap starts with the miss the learner just made, the prompt they
    /// were answering is kept on the card, and every concept the feedback names —
    /// validated against the taxonomy by the parser — gets speaking evidence. The
    /// learner's own unchanged line is never saved. A correction too long to be a
    /// card is reduced to the part it changed, or dropped (talkmedia-4-1), and the
    /// same answer submitted twice in a row is recorded once (talkmedia-4-4).
    @discardableResult
    func recordSpeakFeedback(original: String, feedback: SpeakFeedback, promptText: String,
                             now: Date = Date()) -> SpeakFeedbackOutcome {
        var outcome = SpeakFeedbackOutcome()
        // One attempt is one attempt: pressing "Get feedback" again on text that
        // was just graded would book a second lapse on the same card and a second
        // miss on every concept the feedback named.
        let key = "\(Self.captureKey(original))|\(Self.captureKey(feedback.corrected))"
        if key == lastSpeakFeedbackKey, let last = lastSpeakFeedbackAt,
           now.timeIntervalSince(last) < Tuning.speakFeedbackRepeatWindow {
            outcome.repeatedSubmission = true
            return outcome
        }
        lastSpeakFeedbackKey = key
        lastSpeakFeedbackAt = now
        // A speaking prompt answered is a learning action: the day counts (pass 2).
        recordLearningActivity(now: now)
        // The plan links a card to a concept only when the feedback named exactly
        // one, so it reads the concepts the taxonomy knows (talkmedia-10-2).
        var known = feedback
        known.mistakeConceptIds = feedback.mistakeConceptIds.filter { concept($0) != nil }
        let plan = SpeakGapPlan.plan(original: original, feedback: known)
        // No correction, no slip: a mistake concept named beside the learner's own
        // line returned unchanged (punctuation and casing aside) books no miss and
        // is not announced — Converse's rule for the same line (talkmedia-11-2,
        // talkmedia-10-3). It is not counted as a strength either.
        let namedMistakes = known.mistakeConceptIds
        if !plan.hasCorrection { known.mistakeConceptIds = [] }
        let specs = plan.specs
        outcome.shortened = plan.shortened
        outcome.tooLongToSave = plan.tooLongToSave
        // One slip is one miss on its concept (talkmedia-10-2). Each corrected
        // card still records its lapse, but only the first booking on a concept
        // carries concept evidence; the direct evidence below skips a concept a
        // card already booked. Converse books the same slip once, too.
        var bookedConcepts = Set<String>()
        func bookMiss(onGap gapId: String) {
            let conceptId = gaps.first(where: { $0.id == gapId })?.conceptId
            let firstForConcept = conceptId.map { bookedConcepts.insert($0).inserted } ?? true
            recordAnswer(gapId: gapId, correct: false, format: .speaking, firstTry: true,
                         conceptWeight: firstForConcept ? 1 : 0, now: now)
        }
        for spec in specs {
            if let existing = existingTalkGap(forPhrase: spec.french) {   // talkmedia-11-5
                outcome.duplicateCount += 1
                if spec.kind == .corrected {
                    bookMiss(onGap: existing.id)
                }
                continue
            }
            let linked = concept(spec.conceptId)
            let english = spec.english.trimmingCharacters(in: .whitespacesAndNewlines)
            var gap = makeCapturedGap(
                frenchWord: spec.french,
                englishTranslation: english,
                explanation: Self.speakGapExplanation(spec.explanation, promptText: promptText),
                exampleSentence: spec.french,
                exampleTranslation: english,
                sourceType: .speech,
                category: linked?.category ?? .phrasing,
                cefrLevel: linked?.cefrLevel,
                originalContext: OriginalContext(sentence: spec.originalFrench, translation: nil, sourceTab: "speak",
                                                 capturedAt: now, reExposureCount: 0,
                                                 isLearnerAuthored: true),
                conceptId: linked?.id,
                now: now
            )
            gap.needsTranslation = english.isEmpty
            guard captureGap(gap) else { outcome.duplicateCount += 1; continue }
            if spec.kind == .corrected {
                bookMiss(onGap: gap.id)
            }
            if let saved = gaps.first(where: { $0.id == gap.id }) { outcome.savedGaps.append(saved) }
        }
        for id in known.mistakeConceptIds {
            if !bookedConcepts.contains(id) {
                recordSpeakingEvidence(conceptId: id, correct: false, now: now)
            }
            outcome.missedConceptIds.append(id)
            // Recorded either way; only announced when there is something behind it
            // (store-6-3).
            if hasTeachableMaterial(id, now: now) { outcome.surfacedMissedConceptIds.append(id) }
        }
        for id in feedback.strongConceptIds where concept(id) != nil && !namedMistakes.contains(id) {
            recordSpeakingEvidence(conceptId: id, correct: true, now: now)
            outcome.strongConceptIds.append(id)
            // A strength is announced on the same terms as a miss: only when the
            // app has material behind it (store-6-3, talkmedia-10-7).
            if hasTeachableMaterial(id, now: now) { outcome.surfacedStrongConceptIds.append(id) }
        }
        if !specs.isEmpty || outcome.recordedEvidence { save() }
        return outcome
    }

    /// Every tutor correction from a Converse call, saved as the CORRECTED line
    /// with the slip recorded against it (E10). Returns, per correction id, what
    /// the deck did with it — `.saved` for a new card, `.duplicate` for one it
    /// already held — so the recap says "Saved to your deck" only when something
    /// was actually added (talkmedia-7-2). A correction nothing card-sized
    /// survived is absent from the result.
    @discardableResult
    func recordConverseCorrections(_ corrections: [ConverseCorrection], now: Date = Date()) -> [UUID: CaptureOutcome] {
        var result: [UUID: CaptureOutcome] = [:]
        for correction in corrections {
            let outcome = applyConverseCorrection(
                originalFrench: correction.originalFrench,
                correctedFrench: correction.correctedFrench,
                explanation: correction.explanation,
                conceptId: correction.conceptId,
                englishTranslation: correction.englishTranslation,
                now: now
            )
            if outcome != .rejected { result[correction.id] = outcome }
        }
        if !result.isEmpty { save() }
        return result
    }

    /// A tutor line from a Converse call saved as said (E9). English may be empty
    /// (older reply shape) — then the gap waits for a translation rather than
    /// carrying a placeholder. Returns false when the phrase was already in the
    /// deck, or when the line is not card-sized: a three-sentence tutor greeting
    /// is text, not a card, and the recap says so instead of offering it
    /// (talkmedia-4-1).
    @discardableResult
    func captureConversePhrase(french: String, english: String, scenarioTitle: String, now: Date = Date()) -> Bool {
        let phrase = french.trimmingCharacters(in: .whitespacesAndNewlines)
        let translation = english.trimmingCharacters(in: .whitespacesAndNewlines)
        // A production surface, so the stricter rule: this is a line the learner is
        // meant to say back, and a tutor turn made of several sentences is several
        // expressions rather than one card (talkmedia-4-1 / talkmedia-6-1).
        guard !phrase.isEmpty, CaptureBuilder.isShortPhrase(phrase) else { return false }
        // Already held, punctuation aside (talkmedia-11-5).
        guard existingTalkGap(forPhrase: phrase) == nil else { return false }
        var gap = makeCapturedGap(
            frenchWord: phrase,
            englishTranslation: translation,
            explanation: "Phrase from your “\(scenarioTitle)” conversation.",
            exampleSentence: phrase,
            exampleTranslation: translation,
            sourceType: .speech,
            category: .phrasing,
            originalContext: OriginalContext(sentence: phrase, translation: translation.isEmpty ? nil : translation,
                                             sourceTab: "converse", capturedAt: now, reExposureCount: 0),
            now: now
        )
        gap.needsTranslation = translation.isEmpty
        guard captureGap(gap) else { return false }
        noteLearnerSave()
        save()
        return true
    }
}

extension AppStore {
    // MARK: Package E-media — listening / watching store methods

    /// What a hold-to-capture on a dialogue left behind (E8).
    nonisolated struct ListeningCaptureOutcome: Equatable {
        /// Gaps newly saved, one per dialogue line.
        var savedGaps: [GapItem] = []
        /// Lines that were already in the deck (nothing re-added).
        var duplicateCount: Int = 0

        var savedCount: Int { savedGaps.count }
    }

    /// Save ONE dialogue line as a gap (E8 / E7): the turn's own French as the
    /// headword, the turn's own English as the translation, `.phrasing`, the
    /// dialogue's level as the gap's level and the difficulty relative to the
    /// learner from `CaptureBuilder`. Built through the capture factory so it
    /// starts scheduled, and deduped on the headword by `captureGap`.
    ///
    /// A line that is not card-sized is refused, exactly as every other capture
    /// path refuses one (`CaptureBuilder.isAcceptableHeadword`): a sixteen-word
    /// turn saved as a gap comes back as "Translate to French: …" against the
    /// whole line, which the learner cannot answer (talkmedia-5-1).
    @discardableResult
    func captureListeningTurn(_ spec: ListeningCaptureSpec, from item: ListeningItem, now: Date = Date()) -> CaptureOutcome {
        let french = spec.french.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !french.isEmpty, CaptureBuilder.isAcceptableHeadword(french) else { return .rejected }
        if let existing = existingGap(forWord: french) { return .duplicate(existing) }
        let english = spec.english.trimmingCharacters(in: .whitespacesAndNewlines)
        let level = item.difficulty.captureLevel
        let difficulty = CaptureBuilder.difficulty(explicit: nil, level: level, learnerLevel: learnerLevel, register: nil)
        var gap = makeCapturedGap(
            frenchWord: french,
            englishTranslation: english,
            explanation: ListeningCapture.explanation(for: item),
            exampleSentence: french,
            exampleTranslation: english,
            sourceType: .listening,
            category: .phrasing,
            cefrLevel: level,
            difficulty: difficulty,
            originalContext: OriginalContext(sentence: french, translation: english.isEmpty ? nil : english,
                                             sourceTab: "listen", capturedAt: now, reExposureCount: 0),
            now: now
        )
        gap.needsTranslation = english.isEmpty
        guard captureGap(gap) else {
            return existingGap(forWord: french).map { .duplicate($0) } ?? .rejected
        }
        noteLearnerSave()
        return .saved(gaps.first { $0.id == gap.id } ?? gap)
    }

    /// Save every line of a hold-to-capture selection, one gap per turn — never a
    /// joined passage (E8). Persists once at the end.
    @discardableResult
    func captureListeningTurns(_ specs: [ListeningCaptureSpec], from item: ListeningItem, now: Date = Date()) -> ListeningCaptureOutcome {
        var outcome = ListeningCaptureOutcome()
        for spec in specs {
            switch captureListeningTurn(spec, from: item, now: now) {
            case .saved(let gap): outcome.savedGaps.append(gap)
            case .duplicate: outcome.duplicateCount += 1
            case .rejected: break
            }
        }
        if !outcome.savedGaps.isEmpty { save() }
        return outcome
    }
}

// MARK: - Lesson completion: continue the day (UX-05)

/// What the completion screen says about the day, read off the SAME data Home's
/// daily target and streak use, so the two screens cannot disagree. Wording is
/// `LessonCopy`; this is only the numbers and the one decision (offer a next lesson).
nonisolated struct NextLessonOffer: Hashable {
    /// Lessons completed (not abandoned) today — Home's `lessonsCompletedToday`.
    var lessonsToday: Int
    /// Pass 2: there is no daily lesson target, so this is always 0. Kept so the
    /// completion screen compiles until it reads `HomeCopy.lessonDayLine` instead.
    var target: Int
    /// Whether the lesson that just ended counted toward today.
    var counted: Bool
    /// Home's flame number (`currentStreak`).
    var streak: Int
    /// Today already holds a correct answer, so it counts toward the streak.
    var practisedToday: Bool
    /// Today joined the streak during this lesson: the one celebratory beat.
    var streakTickedThisLesson: Bool
    /// A "Next lesson" button is offered: the selector has something to teach (pass 2:
    /// never held back by a daily target).
    var nextAvailable: Bool

    /// The completion screen celebrates exactly when the streak ticked.
    var celebrates: Bool { streakTickedThisLesson && practisedToday && streak >= 1 }
}

extension AppStore {
    /// Today's lesson target. Pass 2 removed daily goals: always 0.
    func todaysLessonTarget(now: Date = Date()) -> Int { 0 }

    /// The completion screen's day line, streak line and "Next lesson" decision.
    /// `practisedBeforeLesson` is `practisedOn(now)` read when the lesson started,
    /// so the streak beat fires only for the lesson that actually added today.
    func nextLessonOffer(counted: Bool, practisedBeforeLesson: Bool, now: Date = Date()) -> NextLessonOffer {
        let done = lessonsCompleted(on: now)
        let practised = practisedOn(now)
        let hasMore = !LessonPipeline(store: self).preview(.smart(now: now)).isEmpty
        return NextLessonOffer(lessonsToday: done, target: todaysLessonTarget(now: now), counted: counted,
                               streak: currentStreak(now: now), practisedToday: practised,
                               streakTickedThisLesson: practised && !practisedBeforeLesson,
                               nextAvailable: hasMore)
    }
}

// MARK: - Home surfaces and onboarding decisions (UX-06, UX-07, UX-14, UX-15)

/// What Home shows, decided here so the view only renders it (UX-07, UX-15).
/// Read ONCE per Home render: every field is computed up front.
nonisolated struct HomeSurfaces: Hashable {
    /// The modalities whose entry points are closed right now (`!canOpen`). Home
    /// shows no padlocks, in Foundation or after it (UX-07): every closed entry
    /// point (Explore cards, the reading card, Resources) is left out, and the ONE
    /// `nextUnlock` line stands for all of them. Reading opening therefore never
    /// brings back a row of locked cards at once.
    var lockedModalities: Set<LearningModality>
    /// The one "Next unlock" line: "Next unlock: Reading — 3 of 12 skills" in
    /// Foundation, "Next unlock: Listening & Speaking — 8 of 15 min of Reading"
    /// after it. Nil when nothing is locked, or when the plan already names the way
    /// in (its unlock row or its governor headline).
    var nextUnlock: String?
    /// The Foundation card's line while the retention governor is active: what
    /// today's lessons do about it. Nil outside Foundation or without the governor.
    var foundationFocusNote: String?
    /// The "due now" framing shows only once any card has been reviewed: before
    /// that the due number is the freshly seeded batch, not a backlog (UX-15).
    /// Home, the Learn card and My words all follow this one flag.
    var showsDueCount: Bool
    /// No lesson has been played yet: the header names the first lesson (UX-15).
    var firstLessonPending: Bool

    /// Whether an entry point gated on `modality` is on Home at all. Ungated
    /// entries (nil) always are; a gated one only while it can be opened.
    func shows(_ modality: LearningModality?) -> Bool {
        guard let modality else { return true }
        return !lockedModalities.contains(modality)
    }
}

extension AppStore {
    /// True once any learner-facing card has been answered at least once, mastered
    /// ones included (probes never count). The seeded Foundation batch is all new.
    var hasReviewedAnyCard: Bool {
        gaps.contains { !$0.isProbe && !$0.isNew }
    }

    /// The ONE rule for calling queued cards "due" (UX-15): only once any card has
    /// been reviewed. Home's chip, the Learn card, My words and the Progress map read it.
    var showsDueCount: Bool { hasReviewedAnyCard }

    /// No lesson has been played yet — `sessionIndex` counts every lesson that
    /// recorded an answer, and it is monotonic and never pruned.
    var isFirstLessonPending: Bool { sessionIndex == 0 }

    /// Whether `concept` has already been the spine of a lesson. The Foundation
    /// call to action says "Continue" only then, and "Start" for one never taught.
    func hasStartedLesson(on concept: Concept) -> Bool {
        !isFirstLessonPending && concept.lastTaughtSession != nil
    }

    /// Home's surfaces, read off the gate (`canOpen`), the Foundation track and
    /// the review history.
    var homeSurfaces: HomeSurfaces {
        let inFoundation = isInFoundation
        let nextUnlock: String?
        if Tuning.modulesOpenFromStart {
            nextUnlock = nil            // pass 2: nothing is locked, so there is no "next unlock"
        } else if inFoundation {
            let progress = foundationProgress()
            nextUnlock = ReadinessCopy.nextUnlockLine(readingReadiness: readiness(for: .reading),
                                                      done: progress.done, target: progress.target,
                                                      readingHeldByGovernor: isReadingHeldByGovernor)
        } else {
            nextUnlock = nextUnlockAfterFoundation
        }
        return HomeSurfaces(
            lockedModalities: Set(LearningModality.allCases.filter { !canOpen($0) }),
            nextUnlock: nextUnlock,
            foundationFocusNote: inFoundation && isGovernorActive ? ReadinessCopy.governorConsolidating : nil,
            showsDueCount: showsDueCount,
            firstLessonPending: isFirstLessonPending
        )
    }

    /// The "Next unlock" line once Reading is open: the activities still locked and
    /// the one condition that opens them. Nil when the day's plan already names it
    /// (`DailyPlanEngine`): with every chosen activity locked the plan leads with
    /// its "Start with Reading … opens X" row, and with the governor active its
    /// rationale is the governor headline for the chosen locked activities.
    private var nextUnlockAfterFoundation: String? {
        let locked = LearningModality.allCases.filter { readiness(for: $0) != .unlocked }
        guard !locked.isEmpty else { return nil }
        let prefs = preferences ?? .default
        let chosenOpen = LearningModality.allCases.contains {
            prefs.modalities.contains($0) && readiness(for: $0) == .unlocked
        }
        if !lockedChosenModalities.isEmpty && (isGovernorActive || !chosenOpen) { return nil }
        return ReadinessCopy.nextUnlockLine(lockedAfterReading: locked, readingMinutes: totalMinutes(.reading),
                                            governorActive: isGovernorActive)
    }

    /// Ask for the daily-practice preferences now (UX-06)? Never while the learner
    /// is in Foundation — every activity is locked and the day is paced in lessons
    /// whatever the budget (`DailyPlanEngine`), so the defaults stand — and asked
    /// ONCE, when Reading opens. "Asked" is persisted as the answer itself: the
    /// onboarding screen's only exit is saving (`PreferencesView`), which stores
    /// and syncs `preferences`. Held while a lesson is open (Reading opens at a
    /// lesson's end) so the prompt follows the lesson instead of fighting its cover,
    /// and while Home has any sheet or cover of its own up, so it waits for that
    /// to close rather than collide with it.
    var shouldAskPreferences: Bool {
        hasCompletedAssessment && loadError == nil && !hasSetPreferences
            && !isInFoundation && !isLessonInProgress && !isHomePresenting
    }

    /// The onboarding preferences screen's intro line. "You've unlocked Reading"
    /// is only true for a learner who got there through lessons; a record whose
    /// Reading is open before any lesson was played (a retake on a record that
    /// already clears the bar, or one restored without preferences) is told that
    /// its level opens Reading instead.
    var preferencesAskIntro: String {
        isFirstLessonPending ? HomeCopy.preferencesPlacedIntro : HomeCopy.preferencesAskIntro
    }

    /// Whether the first-run placement is the root screen (UX-14). Never decided
    /// while the account reconcile is in flight — a learner who placed on another
    /// device must not be asked again — but once it is on screen
    /// (`alreadyShowing`) a reconcile starting mid-placement does not pull Home in
    /// under the learner. A reconciled record that already placed ends it.
    func showsFirstRunPlacement(reconciling: Bool, alreadyShowing: Bool) -> Bool {
        guard !hasCompletedAssessment, loadError == nil else { return false }
        return alreadyShowing || !reconciling
    }
}

// MARK: - Pass 2 rules: languages, guest, placement choice, level-up (redesign pass 2)

extension AppStore {
    // MARK: Languages

    /// The pair the app runs on: the chosen one, or English → French before any choice.
    var currentLanguagePair: LanguagePair { languagePair ?? .default }

    /// Onboarding has the two languages. A learner placed before pass 2 had no
    /// language step and only one pair ever existed, so a placed record counts.
    var hasChosenLanguages: Bool { languagePair != nil || hasCompletedAssessment }

    /// Store the onboarding choice. Returns false (and stores nothing) for a pair
    /// that is not on offer — a "Coming soon" language can never be saved.
    @discardableResult
    func chooseLanguages(native: AppLanguage, target: AppLanguage) -> Bool {
        chooseLanguages(native: native, targetCode: target.code)
    }

    @discardableResult
    func chooseLanguages(native: AppLanguage, targetCode: String) -> Bool {
        guard let code = TargetLanguageProfile.normalizedCode(targetCode),
              native.isAvailableAsNative, native.code != code, targetAdmission(code: code).available,
              adoptChosenTargetLanguage(code) else { return false }
        languagePair = LanguagePair(native: native, targetCode: code)
        switchFeedTasteToCurrentLanguage()   // FE-21: each target language keeps its own taste
        // A device choice, not learner progress: it never bumps the sync clock.
        save(pushToCloud: false)
        return true
    }

    // MARK: Guest

    /// No account on this device: never signed in, or signed out on purpose. A
    /// session that ended on its own keeps its account (`lastSignedInUserId`), so
    /// that learner is never treated as a guest.
    var isGuest: Bool { lastSignedInUserId == nil }

    /// A deliberate save (a word, a clip, a phrase) happened. Wave 5 (first open): saving never
    /// asks for an account any more; it keeps working signed out, and the save is already on the
    /// device (first sign-in migrates it, `GuestMigration.swift`). The ask comes after about a
    /// minute of active scrolling instead (`SignUpPrompt.swift`, `raiseAccountPrompt`). Kept as the
    /// one place a deliberate save is noted.
    func noteLearnerSave() {}

    /// Wave 5: put "Create an account to save your progress" on screen for a guest (the feed calls
    /// this when `SignUpPromptPolicy` says the ask is due). The UI calls `acknowledgeAccountPrompt()`.
    func raiseAccountPrompt() {
        guard isGuest else { return }
        needsAccount = true
    }

    /// The UI showed (or dismissed) the account ask.
    func acknowledgeAccountPrompt() {
        needsAccount = false
    }

    // MARK: Placement choice (after the account)

    /// Offer "Take a placement test" or "Let Okiri figure it out": the learner has
    /// an account and has not placed yet.
    var needsPlacementChoice: Bool {
        !isGuest && !hasCompletedAssessment && loadError == nil
    }

    private var bundledPlacementIdentity: PlacementPackIdentity? {
        if let pack = activePack { return pack.placementIdentity }   // Codex integration: the language's own pack
        guard activeLanguageHasAuthoredContent else { return nil }
        // These assets are shipped together and cannot change during the running build.
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "local"
        return PlacementPackIdentity(languageCode: activeLanguageCode, variety: "standard-european",
                                     revision: "bundled-foundation-\(build)")
    }

    private func authorizedPlacementInput() -> PlacementInput? {
        guard let config = languageConfig(code: activeLanguageCode),
              let input = placementInventory?(activeLanguageCode),
              input.identity.languageCode == activeLanguageCode,
              !input.identity.variety.isEmpty, !input.identity.revision.isEmpty,
              config.allowedVarieties.isEmpty || config.allowedVarieties.contains(input.identity.variety)
        else { return nil }
        return input
    }

    private var currentPlacementPackIdentity: PlacementPackIdentity? {
        if placementInventory != nil { return authorizedPlacementInput()?.identity }
        return bundledPlacementIdentity
    }

    private func currentPlacementInput() -> PlacementInput? {
        if placementInventory != nil { return authorizedPlacementInput() }
        if let pack = activePack { return pack.placementInput }   // Codex integration: the language's own pack
        guard let identity = bundledPlacementIdentity else { return nil }
        let taxonomy = ConceptTaxonomy.seed()
        let probes = taxonomy.reduce(into: [String: [FoundationProbeContent]]()) { $0[$1.id] = probeContent($1.id) }
        let items = taxonomy.reduce(into: [String: [FoundationItemContent]]()) { $0[$1.id] = FoundationContentLoader.items(for: $1.id) }
        return PlacementInput(identity: identity, concepts: taxonomy, baseConceptIds: ConceptTaxonomy.baseConceptIds,
                              probes: probes, items: items, usesBundledFallback: true)
    }

    var canTakePlacementTest: Bool { currentPlacementPackIdentity != nil }

    func makePlacementTest(seed: UInt64? = nil) -> PlacementEngine {
        let input = currentPlacementInput()
        let bank = input.map { snapshot in
            AssessmentService.placementBank(concepts: snapshot.concepts,
                                            targetLanguageCode: snapshot.identity.languageCode,
                                            includeBundledFallback: snapshot.usesBundledFallback,
                                            probes: { (snapshot.probes[$0] ?? []).filter(\.isUsable) })
        } ?? []
        return PlacementEngine(bank: bank, seed: seed, targetLanguageCode: activeLanguageCode,
                               activation: learnerActivation, input: input)
    }

    @discardableResult
    func recordPlacementAnswer(_ question: AssessmentQuestion, correct: Bool, in engine: inout PlacementEngine) -> Bool {
        guard let activation = engine.activation, isCurrentActivation(activation),
              let identity = engine.packIdentity, identity == currentPlacementPackIdentity else { return false }
        let count = engine.asked.count
        engine.record(question, correct: correct)
        return engine.asked.count > count
    }

    /// Apply a finished placement only while the captured activation and pack are eligible.
    func applyPlacementTest(_ result: PlacementResult, now: Date = Date()) {
        guard let activation = result.activation, isCurrentActivation(activation),
              result.isDeclaredBeginner || result.packIdentity != nil else { return }
        applyPlacement(result, isFirstRun: !hasCompletedAssessment, now: now)
        // A taken test supersedes the no-test estimate: its evidence is the record now.
        if !result.isDeclaredBeginner, hasStartedContinuousPlacement {
            continuousPlacement.discard(learner: speakEvidenceLearner)
        }
    }

    var hasStartedContinuousPlacement: Bool {
        continuousPlacement.hasStarted(learner: speakEvidenceLearner, languageCode: activeLanguageCode)
    }

    var continuousPlacementDeadline: Date? {
        guard hasCompletedAssessment, loadError == nil, let pack = currentPlacementPackIdentity else { return nil }
        return continuousPlacement.pendingDeadline(for: continuousPlacementScope(variety: pack.variety))
    }

    /// "Let Okiri figure it out". The learner is placed exactly as a declared
    /// beginner (Foundation at A1, `hasCompletedAssessment`), so every surface
    /// that waits for placement — Home, Profile, ListenView's "easiest first",
    /// CloudSync — treats them as placed from the first tap. On top of that
    /// placement the continuous estimator starts listening to eligible graded
    /// lesson answers; once it commits a starting point above the placed level,
    /// `commitContinuousStartingPoint` raises the level (never lowers it, D8).
    /// A learner already placed by a test keeps their placement and gets no ledger.
    func startContinuousPlacement(now: Date = Date()) {
        guard loadError == nil else { return }
        if !hasStartedContinuousPlacement {
            guard !hasCompletedAssessment else { return }
            placeAsDeclaredBeginner(now: now)
            guard hasCompletedAssessment else { return }
        }
        let variety = currentPlacementPackIdentity?.variety
            ?? languageConfig(code: activeLanguageCode)?.allowedVarieties.first ?? ""
        activateContinuousPlacement(variety: variety)
        continuousPlacement.start(now: now)
    }

    /// The estimate's first committed starting point, applied to the placed
    /// record once. It only raises the level and ability (the declared-beginner
    /// floor is A1); it never touches certified mastery.
    @discardableResult
    func commitContinuousStartingPoint(now: Date = Date()) -> CEFRLevel? {
        guard hasStartedContinuousPlacement, hasCompletedAssessment, loadError == nil,
              let band = continuousPlacementStartingPoint(now: now) else { return nil }
        if band.order > assessedLevel.order {
            assessedLevel = band
            abilityTheta = max(abilityTheta, theta(for: band))
            save()
        }
        return band
    }

    private func continuousPlacementScope(variety: String) -> ContinuousPlacementScope {
        ContinuousPlacementScope(learner: speakEvidenceLearner, workspace: .personal,
                                 languageCode: activeLanguageCode, variety: variety)
    }

    private func activateContinuousPlacement(variety: String) {
        continuousPlacement.activate(continuousPlacementScope(variety: variety), epoch: learnerActivation.epoch)
    }

    /// Existing Personal lesson entry point. Only exact authored, first-exposure
    /// tasks supply a seed estimate. Generated and saved user material need
    /// their own verified assessment inventory.
    func beginContinuousLessonAttempt(
        _ question: LessonQuestion, previouslyExposed: Bool, now: Date = Date()
    ) -> ContinuousPlacementAttempt? {
        guard hasStartedContinuousPlacement, loadError == nil,
              !previouslyExposed, question.source == .local, !question.isRemedial,
              let pack = currentPlacementPackIdentity,
              let item = continuousLessonItem(question) else { return nil }
        activateContinuousPlacement(variety: pack.variety)
        continuousPlacement.start(now: now)
        return continuousPlacement.begin(itemID: item.id, inventory: .init(pack: pack, items: [item]), now: now)
    }

    func recordContinuousLessonOutcome(
        _ attempt: ContinuousPlacementAttempt, correct: Bool, assisted: Bool, now: Date = Date()
    ) {
        guard hasStartedContinuousPlacement, loadError == nil,
              let pack = currentPlacementPackIdentity else { return }
        activateContinuousPlacement(variety: pack.variety)
        continuousPlacement.record(attempt, outcome: .graded(correct: correct, assisted: assisted),
                                   inventory: .init(pack: pack, items: [attempt.capturedItem]), now: now)
        commitContinuousStartingPoint(now: now)
    }

    /// A working estimate for Personal content selection. Callers can use the
    /// individual reading and listening beliefs independently.
    func continuousPlacementEstimate(now: Date = Date()) -> ContinuousPlacementEstimate? {
        guard hasStartedContinuousPlacement, let pack = currentPlacementPackIdentity else { return nil }
        activateContinuousPlacement(variety: pack.variety)
        return continuousPlacement.estimate(pack: pack, now: now)
    }

    func continuousPlacementStartingPoint(now: Date = Date()) -> CEFRLevel? {
        guard hasStartedContinuousPlacement, let pack = currentPlacementPackIdentity else { return nil }
        activateContinuousPlacement(variety: pack.variety)
        return continuousPlacement.startingPoint(pack: pack, now: now)
    }

    private func continuousLessonItem(_ question: LessonQuestion) -> ContinuousPlacementItem? {
        let gap = question.gap
        guard gap.sourceType == .foundation, gap.reviewCount == 0, gap.lastReviewedAt == nil,
              !gaps.contains(where: { $0.id == gap.id && $0.reviewCount > 0 }),
              let id = gap.contentItemId, let concept = gap.conceptId,
              let level = gap.cefrLevel, gap.category == .vocabulary || gap.category == .grammar else { return nil }
        if question.isProbe {
            let probes = placementInventory == nil ? (activePack?.probes(for: concept) ?? FoundationContentLoader.probes(for: concept))
                : authorizedPlacementInput()?.probes[concept] ?? []
            guard question.kind == .multipleChoice,
                  let authored = probes.first(where: { $0.id == id && $0.isUsable }),
                  authored.fr == gap.frenchWord, authored.en == question.correctAnswer,
                  authored.ask == gap.probePrompt,
                  Set(question.options) == Set(authored.options + [authored.en]),
                  question.options.count == authored.options.count + 1 else { return nil }
            let skill: ContinuousPlacementSkill = gap.category == .grammar ? .grammar : .vocabulary
            return ContinuousPlacementItem(id: id, stimulusID: id, skill: skill,
                                           difficulty: Tuning.irtDifficulty(for: level),
                                           guess: 1 / Double(question.options.count))
        }
        let items: [FoundationItemContent]
        if placementInventory != nil {
            guard let input = authorizedPlacementInput() else { return nil }
            items = input.items[concept] ?? []
        } else {
            items = activePack?.items(for: concept) ?? FoundationContentLoader.items(for: concept)
        }
        guard let source = items.first(where: { $0.id == id }), source.fr == gap.frenchWord,
              source.en == gap.englishTranslation, source.ex == gap.exampleSentence else { return nil }
        let skill: ContinuousPlacementSkill
        let guess: Double
        switch question.kind {
        case .multipleChoice:
            guard Set(question.options).count == question.options.count, question.options.count >= 2,
                  question.correctAnswer == (question.isReversed ? source.fr : source.en),
                  question.options.contains(question.correctAnswer) else { return nil }
            skill = gap.category == .grammar ? .grammar : .vocabulary
            guess = 1 / Double(question.options.count)
        case .trueFalse:
            guard let shown = question.claimedMeaning,
                  question.correctAnswer == (shown == source.en ? "True" : "False") else { return nil }
            skill = gap.category == .grammar ? .grammar : .vocabulary
            guess = 0.5
        case .fillBlank, .translation:
            let expected = question.kind == .fillBlank ? source.verifiedBlank : source.fr
            guard question.correctAnswer == expected else { return nil }
            skill = gap.category == .grammar ? .grammar : .writing
            guess = 0
        case .arrange, .match:
            return nil
        }
        return ContinuousPlacementItem(id: id, stimulusID: id, skill: skill,
                                       difficulty: Tuning.irtDifficulty(for: level), guess: guess)
    }

    /// Explicit beginner declaration keeps the existing Foundation entry and floor.
    func placeAsDeclaredBeginner(now: Date = Date()) {
        guard !hasCompletedAssessment else { return }
        var engine = makePlacementTest()
        engine.declareBeginner()
        applyPlacement(engine.result(), isFirstRun: true, now: now)
    }

    // MARK: Level-up by proven mastery (D6 — both paths)

    /// The band the displayed level starts from: where placement put the learner
    /// (A1 for a beginner, and before placement).
    var levelFloor: CEFRLevel { hasCompletedAssessment ? assessedLevel : .A1 }

    /// The concepts the content can teach, grouped by band — only those whose
    /// category counts toward the level (`Tuning.countsTowardLevel`: pronunciation
    /// stays out until phoneme scoring exists, D8).
    var authoredConceptsByBand: [CEFRLevel: Set<String>] {
        var levels: [String: CEFRLevel] = [:]
        var categories: [String: GapCategory] = [:]
        for concept in concepts where levels[concept.id] == nil {
            levels[concept.id] = concept.cefrLevel
            categories[concept.id] = concept.category
        }
        return LevelProgress.authoredByBand(teachable: teachableConceptIds(), levels: levels, categories: categories)
    }

    /// Concepts the rule has counted mastered (`MasteryRule.isMastered`), whichever
    /// path proved them: stamped `provenAt` the first time. A later slip does not
    /// take the level back (see `commitConcept`).
    var provenConceptIds: Set<String> {
        Set(concepts.filter { $0.provenAt != nil }.map { $0.id })
    }

    /// Concepts whose full lesson has been passed (the Learn path's "Passed").
    var passedConceptIds: Set<String> { Set(fullLessonPasses.keys) }

    /// The DISPLAYED level: the floor, moved up past every band whose counted
    /// concepts are all mastered under the rule. Selection keeps reading
    /// `learnerLevel` / θ.
    var certifiedLevel: CEFRLevel {
        LevelProgress.certifiedLevel(floor: levelFloor, authoredByBand: authoredConceptsByBand,
                                     mastered: provenConceptIds,
                                     scriptMilestoneMet: { self.scriptTeachingMilestoneMet },
                                     vocabularyHeld: { self.vocabularyHoldsLevel($0) })
    }

    /// The script-reading gate on leaving A1. It only holds a learner back when a
    /// reviewed script pack host is installed and says the milestone is not met.
    /// With no host (no reviewed pack for the target, which is every target today)
    /// the gate is open: a missing course must never cap a learner at A1.
    var scriptTeachingMilestoneMet: Bool {
        let target = activeLanguageCode
        switch GraderLanguageRules.rules(for: target).scriptComparison {
        case .legacy: return true
        case .hangul, .cyrillic:
            guard let milestone = scriptTeachingMilestone else { return true }
            return milestone(target)
        }
    }

    /// Progress through the displayed level's skills (the level ring), with the vocabulary
    /// part of its level-up when that is switched on (FE-18).
    var levelProgress: BandProgress {
        let level = certifiedLevel
        var progress = LevelProgress.progress(in: level, authoredByBand: authoredConceptsByBand,
                                              mastered: provenConceptIds)
        progress.vocabulary = vocabularyLevelStatus(for: level)
        return progress
    }

    /// What a concept still needs before the rule counts it mastered (empty once it is).
    func masteryNeeds(_ conceptId: String) -> [MasteryRequirement] {
        concept(conceptId).map(MasteryRule.needs) ?? [.estimate]
    }

    /// Whether `conceptId` has a passed full lesson.
    func hasPassedFullLesson(_ conceptId: String) -> Bool { fullLessonPasses[conceptId] != nil }

    /// Record a full-lesson pass (`completeLesson` calls this for a completed lesson
    /// at or above `Tuning.fullLessonPassAccuracy`). The first pass is kept, for the
    /// Learn path. A pass no longer moves the level by itself: the lesson's answers
    /// already booked their evidence and proof, and the level follows the rule.
    func noteFullLessonPass(conceptId: String, now: Date = Date()) {
        guard fullLessonPasses[conceptId] == nil else { return }
        fullLessonPasses[conceptId] = now
        save()
    }

    /// The UI celebrated the level-up.
    func acknowledgeLevelUp() {
        pendingLevelUp = nil
    }
}

// MARK: - Mastery rule: evidence from the feed's proving cards and scenes (D6 / D7)

extension AppStore {
    /// Concept evidence from a feed quick check: the answer lands on the concept at
    /// the format's weight with the proof the format shows (`Tuning.masteryEvidence`),
    /// exactly as a lesson answer does — but no review is written, so a word that is
    /// not due keeps its FSRS schedule (quick checks never stretch intervals). Never
    /// a check-in. Counts the day toward the streak.
    func recordConceptCheck(conceptId: String, format: AnswerFormat, correct: Bool, now: Date = Date()) {
        recordLearningActivity(now: now)
        guard concept(conceptId) != nil else { return }
        recordConceptAnswer(conceptId: conceptId, correct: correct, weight: Tuning.formatEvidenceWeight(format),
                            evidence: Tuning.masteryEvidence(for: format), now: now)
        save()
    }

    /// A productive use of a concept: a Talk/Text scene reply the judge credited (D7).
    /// Say it is practice and never comes here (pass 3). A use
    /// books `.productive` proof at `weight` (at or above
    /// `Tuning.masteryReachableWeightFloor` — trust is spent on counting, never on the
    /// weight); a misuse the judge caught is a tested miss. Never a check-in (Speak and
    /// Converse slips are too noisy to carry one, talkmedia-6-2), and no schedule moves.
    func recordProductiveUse(conceptId: String, correct: Bool, weight: Double, now: Date = Date()) {
        recordLearningActivity(now: now)
        guard concept(conceptId) != nil else { return }
        recordConceptAnswer(conceptId: conceptId, correct: correct, weight: weight,
                            evidence: correct ? [.productive] : [], now: now)
        save()
    }
}

// MARK: - FE-21 language plumbing (edit only inside this block)

extension AppStore {
    /// The target language the app runs on: the chosen pair's, or the default's
    /// before any choice. Every feed surface builds from this config.
    var currentTargetLanguage: TargetLanguageConfig {
        languageConfig(code: learnerLanguages.active) ?? .default   // task #36: the active language
    }

    /// Every language's feed taste, the current one included (what is persisted).
    var allFeedTastes: LanguageKeyed<FeedTaste> {
        var all = otherLanguageFeedTastes
        all[feedTasteLanguageCode] = feedTaste
        return all
    }

    /// Install a loaded keyed taste: the current language's becomes `feedTaste`
    /// (a fresh one when that language has none yet), the rest wait.
    fileprivate func installFeedTastes(_ keyed: LanguageKeyed<FeedTaste>) {
        let code = currentTargetLanguage.code
        var others = keyed
        feedTaste = others[code] ?? FeedTaste()
        others[code] = nil
        otherLanguageFeedTastes = others
        feedTasteLanguageCode = code
    }

    /// After the target language changes: park the old language's taste and bring
    /// back (or start) the new one's. A no-op when the language is unchanged.
    fileprivate func switchFeedTasteToCurrentLanguage() {
        let code = currentTargetLanguage.code
        guard code != feedTasteLanguageCode else { return }
        let all = allFeedTastes
        installFeedTastes(all)
        if all[code] == nil {
            updateDeclaredFeedInterests { $0.startTarget(code) }
        }
    }

    func feedTasteScope(targetLanguageCode: String, context: FeedTasteScope.Context = .personal) -> FeedTasteScope {
        let learnerID = lastSignedInUserId.map { "account:\($0)" } ?? "guest:\(guestRecordId)"
        return FeedTasteScope(learnerID: learnerID, targetLanguageCode: targetLanguageCode, context: context,
                              activationID: feedActivationID)
    }

    func canUsePersonalFollows(in scope: FeedTasteScope) -> Bool {
        isCurrentPersonalTasteScope(scope)
    }

    func isCurrentPersonalTasteScope(_ scope: FeedTasteScope) -> Bool {
        scope.context == .personal && scope.targetLanguageCode == currentTargetLanguage.code
            && scope == feedTasteScope(targetLanguageCode: scope.targetLanguageCode)
    }

    /// Called only with the learner's own broad interest declaration.
    func setDeclaredFeedInterests(_ topics: Set<FeedTopic>, in scope: FeedTasteScope, tree: FeedTopicTree) {
        guard isCurrentPersonalTasteScope(scope) else { return }
        updateDeclaredFeedInterests { $0.declare(topics, tree: tree) }
    }

    func declaredFeedInterests(in scope: FeedTasteScope) -> Set<FeedTopic> {
        guard isCurrentPersonalTasteScope(scope) else { return [] }
        return declaredFeedInterests(for: scope.learnerID).declaration
    }

    func declaredFeedInterestSeed(in scope: FeedTasteScope) -> Set<FeedTopic> {
        guard isCurrentPersonalTasteScope(scope), feedTaste.allowsDeclaredInterestTieBreak, followList.isEmpty else {
            return []
        }
        return declaredFeedInterests(for: scope.learnerID).targetSeeds[scope.targetLanguageCode] ?? []
    }

    private func declaredFeedInterests(for learnerID: String) -> DeclaredFeedInterests {
        if let cached = declaredFeedInterestsCache[learnerID] { return cached }
        let stored = persistence?.data(forKey: declaredFeedInterestsKey(learnerID))
            .flatMap { try? JSONDecoder().decode(DeclaredFeedInterests.self, from: $0) }
        let interests = stored ?? DeclaredFeedInterests()
        declaredFeedInterestsCache[learnerID] = interests
        return interests
    }

    private func updateDeclaredFeedInterests(_ change: (inout DeclaredFeedInterests) -> Void) {
        let learnerID = feedTasteScope(targetLanguageCode: currentTargetLanguage.code).learnerID
        var interests = declaredFeedInterests(for: learnerID)
        change(&interests)
        declaredFeedInterestsCache[learnerID] = interests
        if let data = try? JSONEncoder().encode(interests) {
            persistence?.set(data, forKey: declaredFeedInterestsKey(learnerID))
        }
    }

    private func declaredFeedInterestsKey(_ learnerID: String) -> String {
        "ff.declaredFeedInterests.v1.\(learnerID)"
    }

    private func clearDeclaredFeedInterestsForOutgoingRecord() {
        let account = lastSignedInUserId.map { "account:\($0)" }
        let guest = (guestRecordIdCache ?? persistence?.string(forKey: Self.guestRecordIdKey)).map { "guest:\($0)" }
        for learnerID in [account, guest].compactMap({ $0 }) {
            declaredFeedInterestsCache[learnerID] = nil
            persistence?.removeObject(forKey: declaredFeedInterestsKey(learnerID))
        }
    }

    /// Qualifying services capture the scope before starting their work. The
    /// activation check also rejects responses from an earlier visit to this target.
    @discardableResult
    func receiveFeedTasteSignal(_ signal: ScopedFeedTasteSignal, tree: FeedTopicTree, now: Date = Date()) -> Bool {
        guard loadError == nil, isCurrentPersonalTasteScope(signal.scope) else { return false }
        var taste = feedTaste
        guard taste.recordQualified(signal, tree: tree, now: now) else { return false }
        if let defaults = persistence {
            // Persist the effect and the event ID together before a producer can acknowledge it.
            var tastes = allFeedTastes
            tastes[feedTasteLanguageCode] = taste
            guard writeFeedTastes(tastes, to: defaults, encoder: Self.makeEncoder()) else { return false }
        }
        feedTaste = taste
        save(pushToCloud: false)
        return true
    }

    private func writeFeedTastes(_ tastes: LanguageKeyed<FeedTaste>, to defaults: UserDefaults,
                                 encoder: JSONEncoder) -> Bool {
        guard let data = try? encoder.encode(tastes) else { return false }
        defaults.set(data, forKey: feedTastesByLanguageKey)
        defaults.removeObject(forKey: feedTasteKey)   // migrated (FE-21)
        return true
    }
}

// MARK: - FE-2 Telemetry (edit only inside this block)

extension AppStore {
    /// The store's event recorder (FE-2): the queue persists in the store's own
    /// defaults domain (in memory for an in-memory store), events go to the `events`
    /// Edge Function, and each is stamped with the current target language and the
    /// learner's ranking band. The install id survives sign-out: it names the
    /// device, never the account.
    var telemetry: Telemetry {
        if let recorder = telemetryRecorder { return recorder }
        let recorder = Telemetry(storage: TelemetryStorage(defaults: persistence),
                                 transport: { batch in await TelemetryTransport.send(batch) },
                                 context: { [weak self] in
                                     self?.telemetryContext
                                         ?? Telemetry.Context(targetLanguage: TargetLanguageConfig.default.code)
                                 })
        telemetryRecorder = recorder
        return recorder
    }

    /// What every event is stamped with now.
    var telemetryContext: Telemetry.Context {
        Telemetry.Context(targetLanguage: currentTargetLanguage.code, learnerBand: learnerLevel)
    }
}

// MARK: - FE-6 Vocabulary model (edit only inside this block)

extension AppStore {
    /// Defaults key of every language's vocabulary model (`LanguageKeyed<VocabularyModel>`).
    /// Wave 2 (owner, 8 December 2026): the model also syncs with the learner's account,
    /// in `ProgressSnapshot.vocabulary` (`vocabularyForAccount`, `mergeAccountVocabulary`).
    static let vocabularyModelsKey = "ff.vocabulary.v1"

    /// Every language's vocabulary model, read from this store's defaults domain on
    /// first use (an in-memory store starts empty; an unreadable blob starts over:
    /// the model is a ranking estimate, rebuilt from new evidence).
    var vocabularyModels: LanguageKeyed<VocabularyModel> {
        if let loaded = vocabularyModelsStore { return loaded }
        var keyed = LanguageKeyed<VocabularyModel>()
        if let data = persistence?.data(forKey: Self.vocabularyModelsKey),
           let decoded = try? JSONDecoder().decode(LanguageKeyed<VocabularyModel>.self, from: data) {
            keyed = decoded
        }
        vocabularyModelsStore = keyed
        return keyed
    }

    /// The current target language's vocabulary model.
    var vocabularyModel: VocabularyModel { vocabularyModels[currentTargetLanguage.code] ?? VocabularyModel() }

    /// The level the vocabulary prior reads: the ranking level once placed, nil (day
    /// one, the beginner prior) before any placement.
    /// Engine audit C7 stays open: a declared beginner gets the A1 prior, which is
    /// stronger than an unplaced guest's. Giving A1 learners in Foundation the day-one
    /// prior was tried and reverted: it under-reads them (estimated coverage 0.69
    /// against a simulated truth of 0.81), no card reads as comfortable for two days,
    /// and the flow gates G14 and G17 fail. The fix is a calibrated beginner prior
    /// between the two, not a switch.
    var vocabularyPriorLevel: CEFRLevel? { hasCompletedAssessment ? learnerLevel : nil }

    /// The `VocabularyDay` of `date` in this store's calendar.
    func vocabularyDay(_ date: Date) -> Int { VocabularyDay.number(of: date, calendar: calendar) }

    /// The level prior for the current language and level.
    var vocabularyPrior: VocabularyPrior { VocabularyPrior.make(config: currentTargetLanguage, level: vocabularyPriorLevel) }

    // MARK: Reading (FE-10 scorer, FE-11 composer, FE-12 planner, FE-18 level-up)

    /// The read-only view one recompose uses. Build it once per recompose.
    func vocabularySnapshot(now: Date = Date()) -> VocabularySnapshot {
        vocabularyModel.snapshot(config: currentTargetLanguage, level: vocabularyPriorLevel, day: vocabularyDay(now))
    }

    /// The comprehension context for this learner: the language's default support at
    /// their level unless `support` says otherwise, the tolerance τ the session has
    /// learned, and the server's core band when a pack order gives one.
    func comprehensionContext(support: SubtitleSupport? = nil, tolerance: Double = 0, coreBand: Int? = nil) -> ComprehensionContext {
        Comprehensibility.context(config: currentTargetLanguage, level: vocabularyPriorLevel, support: support,
                                  tolerance: tolerance, coreBand: coreBand)
    }

    /// The ≤ 20 words being learned, for a candidate request (`FeedV2Request.learningLemmaIds`):
    /// the only lemma ids that ever leave the device, never the known set.
    func learningLemmaIds(now: Date = Date()) -> [Int] {
        vocabularyModel.learningLemmaIds(day: vocabularyDay(now), prior: vocabularyPrior)
    }

    /// P(known) of one lemma now (internal; for ranking and `word_tap.knownBefore`).
    func vocabularyKnownProbability(lemmaId: Int, band: Int, now: Date = Date()) -> Double {
        let model = vocabularyModel
        return model.knownProbability(lemmaId, band: band, bands: model.bands(prior: vocabularyPrior), day: vocabularyDay(now))
    }

    /// The vocabulary-size estimate. Internal: shown only when `isShowable`, and sent
    /// only if owner decision 6 allows (`Tuning.telemetrySendsVocabEstimate`).
    var vocabularyEstimate: VocabularyEstimate { vocabularyModel.estimate(prior: vocabularyPrior) }

    /// FE-18: the vocabulary part of a level-up at `level`. Opens on graded evidence only.
    func vocabularyGate(for level: CEFRLevel) -> VocabularyGateStatus {
        vocabularyModel.levelGate(level: level, config: currentTargetLanguage, prior: vocabularyPrior)
    }

    /// A visible win the learner earned: words proven in graded practice over the
    /// last `vocabWinsWindowDays` (owner decision: wins only from proven activity).
    func vocabularyWins(now: Date = Date()) -> VocabularyWins {
        vocabularyModel.wins(sinceDay: vocabularyDay(now) - max(0, Tuning.vocabWinsWindowDays - 1))
    }

    // MARK: Recording

    /// Book one piece of word evidence on the current language's model.
    func recordVocabulary(_ evidence: LemmaEvidence) {
        let levelBefore = vocabularyLevelWillChange()   // FE-18
        defer { vocabularyLevelDidChange(from: levelBefore) }
        var keyed = vocabularyModels
        let code = currentTargetLanguage.code
        var model = keyed[code] ?? VocabularyModel()
        model.record(evidence)
        keyed[code] = model
        vocabularyModelsStore = keyed
        vocabularyDirty = true
        save()   // wave 2: the model is account state, so it moves the sync clock
    }

    /// Tap-to-learn on a word: one "unknown" observation (never proof, never a band sample).
    func recordWordTap(lemmaId: Int, band: Int, now: Date = Date()) {
        recordVocabulary(.tap(lemmaId: lemmaId, band: band, day: vocabularyDay(now)))
    }

    /// A graded answer on a word that has no gap of its own (a pack drill, a word quick
    /// check): word evidence from the answer's format. Formats that show neither
    /// recognition nor recall (Say it, free conversation) are practice and book nothing.
    func recordVocabularyAnswer(lemmaId: Int, band: Int, correct: Bool, format: AnswerFormat, now: Date = Date()) {
        let kinds = Tuning.masteryEvidence(for: format)
        guard !kinds.isEmpty else { return }
        recordVocabulary(.graded(lemmaId: lemmaId, band: band, correct: correct, kinds: kinds, day: vocabularyDay(now)))
    }

    /// Stamp a captured gap with its lemma (the clip's form map, or the `lexicon`
    /// function's answer). Returns false when there is no such gap or the band is out of range.
    @discardableResult
    func stampLemma(gapId: String, lemmaId: Int, band: Int) -> Bool {
        guard FeedContract.lexBands.contains(band), let idx = gaps.firstIndex(where: { $0.id == gapId }) else { return false }
        guard gaps[idx].lemmaId != lemmaId || gaps[idx].frequencyBand != band else { return true }
        gaps[idx].lemmaId = lemmaId
        gaps[idx].frequencyBand = band
        save()
        return true
    }

    /// The bundled foundation lemma bands for the current language (empty until a
    /// lexicon is loaded and `stamp_foundation_lemmas.py` has run).
    var foundationLemmaBands: FoundationLemmaBands {
        let code = currentTargetLanguage.code
        if let cached = foundationLemmaBandsCache, cached.language == nil || cached.language == code { return cached }
        let bands = FoundationLemmaBands.bundled(languageCode: code)
        foundationLemmaBandsCache = bands
        return bands
    }

    /// A gap's lemma: its own stamp, else the foundation file's entry for its content item.
    func lemma(of gap: GapItem) -> (lemmaId: Int, band: Int)? {
        if let id = gap.lemmaId, let band = gap.frequencyBand, FeedContract.lexBands.contains(band) { return (id, band) }
        if let entry = foundationLemmaBands.entry(contentItemId: gap.contentItemId) { return (entry.lemmaId, entry.band) }
        return nil
    }

    /// Called by `recordReview` for every answered gap: a gap with a lemma is word
    /// evidence. A graded format books graded evidence (its kinds from the mastery
    /// rule's mapping); no format is a swipe-review self-report, at the swipe weight.
    fileprivate func recordGapVocabularyEvidence(_ gap: GapItem, correct: Bool, format: AnswerFormat?, now: Date) {
        guard let lemma = lemma(of: gap) else { return }
        let day = vocabularyDay(now)
        guard let format else {
            recordVocabulary(.selfReport(lemmaId: lemma.lemmaId, band: lemma.band, knewIt: correct, day: day))
            return
        }
        let kinds = Tuning.masteryEvidence(for: format)
        guard !kinds.isEmpty else { return }
        recordVocabulary(.graded(lemmaId: lemma.lemmaId, band: lemma.band, correct: correct, kinds: kinds, day: day))
    }

    // MARK: Account sync (wave 2)

    /// What the account snapshot carries: every language's model, compacted
    /// (`VocabularyModel.compactedForAccount`); nil while no language tracks a lemma,
    /// so an empty record's row looks as it did before the model synced.
    var vocabularyForAccount: LanguageKeyed<VocabularyModel>? {
        var out = LanguageKeyed<VocabularyModel>()
        for code in vocabularyModels.languageCodes {
            guard let model = vocabularyModels[code], model.trackedCount > 0 else { continue }
            out[code] = model.compactedForAccount()
        }
        return out.languageCodes.isEmpty ? nil : out
    }

    /// Merge the account's models into this device's, per language and per lemma by
    /// observation time (`VocabularyModel.merged(with:)`): a cloud snapshot never wipes
    /// words this device saw since its last sync. The merged model is written locally;
    /// what this device adds reaches the account with its next upload.
    func mergeAccountVocabulary(_ account: LanguageKeyed<VocabularyModel>) {
        let levelBefore = vocabularyLevelWillChange()   // FE-18
        defer { vocabularyLevelDidChange(from: levelBefore) }
        var keyed = vocabularyModels
        for code in account.languageCodes {
            guard let theirs = account[code] else { continue }
            keyed[code] = (keyed[code] ?? VocabularyModel()).merged(with: theirs)
        }
        vocabularyModelsStore = keyed
        vocabularyDirty = true
    }

    // MARK: Persistence

    /// Write the models when they changed (the store's coalesced write calls this).
    fileprivate func writeVocabularyModels(to defaults: UserDefaults) {
        guard vocabularyDirty, let models = vocabularyModelsStore else { return }
        vocabularyDirty = false
        if models.values.isEmpty {
            defaults.removeObject(forKey: Self.vocabularyModelsKey)
        } else if let data = try? JSONEncoder().encode(models) {
            defaults.set(data, forKey: Self.vocabularyModelsKey)
        }
    }

    /// A reset, sign-out or another learner taking over: every language's words go.
    fileprivate func resetVocabularyModels() {
        resetVocabularyLevelHolds()   // FE-18
        vocabularyModelsStore = LanguageKeyed()
        vocabularyDirty = true
        foundationLemmaBandsCache = nil
    }
}

// MARK: - Speaking engine evidence ledger (wave 2, SE-6; edit only inside this block)

extension AppStore {
    /// Defaults key of every language's speaking-evidence ledger. Device-only.
    nonisolated static let speakEvidenceLedgersKey = "ff.speakEvidence.v1"

    var speakEvidenceLearner: SpeakEvidenceLearner {
        lastSignedInUserId.map(SpeakEvidenceLearner.account) ?? .guest(guestRecordId)
    }

    var activePackSpeakReceipts: [SpeakEvidenceReceipt] {
        guard let pack = activeSpeakEvidencePack else { return [] }
        return (speakEvidenceReceipts[activeLanguageCode] ?? []).filter {
            $0.origin.learner == speakEvidenceLearner && $0.origin.scope == .personal && $0.origin.pack == pack
        }
    }

    func speakEvidenceConcepts(for language: String) -> [Concept]? {
        if language == activeLanguageCode { return concepts }
        guard let record = parkedLanguageRecords[language] else { return nil }
        return refreshedConcepts(record.concepts ?? [], language: language)
    }

    func speakEvidenceReceipt(for origin: SpeakEvidenceOrigin) -> SpeakEvidenceReceipt? {
        speakEvidenceReceipts[origin.languageCode]?.first { $0.origin.identifiesSameEvent(as: origin) }
    }

    func recordSpeakLearningActivity(_ origin: SpeakEvidenceOrigin) {
        guard masteryDays.insert(origin.dayKey).inserted else { return }
        if origin.languageCode == activeLanguageCode {
            if journeyStartedAt == nil { journeyStartedAt = origin.occurredAt }
        } else if var record = parkedLanguageRecords[origin.languageCode], record.journeyStartedAt == nil {
            record.journeyStartedAt = origin.occurredAt
            parkedLanguageRecords[origin.languageCode] = record
            learnerLanguagesDirty = true
        }
        save()
    }

    func applySpeakEvidence(_ decisions: [SpeakEvidenceDecision], blockedMatches: [SpeakMatchOutcome],
                           origin: SpeakEvidenceOrigin) {
        let language = origin.languageCode
        for decision in decisions {
            recordAuthorizedPersonalConceptAnswer(conceptId: decision.conceptId, correct: decision.correct,
                                                  weight: decision.weight, evidence: decision.correct ? [.productive] : [],
                                                  targetLanguageCode: language, occurredAt: origin.occurredAt,
                                                  originalDayKey: origin.dayKey)
        }
        var receipts = speakEvidenceReceipts[language] ?? []
        if let index = receipts.firstIndex(where: { $0.origin.identifiesSameEvent(as: origin) }) {
            receipts[index].decisions += decisions
            if !blockedMatches.isEmpty { receipts[index].blockedMatches = (receipts[index].blockedMatches ?? []) + blockedMatches }
        } else {
            receipts.append(SpeakEvidenceReceipt(origin: origin, decisions: decisions,
                                                 blockedMatches: blockedMatches.isEmpty ? nil : blockedMatches))
        }
        speakEvidenceReceipts[language] = receipts
        save()
    }

    private func loadConcepts(from defaults: UserDefaults, decoder: JSONDecoder) -> BlobResult<[Concept]> {
        if let data = defaults.data(forKey: conceptsKey),
           let saved = try? decoder.decode(SpeakEvidenceConceptsBlob.self, from: data) {
            guard saved.language == activeLanguageCode else {
                preserveCorrupt(data, key: conceptsKey, in: defaults)
                return .corrupt
            }
            speakEvidenceReceipts[saved.language] = saved.receipts
            return .decoded(saved.concepts)
        }
        return decodeArray(Concept.self, key: conceptsKey, defaults: defaults, decoder: decoder)
    }

    /// Verify the receipt before the independent planner ledger may mark it processed.
    func persistSpeakEvidenceBooking(_ receipt: SpeakEvidenceReceipt) -> Bool {
        guard let defaults = persistence else { return true }
        let language = receipt.origin.languageCode
        let active = language == activeLanguageCode
        let decoder = Self.makeDecoder()
        func committed() -> Bool {
            if active, let data = defaults.data(forKey: conceptsKey),
               let saved = try? decoder.decode(SpeakEvidenceConceptsBlob.self, from: data) {
                return saved.language == language && saved.receipts.contains(receipt)
            }
            if !active, let data = defaults.data(forKey: Self.languageRecordsKey),
               let saved = try? decoder.decode(SpeakEvidenceParkedBlob.self, from: data) {
                return saved.receipts[language]?.contains(receipt) == true
            }
            return false
        }
        guard !committed() else { return true }
        if !active { learnerLanguagesDirty = true }
        if !hasPendingWrite { save() }
        flush()
        return committed()
    }

    /// Every language's ledger, read from this store's defaults domain on first use (an
    /// in-memory store starts empty; an unreadable blob starts over).
    var speakEvidenceLedgers: LanguageKeyed<SpeakEvidenceLedger> {
        if let loaded = speakEvidenceLedgersStore { return loaded }
        var keyed = LanguageKeyed<SpeakEvidenceLedger>()
        if let data = persistence?.data(forKey: Self.speakEvidenceLedgersKey),
           let decoded = try? JSONDecoder().decode(LanguageKeyed<SpeakEvidenceLedger>.self, from: data) {
            keyed = decoded
        }
        speakEvidenceLedgersStore = keyed
        return keyed
    }

    /// One language's ledger (empty when it has none yet).
    func speakEvidenceLedger(language code: String) -> SpeakEvidenceLedger {
        speakEvidenceLedgers[code] ?? SpeakEvidenceLedger()
    }

    /// Replace one language's ledger and write every ledger through.
    @discardableResult
    func storeSpeakEvidenceLedger(_ ledger: SpeakEvidenceLedger, language code: String) -> Bool {
        var keyed = speakEvidenceLedgers
        keyed[code] = ledger
        if let defaults = persistence {
            guard let data = try? JSONEncoder().encode(keyed) else { return false }
            defaults.set(data, forKey: Self.speakEvidenceLedgersKey)
            guard defaults.data(forKey: Self.speakEvidenceLedgersKey) == data else { return false }
        }
        speakEvidenceLedgersStore = keyed
        return true
    }

    /// A reset, sign-out or another learner taking over: every language's ledger goes.
    fileprivate func resetSpeakEvidenceLedgers() {
        speakEvidenceLedgersStore = LanguageKeyed()
        speakEvidenceReceipts = LanguageKeyed()
        persistence?.removeObject(forKey: Self.speakEvidenceLedgersKey)
    }
}

// MARK: - FE-22 Follows (edit only inside this block)

extension AppStore {
    /// Okiri's own follow lists (channels, outlets, topics), per target language, persisted
    /// in the store's defaults domain (in memory for an in-memory store) and synced with the
    /// account through the `follows` function while a learner is signed in. Private: never
    /// shown to anyone, never sent to YouTube.
    var follows: FollowStore {
        if let handle = followStoreHandle { return handle }
        let made = FollowStore(defaults: persistence, isSignedIn: { [weak self] in self?.lastSignedInUserId != nil },
                               accountID: { [weak self] in self?.lastSignedInUserId },
                               allowsPersonalScope: { [weak self] scope in self?.canUsePersonalFollows(in: scope) == true })
        followStoreHandle = made
        return made
    }

    /// The current target language's follow list.
    var followList: FollowList { follows.list(language: currentTargetLanguage.code) }

    /// A reset, sign-out or another learner taking over: every language's list goes from
    /// this device (a signed-in learner's account copy comes back with the next sync).
    fileprivate func resetFollows() {
        followStoreHandle?.reset()
        if followStoreHandle == nil { persistence?.removeObject(forKey: FollowStore.defaultsKey) }
    }
}

// MARK: - FE-14 News preferences (edit only inside this block)

extension AppStore {
    /// Every language's news preferences, persisted in the store's defaults domain (in memory for
    /// an in-memory store). Device-only.
    var newsPreferences: NewsPreferenceStore {
        if let handle = newsPreferenceStoreHandle { return handle }
        let made = NewsPreferenceStore(defaults: persistence)
        newsPreferenceStoreHandle = made
        return made
    }

    fileprivate func resetNewsPreferences() {
        newsPreferenceStoreHandle?.reset()
        if newsPreferenceStoreHandle == nil { persistence?.removeObject(forKey: NewsPreferenceStore.defaultsKey) }
    }
}

// MARK: - FE-18 Vocabulary in level-up (edit only inside this block)

extension AppStore {
    /// Defaults key of every language's vocabulary level hold (`LanguageKeyed<CEFRLevel>`). Device-only.
    static let vocabularyLevelHoldsKey = "ff.vocabularyLevelHold.v1"

    /// Whether the vocabulary part of a level-up counts (`Tuning.levelUpVocabularyEnabled`, or the override).
    var levelUpVocabularyEnabled: Bool { levelUpVocabularyOverride ?? Tuning.levelUpVocabularyEnabled }

    /// Every language's hold, read on first use (an in-memory store starts empty).
    fileprivate var vocabularyLevelHolds: LanguageKeyed<CEFRLevel> {
        if let loaded = vocabularyLevelHoldsStore { return loaded }
        var keyed = LanguageKeyed<CEFRLevel>()
        if let data = persistence?.data(forKey: Self.vocabularyLevelHoldsKey),
           let decoded = try? JSONDecoder().decode(LanguageKeyed<CEFRLevel>.self, from: data) {
            keyed = decoded
        }
        vocabularyLevelHoldsStore = keyed
        return keyed
    }

    /// The highest displayed level the vocabulary part has let through in the current language.
    var vocabularyLevelHold: CEFRLevel? { vocabularyLevelHolds[currentTargetLanguage.code] }

    /// The vocabulary part of a level-up at `level` (`LevelProgress.vocabularyStatus`); nil while
    /// it is switched off. Opens on graded evidence only.
    func vocabularyLevelStatus(for level: CEFRLevel) -> VocabularyGateStatus? {
        guard levelUpVocabularyEnabled else { return nil }
        return LevelProgress.vocabularyStatus(model: vocabularyModel, level: level, config: currentTargetLanguage,
                                              prior: vocabularyPrior)
    }

    /// Whether the vocabulary part lets `level` through (`LevelProgress.vocabularyHolds`).
    func vocabularyHoldsLevel(_ level: CEFRLevel) -> Bool {
        guard levelUpVocabularyEnabled else { return true }
        if let held = vocabularyLevelHold, level.order < held.order { return true }
        return LevelProgress.vocabularyHolds(vocabularyLevelStatus(for: level), level: level, heldThrough: vocabularyLevelHold)
    }

    /// Before the words change: the displayed level now, held so no later regression lowers it.
    fileprivate func vocabularyLevelWillChange() -> CEFRLevel? {
        guard levelUpVocabularyEnabled else { return nil }
        let level = certifiedLevel
        holdVocabularyLevel(level)
        return level
    }

    /// After the words changed: a level the vocabulary part now lets through raises the
    /// level-up moment once (as a newly mastered concept does) and is held.
    fileprivate func vocabularyLevelDidChange(from before: CEFRLevel?) {
        guard let before, levelUpVocabularyEnabled else { return }
        let after = certifiedLevel
        holdVocabularyLevel(after)
        if let event = LevelProgress.levelUp(from: before, to: after, at: Date()) {
            pendingLevelUp = event
        }
    }

    /// Raise the current language's hold to `level` (never lowers it).
    fileprivate func holdVocabularyLevel(_ level: CEFRLevel) {
        let code = currentTargetLanguage.code
        var keyed = vocabularyLevelHolds
        if let held = keyed[code], held.order >= level.order { return }
        keyed[code] = level
        vocabularyLevelHoldsStore = keyed
        if let data = try? JSONEncoder().encode(keyed) { persistence?.set(data, forKey: Self.vocabularyLevelHoldsKey) }
    }

    /// A reset or another learner taking over: the holds go with the words.
    fileprivate func resetVocabularyLevelHolds() {
        vocabularyLevelHoldsStore = LanguageKeyed()
        persistence?.removeObject(forKey: Self.vocabularyLevelHoldsKey)
    }
}

// MARK: - Multiple target languages per learner (task #36; edit only inside this block)

extension AppStore {
    /// Defaults key of the learner's language list (`LearnerLanguages`).
    static let learnerLanguagesKey = "ff.learnerLanguages.v1"
    /// Defaults key of the other languages' parked records (`LanguageKeyed<LanguageRecord>`).
    static let languageRecordsKey = "ff.languageRecords.v1"

    // MARK: Reading

    /// The code of the language the app runs on.
    var activeLanguageCode: String { learnerLanguages.active }

    var learnerActivation: LearnerActivation {
        LearnerActivation(languageCode: activeLanguageCode, epoch: learnerActivationEpoch)
    }

    func isCurrentActivation(_ origin: LearnerActivation) -> Bool {
        learnerActivation == origin
    }

    func invalidateLearnerActivation() {
        learnerActivationEpoch = UUID()
    }

    /// The config of a language this store may run on, nil when it has none.
    func languageConfig(code: String) -> TargetLanguageConfig? {
        let wanted = code.trimmingCharacters(in: .whitespaces).lowercased()
        return languageRegistry.first { $0.code == wanted }
    }

    /// True when the learner learns `code` (active or parked).
    func isLearning(_ code: String) -> Bool { learnerLanguages.contains(code) }

    func targetAdmission(code: String, effectiveConfig: RemoteConfig = RemoteConfigState.current) -> TargetAdmission {
        let normalized = code.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return TargetAdmission.check(code: normalized, config: languageConfig(code: normalized),
                                     effectiveConfig: effectiveConfig, allowsSynthetic: allowsSyntheticLanguages)
    }

    func firstLaunchTargetOptions(native: AppLanguage) -> [TargetLanguageOption] {
        LanguageOffer.options(registry: languageRegistry, nativeCode: native.code,
                              allowsSynthetic: allowsSyntheticLanguages)
    }

    var addLanguageOptions: [TargetLanguageOption] {
        LanguageOffer.options(registry: languageRegistry, nativeCode: currentLanguagePair.native.code,
                              learned: learnerLanguages, allowsSynthetic: allowsSyntheticLanguages)
    }

    /// What "Learn a new language" may offer: the ready languages not learned yet.
    var addableTargetLanguages: [TargetLanguageConfig] {
        addLanguageOptions.filter(\.isSelectable).compactMap { languageConfig(code: $0.code) }
    }

    /// One parked language's record (nil for the active language or one not learned).
    func parkedLanguageRecord(_ code: String) -> LanguageRecord? { parkedLanguageRecords[code] }

    /// The drop-down the top-right avatar opens.
    var languageSwitcherMenu: LanguageSwitcherMenu {
        var levels: [String: String] = [:]
        for code in learnerLanguages.parkedCodes {
            if let level = parkedLanguageRecords[code]?.displayLevel { levels[code] = level }
        }
        levels[learnerLanguages.active] = levelRingBadge.displayedLevel?.rawValue
        return LanguageSwitcherMenu.make(languages: learnerLanguages, levels: levels,
                                         label: { [languageRegistry] code in
                                             languageRegistry.first { $0.code == code }?.displayName
                                         })
    }

    /// True when the active language is the one the bundled curriculum is written in.
    var activeLanguageHasAuthoredContent: Bool {
        learnerLanguages.active == LanguageOffer.authoredContentLanguageCode
    }

    // MARK: Switching

    /// Switch the whole app to `code`: the active language's record is parked and `code`'s
    /// comes back (a fresh one the first time: "Learn a new language"). The feed, Learn,
    /// Library, level, mastery, vocabulary, taste and follows all follow, because each reads
    /// the active record or keys by the active language. The streak, XP, preferences, the
    /// native language and the subscription are the learner's and stay. Refused (false)
    /// for a language that is not offered, during a lesson, or while the record on this
    /// device could not be read. True when `code` is (now) the active language.
    @discardableResult
    func switchTargetLanguage(to code: String, now: Date = Date()) -> Bool {
        guard let wanted = TargetLanguageProfile.normalizedCode(code) else { return false }
        if wanted == learnerLanguages.active { return true }
        guard loadError == nil, !isLessonInProgress, wanted != currentLanguagePair.native.code,
              isLearning(wanted) ? languageConfig(code: wanted) != nil : targetAdmission(code: wanted).available
        else { return false }
        invalidateLearnerActivation()
        swapActiveLanguage(to: wanted, now: now)
        // Account state: the language list and the parked record travel with the row.
        save()
        flush()
        return true
    }

    /// Onboarding chose `code` as the language to learn. A first pick before anything was
    /// learned relabels the empty record; otherwise it is a switch.
    fileprivate func adoptChosenTargetLanguage(_ code: String) -> Bool {
        guard code != learnerLanguages.active else { return true }
        guard loadError == nil, !isLessonInProgress else { return false }
        if isLearning(code) || !makeLanguageRecord(now: Date()).holdsNoLearnerActivity {
            return switchTargetLanguage(to: code)
        }
        invalidateLearnerActivation()
        learnerLanguages.relabelActive(as: code)
        learnerLanguagesDirty = true
        return true
    }

    /// Park the active record and install `code`'s (or a fresh one). No save.
    fileprivate func swapActiveLanguage(to code: String, now: Date) {
        var parked = parkedLanguageRecords
        parked[learnerLanguages.active] = makeLanguageRecord(now: now)
        let incoming = parked[code] ?? LanguageRecord()
        parked[code] = nil
        parkedLanguageRecords = parked
        learnerLanguages.activate(code)
        learnerLanguagesDirty = true
        installLanguageRecord(incoming, now: now)
        syncLanguagePairTarget()
        switchFeedTasteToCurrentLanguage()   // FE-21: the taste follows the active language
        foundationLemmaBandsCache = nil      // FE-6: the bands are the language's
        invalidateCurriculumCaches()         // Codex integration: so are the curriculum and its content
    }

    /// The active language's record as it stands (what a switch parks).
    fileprivate func makeLanguageRecord(now: Date) -> LanguageRecord {
        var record = LanguageRecord()
        record.gaps = gaps
        record.concepts = concepts
        record.errors = errors
        record.abilityTheta = abilityTheta
        record.latchedLevel = latchedLevel.rawValue
        record.hasCompletedAssessment = hasCompletedAssessment
        record.assessedLevel = assessedLevel.rawValue
        record.sessionIndex = sessionIndex
        record.activityProgress = activityProgress
        record.lifetimeMinutes = lifetimeMinutes
        record.lessonMinutes = lessonMinutes
        record.totalLessonMinutes = totalLessonMinutes
        record.lessonsCompletedByDay = lessonsCompletedByDay
        record.gapsSinceLastLesson = gapsSinceLastLesson
        record.lessonsSinceCapstone = lessonsSinceCapstone
        record.personalBests = personalBests
        record.checkInHistory = checkInHistory
        record.unlockedModalities = Array(unlockedModalities).sorted()
        record.metricsLog = metricsLog
        record.journeyStartedAt = journeyStartedAt
        record.fullLessonPasses = fullLessonPasses
        record.savedFeedItems = savedFeedItems
        record.savedScenarios = savedScenariosData
        record.displayLevel = certifiedLevel.rawValue
        record.parkedAt = now
        return record
    }

    /// Make `record` the live state. The caller has already made its language active.
    fileprivate func installLanguageRecord(_ record: LanguageRecord, now: Date) {
        // The same content refresh as `load()` (only for the authored-content language).
        gaps = packSeededGaps(record.gaps, now: now) ?? (activeLanguageHasAuthoredContent
            ? FoundationContentLoader.relevelledSeeded(refreshedSeededGaps(record.gaps, now: now))
            : record.gaps)
        concepts = record.concepts ?? curriculumSeedConcepts()
        syncConceptsWithTaxonomy()
        errors = record.errors
        abilityTheta = record.abilityTheta
        latchedLevel = ConceptSelector.level(forTheta: record.abilityTheta,
                                             previous: record.latchedLevel.flatMap { CEFRLevel(rawValue: $0) })
        hasCompletedAssessment = record.hasCompletedAssessment
        assessedLevel = CEFRLevel(rawValue: record.assessedLevel) ?? .A1
        sessionIndex = record.sessionIndex
        activityProgress = record.activityProgress
        lifetimeMinutes = record.lifetimeMinutes
        lessonMinutes = record.lessonMinutes
        totalLessonMinutes = record.totalLessonMinutes
        lessonsCompletedByDay = record.lessonsCompletedByDay
        gapsSinceLastLesson = record.gapsSinceLastLesson
        lessonsSinceCapstone = record.lessonsSinceCapstone
        personalBests = record.personalBests
        checkInHistory = Array(record.checkInHistory.suffix(Tuning.governorWindow))
        unlockedModalities = Set(record.unlockedModalities)
        metricsLog = record.metricsLog ?? MetricsLog()
        journeyStartedAt = record.journeyStartedAt
        fullLessonPasses = record.fullLessonPasses
        savedFeedItems = record.savedFeedItems
        savedScenariosData = record.savedScenarios
        // Device-local and transient state belongs to the language that was active.
        dailyPlanOfRecord = nil
        dailyPlanDayKey = nil
        pendingLevelUp = nil
        selectionLog = SelectionLog()
        activityCreditCarrySeconds = [:]
        translationAttempts = [:]
        reconcileLifetimeMinutes()
        pruneHistory(now: now)
        refreshUnlocks(now: now)
    }

    /// Keep the pair's target in step with the active record, including data-driven codes.
    fileprivate func syncLanguagePairTarget() {
        let targetCode = learnerLanguages.active
        guard languagePair?.targetCode != targetCode else { return }
        let native = languagePair?.native ?? LanguagePair.default.native
        languagePair = LanguagePair(native: native, targetCode: targetCode)
    }

    /// Stamp every card on the live record that has no language with the active one
    /// (`save()` calls this, so every card the store creates in another language carries it).
    /// A card without a language is the authored-content language's — every card saved
    /// before languages were recorded is — so that language's cards are left as they are:
    /// a save never rewrites a card the learner did not touch.
    fileprivate func stampGapLanguages() {
        guard !activeLanguageHasAuthoredContent, gaps.contains(where: { $0.language == nil }) else { return }
        let code = learnerLanguages.active
        for index in gaps.indices where gaps[index].language == nil {
            gaps[index].language = code
        }
    }

    // MARK: Account sync

    /// The other languages' records for the account row; nil while there are none, so a
    /// single-language row looks as it did before.
    var languagesForAccount: LanguageKeyed<LanguageRecord>? {
        guard !parkedLanguageRecords.languageCodes.isEmpty else { return nil }
        var out = LanguageKeyed<LanguageRecord>()
        for code in parkedLanguageRecords.languageCodes {
            guard var record = parkedLanguageRecords[code] else { continue }
            record.metricsLog = nil   // device diagnostics, never account state (as for the active record)
            out[code] = record
        }
        return out
    }

    /// Before an account row is applied: its top-level record is ITS active language's.
    /// When this device runs another language, that record is parked first (so it is never
    /// overwritten) and the row's language becomes active, with whatever this device holds
    /// for it as the base the row's fields land on.
    fileprivate func prepareAccountLanguages(for snapshot: ProgressSnapshot) {
        let incoming = GuestRecordMerge.activeCode(snapshot)
        guard incoming != learnerLanguages.active else { return }
        swapActiveLanguage(to: incoming, now: Date())
    }

    /// After an account row is applied: its other languages' records replace this device's
    /// per language (the row is the newer record, as for the top-level one); a language
    /// only this device holds is kept. Rows from earlier builds carry none: the device keeps
    /// its own. The list is the union, in the row's order first.
    fileprivate func finishAccountLanguages(from snapshot: ProgressSnapshot) {
        var parked = parkedLanguageRecords
        if let account = snapshot.languages {
            for code in account.languageCodes where code != learnerLanguages.active {
                guard var record = account[code] else { continue }
                record.metricsLog = parked[code]?.metricsLog   // device-only
                parked[code] = record
            }
        }
        parked[learnerLanguages.active] = nil
        parkedLanguageRecords = parked
        let ordered = (snapshot.learnerLanguages ?? []) + learnerLanguages.codes + parked.languageCodes
        learnerLanguages = LearnerLanguages(active: learnerLanguages.active, others: ordered)
        learnerLanguagesDirty = true
        syncLanguagePairTarget()
        switchFeedTasteToCurrentLanguage()
        foundationLemmaBandsCache = nil
    }

    // MARK: Persistence

    /// Without a saved language list the live keys use the documented pre-language scope.
    /// The old picker could encode a target choice, which does not identify the progress.
    fileprivate func loadLearnerLanguages(from defaults: UserDefaults, decoder: JSONDecoder) {
        if let data = defaults.data(forKey: Self.learnerLanguagesKey),
           let stored = try? decoder.decode(LearnerLanguages.self, from: data) {
            learnerLanguages = stored
        } else {
            learnerLanguages = .migrating(legacyActive: TargetLanguageConfig.legacySaveLanguageCode)
        }
        if let data = defaults.data(forKey: Self.languageRecordsKey) {
            if let saved = try? decoder.decode(SpeakEvidenceParkedBlob.self, from: data) {
                parkedLanguageRecords = saved.records
                speakEvidenceReceipts = saved.receipts
                speakEvidenceReceipts[learnerLanguages.active] = nil
            } else if let keyed = try? decoder.decode(LanguageKeyed<LanguageRecord>.self, from: data) {
                parkedLanguageRecords = keyed
            } else {
                // Never lose a language: the unreadable blob is kept beside its key.
                preserveCorrupt(data, key: Self.languageRecordsKey, in: defaults)
            }
        }
        // A parked record under the active code (left by a write interrupted between two
        // keys) is older than the live keys, which hold that language: the live record wins.
        if parkedLanguageRecords[learnerLanguages.active] != nil {
            parkedLanguageRecords[learnerLanguages.active] = nil
        }
        learnerLanguages = learnerLanguages.union(parkedLanguageRecords.languageCodes)
    }

    /// Write the list and the parked records when they changed (the coalesced write calls this).
    fileprivate func writeLearnerLanguages(to defaults: UserDefaults, encoder: JSONEncoder) {
        guard learnerLanguagesDirty else { return }
        learnerLanguagesDirty = false
        if let data = try? encoder.encode(learnerLanguages) { defaults.set(data, forKey: Self.learnerLanguagesKey) }
        if parkedLanguageRecords.languageCodes.isEmpty {
            defaults.removeObject(forKey: Self.languageRecordsKey)
        } else {
            var receipts = LanguageKeyed<[SpeakEvidenceReceipt]>()
            for code in parkedLanguageRecords.languageCodes { receipts[code] = speakEvidenceReceipts[code] }
            let data = receipts.languageCodes.isEmpty ? try? encoder.encode(parkedLanguageRecords)
                : try? encoder.encode(SpeakEvidenceParkedBlob(records: parkedLanguageRecords, receipts: receipts))
            if let data { defaults.set(data, forKey: Self.languageRecordsKey) }
        }
    }

    /// A reset, sign-out or another learner taking over: the other languages' records go
    /// with the record; the active language stays (like the language pair, a device choice).
    fileprivate func resetLearnerLanguages() {
        parkedLanguageRecords = LanguageKeyed()
        learnerLanguages = LearnerLanguages(active: learnerLanguages.active)
        learnerLanguagesDirty = true
    }
}

// MARK: - First open (wave 5; edit only inside this block). The rest is GuestMigration.swift and SignUpPrompt.swift.

extension AppStore {
    /// Every language's taste replaced by `keyed` (the current language's becomes `feedTaste`).
    /// For the account apply's taste merge (`applyFirstOpenFields`), which needs the parked tastes.
    func replaceAllFeedTastes(_ keyed: LanguageKeyed<FeedTaste>) {
        installFeedTastes(keyed)
    }

    /// The store's defaults domain (nil for an in-memory store), for the first-open state.
    var firstOpenDefaults: UserDefaults? { persistence }
}

// MARK: - Codex integration: per-language curriculum
//
// French keeps every path it had: `ConceptTaxonomy`, the bundled `FoundationContent.json` and the
// injected `foundationContent` / `probeContent` closures. A language with its own pack
// (`LanguageCurriculum`) reads its concept map, items, probes and placement bank from that pack
// instead. A language with neither behaves exactly as before this block existed.
extension AppStore {
    /// The pack of `code`, nil for French and for a language that has none.
    func curriculumPack(for code: String) -> LanguageCurriculum? {
        guard code != LanguageOffer.authoredContentLanguageCode else { return nil }
        if let known = curriculumPacks[code] { return known }
        let pack = curriculumProvider(code).flatMap { $0.languageCode == code ? $0 : nil }
        curriculumPacks[code] = pack
        return pack
    }

    /// The active language's own pack.
    var activePack: LanguageCurriculum? { curriculumPack(for: activeLanguageCode) }

    /// True when the active language has a curriculum to teach from: French's bundled one, or a pack.
    var activeLanguageHasCurriculum: Bool { activeLanguageHasAuthoredContent || activePack != nil }

    fileprivate func invalidateCurriculumCaches() {
        curriculumPacks = [:]
        teachableConceptIdCache = nil
        contentKeyCache = nil
        cachedTagLexicon = nil
    }

    /// The curriculum's seedable gaps for the active language.
    fileprivate func curriculumContent(_ now: Date) -> [GapItem] {
        activePack?.gaps(now: now) ?? foundationContent(now)
    }

    fileprivate func curriculumProbes(_ conceptId: String) -> [FoundationProbeContent] {
        activePack?.probes(for: conceptId) ?? probeContent(conceptId)
    }

    /// The skill card of a concept in the active language.
    func curriculumTeaching(for conceptId: String) -> FoundationTeachingContent? {
        if let pack = activePack { return pack.teaching(for: conceptId) }
        return FoundationContentLoader.teaching(for: conceptId)
    }

    /// A fresh record's concepts in the active language.
    fileprivate func curriculumSeedConcepts() -> [Concept] {
        activePack?.concepts ?? ConceptTaxonomy.seed()
    }

    /// `stored` brought in line with the map of `language`.
    fileprivate func refreshedConcepts(_ stored: [Concept], language: String) -> [Concept] {
        curriculumPack(for: language)?.refreshed(stored) ?? ConceptTaxonomy.refreshed(stored)
    }

    var curriculumBaseConceptIds: Set<String> { activePack?.baseConceptIds ?? ConceptTaxonomy.baseConceptIds }

    fileprivate var curriculumBaseOrder: [String] { activePack?.baseOrder ?? FoundationSeeder.baseConceptIds }

    fileprivate var curriculumBridgeConceptIds: [String] { activePack?.bridgeOrder ?? FoundationSeeder.bridgeConceptIds }

    fileprivate func curriculumFirstRunConceptIds(seededMastered: [String]) -> [String] {
        activePack?.firstRunConceptIds(seededMastered: seededMastered)
            ?? FoundationSeeder.firstRunConceptIds(seededMastered: seededMastered)
    }

    /// A pack language's cards with the pack's current content and levels applied (the same
    /// refresh French gets from its bundled file); nil when the active language has no pack.
    fileprivate func packSeededGaps(_ items: [GapItem], now: Date = Date()) -> [GapItem]? {
        guard let pack = activePack else { return nil }
        let refreshed = FoundationContentLoader.refreshSeeded(items, content: pack.gaps(now: now), now: now)
        return FoundationContentLoader.relevelledSeeded(refreshed, levelOf: { pack.level(of: $0) })
    }
}
