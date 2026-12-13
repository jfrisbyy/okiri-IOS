//
//  SmartSearchView.swift
//  Okiri
//
//  The smart search screen (docs/redesign-pass3-notes.md, "Decided: smart search";
//  docs/smart-search.md). It opens from the glass icon in For you's top bar: the
//  field starts at the icon's size in the icon's place and widens into the search
//  field while the page fades in over the feed (no width animation under Reduce
//  Motion: the field is simply there and the page cross-fades).
//
//  One combined results page, not tabs:
//    1. the top answer (translation, meaning, concept, Library matches, or a short
//       AI answer with its sources);
//    2. one large "Best match";
//    3. one list of identically styled rows (thumbnail, coloured type label, title,
//       detail) mixing videos, web pages, news, posts, lessons and the Library, with
//       a small "All results ▾" filter.
//  A shimmer first, then the rows animate in with a slight stagger; web rows stream
//  in after the instant sources. With nothing typed, the recent searches (on this
//  device only, clearable).
//
//  `SmartSearchModel` decides everything; this file draws and reports taps.
//
//  Native kit look (design mockups SearchStart / SearchResults): warm paper, ink text,
//  hairline rules between plain rows, a cream field with a hairline border, the result
//  filter as a row of tabs under the field, and the editorial serif for headwords.
//

import Foundation
import Observation
import SwiftUI
import UIKit

/// Drawing values for the screen (design tokens, not engine constants).
private enum SearchLayout {
    /// A video row's 16:9 thumbnail, and the smaller one inside an answer block.
    static let videoThumbWidth: CGFloat = 112
    static let videoThumbHeight: CGFloat = 63
    static let compactVideoWidth: CGFloat = 80
    static let compactVideoHeight: CGFloat = 45
    /// A reading or Library row's square tile.
    static let squareThumb: CGFloat = 46
    static let compactSquareThumb: CGFloat = 40
    static let thumbRadius: CGFloat = 5
    static let tileRadius: CGFloat = 6
    static let heroHeight: CGFloat = 190
    static let heroRadius: CGFloat = 10
    /// Result rows (kit `.nd-row`: 62–65 pt) and recent-search rows (48 pt).
    static let rowMinHeight: CGFloat = 62
    static let compactRowMinHeight: CGFloat = 52
    static let historyRowMinHeight: CGFloat = 48
    static let rowVerticalPadding: CGFloat = 10
    static let avatar: CGFloat = 44
    static let sectionTop: CGFloat = 18
    static let sectionBottom: CGFloat = 4
    /// The field: a cream fill, hairline border, about a 12 pt corner.
    static let fieldRadius: CGFloat = 12
    static let fieldGlyph: CGFloat = 16
    static let fieldPadding: CGFloat = 13
    static let topRowBottom: CGFloat = 8
    /// The filter tabs under the field.
    static let tabSpacing: CGFloat = 21
    static let tabHeight: CGFloat = 44
    static let tabUnderline: CGFloat = 2
    static let appearOffset: CGFloat = 10
    static let appearSeconds: Double = 0.28
    static let shimmerSeconds: Double = 1.2
    static let sheenOpacity: Double = 0.55
    static let maxThumbScale: CGFloat = 1.4
}

// MARK: - Screen

/// The whole screen. `onClosed` runs once the closing animation has finished.
struct SmartSearchView: View {
    let onClosed: () -> Void
    var resource: () -> SmartSearchModel.Resource = { .personal }
    var searchSources: any SmartSearchSources = LiveSmartSearchSources()
    var sourcePageSources: (any SourcePageSources)? = nil
    var historyStore = SearchHistoryStore()
    var account: (() -> SmartSearchModel.Account)? = nil
    @Environment(AppStore.self) private var store
    @Environment(AuthManager.self) private var auth: AuthManager?

    var body: some View {
        SmartSearchScreen(store: store, account: account ?? {
            guard let auth else { return .unavailable }
            if auth.isLoading || auth.isSigningOut { return .unavailable }
            if let id = auth.user?.id { return .signedIn(id) }
            return .guest
        }, resource: resource, searchSources: searchSources, sourcePageSources: sourcePageSources,
                          historyStore: historyStore, onClosed: onClosed)
    }
}

private struct SmartSearchScreen: View {
    let onClosed: () -> Void
    let sourcePageSources: (any SourcePageSources)?

    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var model: SmartSearchModel
    /// The field is wide (it starts at the icon's width).
    @State private var expanded = false
    /// The page has faded in.
    @State private var shown = false
    @State private var closing = false
    @State private var fieldFocused = false

    @State private var watch: SmartSearchWatchRequest? = nil
    @State private var webPage: SmartSearchWebRequest? = nil
    @State private var original: SmartSearchOriginalRequest? = nil
    @State private var originalTitle = ""
    @State private var conceptSheet: SmartSearchConceptRequest? = nil
    @State private var wordSheet: SmartSearchSaveRequest? = nil
    @State private var catalogueItem: SmartSearchCatalogueItem?

    init(store: AppStore, account: @escaping () -> SmartSearchModel.Account,
         resource: @escaping () -> SmartSearchModel.Resource, searchSources: any SmartSearchSources,
         sourcePageSources: (any SourcePageSources)?, historyStore: SearchHistoryStore, onClosed: @escaping () -> Void) {
        _model = State(initialValue: SmartSearchModel(store: store, sources: searchSources,
                                                      historyStore: historyStore, account: account, resource: resource))
        self.sourcePageSources = sourcePageSources
        self.onClosed = onClosed
    }

