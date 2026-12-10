//
//  SmartSearchOpeners.swift
//  Okiri
//
//  What a smart search row opens into, beyond the existing players:
//    • a web page: read on the device into the app's reader (`ArticleReaderView`,
//      tap-to-translate), or, when the page blocks extraction, the in-app browser;
//    • a news story or post: its shared level version (`rewrite`, guests included),
//      in the same reader; the original page in the in-app browser if that fails;
//    • the in-app browser itself (`SmartSearchSafariView`).
//

import Foundation
import SafariServices
import SwiftUI
import UIKit

// MARK: - Requests

struct SmartSearchWebRequest: Identifiable {
    let id = UUID()
    let url: String
    let site: String
    let title: String
    var onOpened: (() -> Void)? = nil
}

struct SmartSearchOriginalRequest: Identifiable {
    let id = UUID()
    let originalId: String
    let url: String?
    let outlet: String?
    var onOpened: (() -> Void)? = nil
}

struct SmartSearchWatchRequest: Identifiable {
    let id = UUID()
    let video: YTVideo
    let startAt: Double?
}

/// Only public personal catalogue items may use the existing unscoped player and rewrite reader.
struct SmartSearchCatalogueItem: Identifiable {
    enum Destination {
        case video(YTVideo)
        case original(SmartSearchOriginalRequest)
    }

    let id = UUID()
    let title: String
    let destination: Destination

    init?(_ hit: SmartSearchCatalogueHit, context: SmartSearchModel.Context?) {
        guard context?.resource == .personal else { return nil }
        title = hit.title
        switch hit.target {
        case .video(let id):
            guard YouTubeVideoID.isValid(id) else { return nil }
            destination = .video(YTVideo(videoId: id, title: hit.title, channel: "",
                                         thumbnailUrl: "", durationSeconds: 0, views: 0))
        case .publisherItem(let id), .story(let id):
            guard !id.isEmpty else { return nil }
            destination = .original(SmartSearchOriginalRequest(originalId: id, url: nil, outlet: nil))
        case .topic, .source:
            return nil
        }
    }
}

struct SmartSearchCatalogueItemView: View {
    let item: SmartSearchCatalogueItem

    var body: some View {
        switch item.destination {
        case .video(let video):
            WatchPlayerView(video: video)
        case .original(let request):
            SmartSearchOriginalView(request: request, title: item.title)
        }
    }
}

/// Attach the shared profile presenter to the screen that owns the original tap.
/// Both search and topic results stay mounted under their profile cover.
struct SmartSearchSourcePresentation: ViewModifier {
    let model: SmartSearchModel
    var parentTopic: SmartSearchCatalogueTarget? = nil
    let sources: (any SourcePageSources)?
    @Environment(AppStore.self) private var store
    @State private var presented: Presentation?

    private struct Presentation {
        let routeID: UUID
        let request: SourcePageRequest
    }

    private var request: Binding<SourcePageRequest?> {
        Binding(get: { presented?.request }, set: { value in
            if value == nil, let routeID = presented?.routeID {
                presented = nil
                model.dismissCatalogueSource(id: routeID)
            }
        })
    }

    func body(content: Content) -> some View {
        content
            .modifier(SourcePagePresentation(request: request, store: store, sources: sources))
            .onChange(of: model.catalogueSource, initial: true) { _, route in
                guard let route, route.parentTopic == parentTopic, model.isCurrentCatalogueSource(route) else {
                    presented = nil
                    return
                }
                let context = SourcePageSearchContext(language: route.context.language, level: route.context.level,
                                                      nativeCode: route.context.nativeCode, countryCode: route.countryCode,
                                                      installId: route.installId, isCurrent: { [weak model] in
                    model?.isCurrentCatalogueSource(route) == true
                })
                presented = Presentation(routeID: route.id, request: SourcePageRequest(ref: route.ref, opening: nil,
                                          origin: .search, revalidate: { [weak model] destination in
                    guard let model, model.isCurrentCatalogueSource(route) else { return false }
                    guard route.ref.kind == .news else { return true }
                    guard case let .article(item) = destination else { return false }
                    return await model.revalidatePublisherEntry(item, for: route)
                }, searchContext: context))
            }
    }
}

// MARK: - Web page

/// Loads a web result: the reader when its text can be read, the in-app browser when not.
struct SmartSearchWebPageView: View {
    let request: SmartSearchWebRequest

    private enum Phase {
        case loading
        case reader(NewsArticle)
        case browser(URL)
        case failed
    }

    @State private var phase: Phase = .loading

    var body: some View {
        content
            .task { await load() }
    }

    @ViewBuilder
    private var content: some View {
        switch phase {
        case .loading:
            SmartSearchOpeningView(title: request.title, detail: request.site)
        case .reader(let article):
            NavigationStack { ArticleReaderView(article: article) }
        case .browser(let url):
            SmartSearchSafariView(url: url)
                .ignoresSafeArea()
        case .failed:
            SmartSearchOpenFailedView(message: "This page couldn't be opened.")
        }
    }

