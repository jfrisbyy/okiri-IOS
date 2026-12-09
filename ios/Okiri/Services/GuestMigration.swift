//
//  GuestMigration.swift
//  Okiri
//
//  Wave 5, "First open: a full, live, easy feed" (pass 3 notes, 8 December 2026): no account to
//  start. Everything a signed-out learner does is kept on this device, and when they create an
//  account (or sign in to one they already have, on this device or a second one) the device's
//  record is MIGRATED into the account — merged with whatever the account already holds, never
//  replaced by it and never pushed over it.
//
//  Where each part of a guest's record lives, and how it reaches the account (the audit):
//  - Progress (cards, concepts, answers, level, minutes, XP, practice days, bests, check-ins,
//    unlocks, lesson passes, saved scenario guides), every language's record, the vocabulary model
//    (word taps, pack answers) and the learner profile with Kiri's memory: the account snapshot row
//    (`ProgressSnapshot`). Saved clips (`savedFeedItems`) and full-lesson passes travelled only
//    inside PARKED languages' records before this wave: the active language's now travel too.
//  - Taste (what was watched, liked, skipped; the bandit; τ) per language: now in the row
//    (`feedTastes`), merged into a device's own on apply (`FeedTaste.merged`, seen lists united).
//  - The micro-pack track (packs already shown, per language): now in the row (`corePackCursors`),
//    united on apply.
//  - Follows: `FollowStore` keeps a guest's follows as pending changes; once signed in, every
//    language with pending changes is pushed and merged with the account's list
//    (`AppStore.syncFollowsAfterSignIn`).
//  - Stays on the device by design: search history (privacy), the feed's context habits, the news
//    mix it learned, telemetry's queue (it is re-stamped with the account at sign-in), caches.
//
//  The merge (`GuestRecordMerge`), pure and idempotent:
//  - per language: cards and saved clips united by id (the side with more reviews wins a shared
//    card), concepts by id with compatible proof combined, answers united, practice counters (minutes,
//    lessons, sessions, XP) ADDED, bests and unlocks united, the earliest start kept; placement:
//    the account's when it placed, else the guest's, else the side with more evidence;
//  - each guest record carries an id (`guestRecordId`); the account row lists the records already
//    folded into it (`mergedGuestRecordIds`). A record already folded in (a retry after a failed
//    upload, a relaunch mid-migration) contributes its original counters only to rows that do
//    not yet contain it. A second device's guest record has its own id and adds.
//  - vocabulary, the learner profile and taste come from the account side and are merged into the
//    device's own by `AppStore.apply(snapshot:)` (per lemma / per fact / per node), as on every apply.
//

import Foundation

// MARK: - The pure merge

