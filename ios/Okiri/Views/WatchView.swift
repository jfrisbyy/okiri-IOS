//
//  WatchView.swift
//  Okiri
//
//  French YouTube browser: a dark cinematic header with a search bar, trending
//  videos grouped into themed carousels, and a suggested-searches grid. Every
//  state is explicit (E26): live results, the curated shelf with the reason
//  live results are missing (no key, offline, service error), an honest empty
//  category, and a search that says when it cannot run. Loads are bounded by
//  `Tuning.videoFeedTimeout`.
//

import Foundation
import SwiftUI
import Observation

@MainActor
@Observable
final class WatchModel {
    struct Section: Identifiable {
        let category: YTCategory
        let result: VideoFeedResult
        var id: String { category.id }
        var videos: [YTVideo] { result.videos }
        var isCurated: Bool { result.failure != nil }
    }

    private(set) var sections: [Section] = []
    private(set) var isLoading = false
    /// Why live results are missing (nil when every section is live).
    private(set) var feedFailure: MediaServiceFailure? = nil

    /// Loads every category at once, so the wait is bounded by ONE
    /// `Tuning.videoFeedTimeout` rather than one per category (EM-7). Sections
    /// come back in `YouTubeService.categories` order. A load cancelled by the
    /// view going away (a video opened from search) stores nothing, so the feed
    /// loads again when Watch reappears (talkmedia-11-9).
    func load(language: String = "fr", level: CEFRLevel = .A2) async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        if await SupabaseManager.accessToken() == nil || language != "fr" {
            let category = YTCategory(id: "okiri", name: "For you", emoji: "▶︎")
            let result = await YouTubeService.catalogue(language: language, level: level)
            guard !Task.isCancelled else { return }
            sections = [Section(category: category, result: result)]
            feedFailure = result.failure
            return
        }
        let categories = YouTubeService.categories
        guard let loaded = await TrendingFeed.load(categories: categories,
                                                   fetch: { await YouTubeService.trending(categoryId: $0) })
        else { return }
        sections = zip(categories, loaded.feeds).map { Section(category: $0, result: $1) }
        feedFailure = loaded.failure
    }
}

/// Drawing values for Watch (design tokens, not engine constants).
private enum WatchLayout {
    static let cardWidth: CGFloat = 264
    static let cardHeight: CGFloat = 150
    static let rowThumbWidth: CGFloat = 132
    static let rowThumbHeight: CGFloat = 76
    static let thumbRadius: CGFloat = 20
    static let panelRadius: CGFloat = 22
    static let tileRadius: CGFloat = 18
    static let playGlyphSize: CGFloat = 40
}

struct WatchView: View {
    /// Closes Watch back to Home (UX-03), drawn in Watch's own header beside the
    /// title: the section's one way out, as in Read and My words.
    let onClose: () -> Void

    init(onClose: @escaping () -> Void) {
        self.onClose = onClose
    }

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var model = WatchModel()
    @State private var reachability = NetworkReachability.shared
    @State private var searching = false
    @State private var searchText = ""
    @State private var search: SearchState = .idle
    /// Rises with every search started, so only the newest one may publish: a
    /// slower earlier request never lands its videos under a newer query
    /// (talkmedia-10-10, the read-9-3 rule).
    @State private var searchToken = 0
    @State private var playingVideo: YTVideo? = nil
#if DEBUG
    @State private var nativeFixture: NativePlaybackFixture?
#endif

    private enum SearchState: Equatable {
        case idle
        case loading
        case results([YTVideo])
        case unavailable(MediaServiceFailure)
    }

