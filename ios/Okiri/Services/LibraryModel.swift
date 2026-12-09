//
//  LibraryModel.swift
//  Okiri
//
//  What the Library and the swipe review decide (redesign pass 2), view-free:
//
//  • Library replaces My words. It holds four segments: words, phrases, concepts
//    (each authored grammar skill with its mastery state and whether its full
//    lesson was passed) and saved clips (`AppStore.savedFeedItems`).
//  • Words and phrases are what the learner has MET: anything they saved
//    themselves, and curriculum they have been asked at least once. Seeded
//    curriculum nobody has taught yet is not in the Library — day one would
//    otherwise open on hundreds of words the learner has never seen.
//  • Review is a card stack: swipe right "knew it", left "again". It reuses the
//    existing review scheduling — `AppStore.dueNow` first, the spaced-repetition
//    queue when nothing is due — and books every verdict through `recordReview`.
//  • The lesson's level moment: a level-up, a full lesson passed, or how far a
//    full lesson fell short of the pass mark (`LevelProgress`).
//
//  Nothing here is French: names come from the taxonomy and content, every other
//  string is English UI copy.
//

import Foundation

// MARK: - Segments

/// The Library's four segments.
nonisolated enum LibrarySegment: String, CaseIterable, Identifiable, Hashable, Sendable {
    case words, phrases, concepts, clips

    var id: String { rawValue }

    var title: String {
        switch self {
        case .words: return "Words"
        case .phrases: return "Phrases"
        case .concepts: return "Concepts"
        case .clips: return "Saved clips"
        }
    }

    var systemImage: String {
        switch self {
        case .words: return "textformat.abc"
        case .phrases: return "text.quote"
        case .concepts: return "puzzlepiece.extension.fill"
        case .clips: return "bookmark.fill"
        }
    }

    /// The empty state's headline.
    var emptyTitle: String {
        switch self {
        case .words: return "No words yet"
        case .phrases: return "No phrases yet"
        case .concepts: return "No concepts yet"
        case .clips: return "No saved clips yet"
        }
    }

    /// The empty state's line: where this segment fills from.
    var emptyLine: String {
        switch self {
        case .words: return "Words you meet in lessons and save from the feed, reading or Speak land here."
        case .phrases: return "Phrases you save from clips, articles and conversations land here."
        case .concepts: return "The grammar skills you can learn appear here with how well you know them."
        case .clips: return "Tap the bookmark on any clip or article in For you to keep it here."
        }
    }
}

// MARK: - Words and phrases

nonisolated enum LibraryCatalog {
    /// Whether the learner has met this card: they saved it themselves, or a lesson
    /// has asked it at least once (mastered cards have been asked). Probes are never
    /// cards. Never-asked seeded curriculum is taught by lessons, not listed here.
    static func hasMet(_ gap: GapItem) -> Bool {
        guard !gap.isProbe else { return false }
        return gap.sourceType != .foundation || !gap.isNew || gap.isMastered
    }

    /// Whether a card reads as a phrase: `Tuning.libraryPhraseMinWords` words or more.
    static func isPhrase(_ french: String) -> Bool {
        let words = french.split(whereSeparator: { $0.isWhitespace })
        return words.count >= Tuning.libraryPhraseMinWords
    }

    /// The cards of one segment (`.words` or `.phrases`; the others hold no cards).
    static func cards(_ gaps: [GapItem], in segment: LibrarySegment) -> [GapItem] {
        switch segment {
        case .words: return gaps.filter { hasMet($0) && !isPhrase($0.frenchWord) }
        case .phrases: return gaps.filter { hasMet($0) && isPhrase($0.frenchWord) }
        case .concepts, .clips: return []
        }
    }

    /// Cards in one category, or all of them for nil.
    static func filter(_ gaps: [GapItem], category: GapCategory?) -> [GapItem] {
        guard let category else { return gaps }
        return gaps.filter { $0.category == category }
    }

    /// The categories with at least one card, in the taxonomy's order (the chips).
    static func categories(in gaps: [GapItem]) -> [GapCategory] {
        let present = Set(gaps.map { $0.category })
        return GapCategory.allCases.filter { present.contains($0) }
    }

    /// How many cards each category holds.
    static func counts(_ gaps: [GapItem]) -> [GapCategory: Int] {
        var out: [GapCategory: Int] = [:]
        for gap in gaps { out[gap.category, default: 0] += 1 }
        return out
    }
}

