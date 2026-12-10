//
//  SourcePageView.swift
//  Okiri
//
//  Wave 5, source pages: the page a creator's, channel's or outlet's name opens (the card
//  overhaul's `FeedCardActions.onOpenSource`). A thin view over `SourcePageModel`: the header
//  with Follow, "Keep watching from here" when opened from a clip, then the sections the
//  model laid out for this kind of source (a Shorts grid, best moments and episodes,
//  highlights, songs, or articles at the learner's level). Every string is English UI copy
//  or the server's own names and titles. Works signed out.
//
//  Drawn as the native kit's "Creator catalogue" (design/native-kit/references/navigation/
//  profiles.jpg): a cover band, the identity row with a Follow pill, Clips / Originals tabs,
//  and a two-column catalogue on paper.
//

import Foundation
import SwiftUI

/// What opens a source's page.
struct SourcePageRequest: Identifiable {
    let id = UUID()
    let ref: SourceRef
    /// The card it was opened from (its clip offers "Keep watching from here").
    let opening: FeedItem?
    let origin: SourcePageOrigin
    var scope: SourcePageScope = .personal
    /// The host may revalidate the exact source item before opening a previewed or scoped destination.
    var revalidate: (@MainActor (SourcePageDestination) async -> Bool)? = nil
    var searchContext: SourcePageSearchContext? = nil
}

/// Search supplies the context it used to authorize this source, along with its live route ticket.
struct SourcePageSearchContext {
    let language: FeedLanguage
    let level: CEFRLevel
    let nativeCode: String?
    let countryCode: String?
    let installId: String
    let isCurrent: @MainActor @Sendable () -> Bool
}

enum SourcePageDestination {
    case video(videoId: String, startAt: Double?)
    case article(FeedItem)
}

/// Presents a source's page over a screen.
struct SourcePagePresentation: ViewModifier {
    @Binding var request: SourcePageRequest?
    var model: FeedModel? = nil
    let store: AppStore
    var sources: (any SourcePageSources)? = nil

    func body(content: Content) -> some View {
        content.fullScreenCover(item: $request) { r in
            SourcePageView(request: r, model: model,
                           sources: sources ?? LiveSourcePageSources(routeIsCurrent: r.searchContext?.isCurrent),
                           isPresented: { request?.id == r.id }, onClose: { request = nil })
                .environment(store)
        }
    }
}

private struct SourceWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
    let window: ClipWindow?
}

private struct SourceArticleRequest: Identifiable {
    var id: String { item.id }
    let item: FeedItem
    let article: NewsArticle
}

private enum PageLayout {
    /// The cover band at the top of the page, from the screen's top edge.
    static let coverHeight: CGFloat = 178
    /// The cover's scrim: black at 31% fading to clear by 45% of its height.
    static let coverScrimOpacity: Double = 0.31
    static let coverScrimEnd: CGFloat = 0.45
    static let backGlyph: CGFloat = 17
    static let backBacking: CGFloat = 34
    static let backLeading: CGFloat = 6
    static let identityMinHeight: CGFloat = 74
    static let identitySpacing: CGFloat = 9
    static let avatar: CGFloat = 46
    static let followHeight: CGFloat = 32
    static let followPadding: CGFloat = 10
    static let followGlyph: CGFloat = 10
    static let bioMaxWidth: CGFloat = 325
    static let bioBottom: CGFloat = 8
    static let tabSpacing: CGFloat = 21
    /// The kit draws the tab row 37 pt tall; it keeps the 44 pt hit target here.
    static let tabHeight: CGFloat = 44
    static let tabBottom: CGFloat = 10
    static let tabUnderline: CGFloat = 2
    static let gridColumnSpacing: CGFloat = 10
    static let gridRowSpacing: CGFloat = 15
    static let cellSpacing: CGFloat = 3
    static let thumbHeight: CGFloat = 134
    static let thumbRadius: CGFloat = 5
    static let badgeBottom: CGFloat = 6
    static let badgeTrailing: CGFloat = 5
    static let badgeRadius: CGFloat = 3
    static let badgeOpacity: Double = 0.67
    static let momentWidth: CGFloat = 165
    static let articleRowMin: CGFloat = 65
    static let articleThumb: CGFloat = 46
    static let articleThumbRadius: CGFloat = 6
    static let primaryHeight: CGFloat = 48
    static let primaryRadius: CGFloat = 11
    static let sectionGap: CGFloat = 22
    static let saveBacking: CGFloat = 32
    static let emptyPadding: CGFloat = 15
}

/// The page's primary action ("Keep watching from here"): a full-width teal button.
private struct SourcePrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .kitSans(15, weight: .semibold)
            .multilineTextAlignment(.center)
            .foregroundStyle(Theme.kitMenuPaper)
            .padding(.horizontal, Space.lg)
            .frame(maxWidth: .infinity, minHeight: PageLayout.primaryHeight)
            .background(Theme.kitTeal, in: RoundedRectangle(cornerRadius: PageLayout.primaryRadius, style: .continuous))
            .opacity(configuration.isPressed ? 0.78 : 1)
    }
}

/// "Try again" and "Refresh list": a capsule outlined in ink.
private struct SourceOutlineButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .kitSans(13, weight: .semibold)
            .multilineTextAlignment(.center)
            .foregroundStyle(Theme.kitInk)
            .padding(.horizontal, Space.lg)
            .frame(minHeight: Theme.minimumHitTarget)
            .overlay(Capsule().strokeBorder(Theme.kitInk, lineWidth: KitMetrics.rule))
            .contentShape(Capsule())
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

