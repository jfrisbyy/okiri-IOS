//
//  FeedCaptionViews.swift
//  Okiri
//
//  Native kit: a video post's captions in the immersive presentation (store mode off), in the six
//  looks of `FeedVideoLook` (mockups Main, VideoQuote, VideoCover, VideoWords, Music, Podcast and
//  PlayerWide). Three public views:
//   • `FeedCaptionOverlay`: on a full-height video, above its byline (white text over the picture);
//   • `FeedCaptionBand`: in the band under a wide post's 16:9 frame (white text on the wide ground);
//   • `FeedTranscriptSheet`: every line of the post on kit paper.
//
//  They keep the old subtitle line's behaviour (`FeedSubtitleView`): the words already spoken are
//  bright and the rest dimmer, a word tap replays the line and looks the word up (target-language,
//  lookupable words only), a line tap replays it, saved words are highlighted, and "Say it" shows
//  only for a line that can be said. The English line is a real translation of the line on screen
//  (`TranslationService`), asked once per line and only while the learner has English on; when the
//  service cannot answer, the line simply has no English. Nothing here invents content.
//

import Foundation
import Observation
import SwiftUI

private enum Layout {
    // Kicker row
    static let kickerSize: CGFloat = 12
    static let kickerGap: CGFloat = 8
    static let pillHorizontal: CGFloat = 10
    static let pillVertical: CGFloat = 5
    static let pillGlyph: CGFloat = 10
    static let lineCountOpacity: Double = 0.86
    // Big line
    static let lineTop: CGFloat = 10
    static let maxLines: Int = 4
    static let wordSpacingRatio: CGFloat = 0.26
    static let upcomingOpacity: Double = 0.65
    static let textShadowRadius: CGFloat = 6
    // English line
    static let englishGap: CGFloat = 8
    static let englishSize: CGFloat = 16
    static let englishSmall: CGFloat = 15
    static let englishLines: Int = 2
    // Buttons
    static let actionsTop: CGFloat = 14
    static let actionsGap: CGFloat = 10
    static let buttonPadding: CGFloat = 16
    static let buttonGlyph: CGFloat = 14
    static let buttonSize: CGFloat = 13
    static let filledButtonSize: CGFloat = 14
    static let outlineRadius: CGFloat = 14
    static let filledRadius: CGFloat = 22
    // Quote
    static let quoteMarkSize: CGFloat = 48
    static let quoteMarkHeight: CGFloat = 30
    static let quoteMarkTop: CGFloat = 16
    // Cover
    static let coverRuleTop: CGFloat = 10
    static let coverTitleGap: CGFloat = 12
    static let coverLarge: CGFloat = 52
    static let coverMedium: CGFloat = 42
    static let coverSmall: CGFloat = 34
    static let coverTitleLines: Int = 3
    static let coverRuleOpacity: Double = 0.5
    // Sections under the line (chips, next lines)
    static let sectionTop: CGFloat = 18
    static let sectionInset: CGFloat = 14
    static let sectionRuleOpacity: Double = 0.24
    static let chipSize: CGFloat = 19
    static let chipPadding: CGFloat = 14
    static let chipRadius: CGFloat = 12
    static let chipGap: CGFloat = 8
    static let chipGlyph: CGFloat = 11
    static let chipStrokeOpacity: Double = 0.55
    static let nextLineSize: CGFloat = 17
    static let nextTimeSize: CGFloat = 13
    static let nextTimeOpacity: Double = 0.7
    static let nextTextOpacity: Double = 0.72
    static let nextTimeWidth: CGFloat = 40
    // Lyrics
    static let nextLyricSize: CGFloat = 19
    static let nextLyricOpacity: Double = 0.55
    static let nextLyricTop: CGFloat = 14
    // Podcast waveform
    static let waveHeight: CGFloat = 16
    static let waveBarWidth: CGFloat = 3
    static let waveSpacing: CGFloat = 3
    static let waveInterval: Double = 1.0 / 20.0
    static let waveSpeed: Double = 7
    static let wavePhase: Double = 0.9
    static let waveShape: [CGFloat] = [0.35, 0.7, 0.45, 1, 0.5, 0.8, 0.4, 0.9, 0.55, 0.3]
    // Transcript sheet
    static let sheetTitleSize: CGFloat = 30
    static let sheetSubtitleSize: CGFloat = 13
    static let sheetLineSize: CGFloat = 17
    static let sheetRowRadius: CGFloat = 12
    static let sheetRowPadding: CGFloat = 10
    static let sheetListInset: CGFloat = 12

    /// The kit's caption shadow on a picture (rgba(20,28,20,.55)).
    static let textShadow = Color(red: 20.0 / 255.0, green: 28.0 / 255.0, blue: 20.0 / 255.0).opacity(0.55)
    /// The kicker's time pill (rgba(20,28,20,.45) with a white hairline).
    static let pillFill = Color(red: 20.0 / 255.0, green: 28.0 / 255.0, blue: 20.0 / 255.0).opacity(0.45)
    static let pillStroke = Color.white.opacity(0.28)
    static let outlineStroke = Color.white.opacity(0.32)
}

// MARK: - Translations

/// The English lines a post's captions have asked for, by line id. A line is asked for once; a
/// request is never cancelled midway (a line that scrolled past still lands for its next showing),
/// and only real translations are kept: when the service cannot answer, the line has no English.
@Observable
@MainActor
final class FeedCaptionTranslations {
    private var texts: [String: String] = [:]
    @ObservationIgnored private var requested: Set<String> = []

    func text(for lineID: String) -> String? { texts[lineID] }

    func request(_ line: TranscriptSegment, from source: TranslationLanguage, to target: TranslationLanguage) {
        guard !requested.contains(line.id) else { return }
        requested.insert(line.id)
        let id = line.id
        let text = line.text
        Task { [weak self] in
            let outcome = await TranslationService.translation(of: text, from: source, to: target)
            guard case .translated(let english) = outcome else { return }
            let clean = english.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !clean.isEmpty else { return }
            self?.texts[id] = clean
        }
    }
}

/// Which translation a caption asks for: the line on screen while English is on.
private struct CaptionTranslationKey: Equatable {
    let lineID: String
    let on: Bool
}