    var body: some View {
        ZStack(alignment: .top) {
            backdrop
            VStack(spacing: 0) {
                SmartSearchTopRow(model: model, expanded: expanded, fieldFocused: $fieldFocused,
                                  ruled: model.phase != .results, onCancel: close)
                if let context = model.currentContext, context.resource == .personal,
                   !model.catalogueOnly || model.webSearchEnabled {
                    SmartSearchWebConsent(model: model, context: context)
                }
                content
                    .opacity(shown ? 1 : 0)
            }
            .padding(.top, Space.xs)
        }
        .foregroundStyle(Theme.kitInk)
        // Paper: system controls draw light. Set here, inside the presentations below, so the
        // player and reader covers keep the scheme they had before.
        .environment(\.colorScheme, .light)
        .onAppear(perform: appear)
        .onChange(of: model.currentContext) {
            model.synchronizeContext()
            watch = nil
            webPage = nil
            original = nil
            conceptSheet = nil
            wordSheet = nil
            catalogueItem = nil
        }
        .sheet(item: Binding(get: { model.catalogueTopic }, set: { if $0 == nil { model.dismissCatalogueTopic() } })) { topic in
            SmartSearchTopicCatalogueView(topic: topic, model: model, generation: model.generation,
                                          sourcePageSources: sourcePageSources)
                .environment(store)
        }
        .fullScreenCover(item: $catalogueItem) { item in
            SmartSearchCatalogueItemView(item: item).environment(store)
        }
        .modifier(SmartSearchPresentations(store: store, watch: $watch, webPage: $webPage, original: $original,
                                           originalTitle: originalTitle, conceptSheet: $conceptSheet,
                                           wordSheet: $wordSheet))
        .modifier(SmartSearchSourcePresentation(model: model, sources: sourcePageSources))
    }

    private var backdrop: some View {
        Theme.kitPaper
            .ignoresSafeArea()
            .opacity(shown ? 1 : 0)
            .onTapGesture { fieldFocused = false }
    }

    @ViewBuilder
    private var content: some View {
        switch model.phase {
        case .history:
            if model.scopedSearchUnavailable {
                SmartSearchCatalogueNotice(state: .forbidden).padding(.horizontal, KitMetrics.pageMargin)
            } else if model.currentContext?.resource == .personal {
                let generation = model.generation
                SmartSearchHistoryList(model: model, generation: generation, onPick: { entry in
                    if model.pickHistory(entry, generation: generation) { fieldFocused = false }
                })
            }
        case .loading:
            ScrollView {
                SmartSearchShimmer()
                    .padding(.horizontal, KitMetrics.pageMargin)
                    .padding(.top, SearchLayout.sectionTop)
            }
            .scrollIndicators(.hidden)
        case .results:
            let generation = model.generation
            SmartSearchResultsList(model: model, onOpen: { openRow($0, generation: generation) },
                                   onOpenSource: { openSource($0, generation: generation) },
                                   onOpenCatalogue: { openCatalogue($0, generation: generation) })
        }
    }

    // MARK: Open and close

    private func appear() {
        guard !expanded, !closing else { return }
        // Reduce Motion: no width animation; the field is simply there and the page cross-fades.
        if reduceMotion {
            expanded = true
        } else {
            withAnimation(.snappy(duration: Tuning.smartSearchExpandSeconds)) { expanded = true }
        }
        withAnimation(.easeOut(duration: Tuning.smartSearchExpandSeconds)) { shown = true }
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(Tuning.smartSearchExpandSeconds * 1_000_000_000))
            if !closing, model.phase == .history { fieldFocused = true }
        }
    }

    private func close() {
        guard !closing else { return }
        closing = true
        fieldFocused = false
        model.close()
        if !reduceMotion {
            withAnimation(.snappy(duration: Tuning.smartSearchExpandSeconds)) { expanded = false }
        }
        withAnimation(.easeIn(duration: Tuning.smartSearchExpandSeconds)) { shown = false }
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(Tuning.smartSearchExpandSeconds * 1_000_000_000))
            onClosed()
        }
    }

    // MARK: Rows

    private func openRow(_ row: SmartSearchResult, generation: Int) {
        guard model.beginOpen(row, generation: generation) else { return }
        Haptics.tap()
        fieldFocused = false
        let onOpened = { model.didOpen(row, generation: generation) }
        switch row.target {
        case .video(let v):
            watch = SmartSearchWatchRequest(video: YTVideo(videoId: v.videoId, title: v.title, channel: v.channel,
                                                           thumbnailUrl: v.thumbnailUrl, durationSeconds: v.durationSeconds,
                                                           views: 0),
                                            startAt: v.clipStart)
        case .web(let url, let site):
            guard Self.httpsURL(url) else { return }
            webPage = SmartSearchWebRequest(url: url, site: site, title: row.title, onOpened: onOpened)
        case .original(let id, let url, let outlet):
            originalTitle = row.title
            original = SmartSearchOriginalRequest(originalId: id, url: url, outlet: outlet, onOpened: onOpened)
        case .lesson(let conceptId):
            guard store.libraryConcepts.contains(where: { $0.id == conceptId }) else { return }
            conceptSheet = SmartSearchConceptRequest(conceptId: conceptId)
            onOpened()
        case .libraryWord(let word):
            guard store.gaps.contains(where: { $0.frenchWord == word && LibraryCatalog.hasMet($0) }) else { return }
            wordSheet = SmartSearchSaveRequest(word: word)
            onOpened()
        case .savedClip(let id):
            openSavedClip(id: id, title: row.title, onOpened: onOpened)
        }
    }

    /// A saved clip opens as the Profile grid opens it (`SavedClipDestination`).
    private func openSavedClip(id: String, title: String, onOpened: @escaping () -> Void) {
        guard let clip = store.savedFeedItems.first(where: { $0.id == id }) else { return }
        switch SavedClipDestination.of(clip) {
        case .video(let video, let startAt):
            watch = SmartSearchWatchRequest(video: video, startAt: startAt)
        case .link(let url):
            webPage = SmartSearchWebRequest(url: url.absoluteString, site: SmartSearchText.site(of: url.absoluteString) ?? "",
                                            title: title, onOpened: onOpened)
        case .unavailable:
            break
        }
    }

    private func openSource(_ source: SmartSearchSource, generation: Int) {
        guard model.canOpen(source, generation: generation), Self.httpsURL(source.url) else { return }
        Haptics.tap()
        webPage = SmartSearchWebRequest(url: source.url, site: source.site, title: source.title)
    }

    private func openCatalogue(_ hit: SmartSearchCatalogueHit, generation: Int) {
        fieldFocused = false
        Task { @MainActor in
            if hit.kind == .source {
                await model.openCatalogueSource(hit, generation: generation)
                return
            }
            guard let validated = await model.resolveCatalogue(hit, generation: generation),
                  validated.kind != .tag else { return }
            guard let item = SmartSearchCatalogueItem(validated, context: model.currentContext) else {
                model.reportCatalogueActionUnavailable(generation: generation)
                return
            }
            catalogueItem = item
        }
    }

    private static func httpsURL(_ raw: String) -> Bool {
        guard let url = URL(string: raw) else { return false }
        return url.scheme?.lowercased() == "https" && url.host != nil
    }
}

