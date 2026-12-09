//
//  KidsStyle.swift
//  OkiriKids
//
//  Shared look for the child-facing screens: a warm light palette, rounded fonts that follow
//  Dynamic Type, big (≥ 64 pt) tap targets, and the small pieces every game reuses (the gentle
//  wiggle for a wrong tap, the picture tile, the home button, the "hear it again" button).
//
//  No scores, no timers, no coins, no red crosses: a wrong answer only ever wiggles.
//

import SwiftUI

enum KidsStyle {
    // MARK: Palette (warm, light, calm)

    static let background = Color(red: 1.00, green: 0.97, blue: 0.91)      // warm cream
    static let card = Color(red: 1.00, green: 0.99, blue: 0.96)
    static let accent = Color(red: 0.96, green: 0.55, blue: 0.24)          // fox orange
    static let leaf = Color(red: 0.42, green: 0.70, blue: 0.43)            // soft green
    static let sky = Color(red: 0.62, green: 0.80, blue: 0.93)
    static let sun = Color(red: 1.00, green: 0.84, blue: 0.45)
    static let ink = Color(red: 0.27, green: 0.22, blue: 0.20)             // warm dark brown text
    static let softInk = Color(red: 0.50, green: 0.44, blue: 0.40)
    static let neutralSlot = Color(red: 0.90, green: 0.86, blue: 0.80)
    static let foxHalo = Color(red: 1.00, green: 0.91, blue: 0.78)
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
}

// MARK: - Button styles

/// A big, soft, rounded button that squishes a little when pressed.
struct KidsButtonStyle: ButtonStyle {
    var color: Color = KidsStyle.accent
    var foreground: Color = .white

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(KidsStyle.body)
            .foregroundStyle(foreground)
            .padding(.horizontal, 28)
            .frame(minWidth: KidsStyle.minTap, minHeight: KidsStyle.minTap)
            .background(Capsule().fill(color))
            .shadow(color: color.opacity(0.35), radius: 8, y: 4)
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
            .contentShape(Capsule())
    }
}

/// A card-like tile (pictures, blocks, memory cards) that squishes when pressed.
struct KidsTileStyle: ButtonStyle {
    var fill: Color = KidsStyle.card
    var border: Color = KidsStyle.neutralSlot

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(minWidth: KidsStyle.minTap, minHeight: KidsStyle.minTap)
            .background(
                RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous)
                    .fill(fill)
                    .shadow(color: KidsStyle.ink.opacity(0.10), radius: 6, y: 3)
            )
            .overlay(
                RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous)
                    .strokeBorder(border, lineWidth: 3)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
            .contentShape(RoundedRectangle(cornerRadius: KidsStyle.corner, style: .continuous))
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
                .foregroundStyle(KidsStyle.softInk)
                .frame(width: KidsStyle.minTap, height: KidsStyle.minTap)
                .background(Circle().fill(KidsStyle.card))
                .shadow(color: KidsStyle.ink.opacity(0.10), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Home")
    }
}

/// "Hear it again": a big round speaker button.
struct HearAgainButton: View {
    var label = "Hear it again"
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "speaker.wave.2.fill")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 76, height: 76)
                .background(Circle().fill(KidsStyle.sky))
                .shadow(color: KidsStyle.sky.opacity(0.5), radius: 6, y: 3)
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
