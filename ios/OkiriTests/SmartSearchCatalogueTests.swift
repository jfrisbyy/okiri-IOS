import Foundation
import Testing
@testable import Okiri

struct SmartSearchCatalogueTests {
    private struct FixtureRequest: Decodable {
        let language: String
        let scope: SmartSearchCatalogueScope
        let query: SmartSearchTypedQuery
    }

    private func cases() throws -> [[String: Any]] {
        let fixture = try #require(FeedContractFixtures.json("typed_catalogue_v1.json") as? [String: Any])
        return try #require(fixture["cases"] as? [[String: Any]])
    }

    @Test func sharedRequestsAndResponses() throws {
        let cases = try cases()
        for entry in cases {
            let requestJSON = try #require(entry["request"] as? NSDictionary)
            let request = try JSONDecoder().decode(FixtureRequest.self, from: JSONSerialization.data(withJSONObject: requestJSON))
            let body = try #require(SmartSearchRequests.catalogueBody(query: request.query, languageCode: request.language,
                                                                    scope: request.scope))
            #expect((try JSONSerialization.jsonObject(with: body) as? NSDictionary) == requestJSON)
            let responseCase = cases.first { ($0["name"] as? String) == (entry["sameResponseAs"] as? String) } ?? entry
            let responseJSON = try #require(responseCase["response"] as? [String: Any])
            let response = try #require(SmartSearchCatalogueResponse.decode(
                JSONSerialization.data(withJSONObject: responseJSON), languageCode: request.language, scope: request.scope,
                queryKind: request.query.kind
            ))
            #expect(response.status.rawValue == responseJSON["status"] as? String)
            let first = response.hits.first
            if (entry["name"] as? String) == "French NFC and case" {
                #expect(first?.target == .topic(id: 1104))
                #expect(first?.follow?.id == "topic:1104")
                #expect(response.hits.suffix(2).map(\.target) == [
                    .source(kind: "news", id: "le-phare.example"), .source(kind: "story", id: "stories.okiri.app")
                ])
            }
            if case .class = request.scope { #expect(first?.follow == nil) }
            if case .text = request.query { #expect(response.hits.allSatisfy { $0.kind != .tag }) }
        }
    }

    @Test func hashtagSelectorPreservesUnicodeAndOrdinaryPunctuation() {
        #expect(SmartSearchTypedQuery.discovery(" #e\u{301}COUTE ") == .hashtag("#écoute"))
        #expect(SmartSearchTypedQuery.discovery("#ecoute") == .hashtag("#ecoute"))
        #expect(SmartSearchTypedQuery.discovery("#éсoute") == .hashtag("#éсoute"))
        #expect(SmartSearchTypedQuery.discovery("#СЛОВО") == .hashtag("#слово"))
        #expect(SmartSearchTypedQuery.discovery("#ΛΌΓΟς") == .hashtag("#λόγοσ"))
        #expect(SmartSearchTypedQuery.discovery("C#") == .text("C#"))
        #expect(SmartSearchTypedQuery.discovery("#écoute note") == .text("#écoute note"))
        #expect(SmartSearchTypedQuery.discovery("#\u{301}accent") == .text("#\u{301}accent"))
    }

    @Test func deepOpenUsesNumericRouteAndChecksEcho() throws {
        let target = SmartSearchCatalogueTarget.topic(id: 1104)
        let scope = SmartSearchCatalogueScope.class(id: "B")
        let body = try #require(SmartSearchRequests.catalogueTargetBody(target, purpose: .open, languageCode: "fr", scope: scope))
        let request = try #require(try JSONSerialization.jsonObject(with: body) as? [String: Any])
        #expect(request["purpose"] as? String == "open")
        #expect((request["target"] as? [String: Any])?["id"] as? Int == 1104)
        let entry = try #require(try cases().first { $0["name"] as? String == "Class B class-only catalogue" })
        var response = try #require(entry["response"] as? [String: Any])
        response["queryKind"] = nil
        let data = try JSONSerialization.data(withJSONObject: response)
        #expect(SmartSearchCatalogueResponse.decode(data, languageCode: "fr", scope: scope, queryKind: nil, target: target) != nil)
        #expect(SmartSearchCatalogueResponse.decode(data, languageCode: "fr", scope: .personal, queryKind: nil, target: target) == nil)
        #expect(SmartSearchCatalogueResponse.decode(data, languageCode: "xx", scope: scope, queryKind: nil, target: target) == nil)
        #expect(SmartSearchCatalogueResponse.decode(data, languageCode: "fr", scope: scope, queryKind: nil, target: .topic(id: 1105)) == nil)
        #expect(SmartSearchCatalogueResponse.decode(data, languageCode: "fr", scope: scope, queryKind: .text) == nil)
        var hits = try #require(response["hits"] as? [[String: Any]])
        hits[0]["follow"] = ["kind": "topic", "ref": "1104", "label": "Listening practice"]
        response["hits"] = hits
        let tampered = try JSONSerialization.data(withJSONObject: response)
        #expect(SmartSearchCatalogueResponse.decode(tampered, languageCode: "fr", scope: scope, queryKind: nil) == nil)
    }
}