// MARK: - Concepts

/// Where an authored concept stands for the learner.
nonisolated enum LibraryConceptStatus: String, CaseIterable, Hashable, Sendable {
    case mastered, slipping, learning, notStarted

    var label: String {
        switch self {
        case .mastered: return "Mastered"
        case .slipping: return "Needs a refresh"
        case .learning: return "Learning"
        case .notStarted: return "Not started"
        }
    }

    static func of(_ state: Concept.MasteryState) -> LibraryConceptStatus {
        switch state {
        case .mastered: return .mastered
        case .learning: return .learning
        case .neverObserved: return .notStarted
        }
    }

    /// A concept's status as the learner sees it (wave 2): "Mastered" only under the
    /// rule (`MasteryRule.isMastered`, with its hysteresis), "Needs a refresh" once that
    /// mastery has slipped, else learning or not started. Never the engine's own belief,
    /// which dips and recovers quietly below what the learner earned.
    static func of(_ concept: Concept) -> LibraryConceptStatus {
        switch concept.masteryStatus {
        case .mastered: return .mastered
        case .slipping: return .slipping
        case .learning: return concept.state == .neverObserved ? .notStarted : .learning
        }
    }
}

/// One authored concept as a Library tile.
nonisolated struct LibraryConcept: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    /// The concept's one-line teaching summary (existing content).
    let summary: String
    let category: GapCategory
    let level: CEFRLevel
    let status: LibraryConceptStatus
    /// The concept's mastery estimate, 0…1 (`Concept.mastery`); 0 before any evidence.
    let mastery: Double
    /// Its full lesson was passed (`AppStore.fullLessonPasses`).
    let passedFullLesson: Bool
    /// Cards of this concept the learner has met.
    let metCards: Int
    /// Produced, not only recognised (wave 4, the productive flag); `.notYet` says nothing.
    var production: ConceptProduction = .notYet

    /// The tile's status line: "Mastered · Full lesson passed", "Learning · Used it yourself".
    var statusLine: String {
        var parts = [status.label]
        if passedFullLesson { parts.append(LibraryCopy.fullLessonPassed) }
        if let line = productionLine { parts.append(line) }
        return parts.joined(separator: " · ")
    }

    /// What VoiceOver reads for the tile.
    var spoken: String {
        var parts = [name, level.rawValue, status.label]
        if passedFullLesson { parts.append(LibraryCopy.fullLessonPassed) }
        if let line = productionLine { parts.append(line) }
        return parts.joined(separator: ", ")
    }

    /// The production line where it says something: always for a recognition-only
    /// concept, and while learning (used yourself yet, or only recognised). A mastered
    /// concept's proof already includes its productive use.
    var productionLine: String? {
        if production == .recognitionOnly { return production.label }
        return status == .learning ? production.label : nil
    }
}

/// The Concepts segment's filter chips.
nonisolated enum LibraryConceptFilter: String, CaseIterable, Identifiable, Hashable, Sendable {
    case all, passed, mastered, slipping, learning, notStarted

    /// The chips to show for these concepts: every filter, except "Needs a refresh"
    /// while nothing has slipped (wave 2: the chip appears when it has something to say).
    static func chips(for concepts: [LibraryConcept]) -> [LibraryConceptFilter] {
        allCases.filter { $0 != .slipping || concepts.contains { $0.status == .slipping } }
    }

    var id: String { rawValue }

    var title: String {
        switch self {
        case .all: return "All"
        case .passed: return "Lesson passed"
        case .mastered: return LibraryConceptStatus.mastered.label
        case .slipping: return LibraryConceptStatus.slipping.label
        case .learning: return LibraryConceptStatus.learning.label
        case .notStarted: return LibraryConceptStatus.notStarted.label
        }
    }

    func includes(_ concept: LibraryConcept) -> Bool {
        switch self {
        case .all: return true
        case .passed: return concept.passedFullLesson
        case .mastered: return concept.status == .mastered
        case .slipping: return concept.status == .slipping
        case .learning: return concept.status == .learning
        case .notStarted: return concept.status == .notStarted
        }
    }
}

