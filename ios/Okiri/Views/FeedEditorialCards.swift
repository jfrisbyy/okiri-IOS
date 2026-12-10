//
//  FeedEditorialCards.swift
//  Okiri
//
//  The feed's editorial posts: news, discovery and stories (a `FeedItem` of kind `.news`, told apart
//  by its article kind), drawn as the native kit's news, discovery, magazine and book families
//  (design/native-kit/references/formats/news-discovery.jpg, references/interaction/reading.jpg,
//  references/interaction/main-and-kids.jpg and references/motion/swipe.html):
//   • news with a photo: "Night report"; news without one: "Morning brief"; news whose own text
//     carries a quotation or a figure with its unit may also wear "Quote-led report", and news with
//     a photo and three short opening sentences "Brief in three lines" (by `FeedLooks.stableIndex`);
//   • discovery with one photo: "Tide-pool reveal", "Magazine cover" or "Field note" by the card's
//     stable variant; with no photo: "Field note"; with two or more photos: "Magazine spread";
//   • a story with a photo: "Illustrated excerpt"; without one: "Dialogue excerpt".
//  Cards only draw and report; what a headline says comes from `HeadlineSandwich` and the article.
//  The creator's byline, Follow and the save / show-again glyphs are the page's `FeedPostDeck`,
//  drawn in white over the bottom strip, so every paper look ends above a dark band.
//

import Foundation
import SwiftUI

private enum Layout {
    /// Trailing room a card's own text keeps clear of the post's actions.
    static let railClearance: CGFloat = 52
    /// Room above the deck strip the action glyphs reach into; paper ends above it.
    static let glyphRoom: CGFloat = 36
    /// Room a photo credit takes under the toolbar before a top block starts.
    static let creditRoom: CGFloat = 20
    static let blockGap: CGFloat = 14
    static let headlineGap: CGFloat = 2
    static let headlineScale: CGFloat = 1.25
    static let headlineMin: CGFloat = 30
    static let headlineMax: CGFloat = 52
    static let coverHeadlineScale: CGFloat = 1.05
    static let coverHeadlineMax: CGFloat = 40
    static let dialogueHeadlineScale: CGFloat = 1.45
    static let dialogueHeadlineMax: CGFloat = 60
    static let hintSize: CGFloat = 12
    static let summarySize: CGFloat = 17
    static let briefSummarySize: CGFloat = 15
    static let readSize: CGFloat = 15
    static let smallSize: CGFloat = 11
    static let creditSize: CGFloat = 11
    static let mastheadSize: CGFloat = 17
    static let coverMastheadSize: CGFloat = 56
    static let fieldSummarySize: CGFloat = 22
    static let spreadSummarySize: CGFloat = 19
    static let excerptOpeningSize: CGFloat = 19
    static let dialogueOpeningSize: CGFloat = 24
    static let capsulePadding: CGFloat = 18
    static let sheetRadius: CGFloat = 24
    static let doubleRuleWidth: CGFloat = 76
    static let doubleRuleGap: CGFloat = 3
    /// Shares of the page height.
    static let briefArtShare: CGFloat = 0.28
    static let fieldBandShare: CGFloat = 0.36
    static let spreadBandShare: CGFloat = 0.34
    static let excerptPhotoShare: CGFloat = 0.5
    /// At most this many photos page in a band.
    static let maxPhotos = 5
    // Quote-led report and brief in three lines.
    static let mastheadSansSize: CGFloat = 12
    static let figureSize: CGFloat = 104
    static let figureCompactSize: CGFloat = 64
    static let figureUnitSize: CGFloat = 30
    static let figureMinScale: CGFloat = 0.4
    static let quoteSize: CGFloat = 20
    static let quoteBarWidth: CGFloat = 2
    static let quoteBarGap: CGFloat = 14
    static let quoteHeadlineMax: CGFloat = 40
    static let standfirstSize: CGFloat = 14
    static let thumbSize: CGFloat = 76
    static let thumbRadius: CGFloat = 4
    static let briefPhotoShare: CGFloat = 0.46
    static let briefNumberSize: CGFloat = 26
    static let briefNumberWidth: CGFloat = 22
    static let briefLineSize: CGFloat = 19
    static let briefRowPadding: CGFloat = 12
}

/// Colours of the new looks the theme has no token for yet (candidates for `NativeKitTheme`).
private nonisolated enum EditorialPalette {
    /// The brief's dusk ground under and below its photo (#1b2633).
    static let dusk = Color(red: 27 / 255, green: 38 / 255, blue: 51 / 255)
}

// MARK: - Card

/// A news, story or discover card in one of the kit's editorial looks (`EditorialLook`).
struct FeedNewsCard: View {
    let item: FeedItem
    let context: FeedCardContext
    let insets: FeedChromeInsets
    let onDoubleTap: () -> Void
    let onRead: () -> Void
    /// The creator's name now lives in the page's byline (`FeedPostDeck`); kept for the page's call.
    let onCreator: () -> Void

    var body: some View {
        GeometryReader { proxy in
            lookView(parts(pageHeight: proxy.size.height))
        }
    }

    private func parts(pageHeight: CGFloat) -> EditorialParts {
        EditorialParts(item: item, context: context, insets: insets, pageHeight: pageHeight,
                       onDoubleTap: onDoubleTap, onRead: onRead)
    }

    @ViewBuilder
    private func lookView(_ parts: EditorialParts) -> some View {
        switch editorialLook(for: parts) {
        case .nightReport: NightReportLook(parts: parts)
        case .morningBrief: MorningBriefLook(parts: parts)
        case .reveal: RevealLook(parts: parts)
        case .magazineCover: MagazineCoverLook(parts: parts)
        case .fieldNote: FieldNoteLook(parts: parts)
        case .spread: MagazineSpreadLook(parts: parts)
        case .illustratedExcerpt: IllustratedExcerptLook(parts: parts)
        case .dialogueExcerpt: DialogueExcerptLook(parts: parts)
        case .quoteReport: QuoteReportLook(parts: parts)
        case .threeLineBrief: ThreeLineBriefLook(parts: parts)
        }
    }
}

/// The kit look an editorial post is drawn in.
private enum EditorialLook {
    case nightReport, morningBrief
    case reveal, magazineCover, fieldNote, spread
    case illustratedExcerpt, dialogueExcerpt
    case quoteReport, threeLineBrief
}

