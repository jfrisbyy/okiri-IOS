//
//  ArticleMagazineViews.swift
//  Okiri
//
//  The magazine article page's pieces (December 2026 overhaul): the full-bleed hero
//  photo with a gentle parallax, the text-first masthead for a story with no photo,
//  the title block (kicker, serif headline, standfirst, byline with outlet, date,
//  reading time and level), inline figures with their credits, the pull quote, the
//  section-break ornament, the magazine footer (sources, photo credits, follow), the
//  read-aloud control with its speeds, and the full-screen photo viewer with pinch
//  zoom. `WordReader` (ContentScreens.swift) composes them around the tappable text.
//
//  Every size is a token in Theme/Magazine.swift; every rule of the page (where a
//  photo or the pull quote goes, the reading time) is `ArticleLayout`, with its
//  numbers in `Tuning`. The page wears the native kit (Theme/NativeKitTheme.swift):
//  warm paper, ink text, the editorial serif, hairline rules, teal actions and amber
//  kickers, the continuation of the feed's editorial posts (FeedEditorialCards.swift).
//

import Foundation
import SwiftUI

/// Drawing values of the kit pieces on this page (points at the default text size).
private enum KitArticleLayout {
    /// The paper circles of the top bar (back, share, save) and their glyph.
    static let circle: CGFloat = 44
    static let circleGlyph: CGFloat = 17
    static let circleShadowOpacity: Double = 0.14
    static let circleShadowRadius: CGFloat = 6
    /// The outlet's name in the masthead (serif) and the small tracked labels beside it.
    static let mastheadSize: CGFloat = 20
    static let labelSize: CGFloat = 11
    static let labelTracking: CGFloat = 1.2
    /// The kicker above the headline (amber sans).
    static let kickerSize: CGFloat = 12
    static let kickerTracking: CGFloat = 0.8
    /// The headline (serif display): under a photo, and larger on a text-first page.
    static let headline: CGFloat = 34
    static let headlineTextFirst: CGFloat = 38
    /// The level pill's hairline and the speed pill's.
    static let pillStrokeOpacity: Double = 0.4
    static let pillStroke: CGFloat = 1
    /// The follow block's dark editorial ground.
    static let followRadius: CGFloat = 18
}

// MARK: - What the page prints around the text

/// Everything the magazine page shows besides the words themselves.
struct ArticleMeta {
    var kind: ArticleKind? = nil
    /// Above the headline: the topic or the kind of piece.
    var kicker: String? = nil
    /// Under the headline: the summary or excerpt, when it is not the opening paragraph.
    var standfirst: String? = nil
    /// The outlet (or shelf) the piece comes from.
    var masthead: String? = nil
    /// "Okiri summary" and the like: whose words these are.
    var creditLabel: String? = nil
    /// The source's own publication date, printed as is.
    var publishedLabel: String? = nil
    /// The whole credit line the footer prints ("Okiri summary · Le Monde · 3 Dec 2026").
    var creditLine: String? = nil
    var regionLabel: String? = nil
    var regionEmoji: String? = nil
    /// Every photo, lead and inline.
    var images: [ArticleImage] = []
    var sources: [ArticleSourceRef] = []
    var shareAlikeNotice = false
    var simplifiedForLevel = false
    /// The original story, when there is one to send the reader to.
    var sourceUrl: String? = nil
    var sourceName: String? = nil
    /// True when the text is only the opening excerpt a news service shares.
    var isExcerpt = false
    /// The piece's own reading time when it has one (curated pieces); else it is worked out.
    var readingMinutes: Int? = nil

    var sourceLink: URL? { sourceUrl.flatMap { URL(string: $0) } }
}

extension ArticleMeta {
    /// The page's facts for a news summary, discover piece or story.
    init(article: NewsArticle) {
        let topic = article.category?.label
        let kindLabel = article.kind == .news ? nil : article.kind.kickerLabel
        let kicker = [kindLabel, topic].compactMap { $0 }.joined(separator: " · ")
        // Okiri's own words (a summary, piece or story) say so; a live outlet excerpt does not.
        var voice: String? = nil
        if article.okiriSummaryOutlet != nil || article.kind != .news {
            voice = ArticleMeta.creditLabel(for: article.kind)
        }
        self.init(
            kind: article.kind,
            kicker: kicker.isEmpty ? article.kind.kickerLabel : kicker,
            standfirst: article.contextSummary,
            masthead: article.okiriSummaryOutlet ?? article.source,
            creditLabel: voice,
            publishedLabel: article.publishedLabel,
            creditLine: article.creditLine(),
            regionLabel: article.region?.label,
            regionEmoji: article.region?.emoji,
            images: article.allImages,
            sources: article.sources,
            shareAlikeNotice: article.shareAlikeNotice,
            simplifiedForLevel: article.simplifiedForLevel,
            sourceUrl: article.url,
            sourceName: article.okiriSummaryOutlet ?? article.source,
            isExcerpt: article.isExcerpt
        )
    }