extension LibraryCatalog {
    /// Every authored (teachable) concept once, band by band, in teaching order
    /// within a band (`LearnPath.ordered`, the order the Learn path shows).
    static func concepts(_ concepts: [Concept], teachable: Set<String>, passed: Set<String>,
                         metCards: [String: Int]) -> [LibraryConcept] {
        var seen: Set<String> = []
        var byBand: [CEFRLevel: [Concept]] = [:]
        for concept in concepts where teachable.contains(concept.id) && seen.insert(concept.id).inserted {
            byBand[concept.cefrLevel, default: []].append(concept)
        }
        var out: [LibraryConcept] = []
        for level in CEFRLevel.allCases {
            guard let band = byBand[level] else { continue }
            for concept in LearnPath.ordered(band) {
                out.append(LibraryConcept(
                    id: concept.id, name: concept.name, summary: concept.description,
                    category: concept.category, level: concept.cefrLevel,
                    status: LibraryConceptStatus.of(concept),
                    mastery: concept.observationCount > 0 ? concept.mastery : 0,
                    passedFullLesson: passed.contains(concept.id),
                    metCards: metCards[concept.id] ?? 0,
                    production: concept.production))
            }
        }
        return out
    }

    static func filter(_ concepts: [LibraryConcept], by filter: LibraryConceptFilter) -> [LibraryConcept] {
        concepts.filter { filter.includes($0) }
    }

    /// Met cards per concept id.
    static func metCardsByConcept(_ gaps: [GapItem]) -> [String: Int] {
        var out: [String: Int] = [:]
        for gap in gaps where hasMet(gap) {
            if let id = gap.conceptId { out[id, default: 0] += 1 }
        }
        return out
    }
}

// MARK: - Saved clips

/// The Saved clips segment's filter chips.
nonisolated enum LibraryClipFilter: String, CaseIterable, Identifiable, Hashable, Sendable {
    case all, videos, articles

    var id: String { rawValue }

    var title: String {
        switch self {
        case .all: return "All"
        case .videos: return "Videos"
        case .articles: return "Articles"
        }
    }

    func includes(_ kind: FeedKind) -> Bool {
        switch self {
        case .all: return true
        case .videos: return kind == .short || kind == .clip
        case .articles: return kind == .news
        }
    }
}

extension LibraryCatalog {
    static func clips(_ saved: [SavedFeedItem], filter: LibraryClipFilter) -> [SavedFeedItem] {
        saved.filter { filter.includes($0.kind) }
    }
}

// MARK: - Named review sets

nonisolated struct LibraryReviewSet: Codable, Identifiable, Hashable, Sendable {
    let id: UUID
    var name: String
    var cardIDs: Set<String> = []
}

/// A review screen holds this value, so an open screen cannot follow card IDs
/// into another learner's record or another target.
nonisolated struct LibraryReviewScope: Hashable, Sendable {
    let recordID: UUID
    let learnerID: String?
    let target: String
}

extension AppStore {
    var libraryReviewScope: LibraryReviewScope {
        LibraryReviewScope(recordID: libraryReviewRecordID, learnerID: lastSignedInUserId,
                           target: activeLanguageCode)
    }

    var libraryReviewSets: [LibraryReviewSet] {
        guard loadError == nil else { return [] }
        return libraryReviewSetsByLanguage[activeLanguageCode] ?? []
    }

    var libraryReviewCandidates: [GapItem] {
        guard loadError == nil else { return [] }
        return gaps.filter { isInActiveLibrary($0) && LibraryCatalog.hasMet($0) }
    }

    func libraryReviewSet(_ id: UUID, access: LibraryAccess? = nil) -> LibraryReviewSet? {
        guard canAccessLibraryReview(access) else { return nil }
        return libraryReviewSets.first { $0.id == id }
    }

    private func canAccessLibraryReview(_ access: LibraryAccess?) -> Bool {
        (access ?? personalLibraryAccess) == personalLibraryAccess
    }

