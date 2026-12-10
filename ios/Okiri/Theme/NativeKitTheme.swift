//
//  NativeKitTheme.swift
//  Okiri
//
//  The owner's native design kit (design/native-kit/, December 2026) as shared tokens: warm paper,
//  deep green, restrained peach and amber selection accents, hairline rules, and the editorial
//  serif display type. Every kit surface (the feed's post chrome, the account menu, the feed
//  picker, My learning, creator pages, the editorial and practice cards) reads these instead of
//  hard-coding a colour or a font. Values are the kit prototype's own (references/navigation/
//  prototype.html and references/motion/swipe.html).
//
//  `nonisolated` for the same reason as the tokens in Theme.swift.
//

import Foundation
import SwiftUI

extension Theme {
    // MARK: Paper surfaces

    /// A full page of warm paper (My learning, a creator page, a reader).
    nonisolated static let kitPaper = Color(hex: "F9F5EB")
    /// A floating card of paper over a post (the account menu, the feed picker).
    nonisolated static let kitMenuPaper = Color(hex: "FFFCF6")
    /// A warmer excerpt paper (illustrated book, speaking prompt).
    nonisolated static let kitCream = Color(hex: "F6ECD3")
    /// The soft sand of a micro lesson or a brief.
    nonisolated static let kitSand = Color(hex: "F1E7D7")
    /// The pale sage of a field note or a magazine spread.
    nonisolated static let kitSage = Color(hex: "EDEEDD")
    /// The blush of a dialogue excerpt.
    nonisolated static let kitBlush = Color(hex: "F2DDD2")
    /// The track of a segmented control on paper.
    nonisolated static let kitSegment = Color(hex: "EEEDE5")
    /// A quiet fill on paper (a pressed row, a soft chip).
    nonisolated static let kitFill = Color(hex: "EDE7DA")
    /// A green-tinted note on paper ("In French", feedback).
    nonisolated static let kitMint = Color(hex: "E3EADB")

    // MARK: Ink

    nonisolated static let kitInk = Color(hex: "222721")
    /// Secondary text on paper: 5.3:1 on `kitPaper`.
    nonisolated static let kitSoft = Color(hex: "5F655B")
    /// Hairlines on paper.
    nonisolated static let kitRule = Color(hex: "D9DACF")
    /// Borders of a control on paper.
    nonisolated static let kitBorder = Color(hex: "DEDFD4")

    // MARK: Greens

    /// The primary action on paper ("Show posts", "Start", a selected stream).
    nonisolated static let kitTeal = Color(hex: "174D40")
    /// A dark editorial block on paper ("Next practice", a class assignment).
    nonisolated static let kitForest = Color(hex: "293B31")
    /// The feed's ground behind a post while its picture loads.
    nonisolated static let kitFeedGround = Color(hex: "24372B")
    /// A selected format's wash, its border, and its text.
    nonisolated static let kitSelectedFill = Color(hex: "E2EFE2")
    nonisolated static let kitSelectedStroke = Color(hex: "86B29E")
    /// An activity bar, a practice-mix key.
    nonisolated static let kitMoss = Color(hex: "627762")
    /// The pale lime of a round "Pick up" or "Reveal" control over a picture.
    nonisolated static let kitLime = Color(hex: "E4F0BE")

    // MARK: Accents

    /// The amber rule under a selected tab, today's bar, a progress rule.
    nonisolated static let kitAmber = Color(hex: "B95934")
    /// Amber as text on paper (4.9:1 on `kitPaper`).
    nonisolated static let kitAmberText = Color(hex: "A04A27")
    /// The clay ground of a creator's monogram on a creator page.
    nonisolated static let kitClay = Color(hex: "7C4C36")
    /// A pressed or "on" action over a picture (Show again requested), an underlined caption word.
    nonisolated static let kitPeach = Color(hex: "FFCA91")
    /// The italic second line of a display headline over a dark picture.
    nonisolated static let kitApricot = Color(hex: "F3B98A")
    /// Honey (practice mix: reading) and olive (practice mix: review).
    nonisolated static let kitHoney = Color(hex: "C9A160")
    nonisolated static let kitOlive = Color(hex: "8B9072")
    /// The highlight behind a native-language span in a Speak transcript.
    nonisolated static let kitHighlight = Color(hex: "F6DDA6")

    // MARK: Dark editorial grounds

    /// A podcast card's near-black brown and a music card's night blue.
    nonisolated static let kitEspresso = Color(hex: "1E1915")
    nonisolated static let kitNight = Color(hex: "1F1D3C")
    /// A conversation scenario's deep green ground.
    nonisolated static let kitPine = Color(hex: "1F302B")

    // MARK: Editorial cards

    /// The deep plum of a dialogue excerpt's display headline on blush paper.
    nonisolated static let kitPlum = Color(hex: "3D2A45")

    // MARK: Scrims