private struct SmartSearchWebConsent: View {
    let model: SmartSearchModel
    let context: SmartSearchModel.Context
    @State private var disclosure: SmartSearchModel.Context?

    var body: some View {
        HStack {
            Label("Web results", systemImage: "globe")
                .kitSans(14, weight: .medium)
            Spacer()
            Button {
                if model.webSearchEnabled {
                    model.disableWebSearch()
                } else {
                    disclosure = context
                }
            } label: {
                Text(model.webSearchEnabled ? "Turn off" : "Turn on…")
                    .kitSans(14, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .frame(minHeight: Theme.minimumHitTarget)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(model.webSearchEnabled ? "Turn off web results" : "Turn on web results")
            .accessibilityIdentifier("smart-search-web-consent")
        }
        .padding(.horizontal, KitMetrics.pageMargin)
        .onChange(of: context) { disclosure = nil }
        .alert("Share searches with Perplexity?", isPresented: Binding(
            get: { disclosure != nil }, set: { if !$0 { disclosure = nil } }
        ), presenting: disclosure) { shown in
            Button("Allow until Search closes") { model.allowWebSearch(in: shown) }
            Button("Keep off", role: .cancel) {}
        } message: { _ in
            Text("For web results and AI answers, Okiri sends the searches you submit here, including the current search, along with your target language and level to Perplexity through OpenRouter. Neither receives your install ID. Okiri keeps queries and results in a shared cache for 72 hours. You can turn web results off here at any time.")
        }
    }
}

struct SmartSearchConceptRequest: Identifiable {
    let id = UUID()
    let conceptId: String
}

/// Every cover and sheet the screen opens.
private struct SmartSearchPresentations: ViewModifier {
    let store: AppStore
    @Binding var watch: SmartSearchWatchRequest?
    @Binding var webPage: SmartSearchWebRequest?
    @Binding var original: SmartSearchOriginalRequest?
    let originalTitle: String
    @Binding var conceptSheet: SmartSearchConceptRequest?
    @Binding var wordSheet: SmartSearchSaveRequest?

    func body(content: Content) -> some View {
        content
            .fullScreenCover(item: $watch) { request in
                WatchPlayerView(video: request.video, startAt: request.startAt)
                    .environment(store)
            }
            .fullScreenCover(item: $webPage) { request in
                SmartSearchWebPageView(request: request)
                    .environment(store)
            }
            .fullScreenCover(item: $original) { request in
                SmartSearchOriginalView(request: request, title: originalTitle)
                    .environment(store)
            }
            .sheet(item: $conceptSheet) { request in
                ScrollView {
                    SmartSearchConceptCard(conceptId: request.conceptId)
                        .padding(.horizontal, KitMetrics.pageMargin)
                        .padding(.vertical, Space.lg)
                }
                .background { Theme.kitPaper.ignoresSafeArea() }
                .foregroundStyle(Theme.kitInk)
                .environment(\.colorScheme, .light)
                .environment(store)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
            }
            .sheet(item: $wordSheet) { request in
                WordCaptureSheet(word: request.word, context: "", origin: .nativeFrench,
                                 accent: Theme.kitTeal, onSaved: { _ in })
                    .environment(store)
                    .presentationDetents([.medium, .large])
            }
    }
}

// MARK: - Top row: the field that grows out of the icon

private struct SmartSearchTopRow: View {
    @Bindable var model: SmartSearchModel
    let expanded: Bool
    @Binding var fieldFocused: Bool
    /// A hairline under the row (before typing; the results draw theirs under the tabs).
    let ruled: Bool
    let onCancel: () -> Void

    var body: some View {
        HStack(spacing: Space.sm) {
            field
            if expanded {
                cancelButton
                    .transition(.opacity)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, KitMetrics.pageMargin)
        .padding(.bottom, SearchLayout.topRowBottom)
        .background(alignment: .bottom) { rule }
    }

    private var cancelButton: some View {
        Button(action: onCancel) {
            Text("Cancel")
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .frame(minHeight: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var rule: some View {
        if ruled { KitRule() }
    }

    private var fieldShape: RoundedRectangle {
        RoundedRectangle(cornerRadius: SearchLayout.fieldRadius, style: .continuous)
    }

    private var field: some View {
        HStack(spacing: Space.sm) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: SearchLayout.fieldGlyph, weight: .medium))
                .foregroundStyle(Theme.kitSoft)
                .accessibilityHidden(true)
            if expanded {
                SmartSearchTextField(model: model, fieldFocused: $fieldFocused)
                    .transition(.opacity)
            }
        }
        .padding(.horizontal, expanded ? SearchLayout.fieldPadding : 0)
        .frame(width: expanded ? nil : SmartSearchChrome.iconSize, height: SmartSearchChrome.fieldHeight)
        .frame(maxWidth: expanded ? .infinity : SmartSearchChrome.iconSize)
        .background(Theme.kitMenuPaper, in: fieldShape)
        .overlay(fieldShape.strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
    }
}

private struct SmartSearchTextField: View {
    @Bindable var model: SmartSearchModel
    @Binding var fieldFocused: Bool

    var body: some View {
        HStack(spacing: Space.xs) {
            SmartSearchDraftField(text: model.text, focused: $fieldFocused,
                                  onEdit: { model.edit($0, isComposing: $1) },
                                  onSubmit: {
                                      if model.submit() { fieldFocused = false }
                                  })
            if !model.text.isEmpty {
                Button {
                    model.edit("", isComposing: false)
                    fieldFocused = true
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Theme.kitSoft)
                        .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear search")
            }
        }
    }
}

/// UIKit exposes marked text so an IME candidate never becomes a network search.
private struct SmartSearchDraftField: UIViewRepresentable {
    let text: String
    @Binding var focused: Bool
    let onEdit: (String, Bool) -> Void
    let onSubmit: () -> Void

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> UITextField {
        let field = UITextField()
        field.delegate = context.coordinator
        field.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .editingChanged)
        field.placeholder = "Words, phrases, grammar or topics"
        field.accessibilityLabel = "Search"
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        field.textColor = UIColor(Theme.kitInk)
        field.tintColor = UIColor(Theme.kitTeal)
        field.returnKeyType = .search
        field.autocorrectionType = .no
        field.autocapitalizationType = .none
        field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return field
    }

    func updateUIView(_ field: UITextField, context: Context) {
        let coordinator = context.coordinator
        coordinator.parent = self
        if field.text != text, field.markedTextRange == nil || text.isEmpty {
            coordinator.updating = true
            field.unmarkText()
            field.text = text
            coordinator.lastEdit = (text, false)
            coordinator.updating = false
        }
        if focused != field.isFirstResponder {
            DispatchQueue.main.async { [weak field, weak coordinator] in
                guard let field, field.window != nil, let coordinator else { return }
                if coordinator.parent.focused, !field.isFirstResponder {
                    field.becomeFirstResponder()
                } else if !coordinator.parent.focused, field.isFirstResponder {
                    field.resignFirstResponder()
                }
            }
        }
    }

    final class Coordinator: NSObject, UITextFieldDelegate {
        var parent: SmartSearchDraftField
        var lastEdit = ("", false)
        var updating = false

        init(_ parent: SmartSearchDraftField) {
            self.parent = parent
        }

        @objc func changed(_ field: UITextField) {
            let edit = (field.text ?? "", field.markedTextRange != nil)
            guard !updating, edit != lastEdit else { return }
            lastEdit = edit
            parent.onEdit(edit.0, edit.1)
        }

        func textFieldDidChangeSelection(_ textField: UITextField) { changed(textField) }
        func textFieldDidBeginEditing(_ textField: UITextField) { parent.focused = true }
        func textFieldDidEndEditing(_ textField: UITextField) { parent.focused = false }

        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            changed(textField)
            if textField.markedTextRange == nil { parent.onSubmit() }
            return false
        }
    }
}

// MARK: - Recent searches

private struct SmartSearchHistoryList: View {
    let model: SmartSearchModel
    let generation: Int
    let onPick: (SearchHistoryEntry) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                if model.recent.isEmpty {
                    SmartSearchEmptyHint()
                } else {
                    header
                    ForEach(model.recent) { entry in
                        SmartSearchHistoryRow(entry: entry, onPick: { onPick(entry) },
                                              onRemove: { model.removeHistory(entry) })
                    }
                }
                Label("Your recent search history is stored on this phone.", systemImage: "lock.fill")
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
                    .padding(.top, Space.lg)
            }
            .padding(.horizontal, KitMetrics.pageMargin)
            .padding(.top, Space.xs)
            .padding(.bottom, Space.xxl)
        }
        .scrollIndicators(.hidden)
        .scrollDismissesKeyboard(.interactively)
    }

    private var header: some View {
        HStack {
            Text("Recent")
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            Button {
                Haptics.tap()
                model.clearHistory(generation: generation)
            } label: {
                Text("Clear")
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .frame(minHeight: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Clear search history")
        }
        .padding(.top, Space.sm)
    }
}

private struct SmartSearchHistoryRow: View {
    let entry: SearchHistoryEntry
    let onPick: () -> Void
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: Space.md) {
            Button(action: onPick) {
                HStack(spacing: Space.md) {
                    Image(systemName: "clock.arrow.circlepath")
                        .kitSans(16)
                        .foregroundStyle(Theme.kitSoft)
                        .accessibilityHidden(true)
                    Text(entry.query)
                        .kitSans(15, weight: .medium)
                        .foregroundStyle(Theme.kitInk)
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                    Spacer(minLength: 0)
                }
                .frame(minHeight: SearchLayout.historyRowMinHeight)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityHint("Searches again")
            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                    .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Remove \(entry.query) from history")
        }
        .kitRuleBelow()
    }
}

