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

// MARK: - Speak prompt

/// A bundled speaking prompt: the prompt large, the challenge in English, the
/// words to use, and the whole Guided round (record, transcript, feedback) run
/// in place by Speak's embedded presentation.
struct FeedSpeakPromptCard: View {
    let item: FeedItem
    let targetName: String
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    /// This post is the settled current page and the feed is active.
    let isActive: Bool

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
                SpeakView(embeddedPrompt: prompt, insets: insets, isActive: isActive)
                    .environment(\.colorScheme, .light)
                    .accessibilityElement(children: .contain)
                    .accessibilityLabel("\(targetName) speaking prompt")
            }
        }
    }
}
