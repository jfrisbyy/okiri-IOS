//
//  DailyPlanEngine.swift
//  FluentFrenchIOS
//
//  "What's next?" for the Today card and Learn (redesign pass 2).
//
//  The owner removed daily goals: no lesson counts, no minute targets, no
//  natural stopping points and no "done for today". The plan of record therefore
//  carries no items — `makePlan` returns a goal-free `DailyPlan`, kept as a type so
//  stored plans from older builds still decode and the screens that read it still
//  compile — and the engine's job is to answer what to do next: the lesson the
//  selector would teach, the reviews due, the level ring and a highlight that
//  changes from day to day. The selector still decides what is taught; this
//  engine never scores or re-ranks a concept.
//

import Foundation

// MARK: - Output

/// What a plan item asked for in builds before pass 2: minutes in an activity, a
/// number of short lessons, or the action that opened a locked activity. Pass 2
/// plans carry no items; the kinds stay so a stored plan still decodes.
nonisolated enum DailyPlanItemKind: String, Hashable, Codable {
    case minutes
    case lessons
    /// "15 min of Reading unlocks Listening & Speaking": `modality` is the activity
    /// to spend time in (the deep-link target) and `target` the lifetime minutes
    /// the gate asks for (`ReadinessConfig.higherDemonstratedMinutes`).
    case unlock
}

nonisolated struct DailyPlanItem: Identifiable, Hashable, Codable {
    var id: String {
        switch kind {
        case .minutes: return modality?.rawValue ?? "minutes"
        case .lessons: return "lessons"
        case .unlock: return "unlock-\(modality?.rawValue ?? "reading")"
        }
    }
    let kind: DailyPlanItemKind
    /// The activity for a `.minutes` item and the deep-link target of an `.unlock`
    /// item; nil for the `.lessons` item (lessons are not a `LearningModality`).
    let modality: LearningModality?
    /// Minutes for `.minutes`, lesson count for `.lessons`, lifetime minutes for `.unlock`.
    let target: Int

    /// Minutes asked of the learner TODAY (0 for a `.lessons` item, which is paced
    /// in lessons, and for an `.unlock` item, whose target is lifetime minutes).
    var targetMinutes: Int { kind == .minutes ? target : 0 }
    var isUnlock: Bool { kind == .unlock }

    init(kind: DailyPlanItemKind, modality: LearningModality?, target: Int) {
        self.kind = kind
        self.modality = modality
        self.target = target
    }

    /// A minutes-of-activity item.
    init(modality: LearningModality, targetMinutes: Int) {
        self.init(kind: .minutes, modality: modality, target: targetMinutes)
    }

    /// The Foundation pacing item: `count` short lessons today.
    static func lessons(_ count: Int) -> DailyPlanItem {
        DailyPlanItem(kind: .lessons, modality: nil, target: count)
    }

    /// The unlock action (D2): `minutes` lifetime minutes in `modality` open the
    /// activities the learner chose. Home renders it as the primary action.
    static func unlock(via modality: LearningModality, minutes: Int) -> DailyPlanItem {
        DailyPlanItem(kind: .unlock, modality: modality, target: minutes)
    }

    // Tolerant decoding so a plan stored before a field existed still reads:
    // a missing kind is a minutes item, a missing target is 0.
    private enum CodingKeys: String, CodingKey { case kind, modality, target }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        kind = try c.decodeIfPresent(DailyPlanItemKind.self, forKey: .kind) ?? .minutes
        modality = try c.decodeIfPresent(LearningModality.self, forKey: .modality)
        target = try c.decodeIfPresent(Int.self, forKey: .target) ?? 0
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(kind, forKey: .kind)
        try c.encodeIfPresent(modality, forKey: .modality)
        try c.encode(target, forKey: .target)
    }
}

