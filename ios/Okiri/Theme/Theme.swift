//
//  Theme.swift
//  Okiri
//
//  Central design tokens. Since the December 2026 redesign (docs/redesign-spec.md) the
//  app is dark and full-bleed with Liquid Glass controls; the token NAMES are the
//  ones every screen already uses, and their VALUES are the dark palette, so the
//  whole app flips at once. Okiri orange and teal stay the brand colours.
//

import Foundation
import SwiftUI
import UIKit

// The project builds with SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor, so every
// declaration below would otherwise be MainActor-isolated. The design tokens
// are immutable `Sendable` values read from nonisolated code too (GapCategory.
// color, ReadDifficulty.color, PronunciationCategory.color, SpeakingData, and
// Theme.chromeScale), which produces "main actor-isolated static property ...
// can not be referenced from a nonisolated context" warnings -- a hard error
// under Swift 6 / strict concurrency. Marking them `nonisolated` (as `Config`
// already is) makes them readable from any isolation domain; keep the keyword.
enum Theme {
    nonisolated static let feedPaper = Color(hex: "FBF6EA")
    nonisolated static let feedForest = Color(hex: "203F35")
    nonisolated static let feedPeach = Color(hex: "F2CDB7")
    nonisolated static let feedInk = Color(hex: "252D26")

    // Backgrounds
    nonisolated static let background = Color(hex: "0C0A09")
    nonisolated static let backgroundSecondary = Color(hex: "171311")
    nonisolated static let backgroundTertiary = Color(hex: "221B18")
    nonisolated static let card = Color(hex: "1C1715")

    // Primary (orange)
    nonisolated static let primary = Color(hex: "F97316")
    nonisolated static let primaryLight = Color(hex: "3A1D0B")
    nonisolated static let primaryDark = Color(hex: "EA580C")
    nonisolated static let primaryGradientStart = Color(hex: "FB923C")
    nonisolated static let primaryGradientEnd = Color(hex: "F97316")

    // Secondary (teal)
    nonisolated static let secondary = Color(hex: "0D9488")
    nonisolated static let secondaryLight = Color(hex: "0B2E2B")

    // Accent
    nonisolated static let accent = Color(hex: "FDBA74")
    nonisolated static let accentLight = Color(hex: "2E2014")

    // Text
    nonisolated static let text = Color(hex: "F7F3F0")
    /// About 68% white: 10:1 on the dark ground — passes AA at any size.
    nonisolated static let textSecondary = Color(hex: "B3ADA9")
    /// De-emphasised, but still real text: about 55% white, 6.4:1 on the dark ground.
    nonisolated static let textMuted = Color(hex: "8F8986")
    nonisolated static let textLight = Color.white

    // Borders
    nonisolated static let border = Color.white.opacity(0.12)
    nonisolated static let borderLight = Color.white.opacity(0.06)

    // Status
    nonisolated static let success = Color(hex: "10B981")
    nonisolated static let successLight = Color(hex: "0B2B20")
    nonisolated static let warning = Color(hex: "F59E0B")
    nonisolated static let warningLight = Color(hex: "2E2208")
    nonisolated static let error = Color(hex: "EF4444")
    nonisolated static let errorLight = Color(hex: "2E1010")

    // Text-safe brand and status colours (UX-08). The bright tokens above are
    // for fills, icons and tints; as small TEXT on the dark ground or their own
    // dark tints the deeper ones fall short of AA. Use these for any text that is
    // coloured by brand or status.
    /// Orange text on the dark ground ("See all", stat values, links).
    nonisolated static let primaryText = Color(hex: "FDBA74")
    /// Success text on the dark ground ("Correct!", "Saved", met goals).
    nonisolated static let successText = Color(hex: "6EE7B7")
    /// Warning text on the dark ground (locked notes, retry links on warnings).
    nonisolated static let warningText = Color(hex: "FCD34D")
    /// Error text on the dark ground (failure notices, wrong answers).
    nonisolated static let errorText = Color(hex: "FCA5A5")

    // Purple (pronunciation / SRS accents)
    nonisolated static let purple = Color(hex: "7C3AED")
    nonisolated static let indigo = Color(hex: "4338CA")

    // Shadow tint: plain black on the dark ground.
    nonisolated static let shadowTint = Color.black

