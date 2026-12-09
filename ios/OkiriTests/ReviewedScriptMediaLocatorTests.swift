import Foundation
import Testing
@testable import Okiri

@MainActor
struct ReviewedScriptMediaLocatorTests {
    @Test func feedNewsBindsLocatorToTheDisplayedArticleAndSurvivesMalformedOptionalMetadata() throws {
        let response = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response.json")
        let news = try #require(response.contentItems.first { $0.contentKind == .news })
        let locator = ReviewedScriptMediaLocator(cues: [cue(item: news.id)])
        let encoded = try JSONEncoder().encode(news)
        var json = try #require(JSONSerialization.jsonObject(with: encoded) as? [String: Any])
        json["reviewedScriptLocator"] = try JSONSerialization.jsonObject(with: JSONEncoder().encode(locator))
        let wire = try JSONDecoder().decode(FeedV2Item.self, from: JSONSerialization.data(withJSONObject: json))
        let article = try #require(PoolFeedDecoding.item(from: wire, language: .french)?.article)
        let access = LibraryAccess(ownerID: "synthetic", guestRecordID: nil, targetLanguageCode: "fr", scope: .personal)
        let surface = try #require(article.reviewedScriptLocator?.readerSurface(itemID: article.id, original: article.body, access: access))
        #expect(surface.cues.count == 1)
        #expect(surface.cues[0].original.text.utf8.elementsEqual(article.body.utf8))
        #expect(surface.selectionSource(activeTarget: "fr", activePack: "1") == nil)
        #expect(locator.readerSurface(itemID: "different-article", original: article.body, access: access) == nil)

        json["reviewedScriptLocator"] = "malformed"
        let bad = try JSONDecoder().decode(FeedV2Item.self, from: JSONSerialization.data(withJSONObject: json))
        #expect(PoolFeedDecoding.item(from: bad, language: .french)?.article?.body == article.body)
        #expect(bad.reviewedScriptLocator?.readerSurface(itemID: article.id, original: article.body, access: access) == nil)
    }

    @Test func watchRequiresCanonicalItemAssetAndOriginalCaptionBeforeLoadingAnalysis() throws {
        let response = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response.json")
        var clip = try #require(response.contentItems.first { $0.contentKind == .clip })
        let asset = try #require(clip.video?.videoId)
        let locator = ReviewedScriptMediaLocator(assetId: asset, cues: [cue(item: clip.id)])
        clip.reviewedScriptLocator = locator
        let decoded = try #require(PoolFeedDecoding.item(from: clip, language: .french)?.fullVideo)
        #expect(decoded.reviewedScriptLocator == locator)
        let access = LibraryAccess(ownerID: "synthetic", guestRecordID: nil, targetLanguageCode: "fr", scope: .personal)
        let original = TranscriptSegment(id: "cue-1", text: "La\u{00A0}grue", start: 1, duration: 2)
        let displayOnly = TranscriptSegment(id: "cue-other", text: "Fin.", start: 4, duration: 1)
        let surface = try #require(locator.watchSurface(itemID: clip.id, asset: asset, segments: [original, displayOnly],
                                                       origin: .nativeFrench, access: access))
        #expect(surface.captionTrack?.segments == [original, displayOnly])
        #expect(surface.cues[0].authority != nil)
        #expect(surface.cues[1].authority == nil)
        #expect(locator.watchSurface(itemID: "other", asset: asset, segments: [original],
                                     origin: .nativeFrench, access: access) == nil)
        #expect(locator.watchSurface(itemID: clip.id, asset: "other", segments: [original],
                                     origin: .nativeFrench, access: access) == nil)
    }

    private func cue(item: String) -> ReviewedScriptMediaLocator.CueLocator {
        .init(reference: .init(targetLanguage: "fr", sourceLanguage: "fr", itemId: item, cueId: "cue-1",
                               textRevision: "1", variety: "fr-FR", packVersion: "1", sourceEdition: "synthetic"),
              analyzerId: "synthetic-analyzer")
    }
}
