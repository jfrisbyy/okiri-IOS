//
//  ContentScreens.swift
//  Okiri
//
//  Editorial reading surfaces, set like a magazine (December 2026 overhaul): a
//  full-bleed lead photo (or, with none, a text-first outlet masthead), a serif
//  headline and standfirst, a byline with the outlet, date, reading time and level,
//  then the body with a drop cap, inline photos where the original placed them, a
//  pull quote and section breaks for long pieces, and a magazine footer of sources
//  and credits. Every word stays tappable to translate, and press-and-hold builds a
//  phrase; read-aloud, the level switch, save, share and follow sit around the text.
//  Shared by curated library pieces and news summaries, discover pieces and stories.
//  The page pieces live in ArticleMagazineViews.swift; the page plan in ArticleLayout.
//  It wears the native kit (Theme/NativeKitTheme.swift): warm paper, ink, the editorial
//  serif, hairlines, a teal action and amber kickers, like the feed's editorial posts.
//

import Foundation
import SwiftUI
import UIKit
import Translation

// MARK: - Library reader

struct ReaderView: View {
    let piece: ReadingPiece
    var contextualSource: ContextualCaptureSource? = nil
    var contextualGloss: ((ContextualCaptureSelection) -> ReviewedCaptureGloss?)? = nil
    var body: some View {
        WordReader(
            title: piece.title,
            level: piece.level,
            tint: piece.tint,
            text: piece.body,
            sourceTab: "read",
            meta: ArticleMeta(
                kicker: piece.category.label,
                standfirst: piece.subtitle,
                masthead: ReaderCopy.libraryMasthead,
                creditLabel: piece.isGradedReader ? ReaderCopy.gradedReaderCredit : ReaderCopy.libraryCredit,
                // Codex integration (C8): a graded reader prints its source credit and links the source edition.
                creditLine: piece.sourceCredit,
                regionLabel: piece.region.label,
                regionEmoji: piece.region.flag,
                sourceUrl: piece.sourceURL,
                sourceName: piece.sourceName,
                readingMinutes: piece.minutes
            ),
            contextualSource: contextualSource,
            contextualGloss: contextualGloss,
            itemID: piece.id
        )
    }
}

/// English UI copy of the reader.
enum ReaderCopy {
    static let libraryMasthead = "Okiri Library"
    static let libraryCredit = "Curated reading"
    static let gradedReaderCredit = "Okiri retelling"
}

// MARK: - News article reader

/// A news summary, discover piece or story. Opened from the feed it carries the card
/// (`feedModel`): save, share, follow the outlet, and the level switch (the story's
/// shared level version at another level). It also brings the original's inline photos
/// and sources when the card carried only the lead (`Tuning.articleFetchMediaOnOpen`).
struct ArticleReaderView: View {
    let article: NewsArticle
    /// The feed the article was opened from; nil from Read (no card to save or follow).
    var feedModel: FeedModel? = nil
    var sourceItem: FeedItem? = nil
    var contextualSource: ContextualCaptureSource? = nil
    var contextualGloss: ((ContextualCaptureSelection) -> ReviewedCaptureGloss?)? = nil
    var startsPrepared = false

    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var rewrites = NewsRewriteClient()
    /// The level version shown in place of the opened article (nil: the opened one).
    @State private var version: NewsArticle? = nil
    /// A version fetched for its photos and sources (the text shown stays the opened one's).
    @State private var media: NewsArticle? = nil
    @State private var pendingLevel: CEFRLevel? = nil
    @State private var failedLevel: CEFRLevel? = nil
    @State private var readingSince = Date()

    private var current: NewsArticle {
        let shown = version ?? article
        guard let media, !shown.hasInlineImages else { return shown }
        return shown.withMedia(from: media)
    }

    private var feedContext: ArticleFeedContext? {
        guard let feedModel, let item = feedModel.item(id: article.id) else { return nil }
        return ArticleFeedContext(model: feedModel, item: item)
    }

    private var levelSwitch: ArticleLevelSwitch? {
        guard let context = feedContext,
              NewsRewrites.levelRequest(for: context.item, language: context.model.language,
                                        nativeLanguageCode: store.currentLanguagePair.native.code,
                                        level: current.level) != nil else { return nil }
        return ArticleLevelSwitch(current: current.level, pending: pendingLevel, failed: failedLevel,
                                  onSelect: { selectLevel($0) })
    }

    var body: some View {
        if startsPrepared, version == nil, feedModel?.preparedArticleIsCurrent(article) != true {
            ContentUnavailableView("Article unavailable", systemImage: "doc.text")
                .foregroundStyle(Theme.kitInk)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Theme.kitPaper.ignoresSafeArea())
                .environment(\.colorScheme, .light)
                .toolbarBackground(Theme.kitPaper, for: .navigationBar)
                .toolbarColorScheme(.light, for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close") { dismiss() }
                            .tint(Theme.kitTeal)
                    }
                }
        } else {
            reader
        }
    }

    private var reader: some View {
        WordReader(
            title: current.title,
            level: current.level,
            levelLabel: current.levelLabel,
            tint: current.category.map { Color(hex: $0.hex) } ?? Theme.kitTeal,
            text: current.body,
            sourceTab: "read",
            meta: ArticleMeta(article: current),
            feed: feedContext,
            levelSwitch: levelSwitch,
            contextualSource: contextualSource,
            contextualGloss: contextualGloss,
            itemID: current.id, scriptLocator: current.reviewedScriptLocator
        )
        .task { await loadMedia() }
        .onAppear { readingSince = Date() }
        .onChange(of: current.body) { readingSince = Date() }
        .onDisappear {
            if startsPrepared, version == nil { feedModel?.notePreparedArticleRead(current, since: readingSince) }
        }
    }

    /// A card carries only its lead photo: ask for the story's level version once, for the
    /// photos inside the text and the sources. Silent on any failure.
    private func loadMedia() async {
        guard !startsPrepared, Tuning.articleFetchMediaOnOpen, media == nil, !article.hasInlineImages,
              let feedModel, let item = sourceItem ?? feedModel.item(id: article.id) else { return }
        media = await rewrites.levelArticle(for: item, level: article.level, store: store,
                                            language: feedModel.language)
    }

    /// The level switch: the opened article for its own level, else the story's shared
    /// level version, fetched. The narration stops (its text is about to change).
    private func selectLevel(_ level: CEFRLevel) {
        guard level != current.level, pendingLevel == nil, let context = feedContext else { return }
        Haptics.tap()
        NaturalVoice.shared.stop()
        failedLevel = nil
        if level == article.level {
            version = nil
            return
        }
        pendingLevel = level
        Task {
            let fetched = await rewrites.levelArticle(for: context.item, level: level, store: store,
                                                      language: context.model.language)
            pendingLevel = nil
            guard !Task.isCancelled, context.model.isCurrentActivation else { return }
            if let fetched {
                version = fetched
                if media == nil, fetched.hasInlineImages { media = fetched }
            } else {
                failedLevel = level
            }
        }
    }
}

// MARK: - Content block model

private enum BlockKind { case heading, paragraph, bullet, numbered }

private struct Token: Identifiable, Hashable {
    let id: Int
    let text: String
    /// True when this word starts a sentence, so its capital is punctuation
    /// rather than a name and the headword rule may un-capitalise it (read-5-1).
    let opensSentence: Bool
}

private struct ContentBlock: Identifiable {
    let id: Int
    let kind: BlockKind
    let number: Int?
    let tokens: [Token]
    /// The paragraph (`ArticleLayout.paragraphs(from:)`) the block belongs to: what
    /// `afterParagraph` counts and the page plan places photos after.
    let paragraph: Int
}

/// What the gloss popover should look up.
private struct GlossTarget: Identifiable {
    let id = UUID()
    let term: String
    let context: String
    var selection: ContextualCaptureSelection? = nil
    var captureAccess: LibraryAccess? = nil
}

/// Drawing values for the reader's notes and the word sheet (design tokens; the
/// page's own type and spacing are in Theme/Magazine.swift).
private enum ReaderLayout {
    /// A kit note on paper (sand or mint) and its inner padding.
    static let noteRadius: CGFloat = 14
    static let notePadding: CGFloat = 14
    /// The word sheet's note field and its square listen controls.
    static let fieldRadius: CGFloat = 14
    static let sheetSquare: CGFloat = 44
    static let sheetSquareRadius: CGFloat = 12
    /// A saved word's wash and honey underline in the body.
    static let savedWashOpacity: Double = 0.6
    static let savedUnderline: CGFloat = 1.5
    /// The headword on the word sheet (serif): a short word, and a long phrase.
    static let headword: CGFloat = 34
    static let headwordLong: CGFloat = 24
}

