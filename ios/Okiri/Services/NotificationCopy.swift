//
//  NotificationCopy.swift
//  Okiri
//
//  The words of every local notification and of the permission ask (retention RL-1, docs/retention-lifecycle-spec.md
//  §3.2, §6.1, §7). Pure. English source copy under `notify.*` keys, ready for the wave-5 String Catalog (RL-6 adds
//  the other five native languages); no target-language text is fixed here (a target-language greeting appears only
//  where a reviewed one exists, and none does yet). The language's name comes from its config.
//
//  No guilt, by construction (§2): a streak notification says what one small action keeps, never what is lost; the
//  banned-word lint (`guiltWords`) fails the tests on "lose", "miss", "break", "don't let", … in any line.
//

import Foundation

nonisolated struct NotificationText: Equatable, Sendable {
    var key: String
    var title: String
    var body: String
}

/// The weekly recap's proven figures (§3.2: proven things only, never "you understood N%").
nonisolated struct RecapFigures: Equatable, Sendable {
    var conceptsMastered: Int = 0
    var wordsProven: Int = 0
    var minutesWatched: Int = 0
    var streak: Int = 0

    var isEmpty: Bool { conceptsMastered <= 0 && wordsProven <= 0 && minutesWatched <= 0 && streak <= 0 }
}

nonisolated enum NotificationCopy {
    /// Streak lengths that get the milestone line.
    static let milestones: Set<Int> = [7, 30, 100]

    /// The streak saver, merged with review due when both qualify (§3.2).
    static func streakSaver(streak: Int, reviewDue: Int?, showsDueCount: Bool) -> NotificationText {
        let title = "\(streak)-day streak"
        if let due = reviewDue {
            let words = showsDueCount ? "\(due) \(due == 1 ? "word is" : "words are")" : "A few words are"
            return NotificationText(key: "notify.streak_review", title: title,
                                    body: "\(words) ready for a quick review. It keeps your \(streak)-day streak going too.")
        }
        if milestones.contains(streak) {
            return NotificationText(key: "notify.streak_milestone", title: title,
                                    body: "\(streak) days in a row. One quick card keeps it going.")
        }
        return NotificationText(key: "notify.streak", title: title, body: "One quick card keeps it going. About a minute.")
    }

    /// Review due on its own (no streak to keep).
    static func reviewDue(_ due: Int, showsDueCount: Bool) -> NotificationText {
        let words = showsDueCount ? "\(due) \(due == 1 ? "word is" : "words are")" : "A few words are"
        return NotificationText(key: "notify.review", title: "Quick review", body: "\(words) ready for a quick review.")
    }

    /// The weekly recap: at most two figures, by a fixed priority (concepts mastered, words proven, minutes, streak).
    /// Nil when every figure is zero (no recap for an empty week).
    static func weeklyRecap(_ f: RecapFigures, languageName: String) -> NotificationText? {
        var parts: [String] = []
        if f.conceptsMastered > 0 { parts.append("\(f.conceptsMastered) \(f.conceptsMastered == 1 ? "skill" : "skills") mastered") }
        if f.wordsProven > 0 { parts.append("\(f.wordsProven) \(f.wordsProven == 1 ? "word" : "words") proven") }
        if f.minutesWatched > 0 { parts.append("\(f.minutesWatched) \(f.minutesWatched == 1 ? "minute" : "minutes") of video") }
        if f.streak > 0 { parts.append("a \(f.streak)-day streak") }
        guard !parts.isEmpty else { return nil }
        let shown = parts.prefix(2)
        return NotificationText(key: "notify.recap", title: "Your week in \(languageName)",
                                body: "This week in \(languageName): \(shown.joined(separator: ", ")).")
    }

    // MARK: The soft ask (§6.1)

    static let askTitle = "Want a nudge to keep your streak?"
    static let askBody = "One a day at most, never at night. You can change this anytime in Profile."
    static let askYes = "Yes, notify me"
    static let askNotNow = "Not now"
    static let deniedLine = "Notifications are off for Okiri."
    static let openSettings = "Open Settings"

    // MARK: The guilt lint (§7)

    /// English banned words and phrases (§7). Matched case-insensitively on word boundaries.
    static let guiltWords: [String] = [
        "lose", "lost", "losing", "miss", "missed", "missing", "break", "broken", "breaking", "don't let", "do not let",
        "sad", "disappoint", "disappointed", "last chance", "hurry", "before it's too late",
    ]

    /// The banned words a line contains (empty = clean).
    static func guiltFindings(_ text: String) -> [String] {
        let lower = text.lowercased().replacingOccurrences(of: "’", with: "'")
        return guiltWords.filter { word in
            let escaped = NSRegularExpression.escapedPattern(for: word)
            guard let re = try? NSRegularExpression(pattern: "\\b\(escaped)\\b") else { return false }
            return re.firstMatch(in: lower, range: NSRange(lower.startIndex..., in: lower)) != nil
        }
    }

    /// Length budgets (§7: title ≤ 40, body ≤ 120 characters).
    static func fitsBudget(_ text: NotificationText) -> Bool {
        text.title.count <= Tuning.notifyTitleMaxChars && text.body.count <= Tuning.notifyBodyMaxChars
    }
}
