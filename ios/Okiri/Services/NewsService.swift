//
//  NewsService.swift
//  Okiri
//
//  Live headlines in the target language via NewsAPI.org, through the Supabase
//  `news-proxy` function (the key stays on the server). Every
//  call answers with a typed result so the feed can tell "live", "curated because
//  there is no key / no network / the service failed" and "search found nothing"
//  apart and render each honestly (E22, E26). Live articles get an ESTIMATED
//  level (`ReadingLevelEstimator`) — never a hard-coded one (E20).
//

import Foundation

nonisolated struct NewsArticle: Identifiable, Hashable {
    let id: String
    let title: String
    let summary: String
    let source: String
    /// The theme the story was fetched under. Nil when the query was "All": the
    /// news service does not say what a story is about, so the card shows no
    /// theme badge rather than filing a football report under Society (read-5-2).
    let category: NewsCategory?
    /// Where the story comes from, when the outlet says so (`ReadRegionGroup
    /// .forSource`). Nil for a live article whose source names no region — the
    /// card shows no region badge and the region filter leaves it under "All"
    /// rather than claiming it is European.
    let region: ReadRegionGroup?
    let imageUrl: String?
    /// When the story was published. Nil for an app-written sample, which was
    /// never published, and for a live story whose service sent no readable date:
    /// the card then prints no time rather than an invented "4h ago" (read-10-6).
    let publishedAt: Date?
    let body: String
    /// The article's web address (also the basis of `id`); nil for curated pieces.
    var url: String? = nil
    /// Curated fallback pieces carry an authored level; live articles an estimate.
    var level: CEFRLevel = .B1
    /// True when `level` was estimated from the text rather than authored.
    var isLevelEstimated: Bool = false
    /// True when `body` is the opening excerpt the news service hands out
    /// rather than the whole piece — live articles always are, curated ones
    /// never are. The reader says so and offers the source (E26).
    var isExcerpt: Bool = false
    /// FE-8: set when the text is an Okiri summary (a v2 pool item or a rewrite):
    /// the outlet the facts come from. The credit then reads "Okiri summary · <outlet>
    /// · <date>", never the outlet alone (the text is Okiri's, not the outlet's).
    var okiriSummaryOutlet: String? = nil
    /// FE-8: the lead image's credit ("Image: <outlet>"), nil when there is no image.
    var imageCredit: String? = nil
    /// Magazine reader: every photo of the piece with its credit (lead and inline, each
    /// inline one placed by `afterParagraph`). Empty when only `imageUrl` is known.
    var images: [ArticleImage] = []
    /// What the piece is: a news summary, a discover piece or a story.
    var kind: ArticleKind = .news
    /// The pages the piece was written from (discover pieces, sourced news).
    var sources: [ArticleSourceRef] = []
    /// True when a source is share-alike text: the footer carries the attribution notice.
    var shareAlikeNotice: Bool = false
    /// True when the server notes the text was simplified for the level (A1–B1).
    var simplifiedForLevel: Bool = false

    /// The lead photo: the one `images` marks, else the card's `imageUrl` with its credit.
    var leadImage: ArticleImage? {
        if let lead = ArticleLayout.lead(in: images) { return lead }
        guard let imageUrl, imageUrl.hasPrefix("https://") else { return nil }
        // The card's credit line says whose photo it is: "Image: <outlet>" is the outlet's own.
        let credit = imageCredit ?? ""
        let outletPhoto = credit.isEmpty || credit.hasPrefix("\(FeedNewsCredit.imageCreditLabel):")
        return ArticleImage(url: imageUrl, isLead: true, credit: credit,
                            origin: outletPhoto ? FeedNewsCredit.outletImageOrigin : "stock", license: "source")
    }

    /// Every photo the reader lays out: `images`, with the card's lead added when the list has none.
    var allImages: [ArticleImage] {
        guard ArticleLayout.lead(in: images) == nil, let lead = leadImage else { return images }
        return [lead] + images
    }

    /// True when the reader knows of photos inside the text, not only a lead.
    var hasInlineImages: Bool { images.contains { !$0.isLead && $0.isLoadable } }

    /// A copy carrying another version's photos, sources and kind (the text stays this one's).
    func withMedia(from other: NewsArticle) -> NewsArticle {
        var copy = self
        if !other.images.isEmpty { copy.images = other.images }
        if !other.sources.isEmpty { copy.sources = other.sources }
        copy.shareAlikeNotice = shareAlikeNotice || other.shareAlikeNotice
        copy.kind = other.kind
        return copy
    }

    /// The credit line the cards and the reader print: "Okiri summary · <outlet> ·
    /// <date>" for an Okiri summary, "<source> · <date>" otherwise; no date when the
    /// source gave none.
    func creditLine(locale: Locale = .current, timeZone: TimeZone = .current) -> String {
        let date = PublishedDate.label(publishedAt, locale: locale, timeZone: timeZone)
        if let outlet = okiriSummaryOutlet {
            return PublishedDate.creditLine([FeedV2NewsSummary.creditLabel, outlet, date])
        }
        return PublishedDate.creditLine([source, date])
    }

    /// The summary to show as a context box, or nil when it would only repeat
    /// the body's opening.
    var contextSummary: String? { ArticleText.contextSummary(summary: summary, body: body) }

    /// "4h ago", or nil when there is no publication date to defend (read-10-6).
    var timeAgo: String? {
        guard let publishedAt else { return nil }
        let diff = Date().timeIntervalSince(publishedAt)
        let hours = Int(diff / 3600)
        let days = Int(diff / 86_400)
        if hours < 1 { return "Just now" }
        if hours < 24 { return "\(hours)h ago" }
        if days == 1 { return "Yesterday" }
        return "\(days)d ago"
    }

    /// The source's own publication date as the cards print it ("3 Dec 2026", locale-aware),
    /// nil when there is none (wave 2: never a fetch date in its place).
    var publishedLabel: String? { PublishedDate.label(publishedAt) }

    /// "B1" for an authored level, "≈ B1" for an estimate.
    var levelLabel: String { isLevelEstimated ? "≈ \(level.rawValue)" : level.rawValue }

    /// A stable id from the article's URL (E23); falls back to source + title
    /// when the API sent no URL.
    static func id(url: String?, title: String, source: String?) -> String {
        if let url, !url.trimmingCharacters(in: .whitespaces).isEmpty {
            return url.trimmingCharacters(in: .whitespaces)
        }
        return "\(source ?? "")|\(title)"
    }
}

