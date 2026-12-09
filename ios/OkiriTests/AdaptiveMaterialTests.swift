import Foundation
import Testing
@testable import Okiri

/// Synthetic editorial inputs for tests only. Both learners use the same French target,
/// interest, source, level and edition; `needs` is the only selection signal changed.
/// The anchors and captions are fabricated and are not approved product content.
@MainActor
enum AdaptiveMaterialFixtures {
    static let now = Date(timeIntervalSince1970: 1_800_000_000)
    static let conceptA = "fixture.concept.a"
    static let conceptB = "fixture.concept.b"
    static let videoSource = AdaptiveMaterialSource.video("fixture-video")
    static let articleSource = AdaptiveMaterialSource.article("fixture-article")
    static let segments = [
        TranscriptSegment(id: "one", text: "Le jardin ouvre demain. Les portes ouvrent à neuf heures.", start: 12, duration: 8),
        TranscriptSegment(id: "two", text: "Les visiteurs peuvent entrer sans billet.", start: 23, duration: 6),
        TranscriptSegment(id: "three", text: "Le jardin ferme à la tombée de la nuit.", start: 32, duration: 6),
        TranscriptSegment(id: "four", text: "Les voisins plantent des arbres. Ils creusent près du mur.", start: 82, duration: 8),
        TranscriptSegment(id: "five", text: "Ils posent les arbres dans les trous et ajoutent de la terre.", start: 93, duration: 8),
        TranscriptSegment(id: "six", text: "Ensuite, ils arrosent les jeunes arbres.", start: 103, duration: 6),
    ]
    static let article = NewsArticle(id: "fixture-article", title: "Le jardin", summary: "", source: "Fixture",
                                     category: nil, region: nil, imageUrl: nil, publishedAt: nil,
                                     body: "Le jardin ouvre demain. Les voisins plantent des arbres.")

    static func scope(level: CEFRLevel = .A2, region: String? = "FR") -> AdaptiveMaterialScope {
        AdaptiveMaterialScope(target: "fr", native: "en", level: level, region: region)
    }

    static var videoRenditions: [AdaptiveMaterialRendition] {
        [AdaptiveMaterialRendition(id: "clip-a", levels: [.A2, .B1], concepts: [conceptA], quality: 96,
                                   content: .clip(ClipWindow(start: 10, end: 40))),
         AdaptiveMaterialRendition(id: "clip-b", levels: [.A2, .B1], concepts: [conceptB], quality: 94,
                                   content: .clip(ClipWindow(start: 80, end: 110)))]
    }

    static var articleRenditions: [AdaptiveMaterialRendition] {
        let anchors = ["Le jardin ouvre demain", "Les voisins plantent des arbres"]
        return [AdaptiveMaterialRendition(id: "article-a", levels: [.A2, .B1], concepts: [conceptA], quality: 96,
                                          content: .article(body: "Le jardin ouvre demain. Les voisins plantent des arbres.", factAnchors: anchors)),
                AdaptiveMaterialRendition(id: "article-b", levels: [.A2, .B1], concepts: [conceptB], quality: 94,
                                          content: .article(body: "Les voisins plantent des arbres. Le jardin ouvre demain.", factAnchors: anchors))]
    }

    static func videoEdition(revision: String = "v1", approval: String = "approved-v1",
                             digest: String? = nil, expires: Date? = nil,
                             regions: Set<String>? = ["FR"]) -> AdaptiveMaterialEdition {
        AdaptiveMaterialEdition(source: videoSource, revision: revision,
                                sourceDigest: digest ?? AdaptiveMaterialProvider.captionDigest(segments),
                                approvalRevision: approval, target: "fr", expiresAt: expires ?? now.addingTimeInterval(600),
                                regions: regions, renditions: videoRenditions)
    }

    static func articleEdition(revision: String = "a1", approval: String = "approved-a1") -> AdaptiveMaterialEdition {
        AdaptiveMaterialEdition(source: articleSource, revision: revision,
                                sourceDigest: AdaptiveMaterialProvider.articleDigest(article), approvalRevision: approval,
                                target: "fr", expiresAt: now.addingTimeInterval(600), regions: ["FR"],
                                renditions: articleRenditions)
    }
}

