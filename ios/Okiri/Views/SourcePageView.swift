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

private struct SourceArticleCover: View {
    let item: FeedItem
    @State private var displayedPhotoURL: String?

    var body: some View {
        let cover = FeedCardCover.of(item)
        VStack(alignment: .leading, spacing: 4) {
            Color.clear
                .aspectRatio(2.2, contentMode: .fit)
                .overlay { FeedArticleCover(cover: cover, displayedPhotoURL: $displayedPhotoURL) }
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .accessibilityHidden(true)
            if case .image(let url) = cover, displayedPhotoURL == url,
               let credit = item.newsCredit?.imageCreditLine ?? item.article?.imageCredit {
                Text(credit).scaledFont(11).foregroundStyle(Theme.feedInk.opacity(0.72))
            }
        }
    }
}

private enum PageLayout {
    static let avatar: CGFloat = 76
    static let episodeThumbWidth: CGFloat = 148
    static let momentWidth: CGFloat = 220
    static let radius: CGFloat = 16
    static let gridSpacing: CGFloat = 6
}

private struct SourcePageButtonStyle: ButtonStyle {
    var selected = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .multilineTextAlignment(.center)
            .foregroundStyle(selected ? Theme.feedPaper : Theme.feedForest)
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.sm)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(selected ? Theme.feedForest : Theme.feedPeach, in: Capsule())
            .opacity(configuration.isPressed ? 0.78 : 1)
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
            ZStack {
                Theme.feedPaper.ignoresSafeArea()
                if !hostIsCurrent {
                    noticeText("This source page isn't available here.")
                } else if activeContext == context {
                    content
                } else {
                    loadingIndicator("Loading the page")
                }
            }
            .navigationTitle(request.ref.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.feedPaper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: close) {
                        Image(systemName: "xmark")
                    }
                    .accessibilityLabel("Close")
                    .keyboardShortcut(.cancelAction)
                }
            }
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

    @ViewBuilder
    private var content: some View {
        switch phase {
        case .loading:
            loadingIndicator("Loading the page")
        case .message(let text, let retry):
            VStack(spacing: Space.md) {
                Image(systemName: "rectangle.stack.badge.minus")
                    .font(.system(size: 34, weight: .semibold))
                    .foregroundStyle(Theme.feedInk.opacity(0.72))
                Text(text)
                    .scaledFont(16, weight: .semibold)
                    .foregroundStyle(Theme.feedInk.opacity(0.84))
                    .multilineTextAlignment(.center)
                if retry {
                    Button("Try again") {
                        Task { await load(context) }
                    }
                    .buttonStyle(SourcePageButtonStyle())
                }
            }
            .padding(Space.xl)
        case .page(let page):
            ScrollView {
                LazyVStack(alignment: .leading, spacing: Space.section) {
                    header(page)
                    if let resume = page.resume { resumeCard(resume, page: page) }
                    if let text = page.notice { noticeText(text) }
                    let tabs = CatalogueTab.allCases.filter { tab in page.sections.contains(where: tab.includes) }
                    if tabs.count > 1 { catalogueTabs(tabs).id("catalogue-tabs") }
                    let sections = tabs.count > 1 ? page.sections.filter(selectedTab.includes) : page.sections
                    ForEach(sections) { section in
                        sectionView(section, page: page)
                            .id(section.id)
                    }
                    moreRow(page)
                }
                .scrollTargetLayout()
                .padding(.horizontal, Space.lg)
                .padding(.bottom, Space.section)
            }
            .scrollPosition(id: $visibleSection)
            .accessibilityIdentifier("discovery-source-page")
        }
    }

    private func catalogueTabs(_ tabs: [CatalogueTab]) -> some View {
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Space.xs))
            : AnyLayout(HStackLayout(spacing: Space.sm))
        return layout {
            ForEach(tabs, id: \.self) { tab in
                Button(tab.rawValue) {
                    guard tab != selectedTab else { return }
                    tabPositions[selectedTab] = visibleSection
                    selectedTab = tab
                    visibleSection = tabPositions[tab] ?? "catalogue-tabs"
                }
                .buttonStyle(SourcePageButtonStyle(selected: selectedTab == tab))
                .accessibilityAddTraits(selectedTab == tab ? .isSelected : [])
            }
        }
    }

    // MARK: Header

    private func header(_ page: SourcePageModel) -> some View {
        let h = page.header
        let following = isFollowing(page)
        return VStack(alignment: .leading, spacing: Space.md) {
            if page.ref.kind == .video, !isFixture,
               let artwork = page.allEntries.lazy.compactMap(\.thumbnailURL).first {
                thumbnail(artwork, width: nil, aspect: 2.4)
            }
            HStack(alignment: .center, spacing: Space.md) {
                avatar(h)
                VStack(alignment: .leading, spacing: 3) {
                    Text(h.name)
                        .scaledFont(22, weight: .heavy)
                        .foregroundStyle(Theme.feedInk)
                        .lineLimit(2)
                    Text(h.platformLabel)
                        .scaledFont(14, weight: .semibold)
                        .foregroundStyle(Theme.feedInk.opacity(0.84))
                    if let followers = h.followersText {
                        Text(followers)
                            .scaledFont(13)
                            .foregroundStyle(Theme.feedInk.opacity(0.72))
                    }
                }
                Spacer(minLength: 0)
            }
            if let covers = h.coversText {
                Text(covers)
                    .scaledFont(15)
                    .foregroundStyle(Theme.feedInk.opacity(0.84))
            }
            let actions = typeSize.isAccessibilitySize
                ? AnyLayout(VStackLayout(alignment: .leading, spacing: Space.xs))
                : AnyLayout(HStackLayout(spacing: Space.sm))
            actions {
                if let level = h.levelText { chip(level, symbol: "chart.bar.fill") }
                if !typeSize.isAccessibilitySize { Spacer(minLength: 0) }
                if page.eligibleFollowHandle != nil {
                    Button {
                        Haptics.select()
                        toggleFollow(page)
                    } label: {
                        Text(following ? "Following" : "Follow")
                    }
                    .buttonStyle(SourcePageButtonStyle(selected: following))
                    .accessibilityLabel(following ? "Unfollow \(h.name)" : "Follow \(h.name)")
                }
            }
            if let description = h.description {
                Text(description)
                    .scaledFont(14)
                    .foregroundStyle(Theme.feedInk.opacity(0.72))
                    .lineLimit(3)
            }
            if let followProblem { noticeText(followProblem) }
        }
        .padding(.top, Space.md)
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

    private func monogram(_ h: SourcePageHeader) -> some View {
        Text(h.monogram)
            .font(.system(size: PageLayout.avatar * 0.4, weight: .heavy, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: PageLayout.avatar, height: PageLayout.avatar)
            .background(Circle().fill(Theme.feedForest))
            .accessibilityHidden(true)
    }

    private func chip(_ text: String, symbol: String) -> some View {
        Label(text, systemImage: symbol)
            .scaledFont(13, weight: .bold)
            .foregroundStyle(Theme.feedInk)
            .padding(.horizontal, Space.md)
            .padding(.vertical, 6)
            .background(Theme.feedPeach, in: Capsule())
    }

    private func noticeText(_ text: String) -> some View {
        Text(text)
            .scaledFont(14)
            .foregroundStyle(Theme.feedInk.opacity(0.72))
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: Keep watching

    private func resumeCard(_ resume: SourcePageResume, page: SourcePageModel) -> some View {
        Button {
            play(page.playTarget(for: resume))
        } label: {
            HStack(spacing: Space.md) {
                thumbnail(resume.thumbnailURL, width: 112, aspect: 16.0 / 9.0)
                VStack(alignment: .leading, spacing: 4) {
                    Text(resume.heading)
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(Theme.feedInk)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    Label(resume.action, systemImage: "play.fill")
                        .scaledFont(14, weight: .bold)
                        .foregroundStyle(Theme.feedForest)
                }
                Spacer(minLength: 0)
            }
            .padding(Space.md)
            .background(Theme.feedForest.opacity(0.08), in: RoundedRectangle(cornerRadius: PageLayout.radius))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }

    // MARK: Sections

    @ViewBuilder
    private func sectionView(_ section: SourcePageSection, page: SourcePageModel) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(section.title)
                .scaledFont(20, weight: .heavy)
                .foregroundStyle(Theme.feedInk)
                .accessibilityAddTraits(.isHeader)
            switch section.style {
            case .grid:
                let columns = typeSize.isAccessibilitySize ? 2 : 3
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: PageLayout.gridSpacing), count: columns),
                          spacing: PageLayout.gridSpacing) {
                    ForEach(section.entries) { entry in
                        shortTile(entry, page: page)
                    }
                }
            case .episodes:
                VStack(spacing: Space.md) {
                    ForEach(section.entries) { entry in
                        episodeRow(entry, page: page)
                    }
                }
            case .moments:
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: Space.md) {
                        ForEach(section.moments) { moment in
                            momentCard(moment, page: page)
                        }
                    }
                }
                .accessibilityIdentifier("discovery-source-moments")
            case .articles:
                VStack(spacing: Space.md) {
                    ForEach(section.articles, id: \.id) { item in
                        articleRow(item)
                    }
                }
            }
        }
    }

    private func shortTile(_ entry: SourcePageEntry, page: SourcePageModel) -> some View {
        let target = page.originalTarget(for: entry)
        return Button { play(target) } label: {
            ZStack(alignment: .bottomLeading) {
                thumbnail(entry.thumbnailURL, width: nil, aspect: 9.0 / 16.0)
                VStack(alignment: .leading, spacing: 2) {
                    if let level = SourcePageText.level(of: entry) {
                        Text(level)
                            .scaledFont(11, weight: .bold)
                            .foregroundStyle(.white)
                            .lineLimit(2)
                    }
                    if entry.reverse { reverseBadge }
                }
                .padding(6)
                if preparing == entry.videoId { ProgressView().tint(.white).padding(6) }
            }
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("discovery-source-entry-\(entry.videoId)")
        .accessibilityLabel(entry.title)
        .accessibilityValue(SourcePageText.level(of: entry) ?? "")
        .overlay(alignment: .topTrailing) { saveVideoButton(target, page: page) }
    }

    private func episodeRow(_ entry: SourcePageEntry, page: SourcePageModel) -> some View {
        let target = page.originalTarget(for: entry)
        return Button { play(target) } label: {
            let layout = typeSize.isAccessibilitySize
                ? AnyLayout(VStackLayout(alignment: .leading, spacing: Space.sm))
                : AnyLayout(HStackLayout(alignment: .top, spacing: Space.md))
            layout {
                ZStack(alignment: .bottomTrailing) {
                    thumbnail(entry.thumbnailURL, width: PageLayout.episodeThumbWidth, aspect: 16.0 / 9.0)
                    Text(SourcePageText.duration(entry.durationSeconds))
                        .scaledFont(11, weight: .bold)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(Color.black.opacity(0.7)))
                        .padding(4)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.title)
                        .scaledFont(15, weight: .semibold)
                        .foregroundStyle(Theme.feedInk)
                        .lineLimit(typeSize.isAccessibilitySize ? nil : 2)
                        .multilineTextAlignment(.leading)
                    HStack(spacing: Space.sm) {
                        if let level = SourcePageText.level(of: entry) {
                            Text(level)
                                .scaledFont(12, weight: .bold)
                                .foregroundStyle(Theme.feedForest)
                        }
                        if let moments = SourcePageText.moments(entry.moments.count) {
                            Text(moments)
                                .scaledFont(12, weight: .semibold)
                                .foregroundStyle(Theme.feedInk.opacity(0.84))
                        }
                        if entry.reverse { reverseBadge }
                    }
                    if let topic = entry.topic, page.layout == .podcast {
                        Text(topic.label)
                            .scaledFont(12)
                            .foregroundStyle(Theme.feedInk.opacity(0.72))
                    }
                }
                Spacer(minLength: offersVideoSave(target, page: page) ? Theme.minimumHitTarget : 0)
                if preparing == entry.videoId { ProgressView().tint(Theme.feedInk) }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("discovery-source-entry-\(entry.videoId)")
        .overlay(alignment: .topTrailing) { saveVideoButton(target, page: page) }
    }

    private func momentCard(_ moment: SourcePageMoment, page: SourcePageModel) -> some View {
        let target = page.playTarget(for: moment)
        return Button { play(target) } label: {
            VStack(alignment: .leading, spacing: 6) {
                ZStack(alignment: .bottomLeading) {
                    thumbnail(moment.entry.thumbnailURL, width: PageLayout.momentWidth, aspect: 16.0 / 9.0)
                    Label("\(SourcePageText.at(moment.moment.start))–\(SourcePageText.at(moment.moment.end))",
                          systemImage: "play.fill")
                        .scaledFont(11, weight: .bold)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.black.opacity(0.7)))
                        .padding(5)
                }
                Text(moment.entry.title)
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.feedInk)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                if let level = moment.moment.level {
                    Text("≈ \(level.rawValue)")
                        .scaledFont(12, weight: .bold)
                        .foregroundStyle(Theme.feedForest)
                }
            }
            .frame(width: PageLayout.momentWidth, alignment: .leading)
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
                    .foregroundStyle(Theme.feedForest)
                    .frame(width: 32, height: 32)
                    .background(Theme.feedPaper, in: Circle())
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
            VStack(alignment: .leading, spacing: 6) {
                SourceArticleCover(item: item)
                Text(item.title)
                    .scaledFont(17, weight: .bold)
                    .foregroundStyle(Theme.feedInk)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                if let native = item.nativeHeadline {
                    Text(native)
                        .scaledFont(14)
                        .foregroundStyle(Theme.feedInk.opacity(0.84))
                        .lineLimit(2)
                }
                HStack(spacing: Space.sm) {
                    if let level = item.level {
                        Text(level.rawValue)
                            .scaledFont(12, weight: .bold)
                            .foregroundStyle(Theme.feedForest)
                    }
                    Text("Read it in \(language.displayName)")
                        .scaledFont(12, weight: .semibold)
                        .foregroundStyle(Theme.feedInk.opacity(0.72))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.md)
            .background(Theme.feedForest.opacity(0.08), in: RoundedRectangle(cornerRadius: PageLayout.radius))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("discovery-source-article-\(item.id)")
    }

    private var reverseBadge: some View {
        Text(SourcePageText.reverseBadge(native: context.query.nativeCode ?? store.currentLanguagePair.native.code,
                                         target: language.code))
            .scaledFont(10, weight: .heavy)
            .foregroundStyle(.white)
            .padding(.horizontal, 5)
            .padding(.vertical, 2)
            .background(Capsule().fill(Theme.feedForest))
    }

    private func thumbnail(_ url: URL?, width: CGFloat?, aspect: CGFloat) -> some View {
        Color.clear
            .aspectRatio(aspect, contentMode: .fit)
            .frame(width: width)
            .overlay {
                if isFixture {
                    Theme.feedForest.opacity(0.28)
                } else {
                    AsyncImage(url: url) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        Theme.feedForest.opacity(0.28)
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .accessibilityHidden(true)
    }

    private func loadingIndicator(_ label: String) -> some View {
        ProgressView()
            .tint(Theme.feedInk)
            .accessibilityLabel(label)
    }

    @ViewBuilder
    private func moreRow(_ page: SourcePageModel) -> some View {
        switch appendPhase {
        case .loading:
            loadingIndicator("Loading more")
                .frame(maxWidth: .infinity)
        case .failed(let query):
            moreButton("Try again", message: "Couldn't load more items.", query: query)
        case .refresh:
            VStack(spacing: Space.sm) {
                noticeText("This listing has changed. Refresh to see the current items.")
                Button("Refresh list") { Task { await load(context) } }
                    .buttonStyle(SourcePageButtonStyle())
            }
            .frame(maxWidth: .infinity)
        case .idle:
            let next = page.continuation.nextQuery(from: context.query)
            switch page.continuation {
            case .legacyMore, .more:
                if let next { moreButton("Show more", query: next) }
            case .unavailable:
                if let next { moreButton("Try again", message: "Some items are temporarily unavailable.", query: next) }
            case .end:
                if page.sections.isEmpty, page.notice == nil {
                    noticeText("No published items are available at this level.")
                } else if !page.sections.isEmpty, page.notice == nil {
                    noticeText("End of list")
                }
            }
        }
    }

    private func moreButton(_ title: String, message: String? = nil, query: SourcePageQuery) -> some View {
        VStack(alignment: .center, spacing: Space.sm) {
            if let message { noticeText(message) }
            Button(title) {
                Task { await loadMore(query) }
            }
            .buttonStyle(SourcePageButtonStyle())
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
