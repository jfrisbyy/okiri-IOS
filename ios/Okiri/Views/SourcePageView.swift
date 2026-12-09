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
}

/// Presents a source's page over a screen.
struct SourcePagePresentation: ViewModifier {
    @Binding var request: SourcePageRequest?
    let model: FeedModel
    let store: AppStore

    func body(content: Content) -> some View {
        content.fullScreenCover(item: $request) { r in
            SourcePageView(request: r, model: model, onClose: { request = nil })
                .environment(store)
        }
    }
}

private struct SourceWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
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
                Text(credit).scaledFont(11).foregroundStyle(Theme.textMuted)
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

struct SourcePageView: View {
    let request: SourcePageRequest
    let model: FeedModel
    var sources: any SourcePageSources = LiveSourcePageSources()
    let onClose: () -> Void

    @Environment(AppStore.self) private var store
    @State private var phase: Phase = .loading
    @State private var loadingMore = false
    @State private var watch: SourceWatchRequest?
    @State private var article: SourceArticleRequest?
    @State private var rewrites = NewsRewriteClient()
    @State private var preparing: String?
    @State private var notice: String?
    @State private var opened = false

    private enum Phase {
        case loading
        case page(SourcePageModel)
        case message(String)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background.ignoresSafeArea()
                content
            }
            .navigationTitle(request.ref.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: onClose) {
                        Image(systemName: "xmark")
                    }
                    .accessibilityLabel("Close")
                }
            }
        }
        .task { await load() }
        .fullScreenCover(item: $watch) { w in
            WatchPlayerView(video: w.video, startAt: w.startAt)
                .environment(store)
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
            ProgressView()
                .tint(Theme.text)
                .accessibilityLabel("Loading the page")
        case .message(let text):
            VStack(spacing: Space.md) {
                Image(systemName: "rectangle.stack.badge.minus")
                    .font(.system(size: 34, weight: .semibold))
                    .foregroundStyle(Theme.textMuted)
                Text(text)
                    .scaledFont(16, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .padding(Space.xl)
        case .page(let page):
            ScrollView {
                LazyVStack(alignment: .leading, spacing: Space.section) {
                    header(page)
                    if let resume = page.resume { resumeCard(resume, page: page) }
                    if let text = notice ?? page.notice { noticeText(text) }
                    ForEach(page.sections) { section in
                        sectionView(section, page: page)
                    }
                    if page.canLoadMore { moreRow(page) }
                    if page.isEmpty { noticeText("Nothing from this source is ready at your level yet.") }
                }
                .padding(.horizontal, Space.lg)
                .padding(.bottom, Space.section)
            }
        }
    }

    // MARK: Header

    private func header(_ page: SourcePageModel) -> some View {
        let h = page.header
        let following = model.isFollowingSource(page)
        return VStack(alignment: .leading, spacing: Space.md) {
            HStack(alignment: .center, spacing: Space.md) {
                avatar(h)
                VStack(alignment: .leading, spacing: 3) {
                    Text(h.name)
                        .scaledFont(22, weight: .heavy)
                        .foregroundStyle(Theme.text)
                        .lineLimit(2)
                    Text(h.platformLabel)
                        .scaledFont(14, weight: .semibold)
                        .foregroundStyle(Theme.textSecondary)
                    if let followers = h.followersText {
                        Text(followers)
                            .scaledFont(13)
                            .foregroundStyle(Theme.textMuted)
                    }
                }
                Spacer(minLength: 0)
            }
            if let covers = h.coversText {
                Text(covers)
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
            }
            HStack(spacing: Space.sm) {
                if let level = h.levelText { chip(level, symbol: "chart.bar.fill") }
                Spacer(minLength: 0)
                Button {
                    Haptics.select()
                    model.toggleFollowSource(page, opening: request.opening)
                } label: {
                    Text(following ? "Following" : "Follow")
                }
                .buttonStyle(GlassCapsuleButtonStyle(tint: followTint(following)))
                .accessibilityLabel(following ? "Unfollow \(h.name)" : "Follow \(h.name)")
            }
            if let description = h.description {
                Text(description)
                    .scaledFont(14)
                    .foregroundStyle(Theme.textMuted)
                    .lineLimit(3)
            }
        }
        .padding(.top, Space.md)
    }

    private func followTint(_ following: Bool) -> Color? {
        following ? nil : Theme.primary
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
            .background(Circle().fill(Theme.primaryGradient))
            .accessibilityHidden(true)
    }

    private func chip(_ text: String, symbol: String) -> some View {
        Label(text, systemImage: symbol)
            .scaledFont(13, weight: .bold)
            .foregroundStyle(Theme.text)
            .padding(.horizontal, Space.md)
            .padding(.vertical, 6)
            .glassSurface(in: Capsule())
    }

    private func noticeText(_ text: String) -> some View {
        Text(text)
            .scaledFont(14)
            .foregroundStyle(Theme.textMuted)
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
                        .foregroundStyle(Theme.text)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    Label(resume.action, systemImage: "play.fill")
                        .scaledFont(14, weight: .bold)
                        .foregroundStyle(Theme.primaryText)
                }
                Spacer(minLength: 0)
            }
            .padding(Space.md)
            .glassSurface(in: RoundedRectangle(cornerRadius: PageLayout.radius, style: .continuous), interactive: true)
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
                .foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            switch section.style {
            case .grid:
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: PageLayout.gridSpacing), count: 3),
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
        Button {
            play(page.playTarget(for: entry, learnerLevel: model.sourcePageLevel))
        } label: {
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
        .accessibilityLabel(entry.title)
        .accessibilityValue(SourcePageText.level(of: entry) ?? "")
    }

    private func episodeRow(_ entry: SourcePageEntry, page: SourcePageModel) -> some View {
        Button {
            play(page.playTarget(for: entry, learnerLevel: model.sourcePageLevel))
        } label: {
            HStack(alignment: .top, spacing: Space.md) {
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
                        .foregroundStyle(Theme.text)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    HStack(spacing: Space.sm) {
                        if let level = SourcePageText.level(of: entry) {
                            Text(level)
                                .scaledFont(12, weight: .bold)
                                .foregroundStyle(Theme.primaryText)
                        }
                        if let moments = SourcePageText.moments(entry.moments.count) {
                            Text(moments)
                                .scaledFont(12, weight: .semibold)
                                .foregroundStyle(Theme.textSecondary)
                        }
                        if entry.reverse { reverseBadge }
                    }
                    if let topic = entry.topic, page.layout == .podcast {
                        Text(topic.label)
                            .scaledFont(12)
                            .foregroundStyle(Theme.textMuted)
                    }
                }
                Spacer(minLength: 0)
                if preparing == entry.videoId { ProgressView().tint(Theme.text) }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }

    private func momentCard(_ moment: SourcePageMoment, page: SourcePageModel) -> some View {
        Button {
            play(page.playTarget(for: moment))
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                ZStack(alignment: .bottomLeading) {
                    thumbnail(moment.entry.thumbnailURL, width: PageLayout.momentWidth, aspect: 16.0 / 9.0)
                    Label("at \(SourcePageText.at(moment.moment.start))", systemImage: "play.fill")
                        .scaledFont(11, weight: .bold)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.black.opacity(0.7)))
                        .padding(5)
                }
                Text(moment.entry.title)
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.text)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                if let level = moment.moment.level {
                    Text("≈ \(level.rawValue)")
                        .scaledFont(12, weight: .bold)
                        .foregroundStyle(Theme.primaryText)
                }
            }
            .frame(width: PageLayout.momentWidth, alignment: .leading)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }

    private func articleRow(_ item: FeedItem) -> some View {
        Button {
            openArticle(item)
        } label: {
            VStack(alignment: .leading, spacing: 6) {
                SourceArticleCover(item: item)
                Text(item.title)
                    .scaledFont(17, weight: .bold)
                    .foregroundStyle(Theme.text)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                if let native = item.nativeHeadline {
                    Text(native)
                        .scaledFont(14)
                        .foregroundStyle(Theme.textSecondary)
                        .lineLimit(2)
                }
                HStack(spacing: Space.sm) {
                    if let level = item.level {
                        Text(level.rawValue)
                            .scaledFont(12, weight: .bold)
                            .foregroundStyle(Theme.primaryText)
                    }
                    Text("Read it in \(model.language.displayName)")
                        .scaledFont(12, weight: .semibold)
                        .foregroundStyle(Theme.textMuted)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.md)
            .glassSurface(in: RoundedRectangle(cornerRadius: PageLayout.radius, style: .continuous), interactive: true)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }

    private var reverseBadge: some View {
        Text(SourcePageText.reverseBadge(native: model.sourcePageNativeCode, target: model.language.code))
            .scaledFont(10, weight: .heavy)
            .foregroundStyle(.white)
            .padding(.horizontal, 5)
            .padding(.vertical, 2)
            .background(Capsule().fill(Theme.secondary))
    }

    private func thumbnail(_ url: URL?, width: CGFloat?, aspect: CGFloat) -> some View {
        Color.clear
            .aspectRatio(aspect, contentMode: .fit)
            .frame(width: width)
            .overlay {
                AsyncImage(url: url) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Theme.backgroundTertiary
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .accessibilityHidden(true)
    }

    private func moreRow(_ page: SourcePageModel) -> some View {
        HStack {
            Spacer()
            if loadingMore {
                ProgressView().tint(Theme.text)
            } else {
                Button("Show more") {
                    Task { await loadMore(page) }
                }
                .buttonStyle(GlassCapsuleButtonStyle())
            }
            Spacer()
        }
        .onAppear {
            Task { await loadMore(page) }
        }
    }

    // MARK: Actions

    private func load() async {
        guard case .loading = phase else { return }
        let query = model.sourcePageQuery(for: request.ref)
        let fetch = await sources.page(query, installId: model.sourcePageInstallId)
        var layout: SourcePageLayout? = nil
        var resumed = false
        switch fetch {
        case .page(let wire):
            if let page = SourcePageModel.build(ref: request.ref, wire: wire, language: model.language,
                                                learnerLevel: model.sourcePageLevel, opening: request.opening,
                                                allowsReverse: model.sourcePageAllowsReverse) {
                phase = .page(page)
                layout = page.layout
                resumed = page.resume != nil
            } else {
                phase = .message("This page can't be shown in this version of Okiri.")
            }
        case .noPage:
            phase = .message("This source has no page in Okiri.")
        case .limited:
            phase = .message("Too many pages opened for now. Try again in a minute.")
        case .unavailable:
            phase = .message("This page isn't available right now. Check your connection and try again.")
        }
        guard !opened else { return }
        opened = true
        model.openedSourcePage(request.ref, from: request.opening, origin: request.origin, layout: layout, resumed: resumed)
    }

    private func loadMore(_ page: SourcePageModel) async {
        guard !loadingMore, page.canLoadMore else { return }
        loadingMore = true
        let fetch = await sources.page(model.sourcePageQuery(for: request.ref, more: true), installId: model.sourcePageInstallId)
        loadingMore = false
        guard case .page(let wire) = fetch,
              let next = SourcePageModel.build(ref: request.ref, wire: wire, language: model.language,
                                               learnerLevel: model.sourcePageLevel, opening: request.opening,
                                               allowsReverse: model.sourcePageAllowsReverse),
              case .page(let current) = phase else { return }
        phase = .page(current.appending(next))
    }

    private func play(_ target: SourcePlayTarget) {
        Haptics.tap()
        notice = nil
        guard target.needsFirstPlay, let channel = target.channelId else {
            watch = SourceWatchRequest(video: target.video, startAt: target.startAt)
            return
        }
        preparing = target.video.videoId
        Task {
            let outcome = await sources.firstPlay(videoId: target.video.videoId, channelId: channel,
                                                  languageCode: model.language.code, installId: model.sourcePageInstallId)
            preparing = nil
            if outcome.mayPlay {
                watch = SourceWatchRequest(video: target.video, startAt: target.startAt)
            } else {
                notice = "This video can't be played in Okiri."
            }
        }
    }

    private func openArticle(_ item: FeedItem) {
        guard item.article != nil else { return }
        Haptics.tap()
        Task {
            if let readable = await rewrites.readableArticle(for: item, store: store, language: model.language) {
                article = SourceArticleRequest(item: item, article: readable)
            }
        }
    }
}
