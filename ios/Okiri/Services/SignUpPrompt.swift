//
//  SignUpPrompt.swift
//  Okiri
//
//  Wave 5, "First open: a full, live, easy feed" (pass 3 notes, 8 December 2026): no account to
//  start. A guest watches, taps, saves and answers with everything kept on this device; the
//  account is asked for after about a minute of ACTIVE scrolling, not on the first save:
//  "Create an account to save your progress". Dismissible; it returns gently later (a growing
//  amount of active scrolling, and a minimum wall-clock gap, between asks), and stops asking after
//  `signUpPromptMaxShows`. Saving keeps working without an account.
//
//  Active scrolling: the feed reports each card change (`feedActivity`). The time since the
//  previous report counts, capped at `signUpPromptActiveCapSeconds` (a long clip watched counts,
//  a phone left on the table does not), and nothing counts across a gap longer than
//  `signUpPromptIdleGapSeconds` (the app was put away). `feedBecameActive` restarts the clock
//  when the feed appears.
//
//  View-free: `SignUpPromptPolicy` is pure; `SignUpPromptTracker` persists its state on the
//  device (never in the account: it is about this device's guest) and is reached through
//  `AppStore.signUpPrompt`. No target-language text.
//

import Foundation

/// What the device remembers about the account ask.
nonisolated struct SignUpPromptState: Codable, Equatable, Sendable {
    /// Active scrolling, in seconds, since this device's guest record began.
    var activeSeconds: Double = 0
    /// Times the ask was put on screen.
    var shows: Int = 0
    /// When it was last put on screen.
    var lastShownAt: Date? = nil
    /// `activeSeconds` when it was last put on screen.
    var activeSecondsAtLastShow: Double = 0
    /// The last feed activity (nil until the feed is used).
    var lastActivityAt: Date? = nil
}

/// The pure rule.
nonisolated enum SignUpPromptPolicy {
    /// Active seconds the learner must scroll after the previous ask (or from the start) before
    /// the next: the first after `signUpPromptFirstAfterSeconds`, then the backoff list (its last
    /// value repeats).
    static func activeSecondsNeeded(afterShows shows: Int) -> Double {
        guard shows > 0 else { return Tuning.signUpPromptFirstAfterSeconds }
        let backoff = Tuning.signUpPromptBackoffSeconds
        guard !backoff.isEmpty else { return .infinity }
        return backoff[min(shows - 1, backoff.count - 1)]
    }

    /// One feed activity at `now`: the time since the previous one counts when the learner was
    /// active (≤ idle gap), capped. A clock that went backwards counts nothing.
    static func noteActivity(_ state: inout SignUpPromptState, at now: Date) {
        defer { state.lastActivityAt = now }
        guard let last = state.lastActivityAt else { return }
        let gap = now.timeIntervalSince(last)
        guard gap.isFinite, gap > 0, gap <= Tuning.signUpPromptIdleGapSeconds else { return }
        state.activeSeconds += min(gap, Tuning.signUpPromptActiveCapSeconds)
    }

    /// The feed appeared: the clock restarts (time away never counts).
    static func feedBecameActive(_ state: inout SignUpPromptState, at now: Date) {
        state.lastActivityAt = now
    }

    /// Whether the ask is due for a guest now.
    static func isDue(_ state: SignUpPromptState, isGuest: Bool, now: Date) -> Bool {
        guard isGuest, state.shows < max(0, Tuning.signUpPromptMaxShows) else { return false }
        if let last = state.lastShownAt, now.timeIntervalSince(last) < Tuning.signUpPromptMinGapSeconds { return false }
        let since = state.activeSeconds - (state.shows > 0 ? state.activeSecondsAtLastShow : 0)
        return since >= activeSecondsNeeded(afterShows: state.shows)
    }

    /// The ask went on screen.
    static func shown(_ state: inout SignUpPromptState, at now: Date) {
        state.shows += 1
        state.lastShownAt = now
        state.activeSecondsAtLastShow = state.activeSeconds
    }
}

/// The device's ask state, persisted in the store's defaults domain.
@MainActor
final class SignUpPromptTracker {
    static let defaultsKey = "ff.signUpPrompt.v1"

    private(set) var state: SignUpPromptState
    private let defaults: UserDefaults?

    init(defaults: UserDefaults?) {
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.defaultsKey),
           let decoded = try? JSONDecoder().decode(SignUpPromptState.self, from: data) {
            state = decoded
        } else {
            state = SignUpPromptState()
        }
    }

    /// The feed appeared.
    func feedBecameActive(at now: Date) {
        SignUpPromptPolicy.feedBecameActive(&state, at: now)
        persist()
    }

    /// A card changed in the feed. True when the ask is now due (the caller shows it and calls `shown`).
    func feedActivity(at now: Date, isGuest: Bool) -> Bool {
        SignUpPromptPolicy.noteActivity(&state, at: now)
        persist()
        return SignUpPromptPolicy.isDue(state, isGuest: isGuest, now: now)
    }

    /// The ask went on screen.
    func shown(at now: Date) {
        SignUpPromptPolicy.shown(&state, at: now)
        persist()
    }

    /// A new guest record (a sign-out, a reset): the asks start over.
    func reset() {
        state = SignUpPromptState()
        defaults?.removeObject(forKey: Self.defaultsKey)
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(state) { defaults?.set(data, forKey: Self.defaultsKey) }
    }
}