/// The date a news item or article was PUBLISHED, as every card shows it (wave 2,
/// owner, 8 December 2026: "every news item or article shows the date it was
/// published — the source's own date"). Day, abbreviated month and year in the
/// reader's locale ("3 Dec 2026" in British English, "Dec 3, 2026" in American).
/// Nil in, nil out: a source with no date shows none, and nothing here ever stands
/// in a fetch or cache time for it.
nonisolated enum PublishedDate {
    /// The date template (`DateFormatter.setLocalizedDateFormatFromTemplate`).
    static let template = "dMMMyyyy"

    static func label(_ date: Date?, locale: Locale = .current, timeZone: TimeZone = .current) -> String? {
        guard let date else { return nil }
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.timeZone = timeZone
        formatter.setLocalizedDateFormatFromTemplate(template)
        return formatter.string(from: date)
    }

    /// A card's credit line: the parts present, joined by " · "
    /// ("Okiri summary · Le Monde · 3 Dec 2026").
    static func creditLine(_ parts: [String?]) -> String {
        parts.compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
            .joined(separator: " · ")
    }
}

nonisolated enum NewsCategory: String, CaseIterable, Identifiable {
    case all, politics, culture, sports, science, economy, society, environment, technology
    var id: String { rawValue }
    var label: String {
        switch self {
        case .all: return "All"
        case .technology: return "Tech"
        case .environment: return "Environ."
        default: return rawValue.capitalized
        }
    }
    var hex: String {
        switch self {
        case .all: return "6B7280"
        case .politics: return "DC2626"
        case .culture: return "8B5CF6"
        case .sports: return "059669"
        case .science: return "2563EB"
        case .economy: return "D97706"
        case .society: return "EC4899"
        case .environment: return "10B981"
        case .technology: return "6366F1"
        }
    }
    // The NewsAPI query terms per category moved to the language's config
    // (`TargetLanguageConfig.newsQueries`, FE-21): a category is language-neutral.
}