/// The look for a post, from its real data: its family, whether it has a photo, how many
/// loadable photos its article carries, and its stable cover variant.
private func editorialLook(for parts: EditorialParts) -> EditorialLook {
    let hasPhoto = parts.hasPhoto
    switch parts.family {
    case .story:
        return hasPhoto ? .illustratedExcerpt : .dialogueExcerpt
    case .discover:
        if parts.photos.count > 1 { return .spread }
        guard hasPhoto else { return .fieldNote }
        switch FeedCardCover.variant(for: parts.item.id) % 3 {
        case 0: return .reveal
        case 1: return .magazineCover
        default: return .fieldNote
        }
    default:
        return newsLook(for: parts)
    }
}

/// A news post's look: its photo-led or paper base look, joined by the quote-led report when its
/// own text quotes someone or gives a figure, and by the three-line brief when it has a photo and
/// three short opening sentences; one is chosen by a hash stable across launches.
private func newsLook(for parts: EditorialParts) -> EditorialLook {
    var looks: [EditorialLook] = [parts.hasPhoto ? .nightReport : .morningBrief]
    if parts.pullQuote != nil || parts.figure != nil {
        looks.append(.quoteReport)
    }
    if parts.hasPhoto && parts.briefLines.count >= EditorialText.briefLineCount {
        looks.append(.threeLineBrief)
    }
    return looks[FeedLooks.stableIndex(parts.item.id, count: looks.count, salt: "news")]
}

// MARK: - Parts

/// Everything a look reads from the post, worked out once.
private struct EditorialParts {
    let item: FeedItem
    let context: FeedCardContext
    let insets: FeedChromeInsets
    let pageHeight: CGFloat
    let onDoubleTap: () -> Void
    let onRead: () -> Void

    var article: NewsArticle? { item.article }
    var family: FeedCardFamily { FeedCardFamily.of(item) }
    var cover: FeedCardCover { FeedCardCover.of(item) }
    var sandwich: HeadlineSandwich {
        HeadlineSandwich.make(for: item, stage: context.stage, languageName: context.targetName)
    }

    /// The article's loadable photos, without repeats, at most `Layout.maxPhotos`.
    var photos: [ArticleImage] {
        guard let article else { return [] }
        var seen = Set<String>()
        return article.allImages.filter { $0.isLoadable && seen.insert($0.url).inserted }
            .prefix(Layout.maxPhotos).map { $0 }
    }

    /// True when the post has a photo to show (an article photo or the cover's image).
    var hasPhoto: Bool {
        if !photos.isEmpty { return true }
        if case .image = cover { return true }
        return false
    }

    /// What the post is: "News", "Story", "Discover".
    var kicker: String { FeedCardFamily.kicker(for: item) }

    /// "A2", or "≈ A2" for an estimate; nil when the card has no level.
    var levelLabel: String? {
        guard let level = item.level else { return nil }
        return item.levelIsEstimate ? "≈ \(level.rawValue)" : level.rawValue
    }

    /// What the post is and its level: "News · A2".
    var kickerParts: [String] { [kicker, levelLabel ?? ""] }

    /// The outlet's or source's name, the same one the byline shows.
    var outletName: String { FeedCreatorLine.of(item).name }

    /// The article's theme ("Science"), when the article was filed under one.
    var categoryLabel: String? {
        guard let category = article?.category, category != .all else { return nil }
        return category.label
    }

    /// The call to action.
    var readLabel: String {
        switch family {
        case .story: return "Read the story"
        case .discover: return "Explore the story"
        default: return sandwich.readLabel
        }
    }

    /// The article's opening line, once past the beginner stage (`HeadlineSandwich.showsSummary`).
    var summary: String? {
        guard sandwich.showsSummary, let text = article?.summary.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty, text != item.title else { return nil }
        return text
    }

    /// True when there is an article to open.
    var canRead: Bool { article != nil }

    /// The lead photo's credit when the photo carries none: a summary's ("Image: <outlet>"), else the article's.
    var fallbackCredit: String? { item.newsCredit?.imageCreditLine ?? article?.imageCredit }

    /// The bottom band left dark under a paper sheet: the deck strip and the glyphs above it.
    var darkBand: CGFloat { insets.bottom + Layout.glyphRoom }

    func share(_ fraction: CGFloat) -> CGFloat { max(0, pageHeight * fraction) }

    /// The story's own target-language text (summary, then body), past the beginner stage; nil otherwise.
    var readingText: String? {
        guard sandwich.showsSummary, let article else { return nil }
        let text = "\(article.summary)\n\(article.body)"
        return String(text.prefix(EditorialText.scanLimit))
    }

    /// A quotation the story's own text carries, nil when it quotes no one.
    var pullQuote: EditorialQuote? {
        guard let readingText else { return nil }
        return EditorialText.quote(in: readingText)
    }

    /// A figure with its unit from the headline or the shown summary ("15 heures"), nil when there is none.
    var figure: EditorialFigure? {
        if let found = EditorialText.figure(in: item.title) { return found }
        guard let summary else { return nil }
        return EditorialText.figure(in: summary)
    }

    /// Up to three short target-language sentences from the story's opening, past the beginner stage.
    var briefLines: [String] {
        guard sandwich.showsSummary, let article else { return [] }
        return EditorialText.briefLines(summary: article.summary, body: article.body, title: item.title)
    }
}

// MARK: - Night report (news, photo-led)

private struct NightReportLook: View {
    let parts: EditorialParts
    @State private var page = 0

    private static let scrim = LinearGradient(
        stops: [.init(color: .clear, location: 0.3),
                .init(color: Color.black.opacity(0.7), location: 0.62),
                .init(color: Color.black.opacity(0.94), location: 1)],
        startPoint: .top, endPoint: .bottom)

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Color.black
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilityHidden(true)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: parts.insets.top, overlayCounter: true)
                .overlay { Self.scrim.allowsHitTesting(false).accessibilityHidden(true) }
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilitySortPriority(-1)
            EditorialFit(alignment: .bottom) { content }
                .padding(.leading, KitMetrics.pageMargin)
                .padding(.trailing, Layout.railClearance)
                .padding(.top, parts.insets.top + Layout.creditRoom)
                .padding(.bottom, parts.insets.bottom)
        }
        .accessibilityElement(children: .contain)
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            FeedPostKicker(parts: parts.kickerParts)
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .night)
            if let summary = parts.summary {
                Text(summary)
                    .kitSans(Layout.summarySize)
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(2)
                    .shadow(color: .black.opacity(0.4), radius: 4, y: 1)
            }
            if parts.canRead {
                KitRule(color: .white.opacity(0.35))
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: .white,
                                  action: parts.onRead)
            }
        }
    }
}

// MARK: - Morning brief (news, paper)

private struct MorningBriefLook: View {
    let parts: EditorialParts