    private func load() async {
        guard case .loading = phase else { return }
        guard let url = URL(string: request.url) else {
            phase = .failed
            return
        }
        let result = await SmartSearchPageLoader.load(url)
        guard !Task.isCancelled else { return }
        switch result {
        case .readable(let page):
            phase = .reader(SmartSearchPageLoader.article(page, url: request.url, site: request.site,
                                                          fallbackTitle: request.title, publishedAt: nil))
            request.onOpened?()
        case .blocked:
            phase = .browser(url)
        }
    }
}

// MARK: - News story or post

/// Opens a shared original as its level version; the original page if that fails.
struct SmartSearchOriginalView: View {
    let request: SmartSearchOriginalRequest
    let title: String

    @Environment(AppStore.self) private var store

    private enum Phase {
        case loading
        case reader(NewsArticle)
        case browser(URL)
        case failed
    }

    @State private var phase: Phase = .loading

    var body: some View {
        content
            .task { await load() }
    }

    @ViewBuilder
    private var content: some View {
        switch phase {
        case .loading:
            SmartSearchOpeningView(title: title, detail: request.outlet)
        case .reader(let article):
            NavigationStack { ArticleReaderView(article: article) }
        case .browser(let url):
            SmartSearchSafariView(url: url)
                .ignoresSafeArea()
        case .failed:
            SmartSearchOpenFailedView(message: "This story couldn't be opened right now.")
        }
    }

    private func load() async {
        guard case .loading = phase else { return }
        let level = store.learnerLevel
        let rewriteRequest = SmartSearchOriginals.request(
            originalId: request.originalId, targetLanguage: store.currentTargetLanguage.code,
            nativeLanguage: store.currentLanguagePair.native.code, level: level, entitlement: store.feedEntitlement)
        let transport = SupabaseNewsRewriteTransport(timeoutSeconds: Tuning.smartSearchPageTimeoutSeconds)
        let reply = await transport.rewrite(rewriteRequest)
        guard !Task.isCancelled else { return }
        if let reply,
           let article = SmartSearchOriginals.article(from: reply.rewrite, fallbackOutlet: request.outlet, requestedLevel: level) {
            phase = .reader(article)
            request.onOpened?()
        } else if let raw = request.url, let url = URL(string: raw), url.scheme?.lowercased() == "https" {
            phase = .browser(url)
        } else {
            phase = .failed
        }
    }
}

// MARK: - Shared pieces

/// "Opening…" with the row's title, and a way out (on paper, as the search page is).
struct SmartSearchOpeningView: View {
    let title: String
    let detail: String?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: Space.lg) {
            HStack {
                Spacer(minLength: 0)
                SmartSearchCloseButton { dismiss() }
            }
            Spacer(minLength: 0)
            ProgressView()
                .tint(Theme.kitTeal)
            Text(title)
                .kitDisplay(24)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.center)
            if let detail {
                Text(detail)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, KitMetrics.pageMargin)
        .padding(.vertical, Space.lg)
        .background { Theme.kitPaper.ignoresSafeArea() }
        .environment(\.colorScheme, .light)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Opening \(title)")
    }
}

/// A plain ink close glyph on paper with a 44 pt hit target.
struct SmartSearchCloseButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "xmark")
                .kitSans(17, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Close")
    }
}

/// An honest dead end with a way out.
struct SmartSearchOpenFailedView: View {
    let message: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: Space.lg) {
            Image(systemName: "exclamationmark.triangle")
                .kitSans(32, weight: .regular)
                .foregroundStyle(Theme.kitAmberText)
                .accessibilityHidden(true)
            Text(message)
                .kitDisplay(22)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.center)
            Button("Close") { dismiss() }
                .buttonStyle(SmartSearchKitButtonStyle())
        }
        .padding(.horizontal, KitMetrics.pageMargin)
        .padding(.vertical, Space.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { Theme.kitPaper.ignoresSafeArea() }
        .environment(\.colorScheme, .light)
    }
}

// MARK: - In-app browser

/// SFSafariViewController: the page as the site serves it, inside the app. "Done" closes it.
struct SmartSearchSafariView: UIViewControllerRepresentable {
    let url: URL
    @Environment(\.dismiss) private var dismiss

    func makeCoordinator() -> Coordinator { Coordinator(onDone: { dismiss() }) }

    func makeUIViewController(context: Context) -> SFSafariViewController {
        let controller = SFSafariViewController(url: url)
        controller.dismissButtonStyle = .close
        controller.delegate = context.coordinator
        return controller
    }

    func updateUIViewController(_ controller: SFSafariViewController, context: Context) {}

    final class Coordinator: NSObject, SFSafariViewControllerDelegate {
        let onDone: () -> Void
        init(onDone: @escaping () -> Void) { self.onDone = onDone }
        func safariViewControllerDidFinish(_ controller: SFSafariViewController) { onDone() }
    }
}
