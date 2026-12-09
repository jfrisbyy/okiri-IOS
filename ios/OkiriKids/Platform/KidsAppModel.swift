//
//  KidsAppModel.swift
//  OkiriKids
//
//  The one @Observable store the Kids views read (docs/okiri-kids-v1-build.md §2). It glues the
//  view-free engine (Engine/) to the device: the content pack in the bundle, the family state in
//  Application Support (on this device only), the session clock, audio and on-device speech.
//
//  Nothing here talks to the network. Parent sync (the `kids` function) is a later, parent-only step.
//

import Foundation
import Observation

@Observable
final class KidsAppModel {
    // MARK: Published state (views read these)

    private(set) var family: KidsFamilyState = .empty
    private(set) var pack: KidsContentPack?
    /// The child playing now; nil on the profile picker.
    private(set) var activeProfileId: UUID?
    /// Today's session for the active child.
    private(set) var session: KidsSession?
    /// The newest sticker, for the celebration card; cleared by `dismissSticker()`.
    private(set) var newSticker: KidsSticker?
    /// Set when a content pack could not load (a build problem; the parent area shows it).
    private(set) var loadProblem: String?
    /// Learn-together (spec §5.7): set only from the parent area, kept in memory only, ended when the
    /// child leaves the adventure or a grown-up ends it behind the gate.
    private(set) var together: KidsTogetherSession?

    let audio = KidsAudio()
    let speech = KidsSpeech()

    // MARK: Dependencies

    @ObservationIgnored private let store: KidsStateStore
    @ObservationIgnored var calendar: Calendar = .current
    @ObservationIgnored var now: () -> Date = Date.init
    @ObservationIgnored private var ticker: Timer?
    @ObservationIgnored private var tickPaused = true

    init(store: KidsStateStore = KidsAppModel.defaultStore()) {
        self.store = store
        family = (try? store.load()) ?? .empty
        family.applyRetention(today: now(), calendar: calendar)
        persist()
    }

    static func defaultStore() -> KidsStateStore {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        return JSONFileKidsStateStore(url: base.appendingPathComponent("OkiriKids/family.json"))
    }

    // MARK: Derived

    var today: String { KidsDay.key(for: now(), calendar: calendar) }
    var profiles: [KidProfile] { family.profiles }
    var activeRecord: KidsProfileRecord? { activeProfileId.flatMap { family.record(for: $0) } }
    var activeProfile: KidProfile? { activeRecord?.profile }
    var hasPin: Bool { family.pinHash != nil }
    /// The pack filtered to the active child's band.
    var fittingPack: KidsContentPack? {
        guard let pack, let band = activeProfile?.band else { return pack }
        return pack.fitting(band)
    }
    var currentStep: AdventureStep? { session?.currentStep }
    /// The game seed for a step: same child + day + step → the same game.
    func seed(for step: AdventureStep) -> UInt64 {
        KidsSeed.step(step, profileId: activeProfileId ?? UUID(), day: today)
    }
    func foxLine(_ id: String) -> KidsFoxLine? { pack?.foxLine(id: id) }

    // MARK: Content

    func loadPack(language: String) {
        guard pack?.language != language else { return }
        guard let url = Bundle.main.url(forResource: "KidsContent-\(language)", withExtension: "json") else {
            loadProblem = "No content for \(language) in this build."
            return
        }
        do {
            pack = try KidsContentLoader.load(contentsOf: url)
            loadProblem = nil
        } catch {
            loadProblem = "The \(language) content didn't load: \(error)"
        }
    }

    // MARK: Children (the profile picker never asks the child anything)

    func choose(_ profileId: UUID) {
        guard let record = family.record(for: profileId) else { return }
        activeProfileId = profileId
        family.activeProfileId = profileId
        loadPack(language: record.profile.language)
        startSession()
    }

    func leaveToPicker() {
        pauseClock()
        audio.stop()
        speech.stop()
        session = nil
        activeProfileId = nil
        together = nil
        persist()
    }

    // MARK: Today's adventure

    func startSession() {
        guard let id = activeProfileId, let pack, let record = family.record(for: id) else { return }
        let day = today
        guard let adventure = try? family.adventure(for: id, day: day, pack: pack) else { return }
        let refreshed = family.record(for: id) ?? record
        var s = KidsSession(adventure: adventure, controls: refreshed.controls,
                            secondsUsedToday: refreshed.secondsPlayed(on: day),
                            completedStepIds: refreshed.completedStepIds)
        s.start(at: now(), calendar: calendar)
        session = s
        persist()
        if case .playing = s.phase { resumeClock() }
    }

    /// The child finished a game. `evidence` is what the game produced (may be empty for practice).
    func completeStep(evidence: [KidsEvidence]) {
        guard let id = activeProfileId, var s = session, let step = s.currentStep else { return }
        let day = today
        try? family.record(evidence, for: id)
        try? family.markStepCompleted(step.id, for: id)
        try? family.update(id) { r in
            KidsRewards.markPlayed(&r.rewards, day: day)
            if step.kind == .singAlong, let rhymeId = step.rhymeId,
               let sticker = KidsRewards.learnSong(&r.rewards, rhymeId: rhymeId, day: day) {
                self.newSticker = sticker
            }
            if step.kind == .story, let rhymeId = step.rhymeId,
               let sticker = KidsRewards.finishStory(&r.rewards, rhymeId: rhymeId, day: day) {
                self.newSticker = sticker
            }
        }
        s.completeCurrentStep(at: now(), calendar: calendar)
        if s.sleepReason == .adventureDone {
            try? family.update(id) { r in
                if let sticker = KidsRewards.finishAdventure(&r.rewards, day: day) { self.newSticker = sticker }
            }
        }
        session = s
        if s.isAsleep { pauseClock() }
        persist()
    }