private enum CaptionEnglish {
    /// The translation service's language for an ISO code; nil for a language it does not translate.
    static func translationLanguage(code: String) -> TranslationLanguage? {
        switch TranscriptLanguage.target(code: code).code {
        case "en": return .english
        case "fr": return .french
        default: return nil
        }
    }

    /// Asks for the line in the learner's own language. Only a target-language line is translated.
    static func request(_ line: TranscriptSegment, model: FeedModel, into store: FeedCaptionTranslations) {
        guard line.allowsWordLookup,
              let source = translationLanguage(code: line.language.code),
              let target = translationLanguage(code: model.cardContext.nativeCode),
              source != target else { return }
        store.request(line, from: source, to: target)
    }
}

// MARK: - Shared pieces

private enum CaptionSeek {
    /// Back to a line (a word or line tap, a "next line" or transcript row), inside the post's window.
    static func replay(_ line: TranscriptSegment, item: FeedItem, model: FeedModel, controller: YouTubePlayerController) {
        Haptics.tap()
        model.replayedLine(on: item)   // engine v3: a line the learner went back to is a signal (never an idle loop)
        controller.seek(to: VideoCaptionReplay.seekTarget(lineStart: line.start, window: item.playWindow))
    }
}

private enum CaptionLabels {
    /// "A2", or "≈ A2" for an estimate; nil when the post has no level.
    static func level(_ item: FeedItem) -> String? {
        guard let level = item.level else { return nil }
        return item.levelIsEstimate ? "≈ \(level.rawValue)" : level.rawValue
    }

    static func topicParts(_ item: FeedItem) -> [String] { [item.topic.label, level(item) ?? ""] }
    static func songParts(_ item: FeedItem) -> [String] { ["Song", level(item) ?? ""] }
    static func podcastParts(_ item: FeedItem) -> [String] { ["Podcast", level(item) ?? ""] }

    /// "1:04".
    static func clock(_ seconds: Double) -> String {
        let whole = seconds.isFinite ? max(0, Int(seconds.rounded(.down))) : 0
        return String(format: "%d:%02d", whole / 60, whole % 60)
    }

    /// "0:03 / 0:12" inside the post's window; nil without a window.
    static func elapsed(_ item: FeedItem, time: Double) -> String? {
        guard let window = item.playWindow, window.duration > 0 else { return nil }
        let inside = min(max(0, time - window.start), window.duration)
        return "\(clock(inside)) / \(clock(window.duration))"
    }

    /// A line's start inside the post's window ("0:04").
    static func offset(_ line: TranscriptSegment, in item: FeedItem) -> String {
        clock(line.start - (item.playWindow?.start ?? 0))
    }
}

/// Everything a look needs about the line on screen, and what its controls do.
private struct CaptionParts {
    let item: FeedItem
    let line: TranscriptSegment
    let time: Double
    let lines: [TranscriptSegment]
    let savedKeys: Set<String>
    /// The English line, nil while English is off or until (unless) it arrives.
    let english: String?
    let englishOn: Bool
    let onToggleEnglish: () -> Void
    let onWord: (String, String) -> Void
    let onReplay: (TranscriptSegment) -> Void
    let onSay: ((TranscriptSegment) -> Void)?
    let onTranscript: (() -> Void)?

    var index: Int? { lines.firstIndex { $0.id == line.id } }
    var canSay: Bool { onSay != nil && FeedShadowing.canSay(line) }

    /// "Line 2 of 5"; nil when the line is not in the post's list.
    var lineCount: String? {
        guard let index else { return nil }
        return "Line \(index + 1) of \(lines.count)"
    }

    func say() { onSay?(line) }
    func replay() { onReplay(line) }

    /// The lines after the one on screen, at most `count`.
    func following(_ count: Int) -> [TranscriptSegment] {
        guard let index else { return [] }
        return Array(lines.dropFirst(index + 1).prefix(max(0, count)))
    }

    static func make(item: FeedItem, model: FeedModel, controller: YouTubePlayerController, line: TranscriptSegment,
                     time: Double, savedKeys: Set<String>, english: String?, englishOn: Bool,
                     onToggleEnglish: @escaping () -> Void, onWord: @escaping (String, String) -> Void,
                     onSay: ((TranscriptSegment) -> Void)?, onTranscript: (() -> Void)?) -> CaptionParts {
        CaptionParts(item: item, line: line, time: time, lines: model.subtitleSegments(for: item) ?? [],
                     savedKeys: savedKeys, english: english, englishOn: englishOn, onToggleEnglish: onToggleEnglish,
                     onWord: onWord,
                     onReplay: { segment in CaptionSeek.replay(segment, item: item, model: model, controller: controller) },
                     onSay: onSay, onTranscript: onTranscript)
    }
}

/// How a look sets its big line: three sizes picked by length, serif or sans.
private struct CaptionLineStyle {
    let large: CGFloat
    let medium: CGFloat
    let small: CGFloat
    let serif: Bool
    let italic: Bool
    let weight: Font.Weight
    /// The rendered line height as a multiple of the size (for the four-line budget).
    let lineHeight: CGFloat
    /// Extra space between wrapped rows, as a multiple of the size (negative sets them tighter).
    let rowGap: CGFloat
    /// Wrapped in « » (a lyric).
    let quoted: Bool

    func size(at step: Int) -> CGFloat {
        switch min(max(step, 0), 2) {
        case 0: return large
        case 1: return medium
        default: return small
        }
    }

    /// The first size to try, by the line's length (as post captions do).
    func startStep(for text: String) -> Int {
        if text.count <= Tuning.feedPostCaptionLargeMaxCharacters { return 0 }
        if text.count <= Tuning.feedPostCaptionMediumMaxCharacters { return 1 }
        return 2
    }

