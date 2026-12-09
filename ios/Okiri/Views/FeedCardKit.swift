//
//  FeedCardKit.swift
//  Okiri
//
//  Wave 5, the card overhaul: the shared pieces every feed card is drawn with, so the
//  whole feed keeps one bold, image-led look (owner, 8 December 2026: "Every card
//  visually striking … every scroll should grab attention"):
//   • `FeedCardGround`: a family's ground — its gradient, a glow and a big faint symbol;
//   • `FeedKickerChip`: the small glass label naming what a card is ("NEWS", "MINI LESSON");
//   • `FeedCreatorRowView`: avatar monogram, name and one detail line; the name opens the
//     source's page (`SourceRef`) or, when there is none, the details sheet;
//   • `FeedBadgeChip`: a badge next to the creator ("EN → FR", "Music", "By Okiri");
//   • `FeedArticleCover`: a news, story or discover card's photo, or the designed
//     typographic cover when it has none or it fails to load (never a blank grey box);
//   • `FeedHeadlineSandwichView`: the headline sandwich and "Read it in <language>".
//
//  Feed cards are dark in both appearances (pass 3, light mode: full-bleed cards, Talk
//  scenes and quick checks stay dark), so these draw white on the family's colours.
//  What to draw comes from `FeedCardDesign.swift` and `HeadlineSandwich.swift` (view-free,
//  tested); these only draw it. No target-language text is authored here.
//

import Foundation
import SwiftUI

private enum KitLayout {
    static let watermarkSize: CGFloat = 260
    static let watermarkOpacity: Double = 0.07
    static let letterSize: CGFloat = 340
    static let letterOpacity: Double = 0.09
    static let glowRadius: CGFloat = 480
    static let glowOpacity: Double = 0.55
    static let avatar: CGFloat = 38
    static let avatarStroke: CGFloat = 1.5
    static let kickerTracking: CGFloat = 1.1
    static let secondarySize: CGFloat = 20
    static let hintSize: CGFloat = 12
    static let creatorNameSize: CGFloat = 15
    static let creatorDetailSize: CGFloat = 12
}

// MARK: - Ground

/// A family's ground: its gradient from top to bottom, a glow placed by the variant, and
/// the family's symbol large and faint. Decorative only.
struct FeedCardGround: View {
    let family: FeedCardFamily
    var variant: Int = 0
    var showsSymbol: Bool = true

    var body: some View {
        let palette = family.palette
        let center = FeedCardCover.glowCenter(variant: variant)
        ZStack {
            LinearGradient(colors: [Color(hex: palette.top), Color(hex: palette.bottom)],
                           startPoint: .top, endPoint: .bottom)
            RadialGradient(colors: [Color(hex: palette.glow).opacity(KitLayout.glowOpacity), .clear],
                           center: UnitPoint(x: center.x, y: center.y), startRadius: 0, endRadius: KitLayout.glowRadius)
            RadialGradient(colors: [Color(hex: palette.glow).opacity(KitLayout.glowOpacity * 0.35), .clear],
                           center: .bottomTrailing, startRadius: 0, endRadius: KitLayout.glowRadius * 0.8)
            if showsSymbol {
                Image(systemName: family.systemImage)
                    .font(.system(size: KitLayout.watermarkSize, weight: .black))
                    .foregroundStyle(.white.opacity(KitLayout.watermarkOpacity))
                    .rotationEffect(.degrees(-12))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    .offset(x: KitLayout.watermarkSize * 0.25, y: KitLayout.watermarkSize * 0.2)
            }
        }
        .clipped()
        .accessibilityHidden(true)
    }
}

// MARK: - Kicker

/// The small glass label naming what a card is.
struct FeedKickerChip: View {
    let label: String
    let systemImage: String
    var tint: Color? = nil
    /// Extra text after the label ("A2", "≈ B1"), read with it.
    var trailing: String? = nil