private struct SmartSearchEmptyHint: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Search anything")
                .kitDisplay(26)
                .foregroundStyle(Theme.kitInk)
                .accessibilityAddTraits(.isHeader)
            Text("A word, \"how do you say…\", a grammar point, or a topic you like. Videos, web pages, news and your Library, together.")
                .kitSans(15)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, SearchLayout.sectionTop)
    }
}

// MARK: - Results

private struct SmartSearchResultsList: View {
    let model: SmartSearchModel
    let onOpen: (SmartSearchResult) -> Void
    let onOpenSource: (SmartSearchSource) -> Void
    let onOpenCatalogue: (SmartSearchCatalogueHit) -> Void

    var body: some View {
        VStack(spacing: 0) {
            tabs
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(catalogueHits, id: \.target) { hit in
                        SmartSearchCatalogueRow(hit: hit,
                                               canOpenSource: model.canOpenCatalogueSource(hit)) { onOpenCatalogue(hit) }
                    }
                    if model.catalogueOnly {
                        SmartSearchCatalogueNotice(state: model.catalogueState)
                    } else {
                        if model.catalogueState.canRetry {
                            SmartSearchCatalogueNotice(state: model.catalogueState)
                        }
                        legacyResults
                    }
                    if model.catalogueActionUnavailable && !model.catalogueState.canRetry {
                        SmartSearchCatalogueNotice(state: .unavailable)
                    }
                }
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.bottom, Space.xxl)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
            .accessibilityIdentifier("smart-search-results")
        }
    }

    /// The filter as tabs under the field (kit `.nd-tabs`), or a plain hairline when there is nothing to filter.
    @ViewBuilder
    private var tabs: some View {
        if showsTabs {
            SmartSearchFilterTabs(model: model)
        } else {
            KitRule()
        }
    }

    private var showsTabs: Bool {
        guard !model.catalogueOnly, let page = model.page else { return false }
        return !page.filterKinds.isEmpty || page.filter != nil
    }

    private var catalogueHits: [SmartSearchCatalogueHit] {
        if model.catalogueOnly { return model.catalogueHits }
        guard model.page?.filter == nil else { return [] }
        return model.catalogueHits.filter { $0.kind == .source || $0.kind == .tag }
    }

    @ViewBuilder
    private var legacyResults: some View {
        if let answer = model.topAnswer {
            SmartSearchTopAnswerView(answer: answer, page: model.page, onOpen: onOpen, onOpenSource: onOpenSource)
                .padding(.top, SearchLayout.sectionTop)
                .modifier(SmartSearchAppear(index: 0))
        }
        if let best = model.page?.bestMatch {
            SmartSearchBestMatch(row: best) { onOpen(best) }
                .padding(.top, SearchLayout.sectionTop)
                .modifier(SmartSearchAppear(index: 1))
        }
        SmartSearchSectionTitle(title: "Results")
        rows
        SmartSearchWebFooter(state: model.webState)
        if isEmpty && catalogueHits.isEmpty && model.catalogueState != .loading && !model.catalogueState.canRetry {
            SmartSearchNoResults()
        }
    }

    private var rows: some View {
        let list = model.page?.rows ?? []
        return ForEach(Array(list.enumerated()), id: \.element.id) { index, row in
            SmartSearchRowView(row: row, compact: false) { onOpen(row) }
                .modifier(SmartSearchAppear(index: index + 2))
        }
    }

    private var isEmpty: Bool {
        model.topAnswer == nil && (model.page?.ranked.isEmpty ?? true) && model.webState != .loading
    }
}

