//
//  AccountDeletion.swift
//  Okiri
//
//  Account deletion in the app (App Store 5.1.1(v); docs/app-store-submission-kit.md §5.5, package AS-1b),
//  and a guest's "Delete my data".
//
//  The rules this file keeps:
//  - the sheet says what goes, what stays and how long it takes; a subscriber is told that billing
//    continues through Apple and is offered "Manage subscription", but may delete without cancelling;
//  - one confirmation, no typing test (Apple: never "unnecessarily difficult");
//  - a Sign in with Apple learner gets the Apple sheet once more so the server can revoke the token;
//    cancelling it still deletes (without revocation);
//  - NOTHING on the device is wiped until the server confirms. Offline or a failure: "Nothing was
//    deleted. Try again.";
//  - after the server confirms: the device record, caches and telemetry queue go, the install id is
//    replaced, the session ends on this device without the backup upload, and the app lands on the
//    first screen.
//
//  View-free: the flow is a small observable state machine over a transport protocol, so the Linux
//  harness tests it with a stub (AccountDeletionTests). `DeleteAccountSheet` only draws it.
//

import Foundation
import Observation

nonisolated enum AccountDeletionScope: String, Sendable {
    case account, recordings
}

/// The server's answer to a deletion it accepted.
nonisolated struct AccountDeletionReceipt: Equatable, Sendable {
    enum Status: String, Sendable { case deleted, finishing }
    let status: Status
    /// 0 when everything is gone; otherwise the days within which the last steps finish.
    let completesWithinDays: Int

    static let immediate = AccountDeletionReceipt(status: .deleted, completesWithinDays: 0)
}

/// Why a deletion did not happen. In every case nothing was deleted, on the server or here.
nonisolated enum AccountDeletionFailure: Error, Equatable, Sendable {
    case offline
    case rateLimited
    case signedOut
    case unavailable
}

/// The two deletion calls.
nonisolated protocol AccountDeletionTransport: Sendable {
    func deleteAccount(scope: AccountDeletionScope, appleAuthorizationCode: String?) async -> Result<AccountDeletionReceipt, AccountDeletionFailure>
    func deleteInstallData(installId: String) async -> Result<AccountDeletionReceipt, AccountDeletionFailure>
}

/// The wire (`delete-account`, `delete-install-data`; backend/supabase/functions/_shared/account_deletion.ts).
nonisolated enum AccountDeletionWire {
    static func accountBody(scope: AccountDeletionScope, appleAuthorizationCode: String?) -> [String: Any] {
        var body: [String: Any] = ["scope": scope.rawValue]
        if let code = appleAuthorizationCode, !code.isEmpty { body["appleAuthorizationCode"] = code }
        return body
    }

    static func installBody(installId: String) -> [String: Any] {
        ["installId": installId.lowercased()]
    }

    /// A status code that is not a success.
    static func failure(statusCode: Int) -> AccountDeletionFailure {
        switch statusCode {
        case 401: return .signedOut
        case 429: return .rateLimited
        default: return .unavailable
        }
    }

    /// The receipt in a 200 answer, or the failure the status code means.
    static func receipt(statusCode: Int, data: Data) -> Result<AccountDeletionReceipt, AccountDeletionFailure> {
        guard statusCode == 200 else { return .failure(failure(statusCode: statusCode)) }
        guard let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any],
              let raw = json["status"] as? String, let status = AccountDeletionReceipt.Status(rawValue: raw) else {
            return .failure(.unavailable)
        }
        let days = (json["completesWithinDays"] as? Int) ?? (status == .deleted ? 0 : Tuning.deleteAccountFinishingDays)
        return .success(AccountDeletionReceipt(status: status, completesWithinDays: max(0, days)))
    }

    /// A thrown URLSession error: a missing connection reads as offline.
    static func failure(_ error: Error) -> AccountDeletionFailure {
        let ns = error as NSError
        if ns.domain == NSURLErrorDomain,
           [NSURLErrorNotConnectedToInternet, NSURLErrorNetworkConnectionLost, NSURLErrorCannotFindHost,
            NSURLErrorCannotConnectToHost, NSURLErrorTimedOut, NSURLErrorDataNotAllowed].contains(ns.code) {
            return .offline
        }
        return .unavailable
    }
}

