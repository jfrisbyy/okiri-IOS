//
//  GuardrailsTests.swift
//  OkiriTests
//
//  Wave 3: the device side of the standard AI guardrails. The proxy's `safety`
//  verdict (shared wire fixture Fixtures/guardrails/llm_guard_v1.json, byte-identical
//  with the backend's) becomes a learner-facing notice — never the withheld reply,
//  never a retry next to a crisis notice — Kiri and the scenes name their surface on
//  every chat request, and a declined message leaves the thread. The red-team cases
//  themselves are classified on the server (backend tests/guardrails_test.ts); no
//  target-language text is written here.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct GuardrailsTests {
    private let now = EngineFixtures.now

    // MARK: - The wire

    private func fixtureResponses() throws -> [(name: String, body: Data)] {
        let root = try #require(FeedContractFixtures.json("guardrails/llm_guard_v1.json") as? [String: Any])
        #expect(root["v"] as? Int == Tuning.safetyWireVersion)
        let responses = try #require(root["responses"] as? [[String: Any]])
        return try responses.map { r in
            (try #require(r["case"] as? String), try JSONSerialization.data(withJSONObject: try #require(r["body"])))
        }
    }

    @Test func everyFixtureResponseBecomesTheRightOutcome() throws {
        let resources = CrisisResources.forRegion("US")
        var seen = Set<String>()
        for (name, body) in try fixtureResponses() {
            seen.insert(name)
            let result = TalkModelClient.interpret(body, resources: resources)
            switch name {
            case "allow", "unchecked", "unguarded":
                guard case .success(let text) = result else { Issue.record("\(name) should pass"); continue }
                #expect(!text.isEmpty, "\(name): the reply is shown")
            case "block":
                #expect(result == .failure(.safetyDeclined(.declined)))
            case "crisis":
                #expect(result == .failure(.safetyDeclined(.crisis(resources))))
            default:
                Issue.record("unknown fixture case \(name)")
            }
        }
        #expect(seen == ["allow", "block", "crisis", "unchecked", "unguarded"])
    }

    @Test func aWithheldReplyIsNeverABadResponseAndAnEmptyOneStillIs() {
        let withheld = Data(#"{"choices":[{"message":{"content":""}}],"safety":{"v":1,"action":"block","category":"hate","side":"output","checked":true}}"#.utf8)
        #expect(TalkModelClient.interpret(withheld) == .failure(.safetyDeclined(.declined)))
        let empty = Data(#"{"choices":[{"message":{"content":" "}}]}"#.utf8)
        #expect(TalkModelClient.interpret(empty) == .failure(.badResponse))
        #expect(TalkModelClient.interpret(Data("nope".utf8)) == .failure(.badResponse))
    }

    @Test func kiriAndTheScenesNameTheirSurfaceAndOtherCallsDoNot() {
        #expect(TalkSafety.guardValue(for: .coach) == "coach")
        #expect(TalkSafety.guardValue(for: .inCharacter) == "inCharacter")
        let guarded = ProxyClient.chatPayload(messages: [["role": "user", "content": "x"]], temperature: 0.5, guard: "inCharacter")
        #expect(guarded["guard"] as? String == "inCharacter")
        #expect(guarded["model"] as? String == Tuning.proxyChatModel)
        let plain = ProxyClient.chatPayload(messages: [], temperature: 0.5, guard: nil)
        #expect(plain["guard"] == nil, "translations, tagging and lessons send the old wire")
        #expect(Tuning.safetyGuardEnabled)
    }

    // MARK: - What the learner sees

    @Test func noticesNeverOfferARetryAndACrisisCarriesHelp() {
        let crisis = TalkServiceFailure.safetyDeclined(.crisis(.forRegion("FR")))
        let declined = TalkServiceFailure.safetyDeclined(.declined)
        #expect(!crisis.isRetryable && !declined.isRetryable)
        #expect(crisis.isSafetyDecline && declined.isSafetyDecline && !TalkServiceFailure.offline.isSafetyDecline)
        #expect(crisis.message.contains("3114") && crisis.message.contains("112") && crisis.message.contains(Tuning.safetyHelplineDirectory))
        #expect(!declined.message.isEmpty && declined.title != crisis.title)
        #expect(SafetyNotice.declined.allowsRetry && !SafetyNotice.crisis(.forRegion(nil)).allowsRetry)
        // The other failures keep their old behaviour.
        #expect(TalkServiceFailure.offline.isRetryable && !TalkServiceFailure.noKey.isRetryable)
    }

    @Test func crisisResourcesFallBackToTheInternationalDirectory() {
        let us = CrisisResources.forRegion("us")
        #expect(us.lines.first?.contact.contains("988") == true && us.emergencyNumber == "911")
        #expect(us.lines.last == CrisisResources.directory)
        for unknown in [nil, "", "ZZ", "XX"] as [String?] {
            let r = CrisisResources.forRegion(unknown)
            #expect(r.lines == [CrisisResources.directory] && r.emergencyNumber == nil)
            #expect(r.summary.contains("local emergency number"))
        }
        for (_, entry) in CrisisResources.regionalLines {
            #expect(!entry.line.name.isEmpty && !entry.line.contact.isEmpty && !entry.emergency.isEmpty)
        }
    }

    @Test func aNoticeComesOnlyFromAWithheldReply() {
        func verdict(_ action: SafetyAction) -> SafetyVerdict {
            SafetyVerdict(v: 1, action: action, category: "none", side: "none", checked: true)
        }
        #expect(SafetyNotice.from(verdict(.allow)) == nil)
        #expect(SafetyNotice.from(verdict(.block)) == .declined)
        #expect(SafetyNotice.from(verdict(.crisis), resources: .forRegion("GB")) == .crisis(.forRegion("GB")))
    }

    // MARK: - The thread after a decline

    @Test func aDeclinedMessageLeavesTheThreadAndNothingElseDoes() {
        let opening = ChatTurn(role: .tutor, french: "tutor-0", english: "", correction: nil)
        let mine = ChatTurn(role: .user, french: "learner-1", english: "", correction: nil)
        #expect(TalkSafety.afterDecline([opening, mine]).map(\.id) == [opening.id])
        #expect(TalkSafety.afterDecline([opening]).map(\.id) == [opening.id], "a character line is never dropped")
        #expect(TalkSafety.afterDecline([]).isEmpty)
    }

    @Test func aSceneDropsTheDeclinedMessageAndTheLearnerCanCarryOn() async throws {
        for language in [TargetLanguageConfig.french.code, "xx"] {
            let s = EngineFixtures.store()
            s.foundationContent = EngineFixtures.syntheticContent(for: ["present-er-verbs"], itemsEach: 6)
            s.gaps = s.foundationContent(now)
            s.recordConceptAnswer(conceptId: "present-er-verbs", correct: true, evidence: [.recognition], now: now)
            let card = try #require(s.feedSceneCards(targets: s.feedProvingTargets(now: now), now: now).first)
            let notice = SafetyNotice.crisis(.forRegion(nil))
            let responder = FeedSceneResponder(
                reply: { _, _, history, _ in
                    history.last?.french == "tgt-unsafe-\(language)"
                        ? .failure(.safetyDeclined(notice))
                        : .success(ConverseReply(french: "tutor-\(history.count)", english: "t", correction: nil))
                },
                hint: { _, _, _ in .failure(.offline) },
                checker: NoSceneCheck())
            let scenes = FeedSceneController(store: s, responder: responder)
            scenes.start(card)
            await scenes.send(card, reply: "tgt-unsafe-\(language)", source: .typed, now: now)?.value
            let state = try #require(scenes.state(for: card))
            #expect(state.status == .failed(.safetyDeclined(notice)))
            #expect(state.turns.count == 1 && state.turns.allSatisfy { $0.role == .tutor }, "the message is gone")
            await scenes.send(card, reply: "tgt-fine", source: .typed, now: now)?.value
            #expect(scenes.state(for: card)?.turns.map(\.french).contains("tgt-unsafe-\(language)") == false)
            #expect(scenes.state(for: card)?.status != .failed(.safetyDeclined(notice)), "a new message carries on")
        }
    }
}

/// A scene check with no model: every check is unavailable.
private struct NoSceneCheck: SceneUseChecker {
    func check(reply: String, conceptName: String, form: String, level: CEFRLevel) async -> SceneCheckVerdict { .unavailable }
}
