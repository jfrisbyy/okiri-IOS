//
//  KidsFamilySync.swift
//  OkiriKids
//
//  The view-free half of the parent sync (docs/okiri-kids-spec.md §5.9; backend `kids` function,
//  docs/okiri-kids-v1-build.md §4): the JSON the backend speaks, the link state the family file keeps
//  (never a token), the mapping between the device's controls and the server's settings, the
//  counts-only progress post, the profile reconciliation and the weekly-pack rules. Everything here is
//  pure and tested on Linux; Platform/KidsFamilySyncService.swift does the network.
//
//  What may ever leave the device, and only once a parent has signed in or paired (spec §2.3):
//  - a child's nickname, picture name, age band and language (the profile the parent typed);
//  - the parent's controls for that child;
//  - per-day counts: minutes played, words proven, songs learned, stories finished.
//  Never words, transcripts, audio, evidence rows, stickers, adventures or anything typed by a child.
//

import Foundation

// MARK: - The backend's vocabulary

/// A child profile as the backend stores it (KIDS_CONFIG.profiles): the avatar is a plain name.
nonisolated struct KidsServerProfile: Codable, Hashable, Sendable {
    var id: UUID
    var nickname: String
    var avatar: String
    var band: KidsAgeBand
    var language: String

    init(id: UUID, nickname: String, avatar: String, band: KidsAgeBand, language: String) {
        self.id = id
        self.nickname = nickname
        self.avatar = avatar
        self.band = band
        self.language = language
    }

    init(_ profile: KidProfile) {
        self.init(id: profile.id, nickname: profile.nickname, avatar: KidsAvatars.name(for: profile.avatar),
                  band: profile.band, language: profile.language)
    }

    /// The local profile for a server one (a child the parent created elsewhere).
    func profile(createdAt: Date) -> KidProfile {
        KidProfile(id: id, nickname: nickname, avatar: KidsAvatars.picture(for: avatar), band: band,
                   language: language, createdAt: createdAt)
    }

    /// True when the server row says the same as the local profile.
    func matches(_ profile: KidProfile) -> Bool { self == KidsServerProfile(profile) }
}

nonisolated struct KidsServerQuietHours: Codable, Hashable, Sendable {
    var startMinute: Int
    var endMinute: Int
}

/// The server's parent controls (s09 KidsParentControlsSettings). `news` and `blockedItems` are server-only in v1.
nonisolated struct KidsServerSettings: Codable, Hashable, Sendable {
    var dailyMinutes: Int?
    var quietHours: KidsServerQuietHours?
    var extraPlay: Bool
    var bedtime: Bool
    var news: Bool
    var guidedTalk: Bool
    var microphone: Bool
    var blockedItems: [String]?
}

/// The fields the app may change with `set_controls` (never news or blocked items: those are set elsewhere).
nonisolated struct KidsServerSettingsChanges: Codable, Hashable, Sendable {
    var dailyMinutes: Int
    var quietHours: KidsServerQuietHours?
    var extraPlay: Bool
    var bedtime: Bool
    var guidedTalk: Bool
    var microphone: Bool

    /// Encodes `quietHours: null` explicitly (the server reads a missing key as "unchanged").
    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(dailyMinutes, forKey: .dailyMinutes)
        try c.encode(quietHours, forKey: .quietHours)
        try c.encode(extraPlay, forKey: .extraPlay)
        try c.encode(bedtime, forKey: .bedtime)
        try c.encode(guidedTalk, forKey: .guidedTalk)
        try c.encode(microphone, forKey: .microphone)
    }
}

nonisolated struct KidsServerControls: Codable, Hashable, Sendable {
    var version: Int
    var effectiveAt: String
    var settings: KidsServerSettings
}

/// One item of the weekly pack manifest as a device sees it (s09 KidsDeviceItem). Times are epoch milliseconds.
nonisolated struct KidsServerPackItem: Codable, Hashable, Sendable {
    var id: String
    var revision: String
    var kind: String
    var expiresAt: Double?
    var assetRef: String?
    var title: String?
}

nonisolated struct KidsServerPack: Codable, Hashable, Sendable {
    var version: String
    var expiresAt: Double
    var items: [KidsServerPackItem]
}

/// What `device_sync` returns (s09 KidsDeviceSnapshot), the parts the app reads.
nonisolated struct KidsDeviceSnapshot: Codable, Hashable, Sendable {
    var issuedAt: Double
    var grantExpiresAt: Double
    var policyExpiresAt: Double
    var timeZone: String
    var controls: KidsServerControls
    var pack: KidsServerPack
}

