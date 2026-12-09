//
//  FeedSpeakCard.swift
//  Okiri
//
//  The open speaking prompt of For you (the native kit's "Speaking in the feed"
//  board): the prompt large on cream paper, and the learner's own recording made
//  right here in the feed. Nothing opens over the feed; scrolling away keeps
//  whatever was said in the private journal.
//

import Foundation
import SwiftUI

private enum Layout {
    /// Side margins of the prompt page.
    static let margin: CGFloat = 24
    /// The prompt line and the action.
    static let promptSize: CGFloat = 42
    static let actionHeight: CGFloat = 48
    static let actionRadius: CGFloat = 11
}

// MARK: - Speak prompt

/// A bundled speaking prompt: the French large, the challenge in English, the
/// words to use, and a mic that opens Speak with it.
struct FeedSpeakPromptCard: View {
    let item: FeedItem
    let targetName: String
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onSpeak: () -> Void

    var body: some View {
        ZStack(alignment: .top) {
            Theme.kitForest
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .accessibilityHidden(true)
            Theme.kitCream
                .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                .padding(.bottom, insets.bottom)
                .accessibilityHidden(true)
            if let prompt = item.speakPrompt {
                ViewThatFits(in: .vertical) {
                    content(prompt)
                        .frame(maxHeight: .infinity, alignment: .top)
                    ScrollView { content(prompt) }
                        .scrollIndicators(.hidden)
                }
                .padding(.horizontal, Layout.margin)
                .padding(.top, insets.top)
                .padding(.bottom, insets.bottom + Space.lg)
                .environment(\.colorScheme, .light)
            }
        }
    }

    private func content(_ prompt: SpeakingPrompt) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            kicker
            Text(prompt.text)
                .kitDisplay(Layout.promptSize)
                .foregroundStyle(Theme.kitForest)
                .minimumScaleFactor(0.6)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if !prompt.challenge.isEmpty {
                Text(prompt.challenge)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !prompt.vocabularyFocus.isEmpty {
                Text(prompt.vocabularyFocus.joined(separator: " · "))
                    .kitSans(14)
                    .foregroundStyle(Theme.kitInk)
                    .accessibilityLabel("Suggested words: \(prompt.vocabularyFocus.joined(separator: ", "))")
            }
            Spacer(minLength: Space.lg)
            speakButton
            Text("Opens your private journal. The microphone starts only when you tap record.")
                .kitSans(11)
                .foregroundStyle(Theme.kitSoft)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var kicker: some View {
        Label("Speak · Free expression", systemImage: "waveform")
            .kitSans(12, weight: .semibold)
            .foregroundStyle(Theme.kitMoss)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Private Speak, free expression")
    }

    private var speakButton: some View {
        Button(action: onSpeak) {
            HStack(spacing: Space.sm) {
                Image(systemName: "mic")
                    .accessibilityHidden(true)
                Text("Start speaking")
            }
            .kitSans(15, weight: .semibold)
            .foregroundStyle(Theme.kitCream)
            .frame(maxWidth: .infinity, minHeight: Layout.actionHeight)
            .background(Theme.kitForest,
                        in: RoundedRectangle(cornerRadius: Layout.actionRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Open Speak")
        .accessibilityHint("Opens this \(targetName) prompt in your private journal")
        .accessibilityIdentifier("feed-open-speak")
    }
}