    var body: some View {
        GlassPill(tint: tint) {
            Image(systemName: systemImage)
                .imageScale(.small)
            Text(label.uppercased())
                .tracking(KitLayout.kickerTracking)
                .lineLimit(1)
            if let trailing {
                Text("·")
                Text(trailing)
                    .lineLimit(1)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(trailing.map { "\(label), \($0)" } ?? label)
    }
}

extension FeedKickerChip {
    /// The kicker for a card: its family's label, symbol and glow.
    init(item: FeedItem, trailing: String? = nil) {
        let family = FeedCardFamily.of(item)
        self.init(label: FeedCardFamily.kicker(for: item), systemImage: family.systemImage,
                  tint: Color(hex: family.palette.glow).opacity(0.45), trailing: trailing)
    }

    /// The kicker for a family (a card that only knows its family).
    init(family: FeedCardFamily, label: String? = nil, trailing: String? = nil) {
        self.init(label: label ?? family.kicker, systemImage: family.systemImage,
                  tint: Color(hex: family.palette.glow).opacity(0.45), trailing: trailing)
    }
}

// MARK: - Creator row

/// Avatar monogram, the creator's name and one detail line. The whole row is one button:
/// it opens the source's page, or the details sheet when the card has no page to open.
struct FeedCreatorRowView: View {
    let line: FeedCreatorLine
    let family: FeedCardFamily
    let onTap: () -> Void

    @ScaledMetric(relativeTo: .subheadline) private var avatarScale: CGFloat = 1

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: Space.sm) {
                avatar
                VStack(alignment: .leading, spacing: 1) {
                    HStack(spacing: 4) {
                        Text(line.name)
                            .scaledFont(KitLayout.creatorNameSize, weight: .bold)
                            .foregroundStyle(.white)
                            .lineLimit(1)
                        if line.isOfficial {
                            Image(systemName: "checkmark.seal.fill")
                                .imageScale(.small)
                                .foregroundStyle(Theme.primaryText)
                        }
                        if line.opensSource {
                            Image(systemName: "chevron.right")
                                .imageScale(.small)
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.white.opacity(0.7))
                        }
                    }
                    if let detail = line.detail {
                        Text(detail)
                            .scaledFont(KitLayout.creatorDetailSize, weight: .semibold)
                            .foregroundStyle(.white.opacity(0.78))
                            .lineLimit(1)
                    }
                }
            }
            .padding(.leading, 4)
            .padding(.trailing, Space.md)
            .padding(.vertical, 4)
            .frame(minHeight: Theme.minimumHitTarget)
            .glassSurface(in: Capsule(), interactive: true)
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(line.accessibilityLabel)
        .accessibilityHint(line.accessibilityHint)
        .accessibilityAddTraits(.isButton)
    }

    private var avatar: some View {
        let size = KitLayout.avatar * Theme.chromeScale(avatarScale)
        let palette = family.palette
        return Text(line.monogram)
            .font(.system(size: size * 0.46, weight: .heavy, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(
                Circle().fill(LinearGradient(colors: [Color(hex: palette.glow), Color(hex: palette.top)],
                                             startPoint: .topLeading, endPoint: .bottomTrailing))
            )
            .overlay(Circle().stroke(Color.white.opacity(0.85), lineWidth: KitLayout.avatarStroke))
            .accessibilityHidden(true)
    }
}

// MARK: - Badge

/// A badge next to the creator: a reverse video's language pair, "Music", "By Okiri".
struct FeedBadgeChip: View {
    let badge: FeedCardChrome.Badge
    let context: FeedCardContext

    var body: some View {
        GlassPill(tint: tint) {
            Image(systemName: badge.systemImage)
                .imageScale(.small)
            Text(badge.label)
                .lineLimit(1)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(badge.accessibilityLabel(nativeName: context.nativeName, targetName: context.targetName))
    }

    private var tint: Color? {
        switch badge {
        case .reverse: return Theme.secondary.opacity(0.6)
        case .official: return Theme.primary.opacity(0.5)
        case .music: return nil
        }
    }
}

// MARK: - Article cover

/// A news, story or discover card's cover: its photo filling the page, or the designed
/// typographic cover while it loads, when it fails, and when there is none.
struct FeedArticleCover: View {
    let cover: FeedCardCover
    @Binding var displayedPhotoURL: String?

    var body: some View {
        switch cover {
        case .image(let url):
            AsyncImage(url: URL(string: url)) { phase in
                Group {
                    if let photo = phase.image {
                        photo.resizable().scaledToFill()
                    } else {
                        EditorialCoverArt()
                    }
                }
                .onChange(of: phase.image == nil ? nil : url, initial: true) { _, value in
                    displayedPhotoURL = value
                }
            }
        case .typographic:
            EditorialCoverArt()
        }
    }
}

// MARK: - Headline sandwich

/// The headline block of a news, story or discover card: the big line, the short target
/// line under it, the hold-to-reveal native headline, and "Read it in <language>".
struct FeedHeadlineSandwichView: View {
    let sandwich: HeadlineSandwich
    let context: FeedCardContext
    let onRead: () -> Void
    var paper = false
    var readLabel: String? = nil

    /// True while the learner presses the headline (or asked for it with VoiceOver).
    @State private var holding = false
    @State private var revealedByAction = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var showsNative: Bool { sandwich.hasHoldReveal && (holding || revealedByAction) }
    private var primaryText: String { showsNative ? (sandwich.revealOnHold ?? sandwich.primary) : sandwich.primary }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            headline
            if let secondary = sandwich.secondary {
                Text(secondary)
                    .scaledSerifDisplay(KitLayout.secondarySize, weight: .semibold)
                    .foregroundStyle(paper ? Theme.feedForest : Theme.primaryText)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if sandwich.hasHoldReveal {
                Label("Press and hold for \(context.nativeName)", systemImage: "hand.tap.fill")
                    .scaledFont(KitLayout.hintSize, weight: .semibold)
                    .foregroundStyle(paper ? Theme.feedInk.opacity(0.75) : .white.opacity(0.7))
                    .accessibilityHidden(true)
            }
            if paper {
                Button(action: onRead) {
                    Label(readLabel ?? sandwich.readLabel, systemImage: "arrow.right")
                        .foregroundStyle(Theme.feedForest)
                        .minimumHitTarget()
                }
                .buttonStyle(.plain)
                .fontWeight(.semibold)
            } else {
                Button(action: onRead) {
                    Label(sandwich.readLabel, systemImage: "book.fill")
                }
                .buttonStyle(PrimaryCapsuleButtonStyle(fullWidth: false))
                .padding(.top, Space.xs)
            }
        }
    }

    private var headline: some View {
        Text(primaryText)
            .scaledFont(CGFloat(FeedCardHeadline.size(for: primaryText)), weight: .heavy)
            .tracking(-0.4)
            .foregroundStyle(paper ? Theme.feedInk : .white)
            .lineLimit(Tuning.feedCardHeadlineMaxLines)
            .minimumScaleFactor(0.8)
            .fixedSize(horizontal: false, vertical: true)
            .shadow(color: paper ? .clear : .black.opacity(0.45), radius: 8, y: 2)
            .contentTransition(.opacity)
            .animation(Theme.motion(.easeOut(duration: 0.15), reduceMotion: reduceMotion), value: showsNative)
            .onLongPressGesture(minimumDuration: Tuning.feedHeadlineRevealPressSeconds, maximumDistance: 24,
                                perform: {}, onPressingChanged: pressing)
            .accessibilityAddTraits(.isHeader)
            .accessibilityHint(sandwich.hasHoldReveal ? HeadlineSandwich.revealHint(nativeLanguageName: context.nativeName) : "")
            .accessibilityAction(named: Text(revealActionName)) { revealedByAction.toggle() }
    }

    private var revealActionName: String {
        sandwich.hasHoldReveal ? HeadlineSandwich.revealHint(nativeLanguageName: context.nativeName) : "Headline"
    }

    private func pressing(_ isPressing: Bool) {
        guard sandwich.hasHoldReveal else { return }
        if isPressing && !holding { Haptics.select() }
        holding = isPressing
    }
}


/// Shared paper surface for short reading and speaking invitations.
struct FeedPaperPanel<Content: View>: View {
    var inset: CGFloat = Space.lg
    @ViewBuilder let content: Content

    var body: some View {
        content
            .padding(inset)
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(Theme.feedInk)
            .background(Theme.feedPaper, in: RoundedRectangle(cornerRadius: 24))
    }
}