/// "Show more": a quiet teal text button.
private struct SourceTextButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .kitSans(14, weight: .semibold)
            .multilineTextAlignment(.center)
            .foregroundStyle(Theme.kitTeal)
            .padding(.horizontal, Space.sm)
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

/// Follow as a pill: filled ink while not following, outlined once following.
private struct SourceFollowButtonStyle: ButtonStyle {
    let following: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(following ? Theme.kitInk : Theme.kitPaper)
            .padding(.horizontal, PageLayout.followPadding)
            .frame(minHeight: PageLayout.followHeight)
            .background { pill }
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
            .opacity(configuration.isPressed ? 0.7 : 1)
    }

    @ViewBuilder
    private var pill: some View {
        if following {
            Capsule().strokeBorder(Theme.kitInk, lineWidth: KitMetrics.rule)
        } else {
            Capsule().fill(Theme.kitInk)
        }
    }
}

/// One video in the catalogue grid or the moments strip: the thumbnail with its badges, the
/// title and a meta line. Every string comes from the page model.
private struct SourceCellLabel: View {
    let thumbnailURL: URL?
    /// False under the DEBUG fixture, which never loads network artwork.
    let loadsImage: Bool
    let badge: String?
    let reverse: String?
    let title: String
    let meta: String?
    let preparing: Bool
    var unboundedTitle = false

    var body: some View {
        VStack(alignment: .leading, spacing: PageLayout.cellSpacing) {
            thumb
            Text(title)
                .kitSans(15, weight: .semibold, tight: true)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(unboundedTitle ? nil : 2)
                .multilineTextAlignment(.leading)
                .padding(.top, 2)
            if let meta {
                Text(meta)
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(unboundedTitle ? nil : 2)
                    .multilineTextAlignment(.leading)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }

    private var thumb: some View {
        Theme.kitFill
            .frame(maxWidth: .infinity)
            .frame(height: PageLayout.thumbHeight)
            .overlay { artwork }
            .clipShape(RoundedRectangle(cornerRadius: PageLayout.thumbRadius, style: .continuous))
            .overlay(alignment: .bottomTrailing) { badgeView }
            .overlay(alignment: .bottomLeading) { reverseView }
            .overlay { progress }
    }

    @ViewBuilder
    private var artwork: some View {
        if loadsImage {
            AsyncImage(url: thumbnailURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Theme.kitFill
            }
            .accessibilityHidden(true)
        }
    }

    @ViewBuilder
    private var badgeView: some View {
        if let badge {
            Text(badge)
                .kitSans(10, weight: .semibold)
                .foregroundStyle(.white)
                .padding(.vertical, 2)
                .padding(.horizontal, 4)
                .background(Color.black.opacity(PageLayout.badgeOpacity),
                            in: RoundedRectangle(cornerRadius: PageLayout.badgeRadius, style: .continuous))
                .padding(.bottom, PageLayout.badgeBottom)
                .padding(.trailing, PageLayout.badgeTrailing)
        }
    }

    @ViewBuilder
    private var reverseView: some View {
        if let reverse {
            Text(reverse)
                .kitSans(10, weight: .heavy)
                .foregroundStyle(.white)
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .background(Capsule().fill(Theme.kitForest))
                .padding(.bottom, PageLayout.badgeBottom)
                .padding(.leading, PageLayout.badgeTrailing)
        }
    }

    @ViewBuilder
    private var progress: some View {
        if preparing { ProgressView().tint(.white) }
    }
}

/// One article of a publisher's page: a rule, an optional square photo (with its credit while
/// it shows), the headline, the detail line and a chevron.
private struct SourceArticleRow: View {
    let item: FeedItem
    let detail: String
    @State private var displayedPhotoURL: String?

    var body: some View {
        VStack(spacing: 0) {
            KitRule()
            HStack(spacing: Space.md) {
                photo
                words
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.kitSoft)
                    .accessibilityHidden(true)
            }
            .padding(.vertical, Space.sm)
            .frame(minHeight: PageLayout.articleRowMin)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }

    @ViewBuilder
    private var photo: some View {
        let cover = FeedCardCover.of(item)
        if case .image = cover {
            Color.clear
                .frame(width: PageLayout.articleThumb, height: PageLayout.articleThumb)
                .overlay { FeedArticleCover(cover: cover, displayedPhotoURL: $displayedPhotoURL) }
                .clipShape(RoundedRectangle(cornerRadius: PageLayout.articleThumbRadius, style: .continuous))
                .accessibilityHidden(true)
        }
    }

    private var words: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(item.title)
                .kitSans(15, weight: .semibold, tight: true)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.leading)
                .lineLimit(2)
            if let native = item.nativeHeadline {
                Text(native)
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(2)
            }
            Text(detail)
                .kitSans(12)
                .foregroundStyle(Theme.kitSoft)
            if let credit = photoCredit {
                Text(credit)
                    .kitSans(11)
                    .foregroundStyle(Theme.kitSoft)
            }
        }
    }

    private var photoCredit: String? {
        guard case .image(let url) = FeedCardCover.of(item), displayedPhotoURL == url else { return nil }
        return item.newsCredit?.imageCreditLine ?? item.article?.imageCredit
    }
}

struct SourcePageView: View {
    let request: SourcePageRequest
    let model: FeedModel?
    var sources: any SourcePageSources = LiveSourcePageSources()
    var isPresented: () -> Bool = { true }
    let onClose: () -> Void

