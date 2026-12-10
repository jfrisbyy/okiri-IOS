//
//  KidsFamilySyncTests.swift
//  OkiriKidsTests
//
//  The view-free half of the parent sync: what may leave the device (profiles, controls, per-day counts;
//  nothing else), the server ↔ device mappings, the reconciliation of children, the weekly-pack rules,
//  pairing codes, and that older family files still decode.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsFamilySyncTests {
    private typealias F = KidsFixtures
    private let cal = KidsFixtures.calendar

    @Test func avatarsRoundTripToTheirServerNames() {
        for (picture, name) in KidsAvatars.named {
            #expect(KidsAvatars.name(for: picture) == name)
            #expect(KidsAvatars.picture(for: name) == picture)
        }
        #expect(KidsAvatars.name(for: "🦄") == "fox", "an older save's picture syncs as the fox")
        #expect(KidsAvatars.picture(for: "selfie") == "🦊")
        #expect(Set(KidsAvatars.all).count == KidsAvatars.named.count)
    }

    @Test func serverProfileCarriesOnlyTheFourFields() throws {
        let p = KidProfile(id: UUID(), nickname: "Maple", avatar: "🐼", band: .middle, language: "fr", createdAt: F.now)
        let row = KidsServerProfile(p)
        #expect(row == KidsServerProfile(id: p.id, nickname: "Maple", avatar: "panda", band: .middle, language: "fr"))
        let json = try JSONSerialization.jsonObject(with: JSONEncoder().encode(row)) as? [String: Any]
        #expect(Set(json?.keys.map { $0 } ?? []) == ["id", "nickname", "avatar", "band", "language"])
        #expect(row.profile(createdAt: F.now).avatar == "🐼")
        #expect(row.matches(p))
        var renamed = p
        renamed.nickname = "Ash"
        #expect(!row.matches(renamed))
    }

    @Test func controlsMapBothWays() {
        var local = KidsControls.defaults(for: .early)
        local.dailyMinutes = 25
        local.quietHours = KidsQuietHours(start: KidsClockTime(hour: 19, minute: 30), end: KidsClockTime(hour: 7, minute: 15))
        local.microphoneAllowed = true
        let changes = KidsControlsSync.changes(from: local)
        #expect(changes.quietHours == KidsServerQuietHours(startMinute: 1170, endMinute: 435))
        #expect(changes.dailyMinutes == 25 && changes.microphone && !changes.extraPlay && changes.bedtime && changes.guidedTalk)

        let server = KidsServerSettings(dailyMinutes: 40, quietHours: KidsServerQuietHours(startMinute: 1200, endMinute: 420),
                                        extraPlay: true, bedtime: false, news: true, guidedTalk: false, microphone: false, blockedItems: nil)
        local.heritageAtHome = true
        let applied = KidsControlsSync.apply(server, to: local)
        #expect(applied.dailyMinutes == 40 && applied.extraPlayAllowed && !applied.bedtimeModeAllowed)
        #expect(!applied.guidedTalkAllowed && !applied.microphoneAllowed)
        #expect(applied.quietHours == .standard)
        #expect(applied.speaksLanguageAtHome, "learn-together stays a device setting")
        #expect(KidsControlsSync.settingsMatch(server, applied))
        #expect(!KidsControlsSync.settingsMatch(server, local))

        let noQuiet = KidsServerSettings(dailyMinutes: nil, quietHours: nil, extraPlay: false, bedtime: true, news: false,
                                         guidedTalk: true, microphone: false, blockedItems: ["x"])
        #expect(KidsControlsSync.apply(noQuiet, to: applied).quietHours == nil)
        #expect(KidsControlsSync.apply(noQuiet, to: applied).dailyMinutes == 40, "no server minutes keeps the device's")
        let clampedServer = KidsServerSettings(dailyMinutes: 1_000, quietHours: nil, extraPlay: false, bedtime: true, news: false,
                                               guidedTalk: true, microphone: false, blockedItems: nil)
        #expect(KidsControlsSync.apply(clampedServer, to: local).dailyMinutes == KidsTuning.dailyMinutesRange.upperBound)
    }

    @Test func changesEncodeNullQuietHoursAndNeverNews() throws {
        var local = KidsControls.defaults(for: .older)
        local.quietHours = nil
        let data = try JSONEncoder().encode(KidsControlsSync.changes(from: local))
        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
        #expect(json?["quietHours"] is NSNull)
        #expect(Set(json?.keys.map { $0 } ?? []) == ["dailyMinutes", "quietHours", "extraPlay", "bedtime", "guidedTalk", "microphone"])
    }

    @Test func progressPostIsCountsOnlyForRecentDays() throws {
        var family = KidsFamilyState()
        let p = F.profile(.middle)
        try family.addProfile(p)
        try family.addActiveSeconds(61, day: F.today, for: p.id, calendar: cal)
        try family.addActiveSeconds(5, day: F.yesterday, for: p.id, calendar: cal)
        // Proof on two days latches the word and counts it on the day it was proven.
        try family.record([F.ev("w1", .recognition, day: "2026-12-07")], for: p.id)
        try family.record([F.ev("w1", .recall, day: F.yesterday)], for: p.id)
        try family.update(p.id) { $0.bump(\.songsLearned, day: F.today); $0.bump(\.storiesFinished, day: "2026-11-01") }
        let days = KidsProgressSync.days(for: family.record(for: p.id)!, today: F.today, calendar: cal)
        #expect(days == [
            KidsProgressDay(day: F.yesterday, minutes: 1, wordsProven: 1, songsLearned: 0, storiesFinished: 0),
            KidsProgressDay(day: F.today, minutes: 2, wordsProven: 0, songsLearned: 1, storiesFinished: 0),
        ], "oldest first, minutes round up, a day beyond the window is left out")
        let json = try JSONSerialization.jsonObject(with: JSONEncoder().encode(days[0])) as? [String: Any]
        #expect(Set(json?.keys.map { $0 } ?? []) == ["day", "minutes", "wordsProven", "songsLearned", "storiesFinished"])
        #expect(KidsProgressSync.days(for: KidsProfileRecord(profile: F.profile(.early)), today: F.today, calendar: cal).isEmpty)
    }

    @Test func dayCountsFollowRetention() throws {
        var family = KidsFamilyState()
        let p = F.profile(.early)
        try family.addProfile(p)
        try family.update(p.id) { $0.bump(\.wordsProven, day: "2026-01-01"); $0.bump(\.wordsProven, day: F.today) }
        family.applyRetention(today: F.now, calendar: cal)
        #expect(family.record(for: p.id)?.dayCounts?.keys.sorted() == [F.today])
    }

    @Test func childrenAreReconciledById() {
        let a = KidProfile(id: UUID(), nickname: "A", avatar: "🦊", band: .early, language: "fr", createdAt: F.now)
        let b = KidProfile(id: UUID(), nickname: "B", avatar: "🐸", band: .older, language: "fr", createdAt: F.now)
        var bRow = KidsServerProfile(b)
        bRow.nickname = "Bee"
        let c = KidsServerProfile(id: UUID(), nickname: "C", avatar: "owl", band: .middle, language: "fr")
        let server = [bRow, c]
        #expect(KidsProfileSync.toCreate(local: [a, b], server: server) == [a])
        #expect(KidsProfileSync.toUpdate(local: [a, b], server: server) == [b], "the device's details win in v1")
        let adopted = KidsProfileSync.toAdopt(local: [a, b], server: server, createdAt: F.now)
        #expect(adopted.map(\.id) == [c.id] && adopted.first?.avatar == "🦉")
    }

    @Test func weeklyPackIsFetchedOnlyWhenNewAndLeasedToTheEarliestEnd() {
        let items = [
            KidsServerPackItem(id: "rhyme-1", revision: "cut-1", kind: "rhyme", expiresAt: nil, assetRef: nil, title: nil),
            KidsServerPackItem(id: "pack.fr", revision: "2026-12-16.1", kind: "pack", expiresAt: 1_800_000_000_000, assetRef: "kids/packs/fr/x.json", title: nil),
        ]
        #expect(KidsPackSync.itemToFetch(items: items, language: "fr", current: "2026-12-09.1")?.revision == "2026-12-16.1")
        #expect(KidsPackSync.itemToFetch(items: items, language: "fr", current: "2026-12-16.1") == nil)
        #expect(KidsPackSync.itemToFetch(items: items, language: "es", current: nil) == nil)
        #expect(KidsPackSync.itemToFetch(items: [items[0]], language: "fr", current: nil) == nil, "a rhyme row is not a pack")

        let issued = F.now.timeIntervalSince1970 * 1000
        let day = 86_400_000.0
        let snapshot = KidsDeviceSnapshot(issuedAt: issued, grantExpiresAt: issued + 7 * day, policyExpiresAt: issued + 7 * day,
                                          timeZone: "UTC",
                                          controls: KidsServerControls(version: 1, effectiveAt: "", settings: KidsServerSettings(
                                            dailyMinutes: 15, quietHours: nil, extraPlay: false, bedtime: true, news: false,
                                            guidedTalk: true, microphone: false, blockedItems: nil)),
                                          pack: KidsServerPack(version: "3", expiresAt: issued + 3 * day, items: items))
        #expect(KidsPackSync.lease(item: items[1], snapshot: snapshot, fetchedAt: F.now) == F.now.addingTimeInterval(3 * 86_400),
                "the pack's own expiry is the earliest")
        var soon = items[1]
        soon.expiresAt = issued + day
        #expect(KidsPackSync.lease(item: soon, snapshot: snapshot, fetchedAt: F.now) == F.now.addingTimeInterval(86_400))
        var late = snapshot
        late.pack.expiresAt = issued + 30 * day
        late.grantExpiresAt = issued + 30 * day
        #expect(KidsPackSync.lease(item: items[1], snapshot: late, fetchedAt: F.now)
                == F.now.addingTimeInterval(TimeInterval(KidsTuning.packCacheMaxAgeDays) * 86_400), "never longer than the cache cap")
        let entry = KidsPackCacheEntry(revision: "r", fileName: KidsPackSync.fileName(language: "fr"), fetchedAt: F.now,
                                       expiresAt: F.now.addingTimeInterval(60))
        #expect(KidsPackSync.isUsable(entry, now: F.now))
        #expect(!KidsPackSync.isUsable(entry, now: F.now.addingTimeInterval(60)))
    }

    @Test func pairingCodesAreNormalizedLikeTheServer() {
        #expect(KidsPairingCode.normalize(" abcd-efgh ") == "ABCDEFGH")
        #expect(KidsPairingCode.normalize("ABCD EFG") == nil, "too short")
        #expect(KidsPairingCode.normalize("ABCDEFGI") == nil, "I is not in the alphabet")
        #expect(KidsPairingCode.normalize("ABCD0FGH") == nil, "0 is not in the alphabet")
        #expect(KidsPairingCode.display("ABCDEFGH") == "ABCD-EFGH")
    }

    @Test func snapshotDecodesWhatTheBackendSends() throws {
        let json = """
        {"v":1,"scope":{"profileId":"p","workspaceId":"w","actorId":"d","language":"fr","channel":"kids_home"},
         "issuedAt":1796731200000,"grantVersion":"g","policyVersion":"controls:2","grantExpiresAt":1797336000000,
         "policyExpiresAt":1797336000000,"timeZone":"Europe/Paris",
         "controls":{"workspaceId":"w","profileId":"p","version":2,"effectiveAt":"2026-12-09T12:00:00.000Z",
           "settings":{"dailyMinutes":20,"quietHours":{"startMinute":1200,"endMinute":420},"extraPlay":false,"bedtime":true,
                       "news":false,"guidedTalk":true,"microphone":true,"blockedItems":["story-1"]}},
         "pack":{"version":"1","expiresAt":1797336000000,"items":[{"id":"pack.fr","revision":"2026-12-09.1","kind":"pack",
                 "expiresAt":null,"assetRef":"kids/packs/fr/KidsContent-fr.2026-12-09.1.json","title":"French pack"}]}}
        """
        let snap = try JSONDecoder().decode(KidsDeviceSnapshot.self, from: Data(json.utf8))
        #expect(snap.controls.version == 2 && snap.controls.settings.microphone && snap.controls.settings.blockedItems == ["story-1"])
        #expect(snap.pack.items.first?.assetRef == "kids/packs/fr/KidsContent-fr.2026-12-09.1.json")
        #expect(snap.timeZone == "Europe/Paris")
    }

    @Test func linkStateRoundTripsAndOlderFamilyFilesStillDecode() throws {
        var family = KidsFamilyState()
        try family.addProfile(F.profile(.early))
        var link = KidsFamilyLink()
        link.familyId = UUID()
        link.deviceLinked = true
        link.setAppliedVersion(3, for: family.profiles[0].id)
        link.packs["fr"] = KidsPackCacheEntry(revision: "r1", fileName: "KidsContent-fr.json", fetchedAt: F.now, expiresAt: F.now)
        family.link = link
        let data = try JSONEncoder().encode(family)
        let back = try JSONDecoder().decode(KidsFamilyState.self, from: data)
        #expect(back == family)
        #expect(back.link?.appliedVersion(for: family.profiles[0].id) == 3)
        #expect(!(String(decoding: data, as: UTF8.self).contains("token")), "no token is ever in the family file")

        // A file written before the link and the day counts existed.
        let old = """
        {"schemaVersion":1,"records":[{"profile":{"id":"00000000-0000-0000-0000-000000000001","nickname":"Old","avatar":"🦄",
         "band":"4-6","language":"fr","createdAt":0},"controls":{"dailyMinutes":15,"extraPlayAllowed":false,"extraPlayMinutes":10,
         "microphoneAllowed":false,"guidedTalkAllowed":true,"bedtimeModeAllowed":true},"evidence":[],"provenWordIds":[],
         "rewards":{"stickers":[],"songsLearned":[],"storiesFinished":[],"adventuresFinished":[],"playedDays":[]},
         "secondsByDay":{},"completedStepIds":[]}]}
        """
        let decoded = try JSONDecoder().decode(KidsFamilyState.self, from: Data(old.utf8))
        #expect(decoded.link == nil && decoded.records[0].dayCounts == nil)
        #expect(decoded.records[0].counts(on: F.today).isEmpty)
        #expect(KidsServerProfile(decoded.profiles[0]).avatar == "fox")
    }
}