    @discardableResult
    func createLibraryReviewSet(named name: String, scope: LibraryReviewScope,
                                access: LibraryAccess? = nil) -> LibraryReviewSet? {
        let title = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty, scope == libraryReviewScope, loadError == nil,
              canAccessLibraryReview(access) else { return nil }
        let set = LibraryReviewSet(id: UUID(), name: title)
        writeLibraryReviewSets(libraryReviewSets + [set])
        return set
    }

    func renameLibraryReviewSet(_ id: UUID, to name: String, access: LibraryAccess? = nil) {
        let title = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty, canAccessLibraryReview(access) else { return }
        updateLibraryReviewSet(id) { $0.name = title }
    }

    func deleteLibraryReviewSet(_ id: UUID, access: LibraryAccess? = nil) {
        guard libraryReviewSet(id, access: access) != nil else { return }
        writeLibraryReviewSets(libraryReviewSets.filter { $0.id != id })
    }

    func setLibraryReviewMembership(cardID: String, in setID: UUID, included: Bool,
                                    access: LibraryAccess? = nil) {
        let caller = access ?? personalLibraryAccess
        guard canAccessLibraryReview(caller) else { return }
        if included, openLibraryCard(LibraryCardReference(cardID: cardID, access: caller), access: caller) == nil {
            return
        }
        updateLibraryReviewSet(setID) { set in
            if included {
                set.cardIDs.insert(cardID)
            } else {
                set.cardIDs.remove(cardID)
            }
        }
    }

    private func updateLibraryReviewSet(_ id: UUID, edit: (inout LibraryReviewSet) -> Void) {
        var sets = libraryReviewSets
        guard let index = sets.firstIndex(where: { $0.id == id }) else { return }
        let previous = sets[index]
        edit(&sets[index])
        guard sets[index] != previous else { return }
        writeLibraryReviewSets(sets)
    }

    private func isInActiveLibrary(_ gap: GapItem) -> Bool {
        (gap.language ?? TargetLanguageConfig.legacySaveLanguageCode) == activeLanguageCode
    }
}

// MARK: - Swipe review

/// A swipe: right is "knew it", left is "again".
nonisolated enum SwipeVerdict: String, CaseIterable, Hashable, Sendable {
    case knewIt, again

    var correct: Bool { self == .knewIt }

    /// The FSRS grade the verdict books (`Tuning.swipeReviewKnewGrade` for a right swipe).
    var grade: ReviewGrade { self == .knewIt ? Tuning.swipeReviewKnewGrade : .again }

    var title: String { self == .knewIt ? "Knew it" : "Again" }
}

/// The cards one swipe review asks, and whether they are due or a review ahead.
nonisolated struct SwipeReviewQueue: Hashable, Sendable {
    let gapIds: [String]
    /// True when the cards are due now; false for a review ahead of schedule.
    let isDue: Bool
    var scope: LibraryReviewScope? = nil
    var setID: UUID? = nil

    var isEmpty: Bool { gapIds.isEmpty }
    var count: Int { gapIds.count }
}

