//
//  HomeView.swift
//  Okiri
//
//  Redesign pass 2 made the app feed-first: the home screen is `AppHomeView`
//  (For you with the Today card, the level ring and the avatar), and what the old
//  Home screen offered — the next lesson, the capstone, the practice modules,
//  the bridge into Reading, the retention and mastered numbers, the focus rows,
//  the tools — lives on Learn (`LearnView`), opened from the level ring.
//
//  This file keeps what both use: the full-screen sections and tools and their
//  one close button (UX-03), and the level guide sheet. `HomeView` itself
//  remains as the name an older call site may still present; it is the new home.
//

import Foundation
import SwiftUI

/// Full-screen sections reachable from Learn's practice modules and Library.
enum HomeSection: Int, Identifiable {
    case read = 1, speak = 2, watch = 3, deck = 4, listen = 5, converse = 6
    var id: Int { rawValue }

    /// The activity the section credits and is gated on; nil for the deck.
    var modality: LearningModality? {
        switch self {
        case .read: return .reading
        case .watch: return .watching
        case .speak, .converse: return .speaking
        case .listen: return .listening
        case .deck: return nil
        }
    }
}

/// Dedicated resource pages reachable from Learn's "Tools" row.
enum HomeResource: Int, Identifiable {
    case translator = 1, tenses, accent, idioms, gaps, scenarios
    var id: Int { rawValue }

    var label: String {
        switch self {
        case .translator: return "Translator"
        case .tenses: return "Tenses"
        case .accent: return "Accent"
        case .idioms: return "Idioms"
        case .gaps: return HomeCopy.progressTitle
        case .scenarios: return "Scenarios"
        }
    }

    var icon: String {
        switch self {
        case .translator: return "arrow.left.arrow.right"
        case .tenses: return "text.book.closed.fill"
        case .accent: return "waveform"
        case .idioms: return "quote.bubble.fill"
        case .gaps: return "map.fill"
        case .scenarios: return "bag.fill"
        }
    }

    /// The activity a resource is gated on; nil for reference tools that are
    /// always open (the translator, the accent guide, the learner's own gap map).
    var modality: LearningModality? {
        switch self {
        case .scenarios: return .speaking
        case .tenses, .idioms: return .reading
        case .translator, .accent, .gaps: return nil
        }
    }
}

/// The one way out of a full-screen Home section (UX-03). Each section draws it
/// in its OWN header, laid out with the title, so it can never sit on top of the
/// title or of a pushed screen's back button: a story pushed inside Read shows
/// only the reader's own back button. Sized like `ResourceHeader`'s back button.
struct SectionCloseButton: View {
    let action: () -> Void
    @ScaledMetric(relativeTo: .headline) private var typeScale: CGFloat = 1

    var body: some View {
        Button { Haptics.tap(); action() } label: {
            Image(systemName: "xmark")
                .scaledFont(16, weight: .semibold, relativeTo: .headline).foregroundStyle(.white)
                .frame(width: 36 * Theme.chromeScale(typeScale), height: 36 * Theme.chromeScale(typeScale))
                .background(.white.opacity(0.18), in: Circle())
                .overlay(Circle().stroke(.white.opacity(0.25), lineWidth: 0.5))
                .minimumHitTarget()
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Close")
        .accessibilityHint("Closes this screen")
    }
}

/// The old Home's name, kept so an older call site still compiles: it shows the
/// feed-first home.
struct HomeView: View {
    var body: some View {
        AppHomeView()
    }
}

// MARK: - Level guide

/// The CEFR levels, with the displayed level (`AppStore.certifiedLevel`, full
/// lessons passed) marked "In progress" and how to move up.
struct CEFRSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(AppStore.self) private var store

    private let levels: [(level: CEFRLevel, desc: String)] = [
        (.A1, "Introduce yourself, handle simple everyday interactions."),
        (.A2, "Describe routines, family, and make simple plans."),
        (.B1, "Handle travel, describe experiences and opinions."),
        (.B2, "Interact fluently on complex subjects."),
        (.C1, "Express ideas fluently for any purpose."),
        (.C2, "Understand virtually everything with precision."),
    ]

    var body: some View {
        let ring = store.levelRingBadge
        return NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    Text(ring.isFindingLevel ? ring.line : LearnPath.levelSheetLine(
                        placed: store.hasCompletedAssessment, assessedLevel: store.assessedLevel, level: ring.level))
                        .scaledFont(14).foregroundStyle(Theme.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)
                    ForEach(levels, id: \.level) { item in
                        levelRow(item.level, desc: item.desc, isCurrent: item.level == ring.displayedLevel)
                    }
                }
                .padding(20)
            }
            .background(AuraBackground())
            .navigationTitle("Levels")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { dismiss() } label: { Image(systemName: "xmark.circle.fill").foregroundStyle(Theme.textSecondary) }
                        .accessibilityLabel("Close")
                }
            }
        }
    }

    private func levelRow(_ level: CEFRLevel, desc: String, isCurrent: Bool) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                Text(level.rawValue)
                    .scaledFont(15, weight: .bold).foregroundStyle(Theme.primaryText)
                    .padding(.horizontal, 10).padding(.vertical, 5)
                    .background(Theme.primaryLight).clipShape(.rect(cornerRadius: 8))
                Text(LearnPath.bandName(level)).scaledFont(16, weight: .semibold).foregroundStyle(Theme.text)
                Spacer()
                if isCurrent {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.up.right")
                        Text("In progress")
                    }
                    .scaledFont(11, weight: .semibold)
                    .foregroundStyle(Theme.primaryText)
                    .padding(.horizontal, 8).padding(.vertical, 3)
                    .background(Theme.primaryLight).clipShape(.capsule)
                }
            }
            Text(desc).scaledFont(13).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .glassSurface(in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous)
            .stroke(isCurrent ? Theme.primary : .clear, lineWidth: 1.5))
        .accessibilityElement(children: .combine)
        .accessibilityValue(isCurrent ? "Current level" : "")
    }
}