// MARK: - Typed results

/// Why live headlines could not be fetched. The feed still shows the curated
/// set, with a banner naming the reason and (when it can help) a retry.
nonisolated enum NewsFailure: Hashable {
    case notConfigured
    case offline
    case serviceError

    var isRetryable: Bool { self != .notConfigured }

    /// The feed banner.
    var message: String {
        switch self {
        case .notConfigured: return "Live headlines aren't available in this build — here are curated stories instead."
        case .offline: return "You're offline — showing curated stories. Live headlines return when you reconnect."
        case .serviceError: return "Couldn't load live headlines right now — showing curated stories instead."
        }
    }

    /// The search state.
    var searchTitle: String {
        switch self {
        case .notConfigured: return "Search isn't available in this build"
        case .offline: return "You're offline"
        case .serviceError: return "Search didn't go through"
        }
    }

    var searchMessage: String {
        switch self {
        case .notConfigured: return "Live search needs a news connection this copy of the app doesn't have. The curated library still works."
        case .offline: return "Check your connection and try again."
        case .serviceError: return "The news service didn't answer. Try again in a moment."
        }
    }
}

/// The feed for a category.
nonisolated enum NewsFeedResult: Hashable {
    /// Fresh headlines from the live service.
    case live([NewsArticle])
    /// The curated set, because live headlines were unavailable for `reason`.
    case curated([NewsArticle], reason: NewsFailure)

    var articles: [NewsArticle] {
        switch self {
        case .live(let a), .curated(let a, _): return a
        }
    }

    var failure: NewsFailure? {
        if case .curated(_, let reason) = self { return reason }
        return nil
    }
}

/// A search outcome — "no results" and "the search failed" are different states.
nonisolated enum NewsSearchResult: Hashable {
    case results([NewsArticle])
    case noResults
    case failed(NewsFailure)
}

// MARK: - Service

