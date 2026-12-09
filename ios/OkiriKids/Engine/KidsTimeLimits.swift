//
//  KidsTimeLimits.swift
//  OkiriKids
//
//  Parent controls (docs/okiri-kids-spec.md §5.9): a daily limit by band (15 / 20 / 25 minutes),
//  quiet hours, extra play on or off, the microphone, guided talk and bedtime mode — and the pure
//  rule that says when the fox should go to sleep. Sleeping is a calm state, never an error and
//  never a countdown shown to the child.
//
//  Also home to `KidsDay`, the one place that turns a `Date` into the "yyyy-MM-dd" day key every
//  Kids record uses. The calendar is always injected so tests are exact.
//

import Foundation

// MARK: - Day keys

nonisolated enum KidsDay {
    /// "yyyy-MM-dd" for `date` in `calendar` (its time zone decides where the day starts).
    static func key(for date: Date, calendar: Calendar) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    /// The start of the day a key names, or nil for a malformed key.
    static func date(from key: String, calendar: Calendar) -> Date? {
        let parts = key.split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3 else { return nil }
        return calendar.date(from: DateComponents(year: parts[0], month: parts[1], day: parts[2]))
    }

    /// The key `days` days after (or before, when negative) `key`.
    static func adding(_ days: Int, to key: String, calendar: Calendar) -> String? {
        guard let start = date(from: key, calendar: calendar),
              let moved = calendar.date(byAdding: .day, value: days, to: start) else { return nil }
        return self.key(for: moved, calendar: calendar)
    }

    /// The keys of the week containing `date`, first weekday first (the calendar's `firstWeekday`).
    static func weekKeys(containing date: Date, calendar: Calendar) -> [String] {
        guard let week = calendar.dateInterval(of: .weekOfYear, for: date) else { return [key(for: date, calendar: calendar)] }
        let first = key(for: week.start, calendar: calendar)
        return (0..<KidsTuning.daysInWeekRow).compactMap { adding($0, to: first, calendar: calendar) }
    }

    /// Minutes since midnight for `date`.
    static func minuteOfDay(_ date: Date, calendar: Calendar) -> Int {
        let c = calendar.dateComponents([.hour, .minute], from: date)
        return (c.hour ?? 0) * 60 + (c.minute ?? 0)
    }
}

// MARK: - Controls

/// A wall-clock time, for quiet hours.
nonisolated struct KidsClockTime: Codable, Hashable, Sendable {
    var hour: Int
    var minute: Int

    init(hour: Int, minute: Int) {
        self.hour = min(max(hour, 0), 23)
        self.minute = min(max(minute, 0), 59)
    }

    var minuteOfDay: Int { hour * 60 + minute }
}

/// Quiet hours: start inclusive, end exclusive; may wrap past midnight (20:00 → 07:00).
nonisolated struct KidsQuietHours: Codable, Hashable, Sendable {
    var start: KidsClockTime
    var end: KidsClockTime

    func contains(minuteOfDay m: Int) -> Bool {
        let s = start.minuteOfDay, e = end.minuteOfDay
        if s == e { return false }
        return s < e ? (m >= s && m < e) : (m >= s || m < e)
    }

    static let standard = KidsQuietHours(
        start: KidsClockTime(hour: KidsTuning.defaultQuietStart.hour, minute: KidsTuning.defaultQuietStart.minute),
        end: KidsClockTime(hour: KidsTuning.defaultQuietEnd.hour, minute: KidsTuning.defaultQuietEnd.minute))
}

/// What a parent sets per child (spec §5.9). Changed only behind the parental gate.
nonisolated struct KidsControls: Codable, Hashable, Sendable {
    var dailyMinutes: Int
    var quietHours: KidsQuietHours?     // nil = no quiet hours
    var extraPlayAllowed: Bool
    var extraPlayMinutes: Int
    var microphoneAllowed: Bool         // off until a parent turns it on (and grants the permission)
    var guidedTalkAllowed: Bool
    var bedtimeModeAllowed: Bool
    /// "We speak <language> at home" (learn-together home words). Optional so state saved before it
    /// existed still decodes; nil means off. Read it through `speaksLanguageAtHome`.
    var heritageAtHome: Bool? = nil

    var speaksLanguageAtHome: Bool { heritageAtHome ?? false }

    static func defaults(for band: KidsAgeBand) -> KidsControls {
        KidsControls(
            dailyMinutes: KidsTuning.defaultDailyMinutes(band),
            quietHours: .standard,
            extraPlayAllowed: false,
            extraPlayMinutes: KidsTuning.defaultExtraPlayMinutes,
            microphoneAllowed: false,
            guidedTalkAllowed: true,
            bedtimeModeAllowed: true)
    }

    /// The same controls with the daily limit kept inside `KidsTuning.dailyMinutesRange`.
    var clamped: KidsControls {
        var c = self
        c.dailyMinutes = min(max(dailyMinutes, KidsTuning.dailyMinutesRange.lowerBound), KidsTuning.dailyMinutesRange.upperBound)
        c.extraPlayMinutes = max(0, extraPlayMinutes)
        return c
    }
}

/// Why the fox is asleep. A state the views show calmly, never an error.
nonisolated enum KidsSleepReason: String, Codable, Hashable, Sendable {
    case adventureDone      // "All done for today! See you tomorrow."
    case dailyLimit         // the parent's daily minutes are used up
    case quietHours         // it's quiet time
}

nonisolated enum KidsTimeLimits {
    /// Seconds of play allowed today (the daily limit, plus extra play once a parent granted it).
    static func secondsAllowed(_ controls: KidsControls, extraPlayGranted: Bool) -> Int {
        let c = controls.clamped
        let extra = (extraPlayGranted && c.extraPlayAllowed) ? c.extraPlayMinutes : 0
        return (c.dailyMinutes + extra) * 60
    }

    static func secondsRemaining(_ controls: KidsControls, secondsUsedToday: Int, extraPlayGranted: Bool) -> Int {
        max(0, secondsAllowed(controls, extraPlayGranted: extraPlayGranted) - secondsUsedToday)
    }

    static func isQuietHours(_ controls: KidsControls, at date: Date, calendar: Calendar) -> Bool {
        guard let quiet = controls.quietHours else { return false }
        return quiet.contains(minuteOfDay: KidsDay.minuteOfDay(date, calendar: calendar))
    }

    /// Why play must stop now, or nil when the child may play. Quiet hours win over the limit,
    /// and extra play never overrides quiet hours.
    static func sleepReason(_ controls: KidsControls, secondsUsedToday: Int, extraPlayGranted: Bool,
                            at date: Date, calendar: Calendar) -> KidsSleepReason? {
        if isQuietHours(controls, at: date, calendar: calendar) { return .quietHours }
        if secondsRemaining(controls, secondsUsedToday: secondsUsedToday, extraPlayGranted: extraPlayGranted) == 0 {
            return .dailyLimit
        }
        return nil
    }
}
