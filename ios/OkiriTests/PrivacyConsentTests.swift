//
//  PrivacyConsentTests.swift
//  OkiriTests
//
//  AS-2 and AS-3 (docs/app-store-submission-kit.md §4.6, §7 Y1/Y2): no call carrying the learner's own
//  words is signed before they allow the AI services, the device and server rules agree on which calls
//  those are, the consent is recorded on the server once per account, consents are per person (cleared
//  when the account on the device changes), the legal links and the first screen's agreement line, and
//  "Report this reply" sends the text only when asked. Run for French and the synthetic "xx".
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct PrivacyConsentTests {
    private let languages = ["fr", "xx"]

    /// A fake Supabase access token whose `sub` is `user`.
    private func token(_ user: String) -> String {
        let payload = Data(#"{"sub":"\#(user)","role":"authenticated"}"#.utf8).base64EncodedString()
            .replacingOccurrences(of: "+", with: "-").replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: "=", with: "")
        return "eyJhbGciOiJIUzI1NiJ9.\(payload).sig"
    }

    private func request(_ function: String, marked: Bool = false) -> URLRequest {
        var r = URLRequest(url: ProxyClient.functionURL(function)!)
        if marked { r.setValue("1", forHTTPHeaderField: Tuning.aiConsentLearnerContentHeader) }
        return r
    }

    @Test func providerCallsRequireConsentEvenWithoutTheMarker() {
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxySTTFunction)), "a recording is the learner's voice")
        #expect(AIConsentPolicy.needsConsent(request(Tuning.speakTranscribeFunction)), "chunked speech and transcript reads")
        #expect(AIConsentPolicy.needsConsent(request(SpeakAnalysisClient.function)))
        #expect(!AIConsentPolicy.needsConsent(request(Tuning.speakRouteFunction)), "reading the routing table sends no audio")
        #expect(AIConsentPolicy.needsConsent(request(Tuning.speakAssistFunction)), "assist always carries the learner's words")
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxyLLMFunction, marked: true)))
        var marked = request(Tuning.proxyLLMFunction)
        marked.setValue("true", forHTTPHeaderField: Tuning.aiConsentLearnerContentHeader)
        #expect(AIConsentPolicy.needsConsent(marked))
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxyLLMFunction)), "unmarked free-form input")
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxyTTSFunction)))
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxyTTSFunction, marked: true)), "personal cloud speech")
        #expect(!AIConsentPolicy.needsConsent(request(Tuning.proxyYouTubeFunction, marked: true)))
        #expect(!AIConsentPolicy.needsConsent(request(Tuning.aiConsentFunction)))
    }

    @Test func guardedAndTalkCallsAreMarked() {
        #expect(ProxyClient.learnerContentHeaders(guard: "coach", learnerContent: false) == [Tuning.aiConsentLearnerContentHeader: "1"])
        #expect(ProxyClient.learnerContentHeaders(guard: nil, learnerContent: true) == [Tuning.aiConsentLearnerContentHeader: "1"])
        #expect(ProxyClient.learnerContentHeaders(guard: nil, learnerContent: false).isEmpty)
    }

    @Test func noConsentMeansNothingIsSignedAndTheAppAsks() async {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        var asked = 0
        var recorded = 0
        let allowed = await AIConsentGate.admit(request(Tuning.proxyLLMFunction, marked: true), token: token("u-1"), store: store,
                                                record: { _ in recorded += 1; return true }, ask: { asked += 1 })
        #expect(!allowed)
        #expect(asked == 1)
        #expect(recorded == 0)
        // Unmarked background requests fall back without prompting or recording.
        for function in [Tuning.proxyLLMFunction, Tuning.proxyTTSFunction] {
            let plain = await AIConsentGate.admit(request(function), token: token("u-1"), store: store,
                                                  record: { _ in recorded += 1; return true }, ask: { asked += 1 })
            #expect(!plain)
        }
        #expect(asked == 1)
        #expect(recorded == 0)
        for function in [Tuning.proxyYouTubeFunction, Tuning.speakRouteFunction, "feed", "typed-search", "captions"] {
            #expect(AIConsentGate.decide(request(function), token: "", consents: store.consents) == .allow)
        }
    }

    @Test func afterConsentTheGrantIsRecordedOncePerAccount() async {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        store.grantAI(now: EngineFixtures.now, accountID: "u-1")
        var recorded: [String] = []
        let r = request(Tuning.proxySTTFunction)
        #expect(await AIConsentGate.admit(r, token: token("u-1"), store: store, record: { recorded.append($0); return true }, ask: {}))
        #expect(await AIConsentGate.admit(r, token: token("u-1"), store: store, record: { recorded.append($0); return true }, ask: {}))
        #expect(recorded.count == 1, "recorded once for this account")
        #expect(store.consents.aiConsentRecordedFor == "u-1")
        // A new token can arrive before the account-switch callback clears personal data.
        var asked = false
        #expect(await AIConsentGate.admit(r, token: token("u-2"), store: store, record: { recorded.append($0); return true }, ask: { asked = true }) == false)
        #expect(asked && recorded.count == 1)
        #expect(AIConsentGate.decide(r, token: "malformed", consents: store.consents) == .refuse)
        store.clearPersonal()
        store.grantAI(accountID: "u-2")
        #expect(await AIConsentGate.admit(r, token: token("u-2"), store: store, record: { recorded.append($0); return true }, ask: {}))
        #expect(recorded.count == 2)
        // Retry an unconfirmed grant on the next attempt, without sending audio ahead of it.
        let offline = PrivacyStore(defaults: ScratchDefaults().defaults)
        offline.grantAI(accountID: "u-3")
        #expect(await AIConsentGate.admit(r, token: token("u-3"), store: offline, record: { _ in false }, ask: {}) == false)
        #expect(offline.consents.aiConsentRecordedFor == nil)
        #expect(await AIConsentGate.admit(r, token: token("u-3"), store: offline, record: { _ in true }, ask: {}))
    }

    @Test func withdrawalDuringGrantCancelsTheUploadAndRetriesOnlyForItsOwner() async {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        let ownerToken = token("u-1")
        store.grantAI(accountID: "u-1")
        var withdrawals: [String] = []
        let allowed = await AIConsentGate.admit(request(Tuning.speakTranscribeFunction), token: ownerToken, store: store,
                                                record: { _ in store.withdrawAI(); return true },
                                                withdraw: { withdrawals.append($0); return false }, ask: {})
        #expect(!allowed)
        #expect(withdrawals == [ownerToken])
        let relaunched = PrivacyStore(defaults: scratch.defaults)
        #expect(!relaunched.consents.hasCurrentAIConsent)
        #expect(relaunched.consents.aiConsentRecordedFor == nil)
        #expect(relaunched.consents.pendingAIWithdrawal)
        await AIConsentSync.flushPendingWithdrawal(store: relaunched, token: token("u-2"), withdraw: { withdrawals.append($0); return true })
        #expect(withdrawals == [ownerToken])
        #expect(relaunched.consents.pendingAIWithdrawal)
        await AIConsentSync.flushPendingWithdrawal(store: relaunched, token: ownerToken, withdraw: { withdrawals.append($0); return true })
        #expect(withdrawals == [ownerToken, ownerToken])
        #expect(!relaunched.consents.pendingAIWithdrawal)
    }

    @Test func staleGrantCannotRestoreConsentAfterDeletionOrAuthorizeANewConsent() async {
        for grantAgain in [false, true] {
            let store = PrivacyStore(defaults: nil)
            store.grantAI(now: EngineFixtures.now, accountID: "u-1")
            let allowed = await AIConsentGate.admit(request(Tuning.proxySTTFunction), token: token("u-1"), store: store,
                                                    record: { _ in
                                                        store.clearAll()
                                                        if grantAgain { store.grantAI(now: EngineFixtures.now.addingTimeInterval(1), accountID: "u-1") }
                                                        return true
                                                    }, ask: {})
            #expect(!allowed)
            #expect(store.consents.aiConsentRecordedFor == nil)
            #expect(!store.consents.pendingAIWithdrawal)
            #expect(store.consents.hasCurrentAIConsent == grantAgain)
        }
    }

    @Test func consentsArePersonalAndPersisted() {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        #expect(!store.consents.hasCurrentAIConsent)
        #expect(!store.consents.hasAcceptedCurrentLegal)
        store.grantAI(now: EngineFixtures.now, accountID: "u-1")
        store.acceptLegal()
        let relaunched = PrivacyStore(defaults: scratch.defaults)
        #expect(relaunched.consents.hasCurrentAIConsent)
        #expect(relaunched.consents.aiConsent?.version == Tuning.aiConsentVersion)
        #expect(relaunched.consents.legalAcceptedVersion == Tuning.legalTermsVersion)
        relaunched.update { $0.aiConsentRecordedFor = "u-1" }
        relaunched.clearPersonal()
        #expect(!relaunched.consents.hasCurrentAIConsent, "the next person on the device is asked again")
        #expect(relaunched.consents.hasAcceptedCurrentLegal, "the install's acceptance stays")
        relaunched.clearAll()
        #expect(relaunched.consents == PrivacyConsents())
    }

    @Test func accountWithdrawalCanStartOnAnotherDeviceAndCannotTravelWithAnAccountSwitch() async {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        store.withdrawAI(for: "U-1") // This installation never opted in.
        let pending = PrivacyStore(defaults: scratch.defaults)
        #expect(pending.consents.hasPendingWithdrawal(for: "u-1"))
        #expect(!pending.consents.hasPendingWithdrawal(for: "u-2"))
        #expect(!pending.consents.hasPendingWithdrawal(for: nil))
        var attempts = 0
        await AIConsentSync.flushPendingWithdrawal(store: pending, token: token("u-2")) { _ in attempts += 1; return true }
        #expect(attempts == 0)
        await AIConsentSync.flushPendingWithdrawal(store: pending, token: token("u-1")) { _ in attempts += 1; return false }
        #expect(pending.consents.hasPendingWithdrawal(for: "U-1"))
        await AIConsentSync.flushPendingWithdrawal(store: pending, token: token("u-1")) { _ in attempts += 1; return true }
        #expect(attempts == 2)
        #expect(!pending.consents.hasPendingWithdrawal(for: "u-1"))
        #expect(!pending.consents.hasCurrentAIConsent)
        pending.clearPersonal()
        pending.grantAI(accountID: "u-2")
        pending.withdrawAI(for: "u-1") // Late tap from a previous account.
        #expect(pending.consents.permitsAI(for: "u-2"))
        #expect(!pending.consents.pendingAIWithdrawal)
    }

    @Test func withdrawingTellsTheServerLaterWhenItWasRecorded() {
        let store = PrivacyStore(defaults: ScratchDefaults().defaults)
        store.withdrawAI()
        #expect(!store.consents.pendingAIWithdrawal, "no owner and no grant")
        store.grantAI(accountID: "u-1")
        store.update { $0.aiConsentRecordedFor = "u-1" }
        store.withdrawAI()
        #expect(store.consents.pendingAIWithdrawal)
        #expect(!store.consents.hasCurrentAIConsent)
        #expect(AIConsentWire.withdraw()["action"] as? String == "withdraw")
        #expect(AIConsentWire.grant()["version"] as? Int == Tuning.aiConsentVersion)
    }

    @Test func theCenterAsksAndAllowRecordsTheConsent() {
        let center = AIConsentCenter()
        let store = PrivacyStore(defaults: ScratchDefaults().defaults)
        center.consentNeeded(accountID: nil)
        #expect(!center.isAsking)
        center.consentNeeded(accountID: "u-1")
        #expect(center.isAsking)
        center.notNow()
        #expect(!center.isAsking)
        #expect(!store.consents.hasCurrentAIConsent)
        center.consentNeeded(accountID: "U-1")
        center.consentNeeded(accountID: "u-2")
        #expect(!center.allow(currentAccountID: nil, store: store))
        #expect(!center.allow(currentAccountID: "u-2", store: store))
        #expect(!store.consents.hasCurrentAIConsent)
        #expect(center.allow(currentAccountID: "u-1", store: store, now: EngineFixtures.now))
        #expect(!center.isAsking)
        #expect(center.grants == 1)
        #expect(store.consents.aiConsent == ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: EngineFixtures.now))
        #expect(store.consents.permitsAI(for: "u-1"))
        #expect(!store.consents.permitsAI(for: "u-2"))
        #expect(!store.consents.permitsAI(for: nil))
    }

    @Test func oldFutureAndUnboundGrantsRequireFreshConsentWithoutChangingOtherChoices() {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        let previous = ConsentRecord(version: 1, grantedAt: EngineFixtures.now)
        store.acceptLegal()
        store.update {
            $0.trainingConsent = previous
            $0.aiConsent = previous
            $0.aiConsentOwner = "u-1"
            $0.aiConsentRecordedFor = "u-1"
        }
        #expect(Tuning.aiConsentVersion == 2)
        let relaunched = PrivacyStore(defaults: scratch.defaults)
        let call = request(Tuning.proxyLLMFunction)
        #expect(AIConsentGate.decide(call, token: token("u-1"), consents: relaunched.consents) == .refuse)
        #expect(relaunched.consents.hasAcceptedCurrentLegal)
        #expect(relaunched.consents.trainingConsent == previous)
        relaunched.update { $0.aiConsent?.version = Tuning.aiConsentVersion + 1 }
        #expect(!relaunched.consents.hasCurrentAIConsent)
        relaunched.update { $0.aiConsent?.version = Tuning.aiConsentVersion; $0.aiConsentOwner = nil }
        #expect(AIConsentGate.decide(call, token: token("u-1"), consents: relaunched.consents) == .refuse)
        relaunched.update { $0.aiConsentOwner = "u-2" }
        #expect(!relaunched.consents.permitsAI(for: "u-2"))
        relaunched.grantAI(accountID: "u-1")
        #expect(relaunched.consents.permitsAI(for: "u-1"))
        #expect(!relaunched.consents.permitsAI(for: nil))
        #expect(relaunched.consents.trainingConsent == previous)
    }

    @Test func onlyACurrentLiveAccountGrantCanConfirmTheDisclosure() {
        let grant = AIConsentWire.grant()
        let withdraw = AIConsentWire.withdraw()
        let live = #"{"kind":"third_party_ai","version":2,"grantedAt":"2026-12-13T00:00:00Z","withdrawnAt":null}"#
        let old = live.replacingOccurrences(of: "version\":2", with: "version\":1")
        let training = live.replacingOccurrences(of: "third_party_ai", with: "audio_training")
        let expired = live.replacingOccurrences(of: "null", with: #""2026-12-14T00:00:00Z""#)
        let incomplete = #"{"kind":"third_party_ai","version":2,"grantedAt":"2026-12-13T00:00:00Z"}"#
        func response(_ rows: [String], current: Int = 2) -> Data {
            Data(#"{"v":1,"currentVersion":\#(current),"consents":[\#(rows.joined(separator: ","))]}"#.utf8)
        }
        #expect(AIConsentWire.confirms(grant, response: response([old, live, training])))
        #expect(!AIConsentWire.confirms(grant, response: response([live], current: 1)))
        #expect(!AIConsentWire.confirms(grant, response: Data("{}".utf8)))
        for rows in [[], [old], [training], [expired], [incomplete], [live, expired]] {
            #expect(!AIConsentWire.confirms(grant, response: response(rows)))
        }
        #expect(!AIConsentWire.confirms(withdraw, response: response([old, expired])))
        #expect(AIConsentWire.confirms(withdraw, response: response([expired, training])))
        #expect(AIConsentWire.confirms(withdraw, response: response([])))
    }

    @Test func proxyRechecksAccountAndConsentBeforeSigning() async {
        let store = PrivacyStore(defaults: nil)
        let call = request(Tuning.proxyLLMFunction, marked: true)
        let original = token("u-1")
        let other = token("u-2")
        store.grantAI(accountID: "u-1")
        store.update { $0.aiConsentRecordedFor = "u-1" }
        let signed = await ProxyClient.authorized(call, store: store, accessToken: { original })
        #expect(signed?.value(forHTTPHeaderField: "Authorization") == "Bearer " + original)
        let mismatched = await ProxyClient.authorized(call, expectedUserID: "u-2", store: store, accessToken: { original })
        #expect(mismatched == nil)
        var reads = 0
        let switched = await ProxyClient.authorized(call, store: store) {
            reads += 1
            return reads == 1 ? original : other
        }
        #expect(switched == nil)
        reads = 0
        let withdrawn = await ProxyClient.authorized(call, store: store) {
            reads += 1
            if reads == 2 { store.withdrawAI() }
            return original
        }
        #expect(withdrawn == nil)
        #expect(store.consents.pendingAIWithdrawal)
    }

    @Test func disclosureNamesTheApprovedRoutesAndSeparateChoices() {
        let copy = AIConsentCopy.body + AIConsentCopy.journalProcessing + AIConsentCopy.journalStorage
        for name in ["OpenRouter", "OpenAI", "Google Gemini", "ElevenLabs", "speech training", "web search"] {
            #expect(copy.contains(name))
        }
    }

    @Test func theTokenSubjectIsRead() {
        #expect(AIConsentPolicy.userId(fromAccessToken: token("ABC-def")) == "abc-def")
        #expect(AIConsentPolicy.userId(fromAccessToken: "not.a-token") == nil)
        #expect(AIConsentPolicy.userId(fromAccessToken: "a.b.c") == nil)
    }

    // MARK: - AS-3 legal links and the agreement line

    @Test func settingsLegalListsEveryRequiredLinkOverHttps() {
        let kinds = LegalLinks.all.map(\.kind)
        #expect(kinds == [.privacy, .terms, .youTubeTerms, .googlePrivacy, .support])
        for link in LegalLinks.all { #expect(link.url.scheme == "https") }
        #expect(LegalLinks.link(.youTubeTerms)?.url.host == "www.youtube.com")
        #expect(LegalLinks.link(.googlePrivacy)?.url.host == "policies.google.com")
        #expect(LegalLinks.versionLine(info: ["CFBundleShortVersionString": "1.0", "CFBundleVersion": "12"]) == "Version 1.0 (12)")
        #expect(LegalLinks.versionLine(info: nil) == "Version unknown")
    }

    @Test func theAgreementLineLinksTermsPrivacyYouTubeAndGoogle() {
        let line = LegalLinks.agreementMarkdown
        #expect(line.hasPrefix("Okiri is for adults 18 and over. By continuing you confirm you're 18 or older and agree"))
        #expect(LegalLinks.agreementSpoken.hasPrefix(LegalLinks.ageStatement))
        for url in [Tuning.legalTermsURL, Tuning.legalPrivacyPolicyURL, Tuning.legalYouTubeTermsURL, Tuning.legalGooglePrivacyURL] {
            #expect(line.contains("(\(url))"), "\(url) is linked")
        }
        #expect(line.contains("YouTube API Services"))
        #expect(!LegalLinks.agreementSpoken.contains("http"))
    }

    // MARK: - Report this reply

    @Test func aReportCarriesTheTextOnlyWhenAsked() {
        for language in languages {
            let reply = "reply-\(language)-1"
            let without = AIReport(language: language, surface: .coach, reason: .unsafe, reply: reply, includeMessage: false).body(appVersion: "1.0 (12)")
            #expect(without["message"] == nil)
            #expect(without["language"] as? String == language)
            #expect(without["surface"] as? String == "coach")
            #expect(without["reason"] as? String == "unsafe")
            #expect(without["appVersion"] as? String == "1.0 (12)")
            let hash = without["messageHash"] as? String
            #expect(hash?.count == 64)
            #expect(hash == AIReport.hash(reply), "the same reply, the same fingerprint")
            let with = AIReport(language: language, surface: .inCharacter, reason: .wrong, reply: "  \(reply)  ", includeMessage: true).body(appVersion: nil)
            #expect(with["message"] as? String == reply)
            #expect(with["appVersion"] == nil)
        }
        let long = AIReport(language: "fr", surface: .coach, reason: .other, reply: String(repeating: "a", count: Tuning.aiReportMaxMessageChars + 10),
                            includeMessage: true).body(appVersion: nil)
        #expect((long["message"] as? String)?.count == Tuning.aiReportMaxMessageChars)
        #expect(AIReportReason.allCases.map(\.rawValue) == ["unsafe", "inappropriate", "wrong", "offensive", "other"])
    }
}