nonisolated struct KidsServerDevice: Codable, Hashable, Identifiable, Sendable {
    var id: UUID
    var createdAt: String
    var lastSeenOn: String?
}

// MARK: - Link state (kept in the family file; tokens live in the keychain)

/// A weekly pack kept on the device: which revision, where, and until when it may be played.
nonisolated struct KidsPackCacheEntry: Codable, Hashable, Sendable {
    var revision: String
    var fileName: String
    var fetchedAt: Date
    /// The lease: the earliest of the item's, the pack's and the grant's expiry, and the cache age cap.
    var expiresAt: Date
}

/// The family account link. Nil in `KidsFamilyState` until a parent signs in or pairs this device.
nonisolated struct KidsFamilyLink: Codable, Hashable, Sendable {
    var familyId: UUID?
    /// This device holds a device token (in the keychain) and may call the device routes.
    var deviceLinked = false
    var pairedAt: Date?
    var lastSyncAt: Date?
    /// The last sync's problem in parent words; nil after a clean sync.
    var lastProblem: String?
    /// The server controls version applied locally, per profile id.
    var appliedControlsVersion: [String: Int] = [:]
    /// Cached weekly packs by language.
    var packs: [String: KidsPackCacheEntry] = [:]
    /// Children deleted on this device whose server profile still has to be deleted (ids; nothing else).
    var pendingProfileDeletions: [String] = []

    init() {}

    func appliedVersion(for profileId: UUID) -> Int { appliedControlsVersion[profileId.uuidString] ?? 0 }

    mutating func setAppliedVersion(_ version: Int, for profileId: UUID) {
        appliedControlsVersion[profileId.uuidString] = version
    }
}

// MARK: - Controls mapping

nonisolated enum KidsControlsSync {
    /// The server's settings applied over the device's controls. The server wins on every field it owns;
    /// `heritageAtHome` stays local (learn-together is a device-only mode).
    static func apply(_ settings: KidsServerSettings, to controls: KidsControls) -> KidsControls {
        var c = controls
        if let minutes = settings.dailyMinutes { c.dailyMinutes = minutes }
        if let q = settings.quietHours {
            c.quietHours = KidsQuietHours(start: KidsClockTime(hour: q.startMinute / 60, minute: q.startMinute % 60),
                                          end: KidsClockTime(hour: q.endMinute / 60, minute: q.endMinute % 60))
        } else {
            c.quietHours = nil
        }
        c.extraPlayAllowed = settings.extraPlay
        c.bedtimeModeAllowed = settings.bedtime
        c.guidedTalkAllowed = settings.guidedTalk
        c.microphoneAllowed = settings.microphone
        return c.clamped
    }

    /// The device's controls as a `set_controls` edit.
    static func changes(from controls: KidsControls) -> KidsServerSettingsChanges {
        KidsServerSettingsChanges(
            dailyMinutes: controls.dailyMinutes,
            quietHours: controls.quietHours.map { KidsServerQuietHours(startMinute: $0.start.minuteOfDay, endMinute: $0.end.minuteOfDay) },
            extraPlay: controls.extraPlayAllowed,
            bedtime: controls.bedtimeModeAllowed,
            guidedTalk: controls.guidedTalkAllowed,
            microphone: controls.microphoneAllowed)
    }

    /// True when the server already says what the device's controls say (nothing to push).
    static func settingsMatch(_ settings: KidsServerSettings, _ controls: KidsControls) -> Bool {
        let c = changes(from: controls)
        return (settings.dailyMinutes ?? -1) == c.dailyMinutes && settings.quietHours == c.quietHours
            && settings.extraPlay == c.extraPlay && settings.bedtime == c.bedtime
            && settings.guidedTalk == c.guidedTalk && settings.microphone == c.microphone
    }
}

// MARK: - Progress post (counts only)

/// One day of counts, exactly the fields the backend allows (anything else refuses the whole post).
nonisolated struct KidsProgressDay: Codable, Hashable, Sendable {
    var day: String
    var minutes: Int
    var wordsProven: Int
    var songsLearned: Int
    var storiesFinished: Int

    var isEmpty: Bool { minutes == 0 && wordsProven == 0 && songsLearned == 0 && storiesFinished == 0 }
}

