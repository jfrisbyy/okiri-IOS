//
//  KidsStyle.swift
//  OkiriKids
//
//  Shared look for the child-facing screens: a warm cream paper ground with deep forest-green ink,
//  soft sage and peach chips, the fox orange kept as a small accent, rounded fonts that follow
//  Dynamic Type (plus a serif display voice for titles), big (≥ 64 pt) tap targets, and the small pieces every game reuses (the gentle
//  wiggle for a wrong tap, the picture tile, the home button, the "hear it again" button).
//
//  No scores, no timers, no coins, no red crosses: a wrong answer only ever wiggles.
//

import SwiftUI

enum KidsStyle {
    // MARK: Palette (warm cream paper, forest ink, calm)

    static let background = Color(red: 0.984, green: 0.945, blue: 0.851)  // #FBF1D9 cream paper
    static let card = Color(red: 1.000, green: 0.984, blue: 0.937)        // #FFFBEF
    static let accent = Color(red: 0.878, green: 0.478, blue: 0.180)      // #E07A2E fox orange (small accent)
    static let leaf = Color(red: 0.373, green: 0.561, blue: 0.357)        // #5F8F5B sage action green (3.4:1 on cream)
    static let sky = Color(red: 0.663, green: 0.796, blue: 0.847)         // #A9CBD8
    static let sun = Color(red: 0.949, green: 0.769, blue: 0.353)         // #F2C45A
    static let ink = Color(red: 0.169, green: 0.275, blue: 0.212)         // #2B4636 forest text
    static let softInk = Color(red: 0.369, green: 0.420, blue: 0.361)     // #5E6B5C
    static let neutralSlot = Color(red: 0.902, green: 0.875, blue: 0.788) // #E6DFC9
    static let foxHalo = Color(red: 0.984, green: 0.890, blue: 0.769)     // #FBE3C4
    static let forest = Color(red: 0.169, green: 0.275, blue: 0.212)      // #2B4636 primary action fill
    static let cream = Color(red: 1.000, green: 0.965, blue: 0.878)       // #FFF6E0 text on forest
    static let sageChip = Color(red: 0.867, green: 0.914, blue: 0.788)    // #DDE9C9
    static let peachChip = Color(red: 0.969, green: 0.847, blue: 0.745)   // #F7D8BE
    static let rule = Color(red: 0.890, green: 0.855, blue: 0.761)        // #E3DAC2 hairlines and borders
    static let night = Color(red: 0.12, green: 0.13, blue: 0.24)
    static let nightSoft = Color(red: 0.22, green: 0.24, blue: 0.38)

    // MARK: Sizes

    /// The smallest tap target anywhere in the child screens.
    static let minTap: CGFloat = 64
    static let corner: CGFloat = 28

    // MARK: Fonts (rounded, Dynamic Type)

    static let title = Font.system(.largeTitle, design: .rounded, weight: .bold)
    static let heading = Font.system(.title, design: .rounded, weight: .bold)
    static let body = Font.system(.title2, design: .rounded, weight: .semibold)
    static let small = Font.system(.headline, design: .rounded, weight: .semibold)
    static let caption = Font.system(.subheadline, design: .rounded, weight: .medium)

    // MARK: Display fonts (serif, Dynamic Type) for titles a screen may opt into

    static let display = Font.system(.largeTitle, design: .serif, weight: .regular)
    static let displaySmall = Font.system(.title, design: .serif, weight: .regular)
}

// MARK: - Button styles

/// A big, soft, rounded button that squishes a little when pressed. By default the primary action:
/// a dark forest pill with cream text.
struct KidsButtonStyle: ButtonStyle {
    var color: Color = KidsStyle.forest
    /// nil picks the readable one for the fill: forest ink on a pale fill, cream on a deep one.
    var foreground: Color? = nil

    /// The pale fills a label must be dark on.
    private static let paleFills: [Color] = [KidsStyle.sky, KidsStyle.sun, KidsStyle.neutralSlot, KidsStyle.sageChip,
                                             KidsStyle.peachChip, KidsStyle.card, KidsStyle.background, KidsStyle.foxHalo]

    private var label: Color {
        if let foreground { return foreground }
        return Self.paleFills.contains(color) ? KidsStyle.ink : KidsStyle.cream
    }

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(KidsStyle.body)
            .foregroundStyle(label)
            .padding(.horizontal, 28)
            .frame(minWidth: KidsStyle.minTap, minHeight: KidsStyle.minTap)
            .background(Capsule().fill(color))
            .shadow(color: KidsStyle.forest.opacity(0.22), radius: 8, y: 4)
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
            .contentShape(Capsule())
    }
}