    var body: some View {
        NavigationStack {
            // The header (title, close, search) is pinned ABOVE the scroll view, as
            // in Read, Speak and Listen: Watch is a full-screen cover with no
            // swipe-back, so its one way out must never scroll off screen (UX-03
            // re-review).
            VStack(spacing: 0) {
                header
                searchToggle
#if DEBUG
                if NativePlaybackFixture.isEnabled {
                    Menu("Local playback fixture", systemImage: "film") {
                        ForEach(NativePlaybackFixture.allCases) { fixture in
                            Button(fixture.title) { nativeFixture = fixture }
                        }
                    }
                    .padding(.vertical, Space.sm)
                    .accessibilityIdentifier("native-playback-fixture")
                }
#endif
                ScrollView {
                    VStack(spacing: 0) {
                        if searching {
                            searchResultsView
                        } else {
                            feed
                        }
                    }
                }
                .scrollIndicators(.hidden)
                .refreshable { await model.load(language: store.activeLanguageCode, level: store.learnerLevel) }
            }
            .background { AuraBackground() }
            .navigationBarHidden(true)
        }
        .fullScreenCover(item: $playingVideo) { video in
            WatchPlayerView(video: video)
                .environment(store)
        }
#if DEBUG
        .fullScreenCover(item: $nativeFixture) { fixture in
            NativePlaybackFixtureView(fixture: fixture).environment(store)
        }
#endif
        .task {
            reachability.start()
            if model.sections.isEmpty { await model.load(language: store.activeLanguageCode, level: store.learnerLevel) }
        }
    }

    // MARK: - Header

    /// A glass header on the screen's aura: the close circle is Watch's one way
    /// out (UX-03), pinned above the scroll view with the search toggle.
    private var header: some View {
        GlassHeader(
            title: "Watch & Learn",
            subtitle: "Watch video in \(store.currentTargetLanguage.displayName)",
            glow: Theme.primaryGradient,
            leadingSymbol: "xmark",
            leadingLabel: "Close",
            leadingHint: "Returns to Home",
            onLeading: onClose
        )
    }