    /// Whose words these are, by kind (English UI copy).
    static func creditLabel(for kind: ArticleKind) -> String {
        switch kind {
        case .news: return FeedV2NewsSummary.creditLabel
        case .discover: return "An Okiri piece"
        case .story: return "An Okiri story"
        }
    }
}

/// The feed card the article was opened from: save, share telemetry and follow.
struct ArticleFeedContext {
    let model: FeedModel
    let item: FeedItem
}

/// The reader's level switch: the level shown, one being fetched, one that failed.
struct ArticleLevelSwitch {
    let current: CEFRLevel
    var pending: CEFRLevel? = nil
    var failed: CEFRLevel? = nil
    let onSelect: (CEFRLevel) -> Void
}

// MARK: - Photo loading

/// Bundled editorial artwork remains available when an outlet omits or withdraws its photo.
struct EditorialCoverArt: View {
    var contentMode: ContentMode = .fill

    var body: some View {
        Image("EditorialCover").resizable().aspectRatio(contentMode: contentMode)
            .accessibilityLabel("Okiri editorial artwork")
    }
}

struct ArticlePhoto: View {
    let image: ArticleImage
    var contentMode: ContentMode = .fill
    var tint: Color = Theme.kitTeal
    var onDisplay: (String?) -> Void = { _ in }
    @State private var attempt = 0

    var body: some View {
        AsyncImage(url: URL(string: image.url)) { phase in
            Group {
                if let photo = phase.image {
                    photo.resizable().aspectRatio(contentMode: contentMode)
                } else {
                    EditorialCoverArt(contentMode: contentMode)
                        .overlay(alignment: .bottomTrailing) {
                            if case .failure = phase {
                                Button { attempt += 1 } label: {
                                    Image(systemName: "arrow.clockwise")
                                        .padding(Space.sm).background(.thinMaterial, in: Circle())
                                }
                                .accessibilityLabel("Retry source photo")
                                .padding(Space.sm)
                            }
                        }
                }
            }
            .onChange(of: phase.image == nil ? nil : image.url, initial: true) { _, url in onDisplay(url) }
        }
        .id(attempt)
    }
}

// MARK: - Hero

/// The full-bleed lead photo. It keeps its own proportions (within bounds), moves a
/// little slower than the page as it scrolls (never under Reduce Motion) and fades into
/// the page at the bottom. A tap opens it full screen.
struct ArticleHeroView: View {
    let image: ArticleImage
    let tint: Color
    var onDisplay: (String?) -> Void = { _ in }
    let onOpen: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric private var typeScale: CGFloat = 1
    @State private var width: CGFloat = 0

    private var height: CGFloat {
        let scale = Theme.chromeScale(typeScale)
        guard width > 0 else { return MagazineSpace.heroDefaultHeight * scale }
        let natural = width / CGFloat(image.displayAspectRatio)
        return min(max(natural, MagazineSpace.heroMinHeight), MagazineSpace.heroMaxHeight * scale)
    }

    var body: some View {
        // A tap, not a Button: the photo's own retry button sits inside it.
        Color.clear
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .overlay { photo }
            .overlay { scrim }
            .clipped()
            .contentShape(.rect)
            .onTapGesture(perform: onOpen)
            .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { width = $0 }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(image.spokenDescription)
            .accessibilityHint("Opens the photo full screen")
            .accessibilityAddTraits([.isImage, .isButton])
            .accessibilityAction { onOpen() }
    }

    /// The photo, moving at a fraction of the page's speed as the page scrolls up (the part
    /// that falls behind is above the screen); still under Reduce Motion.
    private var photo: some View {
        let parallax = reduceMotion ? 0 : MagazineSpace.heroParallax
        return ArticlePhoto(image: image, tint: tint, onDisplay: onDisplay)
            .visualEffect { content, proxy in
                let minY = proxy.frame(in: .scrollView).minY
                return content.offset(y: minY < 0 ? -minY * parallax : 0)
            }
    }

