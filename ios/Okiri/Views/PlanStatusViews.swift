//
//  PlanStatusViews.swift
//  Okiri
//
//  The learner's plan on screen (monetization MZ-7, docs/monetization-spec.md §6.1): `EntitlementRefresh`, the home
//  view's modifier that asks the `entitlements` function at launch, at sign-in and on foreground; and
//  `PlanStatusRow`, Profile's plan line ("Okiri" in the all-open launch build). No StoreKit and no paywall this wave
//  (MZ-8, wave 5). Thin: the words are PaywallPolicy.planLine.
//

import Foundation
import SwiftUI

struct EntitlementRefresh: ViewModifier {
    let store: AppStore
    @Environment(\.scenePhase) private var scenePhase

    func body(content: Content) -> some View {
        content
            .task(id: store.lastSignedInUserId) { await store.refreshEntitlement() }
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { Task { await store.refreshEntitlement() } }
            }
    }
}

struct PlanStatusRow: View {
    @Environment(AppStore.self) private var store

    var body: some View {
        let state = store.entitlement
        let line = PaywallPolicy.planLine(state, now: Date())
        return HStack(spacing: 14) {
            Image(systemName: state.opensPaidLayer ? "sparkles" : "leaf.fill")
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(Circle().fill(state.opensPaidLayer ? Theme.primary : Theme.secondary))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(line.title).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                Text(line.detail).scaledFont(13).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, Space.lg)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: 26, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Your plan: \(line.title). \(line.detail)")
    }
}