/// A section's title on paper ("Results").
private struct SmartSearchSectionTitle: View {
    let title: String

    var body: some View {
        Text(title)
            .kitSans(17, weight: .semibold, tight: true)
            .foregroundStyle(Theme.kitInk)
            .accessibilityAddTraits(.isHeader)
            .padding(.top, SearchLayout.sectionTop)
            .padding(.bottom, SearchLayout.sectionBottom)
    }
}

private struct SmartSearchCatalogueRow: View {
    let hit: SmartSearchCatalogueHit
    let canOpenSource: Bool
    let action: () -> Void

    private var accessibilityID: String {
        if case let .source(kind, id) = hit.target { return "smart-search-source-\(kind):\(id)" }
        return "smart-search-catalogue-result"
    }

    private var icon: String {
        switch hit.kind {
        case .tag: "number"
        case .video: "play.rectangle"
        case .publisherItem: "newspaper"
        case .story: "book"
        case .source: "person.crop.square"
        }
    }

    private var hint: String {
        if hit.kind == .source {
            if canOpenSource { return "Opens the source profile" }
            return "Source profile unavailable"
        }
        if hit.kind == .tag { return "Opens the topic catalogue" }
        return "Opens the result"
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.md) {
                glyph
                Text(hit.title)
                    .kitSans(15, weight: .semibold, tight: true)
                    .foregroundStyle(Theme.kitInk)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                    .accessibilityHidden(true)
            }
            .padding(.vertical, SearchLayout.rowVerticalPadding)
            .frame(minHeight: SearchLayout.rowMinHeight)
            .kitRuleBelow()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(hit.kind == .source && !canOpenSource)
        .accessibilityIdentifier(accessibilityID)
        .accessibilityHint(hint)
    }

    /// A source wears a round avatar-sized mark (the catalogue carries no picture); the rest a square tile.
    @ViewBuilder
    private var glyph: some View {
        if hit.kind == .source {
            glyphImage
                .background(Theme.kitFill, in: Circle())
        } else {
            glyphImage
                .background(Theme.kitFill, in: RoundedRectangle(cornerRadius: SearchLayout.tileRadius, style: .continuous))
        }
    }

    private var glyphImage: some View {
        Image(systemName: icon)
            .kitSans(17)
            .foregroundStyle(Theme.kitSoft)
            .frame(width: SearchLayout.avatar, height: SearchLayout.avatar)
            .accessibilityHidden(true)
    }
}

