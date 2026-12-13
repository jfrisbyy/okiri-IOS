//
//  LearnHome.swift
//  Okiri
//
//  What the feed-first home decides (redesign pass 2), view-free: the level ring
//  every surface shows (top-left button, Today card, Learn, Profile), the Learn
//  page's path through units and full lessons, its practice modules and tools,
//  and which existing lesson start each home action uses.
//
//  The displayed level follows `LevelProgress` (full lessons passed), never the
//  engine's θ band. Every lesson start reuses `LessonPipeline`: "Continue" is the
//  smart lesson, "Mix it up" the existing mixed practice, "Review" the existing
//  due-now review. Nothing here picks items, and nothing here is French: concept
//  names come from the taxonomy and every other string is English UI copy.
//

import Foundation

// MARK: - Level ring

/// The level ring, as every home surface draws it.
nonisolated struct LevelRingBadge: Hashable, Sendable {
    /// The displayed level (`AppStore.certifiedLevel`).
    let level: CEFRLevel
    /// Progress through that level's skills (mastered under the rule, D6).
    let progress: BandProgress
    /// The level after it, nil at the top.
    let next: CEFRLevel?

    /// The A1 floor used for lesson selection is provisional during calibration.
    let isFindingLevel: Bool
    var displayedLevel: CEFRLevel? { isFindingLevel ? nil : level }

    /// Inside the ring.
    var badge: String { displayedLevel?.rawValue ?? "…" }
    /// The ring's fill, 0…1.
    var fraction: Double { progress.fraction }

    /// "3 of 12 skills mastered", or what stands in for it. A skill counts once it
    /// is mastered under the rule (`MasteryRule`), from lessons or the feed.
    var line: String {
        if isFindingLevel { return "Finding your level" }
        guard progress.total > 0 else { return "\(level.rawValue) lessons are on their way" }
        if progress.isPassed { return "Every \(level.rawValue) skill mastered" }
        return "\(progress.mastered) of \(progress.total) skills mastered"
    }

    /// What the ring counts toward.
    var goalLine: String {
        if isFindingLevel { return "Your answers help set your starting point" }
        guard let next else { return "The top level — keep it sharp" }
        guard progress.total > 0 else { return "New lessons will open the way to \(next.rawValue)" }
        let left = progress.remaining
        return "\(left) more skill\(left == 1 ? "" : "s") to master to reach \(next.rawValue)"
    }

    /// What VoiceOver reads for the ring.
    var spoken: String { isFindingLevel ? line : "Level \(level.rawValue), \(line)" }

    /// Profile's line under the name: "Learning French · A2".
    func learningLine(language: String) -> String { "Learning \(language) · \(isFindingLevel ? line : badge)" }

    static func make(level: CEFRLevel, progress: BandProgress, findingLevel: Bool = false) -> LevelRingBadge {
        LevelRingBadge(level: level, progress: progress, next: LevelProgress.next(after: level),
                       isFindingLevel: findingLevel)
    }
}

// MARK: - Lesson starts

/// The home actions that start a lesson. Each one reuses an existing start.
nonisolated enum LearnStart: String, Hashable, Sendable, CaseIterable {
    /// The next full lesson: the selector's smart lesson.
    case continueLesson
    /// A mixed session over everything the learner is working on (`SelectionScope.mixed`).
    case mixItUp
    /// What is due now, or the review queue when nothing is (`DeckView`'s rule).
    case review
    /// The capstone quiz, when its cadence says one is ready.
    case capstone

    /// The scope a review uses: what is due now, else the spaced-repetition queue.
    static func reviewScope(dueNow: Int) -> SelectionScope {
        dueNow > 0 ? .dueNow : .reviewQueue
    }
}

// MARK: - Learn path