    /// Dark at the top (the status bar reads on any photo), clear below: the photo ends
    /// on a clean edge above the paper, as the feed's editorial posts do.
    private var scrim: some View {
        LinearGradient(stops: [
            .init(color: MagazineColor.heroScrimTop, location: 0),
            .init(color: .clear, location: 0.28),
            .init(color: .clear, location: 1),
        ], startPoint: .top, endPoint: .bottom)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

// MARK: - Masthead (no photo)

/// The text-first opening for a piece with no photo, as the feed's paper posts set it: the
/// outlet's name in the kit serif over a hairline (ink for news), whose words these are in
/// small tracked capitals, and the region as plain soft text.
struct ArticleMastheadView: View {
    let masthead: String
    let creditLabel: String?
    let regionLabel: String?
    let regionEmoji: String?
    let tint: Color
    /// The hairline under the outlet's name: ink for news, the paper's own rule otherwise.
    var rule: Color = Theme.kitInk

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Text(masthead)
                    .kitDisplay(KitArticleLayout.mastheadSize, weight: .semibold)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: Space.sm)
                if let creditLabel {
                    Text(creditLabel.uppercased())
                        .kitSans(KitArticleLayout.labelSize, weight: .semibold)
                        .tracking(KitArticleLayout.labelTracking)
                        .foregroundStyle(Theme.kitSoft)
                        .multilineTextAlignment(.trailing)
                }
            }
            .padding(.bottom, Space.sm)
            .kitRuleBelow(rule)
            if let regionLabel {
                Text([regionEmoji, regionLabel].compactMap { $0 }.joined(separator: " "))
                    .kitSans(MagazineType.byline)
                    .foregroundStyle(Theme.kitSoft)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel([masthead, creditLabel, regionLabel].compactMap { $0 }.joined(separator: ", "))
    }
}

// MARK: - Title block

/// Kicker, headline, standfirst: the top of the article, under the photo or the masthead.
struct ArticleTitleBlock: View {
    let title: String
    let kicker: String?
    let standfirst: String?
    let tint: Color
    /// Larger headline when no photo sits above it.
    let textFirst: Bool
    /// Ink for news; forest for discover pieces and stories, as their feed posts set them.
    var headlineColor: Color = Theme.kitInk

