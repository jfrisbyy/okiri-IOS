//
//  GameParts.swift
//  OkiriKids
//
//  Small pieces the games share: ending a game exactly once, performing a rhyme line by line with a
//  moving highlight, the fox's cheer overlay, and a wrapping layout for word blocks.
//  Game logic itself lives in the engine (Engine/KidsGames.swift).
//

import Foundation
import SwiftUI

extension KidsAppModel {
    /// Ends a game: the fox says a happy line, then the step completes with the game's evidence.
    /// Does nothing if the adventure has moved on meanwhile (home button, the fox fell asleep…).
    func finishGame(_ step: AdventureStep, evidence: [KidsEvidence], line: String = "praise.2") async {
        await sayFox(line)
        guard currentStep?.id == step.id else { return }
        completeStep(evidence: evidence)
    }

    /// Performs a rhyme line by line, calling `onLine` as each line starts and nil at the end.
    /// With a recording and line timings, the highlight follows the timings; otherwise each line is
    /// said by the on-device voice and stays lit for at least a simple per-line time.
    func perform(_ rhyme: KidsRhyme, language: String, slow: Bool = false, lineGap: Double = 0.25,
                 onLine: (Int?) -> Void) async {
        let timed = rhyme.audio != nil && rhyme.lines.allSatisfy { $0.start != nil }
        if timed, let file = rhyme.audio {
            audio.say(rhyme.lines.map(\.text).joined(separator: "\n"), language: language, audio: file, slow: slow)
            let begin = Date()
            let rate = slow ? 0.8 : 1.0          // KidsAudio plays a bundled file at 0.8 when slow
            for (i, line) in rhyme.lines.enumerated() {
                let wait = (line.start ?? 0) / rate - Date().timeIntervalSince(begin)
                if wait > 0 { await pause(wait) }
                if Task.isCancelled { return }
                onLine(i)
            }
            try? await Task.sleep(for: .milliseconds(200))
            while audio.isPlaying, !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(200))
            }
        } else {
            for (i, line) in rhyme.lines.enumerated() {
                if Task.isCancelled { return }
                onLine(i)
                let begin = Date()
                await speak(line.text, language: language, slow: slow)
                let left = minimumLineSeconds(line.text, slow: slow) - Date().timeIntervalSince(begin)
                if left > 0 { await pause(left) }
                await pause(lineGap)
            }
        }
        if !Task.isCancelled { onLine(nil) }
    }

    private func minimumLineSeconds(_ text: String, slow: Bool) -> Double {
        let base = max(1.6, Double(text.count) * 0.07)
        return slow ? base * 1.4 : base
    }
}

/// The fox cheering over a finished game.
struct CheerOverlay: View {
    var pose: FoxPose = .cheer

    var body: some View {
        ZStack {
            KidsStyle.background.opacity(0.7).ignoresSafeArea()
            FoxView(pose: pose, size: 220)
                .transition(.scale.combined(with: .opacity))
        }
        .allowsHitTesting(true)
    }
}

/// Lays its children out in rows, wrapping to the next row when one is full.
struct FlowLayout: Layout {
    var spacing: CGFloat = 10

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var widest: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > 0, x + size.width > maxWidth {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            widest = max(widest, x - spacing)
        }
        return CGSize(width: min(widest, maxWidth), height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > bounds.minX, x + size.width > bounds.maxX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
