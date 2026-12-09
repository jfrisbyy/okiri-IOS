//
//  VideoSpeedScrubViews.swift
//  Okiri
//
//  Scrub sideways anywhere on a playing video to change its speed (wave 4; pass 3
//  notes, "Speed controls everywhere"). Thin: `VideoSpeedScrub` decides the axis, the
//  rate, the 1× snap and the ticks; `VideoSpeedStore` remembers the learner's speed
//  per language and level. A vertical drag is left to the feed's pager, taps to the
//  card's own tap targets, and seeking to the progress bar.
//

import SwiftUI
import UIKit

extension View {
    /// Adds the sideways speed scrub, its indicator and the remembered speed to a video
    /// surface. `controller` nil (not a video, or no player yet) leaves the view as it is.
    func videoSpeedScrub(_ controller: YouTubePlayerController?) -> some View {
        modifier(VideoSpeedScrubModifier(controller: controller))
    }
}

private struct VideoSpeedScrubModifier: ViewModifier {
    let controller: YouTubePlayerController?

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var startRate: Double = 1
    @State private var width: CGFloat = 0
    @State private var indicator: Double? = nil
    @State private var hideTask: Task<Void, Never>? = nil

    @ViewBuilder
    func body(content: Content) -> some View {
        if let controller {
            content
                .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { width = $0 }
                .simultaneousGesture(drag(controller))
                .overlay { badge }
                .onAppear { applyRemembered(controller) }
                .onChange(of: controller.isReady) { _, ready in if ready { applyRemembered(controller) } }
                .onDisappear { hideTask?.cancel() }
                .accessibilityAction(named: Text("Slower")) { step(controller, by: -1) }
                .accessibilityAction(named: Text("Faster")) { step(controller, by: 1) }
        } else {
            content
        }
    }

    // MARK: Gesture

    private func drag(_ controller: YouTubePlayerController) -> some Gesture {
        HorizontalSpeedPan { state, dx in
            switch state {
            case .began:
                startRate = controller.playbackRate
            case .changed:
                let rate = VideoSpeedScrub.rate(startRate: startRate, dx: dx, width: Double(width))
                apply(rate, to: controller)
            case .ended:
                remember(controller.playbackRate)
                scheduleHide()
            case .cancelled, .failed:
                scheduleHide()
            default:
                break
            }
        }
    }

    private func step(_ controller: YouTubePlayerController, by delta: Int) {
        let rates = VideoSpeedScrub.rates
        let index = min(rates.count - 1, max(0, VideoSpeedScrub.index(of: controller.playbackRate) + delta))
        apply(rates[index], to: controller)
        remember(rates[index])
        scheduleHide()
    }

    private func apply(_ rate: Double, to controller: YouTubePlayerController) {
        let tick = VideoSpeedScrub.tick(from: controller.playbackRate, to: rate)
        withAnimation(Theme.motion(.easeOut(duration: 0.15), reduceMotion: reduceMotion)) { indicator = rate }
        guard tick != .none else { return }
        controller.setRate(rate)
        if tick == .detent { Haptics.select() } else { Haptics.tap() }
        UIAccessibility.post(notification: .announcement, argument: "Speed \(VideoSpeedScrub.label(rate))")
    }

    // MARK: Memory

    private func applyRemembered(_ controller: YouTubePlayerController) {
        guard controller.isReady else { return }
        // Always sent once the player is ready: a rate asked before it was ready never reached it.
        controller.setRate(VideoSpeedStore.shared.rate(language: store.currentTargetLanguage, level: store.learnerLevel))
    }

    private func remember(_ rate: Double) {
        VideoSpeedStore.shared.remember(rate, language: store.currentTargetLanguage, level: store.learnerLevel)
    }

    // MARK: Indicator

    @ViewBuilder
    private var badge: some View {
        if let indicator {
            GlassPill(tint: indicator == 1 ? nil : Theme.primary.opacity(0.6)) {
                Image(systemName: indicator < 1 ? "tortoise.fill" : (indicator > 1 ? "hare.fill" : "speedometer"))
                Text(VideoSpeedScrub.label(indicator)).monospacedDigit()
            }
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            .reducedMotionTransition(.opacity)
        }
    }

    private func scheduleHide() {
        hideTask?.cancel()
        hideTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(Tuning.videoScrubIndicatorSeconds * 1_000_000_000))
            guard !Task.isCancelled else { return }
            withAnimation(Theme.motion(.easeOut(duration: 0.25), reduceMotion: reduceMotion)) { indicator = nil }
        }
    }
}

@available(iOS 18.0, *)
private struct HorizontalSpeedPan: UIGestureRecognizerRepresentable {
    let action: (UIGestureRecognizer.State, Double) -> Void

    func makeCoordinator(converter: CoordinateSpaceConverter) -> Coordinator { Coordinator() }

    func makeUIGestureRecognizer(context: Context) -> UIPanGestureRecognizer {
        let pan = UIPanGestureRecognizer()
        pan.maximumNumberOfTouches = 1
        pan.cancelsTouchesInView = false
        pan.delegate = context.coordinator
        return pan
    }

    func handleUIGestureRecognizerAction(_ recognizer: UIPanGestureRecognizer, context: Context) {
        action(recognizer.state, Double(recognizer.translation(in: recognizer.view).x))
    }

    final class Coordinator: NSObject, UIGestureRecognizerDelegate {
        func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
            guard let pan = gestureRecognizer as? UIPanGestureRecognizer else { return false }
            let v = pan.velocity(in: pan.view)
            return abs(v.x) > 0 && abs(v.x) > abs(v.y) * CGFloat(Tuning.videoScrubAxisRatio)
        }
    }
}