/// The kit's quiet notes on paper: sand for a notice or a failure, mint for good news.
private extension View {
    func readerSandNote() -> some View {
        self.padding(ReaderLayout.notePadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitSand, in: RoundedRectangle(cornerRadius: ReaderLayout.noteRadius, style: .continuous))
    }

    func readerMintNote() -> some View {
        self.padding(ReaderLayout.notePadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitMint, in: RoundedRectangle(cornerRadius: ReaderLayout.noteRadius, style: .continuous))
    }
}

// MARK: - Word-tappable reader core

/// A normal swipe exceeds the movement tolerance before the hold begins, leaving
/// scrolling to the reader. A stationary press can then drag across nearby words.
struct ReaderPhrasePress: UIGestureRecognizerRepresentable {
    var cancelsTouchesInView = false
    /// False leaves the recogniser installed but inert, so only the subviews' own gestures run
    /// (what `GestureMask.subviews` does for a SwiftUI gesture; a representable takes no mask).
    var isEnabled = true
    let action: (UIGestureRecognizer.State, CGPoint) -> Void

    func makeUIGestureRecognizer(context: Context) -> UILongPressGestureRecognizer {
        let press = UILongPressGestureRecognizer()
        press.minimumPressDuration = Tuning.readerPhraseHoldSeconds
        press.allowableMovement = 8
        press.cancelsTouchesInView = cancelsTouchesInView
        press.isEnabled = isEnabled
        return press
    }

    func updateUIGestureRecognizer(_ recognizer: UILongPressGestureRecognizer, context: Context) {
        recognizer.isEnabled = isEnabled
    }

    func handleUIGestureRecognizerAction(_ recognizer: UILongPressGestureRecognizer, context: Context) {
        action(recognizer.state, context.converter.localLocation)
    }
}

