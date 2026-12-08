//
//  NewsRewriteClient.swift
//  Okiri
//
//  FE-8: entitlement-aware reading of an Okiri news summary. Every feed card
//  carries the SHARED LEVEL VERSION (one per story per target language and
//  level, the same for every guest and free learner). A paid learner's personal
//  version is asked of the `rewrite` function when the card is opened; anything
//  but a clean, matching answer opens the shared version already on the card,
//  so opening an article never waits on, or fails because of, the network.
//
//  The request carries the language pair, the level and the learner's weakest
//  concept ids (no word list, no free text: the server validates both). The
//  answer's credit is rebuilt from its structured fields: "Okiri summary ·
//  <outlet> · <source's date>", with the lead image credited "Image: <outlet>".
//

import Foundation
import Supabase

// MARK: - Wire

/// The learner's tailoring (`_shared/tailoring.ts`).
nonisolated struct NewsRewriteTailoring: Codable, Hashable, Sendable {
    let targetLanguage: String
    let nativeLanguage: String
    let level: CEFRLevel
    var weakConceptIds: [String] = []
    var targetWords: [String] = []
    var styleHints: [String] = []
}

/// `POST /functions/v1/rewrite`.
nonisolated struct NewsRewriteRequest: Codable, Hashable, Sendable {
    let originalId: String
    let tailoring: NewsRewriteTailoring
    /// "guest", "free" or "paid" as the app believes it; the server verifies it.
    let entitlement: String
}

nonisolated struct NewsRewriteImage: Decodable, Hashable, Sendable {
    let url: String
    let lead: Bool?
    let credit: String?
    let origin: String?
}

nonisolated struct NewsRewriteCredit: Decodable, Hashable, Sendable {
    let kind: String
    let outletName: String?
    let url: String?
}

/// One rewrite (`originals_types.ts` `Rewrite`), the fields the reader uses.
nonisolated struct NewsRewrite: Decodable, Hashable, Sendable {
    let originalId: String
    /// "level" or "personal".
    let version: String
    let targetLanguage: String
    let level: CEFRLevel?
    let headline: String
    let paragraphs: [String]
    let images: [NewsRewriteImage]?
    let credit: NewsRewriteCredit
    let publishedAt: String?
}

nonisolated struct NewsRewriteResponse: Decodable, Hashable, Sendable {
    let rewrite: NewsRewrite
    let cached: Bool?
    let version: String?
}

// MARK: - Transport

nonisolated protocol NewsRewriteTransport: Sendable {
    /// The answer, or nil on any failure (a cap, the budget, the network, a timeout).
    func rewrite(_ request: NewsRewriteRequest) async -> NewsRewriteResponse?
}

nonisolated struct SupabaseNewsRewriteTransport: NewsRewriteTransport {
    static let functionName = "rewrite"
    var timeoutSeconds: Double = Tuning.feedPersonalRewriteTimeoutSeconds

    func rewrite(_ request: NewsRewriteRequest) async -> NewsRewriteResponse? {
        guard let client = await MainActor.run(body: { SupabaseManager.client }) else { return nil }
        return await PoolTimeout.race(seconds: timeoutSeconds, timedOut: nil) {
            do {
                let reply: NewsRewriteResponse = try await client.functions.invoke(
                    Self.functionName, options: FunctionInvokeOptions(body: request))
                return reply
            } catch {
                return nil
            }
        }
    }
}

// MARK: - Rules (pure)