nonisolated enum NewsService {
    /// Live news needs the key proxy (the NewsAPI key lives on the server).
    static var hasKey: Bool { ProxyClient.isAvailable }

    /// Live stories for a category, in `language` (its NewsAPI terms and language
    /// parameter, FE-21); the curated samples when there is no key or no answer.
    static func fetch(category: NewsCategory, language: TargetLanguageConfig = .default) async -> NewsFeedResult {
        guard hasKey else { return .curated(curated(for: category), reason: .notConfigured) }
        guard let terms = language.newsQueries[category], let newsLanguage = language.newsApiLanguage else {
            return .curated(curated(for: category), reason: .serviceError)
        }
        guard let request = await request(query: terms, language: newsLanguage, sortBy: "publishedAt") else {
            return .curated(curated(for: category), reason: .notConfigured)
        }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                return .curated(curated(for: category), reason: .serviceError)
            }
            let decoded = try JSONDecoder().decode(NewsAPIResponse.self, from: data)
            let articles = decoded.articles.compactMap { $0.toArticle(category: category) }
            // An empty live answer is a service gap, not "no news in France today".
            return articles.isEmpty ? .curated(curated(for: category), reason: .serviceError) : .live(articles)
        } catch {
            let reason: NewsFailure = NetworkErrors.isOffline(error) ? .offline : .serviceError
            return .curated(curated(for: category), reason: reason)
        }
    }

    static func search(_ query: String, language: TargetLanguageConfig = .default) async -> NewsSearchResult {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return .noResults }
        guard hasKey else {
            // No live search: match against the curated set so the box still does something honest.
            let local = curated(for: .all).filter { $0.title.localizedCaseInsensitiveContains(q) || $0.summary.localizedCaseInsensitiveContains(q) }
            return local.isEmpty ? .failed(.notConfigured) : .results(local)
        }
        guard let newsLanguage = language.newsApiLanguage else { return .failed(.serviceError) }
        guard let request = await request(query: q, language: newsLanguage, sortBy: "relevancy") else { return .failed(.notConfigured) }
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else { return .failed(.serviceError) }
            let decoded = try JSONDecoder().decode(NewsAPIResponse.self, from: data)
            let results = decoded.articles.compactMap { $0.toArticle(category: .all) }
            return results.isEmpty ? .noResults : .results(results)
        } catch {
            return .failed(NetworkErrors.isOffline(error) ? .offline : .serviceError)
        }
    }

    /// The signed request to the `news-proxy` function; nil when the build has no
    /// Supabase project or nobody is signed in (the key never leaves the server).
    /// `language` is the target language's NewsAPI code (`TargetLanguageConfig
    /// .newsApiLanguage`, FE-21); the proxy accepts only codes in its config.
    private static func request(query: String, language: String, sortBy: String) async -> URLRequest? {
        await ProxyClient.get(Tuning.proxyNewsFunction, query: [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "language", value: language),
            URLQueryItem(name: "sortBy", value: sortBy),
            URLQueryItem(name: "pageSize", value: String(Tuning.newsPageSize)),
        ], timeout: Tuning.newsTimeoutSeconds)
    }

    // MARK: - Curated fallback headlines

    /// Offline / no-key sample stories.
    ///
    /// These are written BY THIS APP. They were previously attributed to Le Monde,
    /// France Culture, Les Échos, L'Équipe, RFI Afrique, Radio-Canada, Le Figaro
    /// and Sciences et Avenir — invented articles, with invented facts, printed
    /// under eight real mastheads and no link to any original. Never do that
    /// again: attribute app-written text to the app. Real journalism reaches the
    /// learner through a real source with a real link, or as a clearly labelled
    /// summary of it — never as words put in a publisher's mouth.
    ///
    /// They carry NO publication time (read-10-6). Each used to be stamped "1h
    /// ago" … "8h ago" from the moment the feed loaded, so invented events ("Les
    /// Bleus ont décroché leur place en finale") read as this morning's news.
    /// They were never published; the feed orders them by level alone.
    static func curated(for category: NewsCategory) -> [NewsArticle] {
        let base: [NewsArticle] = [
            NewsArticle(id: "n1", title: "La France investit massivement dans l'énergie renouvelable", summary: "Un nouveau plan vise à doubler la capacité solaire et éolienne du pays d'ici 2030.", source: "Okiri (sample)", category: .environment, region: .europe, imageUrl: nil, publishedAt: nil, body: "Le gouvernement français a annoncé un investissement record dans les énergies renouvelables. Ce plan ambitieux prévoit la construction de nouveaux parcs solaires et éoliens partout dans le pays. Les experts estiment que cela pourrait créer des milliers d'emplois tout en réduisant les émissions de carbone.", level: .B1),
            NewsArticle(id: "n2", title: "Une nouvelle exposition au Louvre attire les foules", summary: "Le musée présente des œuvres jamais montrées au public.", source: "Okiri (sample)", category: .culture, region: .europe, imageUrl: nil, publishedAt: nil, body: "Le musée du Louvre inaugure une exposition exceptionnelle cet été. Les visiteurs peuvent y découvrir des chefs-d'œuvre rarement exposés. La file d'attente s'étend déjà sur plusieurs centaines de mètres dès l'ouverture.", level: .B1),
            NewsArticle(id: "n3", title: "La technologie transforme notre quotidien", summary: "Les nouvelles intelligences artificielles changent la façon dont nous travaillons.", source: "Okiri (sample)", category: .technology, region: .europe, imageUrl: nil, publishedAt: nil, body: "Les avancées technologiques récentes bouleversent de nombreux secteurs. Des entreprises françaises développent des outils innovants qui simplifient le travail quotidien. Cependant, certains s'inquiètent de l'impact sur l'emploi.", level: .B1),
            NewsArticle(id: "n4", title: "L'équipe de France se qualifie pour la finale", summary: "Une victoire spectaculaire en demi-finale.", source: "Okiri (sample)", category: .sports, region: .europe, imageUrl: nil, publishedAt: nil, body: "Les Bleus ont décroché leur place en finale après un match palpitant. Les supporters ont envahi les rues pour célébrer cette victoire historique. Le sélectionneur a salué l'esprit d'équipe de ses joueurs.", level: .A2),
            NewsArticle(id: "n5", title: "Le Sénégal accueille un sommet sur l'éducation", summary: "Des dirigeants africains se réunissent à Dakar.", source: "Okiri (sample)", category: .society, region: .africa, imageUrl: nil, publishedAt: nil, body: "Dakar accueille cette semaine un sommet majeur sur l'avenir de l'éducation en Afrique francophone. Les participants discutent des moyens d'améliorer l'accès à l'école pour tous les enfants du continent.", level: .B1),
            NewsArticle(id: "n6", title: "Le Québec lance un programme d'immersion française", summary: "Une initiative pour attirer les nouveaux arrivants.", source: "Okiri (sample)", category: .society, region: .canada, imageUrl: nil, publishedAt: nil, body: "Le gouvernement québécois met en place un nouveau programme pour faciliter l'apprentissage du français. Les nouveaux arrivants pourront suivre des cours gratuits afin de mieux s'intégrer dans la société québécoise.", level: .A2),
            NewsArticle(id: "n7", title: "L'économie française montre des signes de reprise", summary: "La croissance dépasse les prévisions ce trimestre.", source: "Okiri (sample)", category: .economy, region: .europe, imageUrl: nil, publishedAt: nil, body: "Les derniers chiffres économiques sont encourageants. La consommation des ménages repart à la hausse et le chômage recule légèrement. Les analystes restent toutefois prudents face aux incertitudes mondiales.", level: .B2),
            NewsArticle(id: "n8", title: "Découverte scientifique majeure à Paris", summary: "Des chercheurs annoncent une avancée prometteuse.", source: "Okiri (sample)", category: .science, region: .europe, imageUrl: nil, publishedAt: nil, body: "Une équipe de chercheurs parisiens a réalisé une découverte qui pourrait révolutionner la médecine. Leurs travaux, publiés dans une revue internationale, ouvrent de nouvelles perspectives thérapeutiques.", level: .B2),
        ]
        if category == .all { return base }
        let filtered = base.filter { $0.category == category }
        return filtered.isEmpty ? base : filtered
    }
}

