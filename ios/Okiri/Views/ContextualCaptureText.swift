import Foundation
import SwiftUI
import UIKit

/// Word and phrase selection for a host's approved text. Mount this in the
/// learner's text panel, separate from the playback and scrub controls.
struct ContextualCaptureText: View {
    let source: ContextualCaptureSource
    let font: Font
    let foreground: Color
    var activeCueID: String? = nil
    var onSeek: ((ContextualCaptureSource.Cue) -> Void)? = nil
    var onHold: (() -> Void)? = nil
    var includesInstructions = true
    let onSelection: (ContextualCaptureSelection) -> Void

    @State private var frames: [ContextualCaptureSource.Token: CGRect] = [:]
    @State private var gesture: ContextualCaptureGesture?
    @State private var candidate: ContextualCaptureSelection?
    @State private var accessibleGesture: ContextualCaptureGesture?

    var body: some View {
        LazyVStack(alignment: .leading, spacing: 8) {
            if includesInstructions {
                Text(source.allowsCrossCueSelection
                     ? "Tap a word or hold and drag across lines"
                     : "Tap a word or hold and drag within a line")
                    .font(.caption)
                    .foregroundStyle(foreground.opacity(0.8))
            }

            ForEach(source.cues) { cue in
                HStack(alignment: .top, spacing: 10) {
                    if let onSeek, let timestamp = cue.timestamp, timestamp < Double(Int.max) {
                        Button { onSeek(cue) } label: {
                            Text(Duration.seconds(timestamp).formatted(.time(pattern: .minuteSecond)))
                                .font(.caption.monospacedDigit())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Play from \(Duration.seconds(timestamp).formatted(.time(pattern: .minuteSecond)))")
                    }
                    Group {
                        if source.reviewedRoute != nil {
                            ReviewedScriptParagraph(cue: cue, revisionIdentity: source.revisionIdentity,
                                                    foreground: foreground, onHold: onHold) { first, last in
                                finish(from: .init(cueID: cue.id, index: first),
                                       through: .init(cueID: cue.id, index: last))
                            }
                        } else {
                            tokenFlow(cue)
                        }
                    }
                    .foregroundStyle(foreground)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.vertical, 5)
                .background(cue.id == activeCueID ? Theme.primary.opacity(0.12) : Color.clear,
                            in: RoundedRectangle(cornerRadius: 5))
                .id(cue.id)
            }
        }
        .coordinateSpace(.named("contextual-capture-text"))
        .onPreferenceChange(ContextualCaptureFrames.self) { value in
            Task { @MainActor in frames = value }
        }
        // A reviewed script handles its own press (ReviewedScriptParagraph), so the phrase press is attached only
        // to plain text. `ReaderPhrasePress` is a UIGestureRecognizerRepresentable: it has no `including:` mask.
        .modifier(PlainTextPhrasePress(enabled: source.reviewedRoute == nil, action: updateSelection))
        .onChange(of: source) { _, _ in clearSelection() }
        .onChange(of: source.revisionIdentity) { _, _ in clearSelection() }
    }

    /// One cue's words as tappable tokens, with the text between them. Split out of `body` (and each piece typed
    /// explicitly) because Xcode could not type-check the inline version in reasonable time.
    private func tokenFlow(_ cue: ContextualCaptureSource.Cue) -> some View {
        FlowLayout(spacing: 0, lineSpacing: 6) {
            ForEach(cue.tokenRanges.indices, id: \.self) { index in
                tokenWithGap(cue, index: index)
            }
            if let trailing = trailingText(cue) {
                Text(trailing).font(font)
            }
        }
    }

    @ViewBuilder
    private func tokenWithGap(_ cue: ContextualCaptureSource.Cue, index: Int) -> some View {
        if let gap = gapText(cue, before: index) {
            Text(gap).font(font)
        }
        let range: Range<Int> = cue.tokenRanges[index]
        if let text = cue.span(range).selectedText {
            tokenButton(text, cue: cue, index: index)
        }
    }

    /// The text between token `index - 1` and token `index`, if any.
    private func gapText(_ cue: ContextualCaptureSource.Cue, before index: Int) -> String? {
        let start: Int = index == 0 ? 0 : cue.tokenRanges[index - 1].upperBound
        let end: Int = cue.tokenRanges[index].lowerBound
        guard start < end else { return nil }
        return cue.span(start..<end).selectedText
    }

    /// The text after the last token, if any.
    private func trailingText(_ cue: ContextualCaptureSource.Cue) -> String? {
        guard let end = cue.tokenRanges.last?.upperBound, end < cue.text.count else { return nil }
        return cue.span(end..<cue.text.count).selectedText
    }

    private func tokenButton(_ text: String, cue: ContextualCaptureSource.Cue, index: Int) -> some View {
        let token = ContextualCaptureSource.Token(cueID: cue.id, index: index)
        let highlighted = candidate?.spans.contains {
            $0.cueID == cue.id && $0.range.contains(cue.tokenRanges[index].lowerBound)
        } ?? false
        return Button {
            finish(from: token, through: token)
        } label: {
            Text(text)
                .font(font)
                .background(highlighted || token == accessibleGesture?.anchor ? Theme.primary.opacity(0.35) : Color.clear)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .background {
            GeometryReader { geometry in
                Color.clear.preference(key: ContextualCaptureFrames.self,
                                       value: [token: geometry.frame(in: .named("contextual-capture-text"))])
            }
        }
        .accessibilityHint("Looks up this word. Use actions to select a phrase.")
        .accessibilityAction(named: Text("Start phrase here")) { accessibleGesture = ContextualCaptureGesture(source: source, anchor: token) }
        .accessibilityAction(named: Text("End phrase here")) {
            let selection = accessibleGesture?.select(through: token, current: source)
            accessibleGesture = nil
            if let selection { onSelection(selection) }
        }
    }

    private func updateSelection(_ state: UIGestureRecognizer.State, _ point: CGPoint) {
        let hit = frames.first(where: { $0.value.contains(point) })?.key
        switch state {
        case .began:
            guard let hit else { return }
            gesture = ContextualCaptureGesture(source: source, anchor: hit)
            candidate = source.select(from: hit, through: hit)
            onHold?()
        case .changed, .ended:
            if let hit { candidate = gesture?.select(through: hit, current: source) }
            if state == .ended {
                let selection = candidate
                clearGesture()
                if let selection, source.validates(selection) { onSelection(selection) }
            }
        case .cancelled, .failed:
            clearGesture()
        default:
            break
        }
    }

    private func finish(from anchor: ContextualCaptureSource.Token, through focus: ContextualCaptureSource.Token) {
        guard let selection = source.select(from: anchor, through: focus) else { return }
        accessibleGesture = nil
        onSelection(selection)
    }

    private func clearSelection() {
        clearGesture()
        accessibleGesture = nil
    }

    private func clearGesture() {
        gesture = nil
        candidate = nil
    }
}

/// Attaches the reader's hold-and-drag phrase press only when `enabled`.
private struct PlainTextPhrasePress: ViewModifier {
    let enabled: Bool
    let action: (UIGestureRecognizer.State, CGPoint) -> Void

    @ViewBuilder
    func body(content: Content) -> some View {
        if enabled {
            content.gesture(ReaderPhrasePress(cancelsTouchesInView: true, action: action))
        } else {
            content
        }
    }
}

private struct ContextualCaptureFrames: PreferenceKey {
    static let defaultValue: [ContextualCaptureSource.Token: CGRect] = [:]
    static func reduce(value: inout [ContextualCaptureSource.Token: CGRect],
                       nextValue: () -> [ContextualCaptureSource.Token: CGRect]) {
        value.merge(nextValue()) { _, new in new }
    }
}