    static let caption = CaptionLineStyle(large: 31, medium: 26, small: 22, serif: false, italic: false,
                                          weight: .semibold, lineHeight: 1.2, rowGap: -0.04, quoted: false)
    static let quote = CaptionLineStyle(large: 46, medium: 38, small: 31, serif: true, italic: false,
                                        weight: .regular, lineHeight: 1.15, rowGap: -0.1, quoted: false)
    static let coverLine = CaptionLineStyle(large: 23, medium: 20, small: 18, serif: false, italic: false,
                                            weight: .semibold, lineHeight: 1.2, rowGap: -0.04, quoted: false)
    static let lyric = CaptionLineStyle(large: 27, medium: 24, small: 21, serif: true, italic: true,
                                        weight: .regular, lineHeight: 1.25, rowGap: 0, quoted: true)
    static let podcast = CaptionLineStyle(large: 30, medium: 26, small: 22, serif: true, italic: false,
                                          weight: .regular, lineHeight: 1.2, rowGap: -0.06, quoted: false)
    static let transcript = CaptionLineStyle(large: 17, medium: 17, small: 17, serif: false, italic: false,
                                             weight: .regular, lineHeight: 1.3, rowGap: 0.05, quoted: false)
}

/// What the words are drawn over.
private enum CaptionPalette {
    case picture
    case paper

    func color(saved: Bool, spoken: Bool) -> Color {
        switch self {
        case .picture:
            if saved { return Theme.primaryText }
            return spoken ? Color.white : Color.white.opacity(Layout.upcomingOpacity)
        case .paper:
            return saved ? Theme.kitAmberText : Theme.kitInk
        }
    }

    var underline: Color {
        switch self {
        case .picture: return Theme.kitPeach
        case .paper: return Theme.kitHoney
        }
    }

    var shadow: Color {
        switch self {
        case .picture: return Layout.textShadow
        case .paper: return .clear
        }
    }
}

/// The big line's type: the kit serif or sans at one size.
private struct CaptionType: ViewModifier {
    let style: CaptionLineStyle
    let size: CGFloat

    @ViewBuilder
    func body(content: Content) -> some View {
        if style.serif {
            content.kitDisplay(size, weight: style.weight, italic: style.italic)
        } else {
            content.kitSans(size, weight: style.weight, tight: true)
        }
    }
}

// MARK: - Layouts

/// A wrapping layout whose rows start at the leading edge (caption words, word chips).
private struct CaptionFlow: SwiftUI.Layout {
    var spacing: CGFloat
    var lineSpacing: CGFloat

    private struct Row {
        var indices: [Int] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func rows(maxWidth: CGFloat, subviews: Subviews) -> [Row] {
        var rows: [Row] = []
        var current = Row()
        for index in subviews.indices {
            let size = subviews[index].sizeThatFits(.unspecified)
            let added = current.indices.isEmpty ? size.width : current.width + spacing + size.width
            if !current.indices.isEmpty && added > maxWidth {
                rows.append(current)
                current = Row()
                current.width = size.width
            } else {
                current.width = added
            }
            current.indices.append(index)
            current.height = max(current.height, size.height)
        }
        if !current.indices.isEmpty { rows.append(current) }
        return rows
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        let laid = rows(maxWidth: maxWidth, subviews: subviews)
        let gaps = lineSpacing * CGFloat(max(0, laid.count - 1))
        let height = max(0, laid.reduce(0) { $0 + $1.height } + gaps)
        let widest = laid.map { $0.width }.max() ?? 0
        return CGSize(width: proposal.width ?? widest, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var y = bounds.minY
        for row in rows(maxWidth: bounds.width, subviews: subviews) {
            var x = bounds.minX
            for index in row.indices {
                let size = subviews[index].sizeThatFits(.unspecified)
                subviews[index].place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
                x += size.width + spacing
            }
            y += row.height + lineSpacing
        }
    }
}

/// Offers its one child at most `maxHeight` and takes the child's own size (a `.frame(maxHeight:)`
/// would stretch to the cap inside a stack with a spacer).
private struct CaptionHeightCap: SwiftUI.Layout {
    var maxHeight: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        guard let child = subviews.first else { return .zero }
        let height = min(proposal.height ?? maxHeight, maxHeight)
        return child.sizeThatFits(ProposedViewSize(width: proposal.width, height: height))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard let child = subviews.first else { return }
        child.place(at: bounds.origin, proposal: ProposedViewSize(width: bounds.width, height: bounds.height))
    }
}

// MARK: - Words

/// A line's words, each its own tap target: spoken words bright, the rest dimmer, saved words
/// highlighted, lookupable words underlined. A word tap replays the line and looks the word up.
private struct CaptionWords: View {
    let line: TranscriptSegment
    let spokenCount: Int
    let savedKeys: Set<String>
    let style: CaptionLineStyle
    let size: CGFloat
    let palette: CaptionPalette
    let onWord: (String, String) -> Void
    let onReplay: (TranscriptSegment) -> Void

    var body: some View {
        let words = TranscriptCapture.tokens(of: line.text)
        CaptionFlow(spacing: size * Layout.wordSpacingRatio, lineSpacing: size * style.rowGap) {
            ForEach(Array(words.enumerated()), id: \.offset) { index, token in
                glued(token, index: index, last: words.count - 1)
            }
        }
    }

    /// A lyric's « and » travel with its first and last word, so neither is left alone on a row.
    @ViewBuilder
    private func glued(_ token: String, index: Int, last: Int) -> some View {
        if style.quoted, index == 0 || index == last {
            HStack(alignment: .firstTextBaseline, spacing: size * Layout.wordSpacingRatio) {
                if index == 0 { mark("«") }
                word(token, index: index)
                if index == last { mark("»") }
            }
        } else {
            word(token, index: index)
        }
    }

    private func word(_ token: String, index: Int) -> some View {
        let headword = TranscriptCapture.headword(tokenAt: index, in: line.text)
        let lookupable = line.allowsWordLookup && TranscriptCapture.isLookupable(headword)
        let saved = lookupable && TranscriptCapture.isHighlighted(headword, savedKeys: savedKeys)
        return Text(token)
            // Only a word already in the Library is underlined; every target-language word can be tapped.
            .underline(saved, color: palette.underline)
            .modifier(CaptionType(style: style, size: size))
            .foregroundStyle(palette.color(saved: saved, spoken: index < spokenCount))
            .shadow(color: palette.shadow, radius: Layout.textShadowRadius, y: 1)
            .contentShape(Rectangle())
            .onTapGesture {
                onReplay(line)
                if lookupable { onWord(headword, line.text) }
            }
            .accessibilityAddTraits(lookupable ? .isButton : [])
            .accessibilityHint(lookupable ? (saved ? HomeCopy.savedToMyWords : "Look up this word") : "")
    }