    func dismissSticker() { newSticker = nil }

    /// Parent granted extra play (call only after the parental gate).
    func grantExtraPlay() {
        guard var s = session else { return }
        if s.grantExtraPlay(at: now(), calendar: calendar) {
            session = s
            resumeClock()
        }
    }

    // MARK: Play clock (counts only while a game is on screen and the app is active)

    func resumeClock() {
        tickPaused = false
        guard ticker == nil else { return }
        let t = Timer(timeInterval: Double(KidsAppModel.tickSeconds), repeats: true) { [weak self] _ in
            Task { @MainActor in self?.tick() }
        }
        RunLoop.main.add(t, forMode: .common)
        ticker = t
    }

    func pauseClock() {
        tickPaused = true
        ticker?.invalidate()
        ticker = nil
    }

    private static let tickSeconds = 5

    private func tick() {
        guard !tickPaused, let id = activeProfileId, var s = session, case .playing = s.phase else { return }
        let secs = KidsAppModel.tickSeconds
        s.tick(seconds: secs, at: now(), calendar: calendar)
        try? family.addActiveSeconds(secs, day: today, for: id, calendar: calendar)
        session = s
        if s.isAsleep {
            pauseClock()
            audio.stop()
            speech.stop()
        }
        persist()
    }

    // MARK: Parent area (every call below is only reachable behind the parental gate)

    func setPin(_ pin: String) -> Bool {
        guard let hash = KidsPin.make(pin) else { return false }
        family.pinHash = hash
        persist()
        return true
    }

    func removePin() {
        family.pinHash = nil
        persist()
    }

    func verifyPin(_ pin: String) -> Bool {
        guard let hash = family.pinHash else { return false }
        return KidsPin.verify(pin, against: hash)
    }

    @discardableResult
    func addChild(nickname: String, avatar: String, band: KidsAgeBand, language: String) -> Bool {
        let name = String(nickname.trimmingCharacters(in: .whitespacesAndNewlines).prefix(24))
        guard !name.isEmpty else { return false }
        let profile = KidProfile(id: UUID(), nickname: name, avatar: avatar, band: band,
                                 language: language, createdAt: now())
        do { try family.addProfile(profile) } catch { return false }
        persist()
        return true
    }

    func updateChild(_ profile: KidProfile) {
        try? family.updateProfile(profile)
        persist()
    }

    func setControls(_ controls: KidsControls, for id: UUID) {
        try? family.setControls(controls.clamped, for: id)
        if id == activeProfileId, var s = session {
            s.controls = controls.clamped
            session = s
        }
        persist()
    }

    /// Deletes one child's profile and every bit of their progress on this device.
    func deleteChild(_ id: UUID) {
        if id == activeProfileId { leaveToPicker() }
        family.removeProfile(id: id)
        persist()
    }

    /// Deletes everything Okiri Kids keeps on this device.
    func deleteAllData() {
        leaveToPicker()
        family = .empty
        persist()
    }

    // MARK: Learn together (parent area only; nothing is recorded about the grown-up)

    var isLearningTogether: Bool { together != nil && together?.profileId == activeProfileId }

    /// "Play together" for a child: switches to that child if needed and turns the session flag on.
    /// Only the start is counted (for "played together N times this week").
    func startPlayingTogether(_ id: UUID) {
        guard family.record(for: id) != nil else { return }
        let day = today
        let switching = activeProfileId != id
        if switching { leaveToPicker() }
        together = KidsTogetherSession(profileId: id, day: day)
        try? family.update(id) { KidsLearnTogether.noteStarted(&$0.togetherStarts, day: day) }
        persist()
        if switching { choose(id) }
    }

    /// A grown-up ends learn-together (behind the gate); the child carries on alone.
    func endPlayingTogether() {
        together = nil
    }

    func setSpeaksLanguageAtHome(_ on: Bool, for id: UUID) {
        guard var c = family.record(for: id)?.controls else { return }
        c.heritageAtHome = on
        setControls(c, for: id)
    }

    func timesPlayedTogetherThisWeek(_ id: UUID) -> Int {
        KidsLearnTogether.timesThisWeek(family.record(for: id)?.togetherStarts, today: now(), calendar: calendar)
    }

    func summary(for id: UUID) -> ParentSummary? {
        guard let record = family.record(for: id) else { return nil }
        let p = (pack?.language == record.profile.language) ? pack : Self.bundledPack(record.profile.language)
        return ParentSummary.make(record: record, pack: p, today: now(), calendar: calendar)
    }

    static func bundledPack(_ language: String) -> KidsContentPack? {
        guard let url = Bundle.main.url(forResource: "KidsContent-\(language)", withExtension: "json") else { return nil }
        return try? KidsContentLoader.load(contentsOf: url)
    }

    /// Languages with a bundled pack.
    static var availableLanguages: [(code: String, name: String)] {
        ["fr"].compactMap { code in bundledPack(code).map { (code, $0.languageName) } }
    }

    // MARK: Persistence

    private func persist() {
        try? store.save(family)
    }
}