    var body: some View {
        EditorialSheetPage(paper: Theme.kitSand, topRadius: 0, parts: parts) {
            EditorialFit(alignment: .top) { content }
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.top, parts.insets.top)
                .padding(.bottom, Space.lg)
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            masthead
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .brief)
            if let summary = parts.summary {
                Text(summary)
                    .kitSans(Layout.briefSummarySize)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            EditorialCoverArt()
                .frame(maxWidth: .infinity)
                .frame(height: parts.share(Layout.briefArtShare))
                .clipped()
                .accessibilityHidden(true)
            if parts.canRead {
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: Theme.kitInk,
                                  action: parts.onRead)
            }
        }
    }

    private var masthead: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
            Text(parts.outletName)
                .kitDisplay(Layout.mastheadSize, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
            Spacer(minLength: Space.sm)
            FeedPostKicker(parts: parts.kickerParts, tone: .paper)
        }
        .padding(.bottom, Space.sm)
        .kitRuleBelow(Theme.kitInk)
    }
}

// MARK: - Tide-pool reveal (discovery, photo-led)

private struct RevealLook: View {
    let parts: EditorialParts
    @State private var page = 0

    private static let scrim = LinearGradient(
        stops: [.init(color: .clear, location: 0.35),
                .init(color: Theme.kitPine.opacity(0.85), location: 0.72),
                .init(color: Theme.kitPine.opacity(0.95), location: 1)],
        startPoint: .top, endPoint: .bottom)

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Theme.kitPine
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilityHidden(true)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: parts.insets.top, overlayCounter: true)
                .overlay { Self.scrim.allowsHitTesting(false).accessibilityHidden(true) }
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilitySortPriority(-1)
            EditorialFit(alignment: .bottom) { content }
                .padding(.leading, KitMetrics.pageMargin)
                .padding(.trailing, Layout.railClearance)
                .padding(.top, parts.insets.top + Layout.creditRoom)
                .padding(.bottom, parts.insets.bottom)
        }
        .accessibilityElement(children: .contain)
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            FeedPostKicker(parts: parts.kickerParts)
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .reveal)
            if let summary = parts.summary {
                Text(summary)
                    .kitSans(Layout.summarySize)
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(2)
                    .shadow(color: .black.opacity(0.4), radius: 4, y: 1)
            }
            if parts.canRead {
                EditorialRevealButton(label: parts.readLabel, action: parts.onRead)
            }
        }
    }
}

// MARK: - Magazine cover (discovery, photo-led)

private struct MagazineCoverLook: View {
    let parts: EditorialParts
    @State private var page = 0

    private static let topScrim = LinearGradient(
        stops: [.init(color: Color.black.opacity(0.55), location: 0),
                .init(color: .clear, location: 0.32)],
        startPoint: .top, endPoint: .bottom)
    private static let bottomScrim = LinearGradient(
        stops: [.init(color: .clear, location: 0.45),
                .init(color: Color.black.opacity(0.6), location: 0.7),
                .init(color: Color.black.opacity(0.88), location: 1)],
        startPoint: .top, endPoint: .bottom)

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.black
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilityHidden(true)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: parts.insets.top, overlayCounter: true)
                .overlay { scrims }
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilitySortPriority(-1)
            EditorialFit(alignment: .top) { content }
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.top, parts.insets.top + Layout.creditRoom)
                .padding(.bottom, parts.insets.bottom)
        }
        .accessibilityElement(children: .contain)
    }

    private var scrims: some View {
        ZStack {
            Self.topScrim
            Self.bottomScrim
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 0) {
            top
            Spacer(minLength: Space.lg)
            bottom
                .padding(.trailing, Layout.railClearance - KitMetrics.pageMargin)
        }
    }

    private var top: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            KitRule(color: .white.opacity(0.6))
            HStack(spacing: Space.sm) {
                Text(parts.kicker)
                Spacer(minLength: Space.sm)
                if let level = parts.levelLabel { Text(level) }
            }
            .kitSans(Layout.smallSize, weight: .semibold)
            .foregroundStyle(.white.opacity(0.85))
            .lineLimit(1)
            .accessibilityElement(children: .combine)
            Text(parts.outletName)
                .kitDisplay(Layout.coverMastheadSize, italic: true)
                .foregroundStyle(Theme.kitCream)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .shadow(color: .black.opacity(0.35), radius: 6, y: 2)
        }
    }

    private var bottom: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .cover)
            if let summary = parts.summary {
                Text(summary)
                    .kitSans(Layout.summarySize)
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(2)
                    .shadow(color: .black.opacity(0.4), radius: 4, y: 1)
            }
            if parts.canRead {
                KitRule(color: .white.opacity(0.35))
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: .white,
                                  action: parts.onRead)
            }
        }
    }
}

// MARK: - Field note (discovery, paper)

private struct FieldNoteLook: View {
    let parts: EditorialParts
    @State private var page = 0

    var body: some View {
        EditorialSheetPage(paper: Theme.kitSage, topRadius: 0, parts: parts) {
            EditorialFit(alignment: .top) { content }
                .padding(.top, parts.insets.top)
                .padding(.bottom, Space.lg)
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            VStack(alignment: .leading, spacing: Space.sm) {
                FeedPostKicker(parts: parts.kickerParts, tone: .paper)
                EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .fieldNote)
            }
            .padding(.horizontal, KitMetrics.pageMargin)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: Space.sm, overlayCounter: true)
                .frame(maxWidth: .infinity)
                .frame(height: parts.share(Layout.fieldBandShare))
                .clipped()
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
            notes
                .padding(.horizontal, KitMetrics.pageMargin)
        }
    }

    private var notes: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            VStack(alignment: .leading, spacing: Space.xs) {
                if let category = parts.categoryLabel {
                    Text(category)
                        .kitSans(Layout.smallSize)
                        .foregroundStyle(Theme.kitSoft)
                        .lineLimit(1)
                }
                KitRule()
            }
            if let summary = parts.summary {
                Text(summary)
                    .kitDisplay(Layout.fieldSummarySize)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if parts.canRead {
                EditorialReadLink(label: parts.readLabel, systemImage: "plus", color: Theme.kitTeal,
                                  action: parts.onRead)
            }
        }
    }
}

// MARK: - Magazine spread (discovery, several photos)

private struct MagazineSpreadLook: View {
    let parts: EditorialParts
    @State private var page = 0