/// The live calls, through the project's Edge Functions.
nonisolated struct LiveAccountDeletionTransport: AccountDeletionTransport {
    func deleteAccount(scope: AccountDeletionScope, appleAuthorizationCode: String?) async -> Result<AccountDeletionReceipt, AccountDeletionFailure> {
        guard ProxyClient.isAvailable else { return .failure(.unavailable) }
        guard let request = await ProxyClient.post(Tuning.deleteAccountFunction,
                                                   json: AccountDeletionWire.accountBody(scope: scope, appleAuthorizationCode: appleAuthorizationCode),
                                                   timeout: Tuning.deleteAccountTimeout) else { return .failure(.signedOut) }
        return await send(request)
    }

    /// Anonymous: a guest has no session; the random install id is the proof.
    func deleteInstallData(installId: String) async -> Result<AccountDeletionReceipt, AccountDeletionFailure> {
        guard ProxyClient.isAvailable, let url = ProxyClient.functionURL(Tuning.deleteInstallDataFunction),
              let body = try? JSONSerialization.data(withJSONObject: AccountDeletionWire.installBody(installId: installId)) else {
            return .failure(.unavailable)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = Tuning.deleteAccountTimeout
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(OkiriBackend.key.trimmingCharacters(in: .whitespacesAndNewlines), forHTTPHeaderField: "apikey")
        request.httpBody = body
        return await send(request)
    }

    private func send(_ request: URLRequest) async -> Result<AccountDeletionReceipt, AccountDeletionFailure> {
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            return AccountDeletionWire.receipt(statusCode: status, data: data)
        } catch {
            return .failure(AccountDeletionWire.failure(error))
        }
    }
}

/// The sheet's words (English UI copy).
nonisolated enum AccountDeletionCopy {
    static let accountTitle = "Delete your account"
    static let guestTitle = "Delete my data"
    static let accountGoes = [
        "Your account and sign-in",
        "Your progress, words, skills and level",
        "Your Kiri and scene history, follows and saved items on our servers",
        "The private speaking journals on this device",
        "Any recordings we kept, and your usage data",
    ]
    static let guestGoes = [
        "Your progress, words and saved items on this device",
        "The private speaking journals on this device",
        "The usage data this device sent us",
    ]
    static let stays = "What stays: anonymous statistics that can't be linked to you, and Apple's own record of any purchase."
    static let timing = "It happens right away. A few last steps can take up to \(Tuning.deleteAccountFinishingDays) days, and we'll tell you if they do."
    static let subscriptionNote = "If you subscribed through the App Store, Apple keeps billing you until you cancel. Deleting your account doesn't cancel it."
    static let manageSubscription = "Manage subscription"
    static let appleNote = "You signed in with Apple: Apple will ask you to confirm once more, so we can disconnect Okiri from your Apple ID."
    static let deleteButton = "Delete account"
    static let guestDeleteButton = "Delete my data"
    static let confirmTitle = "Delete account permanently?"
    static let guestConfirmTitle = "Delete your data permanently?"
    static let confirmMessage = "This can't be undone."
    static let confirmAction = "Delete"
    static let working = "Deleting…"
    static let failed = "Couldn't reach Okiri. Nothing was deleted. Try again."
    static let rateLimited = "Too many tries just now. Nothing was deleted. Try again in an hour."

    static func done(_ receipt: AccountDeletionReceipt, guest: Bool) -> String {
        if guest { return "Your data has been deleted." }
        switch receipt.status {
        case .deleted: return "Your account has been deleted."
        case .finishing: return "Your account has been deleted. The last steps finish within \(receipt.completesWithinDays) days."
        }
    }

    static func message(for failure: AccountDeletionFailure) -> String {
        failure == .rateLimited ? rateLimited : failed
    }
}

/// The deletion sheet's state machine.
@MainActor
@Observable
final class AccountDeletionFlow {
    enum Step: Equatable {
        case review
        case confirm
        case working
        case done(AccountDeletionReceipt)
        case failed(AccountDeletionFailure)
    }

    let isGuest: Bool
    let usesSignInWithApple: Bool
    /// Whether the learner has an App Store subscription: nil while the device cannot tell (the note shows).
    let hasStoreSubscription: Bool?
    private(set) var step: Step = .review
    /// True once the device has been wiped (only ever after the server confirmed).
    private(set) var didWipeDevice = false
    /// The local journal lives outside the ordinary app caches. Retry a failed erase
    /// under its original owner even after the guest record or account has been reset.
    private(set) var pendingJournalOwner: String?

    /// False in the all-open launch build: there are no products, so no learner can be a subscriber.
    let storeSellsSubscriptions: Bool

    init(isGuest: Bool, usesSignInWithApple: Bool, hasStoreSubscription: Bool?,
         storeSellsSubscriptions: Bool = !Tuning.paywallAllOpen) {
        self.isGuest = isGuest
        self.storeSellsSubscriptions = storeSellsSubscriptions
        self.usesSignInWithApple = usesSignInWithApple
        self.hasStoreSubscription = hasStoreSubscription
    }