nonisolated enum KidsProgressSync {
    /// The last `KidsTuning.syncProgressDays` days with anything to say, oldest first. Minutes round up
    /// (any play is a minute), like the parent summary. Empty when the child has not played.
    static func days(for record: KidsProfileRecord, today: String, calendar: Calendar) -> [KidsProgressDay] {
        (0..<KidsTuning.syncProgressDays).reversed().compactMap { back -> KidsProgressDay? in
            guard let day = KidsDay.adding(-back, to: today, calendar: calendar) else { return nil }
            let counts = record.counts(on: day)
            let d = KidsProgressDay(day: day, minutes: (record.secondsPlayed(on: day) + 59) / 60,
                                    wordsProven: counts.wordsProven, songsLearned: counts.songsLearned,
                                    storiesFinished: counts.storiesFinished)
            return d.isEmpty ? nil : d
        }
    }
}

// MARK: - Profiles reconciliation

nonisolated enum KidsProfileSync {
    /// Local children the server does not know yet (the parent added them on this device).
    static func toCreate(local: [KidProfile], server: [KidsServerProfile]) -> [KidProfile] {
        let known = Set(server.map(\.id))
        return local.filter { !known.contains($0.id) }
    }

    /// Server children this device does not have yet (the parent added them elsewhere), as local profiles.
    static func toAdopt(local: [KidProfile], server: [KidsServerProfile], createdAt: Date) -> [KidProfile] {
        let have = Set(local.map(\.id))
        return server.filter { !have.contains($0.id) }.map { $0.profile(createdAt: createdAt) }
    }

    /// Local children whose details differ from the server row (this device is where the parent edits in v1).
    static func toUpdate(local: [KidProfile], server: [KidsServerProfile]) -> [KidProfile] {
        let rows = Dictionary(uniqueKeysWithValues: server.map { ($0.id, $0) })
        return local.filter { p in
            guard let row = rows[p.id] else { return false }
            return !row.matches(p)
        }
    }
}

// MARK: - Weekly packs

nonisolated enum KidsPackSync {
    /// The catalogue id of a language's pack ("pack.fr").
    static func itemId(language: String) -> String { "pack.\(language)" }

    /// The pack item to fetch for `language`: the manifest's pack row when its revision is not the one in
    /// use (`current` is the cached or bundled pack version). Nil when there is nothing new.
    static func itemToFetch(items: [KidsServerPackItem], language: String, current: String?) -> KidsServerPackItem? {
        guard let item = items.first(where: { $0.id == itemId(language: language) && $0.kind == "pack" }) else { return nil }
        return item.revision == current ? nil : item
    }

    /// When a fetched pack stops being playable offline: the earliest of the item's, the pack's and the
    /// grant's expiry (epoch milliseconds), and `KidsTuning.packCacheMaxAgeDays` after the fetch.
    static func lease(item: KidsServerPackItem, snapshot: KidsDeviceSnapshot, fetchedAt: Date) -> Date {
        var ends = [snapshot.pack.expiresAt, snapshot.grantExpiresAt].map { Date(timeIntervalSince1970: $0 / 1000) }
        if let e = item.expiresAt { ends.append(Date(timeIntervalSince1970: e / 1000)) }
        ends.append(fetchedAt.addingTimeInterval(TimeInterval(KidsTuning.packCacheMaxAgeDays) * 86_400))
        return ends.min() ?? fetchedAt
    }

    /// A cached pack may be used while its lease runs.
    static func isUsable(_ entry: KidsPackCacheEntry, now: Date) -> Bool { now < entry.expiresAt }

    /// The file name a cached pack is stored under (one per language; a new revision replaces it).
    static func fileName(language: String) -> String { "KidsContent-\(language).json" }
}

// MARK: - Pairing codes

nonisolated enum KidsPairingCode {
    /// What a parent typed, as the backend reads it: upper-case, spaces and dashes dropped, the exact
    /// length, letters from the alphabet only. Nil when it cannot be a code.
    static func normalize(_ text: String) -> String? {
        let code = text.uppercased().filter { $0 != " " && $0 != "-" }
        guard code.count == KidsTuning.pairingCodeLength,
              code.allSatisfy({ KidsTuning.pairingCodeAlphabet.contains($0) }) else { return nil }
        return code
    }

    /// "ABCD-EFGH" for reading out.
    static func display(_ code: String) -> String {
        let half = code.count / 2
        return String(code.prefix(half)) + "-" + String(code.suffix(code.count - half))
    }
}