nonisolated enum NewsRewrites {
    /// The personal-rewrite request for a summary card, or nil when there is none to
    /// ask for: not a summary, not a paid learner, or a story id the server cannot take.
    static func request(for item: FeedItem, entitlement: PoolFeedEntitlement, language: FeedLanguage,
                        nativeLanguageCode: String, level: CEFRLevel, weakConceptIds: [String]) -> NewsRewriteRequest? {
        guard entitlement == .paid, item.kind == .news, let credit = item.newsCredit, isUUID(credit.storyId) else { return nil }
        let native = nativeLanguageCode.lowercased()
        guard !native.isEmpty, native != language.code.lowercased() else { return nil }
        let concepts = weakConceptIds.filter(isConceptId).prefix(max(0, Tuning.feedPersonalRewriteMaxWeakConcepts))
        let tailoring = NewsRewriteTailoring(targetLanguage: language.code, nativeLanguage: native, level: level,
                                             weakConceptIds: Array(concepts))
        return NewsRewriteRequest(originalId: credit.storyId.lowercased(), tailoring: tailoring,
                                  entitlement: entitlement.rawValue)
    }

    /// The reader's article from a rewrite, or nil when the answer does not match the
    /// card (another story or language) or has no text. The credit comes from the
    /// card's structured outlet (the rewrite's when it names one); the publish date is
    /// the source's (`publishedAt`), never `generatedAt`.
    static func article(from rewrite: NewsRewrite, for item: FeedItem, language: FeedLanguage) -> NewsArticle? {
        guard let credit = item.newsCredit, rewrite.originalId.lowercased() == credit.storyId.lowercased(),
              rewrite.targetLanguage == language.code else { return nil }
        let paragraphs = rewrite.paragraphs.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
        let headline = rewrite.headline.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !paragraphs.isEmpty, !headline.isEmpty else { return nil }
        let outlet = rewrite.credit.outletName?.trimmingCharacters(in: .whitespacesAndNewlines).nilIfEmpty ?? credit.outletName
        let lead = rewrite.images?.first { $0.lead == true && $0.url.hasPrefix("https://") }
        let image = lead.map { FeedV2NewsImage(url: $0.url, credit: $0.credit ?? "", creditUrl: nil,
                                              origin: $0.origin ?? FeedNewsCredit.outletImageOrigin, license: "source") }
        let rewritten = FeedNewsCredit(storyId: credit.storyId, outletId: credit.outletId, outletName: outlet,
                                       originalUrl: rewrite.credit.url ?? credit.originalUrl,
                                       summaryLevel: rewrite.level ?? credit.summaryLevel,
                                       sourceLanguage: credit.sourceLanguage, bucket: credit.bucket,
                                       image: image ?? credit.image)
        let published = rewrite.publishedAt.flatMap(parseDate) ?? item.publishedAt
        return PoolFeedDecoding.newsArticle(id: item.id, title: headline, text: paragraphs.joined(separator: "\n\n"),
                                            credit: rewritten, topic: item.topic, publishedAt: published)
    }

    static func isUUID(_ s: String) -> Bool { UUID(uuidString: s) != nil }

    static func isConceptId(_ s: String) -> Bool {
        guard let first = s.unicodeScalars.first, ("a"..."z").contains(first) || ("0"..."9").contains(first) else { return false }
        return s.unicodeScalars.allSatisfy { ("a"..."z").contains($0) || ("0"..."9").contains($0) || $0 == "_" || $0 == "." || $0 == "-" }
    }

    static func parseDate(_ text: String) -> Date? {
        let plain = ISO8601DateFormatter()
        let fraction = ISO8601DateFormatter()
        fraction.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return plain.date(from: text) ?? fraction.date(from: text)
    }
}

nonisolated private extension String {
    var nilIfEmpty: String? { isEmpty ? nil : self }
}

// MARK: - Client

/// Opens a summary card's article: the paid learner's personal version when the
/// server gives one in time, else the shared level version on the card.
@MainActor
final class NewsRewriteClient {
    private let transport: any NewsRewriteTransport

    init(transport: any NewsRewriteTransport = SupabaseNewsRewriteTransport()) {
        self.transport = transport
    }

    /// The article to open for a card; nil only for a card with no article at all.
    func readableArticle(for item: FeedItem, store: AppStore, language: FeedLanguage, now: Date = Date()) async -> NewsArticle? {
        let weak = weakConceptIds(store: store, now: now)
        guard let request = NewsRewrites.request(for: item, entitlement: store.feedEntitlement, language: language,
                                                 nativeLanguageCode: store.currentLanguagePair.native.code,
                                                 level: store.learnerLevel, weakConceptIds: weak) else { return item.article }
        guard let reply = await transport.rewrite(request),
              let personal = NewsRewrites.article(from: reply.rewrite, for: item, language: language) else { return item.article }
        return personal
    }

    /// The concepts a personal rewrite leans on: lapsed and weak first, then the ones
    /// with the most proven gaps (the planner's own targets).
    private func weakConceptIds(store: AppStore, now: Date) -> [String] {
        guard store.feedEntitlement == .paid else { return [] }
        return store.feedConceptTargets(now: now).values
            .filter { !$0.isLevelImplied }
            .sorted { $0.gapWeight != $1.gapWeight ? $0.gapWeight > $1.gapWeight : $0.conceptId < $1.conceptId }
            .map(\.conceptId)
    }
}
