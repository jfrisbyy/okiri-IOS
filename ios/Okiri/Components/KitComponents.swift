//
//  KitComponents.swift
//  Okiri
//
//  Small shared controls in the native kit's look (design/native-kit/): the filled and the
//  outlined button, drawn from the kit tokens in Theme/NativeKitTheme.swift.
//

import Foundation
import SwiftUI

/// The kit's primary action: a filled, softly rounded bar ("Show posts", "Start", "Browse For you").
struct KitFilledButtonStyle: ButtonStyle {
    var fill: Color = Theme.kitTeal
    var text: Color = Theme.kitMenuPaper
    var fullWidth = false
    var radius: CGFloat = 14

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .kitSans(15, weight: .semibold)
            .foregroundStyle(text)
            .padding(.horizontal, Space.xl)
            .frame(maxWidth: fullWidth ? .infinity : nil, minHeight: 46)
            .background(fill, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .contentShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}

/// The kit's secondary action: a hairline capsule.
struct KitOutlineButtonStyle: ButtonStyle {
    var tint: Color = Theme.kitInk

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .kitSans(14, weight: .semibold)
            .foregroundStyle(tint)
            .padding(.horizontal, Space.lg)
            .frame(minHeight: Theme.minimumHitTarget)
            .overlay(Capsule().strokeBorder(tint.opacity(0.55), lineWidth: 1))
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(Capsule())
    }
}
