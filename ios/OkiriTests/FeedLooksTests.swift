import Foundation
import Testing
@testable import Okiri

/// Native kit: a post's look is a stable, pure choice that never depends on the launch.
struct FeedLooksTests {
    private static func video(_ id: String, short: Bool = true, topic: FeedTopic = .entertainment,
                              title: String = "Video", creator: String = "Channel") -> FeedItem {
        FeedItem(id: "yt:\(id)", kind: short ? .short : .clip, topic: topic, level: .A1, title: title,
                 source: FeedSource(creator: creator, platform: .youtube, url: nil),
                 video: FeedVideo(videoId: id, durationSeconds: 30, isShort: short, thumbnailUrl: "",
                                  isTargetLanguageAudio: true, requiresTargetTranscript: false))
    }

    @Test func stableIndexIsFixedAndInRange() {
        #expect(FeedLooks.stableIndex("yt:abc", count: 4) == FeedLooks.stableIndex("yt:abc", count: 4))
        #expect(FeedLooks.stableIndex("anything", count: 1) == 0)
        #expect(FeedLooks.stableIndex("anything", count: 0) == 0)
        for n in 0..<200 {
            let index = FeedLooks.stableIndex("yt:item\(n)", count: 4)
            #expect((0..<4).contains(index))
        }
        // FNV-1a of "a" is 0xaf63dc4c8601ec8c: a fixed value, so the choice cannot drift between launches.
        #expect(FeedLooks.stableIndex("a", count: 1_000) == Int(0xaf63dc4c8601ec8c as UInt64 % 1_000))
    }

    @Test func rotationReachesEveryLookAndASaltGivesAnotherChoice() {
        let tall = Set((0..<200).map { FeedLooks.videoLook(for: Self.video("tall\($0)")) })
        #expect(tall == Set(FeedLooks.tallRotation))
        let wide = Set((0..<200).map { FeedLooks.videoLook(for: Self.video("wide\($0)", short: false)) })
        #expect(wide == Set(FeedLooks.wideRotation))
        let plain = (0..<50).map { FeedLooks.stableIndex("yt:item\($0)", count: 5) }
        let salted = (0..<50).map { FeedLooks.stableIndex("yt:item\($0)", count: 5, salt: "news") }
        #expect(plain != salted)
    }

    @Test func musicIsASongAndASelfNamedPodcastIsAnEpisode() {
        #expect(FeedLooks.videoLook(for: Self.video("m1", topic: .music)) == .lyrics)
        var tagged = Self.video("m2")
        tagged.isMusicTagged = true
        #expect(FeedLooks.videoLook(for: tagged) == .lyrics)
        #expect(FeedLooks.videoLook(for: Self.video("p1", short: false, title: "Le Podcast du matin")) == .podcast)
        #expect(FeedLooks.videoLook(for: Self.video("p2", short: false, creator: "Balado Québec")) == .podcast)
        let news = FeedItem(id: "news:1", kind: .news, topic: .news, level: .A2, title: "Podcast",
                            source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        #expect(FeedLooks.videoLook(for: news) == .caption)
    }
}