nonisolated enum GuestRecordMerge {
    /// Original guest counters, saved locally until the account acknowledges the migration.
    /// A row that changed after a failed upload can still receive its guest contribution once.
    struct GuestCounters: Codable, Sendable {
        var xp: Int = 0
        var records: [String: LanguageCounters] = [:]

        init(snapshot: ProgressSnapshot) {
            xp = snapshot.xp ?? 0
            records = GuestRecordMerge.records(of: snapshot).mapValues(LanguageCounters.init)
        }
    }

    struct LanguageCounters: Codable, Sendable {
        var sessionIndex: Int
        var activityProgress: [String: Int]
        var lifetimeMinutes: [String: Int]
        var lessonMinutes: [String: Int]
        var totalLessonMinutes: Int
        var lessonsCompletedByDay: [String: Int]

        init(_ record: LanguageRecord) {
            sessionIndex = record.sessionIndex
            activityProgress = record.activityProgress
            lifetimeMinutes = record.lifetimeMinutes
            lessonMinutes = record.lessonMinutes
            totalLessonMinutes = record.totalLessonMinutes
            lessonsCompletedByDay = record.lessonsCompletedByDay
        }
    }

    /// The guest record `local` merged into the account's `account`. The result's active language
    /// is the device's (the learner is using it now); the device's vocabulary, profile and taste
    /// join on apply.
    static func merge(local: ProgressSnapshot, account: ProgressSnapshot, now: Date,
                      foldingGuest: Bool = true, guestCounters: GuestCounters? = nil) -> ProgressSnapshot {
        let guestId = foldingGuest ? local.guestRecordId : nil
        let accountIncludesGuest = guestId.map { accountIncludesGuestRecord($0, in: account) } ?? true
        let localIncludesGuest = guestId.map { (local.mergedGuestRecordIds ?? []).contains($0) } ?? true
        let folded = accountIncludesGuest || localIncludesGuest
        let contribution = localIncludesGuest && !accountIncludesGuest ? guestCounters : nil
        let localActive = activeCode(local)
        var guestRecords = records(of: local)
        var accountRecords = records(of: account)
        var merged: [String: LanguageRecord] = [:]
        for code in Set(guestRecords.keys).union(accountRecords.keys) {
            switch (guestRecords.removeValue(forKey: code), accountRecords.removeValue(forKey: code)) {
            case let (g?, a?):
                merged[code] = mergeRecord(guest: g, account: a, folded: folded,
                                           guestContribution: contribution?.records[code])
            case let (g?, nil): merged[code] = g
            case let (nil, a?): merged[code] = a
            default: break
            }
        }
        let top = merged[localActive] ?? LanguageRecord()
        var out = account
        out.schemaVersion = ProgressSnapshot.currentSchemaVersion
        out.clientUpdatedAt = max(now, local.clientUpdatedAt, account.clientUpdatedAt)
        install(top, into: &out)
        // The learner as a whole.
        out.xp = mergeCounter(account.xp ?? 0, local.xp ?? 0, folded: folded, contribution: contribution?.xp)
        out.preferences = account.preferences ?? local.preferences
        out.masteryDays = Array(Set(account.masteryDays).union(local.masteryDays)).sorted()
        out.activeLanguage = localActive
        var order: [String] = []
        for code in [localActive] + (local.learnerLanguages ?? []) + (account.learnerLanguages ?? []) + merged.keys.sorted()
            where !order.contains(code) && merged[code] != nil {
            order.append(code)
        }
        out.learnerLanguages = order
        var parked = LanguageKeyed<LanguageRecord>()
        for (code, record) in merged where code != localActive { parked[code] = record }
        out.languages = parked.languageCodes.isEmpty ? nil : parked
        // Merged on apply into the device's own (per lemma, per fact, per node).
        out.vocabulary = account.vocabulary ?? local.vocabulary
        out.learnerProfile = account.learnerProfile ?? local.learnerProfile
        out.feedTastes = account.feedTastes ?? local.feedTastes
        out.corePackCursors = mergeCursors(local.corePackCursors, account.corePackCursors)
        var ids = account.mergedGuestRecordIds ?? []
        for id in (local.mergedGuestRecordIds ?? []) + [guestId].compactMap({ $0 }) where !ids.contains(id) { ids.append(id) }
        out.mergedGuestRecordIds = ids.isEmpty ? nil : ids
        out.guestRecordId = local.guestRecordId
        return out
    }

    static func accountIncludesGuestRecord(_ id: String, in snapshot: ProgressSnapshot) -> Bool {
        // Early rows could create the account directly from a guest and carry only the writer id.
        snapshot.guestRecordId == id || (snapshot.mergedGuestRecordIds ?? []).contains(id)
    }

    /// The language a snapshot's top-level record belongs to.
    static func activeCode(_ s: ProgressSnapshot) -> String {
        let code = (s.activeLanguage ?? LanguageOffer.authoredContentLanguageCode).trimmingCharacters(in: .whitespaces).lowercased()
        return code.isEmpty ? LanguageOffer.authoredContentLanguageCode : code
    }

    /// Every language's record of a snapshot: the top-level one under its active code, the parked ones.
    static func records(of s: ProgressSnapshot) -> [String: LanguageRecord] {
        var out: [String: LanguageRecord] = [:]
        for code in s.languages?.languageCodes ?? [] { out[code] = s.languages?[code] }
        out[activeCode(s)] = topRecord(of: s)
        return out
    }

    /// The top-level record of a snapshot as a `LanguageRecord`.
    static func topRecord(of s: ProgressSnapshot) -> LanguageRecord {
        var r = LanguageRecord()
        r.gaps = s.gaps
        r.concepts = s.concepts
        r.errors = s.errors
        r.abilityTheta = s.abilityTheta
        r.latchedLevel = s.latchedLevel
        r.hasCompletedAssessment = s.hasCompletedAssessment
        r.assessedLevel = s.assessedLevel
        r.sessionIndex = s.sessionIndex
        r.activityProgress = s.activityProgress
        r.lifetimeMinutes = s.lifetimeMinutes ?? [:]
        r.lessonMinutes = s.lessonMinutes ?? [:]
        r.totalLessonMinutes = s.totalLessonMinutes ?? 0
        r.lessonsCompletedByDay = s.lessonsCompletedByDay ?? [:]
        r.gapsSinceLastLesson = s.gapsSinceLastLesson
        r.lessonsSinceCapstone = s.lessonsSinceCapstone
        r.personalBests = s.personalBests ?? [:]
        r.checkInHistory = s.checkInHistory ?? []
        r.unlockedModalities = s.unlockedModalities ?? []
        r.journeyStartedAt = s.journeyStartedAt
        r.fullLessonPasses = s.fullLessonPasses ?? [:]
        r.savedFeedItems = s.savedFeedItems ?? []
        r.savedScenarios = s.savedScenarios
        return r
    }

    /// Put a record into a snapshot's top-level fields.
    static func install(_ r: LanguageRecord, into s: inout ProgressSnapshot) {
        s.gaps = r.gaps
        s.concepts = r.concepts ?? ConceptTaxonomy.seed()
        s.errors = r.errors
        s.abilityTheta = r.abilityTheta
        s.latchedLevel = r.latchedLevel
        s.hasCompletedAssessment = r.hasCompletedAssessment
        s.assessedLevel = r.assessedLevel
        s.sessionIndex = r.sessionIndex
        s.activityProgress = r.activityProgress
        s.lifetimeMinutes = r.lifetimeMinutes
        s.lessonMinutes = r.lessonMinutes
        s.totalLessonMinutes = r.totalLessonMinutes
        s.lessonsCompletedByDay = r.lessonsCompletedByDay
        s.gapsSinceLastLesson = r.gapsSinceLastLesson
        s.lessonsSinceCapstone = r.lessonsSinceCapstone
        s.personalBests = r.personalBests
        s.checkInHistory = r.checkInHistory
        s.unlockedModalities = r.unlockedModalities.sorted()
        s.journeyStartedAt = r.journeyStartedAt
        s.fullLessonPasses = r.fullLessonPasses
        s.savedFeedItems = r.savedFeedItems
        s.savedScenarios = r.savedScenarios
    }

    /// One language's guest record merged into the account's. `folded`: the guest record is
    /// already in the account (counters take the max, never the sum).
    static func mergeRecord(guest g: LanguageRecord, account a: LanguageRecord, folded: Bool,
                            guestContribution: LanguageCounters? = nil) -> LanguageRecord {
        var r = LanguageRecord()
        r.gaps = mergeById(a.gaps, g.gaps, id: \.id) { mine, theirs in
            (theirs.reviewCount, theirs.lastReviewedAt ?? .distantPast) > (mine.reviewCount, mine.lastReviewedAt ?? .distantPast)
        }
        switch (a.concepts, g.concepts) {
        case let (ac?, gc?):
            var concepts: [Concept] = []
            var indices: [String: Int] = [:]
            for concept in ac + gc {
                if let index = indices[concept.id] {
                    concepts[index] = concepts[index].mergingEvidence(from: concept)
                } else {
                    indices[concept.id] = concepts.count
                    concepts.append(concept)
                }
            }
            r.concepts = concepts
        case let (ac?, nil): r.concepts = ac
        case let (nil, gc?): r.concepts = gc
        default: r.concepts = nil
        }
        r.errors = mergeById(a.errors, g.errors, id: \.id) { _, _ in false }
        // Placement: the account's when it placed, else the guest's, else the side with more evidence.
        let evidence = { (x: LanguageRecord) in (x.concepts ?? []).reduce(0) { $0 + $1.observationCount } }
        let primary = a.hasCompletedAssessment ? a : (g.hasCompletedAssessment ? g : (evidence(g) > evidence(a) ? g : a))
        r.abilityTheta = primary.abilityTheta
        r.latchedLevel = primary.latchedLevel
        r.hasCompletedAssessment = a.hasCompletedAssessment || g.hasCompletedAssessment
        r.assessedLevel = primary.assessedLevel
        r.displayLevel = primary.displayLevel
        r.sessionIndex = mergeCounter(a.sessionIndex, g.sessionIndex, folded: folded,
                                      contribution: guestContribution?.sessionIndex)
        r.activityProgress = mergeCounters(a.activityProgress, g.activityProgress, folded: folded,
                                           contribution: guestContribution?.activityProgress)
        r.lifetimeMinutes = mergeCounters(a.lifetimeMinutes, g.lifetimeMinutes, folded: folded,
                                          contribution: guestContribution?.lifetimeMinutes)
        r.lessonMinutes = mergeCounters(a.lessonMinutes, g.lessonMinutes, folded: folded,
                                        contribution: guestContribution?.lessonMinutes)
        r.totalLessonMinutes = mergeCounter(a.totalLessonMinutes, g.totalLessonMinutes, folded: folded,
                                            contribution: guestContribution?.totalLessonMinutes)
        r.lessonsCompletedByDay = mergeCounters(a.lessonsCompletedByDay, g.lessonsCompletedByDay, folded: folded,
                                                 contribution: guestContribution?.lessonsCompletedByDay)
        r.gapsSinceLastLesson = max(a.gapsSinceLastLesson, g.gapsSinceLastLesson)
        r.lessonsSinceCapstone = max(a.lessonsSinceCapstone, g.lessonsSinceCapstone)
        r.personalBests = a.personalBests.merging(g.personalBests) { mine, theirs in
            (theirs.accuracy, theirs.streak) > (mine.accuracy, mine.streak) ? theirs : mine
        }
        r.checkInHistory = folded ? (a.checkInHistory.count >= g.checkInHistory.count ? a.checkInHistory : g.checkInHistory)
                                  : a.checkInHistory + g.checkInHistory
        r.unlockedModalities = Array(Set(a.unlockedModalities).union(g.unlockedModalities)).sorted()
        r.metricsLog = nil   // device diagnostics, never account state
        r.journeyStartedAt = [a.journeyStartedAt, g.journeyStartedAt].compactMap { $0 }.min()
        r.fullLessonPasses = a.fullLessonPasses.merging(g.fullLessonPasses) { mine, theirs in min(mine, theirs) }
        r.savedFeedItems = mergeById(a.savedFeedItems, g.savedFeedItems, id: \.id) { _, _ in false }
        r.savedScenarios = mergeScenarios(a.savedScenarios, g.savedScenarios)
        return r
    }

    private static func mergeCounter(_ account: Int, _ local: Int, folded: Bool, contribution: Int?) -> Int {
        folded ? max(local, account + (contribution ?? 0)) : account + local
    }

    private static func mergeCounters(_ account: [String: Int], _ local: [String: Int], folded: Bool,
                                      contribution: [String: Int]?) -> [String: Int] {
        var result = account
        for key in local.keys {
            result[key] = mergeCounter(account[key] ?? 0, local[key] ?? 0, folded: folded,
                                       contribution: contribution?[key])
        }
        return result
    }

    /// `first` with `second`'s new elements appended (first's order kept); for a shared id,
    /// `prefersSecond(first's, second's)` picks the second's.
    static func mergeById<T>(_ first: [T], _ second: [T], id: (T) -> String, prefersSecond: (T, T) -> Bool) -> [T] {
        var out = first
        var index: [String: Int] = [:]
        for (i, x) in out.enumerated() where index[id(x)] == nil { index[id(x)] = i }
        for x in second {
            if let i = index[id(x)] {
                if prefersSecond(out[i], x) { out[i] = x }
            } else {
                index[id(x)] = out.count
                out.append(x)
            }
        }
        return out
    }

    /// Two saved-guide blobs united by guide id (the account's order first). A blob this build
    /// cannot read is kept as it is (the account's first): never lost, never rewritten.
    static func mergeScenarios(_ account: Data?, _ guest: Data?) -> Data? {
        guard let account else { return guest }
        guard let guest else { return account }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        guard let a = try? decoder.decode([SavedScenario].self, from: account),
              let g = try? decoder.decode([SavedScenario].self, from: guest) else { return account }
        return ScenarioStore.encoded(mergeById(a, g, id: \.id) { _, _ in false }) ?? account
    }

    /// The pack track's cursors per language: consumed packs united, the furthest ordinal per band.
    static func mergeCursors(_ a: LanguageKeyed<CoreTrackCursor>?, _ b: LanguageKeyed<CoreTrackCursor>?) -> LanguageKeyed<CoreTrackCursor>? {
        guard let a else { return b }
        guard let b else { return a }
        var out = a
        for code in b.languageCodes {
            guard let theirs = b[code] else { continue }
            guard var mine = out[code] else { out[code] = theirs; continue }
            mine.nextOrdinal = mine.nextOrdinal.merging(theirs.nextOrdinal) { max($0, $1) }
            for id in theirs.consumed where !mine.consumed.contains(id) { mine.consumed.append(id) }
            if mine.consumed.count > Tuning.packConsumedCap { mine.consumed.removeFirst(mine.consumed.count - Tuning.packConsumedCap) }
            out[code] = mine
        }
        return out
    }

    /// Whether a sign-in reconcile must MERGE rather than compare: the device's record was a guest
    /// record when it signed in to this account (`AppStore.owesGuestMerge`) and has not been synced
    /// with it since, it holds something the learner did, and so does the account's row. Otherwise the ordinary rule runs
    /// (an empty account takes the device's record; an empty device takes the account's).
    static func needsMerge(guestRecordSigningIn: Bool, local: ProgressSnapshot, account: ProgressSnapshot) -> Bool {
        guestRecordSigningIn && !local.holdsNoLearnerActivity && !account.holdsNoLearnerActivity
    }
}

