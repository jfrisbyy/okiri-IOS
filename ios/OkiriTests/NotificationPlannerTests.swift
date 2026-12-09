//
//  NotificationPlannerTests.swift
//  OkiriTests
//
//  RL-1: the beta's local notifications (docs/retention-lifecycle-spec.md §3, §5, §6, §15). The shared policy fixture
//  (`notify/policy_cases_v1.json`, the same cases the server runs when RL-3 lands), the planner's rules (streak saver,
//  review due merged, the recap, the install day, quiet hours, the 2-hour foreground rule, the habitual time, DST in
//  Paris and New York), a 28-day simulation of a learner who never opens a notification (AC3), the soft-ask rule,
//  the copy lint (AC4, English), the ledger, and the AppStore adapter from French and "xx".
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct NotificationPlannerTests {
    private func calendar(_ id: String = "Europe/Paris") -> Calendar {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: id)!
        return c
    }

    private func at(_ c: Calendar, _ y: Int, _ m: Int, _ d: Int, _ h: Int, _ mi: Int = 0) -> Date {
        c.date(from: DateComponents(year: y, month: m, day: d, hour: h, minute: mi))!
    }

    private func localMinute(_ date: Date, _ c: Calendar) -> Int {
        let comps = c.dateComponents([.hour, .minute], from: date)
        return comps.hour! * 60 + comps.minute!
    }

    private func state(_ now: Date, streak: Int = 3, practised: Bool = false, due: Int = 0, reviewsOpen: Bool = true,
                       lastReview: Date? = nil, figures: RecapFigures = RecapFigures()) -> PlannerState {
        PlannerState(now: now, streak: streak, practisedToday: practised, dueCount: due, showsDueCount: true,
                     lastReviewAt: lastReview, reviewsOpen: reviewsOpen, weekFigures: figures, languageName: "Synthetic")
    }

    private func ledger(installed: Date? = nil) -> NotificationLedger {
        var l = NotificationLedger()
        l.installedAt = installed
        return l
    }

    // MARK: The shared policy fixture

    private struct PolicyFixture: Decodable {
        struct Prefs: Decodable { let frequency: String; let quietStartMinute: Int; let quietEndMinute: Int }
        struct Entry: Decodable { let type: String; let at: String; let opened: Bool; let planned: Bool }
        struct Candidate: Decodable { let type: String; let fireAt: String }
        struct Case: Decodable {
            let name: String
            let timeZone: String
            let prefs: Prefs
            let ledger: [Entry]
            let candidate: Candidate
            let expect: String
        }
        let v: Int
        let cases: [Case]
    }

    @Test func everyPolicyCaseInTheSharedFixture() throws {
        let fixture = try FeedContractFixtures.decode(PolicyFixture.self, "notify/policy_cases_v1.json")
        #expect(fixture.v == 1 && fixture.cases.count >= 15)
        for c in fixture.cases {
            var prefs = NotificationPrefs()
            prefs.frequency = NotifyFrequency(rawValue: c.prefs.frequency) ?? .normal
            prefs.quietStartMinute = c.prefs.quietStartMinute
            prefs.quietEndMinute = c.prefs.quietEndMinute
            let entries = try c.ledger.map { e in
                NotifyLedgerEntry(type: try #require(NotifyType(rawValue: e.type)), at: try #require(EntitlementServerRow.parseDate(e.at)),
                                  opened: e.opened, planned: e.planned)
            }
            let candidate = NotifyCandidate(type: try #require(NotifyType(rawValue: c.candidate.type)),
                                            fireAt: try #require(EntitlementServerRow.parseDate(c.candidate.fireAt)))
            let decision = NotifyPolicy.allows(candidate, ledger: entries, prefs: prefs, calendar: calendar(c.timeZone))
            let got: String
            switch decision {
            case .allow: got = "allow"
            case .deny(let reason): got = reason.rawValue
            }
            #expect(got == c.expect, "\(c.name)")
        }
    }

    // MARK: The streak saver

    @Test func aStreakSaverTonightWhenTodayIsStillEmpty() throws {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        let plan = NotificationPlanner.plan(state: state(now), prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        let saver = try #require(plan.first { $0.type == .streakSaver })
        #expect(c.isDate(saver.fireAt, inSameDayAs: now) && localMinute(saver.fireAt, c) == Tuning.notifyDefaultNudgeMinute)
        #expect(saver.text.title == "3-day streak" && saver.route == .quickCard)
        #expect(saver.components.hour == 19 && saver.components.minute == 0 && saver.id.hasPrefix(Tuning.notifyRequestPrefix))
        #expect(plan.filter { $0.type.kind == .nudge }.count == 1, "tomorrow has no streak if today stays empty")
    }

    @Test func practisingTodayMovesTheSaverToTomorrow() throws {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        let plan = NotificationPlanner.plan(state: state(now, streak: 4, practised: true), prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        let saver = try #require(plan.first { $0.type == .streakSaver })
        #expect(c.isDate(saver.fireAt, inSameDayAs: at(c, 2026, 12, 11, 12)))
        #expect(saver.text.title == "4-day streak")
    }

    @Test func noSaverBelowTwoDaysOnTheInstallDayOrWhenSwitchedOff() {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        #expect(NotificationPlanner.plan(state: state(now, streak: 1), prefs: NotificationPrefs(), ledger: ledger(), calendar: c).isEmpty)
        #expect(NotificationPlanner.plan(state: state(now), prefs: NotificationPrefs(), ledger: ledger(installed: at(c, 2026, 12, 10, 8)), calendar: c).isEmpty)
        var off = NotificationPrefs()
        off.streakReminders = false
        #expect(NotificationPlanner.plan(state: state(now), prefs: off, ledger: ledger(), calendar: c).isEmpty)
    }

    @Test func quietHoursAndTheForegroundRule() throws {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        var early = NotificationPrefs()
        early.quietStartMinute = 18 * 60
        let moved = try #require(NotificationPlanner.plan(state: state(now), prefs: early, ledger: ledger(), calendar: c).first)
        #expect(localMinute(moved.fireAt, c) == 17 * 60 + 45, "stepped back out of quiet hours")
        var allQuiet = NotificationPrefs()
        allQuiet.quietStartMinute = 16 * 60
        #expect(NotificationPlanner.plan(state: state(now), prefs: allQuiet, ledger: ledger(), calendar: c).isEmpty)

        var l = ledger()
        l.lastForegroundAt = at(c, 2026, 12, 10, 18)
        let later = try #require(NotificationPlanner.plan(state: state(now), prefs: NotificationPrefs(), ledger: l, calendar: c).first)
        #expect(localMinute(later.fireAt, c) == 20 * 60, "never within 2 h of the app being open")
        l.lastForegroundAt = at(c, 2026, 12, 10, 19, 30)
        #expect(NotificationPlanner.plan(state: state(at(c, 2026, 12, 10, 19, 31)), prefs: NotificationPrefs(), ledger: l, calendar: c).isEmpty,
                "21:30 would be quiet: no saver tonight")
    }

    @Test func theHabitualTimeMedianClampAndDefault() {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        let evening = (1...4).map { at(c, 2026, 12, 10 - $0, 20, [10, 20, 40, 30][$0 - 1]) }
        #expect(NotificationPlanner.nudgeMinute(moments: evening, now: now, prefs: NotificationPrefs(), calendar: c) == 20 * 60)
        let morning = (1...5).map { at(c, 2026, 12, 10 - $0, 10) }
        #expect(NotificationPlanner.nudgeMinute(moments: morning, now: now, prefs: NotificationPrefs(), calendar: c) == 17 * 60)
        #expect(NotificationPlanner.nudgeMinute(moments: Array(evening.prefix(3)), now: now, prefs: NotificationPrefs(), calendar: c) == 19 * 60)
        let old = (1...6).map { at(c, 2026, 11, $0, 20) }
        #expect(NotificationPlanner.nudgeMinute(moments: old, now: now, prefs: NotificationPrefs(), calendar: c) == 19 * 60,
                "only the last 14 days count")
    }

    @Test(arguments: [("Europe/Paris", 2026, 10, 24), ("Europe/Paris", 2026, 3, 28), ("America/New_York", 2026, 3, 7), ("America/New_York", 2026, 10, 31)])
    func aFireTimeAcrossDSTKeepsItsLocalWallTime(_ zone: String, _ y: Int, _ m: Int, _ d: Int) throws {
        let c = calendar(zone)
        let now = at(c, y, m, d, 12)
        let saver = try #require(NotificationPlanner.plan(state: state(now, streak: 5, practised: true), prefs: NotificationPrefs(),
                                                          ledger: ledger(), calendar: c).first { $0.type == .streakSaver })
        #expect(localMinute(saver.fireAt, c) == Tuning.notifyDefaultNudgeMinute, "\(zone) \(m)/\(d)")
        let tomorrow = c.date(byAdding: .day, value: 1, to: now)!
        #expect(saver.components.day == c.component(.day, from: tomorrow) && saver.components.hour == 19)
    }

    @Test func aTimeZoneChangeReplansToTheNewLocalEvening() throws {
        let paris = calendar(), tokyo = calendar("Asia/Tokyo")
        let now = at(paris, 2026, 12, 10, 8)
        let a = try #require(NotificationPlanner.plan(state: state(now), prefs: NotificationPrefs(), ledger: ledger(), calendar: paris).first)
        let b = try #require(NotificationPlanner.plan(state: state(now), prefs: NotificationPrefs(), ledger: ledger(), calendar: tokyo).first)
        #expect(a.fireAt != b.fireAt && localMinute(a.fireAt, paris) == 19 * 60 && localMinute(b.fireAt, tokyo) == 19 * 60)
    }

    // MARK: Review due and the recap

    @Test func reviewDueMergesWithTheSaverOrStandsAlone() throws {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        let lastReview = at(c, 2026, 12, 7, 10)
        let merged = NotificationPlanner.plan(state: state(now, due: 6, lastReview: lastReview), prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        // Today: ONE nudge (the saver carrying the review). Tomorrow has no streak left to keep (today is still
        // empty), so at most the review stands alone then; the plan is rebuilt after any learning moment anyway.
        #expect(merged.filter { $0.type.kind == .nudge && c.isDate($0.fireAt, inSameDayAs: now) }.count == 1)
        #expect(merged.filter { !c.isDate($0.fireAt, inSameDayAs: now) && $0.type.kind == .nudge }.allSatisfy { $0.type == .reviewDue })
        let one = try #require(merged.first)
        #expect(one.type == .streakSaver && one.route == .review && one.text.body.contains("6 words are ready"))
        let alone = NotificationPlanner.plan(state: state(now, streak: 0, due: 6, lastReview: lastReview), prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        #expect(Set(alone.map(\.type)) == [.reviewDue] && c.isDate(alone[0].fireAt, inSameDayAs: now))
        #expect(NotificationPlanner.plan(state: state(now, streak: 0, due: 4, lastReview: lastReview), prefs: NotificationPrefs(), ledger: ledger(), calendar: c).isEmpty,
                "fewer than 5 due says nothing")
        let recent = NotificationPlanner.plan(state: state(now, streak: 0, due: 9, lastReview: at(c, 2026, 12, 9, 10)), prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        #expect(!recent.contains { c.isDate($0.fireAt, inSameDayAs: now) }, "reviewed in the last 2 days")
    }

    @Test func aFreeLearnersTapNeverLeadsToAPaidSurface() throws {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        let plan = NotificationPlanner.plan(state: state(now, due: 12, reviewsOpen: false), prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        #expect(plan.allSatisfy { $0.route != .review && $0.type != .reviewDue })
        #expect(try #require(plan.first).route == .quickCard)
        // The adapter reads review access from the gate: a free learner after the trial has none.
        #expect(!FeatureGate.decide(.reviews, state: .free(), context: GateContext(surface: .screen)).allows)
    }

    @Test func theWeeklyRecapUsesProvenFiguresOnlyAndNeverAnEmptyWeek() throws {
        let c = calendar()
        let thursday = at(c, 2026, 12, 10, 12)
        let figures = RecapFigures(conceptsMastered: 2, wordsProven: 18, minutesWatched: 30, streak: 4)
        let recap = try #require(NotificationPlanner.plan(state: state(thursday, streak: 0, figures: figures), prefs: NotificationPrefs(),
                                                          ledger: ledger(), calendar: c).first { $0.type == .weeklyRecap })
        #expect(c.component(.weekday, from: recap.fireAt) == 1 && localMinute(recap.fireAt, c) == 18 * 60)
        #expect(recap.text.body == "This week in Synthetic: 2 skills mastered, 18 words proven.", "at most two figures, by priority")
        #expect(recap.isPassive && !recap.text.body.contains("%"))
        #expect(NotificationPlanner.plan(state: state(thursday, streak: 0), prefs: NotificationPrefs(), ledger: ledger(), calendar: c).isEmpty)
        let sundayNight = at(c, 2026, 12, 13, 19)
        #expect(NotificationPlanner.plan(state: state(sundayNight, streak: 0, figures: figures), prefs: NotificationPrefs(), ledger: ledger(), calendar: c).isEmpty,
                "next week's recap waits for next week's figures")
    }

    // MARK: Caps over time (AC3)

    @Test func twentyEightDaysOfUnopenedNotificationsStayInsideTheCapsAndFallToRecapOnly() {
        let c = calendar()
        var l = ledger(installed: at(c, 2026, 11, 30, 9))
        let prefs = NotificationPrefs()
        var streak = 2
        var nudgesByDay: [Int: Int] = [:]
        var all: [Date] = []
        for day in 0..<28 {
            let noon = c.date(byAdding: .day, value: day, to: at(c, 2026, 12, 1, 12))!
            let figures = RecapFigures(wordsProven: 3)
            let plan = NotificationPlanner.plan(state: state(noon, streak: streak, practised: false, figures: figures), prefs: prefs, ledger: l, calendar: c)
            // Everything planned for today is delivered and never opened; the learner practises late each evening.
            for p in plan where c.isDate(p.fireAt, inSameDayAs: noon) {
                l.recordDelivered(id: p.id, type: p.type, at: p.fireAt)
                all.append(p.fireAt)
                if p.type.kind == .nudge { nudgesByDay[day, default: 0] += 1 }
            }
            streak += 1
        }
        for day in 0..<28 {
            let noon = c.date(byAdding: .day, value: day, to: at(c, 2026, 12, 1, 12))!
            #expect(all.filter { c.isDate($0, inSameDayAs: noon) }.count <= 2)
            let weekAgo = noon.addingTimeInterval(-7 * 86_400)
            #expect(all.filter { $0 > weekAgo && $0 <= noon.addingTimeInterval(12 * 3600) }.count <= 5)
        }
        #expect((10..<28).allSatisfy { nudgesByDay[$0, default: 0] == 0 }, "recap only by day 10")
        #expect(l.delivered.contains { $0.type == .weeklyRecap }, "the recap still arrives")
    }

    @Test func atMostTwentyPending() {
        let c = calendar()
        let plan = NotificationPlanner.plan(state: state(at(c, 2026, 12, 10, 12), due: 30, figures: RecapFigures(wordsProven: 2)),
                                            prefs: NotificationPrefs(), ledger: ledger(), calendar: c)
        #expect(plan.count <= Tuning.notifyMaxPending && !plan.isEmpty)
    }

    // MARK: The soft ask (§6.1)

    @Test func theSoftAskWaitsForALearningWinOnASecondDay() {
        let c = calendar()
        let now = at(c, 2026, 12, 10, 12)
        var prefs = NotificationPrefs()
        func ask(_ days: Int, _ today: Bool, _ streak: Int, undetermined: Bool = true, at when: Date? = nil) -> Bool {
            NotificationAskPolicy.shouldAsk(prefs: prefs, authorizationUndetermined: undetermined, practiceDayCount: days,
                                            practisedToday: today, streak: streak, now: when ?? now, calendar: c)
        }
        #expect(!ask(1, true, 1), "never in the first session's day")
        #expect(!ask(2, false, 1), "only right after a learning win")
        #expect(ask(2, true, 1))
        #expect(!ask(5, true, 5, undetermined: false), "never once the system has decided")
        NotificationAskPolicy.recordAsked(&prefs, yes: false, streak: 2, now: now)
        #expect(!ask(3, true, 3, at: at(c, 2026, 12, 14, 12)), "not within 7 days")
        #expect(ask(9, true, 3, at: at(c, 2026, 12, 17, 12)), "a re-ask at a streak of 3")
        NotificationAskPolicy.recordAsked(&prefs, yes: false, streak: 3, now: at(c, 2026, 12, 17, 12))
        #expect(!ask(12, true, 5, at: at(c, 2026, 12, 25, 12)), "the second re-ask needs 7")
        #expect(ask(12, true, 7, at: at(c, 2026, 12, 25, 12)))
        NotificationAskPolicy.recordAsked(&prefs, yes: false, streak: 7, now: at(c, 2026, 12, 25, 12))
        #expect(!ask(40, true, 30, at: at(c, 2027, 2, 1, 12)), "three asks at most")
        var yes = NotificationPrefs()
        NotificationAskPolicy.recordAsked(&yes, yes: true, streak: 2, now: now)
        #expect(!NotificationAskPolicy.shouldAsk(prefs: yes, authorizationUndetermined: true, practiceDayCount: 9, practisedToday: true,
                                                 streak: 9, now: at(c, 2027, 1, 1, 12), calendar: c))
    }

    // MARK: Copy (AC4 in English)

    @Test func noGuiltAndInsideTheBudgetsInEveryLine() {
        var lines: [NotificationText] = []
        for streak in 1...120 {
            lines.append(NotificationCopy.streakSaver(streak: streak, reviewDue: nil, showsDueCount: true))
            lines.append(NotificationCopy.streakSaver(streak: streak, reviewDue: 137, showsDueCount: true))
            lines.append(NotificationCopy.streakSaver(streak: streak, reviewDue: 5, showsDueCount: false))
        }
        lines.append(NotificationCopy.reviewDue(1, showsDueCount: true))
        lines.append(NotificationCopy.reviewDue(240, showsDueCount: true))
        for name in TargetLanguageConfig.testRuns.map(\.displayName) + ["Haitian Creole", "Jamaican Patois"] {
            if let recap = NotificationCopy.weeklyRecap(RecapFigures(conceptsMastered: 12, wordsProven: 240, minutesWatched: 300, streak: 100), languageName: name) {
                lines.append(recap)
            }
        }
        for line in lines {
            #expect(NotificationCopy.guiltFindings(line.title + " " + line.body).isEmpty, "\(line.body)")
            #expect(NotificationCopy.fitsBudget(line), "\(line.title) | \(line.body)")
            #expect(!line.body.contains("%"))
        }
        let ask = [NotificationCopy.askTitle, NotificationCopy.askBody, NotificationCopy.askYes, NotificationCopy.askNotNow]
        #expect(ask.allSatisfy { NotificationCopy.guiltFindings($0).isEmpty })
        #expect(NotificationCopy.streakSaver(streak: 7, reviewDue: nil, showsDueCount: true).text(contains: "days in a row"))
        #expect(NotificationCopy.weeklyRecap(RecapFigures(), languageName: "X") == nil)
    }

    @Test func theLintCatchesAnInjectedGuiltLine() {
        #expect(NotificationCopy.guiltFindings("Don't lose your streak!").contains("lose"))
        #expect(!NotificationCopy.guiltFindings("Don’t let it slip").isEmpty, "curly apostrophes too")
        #expect(NotificationCopy.guiltFindings("You missed a day").contains("missed"))
        #expect(NotificationCopy.guiltFindings("Keep your streak going").isEmpty, "streak is not 'break'")
    }

    // MARK: Ledger and store

    @Test func theLedgerMergesMomentsAndRecordsEachNotificationOnce() {
        var l = NotificationLedger()
        let t = Date(timeIntervalSince1970: 1_800_000_000)
        l.recordLearningMoment(t)
        l.recordLearningMoment(t.addingTimeInterval(60))
        l.recordLearningMoment(t.addingTimeInterval(3600))
        #expect(l.learningMoments.count == 2)
        for i in 0..<300 { l.recordLearningMoment(t.addingTimeInterval(Double(i + 2) * 3600)) }
        #expect(l.learningMoments.count == Tuning.notifyLearningMomentsKept)
        l.recordDelivered(id: "a", type: .streakSaver, at: t)
        l.recordDelivered(id: "a", type: .streakSaver, at: t)
        #expect(l.delivered.count == 1)
        l.recordOpened(id: "a", type: .streakSaver, at: t)
        #expect(l.delivered.first?.opened == true)
        l.recordOpened(id: "b", type: .weeklyRecap, at: t)
        #expect(l.delivered.count == 2 && l.delivered.last?.opened == true)
    }

    @Test func settingsDecodeTolerantly() throws {
        let decoded = try JSONDecoder().decode(NotificationPrefs.self, from: Data(#"{"reviews":false,"quietStartMinute":5000,"frequency":"loud","extra":1}"#.utf8))
        #expect(!decoded.reviews && decoded.streakReminders && decoded.frequency == .normal && decoded.quietStartMinute == Tuning.notifyQuietStartMinute)
        let ledger = try JSONDecoder().decode(NotificationLedger.self, from: Data("{}".utf8))
        #expect(ledger.delivered.isEmpty && ledger.installedAt == nil)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theStoreAdapterPlansFromTheLearnersProgress(_ language: TargetLanguageConfig) throws {
        let c = calendar()
        let scratch = ScratchDefaults()
        scratch.defaults.set(try JSONEncoder().encode(LearnerLanguages(active: language.code)), forKey: AppStore.learnerLanguagesKey)
        let store = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        store.calendar = c
        let now = at(c, 2026, 12, 10, 12)
        store.masteryDays = [DayKey.key(for: at(c, 2026, 12, 9, 12), calendar: c), DayKey.key(for: at(c, 2026, 12, 8, 12), calendar: c)]
        let notifications = RetentionNotifications(defaults: scratch.defaults)
        notifications.recordForeground(at(c, 2026, 12, 1, 9))
        let state = store.notificationPlannerState(now: now, calendar: c)
        #expect(state.streak == 2 && !state.practisedToday && state.languageName == language.displayName)
        let plan = notifications.plan(for: store, now: now, calendar: c)
        #expect(plan.contains { $0.type == .streakSaver })
        // Persisted on the device.
        notifications.update { $0.frequency = .fewer }
        let reloaded = RetentionNotifications(defaults: scratch.defaults)
        #expect(reloaded.prefs.frequency == .fewer && reloaded.ledger.installedAt == notifications.ledger.installedAt)
        #expect(notifications.shouldAsk(for: store, authorizationUndetermined: true, now: now, calendar: c) == false,
                "not before today's learning win")
        store.masteryDays.insert(DayKey.key(for: now, calendar: c))
        #expect(notifications.shouldAsk(for: store, authorizationUndetermined: true, now: now, calendar: c))
    }
}

private extension NotificationText {
    func text(contains fragment: String) -> Bool { body.contains(fragment) || title.contains(fragment) }
}