nonisolated struct DailyPlan: Hashable, Codable {
    /// Always empty since pass 2 (no daily goals). A plan stored by an older build
    /// may still hold items; `AppStore.todaysPlan` replaces such a plan.
    var items: [DailyPlanItem]
    var rationale: String
    var isColdStart: Bool

    /// Minutes across `.minutes` items only; `.lessons` / `.unlock` items add nothing here.
    var totalMinutes: Int { items.reduce(0) { $0 + $1.targetMinutes } }
    /// The pacing item: the Foundation day's only item, or the post-unlock review spine.
    var lessonItem: DailyPlanItem? { items.first { $0.kind == .lessons } }
    var isLessonPaced: Bool { lessonItem != nil }
    /// The unlock action when every chosen activity is locked (D2); nil otherwise.
    var unlockItem: DailyPlanItem? { items.first { $0.kind == .unlock } }
    /// The minutes-of-activity rows, high to low.
    var minuteItems: [DailyPlanItem] { items.filter { $0.kind == .minutes } }
}

// MARK: - What's next

/// What the Today card and Learn offer next. Read once per render; every field is
/// computed up front by `DailyPlanEngine.whatsNext(now:)`.
nonisolated struct WhatsNext: Hashable {
    /// The concept a full lesson would teach next (the selector's own target); nil
    /// when there is nothing to teach right now.
    var nextConceptId: String?
    /// Its English name, for "Continue: Negation".
    var nextConceptName: String?
    /// The learner has had a lesson on that concept before: "Continue", not "Start".
    var continuesConcept: Bool
    /// Cards due for review now — the same number every surface shows (`dueNow`).
    var reviewsDue: Int
    /// Whether that number may be called "due" yet (`AppStore.showsDueCount`).
    var showsDueCount: Bool
    /// The displayed level and the progress through its skills (the level ring).
    var level: CEFRLevel
    var levelProgress: BandProgress
    /// A concept mastered under the rule (`MasteryRule`) in the last
    /// `Tuning.todayHighlightDays` days — the day's highlight ("You mastered …");
    /// nil when there is none.
    var highlightConceptName: String?
    /// No lesson has been played yet: Today names the first lesson.
    var firstLessonPending: Bool

    /// Something to put on the "Continue your lesson" row.
    var hasLesson: Bool { nextConceptId != nil }
    /// Something to put on the "Reviews due" row.
    var hasReviews: Bool { reviewsDue > 0 }
}

// MARK: - Engine

@MainActor
struct DailyPlanEngine {
    let store: AppStore

    /// Today's plan of record: goal-free since pass 2. No selection is run.
    func makePlan(now: Date = Date()) -> DailyPlan {
        DailyPlan(items: [], rationale: HomeCopy.planRationale, isColdStart: false)
    }

    /// The plan for a given selection output. The selection no longer shapes the
    /// day (there are no minutes to tilt), so this is the same goal-free plan.
    func makePlan(from selection: SelectionOutput) -> DailyPlan {
        makePlan(now: selection.request.now)
    }

    /// What the Today card and Learn offer next: the lesson the selector would
    /// teach (memoised by the store, so this is safe on every render), the reviews
    /// due, the level ring and the day's highlight.
    func whatsNext(now: Date = Date()) -> WhatsNext {
        let concept = store.nextSmartTargetConcept(now: now)
        return WhatsNext(
            nextConceptId: concept?.id,
            nextConceptName: concept?.name,
            continuesConcept: concept.map { store.hasStartedLesson(on: $0) } ?? false,
            reviewsDue: store.dueNowCount(at: now),
            showsDueCount: store.showsDueCount,
            level: store.certifiedLevel,
            levelProgress: store.levelProgress,
            highlightConceptName: highlightConcept(now: now)?.name,
            firstLessonPending: store.isFirstLessonPending
        )
    }

    /// The concept most recently mastered under the rule (`Concept.provenAt`) inside
    /// `Tuning.todayHighlightDays` — "You mastered …" is only ever said of a skill the
    /// learner proved (D6), never of one lesson passed.
    func highlightConcept(now: Date) -> Concept? {
        let window = TimeInterval(max(0, Tuning.todayHighlightDays)) * 86_400
        return store.concepts
            .compactMap { concept -> (Concept, Date)? in
                guard concept.isProvenMastered, let at = concept.provenAt else { return nil }
                let age = now.timeIntervalSince(at)
                return age >= 0 && age <= window ? (concept, at) : nil
            }
            .sorted { $0.1 == $1.1 ? $0.0.id < $1.0.id : $0.1 > $1.1 }
            .first?.0
    }
}
