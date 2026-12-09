//
//  KidsProgressStoreTests.swift
//  OkiriKidsTests
//
//  The family state: profiles (max 5), per-child evidence capped per word with proof latched,
//  seconds per day kept 90 days, today's adventure stored and reused, and the in-memory and JSON
//  file stores round-tripping it.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsProgressStoreTests {
    private typealias F = KidsFixtures
    private let cal = KidsFixtures.calendar

    private func profile(_ n: Int, _ band: KidsAgeBand = .early) -> KidProfile {
        F.profile(band, id: String(format: "00000000-0000-0000-0000-%012d", n))
    }

    @Test func profilesAreCappedAtFive() throws {
        var family = KidsFamilyState()
        for n in 1...5 { try family.addProfile(profile(n)) }
        #expect(family.profiles.count == 5)
        #expect(family.activeProfileId == profile(1).id)
        #expect(throws: KidsFamilyError.tooManyProfiles) { try family.addProfile(profile(6)) }
        try family.addProfile(profile(1))
        #expect(family.profiles.count == 5, "adding the same child twice is a no-op")
    }

    @Test func newProfilesGetTheirBandsDefaults() throws {
        var family = KidsFamilyState()
        try family.addProfile(profile(1, .older))
        #expect(family.record(for: profile(1).id)?.controls == .defaults(for: .older))
        var p = profile(1, .early)
        p.nickname = "Renamed"
        try family.updateProfile(p)
        let r = family.record(for: p.id)!
        #expect(r.profile.nickname == "Renamed" && r.controls.dailyMinutes == 15, "the default follows the band")
        var custom = r.controls
        custom.dailyMinutes = 40
        custom.microphoneAllowed = true
        try family.setControls(custom, for: p.id)
        try family.updateProfile(profile(1, .middle))
        #expect(family.record(for: p.id)?.controls.dailyMinutes == 40, "a parent's own limit is kept")
        #expect(throws: KidsFamilyError.unknownProfile) { try family.setControls(custom, for: profile(9).id) }
    }

    @Test func removingAProfileDeletesItsProgress() throws {
        var family = KidsFamilyState()
        try family.addProfile(profile(1))
        try family.addProfile(profile(2))
        try family.record([F.ev("w1", .recognition, day: F.today)], for: profile(1).id)
        family.removeProfile(id: profile(1).id)
        #expect(family.record(for: profile(1).id) == nil)
        #expect(family.activeProfileId == profile(2).id)
        #expect(family.records.count == 1 && family.records[0].evidence.isEmpty, "siblings never mix")
    }

    @Test func evidenceIsCappedPerWordAndProofIsLatched() throws {
        var family = KidsFamilyState()
        let id = profile(1).id
        try family.addProfile(profile(1))
        try family.record([F.ev("w1", .recognition, day: "2026-12-01")], for: id)
        try family.record([F.ev("w1", .recall, day: "2026-12-02")], for: id)
        #expect(family.record(for: id)?.provenWordIds == ["w1"])
        // Lots of later practice pushes the old proof rows out of the window...
        let later = (0..<(KidsTuning.evidenceKeptPerWord + 5)).map { _ in F.ev("w1", .recognition, false, day: F.today) }
        try family.record(later + [F.ev("w2", .recall, day: F.today)], for: id)
        let r = family.record(for: id)!
        #expect(r.evidence.filter { $0.wordId == "w1" }.count == KidsTuning.evidenceKeptPerWord)
        #expect(r.evidence.filter { $0.wordId == "w1" }.allSatisfy { $0.day == F.today })
        #expect(r.evidence.contains { $0.wordId == "w2" }, "other words keep their own rows")
        // ...but the word stays proven.
        #expect(r.state(of: "w1") == .proven)
        #expect(r.state(of: "w2") == .practising)
    }

    @Test func cappingKeepsTheNewestRowsInOrder() {
        let rows = (1...25).map { F.ev("w1", .recall, day: String(format: "2026-11-%02d", $0)) } + [F.ev("w2", .recall, day: F.today)]
        let kept = KidsFamilyState.capped(rows)
        #expect(kept.count == KidsTuning.evidenceKeptPerWord + 1)
        #expect(kept.first?.day == "2026-11-06" && kept.last?.wordId == "w2")
    }

    @Test func minutesAreKeptNinetyDays() throws {
        var family = KidsFamilyState()
        let id = profile(1).id
        try family.addProfile(profile(1))
        try family.addActiveSeconds(120, day: "2026-09-10", for: id, calendar: cal)   // 90 days before 9 Dec, inclusive window edge
        try family.addActiveSeconds(60, day: "2026-09-11", for: id, calendar: cal)
        try family.addActiveSeconds(30, day: F.today, for: id, calendar: cal)
        try family.addActiveSeconds(30, day: F.today, for: id, calendar: cal)
        try family.addActiveSeconds(0, day: F.today, for: id, calendar: cal)
        let r = family.record(for: id)!
        #expect(r.secondsPlayed(on: F.today) == 60)
        #expect(r.secondsByDay["2026-09-10"] == nil, "older than 90 days is dropped")
        #expect(r.secondsByDay["2026-09-11"] == 60, "day 90 is kept")
        family.applyRetention(today: F.at(10, 9, month: 12), calendar: cal)
        #expect(family.record(for: id)?.secondsByDay["2026-09-11"] == nil)
        #expect(family.record(for: id)?.secondsByDay.count == 1)
    }

    @Test func todaysAdventureIsStoredAndReused() throws {
        var family = KidsFamilyState()
        let id = profile(1).id
        try family.addProfile(profile(1))
        let a = try family.adventure(for: id, day: F.today, pack: F.pack)
        try family.markStepCompleted(a.steps[0].id, for: id)
        try family.markStepCompleted(a.steps[0].id, for: id)
        try family.record([F.ev(F.chat.id, .recognition, day: F.today)], for: id)
        #expect(try family.adventure(for: id, day: F.today, pack: F.pack) == a)
        #expect(family.record(for: id)?.completedStepIds == [a.steps[0].id])
        let tomorrow = try family.adventure(for: id, day: "2026-12-10", pack: F.pack)
        #expect(tomorrow.day == "2026-12-10")
        #expect(family.record(for: id)?.completedStepIds.isEmpty == true, "a new day starts a new path")
        #expect(throws: KidsFamilyError.unknownProfile) { try family.adventure(for: profile(7).id, day: F.today, pack: F.pack) }
    }

    @Test func inMemoryStoreRoundTrips() throws {
        let store = InMemoryKidsStateStore()
        #expect(try store.load() == .empty)
        var family = KidsFamilyState()
        try family.addProfile(profile(1))
        try store.save(family)
        #expect(try store.load() == family && store.saveCount == 1)
    }

    @Test func jsonFileStoreRoundTrips() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("kids-store-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: dir) }
        let store = JSONFileKidsStateStore(url: dir.appendingPathComponent("nested/family.json"))
        #expect(try store.load() == .empty, "no file yet → empty family")

        var family = KidsFamilyState()
        let id = profile(1, .middle).id
        try family.addProfile(profile(1, .middle))
        try family.record([F.ev("w1", .recognition, day: F.yesterday), F.ev("w1", .recall, day: F.today)], for: id)
        try family.addActiveSeconds(300, day: F.today, for: id, calendar: cal)
        try family.update(id) { KidsRewards.finishAdventure(&$0.rewards, day: F.today) }
        _ = try family.adventure(for: id, day: F.today, pack: F.pack)
        family.pinHash = KidsPin.make("1234", salt: [9, 9, 9])
        try store.save(family)

        let back = try JSONFileKidsStateStore(url: store.url).load()
        #expect(back == family)
        #expect(back.record(for: id)?.state(of: "w1") == .proven)
        #expect(KidsPin.verify("1234", against: back.pinHash!))
    }

    @Test func aCorruptFileThrows() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("kids-store-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        let url = dir.appendingPathComponent("family.json")
        try Data("not json".utf8).write(to: url)
        #expect(throws: (any Error).self) { try JSONFileKidsStateStore(url: url).load() }
    }
}
