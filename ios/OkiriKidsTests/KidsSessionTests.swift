//
//  KidsSessionTests.swift
//  OkiriKidsTests
//
//  The session: start → steps → asleep at the end; active seconds; the daily limit and quiet hours
//  put the fox to sleep gently (a state); extra play only when the parent allows it, and never
//  through quiet hours; resuming a part-played adventure.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsSessionTests {
    private typealias F = KidsFixtures
    private let cal = KidsFixtures.calendar

    private func adventure(_ band: KidsAgeBand = .early) -> Adventure {
        AdventureComposer.compose(pack: F.pack, profile: F.profile(band), evidence: [], controls: F.controls(band), day: F.today)
    }

    @Test func playsEveryStepThenSleeps() {
        let a = adventure()
        var s = KidsSession(adventure: a, controls: F.controls(.early))
        #expect(s.phase == .ready && s.currentStep == nil)
        #expect(s.start(at: F.now, calendar: cal) == .playing(stepIndex: 0))
        #expect(s.currentStep == a.steps[0])
        for i in 1..<a.steps.count {
            #expect(s.completeCurrentStep(at: F.now, calendar: cal) == .playing(stepIndex: i))
            #expect(s.stepsDone == i)
        }
        #expect(s.completeCurrentStep(at: F.now, calendar: cal) == .asleep(.adventureDone))
        #expect(s.isAsleep && s.sleepReason == .adventureDone && s.isAdventureDone)
        #expect(s.stepsDone == s.stepsTotal && s.completedStepIds == a.steps.map(\.id))
        #expect(s.completeCurrentStep(at: F.now, calendar: cal) == .asleep(.adventureDone), "no 'one more'")
        #expect(s.start(at: F.now, calendar: cal) == .asleep(.adventureDone), "a finished adventure stays finished")
    }

    @Test func tracksActiveSeconds() {
        var s = KidsSession(adventure: adventure(), controls: F.controls(.early), secondsUsedToday: 100)
        s.tick(seconds: 30, at: F.now, calendar: cal)
        #expect(s.activeSeconds == 0, "time only counts while playing")
        s.start(at: F.now, calendar: cal)
        s.tick(seconds: 30, at: F.now, calendar: cal)
        s.tick(seconds: 0, at: F.now, calendar: cal)
        s.tick(seconds: -5, at: F.now, calendar: cal)
        #expect(s.activeSeconds == 30 && s.secondsUsedToday == 130)
        #expect(s.secondsRemaining == 15 * 60 - 130)
    }

    @Test func theDailyLimitPutsTheFoxToSleepAndKeepsTheStep() {
        var s = KidsSession(adventure: adventure(), controls: F.controls(.early), secondsUsedToday: 14 * 60)
        s.start(at: F.now, calendar: cal)
        s.completeCurrentStep(at: F.now, calendar: cal)
        #expect(s.tick(seconds: 59, at: F.now, calendar: cal) == .playing(stepIndex: 1))
        #expect(s.tick(seconds: 1, at: F.now, calendar: cal) == .asleep(.dailyLimit))
        #expect(s.nextStepIndex == 1 && s.currentStep == nil)
        #expect(!s.canGrantExtraPlay, "extra play is off by default")
        let granted = s.grantExtraPlay(at: F.now, calendar: cal)
        #expect(!granted)
        #expect(s.start(at: F.now, calendar: cal) == .asleep(.dailyLimit), "reopening doesn't get round the limit")
    }

    @Test func startingAfterTheLimitSleepsAtOnce() {
        var s = KidsSession(adventure: adventure(), controls: F.controls(.early), secondsUsedToday: 15 * 60)
        #expect(s.start(at: F.now, calendar: cal) == .asleep(.dailyLimit))
    }

    @Test func extraPlayOnlyWhenTheParentAllowsIt() {
        var s = KidsSession(adventure: adventure(), controls: F.controls(.early, extra: true), secondsUsedToday: 15 * 60)
        s.start(at: F.now, calendar: cal)
        #expect(s.canGrantExtraPlay)
        let first = s.grantExtraPlay(at: F.now, calendar: cal)
        #expect(first)
        #expect(s.phase == .playing(stepIndex: 0) && s.extraPlayGranted)
        let second = s.grantExtraPlay(at: F.now, calendar: cal)
        #expect(!second, "granted once per session")
        s.tick(seconds: KidsTuning.defaultExtraPlayMinutes * 60, at: F.now, calendar: cal)
        #expect(s.phase == .asleep(.dailyLimit))
        #expect(!s.canGrantExtraPlay)
    }

    @Test func quietHoursSleepAndExtraPlayDoesNotOverrideThem() {
        var controls = F.controls(.middle, extra: true)
        controls.quietHours = .standard           // 20:00 → 07:00
        var s = KidsSession(adventure: adventure(.middle), controls: controls)
        #expect(s.start(at: F.at(9, 21), calendar: cal) == .asleep(.quietHours))
        #expect(!s.canGrantExtraPlay)
        #expect(s.start(at: F.at(9, 6, 59), calendar: cal) == .asleep(.quietHours))
        #expect(s.start(at: F.at(9, 7), calendar: cal) == .playing(stepIndex: 0))
        #expect(s.tick(seconds: 10, at: F.at(9, 20), calendar: cal) == .asleep(.quietHours))
        var t = KidsSession(adventure: adventure(.middle), controls: controls)
        t.start(at: F.at(9, 19, 50), calendar: cal)
        #expect(t.completeCurrentStep(at: F.at(9, 20, 1), calendar: cal) == .asleep(.quietHours))
    }

    @Test func resumesAPartPlayedAdventure() {
        let a = adventure()
        var s = KidsSession(adventure: a, controls: F.controls(.early), completedStepIds: [a.steps[0].id, a.steps[1].id, "junk"])
        #expect(s.stepsDone == 2 && s.nextStepIndex == 2)
        #expect(s.start(at: F.now, calendar: cal) == .playing(stepIndex: 2))
        var done = KidsSession(adventure: a, controls: F.controls(.early), completedStepIds: a.steps.map(\.id))
        #expect(done.start(at: F.now, calendar: cal) == .asleep(.adventureDone))
    }

    // MARK: Time limits (pure)

    @Test func limitsAndQuietHoursArePure() {
        let c = KidsControls.defaults(for: .older)
        #expect(c.dailyMinutes == 25 && !c.microphoneAllowed && !c.extraPlayAllowed && c.quietHours == .standard)
        #expect(KidsControls.defaults(for: .early).dailyMinutes == 15)
        #expect(KidsControls.defaults(for: .middle).dailyMinutes == 20)
        #expect(KidsTimeLimits.secondsAllowed(c, extraPlayGranted: true) == 25 * 60, "extra play needs the parent's switch")
        var allowed = c
        allowed.extraPlayAllowed = true
        #expect(KidsTimeLimits.secondsAllowed(allowed, extraPlayGranted: true) == 35 * 60)
        var wild = c
        wild.dailyMinutes = 500
        #expect(wild.clamped.dailyMinutes == KidsTuning.dailyMinutesRange.upperBound)
        let quiet = KidsQuietHours(start: KidsClockTime(hour: 13, minute: 0), end: KidsClockTime(hour: 14, minute: 0))
        #expect(quiet.contains(minuteOfDay: 13 * 60) && !quiet.contains(minuteOfDay: 14 * 60))
        #expect(!KidsQuietHours(start: KidsClockTime(hour: 9, minute: 0), end: KidsClockTime(hour: 9, minute: 0)).contains(minuteOfDay: 540))
        #expect(KidsClockTime(hour: 30, minute: -3) == KidsClockTime(hour: 23, minute: 0))
        #expect(KidsTimeLimits.sleepReason(c, secondsUsedToday: 0, extraPlayGranted: false, at: F.now, calendar: cal) == nil)
    }

    @Test func dayKeysAreExact() {
        #expect(KidsDay.key(for: F.now, calendar: cal) == F.today)
        #expect(KidsDay.adding(-1, to: F.today, calendar: cal) == F.yesterday)
        #expect(KidsDay.adding(23, to: F.today, calendar: cal) == "2027-01-01")
        #expect(KidsDay.date(from: "nope", calendar: cal) == nil)
        #expect(KidsDay.weekKeys(containing: F.now, calendar: cal).first == "2026-12-07", "Monday-first calendar")
        #expect(KidsDay.weekKeys(containing: F.now, calendar: cal).count == 7)
        #expect(KidsDay.minuteOfDay(F.at(9, 13, 5), calendar: cal) == 13 * 60 + 5)
    }
}