    var body: some View {
        VStack(alignment: .leading, spacing: MagazineSpace.header) {
            if let kicker, !kicker.isEmpty {
                Text(kicker.uppercased())
                    .kitSans(KitArticleLayout.kickerSize, weight: .semibold)
                    .tracking(KitArticleLayout.kickerTracking)
                    .foregroundStyle(Theme.kitAmberText)
            }
            Text(title)
                .accessibilityIdentifier("reader-headline")
                .kitDisplay(textFirst ? KitArticleLayout.headlineTextFirst : KitArticleLayout.headline)
                .foregroundStyle(headlineColor)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if let standfirst, !standfirst.isEmpty {
                Text(standfirst)
                    .scaledFont(MagazineType.standfirst, design: .serif)
                    .foregroundStyle(Theme.kitSoft)
                    .lineSpacing(MagazineSpace.lineSpacing / 2)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

// MARK: - Byline

/// The byline: the outlet, the source's date, the reading time and the level chip
/// (a menu when the story can be read at another level). Wraps at large text sizes.
struct ArticleBylineRow: View {
    let masthead: String?
    let publishedLabel: String?
    let minutes: Int
    let levelLabel: String
    let tint: Color
    let levelSwitch: ArticleLevelSwitch?

    var body: some View {
        // Every item is as tall as the level menu's touch target, so the row's texts and
        // the chip share one centre line when the flow wraps them.
        FlowLayout(spacing: Space.sm, lineSpacing: 0) {
            if let masthead, !masthead.isEmpty {
                fact(masthead, weight: .semibold, color: Theme.kitInk)
                separator
            }
            if let publishedLabel {
                fact(publishedLabel, weight: .regular, color: Theme.kitSoft)
                separator
            }
            fact("\(minutes) min read", weight: .regular, color: Theme.kitSoft)
            ArticleLevelChip(levelLabel: levelLabel, tint: tint, levelSwitch: levelSwitch)
                .frame(minHeight: Theme.minimumHitTarget)
        }
    }

    private func fact(_ text: String, weight: Font.Weight, color: Color) -> some View {
        Text(text)
            .kitSans(MagazineType.byline, weight: weight)
            .foregroundStyle(color)
            .frame(minHeight: Theme.minimumHitTarget)
    }

    private var separator: some View {
        Text("·")
            .kitSans(MagazineType.byline, weight: .semibold)
            .foregroundStyle(Theme.kitSoft)
            .frame(minHeight: Theme.minimumHitTarget)
            .accessibilityHidden(true)
    }
}

/// The level chip: the level the text is written at, and the menu of other levels when
/// the story offers them.
struct ArticleLevelChip: View {
    let levelLabel: String
    let tint: Color
    let levelSwitch: ArticleLevelSwitch?

    var body: some View {
        if let levelSwitch {
            Menu {
                Picker("Reading level", selection: selection(levelSwitch)) {
                    ForEach(CEFRLevel.allCases, id: \.self) { level in
                        Text(level.rawValue).tag(level)
                    }
                }
            } label: {
                chip(pending: levelSwitch.pending, menu: true)
            }
            .accessibilityLabel("Reading level \(levelLabel)")
            .accessibilityHint("Opens this story written at another level")
        } else {
            chip(pending: nil, menu: false)
                .accessibilityLabel("Level \(levelLabel)")
        }
    }

    private func selection(_ levelSwitch: ArticleLevelSwitch) -> Binding<CEFRLevel> {
        Binding(get: { levelSwitch.pending ?? levelSwitch.current },
                set: { levelSwitch.onSelect($0) })
    }

    /// A small outlined kit pill: ink on paper inside a hairline, no fill.
    private func chip(pending: CEFRLevel?, menu: Bool) -> some View {
        HStack(spacing: Space.xs) {
            if pending != nil {
                ProgressView().controlSize(.mini).tint(Theme.kitTeal)
            }
            Text(pending?.rawValue ?? levelLabel)
                .kitSans(MagazineType.credit + 1, weight: .semibold)
            if menu {
                Image(systemName: "chevron.down")
                    .scaledFont(9, weight: .bold)
                    .accessibilityHidden(true)
            }
        }
        .foregroundStyle(Theme.kitInk)
        .padding(.horizontal, Space.sm + 2)
        .padding(.vertical, Space.xs + 1)
        .overlay(Capsule().strokeBorder(Theme.kitInk.opacity(KitArticleLayout.pillStrokeOpacity),
                                        lineWidth: KitArticleLayout.pillStroke))
        .frame(minHeight: menu ? Theme.minimumHitTarget : nil)
        .contentShape(Capsule())
    }
}

// MARK: - Read aloud

/// Read-aloud with its speeds: one capsule that starts and stops the narration of the
/// whole text, and a speed menu beside it (a new speed restarts a running narration at it).
struct ArticleListenControl: View {
    let text: String
    let tint: Color
    /// Task #41: a shared article read aloud (a stored line when it fits the cloud cap; else the phone's voice).
    var surface: VoiceSurface = .readAloud
    @State private var identity = UUID()
    @State private var speedIndex = Tuning.articleReadAloudDefaultSpeedIndex

    private var speeds: [(label: String, rate: Float)] { Tuning.articleReadAloudSpeeds }
    private var speed: (label: String, rate: Float) {
        speeds.indices.contains(speedIndex) ? speeds[speedIndex] : (label: "1×", rate: 1)
    }
    private var isPlaying: Bool { NaturalVoice.shared.owner == identity && NaturalVoice.shared.isBusy }

    var body: some View {
        HStack(spacing: Space.sm) {
            Button(action: toggle) {
                Label(isPlaying ? "Stop" : "Listen", systemImage: isPlaying ? "stop.fill" : "headphones")
            }
            .buttonStyle(KitFilledButtonStyle(fill: Theme.kitTeal, text: Theme.kitCream))
            .accessibilityLabel(isPlaying ? "Stop reading aloud" : "Listen to the article")
            .accessibilityHint(isPlaying ? "Stops the narration" : "Reads the whole article aloud")
            speedMenu
        }
    }

    private var speedMenu: some View {
        Menu {
            Picker("Speed", selection: $speedIndex) {
                ForEach(speeds.indices, id: \.self) { index in
                    Text(speeds[index].label).tag(index)
                }
            }
        } label: {
            Text(speed.label)
                .kitSans(14, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .padding(.horizontal, Space.md)
                .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                .overlay(Capsule().strokeBorder(Theme.kitInk.opacity(0.55), lineWidth: KitArticleLayout.pillStroke))
                .contentShape(Capsule())
        }
        .onChange(of: speedIndex) { _, _ in restartIfPlaying() }
        .accessibilityLabel("Reading speed")
        .accessibilityValue(speed.label)
    }

    private func toggle() {
        Haptics.tap()
        if isPlaying {
            NaturalVoice.shared.stop()
        } else {
            NaturalVoice.shared.speak(text, rate: speed.rate, surface: surface, owner: identity)
        }
    }

    /// A new speed takes effect at once: the narration starts again at that speed.
    private func restartIfPlaying() {
        guard isPlaying else { return }
        NaturalVoice.shared.speak(text, rate: speed.rate, surface: surface, owner: identity)
    }
}

// MARK: - Figures

/// An inline photo: full width (edge to edge, square-cornered) or inset in the column
/// (rounded), at the photo's own proportions, with its credit beneath. A tap opens it.
struct ArticleFigureView: View {
    let image: ArticleImage
    let style: ArticleFigureStyle
    let tint: Color
    let onOpen: () -> Void

    @State private var loadedURL: String?
    private var radius: CGFloat { style == .inset ? MagazineSpace.figureRadius : 0 }

    var body: some View {
        VStack(alignment: .leading, spacing: MagazineSpace.caption) {
            // A tap, not a Button: the photo's own retry button sits inside it.
            Color.clear
                .aspectRatio(image.displayAspectRatio, contentMode: .fit)
                .overlay { ArticlePhoto(image: image, tint: tint) { loadedURL = $0 } }
                .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
                .contentShape(.rect)
                .onTapGesture(perform: onOpen)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(image.spokenDescription)
                .accessibilityHint("Opens the photo full screen")
                .accessibilityAddTraits([.isImage, .isButton])
                .accessibilityAction { onOpen() }
            if loadedURL == image.url {
                ArticleCreditLine(image: image)
                    .padding(.horizontal, style == .fullWidth ? MagazineSpace.gutter : 0)
            }
        }
    }
}

/// "Photo: <credit> · <licence>", a link to the photo's page when there is one.
struct ArticleCreditLine: View {
    let image: ArticleImage
    var alignment: TextAlignment = .leading
    /// Soft ink on the paper page; the photo viewer passes its own colour over black.
    var color: Color = Theme.kitSoft

    var body: some View {
        if let line = image.creditLine {
            if let link = image.creditLink {
                Link(destination: link) {
                    HStack(alignment: .firstTextBaseline, spacing: Space.xs) {
                        label(line)
                        Image(systemName: "arrow.up.right")
                            .scaledFont(MagazineType.credit - 2, weight: .bold)
                            .foregroundStyle(color)
                            .accessibilityHidden(true)
                    }
                    .frame(minHeight: Theme.minimumHitTarget * 0.6)
                }
                .accessibilityLabel("Credit: \(line)")
                .accessibilityHint("Opens the photo's source page")
            } else {
                label(line).accessibilityLabel("Credit: \(line)")
            }
        }
    }

    private func label(_ line: String) -> some View {
        Text(line)
            .kitSans(MagazineType.credit, weight: .medium)
            .foregroundStyle(color)
            .multilineTextAlignment(alignment)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Pull quote and section break

/// A sentence of the article set large between paragraphs. VoiceOver skips it: it
/// repeats words the body already reads out.
struct ArticlePullQuoteView: View {
    let text: String
    let tint: Color

    var body: some View {
        HStack(alignment: .top, spacing: Space.lg) {
            Rectangle().fill(Theme.kitAmber).frame(width: MagazineSpace.quoteBarWidth)
            Text(text)
                .kitDisplay(MagazineType.pullQuote, italic: true)
                .foregroundStyle(Theme.kitInk)
                .lineSpacing(MagazineSpace.lineSpacing / 2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(.vertical, MagazineSpace.figure / 2)
        .accessibilityHidden(true)
    }
}

/// Three dots between the sections of a long piece.
struct ArticleSectionBreak: View {
    let tint: Color
    var body: some View {
        HStack(spacing: MagazineSpace.ornamentSpacing) {
            ForEach(0..<3, id: \.self) { _ in
                Circle().fill(Theme.kitAmber)
                    .frame(width: MagazineSpace.ornamentDot, height: MagazineSpace.ornamentDot)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, MagazineSpace.figure / 2)
        .accessibilityHidden(true)
    }
}

// MARK: - Top bar

/// A paper-coloured circle with an ink glyph: the top bar's back, share and save, which
/// read over the hero photo and over the paper alike.
struct ArticlePaperCircle: View {
    let systemImage: String

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: KitArticleLayout.circleGlyph, weight: .semibold))
            .foregroundStyle(Theme.kitInk)
            .frame(width: KitArticleLayout.circle, height: KitArticleLayout.circle)
            .background(Theme.kitPaper, in: Circle())
            .overlay(Circle().strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
            .shadow(color: .black.opacity(KitArticleLayout.circleShadowOpacity),
                    radius: KitArticleLayout.circleShadowRadius, y: 2)
            .contentShape(Circle())
    }
}

/// Back on the left; share and save on the right, as paper circles over the page.
struct ArticleTopBar: View {
    let title: String
    let shareURL: URL?
    let feed: ArticleFeedContext?
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: Space.sm) {
            Button(action: onBack) {
                ArticlePaperCircle(systemImage: "chevron.left")
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Back")
            .accessibilityHint("Returns to the previous screen")
            Spacer()
            if let shareURL { shareButton(shareURL) }
            if let feed { ArticleSaveButton(feed: feed) }
        }
        .padding(.horizontal, Space.lg)
        .padding(.top, Space.sm)
    }

    private func shareButton(_ url: URL) -> some View {
        ShareLink(item: url, subject: Text(title)) {
            ArticlePaperCircle(systemImage: "square.and.arrow.up")
        }
        .simultaneousGesture(TapGesture().onEnded { recordShare() })
        .accessibilityLabel("Share")
        .accessibilityHint("Shares the link to the original story")
    }

    /// The feed counts a share when the sheet opens (ShareLink reports no completion).
    private func recordShare() {
        guard let feed else { return }
        feed.model.shared(feed.item)
    }
}

/// Saves the card to the learner's saved list, as the feed's own save does.
struct ArticleSaveButton: View {
    let feed: ArticleFeedContext

    var body: some View {
        let saved = feed.model.isSaved(feed.item)
        Button {
            Haptics.tap()
            feed.model.toggleSave(feed.item)
        } label: {
            ArticlePaperCircle(systemImage: saved ? "bookmark.fill" : "bookmark")
        }
        .buttonStyle(.plain)
        .accessibilityLabel(saved ? "Saved" : "Save")
        .accessibilityHint(saved ? "Removes the story from your saved list" : "Keeps the story in your saved list")
    }
}

// MARK: - Footer

/// The magazine footer: whose words these are and the original, the sources, the
/// photo credits, the share-alike notice, and the outlet to follow.
struct ArticleFooterView: View {
    let meta: ArticleMeta
    let tint: Color
    let feed: ArticleFeedContext?

    private var photos: [ArticleImage] { meta.images.filter { $0.creditLine != nil } }

    var body: some View {
        VStack(alignment: .leading, spacing: Space.xl) {
            KitRule()
            aboutSection
            if !meta.sources.isEmpty { sourcesSection }
            if !photos.isEmpty { photosSection }
            if let feed { followBlock(feed) }
        }
    }

    /// The shared follow rows are drawn for a dark ground (FollowViews.swift), so on paper they sit
    /// in the kit's dark editorial block (forest), in the dark scheme they were made for.
    private func followBlock(_ feed: ArticleFeedContext) -> some View {
        FeedFollowSection(model: feed.model, item: feed.item)
            .padding(Space.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitForest, in: RoundedRectangle(cornerRadius: KitArticleLayout.followRadius,
                                                              style: .continuous))
            .environment(\.colorScheme, .dark)
    }

    private func heading(_ text: String) -> some View {
        Text(text.uppercased())
            .kitSans(MagazineType.footerHeading, weight: .semibold)
            .tracking(KitArticleLayout.labelTracking)
            .foregroundStyle(Theme.kitSoft)
            .accessibilityAddTraits(.isHeader)
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .kitSans(MagazineType.footerText)
            .foregroundStyle(Theme.kitSoft)
            .fixedSize(horizontal: false, vertical: true)
    }

    @ViewBuilder
    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            heading("About this article").accessibilityIdentifier("reader-about")
            if let line = meta.creditLine, !line.isEmpty { note(line) }
            if meta.simplifiedForLevel { note("Some details are simplified for your level.") }
            if meta.shareAlikeNotice {
                note("Some source text is shared under a Creative Commons Attribution-ShareAlike licence (CC BY-SA); this adaptation is shared on the same terms.")
            }
            if let link = meta.sourceLink { originalLink(link) }
        }
    }

    private func originalLink(_ url: URL) -> some View {
        Link(destination: url) {
            HStack(spacing: Space.xs) {
                Text(meta.sourceName.map { "Read the original at \($0)" } ?? "Read the original")
                    .kitSans(MagazineType.footerText, weight: .semibold)
                Image(systemName: "arrow.up.right")
                    .scaledFont(MagazineType.credit, weight: .bold)
                    .accessibilityHidden(true)
            }
            .foregroundStyle(Theme.kitTeal)
            .frame(minHeight: Theme.minimumHitTarget)
        }
        .accessibilityHint("Opens the original article outside the app")
    }

    private var sourcesSection: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            heading("Sources")
            ForEach(meta.sources) { source in
                sourceRow(source)
            }
        }
    }

    @ViewBuilder
    private func sourceRow(_ source: ArticleSourceRef) -> some View {
        let label = source.label == source.host ? source.host : "\(source.label) — \(source.host)"
        if let link = source.link {
            Link(destination: link) {
                Text(label)
                    .kitSans(MagazineType.footerText)
                    .underline()
                    .foregroundStyle(Theme.kitSoft)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(minHeight: Theme.minimumHitTarget * 0.75, alignment: .leading)
            }
            .accessibilityHint("Opens the source outside the app")
        } else {
            note(label)
        }
    }

    private var photosSection: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            heading(photos.count == 1 ? "Photo" : "Photos")
            ForEach(photos) { image in
                ArticleCreditLine(image: image, color: Theme.kitSoft)
            }
        }
    }
}

// MARK: - Full-screen photo

/// A photo on black, pinch to zoom (to `Tuning.articleImageMaxZoom`), drag to pan when
/// zoomed, double tap to zoom in or out, with its credit beneath and a close button.
struct ArticleImageViewer: View {
    let image: ArticleImage
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var scale: CGFloat = 1
    @State private var loadedURL: String?
    @State private var settledScale: CGFloat = 1
    @State private var offset: CGSize = .zero
    @State private var settledOffset: CGSize = .zero