nonisolated enum SwipeReviewRules {
    /// Whether a card can stand on a swipe card: met, not a probe, and with a
    /// meaning on its back (a capture still waiting for its gloss cannot be judged).
    static func isReviewable(_ gap: GapItem) -> Bool {
        LibraryCatalog.hasMet(gap) && !gap.needsTranslation
            && !gap.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    /// The deck: what is due now (`AppStore.dueNow`) when anything reviewable is,
    /// otherwise the spaced-repetition queue (`AppStore.reviewQueue`) as a review
    /// ahead — the same due-first rule the Today card's review follows. Weakest
    /// first, each card once, at most `limit`.
    static func queue(due: [GapItem], ahead: [GapItem], now: Date, limit: Int) -> SwipeReviewQueue {
        let dueCards = ordered(due.filter(isReviewable), now: now, limit: limit)
        if !dueCards.isEmpty { return SwipeReviewQueue(gapIds: dueCards, isDue: true) }
        return SwipeReviewQueue(gapIds: ordered(ahead.filter(isReviewable), now: now, limit: limit), isDue: false)
    }

    private static func ordered(_ gaps: [GapItem], now: Date, limit: Int) -> [String] {
        var seen: Set<String> = []
        let unique = gaps.filter { seen.insert($0.id).inserted }
        let sorted = unique.enumerated().sorted { a, b in
            let ra = a.element.retrievability(at: now), rb = b.element.retrievability(at: now)
            return ra != rb ? ra < rb : a.offset < b.offset
        }
        return Array(sorted.prefix(max(0, limit)).map { $0.element.id })
    }

    /// The verdict a released drag commits to: past `Tuning.swipeReviewCommitDistance`
    /// either way (the predicted end counts, so a quick flick commits too), else
    /// nil and the card springs back.
    static func verdict(dragWidth: Double, predictedEndWidth: Double,
                        commitDistance: Double = Tuning.swipeReviewCommitDistance) -> SwipeVerdict? {
        let reach = abs(predictedEndWidth) > abs(dragWidth) ? predictedEndWidth : dragWidth
        if reach >= commitDistance { return .knewIt }
        if reach <= -commitDistance { return .again }
        return nil
    }
}

/// One swipe review session: the cards in order and the verdicts so far.
nonisolated struct SwipeReviewDeck: Hashable, Sendable {
    let gapIds: [String]
    private(set) var verdicts: [SwipeVerdict?] = []

    init(gapIds: [String]) {
        self.gapIds = gapIds
    }

    var count: Int { gapIds.count }
    /// Cards judged so far.
    var position: Int { verdicts.count }
    var isFinished: Bool { position >= gapIds.count }
    /// The card on top, nil once every card is judged.
    var currentId: String? { isFinished ? nil : gapIds[position] }
    /// The card under it, for the stack.
    var nextId: String? { position + 1 < gapIds.count ? gapIds[position + 1] : nil }

    var knewCount: Int { verdicts.filter { $0 == .knewIt }.count }
    var againCount: Int { verdicts.filter { $0 == .again }.count }
    /// The cards swiped "again", in order.
    var againIds: [String] {
        zip(gapIds, verdicts).filter { $0.1 == .again }.map { $0.0 }
    }

    /// The story segments: the current card's segment is the one being judged.
    var segmentCurrent: Int { min(position, max(count - 1, 0)) }
    var segmentFill: Double { isFinished ? 1 : 0 }

    /// Judge the card on top; returns its id, nil when the deck is finished.
    @discardableResult
    mutating func record(_ verdict: SwipeVerdict?) -> String? {
        guard let id = currentId else { return nil }
        verdicts.append(verdict)
        return id
    }
}

extension AppStore {
    /// The swipe review's cards right now (`SwipeReviewRules.queue`). Foundation
    /// cards of a concept still waiting on its prerequisites are left out, as
    /// `dueNow` leaves them out.
    func swipeReviewQueue(setID: UUID? = nil, access: LibraryAccess? = nil, now: Date = Date(),
                          limit: Int = Tuning.swipeReviewSessionSize) -> SwipeReviewQueue {
        guard canAccessLibraryReview(access) else {
            return SwipeReviewQueue(gapIds: [], isDue: false)
        }
        let blocked = prerequisiteBlockedConceptIds
        let members = setID.flatMap { libraryReviewSet($0)?.cardIDs }
        let includes: (GapItem) -> Bool = { card in
            self.isInActiveLibrary(card) && (setID == nil || members?.contains(card.id) == true)
        }
        let ahead = reviewQueue(at: now).filter { includes($0) && !isPrerequisiteBlocked($0, blocked: blocked) }
        var queue = SwipeReviewRules.queue(due: dueNow(at: now).filter(includes), ahead: ahead,
                                           now: now, limit: limit)
        queue.scope = libraryReviewScope
        queue.setID = setID
        return queue
    }

    func swipeReviewCard(_ gapID: String, in queue: SwipeReviewQueue, access: LibraryAccess? = nil) -> GapItem? {
        let caller = access ?? personalLibraryAccess
        guard loadError == nil, queue.scope == libraryReviewScope, queue.gapIds.contains(gapID),
              let card = openLibraryCard(LibraryCardReference(cardID: gapID, access: caller), access: caller),
              SwipeReviewRules.isReviewable(card) else { return nil }
        if let setID = queue.setID, libraryReviewSet(setID)?.cardIDs.contains(gapID) != true {
            return nil
        }
        return card
    }

    @discardableResult
    func recordSwipeReview(gapId: String, in queue: SwipeReviewQueue, verdict: SwipeVerdict,
                           access: LibraryAccess? = nil, now: Date = Date()) -> Bool {
        guard swipeReviewCard(gapId, in: queue, access: access) != nil else { return false }
        recordSwipeReview(gapId: gapId, verdict: verdict, now: now)
        return true
    }

    /// Book one swipe through the existing review scheduling. A self-judged card is
    /// lighter evidence than an answered question (`Tuning.swipeReviewEvidenceWeight`)
    /// and never stands as a check-in on a mastered concept.
    func recordSwipeReview(gapId: String, verdict: SwipeVerdict, now: Date = Date()) {
        recordReview(gapId: gapId, correct: verdict.correct, grade: verdict.grade,
                     conceptWeight: Tuning.swipeReviewEvidenceWeight, isCheckIn: false, now: now)
    }

    /// The Library's words and phrases (`LibraryCatalog.cards`), mastered ones included.
    func libraryCards(_ segment: LibrarySegment) -> [GapItem] {
        LibraryCatalog.cards(gaps, in: segment)
    }

    /// The Library's concepts: every authored concept with its state and pass.
    var libraryConcepts: [LibraryConcept] {
        LibraryCatalog.concepts(concepts, teachable: teachableConceptIds(), passed: passedConceptIds,
                                metCards: LibraryCatalog.metCardsByConcept(gaps))
    }

    /// The cards a concept's "Practice" scopes a lesson to: every card of the
    /// concept the learner can see (probes never), met or not — the lesson teaches
    /// what is new. Empty when nothing is seeded for it yet, and then the concept
    /// offers no practice button (its full lesson lives in Learn).
    func libraryPracticeIds(conceptId: String) -> [String] {
        gaps(forConcept: conceptId).filter { !$0.isProbe }.map { $0.id }
    }

    /// The source page first verifies the exact episode or moment against its
    /// current catalogue. Store the provider asset and window as separate identities.
    @discardableResult
    func saveSourceVideo(_ target: SourcePlayTarget, source: SourceRef, access: LibraryAccess,
                         now: Date = Date()) -> Bool {
        guard access == personalLibraryAccess, loadError == nil,
              !feedTaste.isUnplayable(videoId: target.video.videoId),
              let bookmark = SavedFeedItem(sourceVideo: target, source: source, savedAt: now) else { return false }
        if isSourceVideoSaved(target, source: source, access: access) { return true }
        savedFeedItems.insert(bookmark, at: 0)
        if savedFeedItems.count > Tuning.feedSavedCap {
            savedFeedItems.removeLast(savedFeedItems.count - Tuning.feedSavedCap)
        }
        save()
        return true
    }

    func isSourceVideoSaved(_ target: SourcePlayTarget, source: SourceRef, access: LibraryAccess) -> Bool {
        guard access == personalLibraryAccess else { return false }
        return savedFeedItems.contains { bookmark in
            bookmark.sourcePageRef?.key.utf8.elementsEqual(source.key.utf8) == true
                && bookmark.videoId == target.video.videoId && bookmark.videoWindow == target.moment
        }
    }

    /// Remove a saved clip from the Library (the same change the Profile grid makes).
    func removeSavedClip(id: String) {
        savedFeedItems.removeAll { $0.id == id }
        save(pushToCloud: false)
    }
}

// MARK: - The lesson's level moment

/// What the completion screen says about the level: a level-up, a full lesson
/// passed, or how far this full lesson fell short of the pass mark.
nonisolated struct LessonLevelMoment: Hashable, Sendable {
    enum Kind: Hashable, Sendable {
        case levelUp(from: CEFRLevel, to: CEFRLevel)
        case passed(conceptName: String)
        case notYet(conceptName: String)
    }

    let kind: Kind
    /// The level ring after the lesson.
    let badge: LevelRingBadge

    var isLevelUp: Bool {
        if case .levelUp = kind { return true }
        return false
    }

    var title: String {
        switch kind {
        case .levelUp(_, let to): return "Level up! You've reached \(to.rawValue)"
        case .passed: return LibraryCopy.fullLessonPassed
        case .notYet: return "Almost a pass"
        }
    }

    var line: String {
        switch kind {
        case .levelUp(let from, _):
            return "You've mastered every \(from.rawValue) skill."
        case .passed(let name):
            return "\(name) is on its way to mastery. \(badge.goalLine)."
        case .notYet(let name):
            let percent = Int((Tuning.fullLessonPassAccuracy * 100).rounded())
            return "Score \(percent)% or more on \(name) to pass it. \(badge.goalLine)."
        }
    }

    var spoken: String { "\(title). \(line) \(badge.spoken)." }

    /// The moment for one finished lesson. A pending level-up wins; otherwise only a
    /// full lesson (one with a target concept, not a capstone) played to the end
    /// says anything: passed for the first time, or not passed. A concept passed
    /// before says nothing new.
    static func make(levelUp: LevelUpEvent?, targetName: String?, wasPassed: Bool, isPassed: Bool,
                     completed: Bool, isCapstone: Bool, badge: LevelRingBadge) -> LessonLevelMoment? {
        if let levelUp {
            return LessonLevelMoment(kind: .levelUp(from: levelUp.from, to: levelUp.to), badge: badge)
        }
        guard let targetName, completed, !isCapstone, !wasPassed else { return nil }
        return LessonLevelMoment(kind: isPassed ? .passed(conceptName: targetName) : .notYet(conceptName: targetName),
                                 badge: badge)
    }

    /// The lesson intro's note where the hearts rule used to be (pass 2: no hearts).
    /// A full lesson says what passing it means; a capstone says its first answers
    /// count; a review says mistakes never end it.
    static func introNote(isCapstone: Bool, targetName: String?, alreadyPassed: Bool) -> String {
        if isCapstone { return "A capstone is a check, not a drill: your first answers count." }
        guard let targetName, !alreadyPassed else {
            return "Mistakes never end a lesson. Missed items come back until they stick."
        }
        let percent = Int((Tuning.fullLessonPassAccuracy * 100).rounded())
        return "Score \(percent)% or more to pass \(targetName) and move toward your next level. Mistakes never end a lesson."
    }
}

// MARK: - Copy

nonisolated enum LibraryCopy {
    static let title = "Library"
    static let fullLessonPassed = "Full lesson passed"
    static let startReview = "Start review"
    static let mixedPractice = "Mixed practice"

    /// The hero's headline: cards due, a review ahead, or all caught up.
    static func reviewTitle(_ queue: SwipeReviewQueue) -> String {
        if queue.isEmpty { return "All caught up" }
        return queue.isDue ? "\(queue.count) to review" : "Review ahead"
    }

    /// The hero's line under the headline.
    static func reviewLine(_ queue: SwipeReviewQueue, upcoming: Int) -> String {
        if queue.isEmpty {
            return upcoming > 0 ? "\(upcoming) coming up soon. Nothing is due right now."
                                : "Nothing is due right now."
        }
        if queue.isDue { return "Swipe right if you knew it, left to see it again." }
        return "Nothing is due yet — go over \(queue.count) card\(queue.count == 1 ? "" : "s") early."
    }

    /// "12 cards" for a segment chip's VoiceOver label.
    static func count(_ n: Int, of segment: LibrarySegment) -> String {
        switch segment {
        case .words: return "\(n) word\(n == 1 ? "" : "s")"
        case .phrases: return "\(n) phrase\(n == 1 ? "" : "s")"
        case .concepts: return "\(n) concept\(n == 1 ? "" : "s")"
        case .clips: return "\(n) saved"
        }
    }

    /// The swipe review's end line.
    static func reviewSummary(knew: Int, total: Int) -> String {
        guard total > 0 else { return "Nothing to review right now." }
        if knew == total { return "You knew all \(total). They'll come back later, spaced out." }
        return "You knew \(knew) of \(total). The rest come back sooner."
    }

    /// The hint under a card's front.
    static let flipHint = "Tap to see the meaning"
    static let swipeHint = "Swipe right if you knew it, left for again"
}
