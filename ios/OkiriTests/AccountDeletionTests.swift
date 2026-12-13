//
//  AccountDeletionTests.swift
//  OkiriTests
//
//  AS-1b (docs/app-store-submission-kit.md §5.5–5.6): the deletion flow over a stub transport. The
//  subscription note shows when the learner may be subscribed; nothing on the device is wiped before
//  the server confirms (and never on a failure); the install id is replaced after a deletion; a Sign in
//  with Apple learner who cancels the Apple sheet still deletes; a guest's "Delete my data" sends the
//  install id. No target-language text is involved.
//

import Foundation
import Testing
@testable import Okiri

/// Records the calls and answers with what the test set.
nonisolated final class StubDeletionTransport: AccountDeletionTransport, @unchecked Sendable {
    var accountResult: Result<AccountDeletionReceipt, AccountDeletionFailure> = .success(.immediate)
    var installResult: Result<AccountDeletionReceipt, AccountDeletionFailure> = .success(.immediate)
    private(set) var accountCalls: [(scope: AccountDeletionScope, code: String?)] = []
    private(set) var installCalls: [String] = []

    func deleteAccount(scope: AccountDeletionScope, appleAuthorizationCode: String?) async -> Result<AccountDeletionReceipt, AccountDeletionFailure> {
        accountCalls.append((scope, appleAuthorizationCode))
        return accountResult
    }

    func deleteInstallData(installId: String) async -> Result<AccountDeletionReceipt, AccountDeletionFailure> {
        installCalls.append(installId)
        return installResult
    }
}

@MainActor
struct AccountDeletionTests {
    private let install = "aaaaaaaa-bbbb-4ccc-8ddd-eeeeeeeeeeee"