    var body: some View {
        EditorialSheetPage(paper: Theme.kitSage, topRadius: 0, parts: parts) {
            EditorialFit(alignment: .top) { content }
                .padding(.top, parts.insets.top)
                .padding(.bottom, Space.lg)
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            VStack(alignment: .leading, spacing: Layout.blockGap) {
                masthead
                EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .spread)
            }
            .padding(.horizontal, KitMetrics.pageMargin)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: Space.sm, overlayCounter: false)
                .frame(maxWidth: .infinity)
                .frame(height: parts.share(Layout.spreadBandShare))
                .clipped()
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
            plate
                .padding(.horizontal, KitMetrics.pageMargin)
        }
    }

    private var masthead: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
            Text(parts.outletName)
                .kitDisplay(Layout.mastheadSize)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
            Spacer(minLength: Space.sm)
            FeedPostKicker(parts: parts.kickerParts, tone: .paper)
        }
        .padding(.bottom, Space.sm)
        .kitRuleBelow(Theme.kitSoft)
    }

    private var plate: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            EditorialPhotoCounter(page: page, count: parts.photos.count, onPicture: false)
            if let summary = parts.summary {
                Text(summary)
                    .kitDisplay(Layout.spreadSummarySize)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            KitRule()
            if parts.canRead {
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: Theme.kitInk,
                                  action: parts.onRead)
            }
        }
    }
}

// MARK: - Illustrated excerpt (story with a photo)

private struct IllustratedExcerptLook: View {
    let parts: EditorialParts
    @State private var page = 0

    private var photoHeight: CGFloat { parts.share(Layout.excerptPhotoShare) }

    var body: some View {
        ZStack(alignment: .top) {
            Theme.kitForest
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilityHidden(true)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: parts.insets.top, overlayCounter: true)
                .frame(maxWidth: .infinity)
                .frame(height: photoHeight + Layout.sheetRadius)
                .clipped()
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
            VStack(spacing: 0) {
                Color.clear
                    .frame(height: photoHeight)
                    .allowsHitTesting(false)
                EditorialSheet(paper: Theme.kitCream, topRadius: Layout.sheetRadius, onDoubleTap: parts.onDoubleTap) {
                    EditorialFit(alignment: .top) { content }
                        .padding(.horizontal, KitMetrics.pageMargin)
                        .padding(.top, Space.lg)
                        .padding(.bottom, Space.lg)
                }
                Color.clear
                    .frame(height: parts.darkBand)
                    .allowsHitTesting(false)
            }
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            EditorialPaperKickerRow(parts: parts)
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .excerpt)
            if let summary = parts.summary {
                Text(summary)
                    .kitDisplay(Layout.excerptOpeningSize)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            KitRule()
            if parts.canRead {
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: Theme.kitInk,
                                  action: parts.onRead)
            }
        }
    }
}

// MARK: - Dialogue excerpt (story without a photo)

private struct DialogueExcerptLook: View {
    let parts: EditorialParts

    var body: some View {
        EditorialSheetPage(paper: Theme.kitBlush, topRadius: 0, parts: parts) {
            EditorialFit(alignment: .top) { content }
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.top, parts.insets.top)
                .padding(.bottom, Space.lg)
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            EditorialPaperKickerRow(parts: parts)
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .dialogue)
            doubleRule
            if let summary = parts.summary {
                Text(summary)
                    .kitDisplay(Layout.dialogueOpeningSize)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            KitRule()
            if parts.canRead {
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: Theme.kitInk,
                                  action: parts.onRead)
            }
        }
    }

    private var doubleRule: some View {
        VStack(alignment: .leading, spacing: Layout.doubleRuleGap) {
            Rectangle().fill(Theme.kitAmber).frame(width: Layout.doubleRuleWidth, height: KitMetrics.rule)
            Rectangle().fill(Theme.kitAmber).frame(width: Layout.doubleRuleWidth, height: KitMetrics.rule)
        }
        .accessibilityHidden(true)
    }
}

// MARK: - Quote-led report (news, paper)

private struct QuoteReportLook: View {
    let parts: EditorialParts

    var body: some View {
        EditorialSheetPage(paper: Theme.kitSand, topRadius: 0, parts: parts) {
            EditorialSnugFit(alignment: .top, full: content(compact: false), compact: content(compact: true))
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.top, parts.insets.top)
                .padding(.bottom, Space.lg)
        }
    }

    /// The page; the compact one sets the figure smaller and leaves out the picture and standfirst.
    private func content(compact: Bool) -> some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            masthead
            if let figure = parts.figure {
                EditorialFigureBlock(figure: figure, compact: compact)
            }
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .quote)
            if let quote = parts.pullQuote {
                EditorialPullQuote(quote: quote)
            }
            if !compact {
                EditorialThumbRow(photo: parts.photos.first, standfirst: standfirst,
                                  fallbackCredit: parts.fallbackCredit)
            }
            if parts.canRead {
                KitRule()
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: Theme.kitInk,
                                  action: parts.onRead)
            }
        }
    }

    /// The summary beside the picture, unless it only repeats the pull quote.
    private var standfirst: String? {
        guard let summary = parts.summary else { return nil }
        if let quote = parts.pullQuote, summary.contains(quote.text) { return nil }
        return summary
    }

    private var masthead: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
            Text(parts.outletName)
                .textCase(.uppercase)
                .kitSans(Layout.mastheadSansSize, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
            Spacer(minLength: Space.sm)
            FeedPostKicker(parts: parts.kickerParts, tone: .paper)
        }
        .padding(.bottom, Space.sm)
        .kitRuleBelow(Theme.kitInk)
    }
}

/// The story's figure, very large, with its unit in italic after it ("15 heures").
private struct EditorialFigureBlock: View {
    let figure: EditorialFigure
    let compact: Bool

    var body: some View {
        HStack(alignment: .lastTextBaseline, spacing: Space.sm) {
            Text(figure.number)
                .kitDisplay(compact ? Layout.figureCompactSize : Layout.figureSize)
                .lineLimit(1)
                .minimumScaleFactor(Layout.figureMinScale)
            Text(figure.unit)
                .kitDisplay(Layout.figureUnitSize, italic: true)
                .lineLimit(1)
                .minimumScaleFactor(Layout.figureMinScale)
        }
        .foregroundStyle(Theme.kitAmberText)
        .accessibilityElement(children: .combine)
    }
}

/// A quotation from the story, in its own quotation marks, with a rule before it.
private struct EditorialPullQuote: View {
    let quote: EditorialQuote

    var body: some View {
        HStack(alignment: .top, spacing: Layout.quoteBarGap) {
            Rectangle()
                .fill(Theme.kitAmber)
                .frame(width: Layout.quoteBarWidth)
                .accessibilityHidden(true)
            Text(quote.display)
                .kitDisplay(Layout.quoteSize)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(4)
                .minimumScaleFactor(0.8)
                .fixedSize(horizontal: false, vertical: true)
        }
        .fixedSize(horizontal: false, vertical: true)
    }
}

