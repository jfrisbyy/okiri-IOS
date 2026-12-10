//
//  NativeKitFixture.swift
//  Okiri
//
//  DEBUG only. `-okiri-native-kit-fixture` gives the feed a fixed, network-free candidate source for the
//  native kit's screenshot run (ios/OkiriUITests/NativeKitScreenshotTests.swift): the curated videos the
//  app already bundles as its stand-ins with a short stand-in caption track, and the bundled preview
//  articles (a news summary, a discover piece, a story). The feed around them is the real one: the same model, ranker, cards and chrome.
//  Nothing here ships: the whole file is compiled out of release builds.
//

#if DEBUG
import Foundation

enum NativeKitFixture {
    nonisolated static let launchArgument = "-okiri-native-kit-fixture"

    nonisolated static var isOn: Bool { ProcessInfo.processInfo.arguments.contains(launchArgument) }

    /// A fixed seed, so the ranker composes the same feed on every run.
    nonisolated static let seed: UInt64 = 24

    /// The bundled preview articles as feed cards.
    @MainActor
    static func articleItems() -> [FeedItem] {
        FeedSourceService.items(from: [ArticlePreviewData.news, ArticlePreviewData.discover, ArticlePreviewData.story])
    }

    /// One page of bundled candidates; no captions are fetched.
    nonisolated static var sources: FeedSources {
        FeedSources(fetch: { request in
            var batch = FeedSourceBatch()
            guard request.page == 0 else { return batch }
            let articles = await articleItems()
            let videos = FeedSourceService.curatedVideoItems(language: request.language) + videoItems
            batch.items = FeedSourceService.deduplicated((articles + videos).filter { request.includes($0.kind) })
            return batch
        }, transcript: { _ in .segments(captionLines, language: .french, origin: .nativeFrench) })
    }

    /// Stand-in video posts, one for each caption look (`FeedLooks` picks the look from the post's id,
    /// its topic and its title): open-licence films on YouTube, titled as fixtures. A video the
    /// simulator cannot play stays in this feed (`FeedView.videoUnavailable`), so the looks can be
    /// captured without a working player.
    nonisolated static var videoItems: [FeedItem] {
        [video("YE7VzlLtp-4", title: "Fixture film: a morning by the water", short: true),          // caption
         video("WhWc3b3KhnY", title: "Fixture film: the question at the market", short: true),      // quote
         video("aqz-KE-bpKQ", title: "Le matin, tout commence", short: true),                       // cover
         video("eRsGyueVLvQ", title: "Fixture film: words to catch", short: true),                  // words
         video("TLkA0RELQ1g", title: "Fixture song", short: true, topic: .music),                   // lyrics
         video("R6MlUcmOul8", title: "Fixture film: along the coast", short: false),                // wide, caption
         video("SkVqJ1SGeL0", title: "Fixture film: the wide words", short: false),                 // wide, words
         video("Y-rmzh0PI3c", title: "Fixture podcast: a quiet voice", short: false)]               // wide, podcast
    }

    private nonisolated static func video(_ id: String, title: String, short: Bool,
                                          topic: FeedTopic = .entertainment) -> FeedItem {
        var video = FeedVideo(videoId: id, durationSeconds: short ? 24 : 600, isShort: short,
                              thumbnailUrl: "https://i.ytimg.com/vi/\(id)/hqdefault.jpg",
                              isTargetLanguageAudio: true, requiresTargetTranscript: false)
        if !short {
            video.clipStart = 0
            video.clipEnd = 24
        }
        return FeedItem(id: "yt:\(id)", kind: short ? .short : .clip, topic: topic, level: .A2, title: title,
                        source: FeedSource(creator: "Fixture Studio \(id.prefix(2).uppercased())", platform: .youtube, url: nil),
                        video: video)
    }

    /// A short stand-in caption track (the same for every fixture video), so the screenshot run shows the
    /// caption looks without fetching anything. The first line starts at zero: it is on screen before
    /// the player has moved. Fixture text, never shipped.
    nonisolated static var captionLines: [TranscriptSegment] {
        let lines = ["Tout commence ici, au bord de l'eau.", "On regarde, puis on écoute.",
                     "La lumière change très vite.", "Et maintenant, à toi de parler.",
                     "On recommence demain matin.", "À bientôt, et merci."]
        return lines.enumerated().map { index, text in
            TranscriptSegment(id: "fixture-\(index)", text: text, start: Double(index) * 4, duration: 4)
        }
    }
}
#endif
