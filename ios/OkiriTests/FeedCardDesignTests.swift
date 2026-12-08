//
//  FeedCardDesignTests.swift
//  OkiriTests
//
//  Wave 5, the card overhaul: the view-free rules every feed card is drawn by.
//   • the headline sandwich: stages by level, each stage's block, degrading when the
//     server sent no native headline or no target line, the language name from the
//     config (never hard-coded), the v2 fields decoded from the fixture, dropped when
//     too long, and kept across a relaunch by the cache;
//   • `SourceRef`: what a card's creator name opens (channel, outlet, Okiri's own pieces,
//     an official account) and when it opens nothing;
//   • families, kickers, palettes (white text at AA on every one), covers (photo or a
//     designed typographic cover, never blank; stable variants), headline sizes, the
//     creator row (a summary credited to Okiri with the outlet named), and the chrome
//     plan (creator row or details pill, a Short's title line, the badges).
//  French and the synthetic "xx" throughout. No target-language text.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct FeedCardDesignTests {
    private let now = EngineFixtures.now
    private let utc = TimeZone(identifier: "UTC")!
    private let channel = "UC" + String(repeating: "a", count: 22)

    // MARK: Builders

    private func video(_ id: String, kind: FeedKind = .short, channelId: String? = nil, targetAudio: Bool = true,
                       topic: FeedTopic = .comedy, language: String = "fr") -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        var item = FeedItem(id: "yt:\(videoId)", kind: kind, topic: topic, level: .A2, title: "t-\(id)",
                            source: FeedSource(creator: "Creator \(id)", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: videoId, durationSeconds: 300, clipStart: kind == .clip ? 10 : nil,
                                             clipEnd: kind == .clip ? 40 : nil, isShort: kind == .short,
                                             thumbnailUrl: "https://i.ytimg.com/vi/\(videoId)/hq.jpg",
                                             isTargetLanguageAudio: targetAudio, requiresTargetTranscript: !targetAudio))
        item.channelId = channelId
        return item
    }

    private func summary(_ id: String, language: String, bucket: String = "country", imageUrl: String? = nil,
                         title: String = "headline") -> FeedItem {
        var item = FeedItem(id: "news:\(id):\(language):A2", kind: .news, topic: .news, level: .A2, title: title,
                            source: FeedSource(creator: "Okiri", platform: .okiri, url: "https://example.com/a",
                                               groupKey: "outlet:example.com"),
                            publishedAt: now)
        let credit = FeedNewsCredit(storyId: id, outletId: "example.com", outletName: "Example Outlet",
                                    originalUrl: "https://example.com/a", summaryLevel: .A2, sourceLanguage: "en",
                                    bucket: bucket)
        item.newsCredit = credit
        item.article = PoolFeedDecoding.newsArticle(id: item.id, title: title, text: "body", credit: credit,
                                                    topic: .news, publishedAt: now)
        if let imageUrl {
            var article = item.article!
            article = NewsArticle(id: article.id, title: article.title, summary: article.summary, source: article.source,
                                  category: nil, region: nil, imageUrl: imageUrl, publishedAt: now, body: article.body)
            item.article = article
        }
        return item
    }

    // MARK: - Headline sandwich

    @Test func theStageFlipsWithTheLearnersLevel() {
        #expect(HeadlineStage.stage(level: .A1) == .nativeFirst)
        #expect(HeadlineStage.stage(level: .A2) == .targetFirst)
        #expect(HeadlineStage.stage(level: .B1) == .targetOnly)
        #expect(HeadlineStage.stage(level: .C2) == .targetOnly)
        // Thresholds come from Tuning and can move.
        #expect(HeadlineStage.stage(level: .A2, targetFirstFrom: .B1, targetOnlyFrom: .B2) == .nativeFirst)
        #expect(Tuning.feedHeadlineTargetFirstLevel.order < Tuning.feedHeadlineTargetOnlyLevel.order)
    }

    @Test func eachStageBuildsItsBlockWithTheConfigsLanguageName() {
        for language in TargetLanguageConfig.testRuns {
            let read = "Read it in \(language.displayName)"
            let first = HeadlineSandwich.make(title: "T", nativeHeadline: "N", targetLine: "L", stage: .nativeFirst,
                                              languageName: language.displayName)
            #expect(first.stage == .nativeFirst && first.primary == "N" && !first.primaryIsTarget)
            #expect(first.secondary == "L" && first.revealOnHold == nil && first.readLabel == read)
            #expect(!first.showsSummary, "a beginner's card stays one easy line")

            let second = HeadlineSandwich.make(title: "T", nativeHeadline: "N", targetLine: "L", stage: .targetFirst,
                                               languageName: language.displayName)
            #expect(second.stage == .targetFirst && second.primary == "T" && second.primaryIsTarget)
            #expect(second.secondary == nil && second.revealOnHold == "N" && second.hasHoldReveal)
            #expect(second.showsSummary)

            let third = HeadlineSandwich.make(title: "T", nativeHeadline: "N", targetLine: "L", stage: .targetOnly,
                                              languageName: language.displayName)
            #expect(third.primary == "T" && third.secondary == nil && third.revealOnHold == nil)
            #expect(!third.readLabel.contains(language.code == "xx" ? "French" : "Synthetic"))
        }
    }

    @Test func theSandwichDegradesWithoutInventingText() {
        // No native headline: the target headline leads at every stage, nothing to reveal.
        for stage in HeadlineStage.allCases {
            let s = HeadlineSandwich.make(title: "T", nativeHeadline: "  ", targetLine: "L", stage: stage, languageName: "X")
            #expect(s.primary == "T" && s.primaryIsTarget && s.revealOnHold == nil && s.stage == .targetOnly)
        }
        // No target line: the target headline sits under the native one.
        let noLine = HeadlineSandwich.make(title: "T", nativeHeadline: "N", targetLine: nil, stage: .nativeFirst, languageName: "X")
        #expect(noLine.primary == "N" && noLine.secondary == "T")
        // A native headline equal to the title is not a native headline.
        let same = HeadlineSandwich.make(title: "T", nativeHeadline: "T", targetLine: "L", stage: .targetFirst, languageName: "X")
        #expect(same.revealOnHold == nil)
        #expect(HeadlineSandwich.readLabel(languageName: " ") == "Read it")
        #expect(HeadlineSandwich.revealHint(nativeLanguageName: "English") == "Shows the headline in English")
    }

    @Test func theFieldsDecodeFromTheFixtureAndNeverCrossLanguages() throws {
        let tree = try FeedTopicTreeTests.shippedTree()
        let fr = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response.json")
        let frPage = try #require(PoolFeedDecoding.page(fr, request: nil, language: .french, tree: tree))
        let news = try #require(frPage.items.first { $0.kind == .news })
        #expect(news.nativeHeadline == "FIXTURE NATIVE HEADLINE 0001")
        #expect(news.targetLine == "FIXTURE TARGET LINE 0001")
        #expect(frPage.items.filter { $0.kind != .news }.allSatisfy { $0.nativeHeadline == nil && $0.targetLine == nil })

        let xx = TargetLanguageConfig.synthetic()
        let xxResponse = try FeedContractFixtures.decode(FeedV2Response.self, "feed_v2_response_xx.json")
        let xxPage = try #require(PoolFeedDecoding.page(xxResponse, request: nil, language: xx, tree: tree))
        #expect(xxPage.items.allSatisfy { $0.nativeHeadline == nil && $0.targetLine == nil })
    }

    @Test func tooLongOrBlankFieldsAreDroppedNotCut() {
        let long = String(repeating: "a", count: FeedContract.maxNativeHeadlineChars + 1)
        #expect(HeadlineSandwichWire.clean(long, max: FeedContract.maxNativeHeadlineChars) == nil)
        #expect(HeadlineSandwichWire.clean("  x  ", max: 5) == "x")
        #expect(HeadlineSandwichWire.clean("   ", max: 5) == nil)
        #expect(HeadlineSandwichWire.clean(nil, max: 5) == nil)
    }

    @Test func theCacheKeepsTheFieldsAcrossARelaunch() throws {
        for language in TargetLanguageConfig.testRuns {
            var item = summary("c1", language: language.code)
            item.nativeHeadline = "N"
            item.targetLine = "L"
            let cached = try #require(CachedFeedV2(item: item))
            let data = try JSONEncoder().encode(cached)
            let back = try JSONDecoder().decode(CachedFeedV2.self, from: data)
            var restored = summary("c1", language: language.code)
            back.apply(to: &restored)
            #expect(restored.nativeHeadline == "N" && restored.targetLine == "L")
        }
    }

    // MARK: - SourceRef

    @Test func aCardsCreatorNameOpensItsSource() {
        for language in TargetLanguageConfig.testRuns {
            let withChannel = video("v1", channelId: channel, language: language.code)
            #expect(SourceRef.of(withChannel) == SourceRef(kind: .video, id: channel, platform: .youtube, name: "Creator v1"))
            #expect(SourceRef.of(video("v2", channelId: nil)) == nil, "no channel id: no page")
            #expect(SourceRef.of(video("v3", channelId: "not-a-channel")) == nil)

            let news = summary("n1", language: language.code)
            #expect(SourceRef.of(news) == SourceRef(kind: .news, id: "example.com", platform: .news, name: "Example Outlet"))
            #expect(SourceRef.of(summary("s1", language: language.code, bucket: "story"))?.kind == .story)
            #expect(SourceRef.of(summary("s1", language: language.code, bucket: "story"))?.id == SourceRef.okiriStoriesRef)
            #expect(SourceRef.of(summary("d1", language: language.code, bucket: "discover"))?.id == SourceRef.okiriRef)

            var official = video("o1", channelId: channel)
            official.official = FeedOfficialCredit(account: "sports", name: "Okiri Sports", followRef: "sports.okiri.app")
            #expect(SourceRef.of(official) == SourceRef(kind: .official, id: "sports.okiri.app", platform: .okiri, name: "Okiri Sports"))
            #expect(SourceRef.of(official)?.key == "official:sports.okiri.app")

            let practice = FeedItem(id: "micro:c:d", kind: .microLesson, topic: .learning, level: .A1, title: "x",
                                    source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
            #expect(SourceRef.of(practice) == nil)
        }
    }

    // MARK: - Families and palettes

    @Test func everyCardHasAFamilyAndKicker() {
        #expect(FeedCardFamily.of(video("a")) == .video)
        #expect(FeedCardFamily.of(video("m", topic: .music)) == .music)
        var official = video("o")
        official.official = FeedOfficialCredit(account: "okiri", name: "Okiri", followRef: "okiri.app")
        #expect(FeedCardFamily.of(official) == .official)
        #expect(FeedCardFamily.of(summary("n", language: "fr")) == .news)
        #expect(FeedCardFamily.of(summary("s", language: "fr", bucket: "story")) == .story)
        #expect(FeedCardFamily.of(summary("d", language: "fr", bucket: "discover")) == .discover)

        func practice(_ id: String, _ kind: FeedKind) -> FeedItem {
            FeedItem(id: id, kind: kind, topic: .learning, level: .A1, title: "x",
                     source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        }
        let pack = practice(MicroPackFlow.cardId(kind: .phrase, itemId: "p1"), .microLesson)
        #expect(FeedCardFamily.of(pack) == .pack && FeedCardFamily.kicker(for: pack) == "Phrase pack")
        #expect(FeedCardFamily.of(practice("\(PackReview.cardIdPrefix)2026-12-08:g1", .microLesson)) == .review)
        #expect(FeedCardFamily.of(practice("micro:c:d", .microLesson)) == .lesson)
        #expect(FeedCardFamily.of(practice("check:g", .quickCheck)) == .check)
        #expect(FeedCardFamily.of(practice("speak:1", .speakPrompt)) == .speak)
        #expect(FeedCardFamily.of(practice("scene:talk", .talkScene)) == .talk)
        #expect(FeedCardFamily.of(practice("scene:text", .textScene)) == .text)
        #expect(FeedCardFamily.of(practice("progress:1", .progress)) == .progress)
        for family in FeedCardFamily.allCases {
            #expect(!family.kicker.isEmpty && !family.systemImage.isEmpty)
        }
    }

    @Test func whiteTextReadsOnEveryPalette() {
        for family in FeedCardFamily.allCases {
            let p = family.palette
            #expect(p.whiteTextReads(), "\(family): top \(FeedCardPalette.whiteContrast(onHex: p.top))")
            #expect(FeedCardPalette.luminance(hex: p.glow) != nil)
        }
        #expect(FeedCardPalette.whiteContrast(onHex: "000000") > 20)
        #expect(FeedCardPalette.whiteContrast(onHex: "FFFFFF") < 1.01)
        #expect(FeedCardPalette.luminance(hex: "nope") == nil)
    }

    // MARK: - Covers and headlines

    @Test func anArticleShowsItsPhotoElseADesignedCoverNeverBlank() {
        for language in TargetLanguageConfig.testRuns {
            let photo = summary("p", language: language.code, imageUrl: "https://images.example.com/a.jpg")
            #expect(FeedCardCover.of(photo) == .image(url: "https://images.example.com/a.jpg"))
            let insecure = summary("h", language: language.code, imageUrl: "http://images.example.com/a.jpg")
            guard case .typographic(let variant) = FeedCardCover.of(insecure) else {
                Issue.record("an http photo is not loadable")
                return
            }
            #expect((0..<Tuning.feedCardCoverVariants).contains(variant))
            guard case .typographic = FeedCardCover.of(summary("none", language: language.code)) else {
                Issue.record("no photo gives the typographic cover")
                return
            }
        }
        #expect(FeedCardCover.of(video("t")) == .image(url: "https://i.ytimg.com/vi/t__________/hq.jpg"))
    }

    @Test func coverVariantsAreStableAndSpread() {
        let ids = (0..<200).map { "news:story-\($0):fr:A2" }
        let variants = ids.map { FeedCardCover.variant(for: $0) }
        #expect(variants == ids.map { FeedCardCover.variant(for: $0) }, "stable")
        #expect(Set(variants).count == Tuning.feedCardCoverVariants, "every variant is used")
        #expect(FeedCardCover.variant(for: "x", count: 1) == 0)
        #expect(FeedCardCover.watermark(for: "  élan") == "É")
        #expect(FeedCardCover.watermark(for: "42 things") == nil)
        for v in 0..<8 {
            let c = FeedCardCover.glowCenter(variant: v)
            #expect((0...1).contains(c.x) && (0...1).contains(c.y))
        }
    }

    @Test func headlinesAreSetBigWhenShort() {
        let sizes = Tuning.feedCardHeadlineSizes
        #expect(FeedCardHeadline.size(for: String(repeating: "a", count: 10)) == sizes[0])
        #expect(FeedCardHeadline.size(for: String(repeating: "a", count: Tuning.feedCardHeadlineShortChars + 1)) == sizes[1])
        #expect(FeedCardHeadline.size(for: String(repeating: "a", count: Tuning.feedCardHeadlineMediumChars + 1)) == sizes[2])
        #expect(sizes[0] > sizes[1] && sizes[1] > sizes[2])
        #expect(FeedCardHeadline.size(for: "a", sizes: [20]) == 20)
    }

    // MARK: - Creator row

    @Test func aSummaryNamesTheOutletButIsCreditedToOkiri() {
        for language in TargetLanguageConfig.testRuns {
            let news = summary("n", language: language.code)
            let line = FeedCreatorLine.of(news, locale: Locale(identifier: "en_GB"), timeZone: utc)
            #expect(line.name == "Example Outlet" && line.opensSource && line.monogram == "E")
            #expect(line.detail?.hasPrefix(FeedV2NewsSummary.creditLabel) == true)
            #expect(line.accessibilityLabel == news.newsCreditLine(locale: Locale(identifier: "en_GB"), timeZone: utc))
            #expect(line.accessibilityHint == "Opens Example Outlet's page")
        }
    }

    @Test func aVideosRowNamesTheChannelAndThePlatform() {
        let line = FeedCreatorLine.of(video("v", channelId: channel))
        #expect(line.name == "Creator v" && line.detail == "YouTube" && line.opensSource && !line.isOfficial)
        let noPage = FeedCreatorLine.of(video("w"))
        #expect(!noPage.opensSource && noPage.accessibilityHint == "Shows details about this card")
        var official = video("o")
        official.official = FeedOfficialCredit(account: "news", name: "Okiri News", followRef: "news.okiri.app")
        let o = FeedCreatorLine.of(official)
        #expect(o.name == "Okiri News" && o.isOfficial && o.source?.kind == .official)
        #expect(FeedCreatorLine.monogram(for: "  ") == "•")
        #expect(FeedCreatorLine.monogram(for: "9 lives") == "9")
    }

    // MARK: - Chrome

    @Test func theChromeShowsTheRightCreatorSlotTitleAndBadges() {
        for language in TargetLanguageConfig.testRuns {
            let short = video("s")
            #expect(FeedCardChrome.creatorSlot(for: short) == .creatorRow)
            #expect(FeedCardChrome.showsTitleLine(for: short))
            #expect(!FeedCardChrome.showsTitleLine(for: video("c", kind: .clip)))
            #expect(FeedCardChrome.creatorSlot(for: summary("n", language: language.code)) == .hidden)
            let practice = FeedItem(id: "micro:c:d", kind: .microLesson, topic: .learning, level: .A1, title: "x",
                                    source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
            #expect(FeedCardChrome.creatorSlot(for: practice) == .detailsPill)
            #expect(FeedCardChrome.badges(for: practice, nativeCode: "en", targetCode: language.code).isEmpty)

            // A reverse video (native audio, target subtitles) shows its language pair first.
            var reverse = video("r", kind: .clip, targetAudio: false, topic: .music)
            reverse.official = FeedOfficialCredit(account: "okiri", name: "Okiri", followRef: "okiri.app")
            let badges = FeedCardChrome.badges(for: reverse, nativeCode: "en", targetCode: language.code)
            #expect(badges == [.reverse("EN → \(language.code.uppercased())"), .music], "capped at two, in order")
            #expect(FeedCardChrome.badges(for: reverse, nativeCode: "en", targetCode: language.code, limit: 5).count == 3)
            #expect(FeedCardChrome.badges(for: video("t"), nativeCode: "en", targetCode: language.code).isEmpty)
            #expect(badges[0].accessibilityLabel(nativeName: "English", targetName: language.displayName)
                    == "English audio with \(language.displayName) subtitles")
        }
    }

    @Test func theCardContextReadsTheLearnersLevelAndLanguages() {
        for language in TargetLanguageConfig.testRuns {
            let store = EngineFixtures.store()
            let model = FeedModel(store: store, language: language, sources: FeedSources(fetch: { _ in FeedSourceBatch() },
                                                                                        transcript: { _ in .noCaptions }), seed: 1)
            let context = model.cardContext
            #expect(context.targetName == language.displayName && context.targetCode == language.code)
            #expect(context.nativeName == store.currentLanguagePair.native.label)
            #expect(context.stage == HeadlineStage.stage(level: store.learnerLevel))
            let a1 = FeedCardContext(level: .A1, targetName: language.displayName, targetCode: language.code,
                                     nativeName: "English", nativeCode: "en")
            #expect(a1.stage == .nativeFirst)
        }
    }
}
