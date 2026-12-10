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

    @Test func onlyLearnerContentCallsNeedConsent() {
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxySTTFunction)), "a recording is the learner's voice")
        #expect(AIConsentPolicy.needsConsent(request(Tuning.speakAssistFunction)), "assist always carries the learner's words")
        #expect(AIConsentPolicy.needsConsent(request(Tuning.proxyLLMFunction, marked: true)))
        #expect(!AIConsentPolicy.needsConsent(request(Tuning.proxyLLMFunction)), "a caption translation sends no learner data")
        #expect(!AIConsentPolicy.needsConsent(request(Tuning.proxyTTSFunction)))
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
        // A call without learner content goes through untouched.
        let plain = await AIConsentGate.admit(request(Tuning.proxyLLMFunction), token: token("u-1"), store: store,
                                              record: { _ in recorded += 1; return true }, ask: { asked += 1 })
        #expect(plain)
        #expect(asked == 1)
    }

    @Test func afterConsentTheGrantIsRecordedOncePerAccount() async {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        store.grantAI(now: EngineFixtures.now)
        var recorded: [String] = []
        let r = request(Tuning.proxySTTFunction)
        #expect(await AIConsentGate.admit(r, token: token("u-1"), store: store, record: { recorded.append($0); return true }, ask: {}))
        #expect(await AIConsentGate.admit(r, token: token("u-1"), store: store, record: { recorded.append($0); return true }, ask: {}))
        #expect(recorded.count == 1, "recorded once for this account")
        #expect(store.consents.aiConsentRecordedFor == "u-1")
        // Another account on the device: recorded for it too.
        #expect(await AIConsentGate.admit(r, token: token("u-2"), store: store, record: { recorded.append($0); return true }, ask: {}))
        #expect(recorded.count == 2)
        // Offline recording still lets the call through (the device holds the consent), and retries next time.
        let offline = PrivacyStore(defaults: ScratchDefaults().defaults)
        offline.grantAI()
        #expect(await AIConsentGate.admit(r, token: token("u-3"), store: offline, record: { _ in false }, ask: {}))
        #expect(offline.consents.aiConsentRecordedFor == nil)
    }

    @Test func consentsArePersonalAndPersisted() {
        let scratch = ScratchDefaults()
        let store = PrivacyStore(defaults: scratch.defaults)
        #expect(!store.consents.hasCurrentAIConsent)
        #expect(!store.consents.hasAcceptedCurrentLegal)
        store.grantAI(now: EngineFixtures.now)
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

    @Test func withdrawingTellsTheServerLaterWhenItWasRecorded() {
        let store = PrivacyStore(defaults: ScratchDefaults().defaults)
        store.grantAI()
        store.withdrawAI()
        #expect(!store.consents.pendingAIWithdrawal, "never recorded on the server: nothing to tell it")
        store.grantAI()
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
        center.consentNeeded()
        #expect(center.isAsking)
        center.notNow()
        #expect(!center.isAsking)
        #expect(!store.consents.hasCurrentAIConsent)
        center.consentNeeded()
        center.allow(store: store, now: EngineFixtures.now)
        #expect(!center.isAsking)
        #expect(center.grants == 1)
        #expect(store.consents.aiConsent == ConsentRecord(version: Tuning.aiConsentVersion, grantedAt: EngineFixtures.now))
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
