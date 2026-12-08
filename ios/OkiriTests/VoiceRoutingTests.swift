//
//  VoiceRoutingTests.swift
//  OkiriTests
//
//  Wave 5, task #41: text-to-speech routed by cost. The router (surface × language × length × device voice quality ×
//  access × kill switches × cache state), the shared line's key (pinned against the server's fixtures in
//  backend/supabase/functions/tests/tts_routing_test.ts), the public URL, the daily refusal memory and the proxy's
//  refusal answers. French and the synthetic "xx" language; synthetic text only.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct VoiceRoutingTests {
    private let member = VoiceAccess(signedIn: true, paidLayer: true, premiumVoice: false)
    private let maxPlan = VoiceAccess(signedIn: true, paidLayer: true, premiumVoice: true)
    private let freeSignedIn = VoiceAccess(signedIn: true, paidLayer: false, premiumVoice: false)

    private func route(_ surface: VoiceSurface, _ lang: String = "fr", length: Int, device: DeviceVoiceQuality,
                       access: VoiceAccess, switches: VoiceSwitches = .allOn, onDevice: Bool = false,
                       standardSpent: Bool = false, premiumSpent: Bool = false) -> VoiceRoute {
        VoiceRouter.route(VoiceRouteRequest(surface: surface, languageCode: lang, textLength: length, device: device,
                                            access: access, switches: switches, sharedLineOnDevice: onDevice,
                                            standardExhausted: standardSpent, premiumExhausted: premiumSpent))
    }

    // MARK: Device voices for taps

    @Test func wordTapsUseTheDeviceVoiceWhenItIsGoodEnough() {
        for lang in ["fr", "xx"] {
            #expect(route(.wordTap, lang, length: 6, device: .enhanced, access: member).steps == [.device])
            #expect(route(.wordTap, lang, length: 6, device: .premium, access: .guest).steps == [.device])
        }
        // A basic voice is fine for a short word in a language whose compact voice is clear...
        #expect(route(.wordTap, "fr", length: 6, device: .basic, access: member).steps == [.device])
        // ...not in one where it is not: the shared (stored) word first, the device voice as the last resort.
        let xx = route(.wordTap, "xx", length: 6, device: .basic, access: member)
        #expect(xx.steps == [.sharedLine, .device])
        #expect(xx.voicesSharedLine)
    }

    @Test func aWordAlreadyStoredOnThePhonePlaysFromTheStoredLine() {
        #expect(route(.wordTap, length: 6, device: .enhanced, access: .guest, onDevice: true).steps == [.sharedLine, .device])
    }

    @Test func captionReplaysAreNeverStoredOrShared() {
        #expect(route(.captionReplay, length: 40, device: .premium, access: member).steps == [.device])
        // No decent device voice: the cheap per-learner voice (never stored), then the device voice.
        let r = route(.captionReplay, length: 40, device: .basic, access: member)
        #expect(r.steps == [.cloudStandard, .device])
        #expect(!r.voicesSharedLine)
        // A free plan has no cloud voice for per-learner text.
        #expect(route(.captionReplay, length: 40, device: .basic, access: freeSignedIn).steps == [.device])
    }

    @Test func mostLearningCardsStayOnTheDevice() {
        #expect(route(.learningCard, length: 12, device: .enhanced, access: member).steps == [.device])
        #expect(route(.learningCard, length: 60, device: .premium, access: member).steps == [.device])
        // A sentence with only an enhanced or basic voice: the stored line (voiced once if missing).
        #expect(route(.learningCard, length: 60, device: .enhanced, access: member).steps == [.sharedLine, .device])
    }

    // MARK: Shared lines for fixed content

    @Test func fixedContentReadsTheSharedLineFirstAndOnlySignedInLearnersVoiceIt() {
        for surface in [VoiceSurface.lessonLine, .packWord, .dialogueLine, .storyLine, .readAloud, .heroMoment] {
            for lang in ["fr", "xx"] {
                let signedIn = route(surface, lang, length: 30, device: .premium, access: freeSignedIn)
                #expect(signedIn.steps == [.sharedLine, .device], "\(surface) \(lang)")
                #expect(signedIn.voicesSharedLine, "\(surface)")
                let guest = route(surface, lang, length: 30, device: .basic, access: .guest)
                #expect(guest.steps == [.sharedLine, .device])
                #expect(!guest.voicesSharedLine, "a guest only reads stored lines")
            }
        }
    }

    @Test func tooLongForTheCloudStaysOnTheDevice() {
        let long = Tuning.ttsCloudMaxChars + 1
        #expect(route(.readAloud, length: long, device: .basic, access: member).steps == [.device])
        #expect(route(.kiriReply, length: long, device: .basic, access: maxPlan).steps == [.device])
    }

    @Test func noVoiceAnywhereIsSilentNotAWrongLanguage() {
        #expect(route(.kiriReply, "xx", length: 40, device: .none, access: .guest).steps.isEmpty)
        #expect(route(.lessonLine, "xx", length: 40, device: .none, access: .guest).steps == [.sharedLine])
        #expect(route(.lessonLine, length: 0, device: .premium, access: member).steps.isEmpty)
    }

    // MARK: Per-learner sentences

    @Test func kiriUsesThePremiumVoiceOnlyOnAPlanThatIncludesIt() {
        #expect(route(.kiriReply, length: 80, device: .basic, access: maxPlan).steps == [.cloudPremium, .cloudStandard, .device])
        #expect(route(.kiriReply, length: 80, device: .premium, access: maxPlan).steps == [.cloudPremium, .device])
        #expect(route(.kiriReply, length: 80, device: .basic, access: member).steps == [.cloudStandard, .device])
        #expect(route(.kiriReply, length: 80, device: .premium, access: member).steps == [.device])
        // Scene lines never get the premium voice.
        #expect(route(.sceneLine, length: 80, device: .basic, access: maxPlan).steps == [.cloudStandard, .device])
        // A spent allowance is not asked again today.
        #expect(route(.kiriReply, length: 80, device: .basic, access: maxPlan, standardSpent: true, premiumSpent: true).steps == [.device])
    }

    @Test func killSwitchesTurnCloudTiersOff() {
        let noCloud = VoiceSwitches(cloud: false)
        let r = route(.lessonLine, length: 30, device: .basic, access: member, switches: noCloud)
        #expect(r.steps == [.sharedLine, .device], "stored lines are still read")
        #expect(!r.voicesSharedLine, "but nothing new is voiced")
        #expect(route(.kiriReply, length: 80, device: .basic, access: maxPlan, switches: noCloud).steps == [.device])
        let noShared = route(.lessonLine, length: 30, device: .basic, access: member, switches: VoiceSwitches(sharedCache: false))
        #expect(noShared.steps == [.cloudStandard, .device])
        #expect(route(.kiriReply, length: 80, device: .basic, access: maxPlan, switches: VoiceSwitches(premium: false)).steps == [.cloudStandard, .device])
    }

    @Test func remoteConfigFeaturesDriveTheSwitches() {
        var config = RemoteConfig.defaults
        #expect(VoiceSwitches(config) == .allOn)
        config.features = [Tuning.ttsRemoteFeatureCloud: false, Tuning.ttsRemoteFeaturePremium: false]
        #expect(VoiceSwitches(config) == VoiceSwitches(cloud: false, sharedCache: true, premium: false))
    }

    @Test func kidSafeIsTheDeviceVoiceOnly() {
        var kid = maxPlan
        kid.kidSafe = true
        #expect(route(.kiriReply, length: 80, device: .basic, access: kid).steps == [.device])
        #expect(route(.lessonLine, length: 30, device: .basic, access: kid).steps == [.device])
        #expect(route(.lessonLine, "xx", length: 30, device: .none, access: kid).steps.isEmpty)
    }

    @Test func deviceQualityThresholds() {
        #expect(VoiceRouter.deviceIsGood(.enhanced, textLength: Tuning.ttsShortTextMaxChars, languageCode: "xx"))
        #expect(!VoiceRouter.deviceIsGood(.enhanced, textLength: Tuning.ttsShortTextMaxChars + 1, languageCode: "xx"))
        #expect(VoiceRouter.deviceIsGood(.premium, textLength: 500, languageCode: "xx"))
        #expect(!VoiceRouter.deviceIsGood(.none, textLength: 1, languageCode: "fr"))
        #expect(DeviceVoiceQuality.basic < .enhanced && DeviceVoiceQuality.enhanced < .premium)
    }

    // MARK: The shared line's key (the server's fixtures)

    @Test func sha256MatchesKnownVectors() {
        #expect(SHA256Hex.hex(Array("abc".utf8)) == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
        #expect(SHA256Hex.hex([]) == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
        let long = Array(String(repeating: "a", count: 1_000).utf8)
        #expect(SHA256Hex.hex(long) == "41edece42d63e8d9bf515a9ba6932e1c20cbc9f5a5d134645adb5db1b9737ea3")
    }

    @Test func normalisationMatchesTheServer() {
        #expect(SharedLineKey.normalize("  ab\u{202F}cd\n?  ") == "ab cd ?")
        #expect(SharedLineKey.normalize("abc\t\tdef ") == "abc def")
        #expect(SharedLineKey.normalize("xe\u{0301}") == "x\u{E9}")
        #expect(SharedLineKey.normalize(" \u{A0}\u{FEFF} ") == "")
        #expect(SharedLineKey.languageCode("fr-FR") == "fr")
        #expect(SharedLineKey.languageCode("XX_yy") == "xx")
    }

    @Test func sharedLinePathsMatchTheServerFixtures() {
        let f = "21m00Tcm4TlvDq8ikWAM"   // NaturalVoiceID.female (ElevenLabsTTS.swift, not in the Linux harness)
        let m = "pNInz6obpgDQGcFmaJgB"   // NaturalVoiceID.male
        let cases: [(String, String, String, String)] = [
            ("fr", f, "abc", "89f526d251c58110cb2c46b8ac0038216b816e90db9e922928e13947ad63a166"),
            ("fr-FR", f, "  ab\u{202F}cd\n?  ", "fab90061b19f2fb0be2d99ea36449af34508600d4474c5415a858dfd86c973ac"),
            ("xx", m, "abc\t\tdef ", "646b6aeeb7a85a618a5edc0a410f079141b2445a74d0d4d8e1e8a7b416407b58"),
            ("xx", f, "xe\u{0301}", "dabf115cbb9e5ea1dae742d897d0890f744bd4d45c8a67a4ca98c0b4abcb1917"),
        ]
        for (lang, voice, text, hex) in cases {
            let base = SharedLineKey.languageCode(lang)
            #expect(SharedLineKey.path(language: lang, voice: voice, text: text)
                    == "\(Tuning.ttsSharedCacheVersion)/\(base)/\(voice)/\(hex).mp3", "\(lang) \(text)")
        }
    }

    @Test func publicURLIsTheBucketsPublicPath() {
        let url = SharedLineKey.publicURL(projectURL: "https://example.supabase.co/", path: "v1/fr/v/h.mp3")
        #expect(url?.absoluteString == "https://example.supabase.co/storage/v1/object/public/tts-cache/v1/fr/v/h.mp3")
        #expect(SharedLineKey.publicURL(projectURL: "", path: "v1/fr/v/h.mp3") == nil)
    }

    // MARK: Refusals and the daily memory

    @Test func refusalsAreThePlanAndTheDailyLimitNotARateLimit() {
        let plan = Data(#"{"error":"plan"}"#.utf8)
        let daily = Data(#"{"error":"daily limit reached"}"#.utf8)
        let minute = Data(#"{"error":"rate limited"}"#.utf8)
        #expect(RoutedVoiceFetch.isRefusal(statusCode: 403, body: plan))
        #expect(RoutedVoiceFetch.isRefusal(statusCode: 429, body: daily))
        #expect(!RoutedVoiceFetch.isRefusal(statusCode: 429, body: minute))
        #expect(!RoutedVoiceFetch.isRefusal(statusCode: 500, body: plan))
        #expect(!RoutedVoiceFetch.isRefusal(statusCode: 403, body: Data()))
    }

    @Test func aSpentTierIsForgottenWhenTheUTCDayTurns() {
        var memory = VoiceAllowanceMemory()
        let evening = Date(timeIntervalSince1970: 1_796_000_000)   // a fixed instant
        memory.markSpent(.cloudStandard, now: evening)
        memory.markSpent(.sharedLine, now: evening)                 // not a daily tier: ignored
        #expect(memory.isSpent(.cloudStandard, now: evening))
        #expect(!memory.isSpent(.cloudPremium, now: evening))
        #expect(!memory.isSpent(.sharedLine, now: evening))
        #expect(!memory.isSpent(.cloudStandard, now: evening.addingTimeInterval(86_400)))
    }

    @Test func tierWireNamesAreTheProxys() {
        #expect(VoiceTier.device.wireName == nil)
        #expect(VoiceTier.sharedLine.wireName == "shared")
        #expect(VoiceTier.cloudStandard.wireName == "standard")
        #expect(VoiceTier.cloudPremium.wireName == "premium")
    }

    @Test func surfacesThatHoldALearnersOwnWordsAreNeverShared() {
        for surface in [VoiceSurface.kiriReply, .sceneLine, .personal, .captionReplay] {
            #expect(!surface.isFixedContent, "\(surface)")
        }
        #expect(VoiceSurface.allCases.filter(\.allowsPremium) == [.kiriReply])
    }

    @Test func theStoreGivesTheRouterItsLanguageAndAccess() {
        let store = AppStore(persistence: nil)
        let context = store.voiceRoutingContext
        #expect(context.languageCode == store.currentTargetLanguage.code)
        #expect(context.ttsLocale == store.currentTargetLanguage.ttsLocale)
        #expect(!context.access.kidSafe)
    }
}