/// Where one concept stands on the Learn path.
nonisolated enum LearnStepState: String, Hashable, Sendable {
    /// Its full lesson was passed (`AppStore.fullLessonPasses`).
    case passed
    /// The selector teaches it next ("Continue").
    case next
    /// It has been the spine of a lesson, not yet passed.
    case started
    /// Not taught yet.
    case upcoming

    /// The short status under the concept's name; nil for an upcoming step.
    var label: String? {
        switch self {
        case .passed: return "Passed"
        case .next: return "Up next"
        case .started: return "In progress"
        case .upcoming: return nil
        }
    }
}

/// One concept on the path.
nonisolated struct LearnStep: Hashable, Sendable, Identifiable {
    let id: String
    /// The concept's existing name.
    let name: String
    /// The concept's one-line teaching summary (existing content).
    let summary: String
    let category: GapCategory
    let state: LearnStepState
}

/// One unit of the path: a level's authored concepts, in teaching order.
nonisolated struct LearnUnit: Hashable, Sendable, Identifiable {
    /// 1-based position on the path.
    let number: Int
    let level: CEFRLevel
    let steps: [LearnStep]
    /// The displayed level is this unit's level.
    let isCurrent: Bool

    var id: String { level.rawValue }
    var passed: Int { steps.filter { $0.state == .passed }.count }
    var total: Int { steps.count }

    /// "Unit 1 · A1 Beginner".
    var title: String { "Unit \(number) · \(level.rawValue) \(LearnPath.bandName(level))" }
    /// "4 of 31 passed".
    var progressLine: String { "\(passed) of \(total) passed" }
}

nonisolated enum LearnPath {
    /// The everyday name of a CEFR band.
    static func bandName(_ level: CEFRLevel) -> String {
        switch level {
        case .A1: return "Beginner"
        case .A2: return "Elementary"
        case .B1: return "Intermediate"
        case .B2: return "Upper intermediate"
        case .C1: return "Advanced"
        case .C2: return "Mastery"
        }
    }

    /// The level guide's line under its title: where placement put the learner (if
    /// it ran) and the level now being worked on.
    static func levelSheetLine(placed: Bool, assessedLevel: CEFRLevel, level: CEFRLevel) -> String {
        let working = "working on \(level.rawValue): master its skills, in lessons or the feed, to move up"
        return placed ? "Placed at \(assessedLevel.rawValue) · \(working)" : "You're \(working)"
    }

    /// Teaching order: every concept after its prerequisites that are in the same
    /// list, otherwise in the order given (the taxonomy's). A prerequisite cycle
    /// never drops a concept: the first one left goes next.
    static func ordered(_ concepts: [Concept]) -> [Concept] {
        let ids = Set(concepts.map { $0.id })
        var placed: Set<String> = []
        var remaining = concepts
        var out: [Concept] = []
        out.reserveCapacity(concepts.count)
        while !remaining.isEmpty {
            let index = remaining.firstIndex { concept in
                concept.prerequisites.allSatisfy { !ids.contains($0) || placed.contains($0) || $0 == concept.id }
            } ?? remaining.startIndex
            let concept = remaining.remove(at: index)
            placed.insert(concept.id)
            out.append(concept)
        }
        return out
    }

    /// The step state for one concept.
    static func state(of id: String, passed: Set<String>, started: Set<String>,
                      nextConceptId: String?) -> LearnStepState {
        if passed.contains(id) { return .passed }
        if id == nextConceptId { return .next }
        if started.contains(id) { return .started }
        return .upcoming
    }

    /// The path: one unit per band that has authored (teachable) concepts, in band
    /// order. A concept listed twice counts once, at its first band (the rule
    /// `AppStore.authoredConceptsByBand` uses).
    static func units(concepts: [Concept], teachable: Set<String>, passed: Set<String>,
                      started: Set<String>, nextConceptId: String?, current: CEFRLevel?) -> [LearnUnit] {
        var seen: Set<String> = []
        var byBand: [CEFRLevel: [Concept]] = [:]
        for concept in concepts where teachable.contains(concept.id) && seen.insert(concept.id).inserted {
            byBand[concept.cefrLevel, default: []].append(concept)
        }
        var units: [LearnUnit] = []
        for level in CEFRLevel.allCases {
            guard let band = byBand[level], !band.isEmpty else { continue }
            let steps = ordered(band).map { concept in
                LearnStep(id: concept.id, name: concept.name, summary: concept.description,
                          category: concept.category,
                          state: state(of: concept.id, passed: passed, started: started,
                                       nextConceptId: nextConceptId))
            }
            units.append(LearnUnit(number: units.count + 1, level: level, steps: steps,
                                   isCurrent: level == current))
        }
        return units
    }
}