/// The story's photo, small, with the standfirst beside it and the photo's credit under it.
private struct EditorialThumbRow: View {
    let photo: ArticleImage?
    let standfirst: String?
    let fallbackCredit: String?
    @State private var displayed = false

    private var credit: String? {
        let own = photo?.credit.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if !own.isEmpty { return own }
        guard let fallbackCredit, !fallbackCredit.isEmpty else { return nil }
        return fallbackCredit
    }

    var body: some View {
        if photo != nil || standfirst != nil {
            HStack(alignment: .top, spacing: Space.md) {
                if let photo {
                    thumb(photo)
                }
                VStack(alignment: .leading, spacing: Space.xs) {
                    if let standfirst {
                        Text(standfirst)
                            .kitSans(Layout.standfirstSize)
                            .foregroundStyle(Theme.kitInk)
                            .lineLimit(4)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    if displayed, let credit {
                        Text(credit)
                            .kitSans(Layout.creditSize)
                            .foregroundStyle(Theme.kitSoft)
                            .lineLimit(1)
                    }
                }
            }
        }
    }

    private func thumb(_ photo: ArticleImage) -> some View {
        Color.clear
            .frame(width: Layout.thumbSize, height: Layout.thumbSize)
            .overlay {
                ArticlePhoto(image: photo, onDisplay: { displayed = $0 != nil })
                    .accessibilityLabel(photo.alt ?? "Article photo")
            }
            .clipShape(RoundedRectangle(cornerRadius: Layout.thumbRadius, style: .continuous))
    }
}

// MARK: - Brief in three lines (news, photo-led)

private struct ThreeLineBriefLook: View {
    let parts: EditorialParts
    @State private var page = 0

    private static let scrim = LinearGradient(
        stops: [.init(color: Color.black.opacity(0.45), location: 0),
                .init(color: .clear, location: 0.34),
                .init(color: .clear, location: 0.55),
                .init(color: EditorialPalette.dusk, location: 1)],
        startPoint: .top, endPoint: .bottom)

    var body: some View {
        ZStack(alignment: .top) {
            EditorialPalette.dusk
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilityHidden(true)
            EditorialPhotoBand(parts: parts, page: $page, creditTop: parts.insets.top, overlayCounter: true)
                .frame(maxWidth: .infinity)
                .frame(height: parts.share(Layout.briefPhotoShare))
                .clipped()
                .overlay { Self.scrim.allowsHitTesting(false).accessibilityHidden(true) }
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilitySortPriority(-1)
            EditorialSnugFit(alignment: .bottom, full: content(compact: false), compact: content(compact: true))
                .padding(.leading, KitMetrics.pageMargin)
                .padding(.trailing, Layout.railClearance)
                .padding(.top, parts.insets.top + Layout.creditRoom)
                .padding(.bottom, parts.insets.bottom)
        }
        .accessibilityElement(children: .contain)
    }

    /// The brief; the compact one keeps each line to one row.
    private func content(compact: Bool) -> some View {
        VStack(alignment: .leading, spacing: Layout.blockGap) {
            FeedPostKicker(parts: parts.kickerParts)
            EditorialHeadline(sandwich: parts.sandwich, context: parts.context, style: .briefLines)
            lines(compact: compact)
            if parts.canRead {
                EditorialReadLink(label: parts.readLabel, systemImage: "arrow.right", color: .white,
                                  action: parts.onRead)
            }
        }
    }

    private func lines(compact: Bool) -> some View {
        let shown = Array(parts.briefLines.prefix(EditorialText.briefLineCount))
        return VStack(alignment: .leading, spacing: 0) {
            ForEach(Array(shown.enumerated()), id: \.offset) { index, line in
                KitRule(color: .white.opacity(0.22))
                EditorialBriefRow(number: index + 1, line: line, compact: compact)
            }
            KitRule(color: .white.opacity(0.22))
        }
    }
}

/// One numbered line of the brief: the number in serif, the story's sentence after it.
private struct EditorialBriefRow: View {
    let number: Int
    let line: String
    let compact: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Layout.quoteBarGap) {
            Text("\(number)")
                .kitDisplay(Layout.briefNumberSize)
                .foregroundStyle(Theme.kitPeach)
                .frame(minWidth: Layout.briefNumberWidth, alignment: .leading)
                .accessibilityHidden(true)
            Text(line)
                .kitSans(Layout.briefLineSize, weight: .semibold, tight: true)
                .foregroundStyle(.white)
                .lineLimit(compact ? 1 : 3)
                .minimumScaleFactor(0.8)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, Layout.briefRowPadding)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(number). \(line)")
    }
}

// MARK: - Shared pieces

/// "Story · A2" on the left, the author or source on the right, on paper.
private struct EditorialPaperKickerRow: View {
    let parts: EditorialParts

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
            FeedPostKicker(parts: parts.kickerParts, tone: .paper)
            Spacer(minLength: Space.sm)
            Text(parts.outletName)
                .kitSans(Layout.smallSize)
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(1)
        }
    }
}

/// A look's content at its natural size, or scrolling when large text makes it taller than the page.
private struct EditorialFit<Content: View>: View {
    var alignment: Alignment = .top
    @ViewBuilder let content: Content

    var body: some View {
        ViewThatFits(in: .vertical) {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
            ScrollView { content }
                .scrollIndicators(.hidden)
        }
    }
}

/// A look's content at its natural size or, when large text makes that taller than the page, a
/// compact version; never an inner scroll view, which would take the feed's paging swipe.
private struct EditorialSnugFit<Full: View, Compact: View>: View {
    let alignment: Alignment
    let full: Full
    let compact: Compact

    var body: some View {
        ViewThatFits(in: .vertical) {
            full
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
            compact
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
        }
    }
}

/// A paper sheet's shape: rounded at the bottom (it sits on the dark ground) and, optionally, at the top.
private func editorialSheetShape(topRadius: CGFloat) -> UnevenRoundedRectangle {
    UnevenRoundedRectangle(topLeadingRadius: topRadius, bottomLeadingRadius: Layout.sheetRadius,
                           bottomTrailingRadius: Layout.sheetRadius, topTrailingRadius: topRadius,
                           style: .continuous)
}

/// A sheet of paper; a double tap on it likes the post.
private struct EditorialSheet<Content: View>: View {
    let paper: Color
    let topRadius: CGFloat
    let onDoubleTap: () -> Void
    @ViewBuilder let content: Content

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background {
                editorialSheetShape(topRadius: topRadius)
                    .fill(paper)
                    .modifier(FeedTapTargets(onDoubleTap: onDoubleTap))
                    .accessibilityHidden(true)
            }
            .clipShape(editorialSheetShape(topRadius: topRadius))
    }
}

