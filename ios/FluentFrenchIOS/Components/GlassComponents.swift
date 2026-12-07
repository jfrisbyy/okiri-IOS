//
//  GlassComponents.swift
//  FluentFrenchIOS
//
//  The shared building blocks of the redesign (docs/redesign-spec.md): glass
//  circle buttons, glass and primary capsule button styles, glass pills, the
//  story-style segment bar, progress rings, gradient cover cards and the aura
//  background every full-bleed screen sits on. Screens use these instead of
//  re-rolling their own, so the whole app keeps one look.
//

import SwiftUI

// MARK: - Background

/// The ground of every full-bleed screen: the dark background with soft orange
/// and teal glows, so the glass above it has something to refract.
struct AuraBackground: View {
    var body: some View {
        ZStack {
            Theme.background
            RadialGradient(colors: [Theme.primary.opacity(0.26), .clear],
                           center: .topLeading, startRadius: 0, endRadius: 420)
            RadialGradient(colors: [Theme.secondary.opacity(0.22), .clear],
                           center: UnitPoint(x: 1, y: 0.3), startRadius: 0, endRadius: 380)
            RadialGradient(colors: [Theme.primary.opacity(0.14), .clear],
                           center: .bottom, startRadius: 0, endRadius: 460)
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

// MARK: - Buttons

/// A round glass button for chrome over content: close, back, more, like, save.
struct GlassCircleButton: View {
    let systemImage: String
    let accessibilityLabel: String
    var size: CGFloat = 44
    var tint: Color? = nil
    var foreground: Color = .white
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: size * 0.42, weight: .semibold))
                .foregroundStyle(foreground)
                .frame(width: size, height: size)
                .glassSurface(in: Circle(), tint: tint, interactive: true)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }
}

/// A secondary action: a glass capsule.
struct GlassCapsuleButtonStyle: ButtonStyle {
    var tint: Color? = nil
    var fullWidth: Bool = false
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaledFont(15, weight: .bold)
            .foregroundStyle(.white)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .frame(minHeight: Theme.minimumHitTarget)
            .glassSurface(in: Capsule(), tint: tint, interactive: true)
            .contentShape(Capsule())
            .opacity(isEnabled ? 1 : 0.4)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

/// The one primary action on a screen: a solid Okiri-orange capsule.
struct PrimaryCapsuleButtonStyle: ButtonStyle {
    var fullWidth: Bool = true
    var fill: Color = Theme.primary
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaledFont(17, weight: .heavy)
            .foregroundStyle(.white)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .padding(.horizontal, 22)
            .padding(.vertical, 15)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(Capsule().fill(fill))
            .contentShape(Capsule())
            .opacity(isEnabled ? 1 : 0.4)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == GlassCapsuleButtonStyle {
    /// A glass capsule (secondary action).
    static var okiriGlass: GlassCapsuleButtonStyle { GlassCapsuleButtonStyle() }
}

extension ButtonStyle where Self == PrimaryCapsuleButtonStyle {
    /// The orange capsule (primary action), full width.
    static var okiriPrimary: PrimaryCapsuleButtonStyle { PrimaryCapsuleButtonStyle() }
}

// MARK: - Pills

/// A small glass capsule holding an icon and a short label: streak, hearts,
/// level, "6 of 15 min". Not a button; wrap it in one when it acts.
struct GlassPill<Content: View>: View {
    var tint: Color? = nil
    @ViewBuilder var content: () -> Content

    var body: some View {
        HStack(spacing: 6) { content() }
            .scaledFont(13, weight: .bold)
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .frame(minHeight: 34)
            .glassSurface(in: Capsule(), tint: tint)
    }
}

// MARK: - Progress

/// Story-style progress: one capsule per step, filled up to the current step.
/// Lessons, reviews and stories use it at the top of the screen.
struct StorySegmentsBar: View {
    let count: Int
    let current: Int
    /// How far the current step is filled, 0...1 (1 for a step-at-a-time flow).
    var progress: Double = 1

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<max(count, 0), id: \.self) { index in
                GeometryReader { geo in
                    Capsule()
                        .fill(Color.white.opacity(0.22))
                        .overlay(alignment: .leading) {
                            Capsule()
                                .fill(Color.white)
                                .frame(width: geo.size.width * fill(for: index))
                        }
                }
                .frame(height: 4)
            }
        }
        .accessibilityElement()
        .accessibilityLabel("Step \(min(current + 1, max(count, 1))) of \(count)")
    }

    private func fill(for index: Int) -> CGFloat {
        if index < current { return 1 }
        if index == current { return CGFloat(min(max(progress, 0), 1)) }
        return 0
    }
}

/// A ring that fills clockwise from the top, with an optional label inside.
struct ProgressRing<Label: View>: View {
    let fraction: Double
    var lineWidth: CGFloat = 6
    var color: Color = Theme.primary
    @ViewBuilder var label: () -> Label

    var body: some View {
        ZStack {
            Circle().stroke(Color.white.opacity(0.14), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: CGFloat(min(max(fraction, 0), 1)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            label()
        }
    }
}

extension ProgressRing where Label == EmptyView {
    init(fraction: Double, lineWidth: CGFloat = 6, color: Color = Theme.primary) {
        self.init(fraction: fraction, lineWidth: lineWidth, color: color, label: { EmptyView() })
    }
}

// MARK: - Cover cards

/// A gradient "cover" — the Reels-cover look for things you open: a practice
/// module, a saved word, an article without an image. A big translucent glyph,
/// a glass icon badge and a title block at the bottom.
struct CoverCard: View {
    let title: String
    var subtitle: String? = nil
    var systemImage: String? = nil
    var glyph: String? = nil
    let colors: [Color]
    var locked: Bool = false

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            if let glyph {
                Text(glyph)
                    .font(.system(size: 88, weight: .black))
                    .foregroundStyle(.white.opacity(0.14))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding(.leading, 10)
                    .accessibilityHidden(true)
            }
            if let symbol = locked ? Optional("lock.fill") : systemImage {
                Image(systemName: symbol)
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .glassSurface(in: Circle())
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    .padding(12)
                    .accessibilityHidden(true)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .scaledFont(18, weight: .bold)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                if let subtitle {
                    Text(subtitle)
                        .scaledFont(13)
                        .foregroundStyle(.white.opacity(0.8))
                        .lineLimit(2)
                }
            }
            .padding(14)
        }
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .opacity(locked ? 0.7 : 1)
        .accessibilityElement(children: .combine)
    }
}
