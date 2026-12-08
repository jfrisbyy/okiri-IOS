//
//  SharedCaptionsTests.swift
//  OkiriTests
//
//  The shared captions of pool videos (the `captions` function,
//  docs/captions-for-everyone.md): the public request a signed-out learner can
//  make, and how its reply is read before the rest of the caption chain runs.
//

import Foundation
import Testing
@testable import Okiri
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

@MainActor
struct SharedCaptionsTests {
    private let base = "https://project.supabase.co/functions/v1"

    @Test func theRequestIsPublicAndNamesTheVideoAndLanguage() throws {
        let request = try #require(TranscriptService.sharedCaptionsRequest(
            base: base, key: "sb_publishable_abc", videoId: "dQw4w9WgXcQ", lang: "fr"))
        let url = try #require(request.url)
        #expect(url.path.hasSuffix("/functions/v1/\(Tuning.captionsFunction)"))
        let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? []
        #expect(items.first { $0.name == "videoId" }?.value == "dQw4w9WgXcQ")
        #expect(items.first { $0.name == "lang" }?.value == "fr")
        #expect(request.httpMethod == "GET")
        #expect(request.value(forHTTPHeaderField: "apikey") == "sb_publishable_abc")
        #expect(request.value(forHTTPHeaderField: "Authorization") == nil,
                "a publishable key is not a JWT and no user session is attached")
        #expect(request.timeoutInterval == Tuning.captionsRequestTimeout)

        let legacy = try #require(TranscriptService.sharedCaptionsRequest(base: base + "/", key: "eyJhbGciOi.x.y",
                                                                        videoId: "dQw4w9WgXcQ", lang: "fr"))
        #expect(legacy.value(forHTTPHeaderField: "Authorization") == "Bearer eyJhbGciOi.x.y", "a legacy anon JWT is also the bearer")
        #expect(legacy.url?.absoluteString.contains("v1//") == false)

        #expect(TranscriptService.sharedCaptionsRequest(base: base, key: "", videoId: "dQw4w9WgXcQ", lang: "fr") == nil)
    }

    @Test func aStoredNativeTranscriptBecomesTappableFrenchLines() throws {
        let body = Data(#"""
        {"status":"ok","videoId":"dQw4w9WgXcQ","lang":"fr","trackLang":"fr-CA","source":"native",
         "segments":[{"id":"captions-dQw4w9WgXcQ-0","text":"Bonjour &amp; bienvenue","start":0.5,"duration":1.25},
                     {"id":"captions-dQw4w9WgXcQ-1","text":"  ","start":2,"duration":1},
                     {"id":"captions-dQw4w9WgXcQ-2","text":"On y va","start":3,"duration":2}],
         "fetchedAt":"2026-12-08T10:00:00Z"}
        """#.utf8)
        let outcome = TranscriptService.sharedCaptionsOutcome(statusCode: 200, data: body, requested: "fr", videoId: "dQw4w9WgXcQ")
        guard case .lines(let lines) = outcome else {
            Issue.record("expected lines, got \(outcome)")
            return
        }
        #expect(lines.map(\.text) == ["Bonjour & bienvenue", "On y va"], "cleaned, empty lines dropped")
        #expect(lines.map(\.start) == [0.5, 3])
        #expect(lines.map(\.duration) == [1.25, 2])
        #expect(lines.first?.id == "captions-dQw4w9WgXcQ-0")
        let tappable = lines.filter { $0.allowsWordLookup }.count
        #expect(tappable == lines.count, "every shared line is French, so every word can be tapped")
    }

    @Test func noNativeCaptionsIsAnAnswerNotAFailure() {
        let none = Data(#"{"status":"none","videoId":"dQw4w9WgXcQ","lang":"fr","trackLang":null,"source":"none","segments":[]}"#.utf8)
        #expect(TranscriptService.sharedCaptionsOutcome(statusCode: 200, data: none, requested: "fr", videoId: "v") == .noNativeCaptions)
        // Lines in another language are no lines for this request (talkmedia-10-1).
        let english = Data(#"{"status":"ok","lang":"en","trackLang":"en","segments":[{"id":"a","text":"Hello","start":0,"duration":1}]}"#.utf8)
        #expect(TranscriptService.sharedCaptionsOutcome(statusCode: 200, data: english, requested: "fr", videoId: "v") == .noNativeCaptions)
    }

    @Test func notInThePoolOrALimitLetsTheRestOfTheChainDecide() {
        let empty = Data("{}".utf8)
        #expect(TranscriptService.sharedCaptionsOutcome(statusCode: 404, data: empty, requested: "fr", videoId: "v") == .notServed(nil),
                "not a pool video: no failure, the signed-in chain may still find captions")
        #expect(TranscriptService.sharedCaptionsOutcome(statusCode: 429, data: empty, requested: "fr", videoId: "v") == .notServed(.serviceError))
        #expect(TranscriptService.sharedCaptionsOutcome(statusCode: 503, data: empty, requested: "fr", videoId: "v") == .notServed(.serviceError))
        #expect(TranscriptService.sharedCaptionsOutcome(statusCode: 200, data: Data("not json".utf8), requested: "fr", videoId: "v")
                == .notServed(.serviceError))
    }
}