/// A paper page: the sheet from the top of the page to above the deck, on the dark ground that
/// keeps the white byline and action glyphs readable.
private struct EditorialSheetPage<Content: View>: View {
    let paper: Color
    let topRadius: CGFloat
    let parts: EditorialParts
    @ViewBuilder let content: Content

    var body: some View {
        ZStack(alignment: .top) {
            Theme.kitForest
                .modifier(FeedTapTargets(onDoubleTap: parts.onDoubleTap))
                .accessibilityHidden(true)
            VStack(spacing: 0) {
                EditorialSheet(paper: paper, topRadius: topRadius, onDoubleTap: parts.onDoubleTap) {
                    content
                }
                Color.clear
                    .frame(height: parts.darkBand)
                    .allowsHitTesting(false)
            }
        }
    }
}

/// The read link: the label and a glyph after it, a 44 pt target.
private struct EditorialReadLink: View {
    let label: String
    let systemImage: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.sm) {
                Text(label)
                Image(systemName: systemImage)
                    .accessibilityHidden(true)
            }
            .kitSans(Layout.readSize, weight: .semibold)
            .foregroundStyle(color)
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// The reveal look's lime capsule: "+ <read label>".
private struct EditorialRevealButton: View {
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.sm) {
                Image(systemName: "plus")
                    .accessibilityHidden(true)
                Text(label)
            }
            .kitSans(Layout.readSize, weight: .semibold)
            .foregroundStyle(Theme.kitForest)
            .padding(.horizontal, Layout.capsulePadding)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(Theme.kitLime, in: Capsule())
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Headline

/// How a look sets its headline.
private struct EditorialHeadlineStyle {
    var ink: Color
    var accent: Color
    var hint: Color
    var onPicture: Bool
    var sansPrimary = false
    var scale: CGFloat = Layout.headlineScale
    var maxSize: CGFloat = Layout.headlineMax

    /// The serif's size for a line: the feed's length-based size, scaled up, within bounds.
    func size(for text: String) -> CGFloat {
        let base = CGFloat(FeedCardHeadline.size(for: text)) * scale
        return min(max(base, Layout.headlineMin), maxSize)
    }

    static let night = EditorialHeadlineStyle(ink: .white, accent: Theme.kitApricot,
                                              hint: .white.opacity(0.7), onPicture: true)
    static let reveal = EditorialHeadlineStyle(ink: .white, accent: Theme.kitLime,
                                               hint: .white.opacity(0.7), onPicture: true)
    static let cover = EditorialHeadlineStyle(ink: .white, accent: Theme.kitCream, hint: .white.opacity(0.7),
                                              onPicture: true, sansPrimary: true,
                                              scale: Layout.coverHeadlineScale, maxSize: Layout.coverHeadlineMax)
    static let brief = EditorialHeadlineStyle(ink: Theme.kitInk, accent: Theme.kitAmberText,
                                              hint: Theme.kitSoft, onPicture: false)
    static let fieldNote = EditorialHeadlineStyle(ink: Theme.kitTeal, accent: Theme.kitTeal,
                                                  hint: Theme.kitSoft, onPicture: false)
    static let spread = EditorialHeadlineStyle(ink: Theme.kitTeal, accent: Theme.kitTeal,
                                               hint: Theme.kitSoft, onPicture: false)
    static let excerpt = EditorialHeadlineStyle(ink: Theme.kitTeal, accent: Theme.kitAmberText,
                                                hint: Theme.kitSoft, onPicture: false)
    static let dialogue = EditorialHeadlineStyle(ink: Theme.kitPlum, accent: Theme.kitClay, hint: Theme.kitSoft,
                                                 onPicture: false, scale: Layout.dialogueHeadlineScale,
                                                 maxSize: Layout.dialogueHeadlineMax)
    static let quote = EditorialHeadlineStyle(ink: Theme.kitInk, accent: Theme.kitAmberText, hint: Theme.kitSoft,
                                              onPicture: false, maxSize: Layout.quoteHeadlineMax)
    static let briefLines = EditorialHeadlineStyle(ink: Theme.kitCream, accent: Theme.kitPeach,
                                                   hint: .white.opacity(0.7), onPicture: true)
}

/// The headline sandwich in the kit's serif display: `primary` big, `secondary` as the italic
/// accent line, and the press-and-hold reveal of the native headline (as `FeedHeadlineSandwichView`).
private struct EditorialHeadline: View {
    let sandwich: HeadlineSandwich
    let context: FeedCardContext
    let style: EditorialHeadlineStyle

    /// True while the learner presses the headline (or asked for it with VoiceOver).
    @State private var holding = false
    @State private var revealedByAction = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var showsNative: Bool { sandwich.hasHoldReveal && (holding || revealedByAction) }
    private var primaryText: String { showsNative ? (sandwich.revealOnHold ?? sandwich.primary) : sandwich.primary }
    private var shadowColor: Color { style.onPicture ? .black.opacity(0.45) : .clear }

    var body: some View {
        VStack(alignment: .leading, spacing: Layout.headlineGap) {
            headline
            if let secondary = sandwich.secondary {
                accentLine(secondary)
            }
            if sandwich.hasHoldReveal {
                Label("Press and hold for \(context.nativeName)", systemImage: "hand.tap.fill")
                    .kitSans(Layout.hintSize, weight: .semibold)
                    .foregroundStyle(style.hint)
                    .padding(.top, Space.xs)
                    .accessibilityHidden(true)
            }
        }
    }

    private var headline: some View {
        primaryFace
            .foregroundStyle(style.ink)
            .lineLimit(Tuning.feedCardHeadlineMaxLines)
            .minimumScaleFactor(0.7)
            .fixedSize(horizontal: false, vertical: true)
            .shadow(color: shadowColor, radius: 8, y: 2)
            .contentTransition(.opacity)
            .animation(Theme.motion(.easeOut(duration: 0.15), reduceMotion: reduceMotion), value: showsNative)
            .onLongPressGesture(minimumDuration: Tuning.feedHeadlineRevealPressSeconds, maximumDistance: 24,
                                perform: {}, onPressingChanged: pressing)
            .accessibilityAddTraits(.isHeader)
            .accessibilityHint(sandwich.hasHoldReveal ? HeadlineSandwich.revealHint(nativeLanguageName: context.nativeName) : "")
            .accessibilityAction(named: Text(revealActionName)) { revealedByAction.toggle() }
    }

    @ViewBuilder
    private var primaryFace: some View {
        if style.sansPrimary {
            Text(primaryText)
                .kitSans(style.size(for: primaryText), weight: .semibold, tight: true)
        } else {
            Text(primaryText)
                .kitDisplay(style.size(for: primaryText))
        }
    }