struct WordReader: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// Body text is sized per block, so the reader needs a `Font` value rather
    /// than the `.scaledFont` modifier (one environment read for every word).
    @Environment(\.sizeCategory) private var sizeCategory
    /// At accessibility text sizes the drop cap gives way to plain text.
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    /// 1 at the default text size; round chrome grows with it so scaled text keeps
    /// its designed proportions.
    @ScaledMetric private var typeScale: CGFloat = 1

    let title: String
    /// The level captures from this text are filed under (E7).
    let level: CEFRLevel
    /// What the level chip says — "≈ B1" when the level is an estimate.
    var levelLabel: String? = nil
    let tint: Color
    let text: String
    let sourceTab: String
    /// Everything the page prints around the words: kicker, standfirst, masthead,
    /// photos, sources, the original's link.
    var meta = ArticleMeta()
    /// The feed card the article came from (save, share telemetry, follow).
    var feed: ArticleFeedContext? = nil
    /// Read the story at another level, when it offers that.
    var levelSwitch: ArticleLevelSwitch? = nil
    var contextualSource: ContextualCaptureSource? = nil
    var contextualGloss: ((ContextualCaptureSelection) -> ReviewedCaptureGloss?)? = nil
    var itemID: String? = nil
    var scriptLocator: ReviewedScriptMediaLocator? = nil

    // Selection state
    private struct ReviewedReaderLoad: Hashable {
        let itemID: String?
        let original: [UInt8]
        let locator: ReviewedScriptMediaLocator?
        let access: LibraryAccess
    }

    @State private var target: GlossTarget? = nil
    @State private var reviewedSelectionTask: Task<Void, Never>? = nil
    @State private var savedTerms: Set<String> = []
    @State private var accessibleAnchor: Int? = nil
    @State private var selectionMode = false
    @State private var anchorId: Int? = nil
    @State private var focusId: Int? = nil
    /// The token-id range the current selection may cover: the sentence it
    /// started in (token ids run through the whole article, so without this a
    /// drag could sweep paragraphs into one "word").
    @State private var anchorSpan: ClosedRange<Int>? = nil
    @State private var tokenGeometry = ReaderTokenGeometry()
    @State private var loadedHeroURL: String?
    /// The photo open full screen.
    @State private var zoomed: ArticleImage? = nil

    private var blocks: [ContentBlock] { Self.parse(text) }

    private var scriptRoute: ReviewedScriptRoute? { itemID.map { .reader(itemID: $0) } }

    private var scriptSurface: ReviewedScriptSurface? {
        guard let scriptRoute, let current = store.reviewedScriptSurface(for: scriptRoute),
              current.locator == scriptLocator else { return nil }
        return current
    }

    private var allowsLegacyLookup: Bool {
        store.currentTargetLanguage.code == "fr" && contextualSource == nil && scriptLocator == nil &&
            scriptRoute.map { !store.managesReviewedScriptRoute($0) } != false
    }

    private var selectableReading: ContextualCaptureSource? {
        let reviewed = store.reviewedScriptPackVersion.flatMap {
            scriptSurface?.selectionSource(activeTarget: store.currentTargetLanguage.code, activePack: $0)
        }
        guard let source = reviewed ?? contextualSource, source.scope == .personal,
              let itemID, source.itemID.utf8.elementsEqual(itemID.utf8),
              source.targetLanguageCode.utf8.elementsEqual(store.currentTargetLanguage.code.utf8),
              source.cues.map(\.text).joined(separator: "\n").utf8.elementsEqual(text.utf8)
        else { return nil }
        return source
    }
    /// The words this piece offers to look up and save. The rule lives in the
    /// engine (`KeyVocabulary`): elisions split off, names dropped — a chip is
    /// one tap from a deck card, so it has to be a headword (read-4-1).
    private var keyVocab: [String] { KeyVocabulary.words(in: text) }

    /// The headline's ink: forest for discover pieces and stories (as their feed posts set
    /// them), ink for news and curated pieces.
    private var headlineInk: Color {
        guard let kind = meta.kind else { return Theme.kitInk }
        switch kind {
        case .news: return Theme.kitInk
        case .discover, .story: return Theme.kitForest
        }
    }

    /// The page plan: the lead photo and the body's paragraphs, photos, pull quote and breaks.
    private var plan: ArticlePlan {
        ArticleLayout.plan(paragraphs: ArticleLayout.paragraphs(from: text), images: meta.images)
    }

    private var minutes: Int { meta.readingMinutes ?? ArticleLayout.readingMinutes(text, level: level) }

    var body: some View {
        let page = plan
        let pageBlocks = blocks
        return ZStack(alignment: .top) {
            Theme.kitPaper.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    opening(page.lead)
                    pageBody(page, blocks: pageBlocks)
                }
            }
            .scrollIndicators(.hidden)
            .accessibilityIdentifier("article-scroll")
            .ignoresSafeArea(edges: page.lead == nil ? [] : .top)

            if selectionMode { selectionHint }
            ArticleTopBar(title: title, shareURL: meta.sourceLink, feed: feed, onBack: close)
        }
        .foregroundStyle(Theme.kitInk)
        // The reader's own controls draw for paper; the sheets it presents (below) keep theirs.
        .environment(\.colorScheme, .light)
        // Dark status-bar content on paper; over a hero photo the photo's dark top keeps it light.
        .preferredColorScheme(page.lead == nil ? ColorScheme.light : nil)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        // The story is read aloud from inside this screen; leaving it must not
        // leave a five-paragraph narration playing over the rest of the app.
        .onDisappear {
            reviewedSelectionTask?.cancel()
            NaturalVoice.shared.stop()
        }
        .onChange(of: text) { _, _ in clearSelection() }
        .onChange(of: store.currentTargetLanguage.code) { _, _ in clearSelection() }
        .onChange(of: store.learnerActivation) { _, _ in clearSelection() }
        .onChange(of: selectableReading) { _, _ in clearSelection() }
        .onChange(of: selectableReading?.revisionIdentity) { _, _ in clearSelection() }
        .task(id: ReviewedReaderLoad(itemID: itemID, original: Array(text.utf8),
                                     locator: scriptLocator, access: store.personalLibraryAccess)) {
            guard let itemID, let scriptLocator,
                  let surface = scriptLocator.readerSurface(itemID: itemID, original: text,
                                                            access: store.personalLibraryAccess) else { return }
            store.setReviewedScriptSurface(surface, for: surface.route)
        }
        .task(id: scriptSurface?.id) {
            if scriptSurface != nil, let scriptRoute {
                await store.loadReviewedScriptSurface(for: scriptRoute)
            }
        }
        .sheet(item: $target) { t in glossSheet(t) }
        .fullScreenCover(item: $zoomed) { image in ArticleImageViewer(image: image) }
    }

    private func close() {
        Haptics.tap()
        dismiss()
    }

    private func glossSheet(_ t: GlossTarget) -> some View {
        GlossSheet(
            term: t.term,
            context: t.context,
            sourceTab: sourceTab,
            sourceLevel: level,
            // Under its own key here; the sheet adds the deck's article forms
            // ("le matin" for "matin") once the gloss shows the meanings agree
            // (read-10-5, read-11-5).
            alreadySaved: savedTerms.contains(t.term.lowercased())
                || KeyVocabulary.isSaved(t.term, in: store.savedHeadwordKeys()),
            onSave: { savedTerms.insert(t.term.lowercased()) },
            selection: t.selection,
            captureAccess: t.captureAccess,
            reviewedGloss: t.selection.flatMap { contextualGloss?($0) }
        )
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationContentInteraction(.scrolls)
    }

    // MARK: Opening

    /// The photo and the title block, or (with no photo) the outlet's masthead and a
    /// larger title: an elegant text-first page, never an empty box.
    @ViewBuilder
    private func opening(_ lead: ArticleImage?) -> some View {
        if let lead {
            ArticleHeroView(image: lead, tint: tint, onDisplay: { loadedHeroURL = $0 }) { zoomed = lead }
                .frame(maxWidth: .infinity)
            if loadedHeroURL == lead.url {
                ArticleCreditLine(image: lead, color: Theme.kitSoft)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .articleColumn()
                .padding(.top, Space.xs)
            }
            titleBlock(textFirst: false)
                .padding(.top, Space.md)
        } else {
            if meta.kind != nil {
                Color.clear.frame(height: MagazineSpace.heroDefaultHeight)
                    .overlay { EditorialCoverArt().allowsHitTesting(false) }.clipped()
            }
            ArticleMastheadView(masthead: meta.masthead ?? meta.sourceName ?? ReaderCopy.libraryMasthead,
                                creditLabel: meta.creditLabel, regionLabel: meta.regionLabel,
                                regionEmoji: meta.regionEmoji, tint: tint, rule: mastheadRule)
                .articleColumn()
                .padding(.top, meta.kind == nil ? MagazineSpace.topBarClearance : Space.md)
            titleBlock(textFirst: true)
                .padding(.top, Space.xl)
        }
    }

    /// The masthead's hairline: ink for news (as the feed's news post sets it), the paper rule otherwise.
    private var mastheadRule: Color {
        guard let kind = meta.kind else { return Theme.kitRule }
        switch kind {
        case .news: return Theme.kitInk
        case .discover, .story: return Theme.kitRule
        }
    }

    private func titleBlock(textFirst: Bool) -> some View {
        VStack(alignment: .leading, spacing: MagazineSpace.header) {
            ArticleTitleBlock(title: title, kicker: meta.kicker, standfirst: meta.standfirst,
                              tint: tint, textFirst: textFirst, headlineColor: headlineInk)
            ArticleBylineRow(masthead: meta.masthead, publishedLabel: meta.publishedLabel, minutes: minutes,
                             levelLabel: levelLabel ?? level.rawValue, tint: tint, levelSwitch: levelSwitch)
            if let failed = levelSwitch?.failed { levelFailure(failed) }
            if !blocks.isEmpty { ArticleListenControl(text: text, tint: tint) }
            KitRule()
        }
        .articleColumn()
    }

    private func levelFailure(_ failed: CEFRLevel) -> some View {
        Label("The \(failed.rawValue) version isn't ready yet. Try again in a moment.",
              systemImage: "exclamationmark.circle")
            .kitSans(MagazineType.byline, weight: .medium)
            .foregroundStyle(Theme.kitInk)
            .fixedSize(horizontal: false, vertical: true)
            .readerSandNote()
    }

    // MARK: Page body

    @ViewBuilder
    private func pageBody(_ page: ArticlePlan, blocks pageBlocks: [ContentBlock]) -> some View {
        if pageBlocks.isEmpty {
            emptyBody.articleColumn().padding(.top, Space.xl)
        } else {
            if let source = selectableReading {
                ContextualCaptureText(
                    source: source,
                    font: bodyFont(MagazineType.body, weight: .regular),
                    foreground: Theme.kitInk,
                    onSelection: openSelection
                )
                .articleColumn()
                .padding(.vertical, Space.xl)
            } else if allowsLegacyLookup {
                hintRow.articleColumn().padding(.top, Space.lg).padding(.bottom, Space.xl)
                articleBody(page, blocks: pageBlocks)
            } else {
                Text(text)
                    .font(bodyFont(MagazineType.body, weight: .regular))
                    .foregroundStyle(Theme.kitInk)
                    .articleColumn()
                    .padding(.vertical, Space.xl)
            }
            if meta.isExcerpt { excerptNote.articleColumn().padding(.bottom, Space.xl) }
            if allowsLegacyLookup { keyVocabSection.articleColumn() }
        }
        if !savedTerms.isEmpty { savedFooter.articleColumn().padding(.top, Space.xl) }
        ArticleFooterView(meta: meta, tint: tint, feed: feed)
            .articleColumn()
            .padding(.top, Space.section)
            .padding(.bottom, Space.xxl * 2)
    }

    private var hintRow: some View {
        HStack(spacing: 6) {
            Image(systemName: "hand.tap.fill").scaledFont(11).foregroundStyle(Theme.kitTeal)
                .accessibilityHidden(true)
            Text("Tap any word to translate · Hold and drag across up to \(Tuning.maxCaptureWords) words for a phrase")
                .kitSans(12, weight: .medium).foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }

    // MARK: Source

    /// A way out to the original story. Nothing at all when there is no URL —
    /// curated pieces are complete and have no "elsewhere" to point at.
    @ViewBuilder
    private var sourceLink: some View {
        if let url = meta.sourceLink {
            Link(destination: url) {
                // The kit's filled action, drawn by hand: a Link takes no button style here.
                HStack(spacing: 6) {
                    Text("Read the full story").kitSans(15, weight: .semibold)
                    Image(systemName: "arrow.up.right").scaledFont(11, weight: .bold)
                        .accessibilityHidden(true)
                }
                .foregroundStyle(Theme.kitCream)
                .padding(.horizontal, Space.xl)
                .frame(minHeight: Theme.minimumHitTarget)
                .background(Theme.kitTeal, in: RoundedRectangle(cornerRadius: ReaderLayout.noteRadius, style: .continuous))
                .contentShape(RoundedRectangle(cornerRadius: ReaderLayout.noteRadius, style: .continuous))
            }
            .accessibilityLabel(meta.sourceName.map { "Read the full story at \($0)" } ?? "Read the full story")
            .accessibilityHint("Opens the original article outside the app")
        }
    }

    /// Says plainly that the text above stops early, so a reader does not take
    /// a mid-sentence cut for the end of the piece.
    private var excerptNote: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Label(
                "This is the opening excerpt \(meta.sourceName ?? "the news service") shares — the story continues on their site.",
                systemImage: "text.append"
            )
            .kitSans(13, weight: .medium).foregroundStyle(Theme.kitInk)
            .fixedSize(horizontal: false, vertical: true)
            sourceLink
        }
        .readerSandNote()
    }

    /// A story whose text never arrived. Rare — the feed drops textless
    /// headlines — but a reader must never meet a blank page with no reason.
    private var emptyBody: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Label("No text available for this story", systemImage: "doc.text.magnifyingglass")
                .kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            Text("The news service didn't send anything to read here, so there are no words to tap.")
                .kitSans(14).foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            sourceLink
        }
        .readerSandNote()
    }

    // MARK: Body

    private func articleBody(_ page: ArticlePlan, blocks pageBlocks: [ContentBlock]) -> some View {
        // The deck's headwords, read ONCE for the whole body: a word saved in an
        // earlier session is underlined the first time this story is opened, and
        // the per-word test stays a set lookup (read-6-3).
        let savedKeys = store.savedHeadwordKeys()
        let byParagraph = Dictionary(grouping: pageBlocks, by: \.paragraph)
        let lastBlockId = pageBlocks.last?.id
        return VStack(alignment: .leading, spacing: 0) {
            ForEach(page.segments) { segment in
                segmentView(segment, blocks: byParagraph, lastBlockId: lastBlockId, savedKeys: savedKeys)
            }
        }
        .coordinateSpace(.named("reader"))
        .onPreferenceChange(TokenFramesKey.self) { value in
            Task { @MainActor in tokenGeometry.frames = value }
        }
        .gesture(phraseDragGesture)
    }

    @ViewBuilder
    private func segmentView(_ segment: ArticleSegment, blocks byParagraph: [Int: [ContentBlock]],
                             lastBlockId: Int?, savedKeys: Set<String>) -> some View {
        switch segment {
        case .paragraph(let index):
            paragraphView(byParagraph[index] ?? [], lastBlockId: lastBlockId, savedKeys: savedKeys)
                .articleColumn()
                .padding(.bottom, MagazineSpace.paragraph)
        case .figure(let image, let style):
            figure(image, style: style)
                .padding(.top, MagazineSpace.figure / 2 - MagazineSpace.paragraph / 2)
                .padding(.bottom, MagazineSpace.figure)
        case .pullQuote(let quote):
            ArticlePullQuoteView(text: quote, tint: tint)
                .articleColumn()
                .padding(.bottom, MagazineSpace.paragraph)
        case .sectionBreak:
            ArticleSectionBreak(tint: tint)
                .padding(.bottom, MagazineSpace.paragraph)
        }
    }

    @ViewBuilder
    private func figure(_ image: ArticleImage, style: ArticleFigureStyle) -> some View {
        let view = ArticleFigureView(image: image, style: style, tint: tint) { zoomed = image }
        switch style {
        case .fullWidth:
            view.frame(maxWidth: MagazineSpace.wideMeasure).frame(maxWidth: .infinity)
        case .inset:
            view.containerRelativeFrame(.horizontal) { width, _ in
                min(width - 2 * MagazineSpace.gutter, MagazineSpace.measure) * MagazineSpace.insetFigureWidth
            }
            .frame(maxWidth: .infinity)
        }
    }

    private func paragraphView(_ paragraphBlocks: [ContentBlock], lastBlockId: Int?, savedKeys: Set<String>) -> some View {
        VStack(alignment: .leading, spacing: MagazineSpace.paragraph / 2) {
            ForEach(paragraphBlocks) { block in
                blockView(block, endMark: block.id == lastBlockId, savedKeys: savedKeys)
            }
        }
    }

    @ViewBuilder
    private func blockView(_ block: ContentBlock, endMark: Bool, savedKeys: Set<String>) -> some View {
        switch block.kind {
        case .heading:
            tokenFlow(block, size: MagazineType.heading, weight: .bold, color: Theme.kitInk, endMark: false, savedKeys: savedKeys)
                .padding(.top, Space.sm)
                .accessibilityAddTraits(.isHeader)
        case .bullet:
            HStack(alignment: .top, spacing: 10) {
                Circle().fill(Theme.kitAmber).frame(width: 6, height: 6).padding(.top, 11)
                    .accessibilityHidden(true)
                tokenFlow(block, size: MagazineType.body, weight: .regular, color: Theme.kitInk, endMark: endMark, savedKeys: savedKeys)
            }
        case .numbered:
            HStack(alignment: .top, spacing: 10) {
                Text("\(block.number ?? 1)")
                    .kitSans(13, weight: .semibold).foregroundStyle(Theme.kitCream)
                    .frame(width: 22 * Theme.chromeScale(typeScale), height: 22 * Theme.chromeScale(typeScale)).background(Theme.kitForest).clipShape(.circle)
                tokenFlow(block, size: MagazineType.body, weight: .regular, color: Theme.kitInk, endMark: endMark, savedKeys: savedKeys)
            }
        case .paragraph:
            if let cap = dropCap(for: block) {
                dropCapFlow(block, cap: cap, endMark: endMark, savedKeys: savedKeys)
            } else {
                tokenFlow(block, size: MagazineType.body, weight: .regular, color: Theme.kitInk, endMark: endMark, savedKeys: savedKeys)
            }
        }
    }

    /// The drop cap of the article's first block, when it is a paragraph that opens on a
    /// letter and is long enough; never at accessibility text sizes (the cap would crowd
    /// out the words beside it).
    private func dropCap(for block: ContentBlock) -> (cap: String, rest: String)? {
        guard block.id == 0, !dynamicTypeSize.isAccessibilitySize, let first = block.tokens.first else { return nil }
        return ArticleLayout.dropCap(for: first.text, paragraphWords: block.tokens.count)
    }

    private func bodyFont(_ size: CGFloat, weight: Font.Weight) -> Font {
        Theme.scaledFontValue(size, weight: weight, design: .serif, for: sizeCategory)
    }

    private func tokenFlow(_ block: ContentBlock, size: CGFloat, weight: Font.Weight, color: Color,
                           endMark: Bool, savedKeys: Set<String>) -> some View {
        FlowLayout(spacing: MagazineSpace.wordSpacing, lineSpacing: MagazineSpace.lineSpacing) {
            ForEach(block.tokens) { token in
                tokenView(token, shown: token.text, size: size, weight: weight, color: color, savedKeys: savedKeys)
            }
            if endMark { endMarkView(size: size) }
        }
    }

    /// The first paragraph with its drop cap: the cap is the first word's first letter
    /// (tapping it looks the whole word up, as the word does), the word goes on without it.
    private func dropCapFlow(_ block: ContentBlock, cap: (cap: String, rest: String), endMark: Bool,
                             savedKeys: Set<String>) -> some View {
        let first = block.tokens[0]
        return DropCapFlowLayout(spacing: MagazineSpace.wordSpacing, lineSpacing: MagazineSpace.lineSpacing,
                                 gap: MagazineSpace.dropCapGap) {
            dropCapLetter(cap.cap, token: first)
            tokenView(first, shown: cap.rest, size: MagazineType.body, weight: .regular, color: Theme.kitInk, savedKeys: savedKeys)
            ForEach(block.tokens.dropFirst()) { token in
                tokenView(token, shown: token.text, size: MagazineType.body, weight: .regular, color: Theme.kitInk, savedKeys: savedKeys)
            }
            if endMark { endMarkView(size: MagazineType.body) }
        }
    }

    private func dropCapLetter(_ letter: String, token: Token) -> some View {
        Text(letter)
            .font(Theme.scaledFontValue(MagazineType.body * MagazineType.dropCapScale, weight: .bold, design: .serif,
                                        for: sizeCategory, relativeTo: Theme.textStyle(forSize: MagazineType.body)))
            .foregroundStyle(isHighlighted(token.id) ? Theme.kitInk : Theme.kitForest)
            .lineLimit(1)
            .fixedSize()
            .padding(.top, -MagazineType.body * 0.35)
            .contentShape(.rect)
            .onTapGesture { handleTap(token: token) }
            .accessibilityHidden(true)
    }

    /// The small square that closes a magazine article, set after the last word.
    private func endMarkView(size: CGFloat) -> some View {
        Text("■")
            .font(bodyFont(size * 0.6, weight: .regular))
            .foregroundStyle(Theme.kitAmber)
            .padding(.top, size * 0.3)
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private func tokenView(_ token: Token, shown: String, size: CGFloat, weight: Font.Weight, color: Color,
                           savedKeys: Set<String>) -> some View {
        // The word as the deck would keep it, so the underline below marks a
        // saved word wherever it is met: "l'énergie" in the body and the
        // "énergie" chip are the same card (read-5-1).
        let headword = KeyVocabulary.headword(for: token.text, opensSentence: token.opensSentence)
        // "2030" or "%" is text, not a word: it gets no tap, no button trait and
        // no "opens the translation" promise the reader cannot keep.
        let lookupable = Self.isLookupable(headword)
        let highlighted = isHighlighted(token.id)
        // Saved in THIS reading, or already in the deck from an earlier one — a word
        // the learner owns is marked wherever it is met (read-6-3).
        // Only the word's own key: before the tap there is no meaning to tell the
        // deck's "l'été" (summer) from "été" (been), so an article form is left to
        // the word sheet (read-11-5).
        let saved = lookupable && (savedTerms.contains(headword.lowercased())
                                   || KeyVocabulary.isSaved(headword, in: savedKeys))
        let bg: Color = highlighted ? Theme.kitSelectedFill
            : (saved ? Theme.kitHighlight.opacity(ReaderLayout.savedWashOpacity) : .clear)
        let wordView = Text(shown)
            .font(bodyFont(size, weight: weight))
            .foregroundStyle(highlighted ? Theme.kitInk : color)
            .padding(.horizontal, 2.5).padding(.vertical, 1)
            .background(bg)
            .clipShape(.rect(cornerRadius: 5))
            .overlay(alignment: .bottom) {
                if saved && !highlighted {
                    Rectangle().fill(Theme.kitHoney).frame(height: ReaderLayout.savedUnderline)
                }
            }
            .contentShape(.rect)
            .background {
                GeometryReader { geo in
                    Color.clear.preference(
                        key: TokenFramesKey.self,
                        value: [token.id: geo.frame(in: .named("reader"))]
                    )
                }
            }
            // A word shown without its drop-cap letter is still read as the whole word.
            .accessibilityLabel(token.text)
        // Each word is its own control: VoiceOver announces it as a button and
        // says what activating it does.
        let control = wordView
            .onTapGesture { handleTap(token: token) }
            .accessibilityAddTraits(.isButton)
            .accessibilityHint("Opens the translation. Use actions to select a phrase.")
            .accessibilityAction(named: Text("Start phrase here")) { accessibleAnchor = token.id }
            .accessibilityAction(named: Text("End phrase here")) {
                guard let start = accessibleAnchor, let span = selectableSpan(containing: start) else { return }
                let end = clampedFocus(anchor: start, candidate: token.id, within: span)
                accessibleAnchor = nil
                presentSelection(from: start, to: end)
            }
        // The underline that marks a saved word gets said in words — but only
        // for saved words, so the reader is not read out as a wall of values.
        if !lookupable {
            wordView
        } else if saved {
            control.accessibilityValue("Saved to \(HomeCopy.myWordsTitle)")
        } else {
            control
        }
    }

    private func isHighlighted(_ id: Int) -> Bool {
        guard selectionMode, let a = anchorId, let f = focusId else { return false }
        return id >= min(a, f) && id <= max(a, f)
    }

    // MARK: Key vocabulary

    @ViewBuilder
    private var keyVocabSection: some View {
        if !keyVocab.isEmpty {
            let savedKeys = store.savedHeadwordKeys()
            VStack(alignment: .leading, spacing: Space.md) {
                keyVocabHeader
                FlowLayout(spacing: 8, lineSpacing: 8) {
                    ForEach(keyVocab, id: \.self) { word in
                        keyVocabChip(word, saved: savedTerms.contains(word.lowercased())
                                     || KeyVocabulary.isSaved(word, in: savedKeys))
                    }
                }
            }
            .padding(.top, Space.sm)
        }
    }

    /// "Key Vocabulary" in the kit serif over a hairline, with the count in soft sans.
    private var keyVocabHeader: some View {
        HStack(alignment: .firstTextBaseline) {
            Text("Key Vocabulary")
                .kitDisplay(22)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
            Spacer()
            Text("\(keyVocab.count) words")
                .kitSans(13, weight: .medium)
                .foregroundStyle(Theme.kitSoft)
        }
        .padding(.bottom, Space.sm)
        .kitRuleBelow()
    }

    private func keyVocabChip(_ word: String, saved: Bool) -> some View {
        Button {
            Haptics.tap()
            present(term: word)
        } label: {
            HStack(spacing: 5) {
                Text(word).scaledFont(14, weight: .semibold)
                Image(systemName: saved ? "checkmark.circle.fill" : "plus.circle")
                    .scaledFont(12)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
            }
            .foregroundStyle(saved ? Theme.kitTeal : Theme.kitInk)
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(saved ? Theme.kitMint : Color.clear)
            .clipShape(.capsule)
            .overlay(Capsule().strokeBorder(saved ? Theme.kitSelectedStroke : Theme.kitBorder, lineWidth: KitMetrics.rule))
            .frame(minHeight: Theme.minimumHitTarget)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(word)
        .accessibilityValue(saved ? "Saved to \(HomeCopy.myWordsTitle)" : "")
        .accessibilityHint(saved ? "Opens the word again" : "Opens the translation and lets you save it")
    }

    private var savedFooter: some View {
        Label("\(savedTerms.count) word\(savedTerms.count == 1 ? "" : "s") added to \(HomeCopy.myWordsTitle)",
              systemImage: "checkmark.seal.fill")
            .kitSans(13, weight: .semibold).foregroundStyle(Theme.kitTeal)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(Theme.kitMint).clipShape(.capsule)
    }

    // MARK: Selection hint

    private var selectionHint: some View {
        VStack {
            Spacer()
            HStack(spacing: 8) {
                Image(systemName: "text.cursor").scaledFont(13, weight: .bold)
                    .accessibilityHidden(true)
                Text("Drag across words to build a phrase")
                    .scaledFont(13, weight: .semibold)
                    .multilineTextAlignment(.center)
            }
            .foregroundStyle(Theme.kitCream)
            .padding(.horizontal, 16).padding(.vertical, 11)
            .background(Theme.kitForest, in: Capsule())
            .softLift(radius: 12, y: 4, strength: 2)
            .padding(.bottom, 36)
            // Reduce Motion: the hint fades in instead of sliding up.
            .transition(reduceMotion ? AnyTransition.opacity : .move(edge: .bottom).combined(with: .opacity))
        }
        .allowsHitTesting(false)
    }

    // MARK: Gesture handlers

    private func handleTap(token: Token) {
        present(term: token.text, opensSentence: token.opensSentence, at: token.id)
    }

    /// Long-press-then-drag: hold briefly, then sweep your finger across the
    /// text to highlight a continuous phrase. The short hold lets the article
    /// scroll normally without being mistaken for a selection.
    private var phraseDragGesture: ReaderPhrasePress {
        ReaderPhrasePress { state, point in
            switch state {
            case .began, .changed: updateSelection(at: point)
            case .ended: finishSelection()
            case .cancelled, .failed: endSelection()
            default: break
            }
        }
    }

    /// Grow the highlighted range to include whichever word the finger is over —
    /// but only as far as a phrase a deck card can be made of: at most
    /// `Tuning.maxCaptureWords` words, and never past the end of the sentence the
    /// selection started in. A sweep down the article stops growing instead of
    /// building a paragraph-long "word".
    private func updateSelection(at point: CGPoint) {
        guard let id = tokenId(at: point) else { return }
        if !selectionMode {
            Haptics.select()
            let span = selectableSpan(containing: id)
            withAnimation(Theme.motion(.spring(response: 0.25, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                selectionMode = true
                anchorId = id
                focusId = id
                anchorSpan = span
            }
        } else if let anchor = anchorId {
            let clamped = clampedFocus(anchor: anchor, candidate: id, within: anchorSpan ?? anchor...anchor)
            if focusId != clamped {
                Haptics.tap()
                withAnimation(Theme.motion(.easeOut(duration: 0.12), reduceMotion: reduceMotion)) { focusId = clamped }
            }
        }
    }

    /// How far the highlight may reach from `anchor` toward `candidate`: inside
    /// the anchor's own sentence and no wider than `Tuning.maxCaptureWords`.
    private func clampedFocus(anchor: Int, candidate: Int, within span: ClosedRange<Int>) -> Int {
        let inParagraph = min(max(candidate, span.lowerBound), span.upperBound)
        let reach = max(0, Tuning.maxCaptureWords - 1)
        return inParagraph > anchor ? min(inParagraph, anchor + reach) : max(inParagraph, anchor - reach)
    }

    /// The token-id range a selection started at `id` may cover: the SENTENCE it
    /// sits in, inside its own paragraph. The highlight stops visibly at the full
    /// stop instead of sweeping into the next sentence and building a term the
    /// deck would then have to refuse.
    private func selectableSpan(containing id: Int) -> ClosedRange<Int>? {
        for block in blocks {
            guard let first = block.tokens.first?.id, let last = block.tokens.last?.id,
                  id >= first, id <= last else { continue }
            var lower = first
            var upper = last
            for token in block.tokens {
                guard CaptureBuilder.endsSentence(token.text) else { continue }
                if token.id < id { lower = token.id + 1 } else { upper = token.id; break }
            }
            return lower...upper
        }
        return nil
    }

    /// On lift, translate the highlighted phrase (or single word).
    private func finishSelection() {
        guard selectionMode, let a = anchorId, let f = focusId else {
            endSelection(); return
        }
        endSelection()
        presentSelection(from: a, to: f)
    }

    private func presentSelection(from start: Int, to end: Int) {
        let lo = min(start, end), hi = max(start, end)
        // A one-word selection is a tap by another name and takes the same
        // headword rule; a phrase is kept exactly as it was swept.
        if lo == hi, let hit = token(withId: lo) {
            present(term: hit.text, opensSentence: hit.opensSentence, at: lo)
        } else if lo != hi {
            present(term: Self.phrase(in: blocks, from: lo, to: hi), at: lo)
        }
    }

    /// Find the token under a point, falling back to the nearest word on the
    /// same line so fast sweeps never skip over words.
    private func tokenId(at point: CGPoint) -> Int? {
        for (id, rect) in tokenGeometry.frames where rect.contains(point) { return id }
        var best: Int? = nil
        var bestDist = CGFloat.greatestFiniteMagnitude
        for (id, rect) in tokenGeometry.frames where point.y >= rect.minY && point.y <= rect.maxY {
            let dx = abs(rect.midX - point.x)
            if dx < bestDist { bestDist = dx; best = id }
        }
        return best
    }

    private func token(withId id: Int) -> Token? {
        for block in blocks {
            for t in block.tokens where t.id == id { return t }
        }
        return nil
    }

    /// Open the gloss for a term with the sentence it was met in as context
    /// (E5) — never the whole article. `tokenId` is where the learner tapped or
    /// started the sweep; a Key Vocabulary chip has none and takes the first
    /// sentence the word appears in.
    private func present(term: String, opensSentence: Bool = false, at tokenId: Int? = nil) {
        let trimmed = term.trimmingCharacters(in: .whitespacesAndNewlines)
        // One word goes through the SAME headword rule as a Key Vocabulary chip,
        // so a body tap on "d'experts" and the "experts" chip save one card
        // rather than two (read-5-1). A swept phrase is left as selected.
        let clean = trimmed.contains(where: { $0.isWhitespace })
            ? trimmed
            : KeyVocabulary.headword(for: trimmed, opensSentence: opensSentence)
        // A bare number ("2030") or a stray symbol ("%", "€") has no meaning to
        // look up and must never become a deck card, so it is not a term at all —
        // and neither is a run of text longer than a phrase (the drag is clamped,
        // this is the backstop).
        guard Self.isLookupable(clean), CaptureBuilder.isAcceptableHeadword(clean) else { return }
        // The sentence of THIS copy of the word, not the first sentence that has
        // one: count the copies before the tapped token and take that match
        // (read-10-7).
        let context: String
        if let tokenId {
            let before = SentenceExtractor.occurrences(of: clean, in: Self.bodyText(in: blocks, before: tokenId))
            context = SentenceExtractor.sentence(containing: clean, in: text, occurrence: before)
        } else {
            context = SentenceExtractor.sentence(containing: clean, in: text)
        }
        target = GlossTarget(term: clean, context: context)
    }

    private func openSelection(_ selection: ContextualCaptureSelection) {
        reviewedSelectionTask?.cancel()
        if let route = selection.reviewedRoute, let cue = selection.spans.first?.reviewedReference,
           store.reviewedScriptSurface(for: route)?.locator != nil {
            reviewedSelectionTask = Task { @MainActor in
                let current = await store.loadReviewedScriptSurface(for: route, onlyCue: cue)
                guard current, !Task.isCancelled else { return }
                showSelection(selection)
            }
        } else {
            showSelection(selection)
        }
    }

    private func showSelection(_ selection: ContextualCaptureSelection) {
        guard selectableReading?.validates(selection) == true else { return }
        Haptics.select()
        target = GlossTarget(term: selection.surfaceForm,
                             context: selection.spans.map(\.sourceText).joined(separator: " "),
                             selection: selection, captureAccess: store.libraryAccess(in: selection.scope))
    }

    private func clearSelection() {
        reviewedSelectionTask?.cancel()
        endSelection()
        accessibleAnchor = nil
        target = nil
    }

    private func endSelection() {
        withAnimation(Theme.motion(.easeOut(duration: 0.2), reduceMotion: reduceMotion)) {
            selectionMode = false
            anchorId = nil
            focusId = nil
            anchorSpan = nil
        }
    }

    // MARK: - Parsing helpers

    /// Split a body into structured blocks, assigning a global running id to
    /// every word token so phrase selection can join a contiguous range. Each block
    /// is one line and remembers its paragraph (`ArticleLayout.paragraphs(from:)`), so
    /// the page plan can set photos between paragraphs.
    fileprivate static func parse(_ text: String) -> [ContentBlock] {
        let lines: [(paragraph: Int, text: String)] = ArticleLayout.paragraphs(from: text)
            .enumerated()
            .flatMap { index, paragraph in
                paragraph.components(separatedBy: "\n")
                    .map { $0.trimmingCharacters(in: .whitespaces) }
                    .filter { !$0.isEmpty }
                    .map { (paragraph: index, text: $0) }
            }
        var blocks: [ContentBlock] = []
        var tokenId = 0
        var blockId = 0
        for (paragraph, line) in lines {
            var kind: BlockKind = .paragraph
            var number: Int? = nil
            var content = line

            if let r = line.range(of: #"^#{1,3}\s+"#, options: .regularExpression) {
                kind = .heading; content = String(line[r.upperBound...])
            } else if let r = line.range(of: #"^(\-|\•|\*)\s+"#, options: .regularExpression) {
                kind = .bullet; content = String(line[r.upperBound...])
            } else if let r = line.range(of: #"^\d+[\.\)]\s+"#, options: .regularExpression) {
                kind = .numbered
                number = Int(line.prefix { $0.isNumber }) ?? 1
                content = String(line[r.upperBound...])
            } else if line.count < 60 && line.hasSuffix(":") {
                kind = .heading
            }

            // Split on every whitespace, the no-break spaces of French typography
            // included (read-11-3). The first word of a line opens a sentence;
            // after that, whichever word follows a full stop does.
            let words = KeyVocabulary.readerTokens(inLine: content)
            guard !words.isEmpty else { continue }
            var tokens: [Token] = []
            for word in words {
                tokens.append(Token(id: tokenId, text: word.text, opensSentence: word.opensSentence))
                tokenId += 1
            }
            blocks.append(ContentBlock(id: blockId, kind: kind, number: number, tokens: tokens, paragraph: paragraph))
            blockId += 1
        }
        return blocks
    }

    /// The body's words before token `id`, one line per block — the same words, in
    /// the same lines, that `SentenceExtractor` reads in the article text, so the
    /// matches counted here index its sentences (read-10-7).
    fileprivate static func bodyText(in blocks: [ContentBlock], before id: Int) -> String {
        var lines: [String] = []
        for block in blocks {
            let words = block.tokens.filter { $0.id < id }.map(\.text)
            guard !words.isEmpty else { break }
            lines.append(words.joined(separator: " "))
        }
        return lines.joined(separator: "\n")
    }

    /// Join the raw token texts in a contiguous id range into a phrase.
    fileprivate static func phrase(in blocks: [ContentBlock], from lo: Int, to hi: Int) -> String {
        var parts: [String] = []
        for block in blocks {
            for token in block.tokens where token.id >= lo && token.id <= hi {
                parts.append(token.text)
            }
        }
        let joined = parts.joined(separator: " ")
        return joined.trimmingCharacters(in: CharacterSet(charactersIn: " .,!?;:«»\"'()—–…"))
    }

    /// True when a token is something the dictionary could answer for: it has at
    /// least one letter. Numbers, punctuation runs and lone symbols are text the
    /// reader shows but never offers to translate.
    static func isLookupable(_ s: String) -> Bool {
        s.contains { $0.isLetter }
    }
}

// MARK: - Token frame tracking

/// Collects each word's frame in the reader coordinate space so a drag can
/// hit-test which word the finger is currently over.
private final class ReaderTokenGeometry {
    var frames: [Int: CGRect] = [:]
}

private struct TokenFramesKey: PreferenceKey {
    static let defaultValue: [Int: CGRect] = [:]
    static func reduce(value: inout [Int: CGRect], nextValue: () -> [Int: CGRect]) {
        value.merge(nextValue()) { _, new in new }
    }
}

// MARK: - Flow layout

/// A simple wrapping layout so each word/chip is an individually tappable view.
struct FlowLayout: Layout {
    var spacing: CGFloat = 6
    var lineSpacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0
        for sv in subviews {
            let size = sv.sizeThatFits(.unspecified)
            if x > 0 && x + size.width > maxWidth {
                x = 0; y += rowHeight + lineSpacing; rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: proposal.width ?? x, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let maxWidth = bounds.width
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0
        for sv in subviews {
            let size = sv.sizeThatFits(.unspecified)
            if x > 0 && x + size.width > maxWidth {
                x = 0; y += rowHeight + lineSpacing; rowHeight = 0
            }
            sv.place(at: CGPoint(x: bounds.minX + x, y: bounds.minY + y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

// MARK: - Gloss popover (live translation + capture)

/// The reader's word sheet. Every lookup outcome is explicit — loading
/// (bounded by `Tuning.glossTimeoutSeconds`), a real gloss, or a named failure
/// with a retry — and Save is disabled until there is something real to save.
/// When the lookup fails the learner can still "Save now, translate later": the
/// gap is stored with the sentence and `needsTranslation`, never a placeholder,
/// and the store fills the meaning in the next time a lookup succeeds (E4).
struct GlossSheet: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    let term: String
    /// The sentence the word was met in (`SentenceExtractor`), used for the lookup and the capture context.
    let context: String
    let sourceTab: String
    /// The level of the text the word came from (nil → the learner's level).
    var sourceLevel: CEFRLevel? = nil
    let alreadySaved: Bool
    var onSave: () -> Void
    var selection: ContextualCaptureSelection? = nil
    var captureAccess: LibraryAccess? = nil
    var reviewedGloss: ReviewedCaptureGloss? = nil

    @State private var deviceTranslation: TranslationSession.Configuration?
    @State private var legacyLookup: LookupState = .loading
    /// Why Okiri's own lookup gave nothing, kept while the on-device translation is tried: if that fails too, the
    /// card shows this reason (a guest's "no session" becomes the sign-in call to action), not a generic error.
    @State private var serviceLookupFailure: TranslationFailure?

    private var currentReviewedGloss: ReviewedCaptureGloss? {
        guard let selection else { return nil }
        return store.reviewedContextualGloss(for: selection, access: captureAccess, reviewed: reviewedGloss)
    }

    private var lookup: LookupState {
        guard selection != nil else { return legacyLookup }
        return currentReviewedGloss.map { .loaded($0.gloss) } ?? .failed(.notConfigured)
    }
    @State private var attempt = 0
    @State private var note = ""
    @State private var path: [WordRoute] = []
    /// Term links push a word page only for a plain lookup, never for a reviewed
    /// selection (no closure ternary in the view: it crashes Xcode's type checker).
    private var termTapAction: ((String) -> Void)? {
        guard selection == nil else { return nil }
        return { term in path.append(WordRoute(term: term, context: "")) }
    }

    var body: some View {
        NavigationStack(path: $path) {
            rootCard
                .navigationDestination(for: WordRoute.self) { route in
                    TranslationCardView(
                        route: route,
                        accent: Theme.primary,
                        sourceType: .reading,
                        sourceTab: sourceTab,
                        onPush: { path.append($0) },
                        sourceLevel: sourceLevel
                    )
                }
        }
    }

    /// What Save would store right now: the gloss (with the learner's note), or —
    /// after a failed lookup — the bare word with its sentence for later.
    private var draft: CaptureDraft? {
        if let selection {
            guard let captureAccess, store.canSaveContextualSelection(selection, access: captureAccess) else { return nil }
            let result: GlossLookup
            switch lookup {
            case .loading: return nil
            case .loaded(let gloss): result = .gloss(gloss)
            case .failed(let reason): result = .unavailable(reason)
            }
            return CaptureBuilder.contextualDraft(selection: selection, access: captureAccess,
                sourceType: .reading, sourceTab: sourceTab, lookup: result, reviewed: currentReviewedGloss,
                sourceLevel: sourceLevel, note: note)
        }
        switch lookup {
        case .loading:
            return nil
        case .loaded(let g):
            return CaptureDraft(gloss: g, sourceType: .reading, sourceTab: sourceTab,
                                contextSentence: context, sourceLevel: sourceLevel, note: note)
        case .failed:
            return CaptureDraft(untranslated: term, sourceType: .reading, sourceTab: sourceTab,
                                contextSentence: context, sourceLevel: sourceLevel, note: note)
        }
    }

    /// The kit word card, as the Watch word sheet (`WordCaptureSheet`) draws it: on menu paper
    /// in the light scheme, the headword in serif, the meaning on a mint note, then Save. Pushed
    /// word pages (`TranslationCardView`) keep their own look.
    private var rootCard: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.lg) {
                header
                switch lookup {
                case .loading:
                    lookupLoading
                case .loaded(let gloss):
                    glossContent(gloss)
                case .failed(let failure):
                    lookupFailure(failure)
                    if !context.isEmpty { contextBlock }
                }
                noteField
                Color.clear.frame(height: 8)
            }
            .padding(.horizontal, KitMetrics.pageMargin)
            .padding(.top, Space.xl)
        }
        .background(Theme.kitMenuPaper)
        .foregroundStyle(Theme.kitInk)
        .environment(\.colorScheme, .light)
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .bottom) { saveBar }
        .task(id: attempt) { await loadGloss() }
        .translationTask(deviceTranslation) { session in
            do {
                let result = try await session.translate(term)
                guard !Task.isCancelled else { return }
                guard !result.targetText.isEmpty else { legacyLookup = .failed(serviceLookupFailure ?? .serviceError); return }
                legacyLookup = .loaded(WordGloss(term: term, translation: result.targetText, explanation: "",
                                           example: "", exampleTranslation: ""))
            } catch {
                if !Task.isCancelled { legacyLookup = .failed(serviceLookupFailure ?? .serviceError) }
            }
        }
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 10) {
            VStack(alignment: .leading, spacing: 3) {
                if let grammarLine {
                    Text(grammarLine).kitSans(12, weight: .semibold).foregroundStyle(Theme.kitAmberText)
                }
                Text(term)
                    .accessibilityIdentifier("reader-gloss-term")
                    .kitDisplay(term.count > 22 ? ReaderLayout.headwordLong : ReaderLayout.headword)
                    .foregroundStyle(Theme.kitForest)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
                if let selection, let reading = store.reviewedScriptReading(for: selection) {
                    Text(reading).kitSans(15).foregroundStyle(Theme.kitSoft)
                }
                if let g = lookup.gloss, !g.pronunciation.isEmpty {
                    Text(g.pronunciation)
                        .kitSans(14).foregroundStyle(Theme.kitSoft)
                        .tracking(0.3)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityLabel("Pronounced \(g.pronunciation)")
                }
            }
            Spacer(minLength: 0)
            if selection == nil { GlossSpeakButton(text: term, systemImage: "speaker.wave.2.fill") }
        }
    }

    /// Part of speech, gender, article and register from the gloss, when it has any
    /// (the grammar chips the dark card showed, as one amber line).
    private var grammarLine: String? {
        guard let g = lookup.gloss else { return nil }
        let parts = [g.partOfSpeech, g.gender, g.article, g.register].filter { !$0.isEmpty }
        if parts.isEmpty { return nil }
        return parts.joined(separator: " · ")
    }

    // MARK: Lookup states

    /// Bounded by `Tuning.glossTimeoutSeconds` in the service, so this never runs forever.
    private var lookupLoading: some View {
        VStack(alignment: .leading, spacing: 10) {
            RoundedRectangle(cornerRadius: ReaderLayout.noteRadius, style: .continuous)
                .fill(Theme.kitMint)
                .frame(height: 58)
                .accessibilityHidden(true)
            HStack(spacing: 8) {
                ProgressView().controlSize(.small).tint(Theme.kitTeal)
                Text("Looking it up…").kitSans(13).foregroundStyle(Theme.kitSoft)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Looking it up")
    }

    /// What went wrong, what to do, and a retry when a retry could help (a missing key never gets one).
    @ViewBuilder
    private func lookupFailure(_ failure: TranslationFailure) -> some View {
        if failure == .notConfigured, store.guestAccess(on: .screen).asksToSignIn {
            // A guest's lookup was never sent (no session): the sign-in call to action, not "not available" (store phase B).
            GuestSignInCard(feature: .tapToLearn, surface: .screen)
        } else {
            lookupFailureCard(failure)
        }
    }

    private func lookupFailureCard(_ failure: TranslationFailure) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: failureIcon(failure)).kitSans(14, weight: .semibold)
                    .foregroundStyle(Theme.kitAmberText)
                    .accessibilityHidden(true)
                Text(failure.title).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
            }
            Text(failure.message).kitSans(13).foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            if failure.isRetryable {
                Button { Haptics.tap(); attempt += 1 } label: {
                    Label("Try again", systemImage: "arrow.clockwise")
                        .kitSans(14, weight: .semibold).foregroundStyle(Theme.kitTeal)
                        .minimumHitTarget()
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Try again")
                .accessibilityHint("Looks the word up again")
            }
        }
        .readerSandNote()
    }

    private func failureIcon(_ failure: TranslationFailure) -> String {
        switch failure {
        case .notConfigured: return "key.slash"
        case .offline: return "wifi.slash"
        case .serviceError: return "exclamationmark.triangle.fill"
        }
    }

    private func glossContent(_ g: WordGloss) -> some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            meaningNote(g.translation)
            GlossKitDetail(gloss: g, onTermTap: termTapAction)
            examples(g)
            if !context.isEmpty, g.example != context { contextBlock }
        }
    }

    /// "MEANING": the gloss looked up with the sentence the word was met in, on a mint note.
    private func meaningNote(_ translation: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            sheetLabel("MEANING")
            Text(translation).kitSans(19, weight: .semibold).foregroundStyle(Theme.kitForest)
                .fixedSize(horizontal: false, vertical: true)
        }
        .readerMintNote()
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private func examples(_ g: WordGloss) -> some View {
        if let reviewedGloss = currentReviewedGloss,
           !reviewedGloss.sense.examples.isEmpty {
            DisclosureGroup("Reviewed examples") {
                ForEach(reviewedGloss.sense.examples, id: \.id) { example in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(example.text).kitDisplay(18).foregroundStyle(Theme.kitInk)
                        Text(example.translation).kitSans(13).foregroundStyle(Theme.kitSoft)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, Space.sm)
                }
            }
            .tint(Theme.kitTeal)
        } else if selection == nil, !g.example.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    sheetLabel("Example")
                    GlossSpeakButton(text: g.example, systemImage: "speaker.wave.2")
                }
                Text(g.example).kitDisplay(18, italic: true).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                if !g.exampleTranslation.isEmpty {
                    Text(g.exampleTranslation).kitSans(13).foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .readerSandNote()
        }
    }

    /// A small label on the sheet, in soft sans.
    private func sheetLabel(_ text: String) -> some View {
        Text(text).kitSans(11, weight: .semibold).foregroundStyle(Theme.kitSoft)
    }

    /// The sentence the word was met in — what gets saved as context.
    private var contextBlock: some View {
        VStack(alignment: .leading, spacing: 6) {
            sheetLabel("WHERE YOU MET IT")
            Text(context).kitSans(14).foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var noteField: some View {
        VStack(alignment: .leading, spacing: 6) {
            sheetLabel("PERSONAL NOTE")
            TextField("Add a memory hook (optional)", text: $note, axis: .vertical)
                .kitSans(16)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1...3)
                .padding(12)
                .background(Theme.kitPaper)
                .clipShape(.rect(cornerRadius: ReaderLayout.fieldRadius))
                .overlay(RoundedRectangle(cornerRadius: ReaderLayout.fieldRadius).strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
        }
    }

    private var saveBar: some View {
        SaveToDeckButton(draft: draft, accent: Theme.kitTeal, alreadySaved: isAlreadySaved, isBusy: lookup == .loading) { outcome in
            if case .saved = outcome {
                onSave()
                DispatchQueue.main.asyncAfter(deadline: .now() + Tuning.glossSavedDismissDelaySeconds) { dismiss() }
            }
        }
        .padding(.horizontal, KitMetrics.pageMargin)
        .padding(.vertical, 12)
        .background(Theme.kitMenuPaper)
        .overlay(alignment: .top) { KitRule() }
        .environment(\.colorScheme, .light)
    }

    /// Saved under the word's own key, or under an article form the deck holds
    /// WITH THE SAME MEANING: "matin" (morning) is the deck's "le matin"
    /// (read-10-5), "été" (been) is not its "l'été" (summer) (read-11-5).
    private var isAlreadySaved: Bool {
        if selection != nil { return draft.map { store.isCaptureSaved($0) } ?? false }
        if alreadySaved { return true }
        guard let gloss = lookup.gloss else { return false }
        let saved = store.savedHeadwordMeanings()
        // The card would be saved under the gloss's own term, so ask about both.
        return [term, gloss.term].contains { KeyVocabulary.isSaved($0, meaning: gloss.translation, in: saved) }
    }

    private func loadGloss() async {
        guard selection == nil else { return }
        legacyLookup = .loading
        let source = store.activeLanguageCode
        let target = store.currentLanguagePair.native.code
        let result: GlossLookup
        serviceLookupFailure = nil
        if source == "fr", target == "en" {
            result = await TranslationService.lookup(term: term, context: context, interactive: true)
            if case .unavailable(let failure) = result { serviceLookupFailure = failure }
        } else {
            result = .unavailable(.notConfigured)
        }
        guard !Task.isCancelled else { return }
        if case .unavailable = result, source != target {
            if deviceTranslation == nil {
                deviceTranslation = TranslationSession.Configuration(source: Locale.Language(identifier: source),
                                                                     target: Locale.Language(identifier: target))
            } else {
                deviceTranslation?.invalidate()
            }
            return
        }
        legacyLookup = LookupState(result)
        // A successful lookup proves the service is reachable: fill in any
        // captures that were saved offline (E4).
        if case .gloss = result, !store.pendingTranslations.isEmpty {
            await store.resolvePendingTranslations(using: TranslationService.lookup(term:context:))
        }
    }
}

// MARK: - On-device notice

/// A quiet kit note on paper: a soft glyph and ink text on sand.
struct CameraNotice: View {
    let text: String
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "info.circle.fill").foregroundStyle(Theme.kitSoft)
                .accessibilityHidden(true)
            Text(text).kitSans(12).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
        }
        .readerSandNote()
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Word sheet pieces (kit)