@MainActor
struct AdaptiveMaterialTests {
    @Test func pairedLearnersSelectDifferentWindowsWithoutChangingSourceOrLevel() throws {
        let f = AdaptiveMaterialFixtures.self
        let edition = f.videoEdition()
        let provider = AdaptiveMaterialProvider { source, _ in source == f.videoSource ? edition : nil }
        func choose(_ needs: Set<String>, level: CEFRLevel = .A2) -> AdaptiveMaterialChoice? {
            provider.clip(source: f.videoSource, segments: f.segments, duration: 180,
                          scope: f.scope(level: level), needs: needs, now: f.now)
        }
        let a = try #require(choose([f.conceptA]))
        let b = try #require(choose([f.conceptB]))
        #expect(a.edition.source == b.edition.source && a.scope == b.scope)
        #expect(a.rendition.id == "clip-a" && b.rendition.id == "clip-b")
        #expect(a.matchedConcepts == [f.conceptA] && b.matchedConcepts == [f.conceptB])
        #expect(a.reason.contains(f.conceptA) && b.reason.contains(f.conceptB))
        // No matching evidence and an empty signal both retain the same strongest control.
        #expect(choose([])?.rendition.id == "clip-a")
        #expect(choose(["fixture.unobserved"])?.rendition.id == "clip-a")
        #expect(choose([])?.reason == "Strongest eligible rendition")
        // The exact same authored candidates support both levels, not rewritten copies.
        #expect(choose([], level: .B1)?.rendition == choose([])?.rendition)
        #expect(choose([f.conceptB], level: .B1)?.rendition == b.rendition)
    }