    var title: String { isGuest ? AccountDeletionCopy.guestTitle : AccountDeletionCopy.accountTitle }
    var whatGoes: [String] { isGuest ? AccountDeletionCopy.guestGoes : AccountDeletionCopy.accountGoes }
    var deleteButton: String { isGuest ? AccountDeletionCopy.guestDeleteButton : AccountDeletionCopy.deleteButton }
    var confirmTitle: String { isGuest ? AccountDeletionCopy.guestConfirmTitle : AccountDeletionCopy.confirmTitle }
    /// A subscriber (or a learner the device cannot rule out) is told billing continues through Apple. Never in a
    /// build that sells nothing (store review: no subscription copy in an all-open app).
    var showsSubscriptionNote: Bool { !isGuest && storeSellsSubscriptions && hasStoreSubscription != false }
    /// After confirming, a Sign in with Apple learner sees the Apple sheet once more.
    var needsAppleReauthorization: Bool { !isGuest && usesSignInWithApple }
    var isWorking: Bool { step == .working }

    /// "Delete account": the one confirmation.
    func requestConfirmation() {
        guard !isWorking else { return }
        step = .confirm
    }

    func cancelConfirmation() {
        if step == .confirm { step = .review }
    }

    nonisolated private static func eraseLocalJournals(_ owner: String) async throws {
        try await SpeakArchive.shared.deleteAll(ownerID: owner)
    }

    /// Runs the deletion. `appleCode` is nil for a non-Apple account or a learner who cancelled the
    /// Apple sheet (deletion goes ahead without revocation). `wipeDevice` runs only after the server
    /// confirmed, never before and never on a failure.
    func delete(appleCode: String?, installId: String, transport: AccountDeletionTransport,
                journalOwner: String? = nil,
                eraseJournals: (String) async throws -> Void = AccountDeletionFlow.eraseLocalJournals,
                wipeDevice: () async -> Void) async {
        guard !isWorking, !didWipeDevice else { return }
        step = .working
        let result = isGuest
            ? await transport.deleteInstallData(installId: installId)
            : await transport.deleteAccount(scope: .account, appleAuthorizationCode: appleCode)
        switch result {
        case .success(let receipt):
            await wipeDevice()
            didWipeDevice = true
            pendingJournalOwner = journalOwner
            await retryJournalDeletion(eraseJournals: eraseJournals)
            step = .done(receipt)
        case .failure(let failure):
            step = .failed(failure)
        }
    }

    func retryJournalDeletion(eraseJournals: (String) async throws -> Void = AccountDeletionFlow.eraseLocalJournals) async {
        guard let owner = pendingJournalOwner else { return }
        do {
            try await eraseJournals(owner)
            pendingJournalOwner = nil
        } catch {
            // Keep the account-independent retry available on the receipt.
        }
    }

    /// The learner-facing line for the current step.
    var statusMessage: String? {
        switch step {
        case .review, .confirm: return nil
        case .working: return AccountDeletionCopy.working
        case .done(let receipt): return AccountDeletionCopy.done(receipt, guest: isGuest)
        case .failed(let failure): return AccountDeletionCopy.message(for: failure)
        }
    }
}

/// What goes from the device once the server has confirmed a deletion.
@MainActor
enum DeviceDataWipe {
    /// Wipes the device's copy. For a signed-in learner the record itself is cleared by the sign-out
    /// that follows (`AuthManager.endSessionAfterDeletion` → `AppStore.clearForSignOut`, which never
    /// uploads); cloud sync is cut first so nothing is written back for the deleted account. A guest's
    /// record is reset here.
    static func afterDeletion(store: AppStore, privacy: PrivacyStore = .shared, cachesDirectory: URL? = defaultCachesDirectory,
                              fileManager: FileManager = .default) {
        let guest = store.isGuest
        store.cloud = nil
        store.feedCache.clear()
        store.telemetry.resetInstall()
        privacy.clearAll()
        if let cachesDirectory { removeContents(of: cachesDirectory, fileManager: fileManager) }
        if guest { store.resetProgress() }
    }

    nonisolated static var defaultCachesDirectory: URL? {
        FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first
    }

    /// Removes every file and folder inside `directory` (cached voice audio, images); the folder stays.
    nonisolated static func removeContents(of directory: URL, fileManager: FileManager = .default) {
        guard let items = try? fileManager.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil) else { return }
        for item in items { try? fileManager.removeItem(at: item) }
    }
}