// MARK: - The store's side

extension AppStore {
    /// Defaults key of this record's guest id.
    static let guestRecordIdKey = "ff.guestRecordId.v1"
    /// Defaults key of the account a guest record signed in to and still owes its merge.
    static let guestMergeOwedKey = "ff.guestMergeOwed.v1"
    /// Defaults key of the guest records folded into this record's account.
    static let mergedGuestRecordIdsKey = "ff.mergedGuestRecordIds.v1"
    private static let stagedGuestCountersKey = "ff.stagedGuestCounters.v1"

    /// This record's id as a guest record, made on first use (a new one for every new record).
    var guestRecordId: String {
        if let cached = guestRecordIdCache { return cached }
        let id = firstOpenDefaults?.string(forKey: Self.guestRecordIdKey) ?? UUID().uuidString.lowercased()
        firstOpenDefaults?.set(id, forKey: Self.guestRecordIdKey)
        guestRecordIdCache = id
        return id
    }

    /// The guest records already folded into the account this record belongs to.
    var mergedGuestRecordIds: [String] {
        if let cached = mergedGuestRecordIdsCache { return cached }
        let ids = firstOpenDefaults?.stringArray(forKey: Self.mergedGuestRecordIdsKey) ?? []
        mergedGuestRecordIdsCache = ids
        return ids
    }