    private var maxZoom: CGFloat { CGFloat(Tuning.articleImageMaxZoom) }

    var body: some View {
        ZStack {
            MagazineColor.viewerGround.ignoresSafeArea()
            ArticlePhoto(image: image, contentMode: .fit) { loadedURL = $0 }
                .scaleEffect(scale)
                .offset(offset)
                .gesture(magnify.simultaneously(with: pan))
                .onTapGesture(count: 2) { toggleZoom() }
                .accessibilityLabel(image.spokenDescription)
                .accessibilityAddTraits(.isImage)
                .accessibilityZoomAction { action in
                    zoom(to: action.direction == .zoomIn ? min(scale * 1.5, maxZoom) : max(scale / 1.5, 1))
                }
            chrome
        }
        .statusBarHidden()
    }

    private var chrome: some View {
        VStack {
            HStack {
                Spacer()
                GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") { dismiss() }
            }
            .padding(.horizontal, Space.lg)
            .padding(.top, Space.sm)
            Spacer()
            if loadedURL == image.url {
                ArticleCreditLine(image: image, alignment: .center, color: MagazineColor.onPhoto.opacity(0.8))
                .frame(maxWidth: .infinity)
                .padding(.horizontal, Space.xl)
                .padding(.bottom, Space.lg)
            }
        }
    }

