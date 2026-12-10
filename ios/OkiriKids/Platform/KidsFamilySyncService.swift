//
//  KidsFamilySyncService.swift
//  OkiriKids
//
//  The parent sync (docs/okiri-kids-spec.md §5.9): sign a parent in, link this device to the family,
//  pair another device with a code, and keep the family's children, the parent's controls and the
//  counts-only progress in step with our backend, plus this week's content pack. Every call here is
//  reachable only from the parent area (behind the parental gate) or from the app coming to the
//  foreground once a link exists. Off entirely until a parent signs in or pairs.
//
//  Rules: child data never goes anywhere but our own backend; what goes is listed in
//  Engine/KidsFamilySync.swift. The server wins on controls it has changed (a parent edited them
//  elsewhere); this device wins on the children's details. Problems are shown to the parent only.
//

import Foundation
import Observation

@Observable
final class KidsFamilySyncService {
    // MARK: State the parent area reads

    private(set) var parentEmail: String?
    private(set) var isSignedIn = false
    private(set) var isBusy = false
    /// The current problem in parent words, or nil.
    private(set) var problem: String?
    private(set) var devices: [KidsServerDevice] = []
    /// A code made for another device, until it expires.
    private(set) var pairingCode: (code: String, expiresAt: Date)?
    /// The email a code was sent to, while the parent types it.
    private(set) var pendingEmail: String?

    @ObservationIgnored private unowned let model: KidsAppModel
    @ObservationIgnored private let client = KidsBackendClient()
    @ObservationIgnored private var sessionCache: KidsParentSession?
    @ObservationIgnored private var syncTask: Task<Void, Never>?

    init(model: KidsAppModel) {
        self.model = model
        sessionCache = KidsKeychain.read(.parentSession, as: KidsParentSession.self)
        isSignedIn = sessionCache != nil
        parentEmail = sessionCache?.email
    }

    // MARK: Derived

    var isDeviceLinked: Bool { model.link.deviceLinked && KidsKeychain.readString(.deviceToken) != nil }
    var isLinked: Bool { isSignedIn || isDeviceLinked }
    var lastSyncAt: Date? { model.link.lastSyncAt }

    // MARK: Parent sign-in

    func sendCode(to email: String) async -> Bool {
        let address = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard address.contains("@"), address.count <= 254 else {
            problem = "Please enter an email address."
            return false
        }
        return await busy {
            try await self.client.requestEmailCode(email: address)
            self.pendingEmail = address
        }
    }

    func verify(code: String) async -> Bool {
        guard let email = pendingEmail else { return false }
        return await busy {
            let session = try await self.client.verifyEmailCode(email: email, code: code)
            self.store(session)
            self.pendingEmail = nil
        }
    }

    func cancelSignIn() { pendingEmail = nil }

    func signOut() async {
        if let s = sessionCache { await client.signOut(s) }
        sessionCache = nil
        KidsKeychain.delete(.parentSession)
        isSignedIn = false
        parentEmail = nil
        devices = []
        pairingCode = nil
    }

    private func store(_ session: KidsParentSession) {
        sessionCache = session
        KidsKeychain.write(.parentSession, value: session)
        isSignedIn = true
        parentEmail = session.email
    }

    /// A fresh parent token, refreshing the session when it is about to expire. Nil when signed out.
    private func parentToken() async throws -> String? {
        guard var s = sessionCache else { return nil }
        if s.needsRefresh(at: model.now()) {
            s = try await client.refresh(s)
            store(s)
        }
        return s.accessToken
    }

    // MARK: Linking devices

    /// Links THIS device to the signed-in parent's family: a code is made and claimed in one go.
    func linkThisDevice() async -> Bool {
        await busy {
            guard let token = try await self.parentToken() else { throw KidsBackendError(status: 401, code: "sign_in_required") }
            let made = try await self.client.parent("create_pairing_code", token: token, as: PairingCodeResponse.self)
            let claim = try await self.client.claim(code: made.code)
            self.adoptClaim(claim)
        }
    }

    /// A code for another device; the parent reads it out, it works once and for 10 minutes.
    func makePairingCode() async -> Bool {
        await busy {
            guard let token = try await self.parentToken() else { throw KidsBackendError(status: 401, code: "sign_in_required") }
            let made = try await self.client.parent("create_pairing_code", token: token, as: PairingCodeResponse.self)
            self.pairingCode = (made.code, made.expiresAt)
        }
    }

    /// Pairs this device with a code made on another device (no parent sign-in needed here).
    func pair(code typed: String) async -> Bool {
        guard let code = KidsPairingCode.normalize(typed) else {
            problem = "A code has 8 letters and numbers, like ABCD-EFGH."
            return false
        }
        return await busy {
            let claim = try await self.client.claim(code: code)
            self.adoptClaim(claim)
        }
    }

