//
//  PaywallPolicyTests.swift
//  OkiriTests
//
//  MZ-7: what the paywall says and when (docs/monetization-spec.md §4, §5): a headline per moment, honest copy
//  (no "unlimited", no hard-coded price, no guilt), the plan line, the open-week messages exactly once, the
//  remote-config clamps and arm reading.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct PaywallPolicyTests {
    private var calendar: Calendar {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "Europe/Paris")!
        return c
    }

    private func at(_ day: Int, _ hour: Int = 12) -> Date {
        calendar.date(from: DateComponents(year: 2026, month: 12, day: day, hour: hour))!
    }

    @Test func aHeadlineForEveryMomentLedByItsFeature() {
        let all = PaywallMoment.allCases.map(PaywallPolicy.headline(for:))
        #expect(all.allSatisfy { !$0.isEmpty })
        #expect(PaywallPolicy.headline(for: .kiri).contains("Kiri"))
        #expect(PaywallPolicy.headline(for: .learningCard).lowercased().contains("lesson"))
        let copy = all + [PaywallPolicy.videoHint, PaywallPolicy.freePromise, PaywallPolicy.accountPromptLine]
        for line in copy {
            #expect(!line.lowercased().contains("unlimited"), "never 'unlimited' (§5.2)")
            #expect(!line.contains("$") && !line.contains("€"), "prices come from StoreKit, never hard-coded")
            #expect(NotificationCopy.guiltFindings(line).isEmpty, "no confirm-shaming: \(line)")
        }
    }

    @Test func thePlanLine() {
        let beta = EntitlementResolver.betaState(allowances: .plus)
        #expect(PaywallPolicy.planLine(beta, now: at(10), calendar: calendar).title == "Okiri Beta")
        #expect(PaywallPolicy.planLine(.guest, now: at(10)).title == "Free")
        var week = EntitlementState.free()
        week.plan = .openWeek
        week.tier = .paid
        week.expiresAt = at(13)
        #expect(PaywallPolicy.planLine(week, now: at(10), calendar: calendar).detail == "Everything is open for 3 more days.")
        week.expiresAt = at(11, 9)
        #expect(PaywallPolicy.planLine(week, now: at(10), calendar: calendar).detail == "Everything is open for 1 more day.")
        #expect(PaywallPolicy.daysLeft(until: at(9), now: at(10)) == nil, "no countdown past the end")
    }

    @Test func theOpenWeekMessagesShowExactlyOnce() {
        var week = EntitlementState.free()
        week.plan = .openWeek
        week.tier = .paid
        let start = at(1, 9)
        #expect(PaywallPolicy.openWeekMessage(state: week, openWeekStartedAt: start, shown: [], now: at(4), calendar: calendar) == nil)
        #expect(PaywallPolicy.openWeekMessage(state: week, openWeekStartedAt: start, shown: [], now: at(5), calendar: calendar) == .daysLeft)
        #expect(PaywallPolicy.openWeekMessage(state: week, openWeekStartedAt: start, shown: ["day5"], now: at(6), calendar: calendar) == nil)
        let after = EntitlementState.free()
        #expect(PaywallPolicy.openWeekMessage(state: after, openWeekStartedAt: start, shown: ["day5"], now: at(8), calendar: calendar) == .recap)
        #expect(PaywallPolicy.openWeekMessage(state: after, openWeekStartedAt: start, shown: ["day5", "day7"], now: at(9), calendar: calendar) == nil)
        #expect(PaywallPolicy.openWeekMessage(state: after, openWeekStartedAt: nil, shown: [], now: at(9), calendar: calendar) == nil)
        #expect(PaywallPolicy.copy(.daysLeft, daysLeft: 2) == "2 days left of your open week")
        #expect(!PaywallPolicy.copy(.recap, daysLeft: nil).lowercased().contains("last chance"))
    }

    @Test func remoteConfigIsClampedAndUnknownFieldsIgnored() {
        #expect(PaywallPolicy.config(from: nil) == PaywallPolicy.Config())
        let c = PaywallPolicy.config(from: ["openWeekDays": 99, "freeLearningCardsPerDay": -3, "freeGlossesPerDay": 50.0,
                                            "allOpen": false, "enabled": "yes", "headlineVariant": "shouty", "mystery": 1])
        #expect(c.openWeekDays == 10 && c.freeLearningCardsPerDay == 0 && c.freeGlossesPerDay == 20)
        #expect(c.allOpen == false && c.enabled == Tuning.paywallEnabled && c.headlineVariant == "feature")
        #expect(PaywallPolicy.config(from: ["openWeekDays": 1]).openWeekDays == 5)
        #expect(PaywallPolicy.config(from: ["headlineVariant": "outcome"]).headlineVariant == "outcome")
    }

    @Test func armsAreReadFromTheEventArmsMap() {
        let arms = ["trial_shape": "B", "headline": "zzz"]
        #expect(PaywallPolicy.arm("trial_shape", in: arms, allowed: ["A", "B", "C"]) == "B")
        #expect(PaywallPolicy.arm("headline", in: arms, allowed: ["feature", "outcome"]) == nil)
        #expect(PaywallPolicy.arm("plus_price", in: arms, allowed: ["79.99"]) == nil)
    }
}
