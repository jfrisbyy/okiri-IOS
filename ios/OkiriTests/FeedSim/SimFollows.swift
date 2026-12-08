//
//  SimFollows.swift
//  OkiriTests
//
//  FE-22: follows in the FE-1 simulation. A sim creator's YouTube channel id is
//  derived from its index ("UC" + 22 digits), carried on the v2 wire like a pool
//  item's `channelId`; the learner's follow intents (`SyntheticViewer`) become real
//  follows through `FeedModel.follow`, as a tap on Follow would; the v2 double
//  serves the followed creators' items through its `follows` source; and the gate
//  measures the share of content from follows in sessions that start with follows
//  and enough unseen follow items to fill the share.
//

import Foundation
@testable import Okiri

nonisolated enum SimFollows {
    /// The channel id of sim creator `index` ("UC" + 22 digits).
    static func channelId(creator index: Int) -> String {
        "UC" + String(String(repeating: "0", count: 22) + String(index)).suffix(22)
    }

    /// The channel id of a sim video's creator, from its name ("sim-creator-N"); nil for outlets.
    static func channelId(creatorName name: String) -> String? {
        let prefix = "sim-creator-"
        guard name.hasPrefix(prefix), let index = Int(name.dropFirst(prefix.count)) else { return nil }
        return channelId(creator: index)
    }

    /// The sim creator a channel id names.
    static func creator(channelId: String) -> Int? {
        guard channelId.hasPrefix("UC"), channelId.count == 24 else { return nil }
        return Int(channelId.dropFirst(2))
    }

    /// The creators the store follows in `language`.
    @MainActor
    static func followedCreators(store: AppStore, language code: String) -> [Int] {
        store.follows.list(language: code).active(.channel).compactMap { creator(channelId: $0.ref) }.sorted()
    }

    /// Follows the heavy follower makes after one session at most.
    static let followsPerSession = 3

    /// Unseen follow items a session needs to fill the share over a session of `cards` cards. The
    /// share is of CONTENT cards (§2.5), so the measure counts the content a session holds at the
    /// learning target (FE-11's fix: counting every card asked for more follow items than the share
    /// can use, and on the tree path no session qualified).
    static func needed(cards: Int) -> Int {
        let content = Double(cards) * (1 - FeedSimGates.learningTarget(.A2))
        return Int((content * Tuning.feedFollowShare).rounded(.up))
    }
}