    private func adoptClaim(_ claim: ClaimResponse) {
        KidsKeychain.writeString(.deviceToken, claim.deviceToken)
        let now = model.now()
        model.updateLink { link in
            link.familyId = claim.familyId
            link.deviceLinked = true
            link.pairedAt = now
            link.lastProblem = nil
        }
        model.adopt(KidsProfileSync.toAdopt(local: model.profiles, server: claim.profiles, createdAt: now))
    }

    /// Forgets this device's family token. The parent can also remove it under Devices.
    func unlinkThisDevice() {
        KidsKeychain.delete(.deviceToken)
        model.updateLink { link in
            link.deviceLinked = false
            link.pairedAt = nil
            link.appliedControlsVersion = [:]
            link.packs = [:]
        }
        model.dropCachedPacks()
    }

    func refreshDevices() async {
        _ = await busy {
            guard let token = try await self.parentToken() else { return }
            self.devices = try await self.client.parent("list_devices", token: token, as: DevicesResponse.self).devices
        }
    }

    func revoke(_ device: KidsServerDevice) async {
        _ = await busy {
            guard let token = try await self.parentToken() else { return }
            _ = try await self.client.parent("revoke_device", token: token, body: ["deviceId": device.id.uuidString.lowercased()],
                                             as: KidsBackendClient.Empty.self)
            self.devices.removeAll { $0.id == device.id }
        }
    }

    /// Deletes the whole family on the server (every child, control, count and device), then forgets
    /// the parent session and the device token here. The caller wipes the device's own data.
    func deleteFamilyEverywhere() async -> Bool {
        let ok = await busy {
            if let token = try await self.parentToken() {
                _ = try await self.client.parent("delete_family", token: token, as: KidsBackendClient.Empty.self)
            }
        }
        if ok {
            await signOut()
            KidsKeychain.delete(.deviceToken)
        }
        return ok
    }

    /// Everything the keychain holds for the family, for "delete all data on this device".
    func forgetCredentials() {
        sessionCache = nil
        KidsKeychain.delete(.parentSession)
        KidsKeychain.delete(.deviceToken)
        isSignedIn = false
        parentEmail = nil
        devices = []
        pairingCode = nil
        pendingEmail = nil
    }

    // MARK: Sync

    /// Syncs when a link exists and the last sync is older than `KidsTuning.syncMinInterval` (or `force`).
    func syncIfDue(force: Bool = false) {
        guard isLinked, syncTask == nil else { return }
        if !force, let last = model.link.lastSyncAt, model.now().timeIntervalSince(last) < KidsTuning.syncMinInterval { return }
        syncTask = Task { @MainActor [weak self] in
            await self?.sync()
            self?.syncTask = nil
        }
    }

    /// One full sync: the parent half (children, controls) then the device half (controls, pack, counts).
    func sync() async {
        guard isLinked else { return }
        isBusy = true
        defer { isBusy = false }
        var failure: KidsBackendError?
        do {
            try await syncAsParent()
            try await syncAsDevice()
        } catch let error as KidsBackendError {
            failure = error
        } catch {
            failure = .badResponse
        }
        if let failure {
            if failure.isSignInRequired, isSignedIn {
                sessionCache = nil
                KidsKeychain.delete(.parentSession)
                isSignedIn = false
            }
            if failure.isDeviceRequired { unlinkThisDevice() }
            problem = failure.parentMessage
            model.updateLink { $0.lastProblem = failure.parentMessage }
        } else {
            problem = nil
            let now = model.now()
            model.updateLink { link in
                link.lastSyncAt = now
                link.lastProblem = nil
            }
        }
    }

