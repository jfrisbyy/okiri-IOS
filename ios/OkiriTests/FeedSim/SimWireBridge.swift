//
//  SimWireBridge.swift
//  OkiriTests
//
//  FE-8: the v2 double speaks the wire. Every page `SimCandidateSource` serves in
//  `.v2Quotas` mode is written out as a FE-0 `FeedV2Response` (JSON bytes, the
//  shape the `feed` function answers), decoded by the app's own decoder
//  (`PoolFeedDecoding`) and mapped onto cards exactly as a live pool page is, so
//  the FE-1 simulation runs through the real client. Placeholder text only: titles
//  and summaries are sim tokens, never target-language prose.
//

import Foundation
@testable import Okiri

nonisolated enum SimWireBridge {
    /// The page as the pool would answer it, then as the device reads it. Items the
    /// decoder would drop are dropped; the batch carries the page info like a live one.
    static func throughWire(_ batch: FeedSourceBatch, language: FeedLanguage, level: CEFRLevel,
                            origin: (String) -> FeedCandidateSource?) -> FeedSourceBatch {
        let requestId = UUID().uuidString.lowercased()
        var counts: [String: Int] = [:]
        let total = max(1, batch.items.count)
        var perSource: [String: Int] = [:]
        for item in batch.items { perSource[(origin(item.id) ?? .interest).rawValue, default: 0] += 1 }
        let items: [[String: Any]] = batch.items.map { item in
            let source = (origin(item.id) ?? .interest).rawValue
            counts[source, default: 0] += 1
            return wireItem(item, language: language, level: level, source: source,
                            propensity: Double(perSource[source] ?? 0) / Double(total))
        }
        let response: [String: Any] = [
            "v": FeedContract.version, "requestId": requestId, "language": language.code, "level": level.rawValue,
            "seed": 0, "rankerConfigVersion": 1, "lexiconVersion": NSNull(), "countsBySource": counts,
            "items": items, "packs": [] as [Any],
        ]
        guard let data = try? JSONSerialization.data(withJSONObject: response),
              let decoded = try? PoolFeedDecoding.response(from: data),
              let page = PoolFeedDecoding.page(decoded, request: nil, language: language, tree: SimTasteTree.tree) else { return batch }
        var out = batch
        out.items = page.items
        out.pool = page.info
        return out
    }

    private static func wireItem(_ item: FeedItem, language: FeedLanguage, level: CEFRLevel, source: String,
                                 propensity: Double) -> [String: Any] {
        let iso = ISO8601DateFormatter()
        var wire: [String: Any] = [
            "v": FeedContract.version, "id": item.id, "kind": item.kind.rawValue, "language": language.code,
            // FE-11: the item's nodes of the synthetic tree (the real topic-tree path).
            "topic": item.topic.rawValue, "topics": item.topics.map { ["id": $0.id, "w": $0.w] as [String: Any] },
            "level": item.level.map { $0.rawValue as Any } ?? NSNull(), "levelIsEstimate": false, "title": item.title,
            "publishedAt": item.publishedAt.map { iso.string(from: $0) as Any } ?? NSNull(),
            "difficulty": NSNull(), "lex": item.lex.map(lexJSON) ?? NSNull(), "priors": NSNull(),
            "origin": ["source": source, "score": 0.5, "propensity": propensity],
            "starterBand": item.starterBand.map { $0.rawValue as Any } ?? NSNull(), "sensitive": false, "learnerFriendly": false,
            // FE-22: a pool video carries its channel id (follows and taste key creators by it).
            "channelId": item.video == nil ? NSNull() : (SimFollows.channelId(creatorName: item.source.creator).map { $0 as Any } ?? NSNull()),
        ]
        if let video = item.video {
            wire["source"] = ["creator": item.source.creator, "platform": "youtube", "url": NSNull()]
            wire["video"] = [
                "videoId": video.videoId, "durationSeconds": video.durationSeconds,
                "clipStart": video.clipStart.map { $0 as Any } ?? NSNull(), "clipEnd": video.clipEnd.map { $0 as Any } ?? NSNull(),
                "isShort": video.isShort, "thumbnailUrl": video.thumbnailUrl,
                "isTargetLanguageAudio": video.isTargetLanguageAudio, "requiresTargetTranscript": video.requiresTargetTranscript,
            ]
        } else {
            // A summary: Okiri's own text, credited to the story's outlet (the sim creator).
            let url = "https://sim.example/\(item.id.replacingOccurrences(of: ":", with: "-"))"
            wire["source"] = ["creator": "Okiri", "platform": "okiri", "url": url]
            wire["news"] = [
                "storyId": item.id, "summary": "sim-summary", "summaryLevel": (item.level ?? level).rawValue,
                "sourceOutlet": ["id": FeedSource.key(for: item.source.creator), "name": item.source.creator],
                "originalUrl": url, "sourceLanguage": "en", "sourceHeadline": NSNull(), "bucket": "interests",
                "countryCodes": [] as [String],
            ]
        }
        return wire
    }

    /// FE-10: the item's lexical profile as the wire carries it (opaque ids and bands only).
    private static func lexJSON(_ lex: FeedLexProfile) -> Any {
        ["lemmaIds": lex.lemmaIds, "counts": lex.counts, "bands": lex.bands, "forms": lex.forms,
         "wps": lex.wps.map { $0 as Any } ?? NSNull(), "sps": lex.sps.map { $0 as Any } ?? NSNull()] as [String: Any]
    }
}