    @Environment(AppStore.self) private var store
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var phase: Phase = .loading
    @State private var appendPhase: AppendPhase = .idle
    @State private var activeContext: Context?
    @State private var visibleSection: String?
    @State private var selectedTab: CatalogueTab = .clips
    @State private var tabPositions: [CatalogueTab: String] = [:]
    @State private var followProblem: String?
    @State private var generation = UUID()
    @State private var closed = false
    @State private var watch: SourceWatchRequest?
    @State private var article: SourceArticleRequest?
    @State private var rewrites = NewsRewriteClient()
    @State private var preparing: String?
    @State private var openingContent = false
    @State private var itemUnavailable = false
    @State private var savingVideo = false
    @State private var saveMessage: String?
    @State private var opened = false

    private enum Phase {
        case loading
        case page(SourcePageModel)
        case message(String, retry: Bool)
    }

    private enum AppendPhase {
        case idle
        case loading
        case failed(SourcePageQuery)
        case refresh
    }

    private enum CatalogueTab: String, CaseIterable {
        case clips = "Clips"
        case originals = "Originals"

        func includes(_ section: SourcePageSection) -> Bool {
            switch section.style {
            case .grid, .moments: return self == .clips
            case .episodes, .articles: return self == .originals
            }
        }
    }

    private struct Context: Hashable {
        let requestID: UUID
        let query: SourcePageQuery
        let targetLanguage: String
        let allowsReverse: Bool
        let installId: String
        let owner: String?
        let activation: LearnerActivation
    }

    private var language: FeedLanguage { request.searchContext?.language ?? model?.language ?? store.currentTargetLanguage }

    private var context: Context {
        let search = request.searchContext
        var query = model?.sourcePageQuery(for: request.ref) ?? SourcePageQuery(
            ref: request.ref, languageCode: language.code, level: search?.level ?? store.learnerLevel,
            nativeCode: search?.nativeCode, countryCode: search?.countryCode
        )
        query.pageVersion = SourcePageWire.incrementalVersion
        query.scope = request.scope
        return Context(requestID: request.id, query: query, targetLanguage: store.currentTargetLanguage.code,
                       allowsReverse: model?.sourcePageAllowsReverse ?? RemoteConfigState.current.isOn(.reverseVideos),
                       installId: search?.installId ?? model?.sourcePageInstallId ?? store.telemetry.installId,
                       owner: store.lastSignedInUserId, activation: store.learnerActivation)
    }

    private var hostIsCurrent: Bool {
        guard !closed, isPresented() else { return false }
        if let activeContext,
           activeContext.owner != store.lastSignedInUserId || activeContext.activation != store.learnerActivation {
            return false
        }
        if let search = request.searchContext {
            return model == nil && (request.origin == .search || request.origin == .library) && request.scope == .personal
                && store.currentTargetLanguage.code == search.language.code && store.learnerLevel == search.level
                && (search.nativeCode == nil || search.nativeCode == store.currentLanguagePair.native.code)
                && search.isCurrent()
        }
        return model != nil
    }

    private var isFixture: Bool {
#if DEBUG
        SourcePageSearchFixture.isInjected(sources)
#else
        false
#endif
    }