    private func mark(_ glyph: String) -> some View {
        Text(verbatim: glyph)
            .modifier(CaptionType(style: style, size: size))
            .foregroundStyle(palette.color(saved: false, spoken: true))
            .shadow(color: palette.shadow, radius: Layout.textShadowRadius, y: 1)
            .accessibilityHidden(true)
    }
}

/// The line on screen, large: the biggest of the look's sizes that keeps it within four rows of the
/// smallest size, else the smallest size cut at four lines. One accessibility element reading the line.
private struct CaptionBigLine: View {
    let parts: CaptionParts
    let style: CaptionLineStyle
    @ScaledMetric private var budget: CGFloat

    init(parts: CaptionParts, style: CaptionLineStyle) {
        self.parts = parts
        self.style = style
        _budget = ScaledMetric(wrappedValue: style.small * style.lineHeight * CGFloat(Layout.maxLines),
                               relativeTo: Theme.textStyle(forSize: style.small))
    }

    private var spokenCount: Int {
        FeedSubtitleProgress.spokenWordCount(wordCount: TranscriptCapture.tokens(of: parts.line.text).count,
                                             segment: parts.line, at: parts.time)
    }

    private var plainText: String {
        style.quoted ? "« \(parts.line.text) »" : parts.line.text
    }

    var body: some View {
        let start = style.startStep(for: parts.line.text)
        CaptionHeightCap(maxHeight: budget) {
            ViewThatFits(in: .vertical) {
                words(size: style.size(at: start))
                words(size: style.size(at: start + 1))
                words(size: style.small)
                truncated
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
        .onTapGesture { parts.replay() }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(Text(parts.line.text))
    }

    private func words(size: CGFloat) -> some View {
        CaptionWords(line: parts.line, spokenCount: spokenCount, savedKeys: parts.savedKeys, style: style, size: size,
                     palette: .picture, onWord: parts.onWord, onReplay: parts.onReplay)
    }

    private var truncated: some View {
        Text(plainText)
            .modifier(CaptionType(style: style, size: style.small))
            .foregroundStyle(Color.white)
            .shadow(color: Layout.textShadow, radius: Layout.textShadowRadius, y: 1)
            .lineLimit(Layout.maxLines)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// The English line under the big line, when there is one.
private struct CaptionEnglishLine: View {
    let text: String?
    var size: CGFloat = Layout.englishSize

    var body: some View {
        if let text {
            Text(text)
                .kitSans(size)
                .foregroundStyle(FeedPostTone.picture.secondary)
                .shadow(color: Layout.textShadow, radius: Layout.textShadowRadius, y: 1)
                .lineLimit(Layout.englishLines)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, Layout.englishGap)
                .accessibilityLabel("In English: \(text)")
        }
    }
}

/// The big line and its English, cross-fading as the line changes; the block replays on request.
private struct CaptionLineBlock: View {
    let parts: CaptionParts
    let style: CaptionLineStyle
    var englishSize: CGFloat = Layout.englishSize

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionBigLine(parts: parts, style: style)
            CaptionEnglishLine(text: parts.english, size: englishSize)
        }
        .padding(.top, Layout.lineTop)
        .id(parts.line.id)
        .reducedMotionTransition(.opacity)
        .accessibilityAction(named: Text("Replay this line")) { parts.replay() }
    }
}

// MARK: - Kicker row

/// The small line above the caption, with the English switch at its trailing end.
private struct CaptionKickerRow<Leading: View>: View {
    let parts: CaptionParts
    @ViewBuilder let leading: Leading

    var body: some View {
        HStack(spacing: Layout.kickerGap) {
            leading
            Spacer(minLength: 0)
            CaptionEnglishToggle(isOn: parts.englishOn, action: parts.onToggleEnglish)
        }
    }
}

/// "English": shows or hides the English line under every caption.
private struct CaptionEnglishToggle: View {
    let isOn: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("English")
                .kitSans(Layout.kickerSize, weight: .semibold)
                .foregroundStyle(isOn ? Theme.kitForest : Color.white)
                .padding(.horizontal, Layout.pillHorizontal)
                .padding(.vertical, Layout.pillVertical)
                .background(isOn ? Theme.kitCream : Layout.pillFill, in: Capsule())
                .overlay(Capsule().strokeBorder(isOn ? Color.clear : Layout.pillStroke, lineWidth: 1))
                .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("English")
        .accessibilityValue(isOn ? "On" : "Off")
        .accessibilityHint("Shows each subtitle line in English under it")
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}

/// "0:03 / 0:12" in a pill and "Line 2 of 5".
private struct CaptionClockKicker: View {
    let parts: CaptionParts

    var body: some View {
        HStack(spacing: Layout.kickerGap) {
            if let elapsed = CaptionLabels.elapsed(parts.item, time: parts.time) {
                clockPill(elapsed)
            }
            if let count = parts.lineCount {
                Text(count)
                    .kitSans(Layout.kickerSize, weight: .semibold)
                    .foregroundStyle(FeedPostTone.picture.secondary.opacity(Layout.lineCountOpacity))
                    .lineLimit(1)
            }
        }
        .shadow(color: Layout.textShadow, radius: 4, y: 1)
    }

    private func clockPill(_ elapsed: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: "play.fill")
                .font(.system(size: Layout.pillGlyph, weight: .semibold))
                .accessibilityHidden(true)
            Text(elapsed)
                .kitSans(Layout.kickerSize, weight: .semibold)
                .monospacedDigit()
                .lineLimit(1)
        }
        .foregroundStyle(FeedPostTone.picture.secondary)
        .padding(.horizontal, Layout.pillHorizontal)
        .padding(.vertical, Layout.pillVertical)
        .background(Layout.pillFill, in: Capsule())
        .overlay(Capsule().strokeBorder(Layout.pillStroke, lineWidth: 1))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(elapsed.replacingOccurrences(of: " / ", with: " of "))
    }
}

/// "Podcast · B1" with a small waveform that moves while the episode plays.
private struct CaptionPodcastKicker: View {
    let item: FeedItem
    let playing: Bool