    /// The fixed toolbar's scrim over the top of a post (kit: #18261e at 45% → 23% → clear).
    static let kitToolbarScrim = LinearGradient(
        stops: [.init(color: Color(hex: "18261E").opacity(0.46), location: 0),
                .init(color: Color(hex: "18261E").opacity(0.23), location: 0.65),
                .init(color: .clear, location: 1)],
        startPoint: .top, endPoint: .bottom)

    /// The scrim under a post's caption (kit: #141c14 at 80% → clear by 47% of the page).
    static let kitCaptionScrim = LinearGradient(
        stops: [.init(color: .clear, location: 0.53),
                .init(color: Color(hex: "141C14").opacity(0.8), location: 1)],
        startPoint: .top, endPoint: .bottom)

    /// The wash over a wide post's blurred extension of its own artwork.
    static let kitWideWash = LinearGradient(
        stops: [.init(color: Color(hex: "233B4A").opacity(0.18), location: 0),
                .init(color: Color(hex: "304B47").opacity(0.31), location: 0.39),
                .init(color: Color(hex: "263E3C").opacity(0.73), location: 1)],
        startPoint: .top, endPoint: .bottom)
}

// MARK: - Kit metrics

/// Layout values shared by kit surfaces (points at the default text size).
enum KitMetrics {
    /// A post's caption block: leading and trailing margins, and its distance from the bottom safe edge.
    static let deckLeading: CGFloat = 19
    static let deckTrailing: CGFloat = 15
    static let deckBottom: CGFloat = 15
    /// Trailing room the caption and byline keep clear of the save and show-again actions.
    static let actionClearance: CGFloat = 44
    /// The byline's avatar and the toolbar's avatar.
    static let bylineAvatar: CGFloat = 29
    static let toolbarAvatar: CGFloat = 32
    /// The toolbar's row height and the room a page keeps under the status bar for it.
    static let toolbarHeight: CGFloat = 52
    /// A paper page's side margin and a menu card's corner.
    static let pageMargin: CGFloat = 19
    static let menuRadius: CGFloat = 23
    /// Hairline width.
    static let rule: CGFloat = 1
    /// A blurred extension of a wide post's artwork.
    static let wideBlur: CGFloat = 28
    /// The share of the page a wide post takes, leaving a glimpse of the next one.
    static let widePageShare: CGFloat = 0.9
}

// MARK: - Type

/// The kit's two voices: a tight grotesque for interface text and an editorial serif for display.
struct KitDisplayFont: ViewModifier {
    @ScaledMetric private var size: CGFloat
    private let weight: Font.Weight
    private let italic: Bool
    private let tracking: CGFloat

    init(size: CGFloat, weight: Font.Weight, italic: Bool, relativeTo style: Font.TextStyle) {
        _size = ScaledMetric(wrappedValue: size, relativeTo: style)
        self.weight = weight
        self.italic = italic
        // The kit sets its serif display about 6% tight.
        tracking = -size * 0.045
    }

    func body(content: Content) -> some View {
        content
            .font(italic ? Font.system(size: size, weight: weight, design: .serif).italic()
                         : Font.system(size: size, weight: weight, design: .serif))
            .tracking(tracking)
    }
}

struct KitSansFont: ViewModifier {
    @ScaledMetric private var size: CGFloat
    private let weight: Font.Weight
    private let tracking: CGFloat

    init(size: CGFloat, weight: Font.Weight, tight: Bool, relativeTo style: Font.TextStyle) {
        _size = ScaledMetric(wrappedValue: size, relativeTo: style)
        self.weight = weight
        tracking = tight ? -size * 0.035 : 0
    }

    func body(content: Content) -> some View {
        content
            .font(.system(size: size, weight: weight))
            .tracking(tracking)
    }
}

extension View {
    /// The kit's editorial serif display type (a headline, a big number, a quote), scaled with the
    /// learner's text size. `italic` is the second, coloured line of a two-line display headline.
    func kitDisplay(_ size: CGFloat, weight: Font.Weight = .regular, italic: Bool = false) -> some View {
        modifier(KitDisplayFont(size: size, weight: weight, italic: italic,
                                relativeTo: Theme.textStyle(forSize: size)))
    }

    /// The kit's interface type: the system grotesque, slightly tight at heading sizes.
    func kitSans(_ size: CGFloat, weight: Font.Weight = .regular, tight: Bool = false) -> some View {
        modifier(KitSansFont(size: size, weight: weight, tight: tight,
                             relativeTo: Theme.textStyle(forSize: size)))
    }

    /// A hairline rule on paper.
    func kitRuleBelow(_ color: Color = Theme.kitRule) -> some View {
        overlay(alignment: .bottom) {
            Rectangle().fill(color).frame(height: KitMetrics.rule).accessibilityHidden(true)
        }
    }
}

/// A hairline on paper, as its own view.
struct KitRule: View {
    var color: Color = Theme.kitRule

    var body: some View {
        Rectangle().fill(color).frame(height: KitMetrics.rule).accessibilityHidden(true)
    }
}
