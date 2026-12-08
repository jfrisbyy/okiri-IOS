//
//  ArticleLayoutTests.swift
//  OkiriTests
//
//  The magazine reader's page plan: photos go where `afterParagraph` says (never two
//  stacked, never before the text), the pull quote is the longest fitting sentence of
//  the middle third and only in a long piece, long pieces get section breaks, credits
//  read "Photo: <credit> · <licence>" (or "Image: <outlet>" for the outlet's own), and a
//  rewrite's images, sources and kind reach the reader's article.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct ArticleLayoutTests {

    private func image(_ url: String, lead: Bool = false, after: Int? = nil, width: Int? = nil, height: Int? = nil,
                       credit: String = "Jane Doe", origin: String = "wikimedia", license: String = "cc-by-sa-4.0") -> ArticleImage {
        ArticleImage(url: "https://upload.example.org/\(url).jpg", isLead: lead, afterParagraph: after, credit: credit,
                     creditUrl: "https://commons.example.org/\(url)", alt: "alt \(url)", width: width, height: height,
                     origin: origin, license: license)
    }

    /// `count` paragraphs of `words` words each; paragraph `long` gets one long sentence.
    private func paragraphs(_ count: Int, words: Int = 40, long: Int? = nil) -> [String] {
        (0..<count).map { i in
            let filler = Array(repeating: "mot", count: words / 2).joined(separator: " ") + "."
            let tail = Array(repeating: "deux", count: words / 2).joined(separator: " ") + "."
            if i == long {
                return "Court. " + Array(repeating: "phrase", count: 20).joined(separator: " ") + " longue. " + filler
            }
            return filler + " " + tail
        }
    }

    // MARK: Paragraphs

    @Test func paragraphsSplitOnBlankLinesElseOnLines() {
        #expect(ArticleLayout.paragraphs(from: "Un.\n\nDeux\nsuite.\n\n\nTrois.") == ["Un.", "Deux\nsuite.", "Trois."])
        #expect(ArticleLayout.paragraphs(from: "Un.\nDeux.\n  \n") == ["Un.\nDeux."], "a trailing blank line still means blank-line paragraphs")
        #expect(ArticleLayout.paragraphs(from: "  Un. \n Deux.\r\n") == ["Un.", "Deux."])
        #expect(ArticleLayout.paragraphs(from: "Un.\nDeux.") == ["Un.", "Deux."])
        #expect(ArticleLayout.paragraphs(from: "   ").isEmpty)
    }

    // MARK: Photos

    @Test func inlinePhotosFollowTheirParagraph() {
        let plan = ArticleLayout.plan(paragraphs: paragraphs(4, words: 10),
                                      images: [image("lead", lead: true), image("b", after: 2), image("a", after: 0)])
        #expect(plan.lead?.url.hasSuffix("lead.jpg") == true)
        #expect(plan.segments.map(\.id) == ["p0", "f\(image("a", after: 0).id)", "p1", "p2", "f\(image("b", after: 2).id)", "p3"])
    }

    @Test func photosNeverStackAndNeverLeaveTheText() {
        let plan = ArticleLayout.plan(paragraphs: paragraphs(3, words: 10),
                                      images: [image("a", after: 1), image("b", after: 1), image("c", after: 9), image("d", after: -3)])
        let slots = plan.segments.enumerated().compactMap { idx, seg -> Int? in
            if case .figure = seg { return idx } else { return nil }
        }
        // d (clamped to 0) after p0, a after p1, b moves to p2, c finds no free slot.
        #expect(plan.segments.map(\.id).filter { $0.hasPrefix("p") } == ["p0", "p1", "p2"])
        #expect(slots.count == 3)
        #expect(plan.inlineImages.map { $0.url.components(separatedBy: "/").last } == ["d.jpg", "a.jpg", "b.jpg"])
        #expect(plan.lead == nil, "no lead: the text-first masthead")
    }

    @Test func anUnplacedFirstPhotoIsTheLeadAndHttpIsNeverShown() {
        let http = ArticleImage(url: "http://example.org/x.jpg", isLead: false, afterParagraph: 0, credit: "X", origin: "stock", license: "pexels")
        let plan = ArticleLayout.plan(paragraphs: paragraphs(2, words: 10), images: [image("first"), http])
        #expect(plan.lead?.url.hasSuffix("first.jpg") == true)
        #expect(plan.inlineImages.isEmpty)
    }

    @Test func portraitPhotosAreInsetAndSizesAreClamped() {
        let tall = image("tall", after: 0, width: 600, height: 1200)
        let wide = image("wide", after: 1, width: 4000, height: 500)
        #expect(tall.isPortrait && !wide.isPortrait)
        #expect(tall.aspectRatio == Tuning.articleImageMinAspect)
        #expect(wide.aspectRatio == Tuning.articleImageMaxAspect)
        #expect(image("n").aspectRatio == nil && image("n").displayAspectRatio == Tuning.articleImageDefaultAspect)
        let plan = ArticleLayout.plan(paragraphs: paragraphs(3, words: 10), images: [tall, wide])
        #expect(plan.segments.contains(.figure(tall, .inset)) && plan.segments.contains(.figure(wide, .fullWidth)))
    }

    // MARK: Credits

    @Test func creditLinesNameThePhotographerAndTheLicence() {
        #expect(image("a").creditLine == "Photo: Jane Doe · CC BY-SA 4.0")
        #expect(image("a", credit: "Photo: Jane Doe / Unsplash", origin: "stock", license: "unsplash").creditLine
                == "Photo: Jane Doe / Unsplash", "the licence is not repeated when the credit names it")
        #expect(image("a", credit: "Jane Doe", origin: "stock", license: "pexels").creditLine == "Photo: Jane Doe · Pexels Licence")
        #expect(image("a", credit: "Image: Le Monde", origin: "search_result", license: "source").creditLine == "Image: Le Monde")
        #expect(image("a", credit: "  ", origin: "stock", license: "pexels").creditLine == nil)
        #expect(image("a", license: "cc-by-2.0").licenseLabel == "CC BY 2.0")
        #expect(image("a", license: "cc0").licenseLabel == "CC0")
    }

    @Test func wireImagesNeedHttpsAndCreditTheOutletForItsOwnPhoto() throws {
        let json = """
        [{"url":"https://img.example.com/a.jpg","lead":true,"afterParagraph":null,"credit":null,"origin":"search_result"},
         {"url":"https://img.example.com/b.jpg","afterParagraph":2,"credit":"Ann Lee","width":800,"height":600,"license":"cc-by-4.0","origin":"wikimedia","alt":"A bridge"},
         {"url":"http://img.example.com/c.jpg","afterParagraph":1},
         {"url":"https://img.example.com/d.jpg","width":"wide"}]
        """
        let wire = try JSONDecoder().decode([ArticleImageWire].self, from: Data(json.utf8))
        let images = wire.compactMap { $0.image(outletCredit: "Le Monde") }
        #expect(images.count == 3)
        #expect(images[0].isLead && images[0].creditLine == "Image: Le Monde")
        #expect(images[1].afterParagraph == 2 && images[1].creditLine == "Photo: Ann Lee · CC BY 4.0" && images[1].spokenDescription == "A bridge")
        #expect(images[2].width == nil, "a malformed size is dropped, not the photo")
    }

    // MARK: Pull quote

    @Test func pullQuoteIsTheLongestFittingSentenceOfTheMiddleThird() throws {
        let text = paragraphs(9, words: 30, long: 4)
        let quote = try #require(ArticleLayout.pullQuote(paragraphs: text))
        #expect(quote.paragraph == 4 && quote.text.hasPrefix("phrase") && quote.text.hasSuffix("longue."))
        let again = try #require(ArticleLayout.pullQuote(paragraphs: text))
        #expect(again.paragraph == quote.paragraph && again.text == quote.text, "the same every time")
        let plan = ArticleLayout.plan(paragraphs: text, images: [])
        let ids = plan.segments.map(\.id)
        #expect(ids.firstIndex(of: "q") == ids.firstIndex(of: "p5").map { $0 + 1 }, "after the paragraph that follows its own")
    }

    @Test func aShortPieceHasNoPullQuoteNorSectionBreaks() {
        let short = paragraphs(4, words: 30, long: 1)
        #expect(ArticleLayout.pullQuote(paragraphs: short) == nil)
        let plan = ArticleLayout.plan(paragraphs: short, images: [])
        #expect(plan.segments.allSatisfy { if case .paragraph = $0 { return true } else { return false } })
    }

    @Test func aLongPieceIsBrokenIntoSectionsAwayFromPhotos() {
        let text = paragraphs(12, words: 20)
        let plan = ArticleLayout.plan(paragraphs: text, images: [image("a", after: 3)])
        let breaks = plan.segments.compactMap { seg -> Int? in
            if case .sectionBreak(let n) = seg { return n } else { return nil }
        }
        #expect(breaks == [7], "3 holds a photo, 11 is the last paragraph")
    }

    @Test func sentencesKeepTheirClosingQuotes() {
        #expect(ArticleLayout.sentences(in: "Il dit : « Oui. » Puis il part. Fin")
                == ["Il dit : « Oui. »", "Puis il part.", "Fin"])
        #expect(ArticleLayout.sentences(in: "Prix 3.5 euros. Bon!") == ["Prix 3.5 euros.", "Bon!"])
    }

    // MARK: Reading time and drop cap

    @Test func readingTimeFollowsTheLevel() {
        let text = Array(repeating: "mot", count: 240).joined(separator: " ")
        #expect(ArticleLayout.readingMinutes(text, level: .A1) == 4)
        #expect(ArticleLayout.readingMinutes(text, level: .C2) == 2)
        #expect(ArticleLayout.readingMinutes("", level: .B1) == 1)
    }

    @Test func dropCapOnlyOnALetterInALongEnoughParagraph() {
        let cap = ArticleLayout.dropCap(for: "élan", paragraphWords: 30)
        #expect(cap?.cap == "É" && cap?.rest == "lan")
        #expect(ArticleLayout.dropCap(for: "«", paragraphWords: 30) == nil)
        #expect(ArticleLayout.dropCap(for: "2026", paragraphWords: 30) == nil)
        #expect(ArticleLayout.dropCap(for: "Le", paragraphWords: 3) == nil)
    }

    // MARK: Article

    @Test func theCardsLeadStandsInWhenTheArticleListsNoPhotos() {
        var article = NewsArticle(id: "a", title: "T", summary: "", source: "Le Monde", category: nil, region: nil,
                                  imageUrl: "https://img.example.com/lead.jpg", publishedAt: nil, body: "Un.\n\nDeux.")
        article.imageCredit = "Image: Le Monde"
        #expect(article.leadImage?.creditLine == "Image: Le Monde")
        #expect(article.allImages.count == 1 && !article.hasInlineImages)

        var other = article
        other.images = [image("lead", lead: true), image("in", after: 0)]
        other.kind = .discover
        other.sources = [ArticleSourceRef(url: "https://en.wikipedia.org/wiki/X", title: nil, host: "en.wikipedia.org", shareAlike: true)]
        let merged = article.withMedia(from: other)
        #expect(merged.body == article.body && merged.hasInlineImages && merged.kind == .discover)
        #expect(merged.leadImage?.url.hasSuffix("lead.jpg") == true && merged.allImages.count == 2)
        #expect(merged.sources.first?.label == "en.wikipedia.org")
    }
}
