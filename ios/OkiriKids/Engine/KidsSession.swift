//
//  KidsSession.swift
//  OkiriKids
//
//  The session state machine for Today's adventure (docs/okiri-kids-spec.md §5.4, §5.9):
//
//    ready ──start──▶ playing(step 0) ──complete──▶ … ──complete last──▶ asleep(.adventureDone)
//                        │                                   ▲
//                        └─ tick past the daily limit ───────┤ asleep(.dailyLimit)
//                        └─ quiet hours begin ───────────────┘ asleep(.quietHours)
//
//  Sleeping is a calm state the views show (the fox yawns and curls up), never an error and never a
//  countdown. After the daily limit, play resumes only if the parent allows extra play and grants
//  it behind the parental gate; extra play never overrides quiet hours. There is no "one more" and
//  no autoplay past the last step.
//
//  The session counts active seconds (the app model calls `tick` while the child is actually
//  playing, not while the app is in the background) on top of what was already used today.
//

import Foundation

nonisolated enum KidsSessionPhase: Hashable, Sendable {
    case ready
    case playing(stepIndex: Int)
    case asleep(KidsSleepReason)
}

nonisolated struct KidsSession: Hashable, Sendable {
    let adventure: Adventure
    var controls: KidsControls
    private(set) var phase: KidsSessionPhase = .ready
    private(set) var completedStepIds: [String] = []
    /// Seconds played today, including before this session started.
    private(set) var secondsUsedToday: Int
    /// Seconds played in this session.
    private(set) var activeSeconds: Int = 0
    private(set) var extraPlayGranted = false
    /// The next step to play (kept while asleep so play can resume at the same place).
    private(set) var nextStepIndex: Int

    /// `completedStepIds` resumes an adventure part-played earlier today.
    init(adventure: Adventure, controls: KidsControls, secondsUsedToday: Int = 0, completedStepIds: [String] = []) {
        self.adventure = adventure
        self.controls = controls
        self.secondsUsedToday = max(0, secondsUsedToday)
        let done = Set(completedStepIds)
        self.completedStepIds = adventure.steps.map(\.id).filter { done.contains($0) }
        self.nextStepIndex = adventure.steps.firstIndex { !done.contains($0.id) } ?? adventure.steps.count
    }

    var currentStep: AdventureStep? {
        if case .playing(let i) = phase, adventure.steps.indices.contains(i) { return adventure.steps[i] }
        return nil
    }

    var isAsleep: Bool { if case .asleep = phase { return true } else { return false } }
    var sleepReason: KidsSleepReason? { if case .asleep(let r) = phase { return r } else { return nil } }

    /// Steps done and total, for the path drawing (never a countdown).
    var stepsDone: Int { completedStepIds.count }
    var stepsTotal: Int { adventure.steps.count }
    var isAdventureDone: Bool { nextStepIndex >= adventure.steps.count }

    /// Start (or resume) playing. Goes straight to sleep when the adventure is done, it's quiet
    /// hours or today's minutes are used up.
    @discardableResult
    mutating func start(at date: Date, calendar: Calendar) -> KidsSessionPhase {
        if isAdventureDone {
            phase = .asleep(.adventureDone)
        } else if let reason = limitReason(at: date, calendar: calendar) {
            phase = .asleep(reason)
        } else {
            phase = .playing(stepIndex: nextStepIndex)
        }
        return phase
    }

    /// The current step is finished: move on, or sleep after the last one.
    @discardableResult
    mutating func completeCurrentStep(at date: Date, calendar: Calendar) -> KidsSessionPhase {
        guard case .playing(let i) = phase else { return phase }
        let id = adventure.steps[i].id
        if !completedStepIds.contains(id) { completedStepIds.append(id) }
        nextStepIndex = i + 1
        if isAdventureDone {
            phase = .asleep(.adventureDone)
        } else if let reason = limitReason(at: date, calendar: calendar) {
            phase = .asleep(reason)
        } else {
            phase = .playing(stepIndex: nextStepIndex)
        }
        return phase
    }

    /// Active play time passed. Puts the fox to sleep gently at the limit or at quiet hours; the
    /// current step is kept for later.
    @discardableResult
    mutating func tick(seconds: Int, at date: Date, calendar: Calendar) -> KidsSessionPhase {
        guard case .playing = phase, seconds > 0 else { return phase }
        activeSeconds += seconds
        secondsUsedToday += seconds
        if let reason = limitReason(at: date, calendar: calendar) { phase = .asleep(reason) }
        return phase
    }

    /// True when the parent may grant extra play now (after the daily limit, if allowed).
    var canGrantExtraPlay: Bool {
        sleepReason == .dailyLimit && controls.extraPlayAllowed && !extraPlayGranted
    }

    /// A parent granted extra play (behind the gate). Resumes play when steps remain.
    @discardableResult
    mutating func grantExtraPlay(at date: Date, calendar: Calendar) -> Bool {
        guard canGrantExtraPlay else { return false }
        extraPlayGranted = true
        start(at: date, calendar: calendar)
        return true
    }

    /// Seconds of play left today (for the parent area only; never shown to the child).
    var secondsRemaining: Int {
        KidsTimeLimits.secondsRemaining(controls, secondsUsedToday: secondsUsedToday, extraPlayGranted: extraPlayGranted)
    }

    private func limitReason(at date: Date, calendar: Calendar) -> KidsSleepReason? {
        KidsTimeLimits.sleepReason(controls, secondsUsedToday: secondsUsedToday, extraPlayGranted: extraPlayGranted,
                                   at: date, calendar: calendar)
    }
}
