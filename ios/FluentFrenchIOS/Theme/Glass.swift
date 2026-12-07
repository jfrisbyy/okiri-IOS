//
//  Glass.swift
//  FluentFrenchIOS
//
//  The one way the app draws Liquid Glass (docs/redesign-spec.md). On iOS 26 it
//  is the system's real glass (`glassEffect`); on iOS 18–25 it falls back to an
//  ultra-thin material with a hairline, so every screen keeps the same shape and
//  layering on older systems. Views never call `glassEffect` directly: the
//  deployment target is iOS 18, and this wrapper is where the availability
//  check lives.
//

import SwiftUI

extension View {
    /// A Liquid Glass surface in `shape`. `tint` colours the glass (a brand fill
    /// for a primary control, green or red for a verdict); `interactive` makes it
    /// respond to touch on iOS 26. Apply it to the label of a control, not to a
    /// whole screen: glass is for chrome that sits over content.
    func glassSurface<S: Shape>(in shape: S, tint: Color? = nil, interactive: Bool = false) -> some View {
        modifier(GlassSurface(shape: shape, tint: tint, interactive: interactive))
    }
}

struct GlassSurface<S: Shape>: ViewModifier {
    let shape: S
    let tint: Color?
    let interactive: Bool

    @ViewBuilder
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content.glassEffect(glass, in: shape)
        } else {
            content
                .background {
                    ZStack {
                        shape.fill(.ultraThinMaterial)
                        if let tint { shape.fill(tint.opacity(GlassLayout.fallbackTintOpacity)) }
                    }
                }
                .overlay(shape.stroke(Color.white.opacity(GlassLayout.hairlineOpacity), lineWidth: 1))
        }
    }

    @available(iOS 26.0, *)
    private var glass: Glass {
        var g = Glass.regular
        if let tint { g = g.tint(tint) }
        if interactive { g = g.interactive() }
        return g
    }
}

/// Drawing values for the pre-iOS 26 fallback (design tokens, not engine constants).
enum GlassLayout {
    /// Opacity of a tint laid over the material when real glass is unavailable.
    static let fallbackTintOpacity: Double = 0.28
    /// Opacity of the white hairline that edges fallback glass.
    static let hairlineOpacity: Double = 0.18
}