    private var magnify: some Gesture {
        MagnifyGesture()
            .onChanged { value in scale = min(max(settledScale * value.magnification, 1), maxZoom) }
            .onEnded { _ in
                settledScale = scale
                if scale <= 1 { zoom(to: 1) }
            }
    }

    private var pan: some Gesture {
        DragGesture()
            .onChanged { value in
                guard scale > 1 else { return }
                offset = CGSize(width: settledOffset.width + value.translation.width,
                                height: settledOffset.height + value.translation.height)
            }
            .onEnded { _ in settledOffset = offset }
    }

    private func toggleZoom() {
        zoom(to: scale > 1 ? 1 : CGFloat(Tuning.articleImageDoubleTapZoom))
    }

    private func zoom(to target: CGFloat) {
        withAnimation(Theme.motion(.spring(response: 0.3, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
            scale = target
            settledScale = target
            if target <= 1 {
                offset = .zero
                settledOffset = .zero
            }
        }
    }
}

// MARK: - Drop cap layout

/// A paragraph flow whose first subview is a drop cap: the cap sits at the top left and
/// the words beside it are indented until the text has passed its depth, then run the
/// full width. Every word stays its own view (tap to learn, phrase drag).
struct DropCapFlowLayout: Layout {
    /// Space between words, between lines, and between the cap and the text beside it
    /// (`MagazineSpace.wordSpacing`, `.lineSpacing`, `.dropCapGap`).
    let spacing: CGFloat
    let lineSpacing: CGFloat
    let gap: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        let placed = arrange(width: width, subviews: subviews)
        return CGSize(width: proposal.width ?? placed.width, height: placed.height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let placed = arrange(width: bounds.width, subviews: subviews)
        for (index, subview) in subviews.enumerated() where index < placed.points.count {
            let p = placed.points[index]
            subview.place(at: CGPoint(x: bounds.minX + p.x, y: bounds.minY + p.y),
                          proposal: ProposedViewSize(placed.sizes[index]))
        }
    }

    private func arrange(width: CGFloat, subviews: Subviews) -> (points: [CGPoint], sizes: [CGSize], width: CGFloat, height: CGFloat) {
        guard let cap = subviews.first else { return ([], [], 0, 0) }
        let capSize = cap.sizeThatFits(.unspecified)
        let indent = capSize.width + gap
        var points: [CGPoint] = [.zero]
        var sizes: [CGSize] = [capSize]
        var x = indent, y: CGFloat = 0, rowHeight: CGFloat = 0, widest = indent
        for subview in subviews.dropFirst() {
            let size = subview.sizeThatFits(.unspecified)
            let lineStart: CGFloat = y < capSize.height ? indent : 0
            if x > lineStart && x + size.width > width {
                y += rowHeight + lineSpacing
                rowHeight = 0
                x = y < capSize.height ? indent : 0
            }
            points.append(CGPoint(x: x, y: y))
            sizes.append(size)
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            widest = max(widest, x)
        }
        return (points, sizes, widest, max(capSize.height, y + rowHeight))
    }
}

// MARK: - Column

extension View {
    /// The reading column: the text measure, centred, with the page's side margins.
    func articleColumn() -> some View {
        frame(maxWidth: MagazineSpace.measure, alignment: .leading)
            .padding(.horizontal, MagazineSpace.gutter)
            .frame(maxWidth: .infinity)
    }
}

// MARK: - Previews

#if DEBUG
/// Sample articles for the previews: a discover piece with a lead and two inline photos,
/// a news summary with no photo, and a story.
enum ArticlePreviewData {
    static let discover: NewsArticle = {
        var a = NewsArticle(
            id: "preview-discover", title: "Le viaduc de Millau, un pont dans les nuages",
            summary: "Comment une vallée entière a été traversée par le plus haut pont routier du monde.",
            source: "Wikipedia", category: .culture, region: .europe,
            imageUrl: nil, publishedAt: nil, body: longBody, level: .B1)
        a.kind = .discover
        a.images = [
            ArticleImage(url: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/a3/Viaduc_de_Millau.jpg/1280px-Viaduc_de_Millau.jpg",
                         isLead: true, credit: "Jane Doe", creditUrl: "https://commons.wikimedia.org/wiki/File:Viaduc_de_Millau.jpg",
                         alt: "The Millau viaduct above the clouds", width: 1280, height: 853, origin: "wikimedia", license: "cc-by-sa-4.0"),
            ArticleImage(url: "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1b/Millau_pylon.jpg/800px-Millau_pylon.jpg",
                         isLead: false, afterParagraph: 1, credit: "John Roe", creditUrl: nil,
                         alt: "A pylon of the viaduct seen from below", width: 800, height: 1100, origin: "wikimedia", license: "cc-by-4.0"),
            ArticleImage(url: "https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Tarn_valley.jpg/1600px-Tarn_valley.jpg",
                         isLead: false, afterParagraph: 4, credit: "Photo: Ann Lee / Unsplash", creditUrl: "https://unsplash.com/photos/x",
                         alt: "The Tarn valley at dawn", width: 1600, height: 900, origin: "stock", license: "unsplash"),
        ]
        a.sources = [ArticleSourceRef(url: "https://fr.wikipedia.org/wiki/Viaduc_de_Millau", title: "Viaduc de Millau",
                                      host: "fr.wikipedia.org", shareAlike: true)]
        a.shareAlikeNotice = true
        a.simplifiedForLevel = true
        return a
    }()

    static let news: NewsArticle = {
        var a = NewsArticle(
            id: "preview-news", title: "Les trains de nuit reviennent entre Paris et Berlin",
            summary: "", source: "Le Monde", category: .society, region: .europe, imageUrl: nil,
            publishedAt: Date(timeIntervalSince1970: 1_796_000_000),
            body: "Un nouveau train de nuit relie Paris et Berlin depuis lundi. Le voyage dure environ quinze heures et le train part le soir.\n\nLes passagers peuvent dormir dans des cabines ou dans des sièges. Les prix commencent à cinquante euros.\n\nLes compagnies espèrent attirer les voyageurs qui veulent éviter l'avion.",
            url: "https://example.com/train-de-nuit", level: .A2)
        a.okiriSummaryOutlet = "Le Monde"
        return a
    }()

    static let story: NewsArticle = {
        var a = NewsArticle(
            id: "preview-story", title: "La boulangère qui parlait aux oiseaux",
            summary: "Chaque matin, avant le lever du soleil, Margot ouvrait sa fenêtre.",
            source: "Okiri", category: nil, region: nil, imageUrl: nil, publishedAt: nil,
            body: longBody, level: .A2)
        a.kind = .story
        a.images = [ArticleImage(url: "https://images.example.com/bakery.jpg", isLead: true,
                                 credit: "Sam Poe", creditUrl: "https://www.pexels.com/photo/1", alt: "A bakery window at dawn",
                                 width: 1200, height: 800, origin: "stock", license: "pexels")]
        return a
    }()

    static let longBody = """
    Le viaduc de Millau traverse la vallée du Tarn, dans le sud de la France. Il est si haut que, certains matins, la route passe au-dessus des nuages et les voitures semblent voler.

    La construction a commencé en 2001 et a duré un peu plus de trois ans. Des centaines d'ouvriers ont travaillé jour et nuit, même pendant l'hiver, quand le vent soufflait très fort.

    Le pont mesure presque deux kilomètres et demi. Ses sept piliers sont en béton et le plus grand est plus haut que la tour Eiffel.

    Au début, beaucoup d'habitants avaient peur que le pont abîme le paysage de leur vallée tranquille. Aujourd'hui, la plupart des gens du pays disent qu'ils sont fiers de ce géant élégant qui attire des visiteurs du monde entier.

    Avant le viaduc, les vacanciers passaient par le centre de Millau. En été, il fallait parfois des heures pour traverser la ville.

    Maintenant, la circulation est plus fluide. Les commerçants ont dû s'adapter, mais le tourisme a aussi augmenté.

    Le soir, quand le soleil se couche, le pont devient orange puis violet. Les photographes attendent ce moment pendant des heures.
    """
}

#Preview("Discover — lead and two inline photos") {
    NavigationStack { ArticleReaderView(article: ArticlePreviewData.discover) }
        .environment(AppStore.preview)
}

#Preview("News — no photo") {
    NavigationStack { ArticleReaderView(article: ArticlePreviewData.news) }
        .environment(AppStore.preview)
}

#Preview("Story") {
    NavigationStack { ArticleReaderView(article: ArticlePreviewData.story) }
        .environment(AppStore.preview)
}
#endif
