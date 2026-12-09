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
            let videos = FeedSourceService.curatedVideoItems(language: request.language)
            batch.items = FeedSourceService.deduplicated((articles + videos).filter { request.includes($0.kind) })
            return batch
        }, transcript: { _ in .segments(captionLines, language: .french, origin: .nativeFrench) })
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
