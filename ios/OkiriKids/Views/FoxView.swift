//
//  FoxView.swift
//  OkiriKids
//
//  The fox, in one of its friendly poses from the asset catalog, in a soft round frame with a
//  gentle idle bob (still when Reduce Motion is on). Only happy / calm poses exist in the app:
//  the sad, grumpy and crying poses are not in the catalog and the fox is never used for guilt
//  (docs/okiri-kids-spec.md §5.2).
//

import SwiftUI

enum FoxPose: String, CaseIterable {
    case wave = "FoxWave"
    case idea = "FoxIdea"
    case sleep = "FoxSleep"
    case bird = "FoxBird"
    case think = "FoxThink"
    case trophy = "FoxTrophy"
    case wink = "FoxWink"
    case thumbsUp = "FoxThumbsUp"
    case cheer = "FoxCheer"

    var assetName: String { rawValue }

    var accessibilityLabel: String {
        switch self {
        case .wave: return "The fox waves hello"
        case .idea: return "The fox has an idea"
        case .sleep: return "The fox is sleeping"
        case .bird: return "The fox with its bird friend"
        case .think: return "The fox is thinking"
        case .trophy: return "The fox holds a trophy"
        case .wink: return "The fox winks"
        case .thumbsUp: return "The fox gives a thumbs up"
        case .cheer: return "The fox cheers"
        }
    }
}

struct FoxView: View {
    var pose: FoxPose = .wave
    var size: CGFloat = 160
    var bobbing = true

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var up = false

    private var moves: Bool { bobbing && !reduceMotion }

    var body: some View {
        Image(pose.assetName)
            .resizable()
            .scaledToFit()
            .padding(size * 0.06)
            .frame(width: size, height: size)
            .background(Circle().fill(KidsStyle.foxHalo))
            .clipShape(Circle())
            .overlay(Circle().strokeBorder(Color.white.opacity(0.8), lineWidth: 4))
            .shadow(color: KidsStyle.accent.opacity(0.25), radius: 10, y: 5)
            .offset(y: moves ? (up ? -size * 0.03 : size * 0.03) : 0)
            .animation(moves ? Animation.easeInOut(duration: 1.8).repeatForever(autoreverses: true) : nil, value: up)
            .onAppear { up = true }
            .accessibilityElement()
            .accessibilityLabel(pose.accessibilityLabel)
            .accessibilityAddTraits(.isImage)
    }
}

/// The fox with a speech bubble (the bubble text is only shown to readers; the line is spoken).
struct FoxSays: View {
    var pose: FoxPose = .wave
    let text: String?
    let band: KidsAgeBand
    var size: CGFloat = 120

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            FoxView(pose: pose, size: size)
            if let text, !band.isPreReader {
                Text(text)
                    .font(KidsStyle.body)
                    .foregroundStyle(KidsStyle.ink)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(16)
                    .background(
                        RoundedRectangle(cornerRadius: 22, style: .continuous).fill(KidsStyle.card)
                            .shadow(color: KidsStyle.ink.opacity(0.08), radius: 5, y: 2)
                    )
            }
        }
    }
}
