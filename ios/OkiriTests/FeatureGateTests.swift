//
//  FeatureGateTests.swift
//  OkiriTests
//
//  MZ-7: the one gate for paid taps (docs/monetization-spec.md §5.1, §9.1, AC1). The YouTube rule is proven over
//  every combination: on a video surface nothing is ever presented (no paywall, no account prompt), whatever the
//  feature, plan, status, free-taste count or switch.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeatureGateTests {
    private func state(_ plan: EntitlementPlan, tier: PoolFeedEntitlement, status: EntitlementStatus = .active) -> EntitlementState {
        EntitlementState(plan: plan, tier: tier, status: status, expiresAt: nil, willRenew: nil, inIntroOffer: false,
                         origin: .server, allowances: .none)
    }

    private var everyState: [EntitlementState] {
        var all: [EntitlementState] = [.guest]
        for plan in EntitlementPlan.allCases {
            for status in EntitlementStatus.allCases {
                for tier in [PoolFeedEntitlement.free, .paid] { all.append(state(plan, tier: tier, status: status)) }
            }
        }
        return all
    }

    @Test func theYouTubeRuleNothingIsEverPresentedOnAVideoSurface() {
        var checked = 0
        for feature in PaidFeature.allCases {
            for s in everyState {
                for used in 0...8 {
                    for enabled in [true, false] {
                        let context = GateContext(surface: .video, freeTasteUsedToday: used, paywallEnabled: enabled)
                        let decision = FeatureGate.decide(feature, state: s, context: context)
                        #expect(!decision.isModal, "\(feature) \(s.plan) \(s.status) used \(used)")
                        if case .paywall = decision { Issue.record("a paywall on a video surface") }
                        checked += 1
                    }
                }
            }
        }
        #expect(checked > 1_000)
    }

    @Test func anOpenPlanAllowsEverythingEverywhere() {
        for plan in EntitlementPlan.allCases where plan != .free {
            for feature in PaidFeature.allCases {
                for surface in GateSurface.allCases {
                    #expect(FeatureGate.decide(feature, state: state(plan, tier: .paid), context: GateContext(surface: surface)) == .allow)
                }
            }
        }
    }

    @Test func aGuestGetsTheAccountPromptAFreeLearnerThePaywall() {
        let context = GateContext(surface: .screen)
        #expect(FeatureGate.decide(.kiri, state: .guest, context: context) == .accountPrompt)
        #expect(FeatureGate.decide(.kiri, state: .free(), context: context) == .paywall(.kiri, .subscribe))
        #expect(FeatureGate.decide(.reviews, state: .free(), context: context) == .paywall(.reviews, .subscribe))
        #expect(FeatureGate.decide(.repeatLevelCheck, state: .free(), context: context) == .paywall(.levelCheck, .subscribe))
        #expect(FeatureGate.decide(.personalRewrite, state: .free(), context: context) == .paywall(.articleReader, .subscribe))
        #expect(FeatureGate.decide(.speaking, state: .free(), context: context) == .paywall(.scenes, .subscribe))
    }

    @Test func theFreeTasteTwoCardsAndFiveGlossesADay() {
        let free = EntitlementState.free()
        #expect(FeatureGate.decide(.lessons, state: free, context: GateContext(surface: .card)) == .allowWithin(remaining: 2))
        #expect(FeatureGate.decide(.lessons, state: free, context: GateContext(surface: .card, freeTasteUsedToday: 1)) == .allowWithin(remaining: 1))
        #expect(FeatureGate.decide(.lessons, state: free, context: GateContext(surface: .card, freeTasteUsedToday: 2)) == .paywall(.learningCard, .subscribe))
        #expect(FeatureGate.decide(.tapToLearn, state: free, context: GateContext(surface: .video, freeTasteUsedToday: 4)) == .allowWithin(remaining: 1))
        #expect(FeatureGate.decide(.tapToLearn, state: free, context: GateContext(surface: .video, freeTasteUsedToday: 5)) == .hintOnVideo)
        #expect(FeatureGate.decide(.tapToLearn, state: .guest, context: GateContext(surface: .video, freeTasteUsedToday: 0)) == .allowWithin(remaining: 5),
                "guests get the taste too")
        #expect(FeatureGate.decide(.kiri, state: free, context: GateContext(surface: .screen, freeTasteUsedToday: 0)) != .allowWithin(remaining: 0))
        #expect(PaidFeature.allCases.filter(\.hasFreeTaste) == [.tapToLearn, .lessons])
    }

    @Test func aPaymentProblemShowsTheUpdatePaymentVariant() {
        let retry = EntitlementState.free(status: .billingRetry)
        #expect(FeatureGate.decide(.kiri, state: retry, context: GateContext(surface: .screen)) == .paywall(.kiri, .updatePayment))
    }

    @Test func thePaywallSwitchOffAllowsEveryTap() {
        #expect(FeatureGate.decide(.kiri, state: .free(), context: GateContext(surface: .screen, paywallEnabled: false)) == .allow)
    }

    @Test func noPaywallMomentForAVideoIsEverChosenOffAVideo() {
        for feature in PaidFeature.allCases {
            #expect(FeatureGate.moment(for: feature, surface: .card) != .videoTap)
            #expect(FeatureGate.moment(for: feature, surface: .screen) != .videoTap)
        }
    }

    // MARK: Guests and the sign-in call to action (store phase B)

    @Test func aGuestGetsASignInPromptAndOnlyAQuietLineOnAVideoSurface() {
        for surface in GateSurface.allCases {
            #expect(FeatureGate.guestAccess(isGuest: false, surface: surface, backendAvailable: true) == .open)
            #expect(FeatureGate.guestAccess(isGuest: true, surface: surface, backendAvailable: false) == .open,
                    "a build with no backend keeps its own unavailable copy")
            let guest = FeatureGate.guestAccess(isGuest: true, surface: surface, backendAvailable: true)
            #expect(guest.asksToSignIn)
            #expect(guest == (surface == .video ? .signInHint : .signInPrompt), "the YouTube rule: no button on a video surface")
        }
    }

    /// A guest is shown every card kind (owner, 11 December 2026). The cards whose own action needs a session are
    /// the Talk and Text scenes (the tutor) and the speaking prompts, Say it included (speech recognition): for a
    /// guest their action shows the sign-in call to action, and no other card's does.
    @Test func aGuestsTapOnACardThatNeedsASessionAsksToSignIn() {
        let needsSession: [FeedKind: PaidFeature] = [.talkScene: .kiri, .textScene: .kiri, .speakPrompt: .speaking]
        for kind in FeedKind.allCases {
            let item = FeedItem(id: "\(kind.rawValue):1", kind: kind, topic: .learning, level: .A1, title: "t",
                                source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
            #expect(GuestCardGate.feature(for: item) == needsSession[kind])
            #expect(GuestCardGate.signInFeature(for: item, access: .open) == nil, "with a session the action runs")
            for access in [GuestAccess.signInPrompt, .signInHint] {
                #expect(GuestCardGate.signInFeature(for: item, access: access) == needsSession[kind])
            }
        }
        for feature in needsSession.values {
            #expect(GuestAccessCopy.title(feature).hasPrefix("Sign in") && !GuestAccessCopy.message(feature).isEmpty)
        }
    }

    @Test func theSignInCopyNeverSaysTheBuildIsMissingAFeature() {
        for feature in PaidFeature.allCases {
            let lines = [GuestAccessCopy.title(feature), GuestAccessCopy.message(feature), GuestAccessCopy.hint(feature)]
            for line in lines {
                #expect(!line.isEmpty && !line.lowercased().contains("build") && !line.lowercased().contains("not available"))
            }
            #expect(GuestAccessCopy.title(feature).hasPrefix("Sign in"))
            #expect(GuestAccessCopy.hint(feature).contains("Sign in under Settings"))
        }
        let signedOut = [TranscriptCopy.signedOutTitle, TranscriptCopy.signedOutMessage, VideoFeedCopy.signedOutTitle,
                         VideoFeedCopy.signedOutMessage, SystemVoiceReason.signedOutNotice,
                         TranscriptCopy.coverageFootnote(.english(.failed(.noKey)), signedOut: true) ?? "",
                         TranscriptCopy.coverageFootnote(.partlyEnglish(englishLines: 2, stop: .failed(.noKey)), signedOut: true) ?? ""]
        for line in signedOut {
            #expect(!line.isEmpty && !line.contains("build") && line.lowercased().contains("sign in"))
        }
        #expect(TranscriptCopy.coverageFootnote(.english(.failed(.offline)), signedOut: true)
                == TranscriptCopy.coverageFootnote(.english(.failed(.offline))), "only the no-session stop changes")
    }
}