    private func accentLine(_ text: String) -> some View {
        Text(text)
            .kitDisplay(style.size(for: text), italic: true)
            .foregroundStyle(style.accent)
            .lineLimit(3)
            .minimumScaleFactor(0.7)
            .fixedSize(horizontal: false, vertical: true)
            .shadow(color: shadowColor, radius: 8, y: 2)
    }

    private var revealActionName: String {
        sandwich.hasHoldReveal ? HeadlineSandwich.revealHint(nativeLanguageName: context.nativeName) : "Headline"
    }

    private func pressing(_ isPressing: Bool) {
        guard sandwich.hasHoldReveal else { return }
        if isPressing && !holding { Haptics.select() }
        holding = isPressing
    }
}

// MARK: - Photos

/// A look's picture: the article's photos paging sideways (two or more), its one photo, or the
/// cover (the card's image, else the bundled editorial artwork). Each photo's credit shows while
/// it is displayed.
private struct EditorialPhotoBand: View {
    let parts: EditorialParts
    @Binding var page: Int
    /// Distance of the credit (and the counter) from the top of the band.
    let creditTop: CGFloat
    /// Draws "1 / N" over the picture when the photos page.
    let overlayCounter: Bool

    @State private var displayedCoverURL: String?

    var body: some View {
        let photos = parts.photos
        if photos.count > 1 {
            paging(photos)
        } else if let photo = photos.first {
            FeedEditorialPhoto(photo: photo, fallbackCredit: parts.fallbackCredit, creditTop: creditTop)
        } else {
            coverOnly
        }
    }