    var body: some View {
        HStack(spacing: Layout.actionsGap) {
            FeedPostKicker(parts: CaptionLabels.podcastParts(item))
            CaptionWaveform(playing: playing)
        }
    }
}

/// A few bars: still while paused and under Reduce Motion.
private struct CaptionWaveform: View {
    let playing: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        TimelineView(.animation(minimumInterval: Layout.waveInterval, paused: reduceMotion || !playing)) { context in
            bars(at: context.date.timeIntervalSinceReferenceDate)
        }
        .frame(height: Layout.waveHeight)
        .accessibilityHidden(true)
    }

    private func bars(at time: Double) -> some View {
        HStack(alignment: .center, spacing: Layout.waveSpacing) {
            ForEach(0..<Layout.waveShape.count, id: \.self) { index in
                Capsule()
                    .fill(Theme.kitPeach)
                    .frame(width: Layout.waveBarWidth, height: height(index, time))
            }
        }
    }

    private func height(_ index: Int, _ time: Double) -> CGFloat {
        let base = Layout.waveHeight * Layout.waveShape[index]
        guard playing, !reduceMotion else { return base }
        let wobble = 0.55 + 0.45 * sin(time * Layout.waveSpeed + Double(index) * Layout.wavePhase)
        return max(Layout.waveBarWidth, base * CGFloat(wobble))
    }
}

// MARK: - Buttons

/// The kit's caption button: outlined on the picture, or filled cream (the quote look's "Say it").
private struct CaptionPill: View {
    let systemImage: String
    let title: String
    var filled: Bool = false
    let action: () -> Void

    private var radius: CGFloat { filled ? Layout.filledRadius : Layout.outlineRadius }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Layout.kickerGap) {
                Image(systemName: systemImage)
                    .font(.system(size: Layout.buttonGlyph, weight: .semibold))
                    .accessibilityHidden(true)
                Text(title)
                    .kitSans(filled ? Layout.filledButtonSize : Layout.buttonSize, weight: .semibold)
            }
            .foregroundStyle(filled ? Theme.kitForest : Color.white)
            .padding(.horizontal, Layout.buttonPadding)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(filled ? Theme.kitLime : Color.clear,
                        in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: radius, style: .continuous)
                .strokeBorder(filled ? Color.clear : Layout.outlineStroke, lineWidth: 1))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// "Transcript" (when the feed offers it) and "Say it" (when the line can be said).
private struct CaptionActions: View {
    let parts: CaptionParts
    var filledSay: Bool = false

    var body: some View {
        if parts.canSay || parts.onTranscript != nil {
            HStack(spacing: Layout.actionsGap) {
                if let open = parts.onTranscript {
                    CaptionPill(systemImage: "text.alignleft", title: "Transcript", action: open)
                        .accessibilityLabel("Transcript")
                        .accessibilityHint("Shows every line of this video")
                }
                if parts.canSay {
                    CaptionPill(systemImage: "mic.fill", title: "Say it", filled: filledSay, action: say)
                        .accessibilityLabel("Say it")
                        .accessibilityHint("Record yourself saying the subtitle line on screen")
                }
                Spacer(minLength: 0)
            }
            .padding(.top, Layout.actionsTop)
        }
    }

    private func say() { parts.say() }
}

// MARK: - Sections under the line

private struct CaptionChip: Identifiable {
    let headword: String
    let saved: Bool
    var id: String { headword.lowercased() }
}

private enum CaptionChips {
    /// The line's lookupable headwords, unsaved first, without repeats, at most `limit`.
    static func of(_ line: TranscriptSegment, savedKeys: Set<String>, limit: Int) -> [CaptionChip] {
        guard line.allowsWordLookup else { return [] }
        var seen = Set<String>()
        var unsaved: [CaptionChip] = []
        var saved: [CaptionChip] = []
        for index in TranscriptCapture.tokens(of: line.text).indices {
            let headword = TranscriptCapture.headword(tokenAt: index, in: line.text)
            guard headword.count >= 2, TranscriptCapture.isLookupable(headword),
                  seen.insert(headword.lowercased()).inserted else { continue }
            let chip = CaptionChip(headword: headword,
                                   saved: TranscriptCapture.isHighlighted(headword, savedKeys: savedKeys))
            if chip.saved {
                saved.append(chip)
            } else {
                unsaved.append(chip)
            }
        }
        return Array((unsaved + saved).prefix(max(0, limit)))
    }
}

/// A hairline above a section under the caption.
private struct CaptionSectionRule: View {
    var body: some View {
        Rectangle()
            .fill(Color.white.opacity(Layout.sectionRuleOpacity))
            .frame(height: KitMetrics.rule)
            .accessibilityHidden(true)
    }
}

/// "Words in this line": the words to catch, each opening the word sheet.
private struct CaptionWordChips: View {
    let parts: CaptionParts

    var body: some View {
        let chips = CaptionChips.of(parts.line, savedKeys: parts.savedKeys, limit: Tuning.feedCaptionWordChips)
        if !chips.isEmpty {
            VStack(alignment: .leading, spacing: Layout.actionsGap) {
                Text("Words in this line")
                    .kitSans(Layout.kickerSize, weight: .semibold)
                    .foregroundStyle(FeedPostTone.picture.secondary)
                    .shadow(color: Layout.textShadow, radius: 4, y: 1)
                    .accessibilityAddTraits(.isHeader)
                CaptionFlow(spacing: Layout.chipGap, lineSpacing: Layout.chipGap) {
                    ForEach(chips) { chip in
                        chipButton(chip)
                    }
                }
            }
            .padding(.top, Layout.sectionInset)
            .overlay(alignment: .top) { CaptionSectionRule() }
            .padding(.top, Layout.sectionTop)
        }
    }