    private func setMergedGuestRecordIds(_ ids: [String]) {
        mergedGuestRecordIdsCache = ids
        if ids.isEmpty { firstOpenDefaults?.removeObject(forKey: Self.mergedGuestRecordIdsKey) }
        else { firstOpenDefaults?.set(ids, forKey: Self.mergedGuestRecordIdsKey) }
    }

    /// The micro-pack track's cursors as `MicroPackService` persists them (same defaults domain).
    var corePackCursorsForAccount: LanguageKeyed<CoreTrackCursor>? {
        guard let data = firstOpenDefaults?.data(forKey: MicroPackService.cursorKey),
              let keyed = try? JSONDecoder().decode(LanguageKeyed<CoreTrackCursor>.self, from: data),
              !keyed.languageCodes.isEmpty else { return nil }
        return keyed
    }

    /// `makeSnapshot`'s wave 5 fields: the active language's saved clips and lesson passes, every
    /// language's taste and pack track, and the guest record's ids.
    func withFirstOpenFields(_ snapshot: ProgressSnapshot) -> ProgressSnapshot {
        var s = snapshot
        s.savedFeedItems = savedFeedItems
        s.fullLessonPasses = fullLessonPasses
        let tastes = allFeedTastes
        s.feedTastes = tastes.languageCodes.contains { tastes[$0] != FeedTaste() } ? tastes : nil
        s.corePackCursors = corePackCursorsForAccount
        s.guestRecordId = guestRecordId
        let merged = mergedGuestRecordIds
        s.mergedGuestRecordIds = merged.isEmpty ? nil : merged
        return s
    }