private struct SmartSearchCatalogueNotice: View {
    let state: SmartSearchModel.CatalogueState

    var body: some View {
        switch state {
        case .empty: note("Nothing found in this catalogue.")
        case .unsupported: note("This search is unavailable in the catalogue.")
        case .unavailable: note("The catalogue couldn’t load right now.")
        case .forbidden: note("The catalogue is unavailable for this account.")
        case .limited: note("You’ve reached the catalogue search limit. Try again later.")
        case .idle, .loading, .ready: EmptyView()
        }
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .kitSans(14)
            .foregroundStyle(Theme.kitSoft)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.top, Space.lg)
    }
}

private struct SmartSearchTopicCatalogueView: View {
    let topic: SmartSearchModel.CatalogueTopic
    let model: SmartSearchModel
    let generation: Int
    let sourcePageSources: (any SourcePageSources)?
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var item: SmartSearchCatalogueItem?

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    if topic.items.isEmpty { SmartSearchCatalogueNotice(state: .empty) }
                    ForEach(topic.items, id: \.target) { hit in
                        SmartSearchCatalogueRow(hit: hit,
                                               canOpenSource: model.canOpenCatalogueSource(hit)) { open(hit) }
                    }
                    if model.catalogueActionUnavailable {
                        SmartSearchCatalogueNotice(state: .unavailable)
                    }
                }
                .padding(.horizontal, KitMetrics.pageMargin)
                .padding(.vertical, Space.lg)
            }
            .background { Theme.kitPaper.ignoresSafeArea() }
            .foregroundStyle(Theme.kitInk)
            .navigationTitle(topic.hit.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.kitPaper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
                if model.canFollow(topic.hit, generation: generation) {
                    ToolbarItem(placement: .primaryAction) {
                        let following = model.isFollowing(topic.hit, generation: generation)
                        Button(following ? "Unfollow" : "Follow") {
                            Task { await model.setFollowing(!following, hit: topic.hit, generation: generation) }
                        }
                    }
                }
            }
            .tint(Theme.kitTeal)
            .environment(\.colorScheme, .light)
        }
        .fullScreenCover(item: $item) { item in
            SmartSearchCatalogueItemView(item: item).environment(store)
        }
        .modifier(SmartSearchSourcePresentation(model: model, parentTopic: topic.id, sources: sourcePageSources))
        .onAppear { model.didPresentCatalogueTopic(topic, generation: generation) }
    }

    private func open(_ hit: SmartSearchCatalogueHit) {
        Task { @MainActor in
            if hit.kind == .source {
                await model.openCatalogueSource(hit, generation: generation, in: topic.id)
                return
            }
            guard let validated = await model.resolveCatalogue(hit, generation: generation, in: topic.id) else { return }
            guard let item = SmartSearchCatalogueItem(validated, context: model.currentContext) else {
                model.reportCatalogueActionUnavailable(generation: generation)
                return
            }
            self.item = item
        }
    }
}

private struct SmartSearchTopAnswerView: View {
    let answer: SmartSearchTopAnswer
    let page: SmartSearchPage?
    let onOpen: (SmartSearchResult) -> Void
    let onOpenSource: (SmartSearchSource) -> Void

    var body: some View {
        switch answer {
        case .translation(let english):
            SmartSearchTranslationCard(english: english)
        case .meaning(let term):
            SmartSearchMeaningCard(term: term, clips: clips(using: term), onOpen: onOpen)
        case .concept(let id):
            SmartSearchConceptCard(conceptId: id)
        case .library(let rows):
            SmartSearchLibraryCard(rows: rows, onOpen: onOpen)
        case .ai(let ai):
            SmartSearchAIAnswerCard(answer: ai, onOpenSource: onOpenSource)
        }
    }