    var body: some View {
        NavigationStack {
            pageSurface
                .navigationTitle(request.ref.name)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar(.hidden, for: .navigationBar)
        }
        .task(id: context) { [context] in await load(context) }
        .onChange(of: hostIsCurrent) { _, current in
            if !current {
                watch = nil
                article = nil
                itemUnavailable = false
            }
        }
        .alert("Item unavailable", isPresented: $itemUnavailable) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This item can’t be opened right now. Pick another item or try again later.")
        }
        .alert("Library", isPresented: Binding(
            get: { saveMessage != nil },
            set: { if !$0 { saveMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(saveMessage ?? "")
        }
        .fullScreenCover(item: $watch) { w in
#if DEBUG
            let player = isFixture
                ? WatchPlayerView(sourcePageFixtureVideo: w.video, startAt: w.startAt)
                : WatchPlayerView(video: w.video, startAt: w.startAt, window: w.window)
#else
            let player = WatchPlayerView(video: w.video, startAt: w.startAt, window: w.window)
#endif
            player.environment(store)
        }
        .fullScreenCover(item: $article) { a in
            NavigationStack {
                ArticleReaderView(article: a.article, feedModel: model, sourceItem: a.item)
            }
            .environment(store)
        }
    }

    /// The paper page. The light scheme is set here, inside the stack, so the player and reader
    /// covers presented from `body` keep the scheme they had before.
    private var pageSurface: some View {
        ZStack(alignment: .topLeading) {
            Theme.kitPaper.ignoresSafeArea()
            stateView
            closeButton
        }
        .foregroundStyle(Theme.kitInk)
        .environment(\.colorScheme, .light)
    }

    @ViewBuilder
    private var stateView: some View {
        if !hostIsCurrent {
            statusPage { unavailableView("This source page isn't available here.", retry: false) }
        } else if activeContext == context {
            content
        } else {
            statusPage { pageLoading }
        }
    }

    /// Back to where the page was opened from: a white chevron over the cover, inside the safe area.
    private var closeButton: some View {
        Button(action: close) {
            Image(systemName: "chevron.left")
                .font(.system(size: PageLayout.backGlyph, weight: .semibold))
                .foregroundStyle(.white)
                .shadow(color: .black.opacity(0.45), radius: 2, y: 1)
                .frame(width: PageLayout.backBacking, height: PageLayout.backBacking)
                // A soft disc keeps the chevron legible once the cover has scrolled away.
                .background(Circle().fill(Color.black.opacity(0.2)))
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Close")
        .keyboardShortcut(.cancelAction)
        .padding(.leading, PageLayout.backLeading)
    }

    /// The cover band over a loading or unavailable page.
    private func statusPage<Inner: View>(@ViewBuilder _ inner: () -> Inner) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            cover(nil)
            inner()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .ignoresSafeArea(edges: .top)
    }

    private var pageLoading: some View {
        loadingIndicator("Loading the page")
            .frame(maxWidth: .infinity)
            .padding(.top, Space.xxl)
    }

    @ViewBuilder
    private var content: some View {
        switch phase {
        case .loading:
            statusPage { pageLoading }
        case .message(let text, let retry):
            statusPage { unavailableView(text, retry: retry) }
        case .page(let page):
            pageScroll(page)
        }
    }

    private func pageScroll(_ page: SourcePageModel) -> some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                header(page)
                if let resume = page.resume {
                    resumeBlock(resume, page: page)
                        .padding(.horizontal, KitMetrics.pageMargin)
                        .padding(.bottom, Space.lg)
                }
                if let text = page.notice {
                    noticeText(text)
                        .padding(.horizontal, KitMetrics.pageMargin)
                        .padding(.bottom, Space.md)
                }
                catalogue(page)
                moreRow(page)
                    .padding(.horizontal, KitMetrics.pageMargin)
            }
            .scrollTargetLayout()
            .padding(.bottom, Space.section)
        }
        .scrollPosition(id: $visibleSection)
        .accessibilityIdentifier("discovery-source-page")
        .ignoresSafeArea(edges: .top)
    }

    @ViewBuilder
    private func catalogue(_ page: SourcePageModel) -> some View {
        let tabs = CatalogueTab.allCases.filter { tab in page.sections.contains(where: tab.includes) }
        if tabs.count > 1 {
            catalogueTabs(tabs)
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.bottom, PageLayout.tabBottom)
                .id("catalogue-tabs")
        }
        let sections = tabs.count > 1 ? page.sections.filter(selectedTab.includes) : page.sections
        ForEach(sections) { section in
            sectionView(section, page: page)
                .padding(.bottom, PageLayout.sectionGap)
                .id(section.id)
        }
    }

    // MARK: Tabs

    private func catalogueTabs(_ tabs: [CatalogueTab]) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: PageLayout.tabSpacing) {
                ForEach(tabs, id: \.self) { tab in
                    tabButton(tab)
                }
            }
        }
        .background(alignment: .bottom) { KitRule() }
    }

    private func tabButton(_ tab: CatalogueTab) -> some View {
        let selected = selectedTab == tab
        return Button {
            select(tab)
        } label: {
            Text(tab.rawValue)
                .kitSans(13, weight: selected ? .semibold : .regular)
                .foregroundStyle(selected ? Theme.kitInk : Theme.kitSoft)
                .frame(minHeight: PageLayout.tabHeight)
                .overlay(alignment: .bottom) { tabUnderline(selected) }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    @ViewBuilder
    private func tabUnderline(_ selected: Bool) -> some View {
        if selected {
            Rectangle()
                .fill(Theme.kitAmber)
                .frame(height: PageLayout.tabUnderline)
                .accessibilityHidden(true)
        }
    }

    private func select(_ tab: CatalogueTab) {
        guard tab != selectedTab else { return }
        tabPositions[selectedTab] = visibleSection
        selectedTab = tab
        visibleSection = tabPositions[tab] ?? "catalogue-tabs"
    }

    // MARK: Header

    private func header(_ page: SourcePageModel) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            cover(coverArtwork(page))
            VStack(alignment: .leading, spacing: 0) {
                identityRow(page)
                headerDetails(page.header)
                if let followProblem {
                    noticeText(followProblem)
                        .padding(.bottom, Space.sm)
                }
            }
            .padding(.horizontal, KitMetrics.pageMargin)
            .padding(.bottom, Space.sm)
        }
    }

    /// The cover's picture: a channel's first item thumbnail, blown up; none for other sources.
    private func coverArtwork(_ page: SourcePageModel) -> URL? {
        guard page.ref.kind == .video, !isFixture else { return nil }
        return page.allEntries.lazy.compactMap(\.thumbnailURL).first
    }

    private func cover(_ artwork: URL?) -> some View {
        Theme.kitForest
            .frame(maxWidth: .infinity)
            .frame(height: PageLayout.coverHeight)
            .overlay { coverImage(artwork) }
            .overlay { coverScrim }
            .clipped()
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private func coverImage(_ url: URL?) -> some View {
        if let url {
            AsyncImage(url: url) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Theme.kitForest
            }
        }
    }

    private var coverScrim: some View {
        LinearGradient(
            stops: [.init(color: Color.black.opacity(PageLayout.coverScrimOpacity), location: 0),
                    .init(color: .clear, location: PageLayout.coverScrimEnd)],
            startPoint: .top, endPoint: .bottom)
    }

    private func identityRow(_ page: SourcePageModel) -> some View {
        let h = page.header
        return HStack(alignment: .center, spacing: PageLayout.identitySpacing) {
            avatar(h)
            VStack(alignment: .leading, spacing: 3) {
                Text(h.name)
                    .kitSans(24, weight: .semibold, tight: true)
                    .foregroundStyle(Theme.kitInk)
                    .lineLimit(typeSize.isAccessibilitySize ? nil : 2)
                    .accessibilityAddTraits(.isHeader)
                Text(secondaryLine(h))
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
            }
            Spacer(minLength: 0)
            if page.eligibleFollowHandle != nil {
                followButton(page)
            }
        }
        .frame(minHeight: PageLayout.identityMinHeight)
    }

    /// Under the name: the platform, and the follower count when the server gave one.
    private func secondaryLine(_ h: SourcePageHeader) -> String {
        [h.platformLabel, h.followersText].compactMap { $0 }.joined(separator: " · ")
    }

    @ViewBuilder
    private func headerDetails(_ h: SourcePageHeader) -> some View {
        if let description = h.description {
            Text(description)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(3)
                .frame(maxWidth: PageLayout.bioMaxWidth, alignment: .leading)
                .padding(.bottom, PageLayout.bioBottom)
        }
        let facts = [h.coversText, h.levelText].compactMap { $0 }
        if !facts.isEmpty {
            Text(facts.joined(separator: " · "))
                .kitSans(12)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.bottom, PageLayout.bioBottom)
        }
    }

    private func followButton(_ page: SourcePageModel) -> some View {
        let following = isFollowing(page)
        let name = page.header.name
        return Button {
            Haptics.select()
            toggleFollow(page)
        } label: {
            followLabel(following)
        }
        .buttonStyle(SourceFollowButtonStyle(following: following))
        .fixedSize()
        .accessibilityLabel(following ? "Unfollow \(name)" : "Follow \(name)")
    }

    private func followLabel(_ following: Bool) -> some View {
        HStack(spacing: 4) {
            if !following {
                Image(systemName: "plus")
                    .font(.system(size: PageLayout.followGlyph, weight: .bold))
            }
            Text(following ? "Following" : "Follow")
                .kitSans(12, weight: .semibold)
        }
    }

    private func isFollowing(_ page: SourcePageModel) -> Bool {
        guard let handle = page.eligibleFollowHandle else { return false }
        return model?.isFollowingSource(page) ?? store.follows.isFollowing(handle, language: language.code)
    }

    private func toggleFollow(_ page: SourcePageModel) {
        guard hostIsCurrent, activeContext == context, request.scope == .personal, mayOpenContent,
              let handle = page.eligibleFollowHandle else { return }
        followProblem = nil
        if let model {
            if let outcome = model.toggleFollowSource(page, opening: request.opening) { showFollowProblem(outcome) }
            return
        }
        let code = language.code
        let following = !store.follows.isFollowing(handle, language: code)
        let changed: Bool
        if following {
            let result = store.follows.follow(handle, language: code)
            showFollowProblem(result)
            changed = result == .followed
        } else {
            changed = store.follows.unfollow(handle, language: code)
        }
        if changed {
            store.telemetry.record(
                TelemetryEvents.follow(following, kind: handle.kind.rawValue, ref: handle.ref,
                                       surface: FollowSurface.sourcePage.rawValue),
                language: code
            )
        }
    }

    private func showFollowProblem(_ outcome: FollowOutcome) {
        switch outcome {
        case .limitReached: followProblem = "Your Following list is full."
        case .invalid: followProblem = "This source can’t be followed right now."
        default: break
        }
    }

    @ViewBuilder
    private func avatar(_ h: SourcePageHeader) -> some View {
        if let url = h.pictureURL {
            AsyncImage(url: url) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                monogram(h)
            }
            .frame(width: PageLayout.avatar, height: PageLayout.avatar)
            .clipShape(Circle())
            .accessibilityHidden(true)
        } else {
            monogram(h)
        }
    }

    /// The first letter of the source's name in italic serif on clay.
    private func monogram(_ h: SourcePageHeader) -> some View {
        Text(String(h.monogram.prefix(1)))
            .kitDisplay(26, italic: true)
            .foregroundStyle(Theme.kitCream)
            .minimumScaleFactor(0.5)
            .lineLimit(1)
            .frame(width: PageLayout.avatar, height: PageLayout.avatar)
            .background(Circle().fill(Theme.kitClay))
            .accessibilityHidden(true)
    }

    private func noticeText(_ text: String) -> some View {
        Text(text)
            .kitSans(13)
            .foregroundStyle(Theme.kitSoft)
            .fixedSize(horizontal: false, vertical: true)
    }

    private func emptyText(_ text: String) -> some View {
        Text(text)
            .kitSans(12)
            .foregroundStyle(Theme.kitSoft)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.vertical, PageLayout.emptyPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func unavailableView(_ text: String, retry: Bool) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(systemName: "rectangle.stack.badge.minus")
                .font(.system(size: 23, weight: .semibold))
                .foregroundStyle(Theme.kitSoft)
                .accessibilityHidden(true)
            Text("Source unavailable")
                .kitSans(24, weight: .semibold, tight: true)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
                .padding(.top, Space.md)
                .padding(.bottom, 5)
            Text(text)
                .kitSans(15)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.bottom, Space.lg)
            if retry {
                Button("Try again") {
                    Task { await load(context) }
                }
                .buttonStyle(SourceOutlineButtonStyle())
            }
        }
        .padding(.vertical, Space.xxl)
        .padding(.horizontal, Space.xl)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Keep watching

    private func resumeBlock(_ resume: SourcePageResume, page: SourcePageModel) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(resume.heading)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .lineLimit(2)
            Button {
                play(page.playTarget(for: resume))
            } label: {
                Label(resume.action, systemImage: "play.fill")
            }
            .buttonStyle(SourcePrimaryButtonStyle())
        }
    }

    // MARK: Sections

    private func sectionView(_ section: SourcePageSection, page: SourcePageModel) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(section.title)
                .kitSans(15, weight: .semibold, tight: true)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
                .padding(.horizontal, KitMetrics.pageMargin)
            sectionBody(section, page: page)
        }
    }

    @ViewBuilder
    private func sectionBody(_ section: SourcePageSection, page: SourcePageModel) -> some View {
        switch section.style {
        case .grid, .episodes:
            entryGrid(section.entries, style: section.style, page: page)
                .padding(.horizontal, KitMetrics.pageMargin)
        case .moments:
            momentStrip(section.moments, page: page)
        case .articles:
            VStack(spacing: 0) {
                ForEach(section.articles, id: \.id) { item in
                    articleRow(item)
                }
            }
            .padding(.horizontal, KitMetrics.pageMargin)
        }
    }

    private var gridColumns: [GridItem] {
        let item = GridItem(.flexible(), spacing: PageLayout.gridColumnSpacing, alignment: .top)
        return Array(repeating: item, count: typeSize.isAccessibilitySize ? 1 : 2)
    }

    private func entryGrid(_ entries: [SourcePageEntry], style: SourcePageSection.Style,
                           page: SourcePageModel) -> some View {
        LazyVGrid(columns: gridColumns, alignment: .leading, spacing: PageLayout.gridRowSpacing) {
            ForEach(entries) { entry in
                if style == .grid {
                    shortTile(entry, page: page)
                } else {
                    episodeTile(entry, page: page)
                }
            }
        }
    }

    private func momentStrip(_ moments: [SourcePageMoment], page: SourcePageModel) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .top, spacing: PageLayout.gridColumnSpacing) {
                ForEach(moments) { moment in
                    momentCard(moment, page: page)
                }
            }
            .padding(.horizontal, KitMetrics.pageMargin)
        }
        .accessibilityIdentifier("discovery-source-moments")
    }

    private var reverseText: String {
        SourcePageText.reverseBadge(native: context.query.nativeCode ?? store.currentLanguagePair.native.code,
                                    target: language.code)
    }

    /// A full video's cell: its length, and its level, moments and (podcasts) topic underneath.
    private func entryLabel(_ entry: SourcePageEntry, page: SourcePageModel) -> some View {
        SourceCellLabel(thumbnailURL: entry.thumbnailURL, loadsImage: !isFixture,
                        badge: entry.durationSeconds > 0 ? SourcePageText.duration(entry.durationSeconds) : nil,
                        reverse: entry.reverse ? reverseText : nil, title: entry.title,
                        meta: entryMeta(entry, page: page), preparing: preparing == entry.videoId,
                        unboundedTitle: typeSize.isAccessibilitySize)
    }

    private func entryMeta(_ entry: SourcePageEntry, page: SourcePageModel) -> String? {
        var parts: [String] = []
        if let level = SourcePageText.level(of: entry) { parts.append(level) }
        if let moments = SourcePageText.moments(entry.moments.count) { parts.append(moments) }
        if page.layout == .podcast, let topic = entry.topic { parts.append(topic.label) }
        return parts.isEmpty ? nil : parts.joined(separator: " · ")
    }

    private func shortTile(_ entry: SourcePageEntry, page: SourcePageModel) -> some View {
        let target = page.originalTarget(for: entry)
        return Button { play(target) } label: {
            entryLabel(entry, page: page)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("discovery-source-entry-\(entry.videoId)")
        .accessibilityLabel(entry.title)
        .accessibilityValue(SourcePageText.level(of: entry) ?? "")
        .overlay(alignment: .topTrailing) { saveVideoButton(target, page: page) }
    }

    private func episodeTile(_ entry: SourcePageEntry, page: SourcePageModel) -> some View {
        let target = page.originalTarget(for: entry)
        return Button { play(target) } label: {
            entryLabel(entry, page: page)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("discovery-source-entry-\(entry.videoId)")
        .overlay(alignment: .topTrailing) { saveVideoButton(target, page: page) }
    }

    /// A moment's cell: the window's length, and "Clip · start–end" with its level underneath.
    private func momentLabel(_ moment: SourcePageMoment) -> some View {
        let window = moment.moment
        var parts = ["Clip · \(SourcePageText.at(window.start))–\(SourcePageText.at(window.end))"]
        if let level = window.level { parts.append("≈ \(level.rawValue)") }
        return SourceCellLabel(thumbnailURL: moment.entry.thumbnailURL, loadsImage: !isFixture,
                               badge: SourcePageText.at(max(0, window.end - window.start)), reverse: nil,
                               title: moment.entry.title, meta: parts.joined(separator: " · "),
                               preparing: preparing == moment.entry.videoId,
                               unboundedTitle: typeSize.isAccessibilitySize)
            .frame(width: PageLayout.momentWidth)
    }

    private func momentCard(_ moment: SourcePageMoment, page: SourcePageModel) -> some View {
        let target = page.playTarget(for: moment)
        return Button { play(target) } label: {
            momentLabel(moment)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("discovery-source-moment-\(moment.entry.videoId)-\(moment.moment.start)")
        .overlay(alignment: .topTrailing) { saveVideoButton(target, page: page) }
    }

    private func offersVideoSave(_ target: SourcePlayTarget, page: SourcePageModel) -> Bool {
        !isFixture && request.scope == .personal && page.usesIncrementalContract && !target.needsFirstPlay
    }

    @ViewBuilder
    private func saveVideoButton(_ target: SourcePlayTarget, page: SourcePageModel) -> some View {
        if offersVideoSave(target, page: page) {
            let access = store.personalLibraryAccess
            let saved = store.isSourceVideoSaved(target, source: page.ref, access: access)
            Button {
                saveVideo(target, page: page, access: access)
            } label: {
                Image(systemName: saved ? "bookmark.fill" : "bookmark")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.kitInk)
                    .frame(width: PageLayout.saveBacking, height: PageLayout.saveBacking)
                    .background(Theme.kitMenuPaper, in: Circle())
                    .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .disabled(saved || savingVideo)
            .accessibilityLabel(saved ? "Saved to Library" : "Save \(target.video.title) to Library")
        }
    }

    private func saveVideo(_ target: SourcePlayTarget, page: SourcePageModel, access: LibraryAccess) {
        let requested = context
        let generation = self.generation
        guard !savingVideo, offersVideoSave(target, page: page), isCurrent(requested, generation: generation),
              access == store.personalLibraryAccess else { return }
        savingVideo = true
        Task {
            let eligible = await isEligible(.video(videoId: target.video.videoId, startAt: target.startAt),
                                            entry: target.entryCheck, in: requested, generation: generation)
            guard isCurrent(requested, generation: generation) else { return }
            savingVideo = false
            guard access == store.personalLibraryAccess else { return }
            if eligible, store.saveSourceVideo(target, source: requested.query.ref, access: access) {
                Haptics.success()
            } else {
                saveMessage = "Couldn’t save this video. Try again when it’s available."
            }
        }
    }

    private func articleRow(_ item: FeedItem) -> some View {
        Button {
            openArticle(item)
        } label: {
            SourceArticleRow(item: item, detail: articleDetail(item))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("discovery-source-article-\(item.id)")
    }

    /// "B1 · Read it in French" (the level only when the item has one).
    private func articleDetail(_ item: FeedItem) -> String {
        let read = "Read it in \(language.displayName)"
        guard let level = item.level else { return read }
        return "\(level.rawValue) · \(read)"
    }

    private func loadingIndicator(_ label: String) -> some View {
        ProgressView()
            .tint(Theme.kitInk)
            .accessibilityLabel(label)
    }

    @ViewBuilder
    private func moreRow(_ page: SourcePageModel) -> some View {
        switch appendPhase {
        case .loading:
            loadingIndicator("Loading more")
                .frame(maxWidth: .infinity, minHeight: Theme.minimumHitTarget)
        case .failed(let query):
            moreButton("Try again", message: "Couldn't load more items.", query: query)
        case .refresh:
            VStack(spacing: Space.sm) {
                noticeText("This listing has changed. Refresh to see the current items.")
                Button("Refresh list") { Task { await load(context) } }
                    .buttonStyle(SourceOutlineButtonStyle())
            }
            .frame(maxWidth: .infinity)
        case .idle:
            idleMoreRow(page)
        }
    }

    @ViewBuilder
    private func idleMoreRow(_ page: SourcePageModel) -> some View {
        let next = page.continuation.nextQuery(from: context.query)
        switch page.continuation {
        case .legacyMore, .more:
            if let next { moreButton("Show more", query: next) }
        case .unavailable:
            if let next { moreButton("Try again", message: "Some items are temporarily unavailable.", query: next) }
        case .end:
            if page.sections.isEmpty, page.notice == nil {
                emptyText("No published items are available at this level.")
            } else if !page.sections.isEmpty, page.notice == nil {
                emptyText("End of list")
            }
        }
    }

    private func moreButton(_ title: String, message: String? = nil, query: SourcePageQuery) -> some View {
        VStack(alignment: .center, spacing: Space.xs) {
            if let message { noticeText(message) }
            Button(title) {
                Task { await loadMore(query) }
            }
            .buttonStyle(SourceTextButtonStyle())
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: Actions

    private func close() {
        closed = true
        onClose()
    }

    private func isCurrent(_ requested: Context, generation: UUID) -> Bool {
        !Task.isCancelled && hostIsCurrent && activeContext == requested
            && context == requested && self.generation == generation
    }

    private func load(_ requested: Context) async {
        guard !Task.isCancelled, hostIsCurrent, requested == context else { return }
        let generation = UUID()
        self.generation = generation
        activeContext = requested
        visibleSection = nil
        selectedTab = .clips
        tabPositions = [:]
        followProblem = nil
        savingVideo = false
        saveMessage = nil
        phase = .loading
        appendPhase = .idle
        preparing = nil
        openingContent = false
        itemUnavailable = false
        watch = nil
        article = nil
        guard requested.query.languageCode == requested.targetLanguage else {
            phase = .message("Reopen the source to see items in your current language.", retry: false)
            return
        }
        let fetch = await sources.page(requested.query, installId: requested.installId)
        guard isCurrent(requested, generation: generation) else { return }
        var layout: SourcePageLayout?
        var resumed = false
        switch fetch {
        case .page(let wire):
            if let page = buildPage(wire, in: requested) {
                selectedTab = page.sections.contains(where: CatalogueTab.clips.includes) ? .clips : .originals
                phase = .page(page)
                layout = page.layout
                resumed = page.resume != nil
            } else {
                phase = .message("This page can't be shown right now.", retry: true)
            }
        case .noPage:
            phase = .message("This source page isn't available here.", retry: false)
        case .invalidCursor:
            phase = .message("This listing has changed. Try again to see the current items.", retry: true)
        case .limited:
            phase = .message("Too many pages opened for now. Try again in a minute.", retry: true)
        case .unavailable:
            phase = .message("This page isn't available right now. Check your connection and try again.", retry: true)
        }
        guard !opened else { return }
        opened = true
        if let model {
            model.openedSourcePage(request.ref, from: request.opening, origin: request.origin, layout: layout, resumed: resumed)
        } else {
            store.telemetry.record(TelemetryEvents.sourcePageOpen(ref: request.ref, origin: request.origin, itemId: nil,
                                                                  layout: layout, resumed: resumed),
                                   language: requested.query.languageCode)
        }
    }

    private func buildPage(_ wire: SourcePageWire, in requested: Context) -> SourcePageModel? {
        // A Search route must have the listing contract that supports exact item revalidation.
        guard request.searchContext == nil || wire.pagination != nil else { return nil }
        return SourcePageModel.build(ref: requested.query.ref, wire: wire, language: language,
                              learnerLevel: requested.query.level, opening: request.opening,
                              allowsReverse: requested.allowsReverse, scope: requested.query.scope)
    }

    private func loadMore(_ query: SourcePageQuery) async {
        let requested = context
        let generation = self.generation
        guard isCurrent(requested, generation: generation), case .page(let current) = phase else { return }
        switch appendPhase {
        case .idle:
            guard query == current.continuation.nextQuery(from: requested.query) else { return }
        case .failed(let retry):
            guard query == retry else { return }
        case .loading, .refresh:
            return
        }
        appendPhase = .loading
        let fetch = await sources.page(query, installId: requested.installId)
        guard isCurrent(requested, generation: generation) else { return }
        if fetch == .noPage || fetch == .invalidCursor {
            appendPhase = .refresh
            return
        }
        guard case .page(let wire) = fetch, let next = buildPage(wire, in: requested) else {
            appendPhase = .failed(query)
            return
        }
        if query.cursor != nil, next.continuation == .unavailable(nil) {
            appendPhase = .refresh
            return
        }
        phase = .page(current.appending(next))
        appendPhase = .idle
    }

    private var mayOpenContent: Bool {
        guard case .page = phase else { return false }
        if case .refresh = appendPhase { return false }
        return request.scope == .personal || request.revalidate != nil
    }

    private func isEligible(_ destination: SourcePageDestination, entry: SourcePageEntryCheck, in requested: Context,
                            generation: UUID) async -> Bool {
        if let revalidate = request.revalidate, !(await revalidate(destination)) { return false }
        guard isCurrent(requested, generation: generation), mayOpenContent, case .page(let page) = phase else {
            return false
        }
        if requested.query.scope == .personal, page.usesIncrementalContract {
            return await sources.entryAvailable(entry, on: requested.query, installId: requested.installId)
        }
        return true
    }

    private func play(_ target: SourcePlayTarget) {
        let requested = context
        let generation = self.generation
        guard !openingContent, mayOpenContent, isCurrent(requested, generation: generation) else { return }
        Haptics.tap()
        openingContent = true
        let videoID = target.video.videoId
        Task {
            guard isCurrent(requested, generation: generation) else { return }
            defer { if isCurrent(requested, generation: generation) { openingContent = false } }
            guard !store.feedTaste.isUnplayable(videoId: videoID) else {
                itemUnavailable = true
                return
            }
            let eligible = await isEligible(.video(videoId: videoID, startAt: target.startAt),
                                            entry: target.entryCheck, in: requested, generation: generation)
            guard isCurrent(requested, generation: generation), mayOpenContent else { return }
            guard eligible else {
                itemUnavailable = true
                return
            }
            if target.needsFirstPlay {
                guard requested.query.scope == .personal, let channel = target.channelId else {
                    itemUnavailable = true
                    return
                }
                preparing = videoID
                let outcome = await sources.firstPlay(videoId: videoID, channelId: channel,
                                                      languageCode: requested.query.languageCode,
                                                      installId: requested.installId)
                guard isCurrent(requested, generation: generation) else { return }
                preparing = nil
                guard outcome.mayPlay else {
                    itemUnavailable = true
                    return
                }
            }
            guard mayOpenContent, !store.feedTaste.isUnplayable(videoId: videoID) else {
                itemUnavailable = true
                return
            }
            watch = SourceWatchRequest(video: target.video, startAt: target.startAt, window: target.moment)
        }
    }

    private func openArticle(_ item: FeedItem) {
        let requested = context
        let generation = self.generation
        guard item.article != nil, !openingContent, mayOpenContent, isCurrent(requested, generation: generation) else { return }
        Haptics.tap()
        openingContent = true
        Task {
            guard isCurrent(requested, generation: generation) else { return }
            defer { if isCurrent(requested, generation: generation) { openingContent = false } }
            let eligible = await isEligible(.article(item), entry: .article(id: item.id),
                                            in: requested, generation: generation)
            guard isCurrent(requested, generation: generation), mayOpenContent else { return }
            guard eligible else {
                itemUnavailable = true
                return
            }
            let readable = requested.query.scope == .personal
                ? await rewrites.readableArticle(for: item, store: store, language: language)
                : item.article
            guard isCurrent(requested, generation: generation), mayOpenContent else { return }
            if let readable {
                article = SourceArticleRequest(item: item, article: readable)
            } else {
                itemUnavailable = true
            }
        }
    }
}
