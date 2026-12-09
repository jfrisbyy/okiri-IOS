//
//  KidsRootView.swift
//  OkiriKids
//
//  First run (no profiles yet): a friendly fox asks for a grown-up, with the parent entry button
//  big and in the middle. Otherwise the profile picker; once a child is chosen, Today's adventure.
//

import SwiftUI

struct KidsRootView: View {
    let model: KidsAppModel

    var body: some View {
        Group {
            if model.profiles.isEmpty {
                WelcomeFoxView(model: model)
            } else if model.activeProfileId != nil {
                AdventureView(model: model)
            } else {
                ProfilePickerView(model: model)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: model.activeProfileId)
        .animation(.easeInOut(duration: 0.35), value: model.profiles.isEmpty)
    }
}

/// "Hi! Ask a grown-up to set me up." The only thing to do here is fetch a grown-up.
private struct WelcomeFoxView: View {
    let model: KidsAppModel
    @State private var greeted = false

    private let line = "Hi! Ask a grown-up to set me up."

    var body: some View {
        VStack(spacing: 28) {
            Spacer()
            Button {
                model.audio.say(line, language: "en")
            } label: {
                FoxView(pose: .wave, size: 220)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("The fox. Tap to hear it again.")

            Text(line)
                .font(KidsStyle.title)
                .foregroundStyle(KidsStyle.ink)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)

            ParentEntryButton(model: model, prominent: true)
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .kidsBackground()
        .task {
            guard !greeted else { return }
            greeted = true
            await model.pause(0.6)
            model.audio.say(line, language: "en")
        }
    }
}