    /// Video rows whose titles use the term.
    private func clips(using term: String) -> [SmartSearchResult] {
        let folded = SmartSearchText.fold(term)
        return (page?.ranked ?? []).filter { $0.kind == .video && SmartSearchText.fold($0.title).contains(folded) }
    }
}

/// The result filter as a row of tabs: the selected one in ink over an amber rule, the others soft.
private struct SmartSearchFilterTabs: View {
    let model: SmartSearchModel

    private var current: SmartSearchKind? { model.page?.filter }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: SearchLayout.tabSpacing) {
                SmartSearchFilterTab(title: "All", label: "All results", selected: current == nil) {
                    model.setFilter(nil)
                }
                ForEach(model.page?.filterKinds ?? []) { kind in
                    SmartSearchFilterTab(title: kind.filterLabel, label: kind.filterLabel, selected: current == kind) {
                        model.setFilter(kind)
                    }
                }
            }
            .padding(.horizontal, KitMetrics.pageMargin)
        }
        .background(alignment: .bottom) { KitRule() }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Filter results")
    }
}

private struct SmartSearchFilterTab: View {
    let title: String
    let label: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .kitSans(13, weight: selected ? .semibold : .regular)
                .foregroundStyle(selected ? Theme.kitInk : Theme.kitSoft)
                .frame(minHeight: SearchLayout.tabHeight)
                .overlay(alignment: .bottom) { underline }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    @ViewBuilder
    private var underline: some View {
        if selected {
            Rectangle()
                .fill(Theme.kitAmber)
                .frame(height: SearchLayout.tabUnderline)
                .accessibilityHidden(true)
        }
    }
}

/// While the web source works: two quiet skeleton rows; if it can't answer, one line why.
private struct SmartSearchWebFooter: View {
    let state: SmartSearchModel.WebState

    var body: some View {
        switch state {
        case .loading:
            VStack(alignment: .leading, spacing: 0) {
                SmartSearchSkeletonRow()
                SmartSearchSkeletonRow()
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Searching the web")
        case .unavailable(let reason):
            Text(reason.note)
                .kitSans(13)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, Space.md)
        case .idle, .done:
            EmptyView()
        }
    }
}

private struct SmartSearchNoResults: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Nothing found")
                .kitDisplay(24)
                .foregroundStyle(Theme.kitInk)
            Text("Try fewer words, another spelling, or a topic in English.")
                .kitSans(15)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, Space.lg)
    }
}

// MARK: - Best match

private struct SmartSearchBestMatch: View {
    let row: SmartSearchResult
    let action: () -> Void
    @ScaledMetric private var scale: CGFloat = 1

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: Space.sm) {
                Text("Best match")
                    .kitSans(13, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
                SmartSearchThumbnail(url: row.thumbnailUrl, kind: row.kind, radius: SearchLayout.heroRadius)
                    .frame(height: SearchLayout.heroHeight * min(scale, SearchLayout.maxThumbScale))
                    .frame(maxWidth: .infinity)
                Text(row.title)
                    .kitDisplay(22)
                    .foregroundStyle(Theme.kitInk)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                SmartSearchMetaLine(kind: row.kind, detail: row.detail)
            }
            .padding(.bottom, Space.md)
            .kitRuleBelow()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Best match. \(row.kind.label). \(row.title). \(row.detail)")
        .accessibilityHint(SmartSearchRowView.hint(for: row.kind))
    }
}

// MARK: - Rows

/// One plain row on paper: a 16:9 thumbnail for a video, a square tile for reading and the
/// Library, then the title and a soft meta line ("Video · channel · 3:05"), over a hairline.
struct SmartSearchRowView: View {
    let row: SmartSearchResult
    let compact: Bool
    let action: () -> Void
    @ScaledMetric private var scale: CGFloat = 1

    private var thumbScale: CGFloat { min(max(scale, 1), SearchLayout.maxThumbScale) }

    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: Space.md) {
                SmartSearchThumbnail(url: row.thumbnailUrl, kind: row.kind, radius: thumbRadius)
                    .frame(width: thumbSize.width * thumbScale, height: thumbSize.height * thumbScale)
                text
                Spacer(minLength: 0)
            }
            .padding(.vertical, SearchLayout.rowVerticalPadding)
            .frame(minHeight: minHeight)
            .kitRuleBelow()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(row.kind.label). \(row.title). \(row.detail)")
        .accessibilityHint(Self.hint(for: row.kind))
    }

    private var minHeight: CGFloat {
        if compact { return SearchLayout.compactRowMinHeight }
        return SearchLayout.rowMinHeight
    }

    private var thumbRadius: CGFloat {
        if row.kind == .video { return SearchLayout.thumbRadius }
        return SearchLayout.tileRadius
    }

    private var thumbSize: CGSize {
        if row.kind == .video {
            if compact { return CGSize(width: SearchLayout.compactVideoWidth, height: SearchLayout.compactVideoHeight) }
            return CGSize(width: SearchLayout.videoThumbWidth, height: SearchLayout.videoThumbHeight)
        }
        if compact { return CGSize(width: SearchLayout.compactSquareThumb, height: SearchLayout.compactSquareThumb) }
        return CGSize(width: SearchLayout.squareThumb, height: SearchLayout.squareThumb)
    }

    /// Reading (web pages, news, posts, books) sets its title in the editorial serif, as the kit does.
    private var readsAsReading: Bool {
        switch row.kind {
        case .web, .news, .post, .book: return true
        case .video, .lesson, .library: return false
        }
    }

    private var text: some View {
        VStack(alignment: .leading, spacing: 3) {
            title
            SmartSearchMetaLine(kind: row.kind, detail: row.detail)
        }
    }

    @ViewBuilder
    private var title: some View {
        if readsAsReading {
            Text(row.title)
                .kitDisplay(compact ? 16 : 18)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.leading)
                .lineLimit(compact ? 2 : 3)
        } else {
            Text(row.title)
                .kitSans(15, weight: .semibold, tight: true)
                .foregroundStyle(Theme.kitInk)
                .multilineTextAlignment(.leading)
                .lineLimit(compact ? 2 : 3)
        }
    }

    static func hint(for kind: SmartSearchKind) -> String {
        switch kind {
        case .video: return "Plays the video"
        case .web: return "Opens the page in the reader"
        case .news, .post: return "Opens the story at your level"
        case .book: return "Opens the book in the reader"
        case .lesson: return "Shows the lesson"
        case .library: return "Opens it from your Library"
        }
    }
}

