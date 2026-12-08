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
}