/// A card-like tile (pictures, blocks, memory cards) that squishes when pressed.
struct KidsTileStyle: ButtonStyle {
    var fill: Color = KidsStyle.card
    var border: Color = KidsStyle.rule

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(minWidth: KidsStyle.minTap, minHeight: KidsStyle.minTap)
            .background(
                RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous)
                    .fill(fill)
                    .shadow(color: KidsStyle.ink.opacity(0.08), radius: 6, y: 3)
            )
            .overlay(
                RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous)
                    .strokeBorder(border, lineWidth: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
            .contentShape(RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous))
    }
}

/// A soft pill chip for choices (sage by default; pass `KidsStyle.peachChip` for the other kind).
struct KidsChipStyle: ButtonStyle {
    var fill: Color = KidsStyle.sageChip

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(KidsStyle.body)
            .foregroundStyle(KidsStyle.ink)
            .padding(.horizontal, 24)
            .frame(minWidth: KidsStyle.minTap, minHeight: KidsStyle.minTap)
            .background(Capsule().fill(fill))
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
            .contentShape(Capsule())
    }
}

// MARK: - Gentle wiggle (the only reaction to a wrong tap)

/// Animate `shakes` up by one to wiggle the view side to side. Nonisolated: the geometry and
/// animation requirements are called by SwiftUI's renderer, not on the main actor.
nonisolated struct Wiggle: GeometryEffect {
    var shakes: CGFloat

    var animatableData: CGFloat {
        get { shakes }
        set { shakes = newValue }
    }

    func effectValue(size: CGSize) -> ProjectionTransform {
        ProjectionTransform(CGAffineTransform(translationX: 10 * sin(shakes * .pi * 4), y: 0))
    }
}

extension View {
    /// Wiggles each time `count` goes up (wrap the change in `withAnimation`).
    func wiggle(_ count: Int) -> some View {
        modifier(Wiggle(shakes: CGFloat(count)))
    }

    /// The warm full-screen background every child screen sits on.
    func kidsBackground() -> some View {
        background(KidsStyle.background.ignoresSafeArea())
    }
}

// MARK: - Shared small views

/// A word's picture (an emoji), shown huge. Scales with Dynamic Type.
struct PictureView: View {
    let picture: String
    var size: CGFloat = 96
    @ScaledMetric(relativeTo: .largeTitle) private var scale: CGFloat = 1

    var body: some View {
        Text(picture)
            .font(.system(size: size * min(scale, 1.4)))
            .minimumScaleFactor(0.5)
            .lineLimit(1)
            .accessibilityHidden(true)
    }
}

/// The small home button back to the profile picker.
struct HomeButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "house.fill")
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(KidsStyle.forest)
                .frame(width: KidsStyle.minTap, height: KidsStyle.minTap)
                .background(Circle().fill(KidsStyle.card))
                .overlay(Circle().strokeBorder(KidsStyle.rule, lineWidth: 1))
                .shadow(color: KidsStyle.ink.opacity(0.10), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Home")
    }
}

/// "Hear it again": a big round cream speaker button with a forest glyph.
struct HearAgainButton: View {
    var label = "Hear it again"
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "speaker.wave.2.fill")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(KidsStyle.forest)
                .frame(width: 76, height: 76)
                .background(Circle().fill(KidsStyle.card))
                .overlay(Circle().strokeBorder(KidsStyle.rule, lineWidth: 1))
                .shadow(color: KidsStyle.ink.opacity(0.12), radius: 6, y: 3)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

/// A round cream control (64 pt) with a forest SF Symbol, for small secondary actions.
struct KidsRoundControl: View {
    let systemName: String
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(KidsStyle.forest)
                .frame(width: KidsStyle.minTap, height: KidsStyle.minTap)
                .background(Circle().fill(KidsStyle.card))
                .overlay(Circle().strokeBorder(KidsStyle.rule, lineWidth: 1))
                .shadow(color: KidsStyle.ink.opacity(0.10), radius: 4, y: 2)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

/// Text only readers see (7+). Pre-readers get everything spoken instead.
struct ReaderText: View {
    let text: String
    let band: KidsAgeBand
    var font: Font = KidsStyle.body
    var color: Color = KidsStyle.ink

    var body: some View {
        if !band.isPreReader {
            Text(text)
                .font(font)
                .foregroundStyle(color)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