/// "Video · channel · 3:05": the kind, then the row's own detail, soft.
struct SmartSearchMetaLine: View {
    let kind: SmartSearchKind
    let detail: String

    var body: some View {
        Text(SmartSearchText.detail([kind.label, detail]))
            .kitSans(12)
            .foregroundStyle(Theme.kitSoft)
            .multilineTextAlignment(.leading)
            .lineLimit(2)
    }
}

/// The row's picture, or the kind's glyph on a quiet paper tile.
struct SmartSearchThumbnail: View {
    let url: String?
    let kind: SmartSearchKind
    let radius: CGFloat

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .fill(Theme.kitFill)
            Image(systemName: kind.systemImage)
                .kitSans(18)
                .foregroundStyle(Theme.kitSoft)
            if let url, let parsed = URL(string: url) {
                AsyncImage(url: parsed) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Color.clear
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
        .accessibilityHidden(true)
    }
}

// MARK: - Shimmer and stagger

/// The loading page: an answer block and rows in skeleton, with a soft moving sheen (still under Reduce Motion).
private struct SmartSearchShimmer: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RoundedRectangle(cornerRadius: SmartSearchCardLayout.radius, style: .continuous)
                .fill(Theme.kitFill)
                .frame(height: 120)
                .padding(.bottom, SearchLayout.sectionTop)
            RoundedRectangle(cornerRadius: SearchLayout.heroRadius, style: .continuous)
                .fill(Theme.kitFill)
                .frame(height: SearchLayout.heroHeight)
                .padding(.bottom, Space.sm)
            ForEach(0..<4, id: \.self) { _ in SmartSearchSkeletonRow() }
        }
        .modifier(SmartSearchSheen())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Searching")
    }
}

private struct SmartSearchSkeletonRow: View {
    var body: some View {
        HStack(alignment: .center, spacing: Space.md) {
            RoundedRectangle(cornerRadius: SearchLayout.thumbRadius, style: .continuous)
                .fill(Theme.kitFill)
                .frame(width: SearchLayout.videoThumbWidth, height: SearchLayout.videoThumbHeight)
            VStack(alignment: .leading, spacing: Space.sm) {
                Capsule().fill(Theme.kitFill).frame(height: 14)
                Capsule().fill(Theme.kitFill).frame(width: 140, height: 10)
            }
        }
        .padding(.vertical, SearchLayout.rowVerticalPadding)
        .frame(minHeight: SearchLayout.rowMinHeight)
        .kitRuleBelow()
        .modifier(SmartSearchSheen())
    }
}

private struct SmartSearchSheen: ViewModifier {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var travel: CGFloat = -1

    func body(content: Content) -> some View {
        content
            .overlay { sheen.mask(content) }
            .onAppear {
                guard !reduceMotion else { return }
                withAnimation(.linear(duration: SearchLayout.shimmerSeconds).repeatForever(autoreverses: false)) {
                    travel = 1
                }
            }
    }

    private var sheen: some View {
        GeometryReader { geo in
            LinearGradient(colors: [.clear, Theme.kitMenuPaper.opacity(SearchLayout.sheenOpacity), .clear],
                           startPoint: .leading, endPoint: .trailing)
                .frame(width: geo.size.width * 0.6)
                .offset(x: travel * geo.size.width)
        }
        .allowsHitTesting(false)
    }
}

/// Rows fade (and, with motion allowed, rise) in, each a little after the one above.
private struct SmartSearchAppear: ViewModifier {
    let index: Int
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var visible = false

    func body(content: Content) -> some View {
        content
            .opacity(visible ? 1 : 0)
            .offset(y: visible || reduceMotion ? 0 : SearchLayout.appearOffset)
            .onAppear {
                let delay = Double(min(index, Tuning.smartSearchStaggerMaxRows)) * Tuning.smartSearchStaggerSeconds
                let animation = Animation.easeOut(duration: SearchLayout.appearSeconds).delay(delay)
                withAnimation(Theme.motion(animation, reduceMotion: reduceMotion)) { visible = true }
            }
    }
}