// MARK: - Decoding

nonisolated struct NewsAPIResponse: Decodable {
    let articles: [NewsAPIArticle]
}

nonisolated struct NewsAPIArticle: Decodable {
    let title: String?
    let description: String?
    let content: String?
    let url: String?
    let urlToImage: String?
    let publishedAt: String?
    struct Src: Decodable { let name: String? }
    let source: Src?

    func toArticle(category: NewsCategory) -> NewsArticle? {
        guard let title, !title.isEmpty, title != "[Removed]" else { return nil }
        let formatter = ISO8601DateFormatter()
        // No readable date is no date, not "Just now" (read-10-6).
        let date = formatter.date(from: publishedAt ?? "")
        let summary = (description ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        // No readable text means a blank reader — drop the headline instead (E22).
        guard let text = ArticleText.body(content: content, description: description) else { return nil }
        return NewsArticle(
            id: NewsArticle.id(url: url, title: title, source: source?.name),
            title: title,
            summary: summary,
            source: source?.name ?? "Actualités",
            category: category == .all ? nil : category,
            region: ReadRegionGroup.forSource(name: source?.name, url: url),
            imageUrl: urlToImage,
            publishedAt: date,
            body: text,
            url: url,
            level: ReadingLevelEstimator.estimateArticle(summary: summary, body: text),
            isLevelEstimated: true,
            isExcerpt: true
        )
    }
}