    /// `apply(snapshot:)`'s wave 5 fields. Saved clips and passes are the row's when it carries
    /// them (the row is the newer record, as for every other field; a guest merge already united
    /// both sides); taste is merged into the device's own per language (seen lists united); the
    /// pack track is united; the folded guest records are remembered.
    func applyFirstOpenFields(_ snapshot: ProgressSnapshot) {
        if let saved = snapshot.savedFeedItems { savedFeedItems = saved }
        if let passes = snapshot.fullLessonPasses { fullLessonPasses = passes }
        if let accountTastes = snapshot.feedTastes {
            var all = allFeedTastes
            for code in accountTastes.languageCodes {
                guard let theirs = accountTastes[code] else { continue }
                guard let mine = all[code] else { all[code] = theirs; continue }
                var merged = mine.merged(with: theirs)
                for id in theirs.recentlySeen where !merged.hasSeen(id) { merged.markSeen(id) }
                all[code] = merged
            }
            replaceAllFeedTastes(all)
        }
        if let cursors = GuestRecordMerge.mergeCursors(corePackCursorsForAccount, snapshot.corePackCursors),
           let data = try? JSONEncoder().encode(cursors) {
            firstOpenDefaults?.set(data, forKey: MicroPackService.cursorKey)
        }
        var ids = mergedGuestRecordIds
        for id in snapshot.mergedGuestRecordIds ?? [] where !ids.contains(id) { ids.append(id) }
        setMergedGuestRecordIds(ids)
    }