    private func chipButton(_ chip: CaptionChip) -> some View {
        Button { open(chip) } label: {
            HStack(spacing: 6) {
                Text(chip.headword)
                    .kitDisplay(Layout.chipSize)
                if chip.saved {
                    Image(systemName: "bookmark.fill")
                        .font(.system(size: Layout.chipGlyph, weight: .semibold))
                        .accessibilityHidden(true)
                }
            }
            .foregroundStyle(chip.saved ? Color.white : Theme.kitForest)
            .padding(.horizontal, Layout.chipPadding)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(chip.saved ? Color.clear : Theme.kitCream,
                        in: RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.chipRadius, style: .continuous)
                .strokeBorder(chip.saved ? Color.white.opacity(Layout.chipStrokeOpacity) : Color.clear, lineWidth: 1))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(chip.headword)
        .accessibilityHint(chip.saved ? HomeCopy.savedToMyWords : "Look up this word")
    }

    private func open(_ chip: CaptionChip) {
        Haptics.tap()
        parts.onWord(chip.headword, parts.line.text)
    }
}

/// A song's next line, dim, waiting under the lyric.
private struct CaptionNextLyric: View {
    let parts: CaptionParts

    var body: some View {
        if let next = parts.following(1).first {
            Text(next.text)
                .kitDisplay(Layout.nextLyricSize, italic: true)
                .foregroundStyle(Color.white.opacity(Layout.nextLyricOpacity))
                .shadow(color: Layout.textShadow, radius: 4, y: 1)
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, Layout.nextLyricTop)
                .accessibilityLabel("Next line: \(next.text)")
        }
    }
}

/// "Next lines": the lines that follow, each a row that plays from it.
private struct CaptionNextLines: View {
    let parts: CaptionParts

    var body: some View {
        let next = parts.following(Tuning.feedCaptionNextLines)
        if !next.isEmpty {
            VStack(alignment: .leading, spacing: 0) {
                Text("Next lines")
                    .kitSans(Layout.kickerSize, weight: .semibold)
                    .foregroundStyle(FeedPostTone.picture.secondary)
                    .accessibilityAddTraits(.isHeader)
                ForEach(next) { line in
                    row(line)
                }
            }
            .shadow(color: Layout.textShadow, radius: 4, y: 1)
            .padding(.top, Layout.sectionInset)
            .overlay(alignment: .top) { CaptionSectionRule() }
            .padding(.top, Layout.sectionTop)
        }
    }

    private func row(_ line: TranscriptSegment) -> some View {
        let start = CaptionLabels.offset(line, in: parts.item)
        return Button { parts.onReplay(line) } label: {
            HStack(spacing: Layout.chipPadding) {
                Text(start)
                    .kitSans(Layout.nextTimeSize, weight: .semibold)
                    .monospacedDigit()
                    .foregroundStyle(Color.white.opacity(Layout.nextTimeOpacity))
                    .frame(minWidth: Layout.nextTimeWidth, alignment: .leading)
                Text(line.text)
                    .kitSans(Layout.nextLineSize)
                    .foregroundStyle(Color.white.opacity(Layout.nextTextOpacity))
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(start), \(line.text)")
        .accessibilityHint("Plays from this line")
    }
}

// MARK: - Looks on a full-height video

/// `.caption`: time and line count, the line large in sans, its English.
private struct CaptionLookView: View {
    let parts: CaptionParts

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionKickerRow(parts: parts) { CaptionClockKicker(parts: parts) }
            CaptionLineBlock(parts: parts, style: .caption)
            CaptionActions(parts: parts)
        }
    }
}

/// `.quote`: topic and level, a guillemet, the line as a serif pull quote, the cream "Say it".
private struct CaptionQuoteLook: View {
    let parts: CaptionParts

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionKickerRow(parts: parts) { FeedPostKicker(parts: CaptionLabels.topicParts(parts.item)) }
            Text(verbatim: "«")
                .kitDisplay(Layout.quoteMarkSize)
                .foregroundStyle(Theme.kitPeach)
                // The guillemet sits at the middle of its line box: centring it in a shorter frame keeps
                // it clear of the line under it.
                .frame(height: Layout.quoteMarkHeight, alignment: .center)
                .padding(.top, Layout.quoteMarkTop)
                .padding(.bottom, 4)
                .accessibilityHidden(true)
            CaptionLineBlock(parts: parts, style: .quote)
            CaptionActions(parts: parts, filledSay: true)
        }
    }
}

/// `.cover`: a rule, topic and level, the post's title as a cover line, the spoken line small under
/// it. Without a line on screen the cover title still shows.
private struct CaptionCoverLook: View {
    let item: FeedItem
    let parts: CaptionParts?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            head
            CaptionCoverTitle(title: item.title)
                .padding(.top, Layout.coverTitleGap)
            if let parts {
                CaptionLineBlock(parts: parts, style: .coverLine, englishSize: Layout.englishSmall)
                CaptionActions(parts: parts)
            }
        }
    }

    private var head: some View {
        HStack(spacing: Layout.kickerGap) {
            FeedPostKicker(parts: CaptionLabels.topicParts(item))
            Spacer(minLength: 0)
            if let parts {
                CaptionEnglishToggle(isOn: parts.englishOn, action: parts.onToggleEnglish)
            }
        }
        .frame(minHeight: Theme.minimumHitTarget)
        .padding(.top, Layout.coverRuleTop)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color.white.opacity(Layout.coverRuleOpacity))
                .frame(height: KitMetrics.rule)
                .accessibilityHidden(true)
        }
    }
}

/// The post's title in the kit's very large serif, smaller for a long title.
private struct CaptionCoverTitle: View {
    let title: String

    private var size: CGFloat {
        if title.count <= Tuning.feedPostCaptionLargeMaxCharacters { return Layout.coverLarge }
        if title.count <= Tuning.feedPostCaptionMediumMaxCharacters { return Layout.coverMedium }
        return Layout.coverSmall
    }

    var body: some View {
        Text(title)
            .kitDisplay(size)
            .foregroundStyle(FeedPostTone.picture.secondary)
            .shadow(color: Layout.textShadow, radius: Layout.textShadowRadius, y: 1)
            .lineLimit(Layout.coverTitleLines)
            .minimumScaleFactor(0.8)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityAddTraits(.isHeader)
    }
}

/// `.words`: the line, then the words to catch in it.
private struct CaptionWordsLook: View {
    let parts: CaptionParts

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionKickerRow(parts: parts) { EmptyView() }
            CaptionLineBlock(parts: parts, style: .caption)
            CaptionWordChips(parts: parts)
            CaptionActions(parts: parts)
        }
    }
}