    private var searchToggle: some View {
        Button {
            Haptics.tap()
            withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { searching.toggle() }
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass").font(.callout).foregroundStyle(Theme.textSecondary)
                    .accessibilityHidden(true)
                Text(searching ? "Close search" : "Search YouTube in \(store.currentTargetLanguage.displayName)…")
                    .font(.subheadline).foregroundStyle(Theme.textSecondary)
                Spacer()
                // Not an "xmark": the header's close button is the one "xmark",
                // and it leaves Watch (UX-03).
                Image(systemName: searching ? "chevron.up" : "chevron.right").font(.footnote).foregroundStyle(Theme.textMuted)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, 16).frame(minHeight: 48)
            .glassSurface(in: Capsule(), interactive: true)
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20).padding(.bottom, 6)
        .accessibilityLabel(searching ? "Close search" : "Search YouTube in \(store.currentTargetLanguage.displayName)")
    }

    // MARK: - Search

    private var searchBarInline: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass").foregroundStyle(.white.opacity(0.5)).accessibilityHidden(true)
            TextField("", text: $searchText, prompt: Text("Search in \(store.currentTargetLanguage.displayName)…").foregroundColor(.white.opacity(0.7)))
                .foregroundStyle(.white).font(.subheadline).autocorrectionDisabled()
                .submitLabel(.search)
                .onSubmit { Task { await runSearch() } }
                .accessibilityLabel("Search YouTube in French")
        }
        .padding(.horizontal, 16).frame(minHeight: 48)
        .background(Theme.backgroundTertiary, in: Capsule())
        .overlay(Capsule().stroke(Theme.border, lineWidth: 1))
        .padding(.horizontal, 20).padding(.top, 12)
    }

    /// Search runs only when it can; otherwise the state says why (E26).
    private func runSearch() async {
        let q = searchText.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return }
        searchToken &+= 1
        let token = searchToken
        guard YouTubeService.hasKey else { search = .unavailable(.noKey); return }
        guard reachability.isReachable else { search = .unavailable(.offline); return }
        search = .loading
        let answer: VideoSearchResult
        if await SupabaseManager.accessToken() == nil || store.activeLanguageCode != "fr" {
            answer = await YouTubeService.catalogueSearch(q, language: store.activeLanguageCode, install: store.telemetry.installId)
        } else {
            answer = await YouTubeService.search(q)
        }
        // A newer search started while this one was in flight: it owns the panel.
        guard token == searchToken else { return }
        switch answer {
        case .results(let videos): search = .results(videos)
        case .unavailable(let failure): search = .unavailable(failure)
        }
    }

    private func retrySearch() {
        Task {
            reachability.refresh()
            await runSearch()
        }
    }

    private func retryFeed() {
        Task {
            reachability.refresh()
            await model.load(language: store.activeLanguageCode, level: store.learnerLevel)
        }
    }

    // The retry action for a failure, or nil when retrying cannot help. Built here
    // rather than as `cond ? method : nil` inside the view body: that ternary of a
    // method reference and nil crashes the type checker in Xcode's Swift
    // ("failed to produce diagnostic for expression").
    private func searchRetry(for failure: MediaServiceFailure) -> (() -> Void)? {
        guard failure.isRetryable else { return nil }
        return { retrySearch() }
    }

    private func feedRetry(for failure: MediaServiceFailure) -> (() -> Void)? {
        guard failure.isRetryable else { return nil }
        return { retryFeed() }
    }

    private var searchResultsView: some View {
        VStack(spacing: 16) {
            searchBarInline
            switch search {
            case .idle:
                VStack(spacing: 16) { suggestedGrid }.padding(.top, 8)
            case .loading:
                HStack(spacing: 10) {
                    ProgressView().tint(.white).accessibilityHidden(true)
                    Text("Searching…").font(.footnote).foregroundStyle(.white.opacity(0.75))
                }
                .padding(.vertical, 40)
                .accessibilityElement(children: .combine)
            case .results(let videos):
                if videos.isEmpty {
                    notice(title: "No videos found", message: "Nothing matched “\(searchText)”. Try one of the suggested searches.", icon: "magnifyingglass", retry: nil)
                    suggestedGrid
                } else {
                    VStack(spacing: 14) {
                        ForEach(videos) { video in listRow(video) }
                    }
                    .padding(.horizontal, 20)
                }
            case .unavailable(let failure):
                if failure == .noKey, store.guestAccess(on: .video).asksToSignIn {
                    notice(title: VideoFeedCopy.signedOutTitle, message: VideoFeedCopy.signedOutMessage,
                           icon: "person.crop.circle.badge.plus", retry: nil)
                } else {
                    notice(title: VideoFeedCopy.searchTitle(failure), message: VideoFeedCopy.searchMessage(failure),
                           icon: icon(for: failure), retry: searchRetry(for: failure))
                }
                if failure == .noKey { suggestedGrid.opacity(0.5).disabled(true) }
            }
        }
        .padding(.bottom, 40)
    }

    private func listRow(_ video: YTVideo) -> some View {
        Button { open(video) } label: {
            HStack(spacing: 12) {
                thumbnail(video, width: WatchLayout.rowThumbWidth, height: WatchLayout.rowThumbHeight)
                VStack(alignment: .leading, spacing: 4) {
                    Text(video.title).font(.subheadline.weight(.semibold)).foregroundStyle(.white).lineLimit(2).multilineTextAlignment(.leading)
                    Text(video.channel).font(.caption).foregroundStyle(Theme.textSecondary)
                    if !video.viewsLabel.isEmpty {
                        Text(video.viewsLabel).font(.caption2).foregroundStyle(.white.opacity(0.7))
                    }
                }
                Spacer()
            }
            .frame(minHeight: WatchLayout.rowThumbHeight)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(video.title), \(video.channel)\(video.durationLabel.isEmpty ? "" : ", \(video.durationLabel)")")
        .accessibilityHint("Opens the video")
    }

    // MARK: - Feed

    private var feed: some View {
        VStack(alignment: .leading, spacing: 24) {
            if model.isLoading && model.sections.isEmpty {
                feedSkeleton
            } else {
                if let failure = model.feedFailure {
                    if failure == .noKey, store.guestAccess(on: .video).asksToSignIn {
                        notice(title: VideoFeedCopy.signedOutTitle, message: VideoFeedCopy.signedOutMessage,
                               icon: "person.crop.circle.badge.plus", retry: nil)
                    } else {
                        notice(title: VideoFeedCopy.title(failure), message: VideoFeedCopy.message(failure),
                               icon: icon(for: failure), retry: feedRetry(for: failure))
                    }
                }
                ForEach(model.sections) { section in
                    sectionView(section)
                }
            }
            suggestedSection
        }
        .padding(.top, 12).padding(.bottom, 40)
    }

    private var feedSkeleton: some View {
        VStack(alignment: .leading, spacing: 24) {
            ForEach(0..<2, id: \.self) { _ in
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 10) {
                        SkeletonBlock(width: 36, height: 36, cornerRadius: 10, dark: true)
                        VStack(alignment: .leading, spacing: 6) {
                            SkeletonBlock(width: 150, height: 14, dark: true)
                            SkeletonBlock(width: 90, height: 10, dark: true)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    ScrollView(.horizontal) {
                        HStack(spacing: 12) {
                            ForEach(0..<3, id: \.self) { _ in
                                VStack(alignment: .leading, spacing: 8) {
                                    SkeletonBlock(width: WatchLayout.cardWidth, height: WatchLayout.cardHeight,
                                                  cornerRadius: WatchLayout.thumbRadius, dark: true)
                                    SkeletonBlock(width: 200, height: 12, dark: true)
                                    SkeletonBlock(width: 120, height: 10, dark: true)
                                }
                            }
                        }
                    }
                    .contentMargins(.horizontal, 20, for: .scrollContent)
                    .scrollIndicators(.hidden)
                    .disabled(true)
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Loading videos")
    }

    private func sectionView(_ section: WatchModel.Section) -> some View {
        let category = section.category
        let videos = section.videos
        return VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Text(category.emoji).font(.title3).minimumScaleFactor(0.6)
                    .frame(width: 40, height: 40)
                    .glassSurface(in: Circle())
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text(section.isCurated || category.id == "okiri" ? category.name : "Trending \(category.name)").scaledFont(20, weight: .semibold).foregroundStyle(.white)
                    if category.id != "okiri" {
                        Text(section.isCurated ? (videos.isEmpty ? VideoFeedCopy.unavailableLabel : VideoFeedCopy.curatedLabel) : "Popular in France")
                            .font(.caption).foregroundStyle(Theme.textSecondary)
                    }
                }
                Spacer()
                if !videos.isEmpty && !section.isCurated {
                    GlassPill {
                        Image(systemName: "flame.fill").foregroundStyle(Theme.primaryText).accessibilityHidden(true)
                        Text("\(videos.count)")
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("\(videos.count) videos")
                }
            }
            .padding(.horizontal, 20)

            if videos.isEmpty {
                Text(VideoFeedCopy.emptyCategory).font(.footnote).foregroundStyle(.white.opacity(0.7))
                    .padding(.horizontal, 20).padding(.vertical, 20)
            } else {
                ScrollView(.horizontal) {
                    HStack(spacing: 12) {
                        ForEach(videos) { video in carouselCard(video) }
                    }
                }
                .contentMargins(.horizontal, 20, for: .scrollContent)
                .scrollIndicators(.hidden)
            }
        }
    }

    private func carouselCard(_ video: YTVideo) -> some View {
        Button { open(video) } label: {
            VStack(alignment: .leading, spacing: 8) {
                thumbnail(video, width: WatchLayout.cardWidth, height: WatchLayout.cardHeight)
                Text(video.title).scaledFont(15, weight: .semibold).foregroundStyle(.white)
                    .lineLimit(2).multilineTextAlignment(.leading).frame(width: WatchLayout.cardWidth, alignment: .leading)
                HStack(spacing: 6) {
                    Text(video.channel).font(.caption).foregroundStyle(Theme.textSecondary).lineLimit(1)
                    if !video.viewsLabel.isEmpty {
                        Circle().fill(.white.opacity(0.4)).frame(width: 3, height: 3)
                        Text(video.viewsLabel).font(.caption2).foregroundStyle(.white.opacity(0.7))
                    }
                }
                .frame(width: WatchLayout.cardWidth, alignment: .leading)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(video.title), \(video.channel)\(video.durationLabel.isEmpty ? "" : ", \(video.durationLabel)")")
        .accessibilityIdentifier("watch-catalogue-video")
        .accessibilityHint("Opens the video")
    }

    private func thumbnail(_ video: YTVideo, width: CGFloat, height: CGFloat) -> some View {
        Color.white.opacity(0.08)
            .frame(width: width, height: height)
            .overlay {
                AsyncImage(url: URL(string: video.thumbnailUrl)) { img in
                    img.resizable().aspectRatio(contentMode: .fill)
                } placeholder: {
                    Image(systemName: "play.rectangle.fill").font(.title).foregroundStyle(.white.opacity(0.3))
                }
                .allowsHitTesting(false)
            }
            .overlay(alignment: .center) {
                Image(systemName: "play.fill").font(.callout).foregroundStyle(.white)
                    .frame(width: WatchLayout.playGlyphSize, height: WatchLayout.playGlyphSize)
                    .glassSurface(in: Circle())
            }
            .overlay(alignment: .bottomTrailing) {
                if !video.durationLabel.isEmpty {
                    Text(video.durationLabel).font(.caption2.weight(.semibold)).foregroundStyle(.white)
                        .padding(.horizontal, 7).padding(.vertical, 3).background(Color.black.opacity(0.7), in: Capsule())
                        .padding(8)
                }
            }
            .clipShape(.rect(cornerRadius: WatchLayout.thumbRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: WatchLayout.thumbRadius, style: .continuous).stroke(Theme.border, lineWidth: 0.5))
            .accessibilityHidden(true)
    }

    private var suggestedSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: "chart.line.uptrend.xyaxis").font(.subheadline).foregroundStyle(Theme.primaryText).accessibilityHidden(true)
                Text("Suggested Searches").scaledFont(20, weight: .semibold).foregroundStyle(.white)
            }
            .padding(.horizontal, 20)
            if YouTubeService.hasKey {
                suggestedGrid
            } else {
                Text(VideoFeedCopy.searchMessage(.noKey)).font(.footnote).foregroundStyle(.white.opacity(0.75))
                    .padding(.horizontal, 20)
            }
        }
    }

    private var suggestedGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
            ForEach(YouTubeService.suggestedSearches, id: \.query) { s in
                Button {
                    Haptics.tap()
                    searchText = s.query
                    if !searching { withAnimation(Theme.motion(.default, reduceMotion: reduceMotion)) { searching = true } }
                    Task { await runSearch() }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass").font(.caption).foregroundStyle(Theme.primaryText).accessibilityHidden(true)
                        Text(s.label).font(.footnote.weight(.medium)).foregroundStyle(.white)
                        Spacer()
                    }
                    .padding(.horizontal, 14).frame(minHeight: 48)
                    .glassSurface(in: RoundedRectangle(cornerRadius: WatchLayout.tileRadius, style: .continuous), interactive: true)
                    .contentShape(RoundedRectangle(cornerRadius: WatchLayout.tileRadius, style: .continuous))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Search \(s.label)")
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Explicit states (E26)

    private func notice(title: String, message: String, icon: String, retry: (() -> Void)?) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: icon).font(.footnote).foregroundStyle(Theme.warning).accessibilityHidden(true)
                Text(title).font(.subheadline.weight(.bold)).foregroundStyle(.white)
            }
            Text(message).font(.footnote).foregroundStyle(.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
            if let retry {
                Button { Haptics.tap(); retry() } label: {
                    Label("Try again", systemImage: "arrow.clockwise")
                        .font(.footnote.weight(.semibold)).foregroundStyle(Theme.primaryText)
                        .frame(minHeight: 44)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .glassSurface(in: RoundedRectangle(cornerRadius: WatchLayout.panelRadius, style: .continuous), tint: Theme.warning.opacity(0.4))
        .padding(.horizontal, 20)
    }

    private func icon(for failure: MediaServiceFailure) -> String {
        switch failure {
        case .noKey: return "key.slash"
        case .offline: return "wifi.slash"
        case .serviceError: return "exclamationmark.triangle.fill"
        }
    }

    private func open(_ video: YTVideo) {
        Haptics.tap()
        playingVideo = video
    }
}