    @Test func pairedLearnersSelectVettedRenditionsOfTheSameArticle() throws {
        let f = AdaptiveMaterialFixtures.self
        let edition = f.articleEdition()
        let provider = AdaptiveMaterialProvider { source, _ in source == f.articleSource ? edition : nil }
        func choose(_ needs: Set<String>, level: CEFRLevel = .A2) -> AdaptiveMaterialChoice? {
            provider.article(source: f.articleSource, article: f.article, scope: f.scope(level: level), needs: needs, now: f.now)
        }
        let a = try #require(choose([f.conceptA]))
        let b = try #require(choose([f.conceptB]))
        #expect(a.edition.source == b.edition.source && a.scope == b.scope)
        #expect(a.rendition.id == "article-a" && b.rendition.id == "article-b")
        #expect(a.matchedConcepts == [f.conceptA] && b.matchedConcepts == [f.conceptB])
        #expect(choose([])?.rendition.id == "article-a")
        #expect(choose(["fixture.unobserved"])?.rendition.id == "article-a")
        #expect(choose([], level: .B1)?.rendition == choose([])?.rendition)
        #expect(choose([f.conceptB], level: .B1)?.rendition == b.rendition)
        if case let .article(body, anchors) = b.rendition.content {
            #expect(anchors.count == 2)
            #expect(anchors.allSatisfy { f.article.body.contains($0) && body.contains($0) })
        } else { Issue.record("Expected a prepared article rendition") }

        // Claimed anchors must occur in both the source and the prepared rendition.
        let ungrounded = AdaptiveMaterialRendition(id: "bad-fact", levels: [.A2], concepts: [f.conceptB], quality: 100,
                                                    content: .article(body: "Le jardin ouvre demain. A fabricated claim.",
                                                                      factAnchors: ["A fabricated claim"]))
        let invalid = AdaptiveMaterialEdition(source: f.articleSource, revision: "a1", sourceDigest: edition.sourceDigest,
                                               approvalRevision: "approved-a1", target: "fr", expiresAt: edition.expiresAt,
                                               regions: ["FR"], renditions: [ungrounded])
        let invalidProvider = AdaptiveMaterialProvider { _, _ in invalid }
        #expect(invalidProvider.article(source: f.articleSource, article: f.article, scope: f.scope(),
                                        needs: [f.conceptB], now: f.now) == nil)
    }

    @Test func missingAuthorityOrMismatchedMaterialFallsBackWithoutAChoice() throws {
        let f = AdaptiveMaterialFixtures.self
        let valid = f.videoEdition()
        let scope = f.scope()
        func choose(_ edition: AdaptiveMaterialEdition?, segments: [TranscriptSegment]? = nil,
                    scope: AdaptiveMaterialScope? = nil, now: Date? = nil) -> AdaptiveMaterialChoice? {
            AdaptiveMaterialProvider { _, _ in edition }.clip(source: f.videoSource, segments: segments ?? f.segments,
                                                             duration: 180, scope: scope ?? f.scope(),
                                                             needs: [f.conceptB], now: now ?? f.now)
        }
        let choice = try #require(choose(valid))
        #expect(choose(nil) == nil) // unavailable resolver / no current approval
        #expect(choose(valid, segments: []) == nil) // no captions: leave the normal item unchanged
        #expect(choose(f.videoEdition(digest: "old-digest")) == nil)
        #expect(choose(f.videoEdition(expires: f.now)) == nil)
        #expect(choose(valid, scope: f.scope(region: nil)) == nil)
        #expect(choose(valid, scope: f.scope(region: "US")) == nil)
        #expect(choose(valid, scope: f.scope(level: .C2)) == nil)
        for audience in [AdaptiveMaterialScope.Audience.classroom, .kids] {
            var restricted = f.scope()
            restricted.audience = audience
            #expect(choose(valid, scope: restricted) == nil)
        }
        let revised = AdaptiveMaterialProvider { _, _ in f.videoEdition(revision: "v2") }
        let reapproved = AdaptiveMaterialProvider { _, _ in f.videoEdition(approval: "approved-v2") }
        let current = AdaptiveMaterialProvider { _, _ in valid }
        #expect(!revised.isCurrent(choice, scope: scope, now: f.now))
        #expect(!reapproved.isCurrent(choice, scope: scope, now: f.now))
        #expect(!AdaptiveMaterialProvider.unavailable.isCurrent(choice, scope: scope, now: f.now))
        #expect(!current.isCurrent(choice, scope: f.scope(region: "US"), now: f.now))
    }

    @Test func anUnavailableCatalogueDoesNotReadLearnerEvidence() {
        let f = AdaptiveMaterialFixtures.self
        var read = false
        func needs() -> Set<String> {
            read = true
            return [f.conceptA]
        }
        #expect(AdaptiveMaterialProvider.unavailable.clip(source: f.videoSource, segments: f.segments, duration: 180,
                                                         scope: f.scope(), needs: needs(), now: f.now) == nil)
        #expect(!read)
    }

    @Test func reportsLocalSelectionTimeWithAnExtendedTranscript() {
        let f = AdaptiveMaterialFixtures.self
        let segments = f.segments + (0..<240).map { index in
            TranscriptSegment(id: "background-\(index)", text: "Une phrase de fond sans nouveau fait.",
                              start: 125 + Double(index) * 5, duration: 3)
        }
        let clip = f.videoEdition(digest: AdaptiveMaterialProvider.captionDigest(segments))
        let article = f.articleEdition()
        let ready = AdaptiveMaterialProvider { source, _ in source == clip.source ? clip : article }
        let clock = ContinuousClock()
        let trials = 100
        var videos = 0
        var articles = 0
        let videoTime = clock.measure {
            for _ in 0..<trials {
                if ready.clip(source: clip.source, segments: segments, duration: 1_400,
                              scope: f.scope(), needs: [f.conceptB], now: f.now)?.rendition.id == "clip-b" { videos += 1 }
            }
        }
        let articleTime = clock.measure {
            for _ in 0..<trials {
                if ready.article(source: article.source, article: f.article, scope: f.scope(),
                                 needs: [f.conceptB], now: f.now)?.rendition.id == "article-b" { articles += 1 }
            }
        }
        #expect(videos == trials && articles == trials)
        print("Prepared selection, \(trials) calls: \(segments.count) caption lines \(videoTime), article \(articleTime)")
    }
}