    private func paging(_ photos: [ArticleImage]) -> some View {
        TabView(selection: $page) {
            ForEach(Array(photos.enumerated()), id: \.element.id) { index, photo in
                FeedEditorialPhoto(photo: photo, fallbackCredit: nil, creditTop: creditTop)
                    .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .accessibilityLabel("Article photos")
        .overlay(alignment: .topLeading) {
            if overlayCounter {
                EditorialPhotoCounter(page: page, count: photos.count, onPicture: true)
                    .padding(.top, creditTop)
                    .padding(.leading, KitMetrics.pageMargin)
            }
        }
    }

    @ViewBuilder
    private var coverOnly: some View {
        switch parts.cover {
        case .image(let url):
            Color.clear
                .overlay { FeedArticleCover(cover: parts.cover, displayedPhotoURL: $displayedCoverURL) }
                .clipped()
                .overlay(alignment: .topTrailing) {
                    if displayedCoverURL == url, let credit = parts.fallbackCredit, !credit.isEmpty {
                        EditorialPhotoCredit(text: credit)
                            .padding(.top, creditTop)
                    }
                }
                .accessibilityHidden(true)
        case .typographic:
            Color.clear
                .overlay { EditorialCoverArt() }
                .clipped()
                .accessibilityHidden(true)
        }
    }
}

/// "1 / 3" under or over a paging band.
private struct EditorialPhotoCounter: View {
    let page: Int
    let count: Int
    let onPicture: Bool

    /// The 1-based number of the photo shown.
    private var shown: Int { min(page, count - 1) + 1 }

    var body: some View {
        if count > 1 {
            Text("\(shown) / \(count)")
                .kitSans(Layout.smallSize, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(onPicture ? Color.white.opacity(0.9) : Theme.kitSoft)
                .shadow(color: onPicture ? .black.opacity(0.6) : .clear, radius: 3, y: 1)
                .accessibilityLabel("Photo \(shown) of \(count)")
        }
    }
}

/// A photo credit over a picture: small plain text with a shadow.
private struct EditorialPhotoCredit: View {
    let text: String

    var body: some View {
        Text(text)
            .kitSans(Layout.creditSize, weight: .medium)
            .foregroundStyle(.white.opacity(0.9))
            .shadow(color: .black.opacity(0.7), radius: 3, y: 1)
            .lineLimit(1)
            .padding(.horizontal, KitMetrics.pageMargin)
    }
}

/// One article photo filling its frame, with its credit (top trailing) while it is displayed.
private struct FeedEditorialPhoto: View {
    let photo: ArticleImage
    /// Shown when the photo carries no credit of its own (the lead photo of a summary).
    let fallbackCredit: String?
    let creditTop: CGFloat
    @State private var displayed = false

    private var credit: String? {
        let own = photo.credit.trimmingCharacters(in: .whitespacesAndNewlines)
        if !own.isEmpty { return own }
        guard let fallbackCredit, !fallbackCredit.isEmpty else { return nil }
        return fallbackCredit
    }

    var body: some View {
        Color.clear.overlay {
            ArticlePhoto(image: photo, onDisplay: { displayed = $0 != nil })
                .accessibilityLabel(photo.alt ?? "Article photo")
        }
        .clipped()
        .overlay(alignment: .topTrailing) {
            if displayed, let credit {
                EditorialPhotoCredit(text: credit)
                    .padding(.top, creditTop)
            }
        }
    }
}

// MARK: - Text the new looks lift from the story

/// A quotation found in the story's own text, with the marks it was printed in.
private nonisolated struct EditorialQuote: Hashable, Sendable {
    let text: String
    let open: String
    let close: String

    /// « text » (or “text”), as the story printed it.
    var display: String {
        open == "«" ? "\(open)\u{00A0}\(text)\u{00A0}\(close)" : "\(open)\(text)\(close)"
    }
}

/// A number from the story with the unit word right after it ("15" "heures").
private nonisolated struct EditorialFigure: Hashable, Sendable {
    let number: String
    let unit: String
}

/// Pure readers of a story's text: a quotation, a figure, short sentences. They only extract;
/// nothing is composed or translated.
private nonisolated enum EditorialText {
    /// How many lines the brief shows (and needs).
    static let briefLineCount = 3
    /// The longest sentence the brief takes, in characters.
    static let briefLineMax = 110
    /// The fewest words a brief line or a quotation has (drops "M." and quoted single terms).
    static let minWords = 3
    static let quoteMinWords = 4
    static let quoteMax = 160
    /// How much of the story is read for a quotation or sentences.
    static let scanLimit = 2_000

    private static let quoteMarks: [(open: String, close: String)] = [("«", "»"), ("“", "”")]
    private static let sentenceEnds: Set<Character> = [".", "!", "?", "…"]
    private static let closers: Set<Character> = ["»", "”", "\"", "’", ")"]
    private static let edge = CharacterSet(charactersIn: ".,;:!?…«»“”\"'’()[]")
    /// Unit words (lower-cased) a figure may carry, across the app's languages.
    private static let units: Set<String> = [
        "%", "€", "$", "£", "km", "kg",
        "heures", "heure", "minutes", "secondes", "jours", "semaines", "mois", "ans", "années", "siècles",
        "euros", "dollars", "millions", "million", "milliards", "milliard", "kilomètres", "mètres",
        "kilos", "tonnes", "degrés", "habitants",
        "hours", "days", "weeks", "months", "years", "pounds", "billion", "billions",
        "kilometres", "kilometers", "miles", "metres", "meters", "tons", "degrees", "percent",
        "horas", "minutos", "días", "semanas", "meses", "años", "millones", "dólares",
        "kilómetros", "metros", "grados", "toneladas",
        "stunden", "minuten", "tage", "wochen", "monate", "jahre", "millionen", "milliarden", "euro",
        "dollar", "kilometer", "meter", "grad", "tonnen", "prozent",
        "ore", "giorni", "anni", "milioni", "miliardi", "dias", "anos", "milhões", "bilhões"
    ]
    private static let attachedUnits = ["%", "€", "km", "kg"]

    /// The first quotation of at least `quoteMinWords` words in « » or “ ”, nil when there is none.
    static func quote(in text: String) -> EditorialQuote? {
        for marks in quoteMarks {
            if let found = quote(in: text, open: marks.open, close: marks.close) { return found }
        }
        return nil
    }

    private static func quote(in text: String, open: String, close: String) -> EditorialQuote? {
        var rest = text[...]
        while let start = rest.range(of: open) {
            let after = rest[start.upperBound...]
            guard let end = after.range(of: close) else { return nil }
            let inner = after[..<end.lowerBound].trimmingCharacters(in: .whitespacesAndNewlines)
            if wordCount(inner) >= quoteMinWords && inner.count <= quoteMax {
                return EditorialQuote(text: inner, open: open, close: close)
            }
            rest = after[end.upperBound...]
        }
        return nil
    }

    /// The first number followed by a unit word ("15 heures", "3 millions", "50 €", "30%"), nil otherwise.
    static func figure(in text: String) -> EditorialFigure? {
        let tokens = text.split(whereSeparator: { $0.isWhitespace }).map(String.init)
        for index in tokens.indices {
            let token = tokens[index].trimmingCharacters(in: edge)
            if let attached = attachedFigure(token) { return attached }
            guard isNumber(token), tokens[index].hasSuffix(token), index + 1 < tokens.count else { continue }
            let unit = tokens[index + 1].trimmingCharacters(in: edge)
            guard units.contains(unit.lowercased()) else { continue }
            return EditorialFigure(number: groupedNumber(tokens, endingAt: index), unit: unit)
        }
        return nil
    }

    /// "30%" or "50€": a number with its unit glued on.
    private static func attachedFigure(_ token: String) -> EditorialFigure? {
        for unit in attachedUnits where token.count > unit.count && token.lowercased().hasSuffix(unit) {
            let number = String(token.dropLast(unit.count))
            if isNumber(number) { return EditorialFigure(number: number, unit: String(token.suffix(unit.count))) }
        }
        return nil
    }

    /// Digits, with at most a decimal comma or point inside: "15", "2,5", "3.4".
    private static func isNumber(_ token: String) -> Bool {
        guard let first = token.first, let last = token.last, first.isASCII, first.isNumber,
              last.isASCII, last.isNumber, token.count <= 7 else { return false }
        return token.allSatisfy { ($0.isASCII && $0.isNumber) || $0 == "," || $0 == "." }
    }

    /// The number at `index` with the thousands groups printed before it ("1 500"), so a figure is never cut.
    private static func groupedNumber(_ tokens: [String], endingAt index: Int) -> String {
        var number = tokens[index]
        var back = index - 1
        while back >= 0, isGroupHead(tokens[back]), isThousandsGroup(number) {
            number = "\(tokens[back])\u{00A0}\(number)"
            back -= 1
        }
        return number
    }

    private static func isGroupHead(_ token: String) -> Bool {
        (1...3).contains(token.count) && token.allSatisfy { $0.isASCII && $0.isNumber }
    }

    /// True when the number's first group is exactly three digits.
    private static func isThousandsGroup(_ number: String) -> Bool {
        let head = number.prefix(while: { $0.isASCII && $0.isNumber })
        return head.count == 3
    }

    /// The story's short opening sentences: summary first, then body, without repeats or the
    /// headline, each at most `briefLineMax` characters; at most `briefLineCount`.
    static func briefLines(summary: String, body: String, title: String) -> [String] {
        let text = String("\(summary)\n\(body)".prefix(scanLimit))
        let headline = title.trimmingCharacters(in: .whitespacesAndNewlines)
        var seen = Set<String>()
        var lines: [String] = []
        for sentence in sentences(in: text) where lines.count < briefLineCount {
            guard isBriefLine(sentence), sentence != headline, seen.insert(sentence).inserted else { continue }
            lines.append(sentence)
        }
        return lines
    }

    private static func isBriefLine(_ sentence: String) -> Bool {
        guard sentence.count <= briefLineMax, wordCount(sentence) >= minWords else { return false }
        // A sentence the text was cut in ("… ferroviai…") is not a line to print.
        return !sentence.hasSuffix("…") && !sentence.hasSuffix("...")
    }

    /// The text split at sentence ends (. ! ? … followed by a space or the end, closing quotes
    /// kept with their sentence) and at line breaks; trimmed, empty pieces dropped.
    static func sentences(in text: String) -> [String] {
        let chars = Array(text)
        var out: [String] = []
        var current = ""
        var index = 0
        while index < chars.count {
            let char = chars[index]
            index += 1
            if char.isNewline {
                appendTrimmed(current, to: &out)
                current = ""
                continue
            }
            current.append(char)
            guard sentenceEnds.contains(char) else { continue }
            index = takeClosers(chars, from: index, into: &current)
            if index >= chars.count || chars[index].isWhitespace {
                appendTrimmed(current, to: &out)
                current = ""
            }
        }
        appendTrimmed(current, to: &out)
        return out
    }

    /// Moves closing quotes (and the spaces French sets before them) after a sentence end into it.
    private static func takeClosers(_ chars: [Character], from start: Int, into current: inout String) -> Int {
        var probe = start
        while probe < chars.count, chars[probe].isWhitespace, !chars[probe].isNewline { probe += 1 }
        guard probe < chars.count, closers.contains(chars[probe]) else { return start }
        var index = start
        while index <= probe {
            current.append(chars[index])
            index += 1
        }
        return index
    }

    private static func appendTrimmed(_ piece: String, to out: inout [String]) {
        let trimmed = piece.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmed.isEmpty { out.append(trimmed) }
    }

    private static func wordCount(_ text: String) -> Int {
        text.split(whereSeparator: { $0.isWhitespace }).count
    }
}
