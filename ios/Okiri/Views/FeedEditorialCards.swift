//
//  FeedEditorialCards.swift
//  Okiri
//
//  The feed's editorial posts: news, discovery and stories (a `FeedItem` of kind `.news`, told apart
//  by its article kind), drawn as the native kit's news, discovery, magazine and book families
//  (design/native-kit/references/formats/news-discovery.jpg, references/interaction/reading.jpg,
//  references/interaction/main-and-kids.jpg and references/motion/swipe.html):
//   • news with a photo: "Night report"; news without one: "Morning brief";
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
        }
    }
}

/// The kit look an editorial post is drawn in.
private enum EditorialLook {
    case nightReport, morningBrief
    case reveal, magazineCover, fieldNote, spread
    case illustratedExcerpt, dialogueExcerpt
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
        return hasPhoto ? .nightReport : .morningBrief
    }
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