/// `.lyrics`: "Song · level", the line as a lyric in « », the next line waiting under it.
private struct CaptionLyricsLook: View {
    let parts: CaptionParts

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionKickerRow(parts: parts) { FeedPostKicker(parts: CaptionLabels.songParts(parts.item)) }
            CaptionLineBlock(parts: parts, style: .lyric, englishSize: Layout.englishSmall)
            CaptionNextLyric(parts: parts)
            CaptionActions(parts: parts)
        }
    }
}

/// `.podcast`: "Podcast · level" with the waveform, the line in serif.
private struct CaptionPodcastLook: View {
    let parts: CaptionParts
    let playing: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionKickerRow(parts: parts) { CaptionPodcastKicker(item: parts.item, playing: playing) }
            CaptionLineBlock(parts: parts, style: .podcast)
            CaptionActions(parts: parts)
        }
    }
}

private struct CaptionOverlayLook: View {
    let look: FeedVideoLook
    let parts: CaptionParts
    let playing: Bool

    var body: some View {
        switch look {
        case .caption: CaptionLookView(parts: parts)
        case .quote: CaptionQuoteLook(parts: parts)
        case .cover: CaptionCoverLook(item: parts.item, parts: parts)
        case .words: CaptionWordsLook(parts: parts)
        case .lyrics: CaptionLyricsLook(parts: parts)
        case .podcast: CaptionPodcastLook(parts: parts, playing: playing)
        }
    }
}

// MARK: - Looks in a wide post's band

/// The band's kicker: time and line count, a song's or an episode's label, or only the switch.
private struct CaptionBandKicker: View {
    let look: FeedVideoLook
    let parts: CaptionParts
    let playing: Bool

    var body: some View {
        switch look {
        case .caption, .quote, .cover:
            CaptionKickerRow(parts: parts) { CaptionClockKicker(parts: parts) }
        case .words:
            CaptionKickerRow(parts: parts) { EmptyView() }
        case .lyrics:
            CaptionKickerRow(parts: parts) { FeedPostKicker(parts: CaptionLabels.songParts(parts.item)) }
        case .podcast:
            CaptionKickerRow(parts: parts) { CaptionPodcastKicker(item: parts.item, playing: playing) }
        }
    }
}

/// What follows the band's buttons: the next lines, the words to catch, or nothing for a song.
private struct CaptionBandFooter: View {
    let look: FeedVideoLook
    let parts: CaptionParts

    var body: some View {
        switch look {
        case .caption, .quote, .cover, .podcast:
            CaptionNextLines(parts: parts)
        case .words:
            CaptionWordChips(parts: parts)
        case .lyrics:
            EmptyView()
        }
    }
}

private struct CaptionBandLook: View {
    let look: FeedVideoLook
    let parts: CaptionParts
    let playing: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionBandKicker(look: look, parts: parts, playing: playing)
            CaptionEnglishLine(text: parts.english)
            if look == .lyrics {
                CaptionNextLyric(parts: parts)
            }
            CaptionActions(parts: parts)
            CaptionBandFooter(look: look, parts: parts)
        }
    }
}

// MARK: - Public views

/// Captions on a full-height video post, drawn above its byline (picture behind: white text with shadow).
struct FeedCaptionOverlay: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController
    let look: FeedVideoLook
    let savedKeys: Set<String>
    /// (headword, the line it was tapped in)
    let onWord: (String, String) -> Void
    /// "Say it" for the line on screen; nil when speech is switched off for this post.
    var onSay: ((TranscriptSegment) -> Void)? = nil
    /// Opens the transcript; nil hides the control.
    var onTranscript: (() -> Void)? = nil

    @AppStorage("okiri.feed.captionEnglish") private var englishOn = Tuning.feedCaptionTranslationDefaultOn
    @State private var translations = FeedCaptionTranslations()

    var body: some View {
        let time = controller.currentTime
        content(line: model.subtitle(for: item, at: time), time: time)
    }

    @ViewBuilder
    private func content(line: TranscriptSegment?, time: Double) -> some View {
        if let line {
            CaptionOverlayLook(look: look, parts: parts(for: line, time: time), playing: controller.isPlaying)
                .task(id: CaptionTranslationKey(lineID: line.id, on: englishOn)) { requestEnglish(line) }
        } else if look == .cover {
            CaptionCoverLook(item: item, parts: nil)
        }
    }

    private func parts(for line: TranscriptSegment, time: Double) -> CaptionParts {
        CaptionParts.make(item: item, model: model, controller: controller, line: line, time: time,
                          savedKeys: savedKeys, english: englishOn ? translations.text(for: line.id) : nil,
                          englishOn: englishOn, onToggleEnglish: toggleEnglish, onWord: onWord,
                          onSay: onSay, onTranscript: onTranscript)
    }

    private func requestEnglish(_ line: TranscriptSegment) {
        guard englishOn else { return }
        CaptionEnglish.request(line, model: model, into: translations)
    }

    private func toggleEnglish() {
        Haptics.select()
        let on = !englishOn
        englishOn = on
        model.subtitlesToggled(item, on: on)
    }
}

