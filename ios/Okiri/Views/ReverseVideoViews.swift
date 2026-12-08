//
//  ReverseVideoViews.swift
//  Okiri
//
//  Wave 5, reverse videos: the small "AI subtitles" label under a reverse card's subtitle line (the
//  language-pair badge is `FeedBadgeChip`). Thin: the rule is `ReverseVideo.subtitlesLabel(for:)`.
//

import SwiftUI

/// "AI subtitles": the reverse card's subtitles were translated by AI (and checked), said plainly.
struct FeedAISubtitlesLabel: View {
    let text: String

    var body: some View {
        HStack(spacing: Space.xs) {
            Image(systemName: "sparkles")
                .imageScale(.small)
            Text(text)
                .lineLimit(1)
        }
        .scaledFont(12, weight: .semibold)
        .foregroundStyle(.white.opacity(0.8))
        .shadow(color: .black.opacity(0.6), radius: 3, y: 1)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Subtitles translated by AI")
    }
}