    // Gradients — eased to a smoother, slightly less saturated three-stop
    // ramp so headers read as premium rather than loud. These stay
    // MainActor-isolated: only views draw them.
    static let primaryGradient = LinearGradient(
        colors: [Color(hex: "FFA75C"), primaryGradientStart, primaryGradientEnd],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let tealGradient = LinearGradient(
        colors: [Color(hex: "14B8A6"), Color(hex: "0F766E")],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let indigoGradient = LinearGradient(
        colors: [Color(hex: "4338CA"), Color(hex: "312E81")],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
}

// MARK: - Design tokens

/// One spacing rhythm used app-wide so margins, gaps, and insets feel deliberate.
enum Space {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 28
    static let section: CGFloat = 24
}

/// One rounding scale: chips, standard cards, large hero cards.
enum Radius {
    static let chip: CGFloat = 10
    static let card: CGFloat = 16
    static let hero: CGFloat = 24
}

// MARK: - Accessibility tokens

extension Theme {
    /// Apple's minimum comfortable touch target, in points.
    nonisolated static let minimumHitTarget: CGFloat = 44


    /// The Dynamic Type text style a fixed point size is scaled against
    /// (Package G band mapping). Large sizes scale with the large title curve,
    /// small labels with the caption curve, so every piece of text grows in
    /// step with the learner's system text size.
    nonisolated static func textStyle(forSize size: CGFloat) -> Font.TextStyle {
        switch size {
        case 28...: return .largeTitle
        case 22..<28: return .title2
        case 19..<22: return .title3
        case 17..<19: return .body
        case 15..<17: return .subheadline
        case 13..<15: return .footnote
        default: return .caption
        }
    }

    /// A scaled `Font` VALUE for call sites that need a `Font`, not a modifier
    /// (`.font(x ? a : b)`, `Text` concatenation, a font stored in a struct).
    /// Pass `@Environment(\.sizeCategory)` so the value re-computes when the
    /// learner changes their text size. Prefer `.scaledFont(...)` elsewhere.
    static func scaledFontValue(
        _ size: CGFloat,
        weight: Font.Weight = .regular,
        design: Font.Design = .default,
        for sizeCategory: ContentSizeCategory,
        relativeTo style: Font.TextStyle? = nil
    ) -> Font {
        let metrics = UIFontMetrics(forTextStyle: uiTextStyle(style ?? textStyle(forSize: size)))
        let traits = UITraitCollection(preferredContentSizeCategory: uiContentSizeCategory(sizeCategory))
        let scaled = metrics.scaledValue(for: size, compatibleWith: traits)
        return .system(size: scaled, weight: weight, design: design)
    }

    /// `scaledFontValue` for call sites reading `@Environment(\.dynamicTypeSize)`,
    /// the non-deprecated way to observe the learner's text size.
    static func scaledFontValue(
        _ size: CGFloat,
        weight: Font.Weight = .regular,
        design: Font.Design = .default,
        for dynamicTypeSize: DynamicTypeSize,
        relativeTo style: Font.TextStyle? = nil
    ) -> Font {
        scaledFontValue(size, weight: weight, design: design,
                        for: contentSizeCategory(dynamicTypeSize), relativeTo: style)
    }

    nonisolated private static func contentSizeCategory(_ size: DynamicTypeSize) -> ContentSizeCategory {
        switch size {
        case .xSmall: return .extraSmall
        case .small: return .small
        case .medium: return .medium
        case .large: return .large
        case .xLarge: return .extraLarge
        case .xxLarge: return .extraExtraLarge
        case .xxxLarge: return .extraExtraExtraLarge
        case .accessibility1: return .accessibilityMedium
        case .accessibility2: return .accessibilityLarge
        case .accessibility3: return .accessibilityExtraLarge
        case .accessibility4: return .accessibilityExtraExtraLarge
        case .accessibility5: return .accessibilityExtraExtraExtraLarge
        @unknown default: return .large
        }
    }

    /// The animation to use given the learner's Reduce Motion setting: the
    /// original when motion is allowed, otherwise a short plain cross-fade
    /// (or nil when there was no animation to begin with) so state changes
    /// still settle without springing, bouncing or pulsing.
    nonisolated static func motion(_ animation: Animation?, reduceMotion: Bool) -> Animation? {
        guard reduceMotion else { return animation }
        return animation == nil ? nil : .easeInOut(duration: 0.15)
    }

    /// The transition to use given Reduce Motion: a plain cross-fade instead of
    /// anything that slides, scales or flies content across the screen.
    /// `Theme.motion` only governs `withAnimation`/`.animation`; a
    /// `.transition(...)` carries its own movement and needs this too.
    nonisolated static func transition(_ transition: AnyTransition, reduceMotion: Bool) -> AnyTransition {
        reduceMotion ? .opacity : transition
    }

    /// Ceiling on how far decorative chrome (icon circles, tiles)
    /// grows with the text size. Text itself is never capped, but a 44 pt circle
    /// scaled by the full accessibility curve (up to ~3.1x) would push every
    /// neighbouring control off screen, so containers stop here and their glyphs
    /// shrink to fit instead.
    nonisolated static let maxChromeScale: CGFloat = 1.6

    /// Clamp a raw `@ScaledMetric` multiplier for use on chrome dimensions.
    nonisolated static func chromeScale(_ raw: CGFloat) -> CGFloat {
        min(max(raw, 1), maxChromeScale)
    }

    /// Text colour light enough to read on this tint's 12% wash over the dark
    /// ground — the Pill / chip treatment. A deep brand hue on its own dark wash
    /// can sit near 2:1, so the label is walked toward white until it clears the
    /// AA floor for small text. (Before the dark redesign this walked toward
    /// black over a white wash.)
    static func readableOnTint(_ color: Color, minimumContrast: CGFloat = 4.5) -> Color {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        guard UIColor(color).getRed(&r, green: &g, blue: &b, alpha: &a) else { return color }
        var gr: CGFloat = 0, gg: CGFloat = 0, gb: CGFloat = 0, ga: CGFloat = 0
        _ = UIColor(Theme.background).getRed(&gr, green: &gg, blue: &gb, alpha: &ga)
        // The Pill background: the tint at 12% composited over the dark ground.
        let bg = relativeLuminance(r: 0.12 * r + 0.88 * gr, g: 0.12 * g + 0.88 * gg, b: 0.12 * b + 0.88 * gb)
        var lift: CGFloat = 0
        while lift < 0.95 {
            let fg = relativeLuminance(r: r + (1 - r) * lift, g: g + (1 - g) * lift, b: b + (1 - b) * lift)
            let ratio = (max(bg, fg) + 0.05) / (min(bg, fg) + 0.05)
            if ratio >= minimumContrast { break }
            lift += 0.05
        }
        return Color(red: Double(r + (1 - r) * lift), green: Double(g + (1 - g) * lift), blue: Double(b + (1 - b) * lift))
    }

    nonisolated private static func relativeLuminance(r: CGFloat, g: CGFloat, b: CGFloat) -> CGFloat {
        func channel(_ c: CGFloat) -> CGFloat {
            let c = min(max(c, 0), 1)
            return c <= 0.03928 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * channel(r) + 0.7152 * channel(g) + 0.0722 * channel(b)
    }

    nonisolated private static func uiTextStyle(_ style: Font.TextStyle) -> UIFont.TextStyle {
        switch style {
        case .largeTitle: return .largeTitle
        case .title: return .title1
        case .title2: return .title2
        case .title3: return .title3
        case .headline: return .headline
        case .subheadline: return .subheadline
        case .body: return .body
        case .callout: return .callout
        case .footnote: return .footnote
        case .caption: return .caption1
        case .caption2: return .caption2
        default: return .body
        }
    }

    nonisolated private static func uiContentSizeCategory(_ category: ContentSizeCategory) -> UIContentSizeCategory {
        switch category {
        case .extraSmall: return .extraSmall
        case .small: return .small
        case .medium: return .medium
        case .large: return .large
        case .extraLarge: return .extraLarge
        case .extraExtraLarge: return .extraExtraLarge
        case .extraExtraExtraLarge: return .extraExtraExtraLarge
        case .accessibilityMedium: return .accessibilityMedium
        case .accessibilityLarge: return .accessibilityLarge
        case .accessibilityExtraLarge: return .accessibilityExtraLarge
        case .accessibilityExtraExtraLarge: return .accessibilityExtraExtraLarge
        case .accessibilityExtraExtraExtraLarge: return .accessibilityExtraExtraExtraLarge
        @unknown default: return .large
        }
    }
}

// MARK: - Dynamic Type

/// Applies a system font whose point size follows the learner's text size.
/// SwiftUI has no `Font.system(size:relativeTo:)`, so the size is scaled with
/// `@ScaledMetric` against the text style the design size belongs to.
struct ScaledSystemFont: ViewModifier {
    @ScaledMetric private var size: CGFloat
    private let weight: Font.Weight
    private let design: Font.Design

    init(size: CGFloat, weight: Font.Weight, design: Font.Design, relativeTo style: Font.TextStyle) {
        _size = ScaledMetric(wrappedValue: size, relativeTo: style)
        self.weight = weight
        self.design = design
    }

    func body(content: Content) -> some View {
        content.font(.system(size: size, weight: weight, design: design))
    }
}

extension View {
    /// The Dynamic-Type-aware replacement for `.font(.system(size:weight:design:))`.
    /// `size` is the design size at the default (Large) text setting; it scales
    /// up and down with the system text size. When `relativeTo` is nil the text
    /// style is chosen from the size band (`Theme.textStyle(forSize:)`).
    func scaledFont(
        _ size: CGFloat,
        weight: Font.Weight = .regular,
        design: Font.Design = .default,
        relativeTo style: Font.TextStyle? = nil
    ) -> some View {
        modifier(ScaledSystemFont(size: size, weight: weight, design: design,
                                  relativeTo: style ?? Theme.textStyle(forSize: size)))
    }

    /// The Dynamic-Type-aware replacement for `.font(.serifDisplay(_:weight:))`.
    func scaledSerifDisplay(_ size: CGFloat, weight: Font.Weight = .bold) -> some View {
        scaledFont(size, weight: weight, design: .serif)
    }
}

// MARK: - Reduce Motion

/// `.animation(_:value:)` that honours the system Reduce Motion setting via
/// `Theme.motion(_:reduceMotion:)`.
struct ReducedMotionAnimation<V: Equatable>: ViewModifier {
    let animation: Animation?
    let value: V
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content.animation(Theme.motion(animation, reduceMotion: reduceMotion), value: value)
    }
}

extension View {
    /// Animate `value` changes with `animation`, falling back to a short plain
    /// cross-fade (or no animation) when the learner has Reduce Motion on.
    func reducedMotionAnimation<V: Equatable>(_ animation: Animation?, value: V) -> some View {
        modifier(ReducedMotionAnimation(animation: animation, value: value))
    }
}

/// `.transition(_:)` that collapses to a cross-fade under Reduce Motion.
struct ReducedMotionTransition: ViewModifier {
    let transition: AnyTransition
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content.transition(Theme.transition(transition, reduceMotion: reduceMotion))
    }
}

extension View {
    /// Use instead of `.transition(_:)` so content does not slide, scale or fly
    /// when the learner has asked the system for less motion.
    func reducedMotionTransition(_ transition: AnyTransition) -> some View {
        modifier(ReducedMotionTransition(transition: transition))
    }
}

// MARK: - Hit targets

extension View {
    /// Guarantees at least a 44×44 pt tappable area (small icon buttons, chips)
    /// without changing how the control is drawn.
    func minimumHitTarget() -> some View {
        frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
    }
}

extension Color {
    /// `nonisolated` so the palette above -- and the nonisolated model types
    /// that build colours from hex strings -- can call it outside the main actor.
    nonisolated init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b, a: UInt64
        switch hex.count {
        case 3:
            (r, g, b, a) = ((int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17, 255)
        case 8:
            (r, g, b, a) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b, a) = (int >> 16, int >> 8 & 0xFF, int & 0xFF, 255)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Reusable view modifiers

/// A single soft, layered "lift" used consistently so cards float gently
/// instead of looking stamped on. Pairs a tight contact shadow with a wider,
/// warm-tinted diffuse shadow.
struct SoftLift: ViewModifier {
    var radius: CGFloat = 16
    var y: CGFloat = 6
    var strength: Double = 1
    func body(content: Content) -> some View {
        content
            .shadow(color: Theme.shadowTint.opacity(0.06 * strength), radius: radius, x: 0, y: y)
            .shadow(color: Theme.shadowTint.opacity(0.04 * strength), radius: 2, x: 0, y: 1)
    }
}

extension View {
    func softLift(radius: CGFloat = 16, y: CGFloat = 6, strength: Double = 1) -> some View {
        modifier(SoftLift(radius: radius, y: y, strength: strength))
    }
}

struct CardStyle: ViewModifier {
    var padding: CGFloat = Space.lg
    var cornerRadius: CGFloat = Radius.card
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(Theme.card)
            .clipShape(.rect(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Theme.border.opacity(0.5), lineWidth: 0.5)
            )
            .softLift()
    }
}

extension View {
    func cardStyle(padding: CGFloat = Space.lg, cornerRadius: CGFloat = Radius.card) -> some View {
        modifier(CardStyle(padding: padding, cornerRadius: cornerRadius))
    }
}