    private func syncAsParent() async throws {
        guard let token = try await parentToken() else { return }
        let now = model.now()
        // Children the parent deleted here are deleted there first.
        for id in model.link.pendingProfileDeletions {
            _ = try await client.parent("delete_profile", token: token, body: ["profileId": id.lowercased()], as: KidsBackendClient.Empty.self)
            model.updateLink { $0.pendingProfileDeletions.removeAll { $0 == id } }
        }
        let listed = try await client.parent("list_profiles", token: token, as: ProfilesResponse.self)
        model.updateLink { $0.familyId = listed.familyId }
        let zone = TimeZone.current.identifier
        if listed.timeZone != zone {
            _ = try await client.parent("set_time_zone", token: token, body: ["timeZone": zone], as: KidsBackendClient.Empty.self)
        }
        for p in KidsProfileSync.toCreate(local: model.profiles, server: listed.profiles) {
            let row = KidsServerProfile(p)
            _ = try await client.parent("create_profile", token: token, body: [
                "profileId": p.id.uuidString.lowercased(), "nickname": row.nickname, "avatar": row.avatar,
                "band": row.band.rawValue, "language": row.language, "noticeVersion": KidsTuning.parentNoticeVersion,
            ], as: ProfileResponse.self)
        }
        for p in KidsProfileSync.toUpdate(local: model.profiles, server: listed.profiles) {
            let row = KidsServerProfile(p)
            _ = try await client.parent("update_profile", token: token, body: [
                "profileId": p.id.uuidString.lowercased(), "nickname": row.nickname, "avatar": row.avatar,
                "band": row.band.rawValue, "language": row.language,
            ], as: ProfileResponse.self)
        }
        model.adopt(KidsProfileSync.toAdopt(local: model.profiles, server: listed.profiles, createdAt: now))
        // Controls: the server's newer version is applied here; otherwise this device's are pushed.
        for record in model.family.records {
            let id = record.id
            let read = try await client.parent("get_controls", token: token, body: ["profileId": id.uuidString.lowercased()], as: ControlsResponse.self)
            let applied = model.link.appliedVersion(for: id)
            if read.snapshot.version > applied {
                model.applyServerControls(read.snapshot, for: id)
            } else if !KidsControlsSync.settingsMatch(read.snapshot.settings, record.controls) {
                let changes = try JSONSerialization.jsonObject(with: JSONEncoder().encode(KidsControlsSync.changes(from: record.controls)))
                do {
                    let set = try await client.parent("set_controls", token: token, body: [
                        "profileId": id.uuidString.lowercased(), "expectedVersion": read.snapshot.version,
                        "authorityVersion": read.authorityVersion, "changes": changes,
                    ], as: ControlsResponse.self)
                    model.updateLink { $0.setAppliedVersion(set.snapshot.version, for: id) }
                } catch let error as KidsBackendError where error.code == "version_conflict" {
                    let again = try await client.parent("get_controls", token: token, body: ["profileId": id.uuidString.lowercased()], as: ControlsResponse.self)
                    model.applyServerControls(again.snapshot, for: id)
                }
            } else {
                model.updateLink { $0.setAppliedVersion(read.snapshot.version, for: id) }
            }
        }
    }

    private func syncAsDevice() async throws {
        guard model.link.deviceLinked, let token = KidsKeychain.readString(.deviceToken) else { return }
        let now = model.now()
        let today = model.today
        if !isSignedIn {
            // No parent here: children added to the family elsewhere still appear on this device.
            let listed = try await client.device("device_profiles", token: token, as: ProfilesResponse.self)
            model.adopt(KidsProfileSync.toAdopt(local: model.profiles, server: listed.profiles, createdAt: now))
        }
        var fetchedLanguages: Set<String> = []
        for record in model.family.records {
            let id = record.id
            let snapshot: KidsDeviceSnapshot
            do {
                snapshot = try await client.device("device_sync", token: token, body: ["profileId": id.uuidString.lowercased()], as: KidsDeviceSnapshot.self)
            } catch let error as KidsBackendError where error.status == 403 {
                continue // a child not (yet) in this family on the server; the parent half creates it
            }
            if snapshot.controls.version > model.link.appliedVersion(for: id) {
                model.applyServerControls(snapshot.controls, for: id)
            }
            // This week's pack for the child's language, once per language.
            let language = record.profile.language
            if !fetchedLanguages.contains(language) {
                let current = model.link.packs[language]?.revision ?? KidsAppModel.bundledPack(language)?.packVersion
                if let item = KidsPackSync.itemToFetch(items: snapshot.pack.items, language: language, current: current) {
                    let data = try await client.deviceAsset(token: token, profileId: id, itemId: item.id, revision: item.revision)
                    let entry = KidsPackCacheEntry(revision: item.revision, fileName: KidsPackSync.fileName(language: language),
                                                   fetchedAt: now, expiresAt: KidsPackSync.lease(item: item, snapshot: snapshot, fetchedAt: now))
                    model.installPack(data, language: language, entry: entry)
                    fetchedLanguages.insert(language)
                }
            }
            let days = KidsProgressSync.days(for: record, today: today, calendar: model.calendar)
            if !days.isEmpty {
                let json = try JSONSerialization.jsonObject(with: JSONEncoder().encode(days))
                _ = try await client.device("device_progress", token: token, body: ["profileId": id.uuidString.lowercased(), "days": json],
                                            as: ProgressResponse.self)
            }
        }
    }

    // MARK: Helpers

    /// Runs `work` with the busy flag on; a backend problem becomes `problem` and returns false.
    private func busy(_ work: @escaping @MainActor () async throws -> Void) async -> Bool {
        isBusy = true
        defer { isBusy = false }
        do {
            try await work()
            problem = nil
            return true
        } catch let error as KidsBackendError {
            if error.isSignInRequired, isSignedIn {
                sessionCache = nil
                KidsKeychain.delete(.parentSession)
                isSignedIn = false
            }
            problem = error.parentMessage
            return false
        } catch {
            problem = KidsBackendError.badResponse.parentMessage
            return false
        }
    }
}