/// The word sheet's speaker: a hairline square with a forest glyph that reads the text aloud
/// and, tapped again while its own audio plays, stops it (`SpeakButton`'s behaviour, kit look).
private struct GlossSpeakButton: View {
    let text: String
    let systemImage: String
    /// Identifies this button's own utterance among the speak buttons on screen.
    @State private var identity = UUID()

    private var isPlaying: Bool { NaturalVoice.shared.owner == identity && NaturalVoice.shared.isBusy }

    var body: some View {
        Button {
            if isPlaying {
                NaturalVoice.shared.stop()
            } else {
                NaturalVoice.shared.speak(text, surface: .learningCard, owner: identity)
            }
        } label: {
            Image(systemName: isPlaying ? "stop.fill" : systemImage)
                .scaledFont(17, weight: .semibold)
                .foregroundStyle(Theme.kitForest)
                .frame(width: ReaderLayout.sheetSquare, height: ReaderLayout.sheetSquare)
                .overlay(RoundedRectangle(cornerRadius: ReaderLayout.sheetSquareRadius, style: .continuous)
                    .strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
                .contentShape(RoundedRectangle(cornerRadius: ReaderLayout.sheetSquareRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isPlaying ? "Stop" : "Listen")
        .accessibilityHint(isPlaying ? "Stops the audio" : "Reads the French aloud")
    }
}

/// The gloss's detail on paper (what `GlossRichDetail` shows on the dark card): the plain-English
/// explanation, the base form, other meanings, and the related words or similar phrases, which
/// open their own card when `onTermTap` is given. The grammar tags are the header's amber line.
private struct GlossKitDetail: View {
    let gloss: WordGloss
    var onTermTap: ((String) -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if !gloss.explanation.isEmpty {
                Text(gloss.explanation).kitSans(14).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !gloss.baseForm.isEmpty { baseFormLine }
            if !gloss.otherMeanings.isEmpty {
                section("OTHER MEANINGS") {
                    Text(gloss.otherMeanings.joined(separator: ", ")).kitSans(14).foregroundStyle(Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            if !gloss.similarPhrases.isEmpty {
                section("PHRASES WITH SIMILAR MEANING") { termChips(gloss.similarPhrases) }
            } else if !gloss.relatedWords.isEmpty {
                section("RELATED WORDS") { termChips(gloss.relatedWords) }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var baseFormLine: some View {
        HStack(alignment: .firstTextBaseline, spacing: 5) {
            Text("Base form:").kitSans(13, weight: .semibold).foregroundStyle(Theme.kitSoft)
            Text(gloss.baseForm).kitSans(13, weight: .bold).foregroundStyle(Theme.kitInk)
            if !gloss.baseFormNote.isEmpty {
                Text("· \(gloss.baseFormNote)").kitSans(13).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .accessibilityElement(children: .combine)
    }

    private func termChips(_ terms: [String]) -> some View {
        FlowLayout(spacing: 6, lineSpacing: 6) {
            ForEach(terms, id: \.self) { term in
                termChip(term)
            }
        }
    }

    @ViewBuilder
    private func termChip(_ term: String) -> some View {
        if let onTermTap {
            Button { Haptics.tap(); onTermTap(term) } label: {
                chipLabel(term, tappable: true)
                    .minimumHitTarget()
            }
            .buttonStyle(.plain)
            .accessibilityLabel(term)
            .accessibilityHint("Opens a card for this word")
        } else {
            chipLabel(term, tappable: false)
        }
    }

    private func chipLabel(_ term: String, tappable: Bool) -> some View {
        HStack(spacing: 4) {
            Text(term).kitSans(13, weight: .medium).foregroundStyle(Theme.kitTeal)
            if tappable {
                Image(systemName: "arrow.up.right").scaledFont(9, weight: .bold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 10).padding(.vertical, 5)
        .background(Theme.kitMint, in: Capsule())
    }

    private func section<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).kitSans(11, weight: .semibold).foregroundStyle(Theme.kitSoft)
                .accessibilityAddTraits(.isHeader)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
