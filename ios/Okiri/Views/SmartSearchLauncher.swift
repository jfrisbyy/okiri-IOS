//
//  SmartSearchLauncher.swift
//  Okiri
//
//  The middle of For you's top bar (docs/redesign-pass3-notes.md, "Decided: smart
//  search"): a single, label-free glass search icon between the level ring and the
//  avatar. Tapping it opens the search screen WITHOUT the system's slide-up: the
//  screen starts with its field the size of this icon, in the same place, widens it
//  into the search field (a short width animation; none under Reduce Motion) and
//  fades its page in over the feed.
//
//  The owner of the top bar keeps one `Bool` (`isOpen`) so the feed can pause its
//  player while search is up; everything else lives here and in SmartSearchView.
//

import Foundation
import SwiftUI

/// Drawing values shared by the launcher and the screen's field (design tokens).
enum SmartSearchChrome {
    /// The icon's size: the level ring's and the avatar's (FeedView `Layout.ringButton`).
    static let iconSize: CGFloat = 46
    /// The field's corner (a capsule at the icon's height).
    static let fieldHeight: CGFloat = 46
    /// The plain glyph on the native kit's home toolbar.
    static let plainGlyph: CGFloat = 22
}

/// The glass search icon. Presents the search screen over whatever holds it.
struct SmartSearchTopButton: View {
    @Binding var isOpen: Bool
    var searchSources: any SmartSearchSources = LiveSmartSearchSources()
    var sourcePageSources: (any SourcePageSources)? = nil
    var historyStore = SearchHistoryStore()
    var account: (() -> SmartSearchModel.Account)? = nil
    /// Native kit: the home toolbar's plain white glyph over the post, instead of the glass circle.
    var plain = false
    @Environment(AppStore.self) private var store

    var body: some View {
        launcher
        .accessibilityHint("Search videos, web pages, news, lessons and your Library")
        .fullScreenCover(isPresented: $isOpen) {
            SmartSearchView(onClosed: { SmartSearchPresentation.set($isOpen, false) },
                            searchSources: searchSources, sourcePageSources: sourcePageSources,
                            historyStore: historyStore, account: account)
                .environment(store)
                .presentationBackground(.clear)
        }
    }

    @ViewBuilder
    private var launcher: some View {
        if plain {
            Button(action: open) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: SmartSearchChrome.plainGlyph, weight: .regular))
                    .foregroundStyle(.white)
                    .shadow(color: Color(hex: "162B22").opacity(0.5), radius: 4, y: 1)
                    .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Search")
            .accessibilityIdentifier("Search")
        } else {
            GlassCircleButton(systemImage: "magnifyingglass", accessibilityLabel: "Search",
                              size: SmartSearchChrome.iconSize, action: open)
        }
    }

    private func open() {
        Haptics.tap()
        SmartSearchPresentation.set($isOpen, true)
    }
}

#if DEBUG
/// A guest test shell for the same launcher, search screen and source presenter as the app.
struct SmartSearchSourceFixtureLauncher: View {
    @State private var store = AppStore(persistence: nil)
    @State private var isOpen = false

    var body: some View {
        AuraBackground()
            .overlay(alignment: .top) {
                SmartSearchTopButton(isOpen: $isOpen, searchSources: SourceSearchFixture(),
                                     sourcePageSources: SourcePageSearchFixture.sources,
                                     historyStore: SearchHistoryStore(defaults: nil), account: { .guest })
                    .padding(.top, Space.xs)
            }
            .environment(store)
    }
}

nonisolated private struct SourceSearchFixture: SmartSearchSources, SmartSearchTypedSources {
    private let publisher = SmartSearchCatalogueHit(kind: .source, title: "Le Phare",
                                                      target: .source(kind: "news", id: "le-phare.example"),
                                                      follow: nil)
    private let creator = SmartSearchCatalogueHit(kind: .source, title: "Fixture Creator",
                                                    target: .source(kind: "video", id: "UCabcdefghijklmnopqrstuv"),
                                                    follow: nil)
    private let article = SmartSearchCatalogueHit(kind: .publisherItem, title: "Fixture interview",
                                                    target: .publisherItem(id: "74bced75-21a3-4a7c-ba07-f4a27d7c2223"),
                                                    follow: nil)

    func videos(query: String, languageCode: String, installId: String) async -> [SmartSearchResult] { [] }

    func web(query: String, languageCode: String, level: CEFRLevel, answer: Bool, webConsent: Bool,
             installId: String) async -> SmartSearchWebOutcome { .results([], answer: nil) }

    func originals(topicIds: [Int]) async -> [SmartSearchResult] { [] }

    func catalogue(query: SmartSearchTypedQuery, languageCode: String, scope: SmartSearchCatalogueScope,
                   installId: String) async -> SmartSearchCatalogueResponse? {
        guard languageCode == "fr", scope == .personal else { return nil }
        let selected: SmartSearchCatalogueHit
        switch query {
        case .text("Le Phare catalogue"): selected = publisher
        case .text("Fixture Creator catalogue"): selected = creator
        default: return nil
        }
        let otherPublishers = (1...15).map { number in
            SmartSearchCatalogueHit(kind: .source, title: "Fixture publisher \(number)",
                                    target: .source(kind: "news", id: "publisher-\(number).example"), follow: nil)
        }
        return SmartSearchCatalogueResponse(v: 1, language: languageCode, scope: scope, queryKind: query.kind,
                                            status: .matched, hits: otherPublishers + [selected])
    }

    func catalogueTarget(_ target: SmartSearchCatalogueTarget, purpose: SmartSearchCataloguePurpose,
                         languageCode: String, scope: SmartSearchCatalogueScope,
                         installId: String) async -> SmartSearchCatalogueResponse? {
        guard purpose == .open, languageCode == "fr", scope == .personal,
              let hit = [publisher, creator, article].first(where: { $0.target == target }) else { return nil }
        return SmartSearchCatalogueResponse(v: 1, language: languageCode, scope: scope, queryKind: nil,
                                            status: .matched, hits: [hit])
    }
}
#endif

/// The cover comes and goes without the system's slide: the screen animates itself.
enum SmartSearchPresentation {
    static func set(_ binding: Binding<Bool>, _ value: Bool) {
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) { binding.wrappedValue = value }
    }
}