// MARK: - Practice modules and tools

/// The practice modules on Learn — all open (pass 2), in the owner's order.
nonisolated enum LearnModule: String, Hashable, Sendable, CaseIterable, Identifiable {
    case speak, talk, read, review, listen, watch

    var id: String { rawValue }

    var title: String {
        switch self {
        case .speak: return "Speak"
        case .talk: return "Talk"
        case .read: return "Read"
        case .review: return "Review"
        case .listen: return "Listen"
        case .watch: return "Watch"
        }
    }

    /// One English line under the title (Review's is its live count instead).
    var subtitle: String {
        switch self {
        case .speak: return "Say it out loud, get feedback"
        case .talk: return "A live conversation"
        case .read: return "Stories and news at your level"
        case .review: return "Keep your words fresh"
        case .listen: return "Dialogues and stories by ear"
        case .watch: return "Videos with tappable subtitles"
        }
    }

    var systemImage: String {
        switch self {
        case .speak: return "mic.fill"
        case .talk: return "phone.bubble.fill"
        case .read: return "book.fill"
        case .review: return "square.stack.3d.up.fill"
        case .listen: return "headphones"
        case .watch: return "play.rectangle.fill"
        }
    }

    /// The activity the module practises (time credit); nil for Review, a lesson.
    var modality: LearningModality? {
        switch self {
        case .speak, .talk: return .speaking
        case .read: return .reading
        case .listen: return .listening
        case .watch: return .watching
        case .review: return nil
        }
    }
}

// MARK: - Store-reading builders

extension AppStore {
    var levelRingBadge: LevelRingBadge { levelRingBadge(at: Date()) }

    func levelRingBadge(at now: Date) -> LevelRingBadge {
        let progress = levelProgress
        // Earned advances always stay visible, even during the initial estimate.
        let pending = progress.level == .A1 && (continuousPlacementDeadline.map { now < $0 } ?? false)
        return LevelRingBadge.make(level: progress.level, progress: progress, findingLevel: pending)
    }

    /// The Learn path, read once per render.
    func learnPath(now: Date = Date()) -> [LearnUnit] {
        let started: Set<String> = isFirstLessonPending
            ? []
            : Set(concepts.filter { $0.lastTaughtSession != nil }.map { $0.id })
        return LearnPath.units(concepts: concepts, teachable: teachableConceptIds(now: now),
                               passed: passedConceptIds, started: started,
                               nextConceptId: nextSmartTargetConcept(now: now)?.id,
                               current: levelRingBadge(at: now).displayedLevel)
    }

    /// Start a home action's lesson through the one pipeline: a lesson, or the
    /// selector's own headline when there is nothing to practise (C23).
    func lessonOutcome(for start: LearnStart, now: Date = Date()) -> LessonOutcome {
        let pipeline = LessonPipeline(store: self)
        switch start {
        case .continueLesson:
            return pipeline.outcome(for: .smart(now: now))
        case .mixItUp:
            return pipeline.outcome(for: SelectionScope.mixed, now: now)
        case .review:
            return pipeline.outcome(for: LearnStart.reviewScope(dueNow: dueNowCount(at: now)), now: now)
        case .capstone:
            return pipeline.outcome(for: .capstone(now: now))
        }
    }

    /// The capstone cadence says a capstone is ready (Home's existing rule).
    var isCapstoneReady: Bool { lessonsSinceCapstone >= Tuning.capstoneEveryNLessons }
}
