//
//  LearnTogetherParentViews.swift
//  OkiriKids
//
//  Learn-together in the grown-ups area (docs/okiri-kids-spec.md §5.7). Only reachable behind the
//  parental gate: "Play together now" for a child, the heritage control "We speak <language> at
//  home" (off by default), a count of times played together this week, and "Stop playing together".
//  Nothing about the grown-up is recorded: no name, no answers, no score; only a count of starts.
//

import Foundation
import SwiftUI

/// Per-child section in ChildDetailView.
struct LearnTogetherSection: View {
    let model: KidsAppModel
    let childId: UUID
    /// Closes the grown-ups area so the child's screen shows straight away.
    let closeArea: () -> Void

    private var record: KidsProfileRecord? { model.family.record(for: childId) }
    private var isOn: Bool { model.isLearningTogether && model.activeProfileId == childId }
    private var timesThisWeek: Int { model.timesPlayedTogetherThisWeek(childId) }
    private var timesText: String { timesThisWeek == 1 ? "1 time" : "\(timesThisWeek) times" }

    private var languageName: String {
        let code = record?.profile.language ?? ""
        return Locale(identifier: "en").localizedString(forLanguageCode: code) ?? code
    }

    private var speaksAtHome: Binding<Bool> {
        Binding(get: { record?.controls.speaksLanguageAtHome ?? false }, set: { on in
            model.setSpeaksLanguageAtHome(on, for: childId)
        })
    }

    var body: some View {
        Section {
            if isOn {
                Button("Stop playing together", role: .destructive) {
                    model.endPlayingTogether()
                }
            } else {
                Button {
                    model.startPlayingTogether(childId)
                    closeArea()
                } label: {
                    Label("Play together now", systemImage: "person.2.fill")
                }
            }
            Toggle("We speak \(languageName) at home", isOn: speaksAtHome)
            if timesThisWeek > 0 {
                LabeledContent("Played together this week", value: timesText)
            }
        } header: {
            Text("Play together")
        } footer: {
            Text("Sit with your child: a small line shows you each word's meaning with a button to hear it, and some games take turns. Only your child's answers count; nothing about you is recorded. It ends when the adventure is left or you stop it here. With \"We speak \(languageName) at home\" on, the end of a shared adventure suggests a few words to use at home.")
        }
    }
}

/// At the top of the grown-ups area while a child is playing together.
struct LearnTogetherNowSection: View {
    let model: KidsAppModel
    let onClose: () -> Void

    var body: some View {
        if model.isLearningTogether, let child = model.activeProfile {
            Section {
                Button("Keep playing together") { onClose() }
                Button("Stop playing together", role: .destructive) {
                    model.endPlayingTogether()
                    onClose()
                }
            } header: {
                Text("Playing together with \(child.nickname)")
            } footer: {
                Text("If you stop, \(child.nickname) carries on alone; the game on screen starts again.")
            }
        }
    }
}