    @Test func theSubscriptionNoteShowsUnlessTheLearnerSurelyHasNone() {
        #expect(AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: true, storeSellsSubscriptions: true).showsSubscriptionNote)
        #expect(AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: nil, storeSellsSubscriptions: true).showsSubscriptionNote,
                "the device cannot tell yet: say it")
        #expect(!AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: false, storeSellsSubscriptions: true).showsSubscriptionNote)
        #expect(!AccountDeletionFlow(isGuest: true, usesSignInWithApple: false, hasStoreSubscription: nil, storeSellsSubscriptions: true).showsSubscriptionNote)
    }

    @Test func anAllOpenBuildNeverMentionsASubscription() {
        #expect(!AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: nil, storeSellsSubscriptions: false).showsSubscriptionNote)
        #expect(!AccountDeletionFlow(isGuest: false, usesSignInWithApple: true, hasStoreSubscription: true, storeSellsSubscriptions: false).showsSubscriptionNote)
        #expect(AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: nil).storeSellsSubscriptions == !Tuning.paywallAllOpen)
    }

    @Test func oneConfirmationThenTheServerThenTheWipe() async {
        let flow = AccountDeletionFlow(isGuest: false, usesSignInWithApple: true, hasStoreSubscription: false)
        let transport = StubDeletionTransport()
        #expect(flow.step == .review)
        flow.requestConfirmation()
        #expect(flow.step == .confirm)
        #expect(flow.needsAppleReauthorization)
        var wipedAfterServer = false
        await flow.delete(appleCode: "code.1", installId: install, transport: transport) {
            wipedAfterServer = transport.accountCalls.count == 1
        }
        #expect(wipedAfterServer, "the wipe runs only after the server answered")
        #expect(flow.didWipeDevice)
        #expect(flow.step == .done(.immediate))
        #expect(transport.accountCalls.first?.scope == .account)
        #expect(transport.accountCalls.first?.code == "code.1")
        #expect(flow.statusMessage == "Your account has been deleted.")
    }

    @Test func aFailureWipesNothingAndSaysNothingWasDeleted() async {
        for failure in [AccountDeletionFailure.offline, .unavailable, .signedOut, .rateLimited] {
            let flow = AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: nil)
            let transport = StubDeletionTransport()
            transport.accountResult = .failure(failure)
            var wiped = false
            await flow.delete(appleCode: nil, installId: install, transport: transport) { wiped = true }
            #expect(!wiped)
            #expect(!flow.didWipeDevice)
            #expect(flow.step == .failed(failure))
            #expect(flow.statusMessage?.contains("Nothing was deleted") == true)
        }
    }

    @Test func cancellingTheAppleSheetStillDeletes() async {
        let flow = AccountDeletionFlow(isGuest: false, usesSignInWithApple: true, hasStoreSubscription: nil)
        let transport = StubDeletionTransport()
        await flow.delete(appleCode: nil, installId: install, transport: transport) {}
        #expect(transport.accountCalls.count == 1)
        #expect(transport.accountCalls.first?.code == nil)
        #expect(flow.didWipeDevice)
        #expect(AccountDeletionWire.accountBody(scope: .account, appleAuthorizationCode: nil)["appleAuthorizationCode"] == nil)
    }

    @Test func aFinishingDeletionSaysHowLong() async {
        let flow = AccountDeletionFlow(isGuest: false, usesSignInWithApple: false, hasStoreSubscription: false)
        let transport = StubDeletionTransport()
        transport.accountResult = .success(AccountDeletionReceipt(status: .finishing, completesWithinDays: Tuning.deleteAccountFinishingDays))
        await flow.delete(appleCode: nil, installId: install, transport: transport) {}
        #expect(flow.statusMessage?.contains("within \(Tuning.deleteAccountFinishingDays) days") == true)
    }

    @Test func aGuestDeletesByInstallIdAndNeverCallsTheAccountFunction() async {
        let flow = AccountDeletionFlow(isGuest: true, usesSignInWithApple: false, hasStoreSubscription: nil)
        #expect(!flow.needsAppleReauthorization)
        let transport = StubDeletionTransport()
        await flow.delete(appleCode: nil, installId: install, transport: transport) {}
        #expect(transport.installCalls == [install])
        #expect(transport.accountCalls.isEmpty)
        #expect(flow.statusMessage == "Your data has been deleted.")
        #expect(AccountDeletionWire.installBody(installId: install.uppercased())["installId"] as? String == install)
    }

    @Test(arguments: [true, false])
    func journalFailureCanBeRetriedForTheOriginalOwnerWithoutRepeatingServerDeletion(guest: Bool) async {
        let flow = AccountDeletionFlow(isGuest: guest, usesSignInWithApple: false, hasStoreSubscription: false)
        let transport = StubDeletionTransport()
        let owner = guest ? "guest:original" : "account:original"
        var attempts: [String] = []
        var wipes = 0
        await flow.delete(appleCode: nil, installId: install, transport: transport, journalOwner: owner,
                          eraseJournals: { attempts.append($0); throw CocoaError(.fileWriteNoPermission) }) { wipes += 1 }
        #expect(flow.pendingJournalOwner == owner)
        #expect(flow.step == .done(.immediate))
        #expect(wipes == 1)
        await flow.retryJournalDeletion { attempts.append($0) }
        #expect(flow.pendingJournalOwner == nil)
        #expect(attempts == [owner, owner])
        #expect(transport.accountCalls.count + transport.installCalls.count == 1)
    }

    @Test func theWireReadsReceiptsAndStatusCodes() {
        let deleted = Data(#"{"v":1,"scope":"account","status":"deleted","completesWithinDays":0,"appleRevocation":"revoked"}"#.utf8)
        #expect(AccountDeletionWire.receipt(statusCode: 200, data: deleted) == .success(.immediate))
        let finishing = Data(#"{"v":1,"status":"finishing","completesWithinDays":7}"#.utf8)
        #expect(AccountDeletionWire.receipt(statusCode: 200, data: finishing) == .success(AccountDeletionReceipt(status: .finishing, completesWithinDays: 7)))
        #expect(AccountDeletionWire.receipt(statusCode: 200, data: Data("{}".utf8)) == .failure(.unavailable))
        #expect(AccountDeletionWire.receipt(statusCode: 401, data: Data()) == .failure(.signedOut))
        #expect(AccountDeletionWire.receipt(statusCode: 429, data: Data()) == .failure(.rateLimited))
        #expect(AccountDeletionWire.receipt(statusCode: 503, data: Data()) == .failure(.unavailable))
        #expect(AccountDeletionWire.failure(NSError(domain: NSURLErrorDomain, code: NSURLErrorNotConnectedToInternet)) == .offline)
        #expect(AccountDeletionWire.failure(NSError(domain: "x", code: 1)) == .unavailable)
    }

    @Test func theWipeReplacesTheInstallIdAndClearsPrivacyAndCaches() throws {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        let before = store.telemetry.installId
        let privacy = PrivacyStore(defaults: scratch.defaults)
        privacy.grantAI(accountID: "u-1")
        privacy.acceptLegal()
        let caches = FileManager.default.temporaryDirectory.appendingPathComponent("okiri-wipe-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: caches.appendingPathComponent("tts"), withIntermediateDirectories: true)
        try Data("x".utf8).write(to: caches.appendingPathComponent("tts/clip.mp3"))
        DeviceDataWipe.afterDeletion(store: store, privacy: privacy, cachesDirectory: caches)
        #expect(store.telemetry.installId != before, "the install id the server's rows were keyed by is retired")
        #expect(store.telemetry.pendingEvents.isEmpty)
        #expect(privacy.consents == PrivacyConsents())
        #expect((try? FileManager.default.contentsOfDirectory(atPath: caches.path))?.isEmpty == true)
        #expect(FileManager.default.fileExists(atPath: caches.path), "the folder itself stays")
        try? FileManager.default.removeItem(at: caches)
    }

    @Test func aGuestWipeResetsTheRecord() {
        let scratch = ScratchDefaults()
        let store = AppStore(persistence: scratch.defaults)
        #expect(store.isGuest)
        store.xp = 120
        DeviceDataWipe.afterDeletion(store: store, privacy: PrivacyStore(defaults: scratch.defaults), cachesDirectory: nil)
        #expect(store.xp == 0)
    }
}
