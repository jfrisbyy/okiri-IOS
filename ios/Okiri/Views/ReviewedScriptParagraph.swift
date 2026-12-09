import Foundation
import CoreText
import SwiftUI
import UIKit

/// TextKit lays out the original cue as one paragraph, including bidi runs
/// and script-specific shaping. A glyph hit resolves to a logical UTF-16 word.
struct ReviewedScriptParagraph: UIViewRepresentable {
    let cue: ContextualCaptureSource.Cue
    let revisionIdentity: [[UInt8]]
    let foreground: Color
    let onHold: (() -> Void)?
    let onSelection: (Int, Int) -> Void

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> UITextView {
        let view = UITextView(usingTextLayoutManager: false)
        view.isEditable = false
        view.isSelectable = false
        view.isScrollEnabled = false
        view.backgroundColor = .clear
        view.textContainerInset = .zero
        view.textContainer.lineFragmentPadding = 0
        view.adjustsFontForContentSizeCategory = true
        let tap = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.tap(_:)))
        let hold = UILongPressGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.hold(_:)))
        tap.require(toFail: hold)
        view.addGestureRecognizer(tap)
        view.addGestureRecognizer(hold)
        return view
    }

    func updateUIView(_ view: UITextView, context: Context) {
        context.coordinator.update(self, view: view)
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView: UITextView, context: Context) -> CGSize? {
        guard let width = proposal.width, width.isFinite, width > 0 else { return nil }
        return uiView.sizeThatFits(CGSize(width: width, height: .greatestFiniteMagnitude))
    }

    @MainActor
    final class Coordinator: NSObject {
        private var paragraph: ReviewedScriptParagraph
        private var ranges: [NSRange] = []
        private var anchor: Int?
        private var focus: Int?

        init(_ paragraph: ReviewedScriptParagraph) { self.paragraph = paragraph }

        func update(_ newParagraph: ReviewedScriptParagraph, view: UITextView) {
            if newParagraph.revisionIdentity != paragraph.revisionIdentity ||
                newParagraph.cue.tokenRanges != paragraph.cue.tokenRanges {
                anchor = nil
                focus = nil
            }
            paragraph = newParagraph
            ranges = paragraph.cue.tokenRanges.compactMap { range in
                let source = paragraph.cue.text
                guard let lower = source.index(source.startIndex, offsetBy: range.lowerBound, limitedBy: source.endIndex),
                      let upper = source.index(lower, offsetBy: range.count, limitedBy: source.endIndex) else { return nil }
                return NSRange(lower..<upper, in: source)
            }
            render(view)
            view.accessibilityLabel = paragraph.cue.text
            view.accessibilityLanguage = languageTag
            view.accessibilityCustomActions = ranges.indices.map { index in
                let term = (paragraph.cue.text as NSString).substring(with: ranges[index])
                return UIAccessibilityCustomAction(name: "Look up \(term)") { [weak self] _ in
                    guard let self, self.ranges.indices.contains(index) else { return false }
                    self.paragraph.onSelection(index, index)
                    return true
                }
            }
        }

        private var languageTag: String? {
            guard let reference = paragraph.cue.reviewedReference else { return nil }
            return reference.variety.hasPrefix(reference.sourceLanguage + "-") ? reference.variety : reference.sourceLanguage
        }

        private func render(_ view: UITextView) {
            let style = NSMutableParagraphStyle()
            if let languageTag {
                style.baseWritingDirection = Locale.Language(identifier: languageTag).characterDirection == .rightToLeft
                    ? .rightToLeft : .leftToRight
            }
            style.alignment = .natural
            var attributes: [NSAttributedString.Key: Any] = [
                .paragraphStyle: style, .font: UIFont.preferredFont(forTextStyle: .body),
                .foregroundColor: UIColor(paragraph.foreground)
            ]
            if let languageTag {
                attributes[NSAttributedString.Key(rawValue: kCTLanguageAttributeName as String)] = languageTag
            }
            let text = NSMutableAttributedString(string: paragraph.cue.text, attributes: attributes)
            if let anchor, let focus, ranges.indices.contains(anchor), ranges.indices.contains(focus) {
                let range = NSUnionRange(ranges[anchor], ranges[focus])
                text.addAttribute(.backgroundColor, value: UIColor.systemBlue.withAlphaComponent(0.28), range: range)
            }
            if view.attributedText != text { view.attributedText = text }
        }

        private func hit(_ gesture: UIGestureRecognizer, in view: UITextView) -> Int? {
            let manager = view.layoutManager
            let container = view.textContainer
            let point = gesture.location(in: view)
            manager.ensureLayout(for: container)
            guard manager.numberOfGlyphs > 0, manager.usedRect(for: container).contains(point) else { return nil }
            let glyph = manager.glyphIndex(for: point, in: container)
            guard glyph < manager.numberOfGlyphs,
                  manager.boundingRect(forGlyphRange: NSRange(location: glyph, length: 1), in: container).contains(point)
            else { return nil }
            let offset = manager.characterIndexForGlyph(at: glyph)
            return ranges.firstIndex(where: { NSLocationInRange(offset, $0) })
        }

        @objc func tap(_ gesture: UITapGestureRecognizer) {
            guard let view = gesture.view as? UITextView, let index = hit(gesture, in: view) else { return }
            paragraph.onSelection(index, index)
        }

        @objc func hold(_ gesture: UILongPressGestureRecognizer) {
            guard let view = gesture.view as? UITextView else { return }
            switch gesture.state {
            case .began:
                anchor = hit(gesture, in: view)
                focus = anchor
                if anchor != nil { paragraph.onHold?() }
            case .changed:
                if anchor != nil, let index = hit(gesture, in: view) { focus = index }
            case .ended:
                let first = anchor
                let last = hit(gesture, in: view) ?? focus
                anchor = nil
                focus = nil
                if let first, let last { paragraph.onSelection(first, last) }
            case .cancelled, .failed:
                anchor = nil
                focus = nil
            default:
                break
            }
            render(view)
        }
    }
}