    /// A new record (a sign-out, a reset, another learner): a new guest id, nothing folded, and
    /// the account ask starts over.
    func resetFirstOpenRecord() {
        guestRecordIdCache = nil
        mergedGuestRecordIdsCache = nil
        firstOpenDefaults?.removeObject(forKey: Self.guestRecordIdKey)
        firstOpenDefaults?.removeObject(forKey: Self.mergedGuestRecordIdsKey)
        settleGuestMerge()
        signUpPromptHandle?.reset()
        if signUpPromptHandle == nil { firstOpenDefaults?.removeObject(forKey: SignUpPromptTracker.defaultsKey) }
    }

    /// Once signed in: every language whose follows changed while signed out is pushed and merged
    /// with the account's list (FE-22's sync; nothing happens for a guest).
    func syncFollowsAfterSignIn() {
        guard !isGuest else { return }
        for code in follows.lists.languageCodes where !follows.list(language: code).pendingChanges.isEmpty {
            follows.schedulePush(language: code)
        }
    }

    /// Called by `beginSession` BEFORE the account takes the device: a guest record with something
    /// in it owes this account a merge (the next reconcile merges instead of comparing).
    func noteGuestRecordSigningIn(userId: String) {
        guard isGuest, !makeSnapshot().holdsNoLearnerActivity else { return }
        guestMergeOwedCache = userId
        firstOpenDefaults?.set(userId, forKey: Self.guestMergeOwedKey)
    }