/// The active line on the picture and its translation and actions under the frame.
struct FeedCaptionBand: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController
    let look: FeedVideoLook
    let savedKeys: Set<String>
    /// (headword, the line it was tapped in)
    let onWord: (String, String) -> Void
    /// "Say it" for the line on screen; nil when speech is switched off for this post.
    var onSay: ((TranscriptSegment) -> Void)? = nil
    /// Opens the transcript; nil hides the control.
    var onTranscript: (() -> Void)? = nil

    var onPicture = false

    @AppStorage("okiri.feed.captionEnglish") private var englishOn = Tuning.feedCaptionTranslationDefaultOn
    @State private var translations = FeedCaptionTranslations()

    var body: some View {
        let time = controller.currentTime
        content(line: model.subtitle(for: item, at: time), time: time)
    }

    @ViewBuilder
    private func content(line: TranscriptSegment?, time: Double) -> some View {
        if let line {
            let parts = self.parts(for: line, time: time)
            if onPicture {
                CaptionBigLine(parts: parts, style: .coverLine)
                    .accessibilityIdentifier("feed-caption-picture")
                    .accessibilityAction(named: Text("Replay this line")) { parts.replay() }
                    .padding(.horizontal, Space.lg)
                    .padding(.top, Space.lg)
                    .padding(.bottom, Space.md)
                    .background {
                        LinearGradient(colors: [.clear, .black.opacity(0.8)], startPoint: .top, endPoint: .bottom)
                            .allowsHitTesting(false)
                    }
            } else {
                CaptionBandLook(look: look, parts: parts, playing: controller.isPlaying)
                    .task(id: CaptionTranslationKey(lineID: line.id, on: englishOn)) { requestEnglish(line) }
            }
        }
    }

    private func parts(for line: TranscriptSegment, time: Double) -> CaptionParts {
        CaptionParts.make(item: item, model: model, controller: controller, line: line, time: time,
                          savedKeys: savedKeys, english: englishOn ? translations.text(for: line.id) : nil,
                          englishOn: englishOn, onToggleEnglish: toggleEnglish, onWord: onWord,
                          onSay: onSay, onTranscript: onTranscript)
    }

    private func requestEnglish(_ line: TranscriptSegment) {
        guard englishOn else { return }
        CaptionEnglish.request(line, model: model, into: translations)
    }

    private func toggleEnglish() {
        Haptics.select()
        let on = !englishOn
        englishOn = on
        model.subtitlesToggled(item, on: on)
    }
}

/// In place of a video post's captions while it has none: its timed captions are still loading, or the video
/// has none in the feed's language. The post plays in Okiri's player either way (owner, 11 December 2026: the
/// store layout is never a fallback for missing captions).
struct FeedCaptionsNote: View {
    let state: FeedCaptionState

    var body: some View {
        if let text = state.note {
            HStack(spacing: 6) {
                if state == .loading {
                    ProgressView()
                        .controlSize(.mini)
                        .tint(.white)
                } else {
                    Image(systemName: "captions.bubble")
                        .font(.system(size: 12, weight: .semibold))
                        .accessibilityHidden(true)
                }
                Text(text)
                    .kitSans(13, weight: .semibold)
            }
            .foregroundStyle(.white.opacity(0.85))
            .shadow(color: FeedPostTone.picture.shadow, radius: 4, y: 1)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            .accessibilityIdentifier("feed-captions-note")
        }
    }
}

/// The whole transcript of a post on kit paper (presented as a sheet by the feed).
struct FeedTranscriptSheet: View {
    let item: FeedItem
    let model: FeedModel
    let controller: YouTubePlayerController
    let savedKeys: Set<String>
    let onWord: (String, String) -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var dragging = false

    private var lines: [TranscriptSegment] { model.subtitleSegments(for: item) ?? [] }
    private var activeID: String? { model.subtitle(for: item, at: controller.currentTime)?.id }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            if lines.isEmpty {
                emptyState
            } else {
                list
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Theme.kitPaper)
        .environment(\.colorScheme, .light)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Transcript")
                .kitDisplay(Layout.sheetTitleSize)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
            Text(item.title)
                .kitSans(Layout.sheetSubtitleSize)
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, KitMetrics.pageMargin)
        .padding(.top, 24)
        .padding(.bottom, Layout.sheetListInset)
        .kitRuleBelow()
    }

    private var emptyState: some View {
        Text("No transcript for this one yet.")
            .kitSans(15)
            .foregroundStyle(Theme.kitSoft)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(KitMetrics.pageMargin)
    }

    private var list: some View {
        let active = activeID
        return ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 2) {
                    ForEach(lines) { line in
                        CaptionTranscriptRow(item: item, line: line, isActive: line.id == active,
                                             savedKeys: savedKeys, onWord: onWord, onSeek: seek)
                            .id(line.id)
                    }
                }
                .padding(Layout.sheetListInset)
            }
            .scrollIndicators(.hidden)
            .onScrollPhaseChange { _, phase, _ in
                dragging = phase == .tracking || phase == .interacting || phase == .decelerating
            }
            .onAppear { scroll(to: active, with: proxy, animated: false) }
            .onChange(of: active) { _, id in
                guard !dragging else { return }
                scroll(to: id, with: proxy, animated: true)
            }
        }
    }

    private func scroll(to id: String?, with proxy: ScrollViewProxy, animated: Bool) {
        guard let id else { return }
        if animated {
            withAnimation(Theme.motion(.easeInOut(duration: 0.3), reduceMotion: reduceMotion)) {
                proxy.scrollTo(id, anchor: .center)
            }
        } else {
            proxy.scrollTo(id, anchor: .center)
        }
    }

    private func seek(_ line: TranscriptSegment) {
        CaptionSeek.replay(line, item: item, model: model, controller: controller)
    }
}

/// One transcript line: its time, then its words; the line on screen sits on the selected fill.
private struct CaptionTranscriptRow: View {
    let item: FeedItem
    let line: TranscriptSegment
    let isActive: Bool
    let savedKeys: Set<String>
    let onWord: (String, String) -> Void
    let onSeek: (TranscriptSegment) -> Void

    var body: some View {
        HStack(alignment: .top, spacing: Layout.actionsGap) {
            Text(CaptionLabels.offset(line, in: item))
                .kitSans(Layout.nextTimeSize, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitSoft)
                .frame(minWidth: Layout.nextTimeWidth, alignment: .leading)
                .padding(.top, 2)
            CaptionWords(line: line, spokenCount: Int.max, savedKeys: savedKeys, style: .transcript,
                         size: Layout.sheetLineSize, palette: .paper, onWord: onWord, onReplay: onSeek)
        }
        .padding(Layout.sheetRowPadding)
        .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget, alignment: .leading)
        .background(isActive ? Theme.kitSelectedFill : Color.clear,
                    in: RoundedRectangle(cornerRadius: Layout.sheetRowRadius, style: .continuous))
        .contentShape(Rectangle())
        .onTapGesture { onSeek(line) }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(Text("\(CaptionLabels.offset(line, in: item)), \(line.text)"))
        .accessibilityAddTraits(isActive ? .isSelected : [])
        .accessibilityAction(named: Text("Play from this line")) { onSeek(line) }
    }
}
