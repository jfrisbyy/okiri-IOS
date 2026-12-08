//
//  FeedContextSection.swift
//  Okiri
//
//  Context signals (wave 4; pass 3 notes, 8 December 2026: "the feed knows the
//  learner's context"): the switch in Feed preferences. On, the feed reads the time of
//  day, how long this sitting has gone on and the connection, and learns what this
//  learner does in each; off, it does neither. Nothing here leaves the phone. The view
//  only draws and calls `FeedContextPreference`. English UI copy only.
//

import Foundation
import SwiftUI

struct FeedContextSection: View {
    @State private var isOn: Bool = FeedContextPreference.isEnabled()

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text("Fit the feed to the moment")
                .scaledFont(20, weight: .semibold)
                .foregroundStyle(Theme.text)
            Toggle(isOn: binding) {
                Label("Use time of day and connection", systemImage: "clock.arrow.circlepath")
                    .scaledFont(16, weight: .semibold)
                    .foregroundStyle(Theme.text)
            }
            .tint(Theme.primary)
            .padding(Space.lg)
            .glassSurface(in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            Text("The feed learns what you like to do when, such as speaking practice in the evening, and leans that way. It never limits what you can see, and this stays on your phone.")
                .scaledFont(14)
                .foregroundStyle(Theme.textMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var binding: Binding<Bool> {
        Binding(get: { isOn },
                set: { value in
                    Haptics.select()
                    isOn = value
                    FeedContextPreference.setEnabled(value)
                })
    }
}