    /// Whether this device's record is a guest record that signed in to `userId` and has not been
    /// synced with that account since.
    func owesGuestMerge(to userId: String) -> Bool {
        (guestMergeOwedCache ?? firstOpenDefaults?.string(forKey: Self.guestMergeOwedKey)) == userId
    }

    func guestCountersForMerge(local: ProgressSnapshot) -> GuestRecordMerge.GuestCounters? {
        if let stagedGuestCounters { return stagedGuestCounters }
        if let data = firstOpenDefaults?.data(forKey: Self.stagedGuestCountersKey),
           let staged = try? JSONDecoder().decode(GuestRecordMerge.GuestCounters.self, from: data) {
            stagedGuestCounters = staged
            return staged
        }
        guard let id = local.guestRecordId, !(local.mergedGuestRecordIds ?? []).contains(id) else { return nil }
        let staged = GuestRecordMerge.GuestCounters(snapshot: local)
        if let data = try? JSONEncoder().encode(staged) {
            firstOpenDefaults?.set(data, forKey: Self.stagedGuestCountersKey)
        }
        stagedGuestCounters = staged
        return staged
    }

    /// Acknowledged by the account, including a guest record written into an empty account.
    func acknowledgeGuestUpload(to userId: String) {
        guard owesGuestMerge(to: userId) else { return }
        var ids = mergedGuestRecordIds
        if !ids.contains(guestRecordId) { ids.append(guestRecordId) }
        setMergedGuestRecordIds(ids)
        settleGuestMerge()
    }

    /// The account now holds this learner's migrated record.
    func settleGuestMerge() {
        guestMergeOwedCache = nil
        stagedGuestCounters = nil
        firstOpenDefaults?.removeObject(forKey: Self.guestMergeOwedKey)
        firstOpenDefaults?.removeObject(forKey: Self.stagedGuestCountersKey)
    }

    // MARK: The account ask (`SignUpPrompt.swift`)

    /// The device's account-ask state, made on first use.
    var signUpPrompt: SignUpPromptTracker {
        if let handle = signUpPromptHandle { return handle }
        let made = SignUpPromptTracker(defaults: firstOpenDefaults)
        signUpPromptHandle = made
        return made
    }

    /// The feed appeared (time away never counts as scrolling).
    func feedAppearedForSignUpPrompt(now: Date = Date()) {
        guard isGuest else { return }
        signUpPrompt.feedBecameActive(at: now)
    }

    /// A card changed in the feed: active scrolling accrues, and the ask goes up when it is due.
    func noteFeedActivity(now: Date = Date()) {
        guard isGuest, !needsAccount else { return }
        if signUpPrompt.feedActivity(at: now, isGuest: isGuest) {
            raiseAccountPrompt()
            signUpPrompt.shown(at: now)
        }
    }
}
