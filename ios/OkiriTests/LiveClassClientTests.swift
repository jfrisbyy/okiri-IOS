import Foundation
import Testing
@testable import Okiri

struct LiveClassClientTests {
    private let accountID = UUID(uuidString: "80000000-1000-4000-a000-000000000001")!
    private let classID = UUID(uuidString: "80000000-1000-4000-a000-00000000000a")!
    private let sessionID = UUID(uuidString: "80000000-1000-4000-a000-00000000000b")!

    @Test func usesAbsoluteLowercaseWireIdentifiers() throws {
        let req = LiveClassClient.Request(operation: "command", classID: classID, sessionID: sessionID,
                                         expectedSequence: 4, commandID: accountID, action: "close")
        let data = try JSONEncoder().encode(req)
        let rawBody = try JSONSerialization.jsonObject(with: data)
        let body = try #require(rawBody as? [String: Any])
        #expect(body["classID"] as? String == classID.uuidString.lowercased())
        #expect(body["sessionID"] as? String == sessionID.uuidString.lowercased())
        #expect(body["commandID"] as? String == accountID.uuidString.lowercased())
        #expect(body["expectedSequence"] as? Int == 4)
    }

    @Test func directoryCanAskForStaffOnlyAndDecodeAWithdrawnCard() throws {
        let request = LiveClassClient.Request(operation: "classes", role: .host)
        let rawBody = try JSONSerialization.jsonObject(with: JSONEncoder().encode(request))
        let body = try #require(rawBody as? [String: String])
        #expect(body == ["operation": "classes", "role": "host"])

        let wire = """
        {"classID":"\(classID)","sessionID":"\(sessionID)","sequence":6,"phase":"open","role":"student",
         "targetLanguage":"fr","serverTime":"2026-12-09T09:10:00Z",
         "step":{"id":"shared","kind":"card","unavailable":true,"showCountdown":false}}
        """
        let result = try LiveClassClient.decode(LiveClassSnapshot.self, data: Data(wire.utf8))
        #expect(result.step?.unavailable == true)
        #expect(result.step?.prompt == nil)
        #expect(result.step?.showCountdown == false)
    }

    @Test func snapshotsRecoverAfterGapWithoutSequenceOrTimestampRollback() throws {
        let scope = LiveClassScope(accountID: accountID, classID: classID, target: "fr", role: .student)
        var cursor = LiveClassCursor(scope: scope, sessionID: sessionID)
        let initial = try snapshot(2)
        #expect(cursor.receive(initial, authoritative: false) == .refresh)
        #expect(cursor.receive(initial, authoritative: true) == .accept)
        #expect(cursor.receive(try snapshot(4), authoritative: false) == .refresh)
        #expect(cursor.sequence == 2)
        #expect(cursor.receive(try snapshot(4), authoritative: true) == .accept)
        #expect(cursor.receive(try snapshot(3), authoritative: true) == .ignore)
        #expect(cursor.receive(try snapshot(4, seconds: "00"), authoritative: false) == .ignore)
        #expect(cursor.receive(try snapshot(4, seconds: "02"), authoritative: false) == .accept)
    }

    @Test func wrongClassSessionTargetAndRoleCannotAdvanceCursor() throws {
        let scope = LiveClassScope(accountID: accountID, classID: classID, target: "fr", role: .student)
        var cursor = LiveClassCursor(scope: scope, sessionID: sessionID)
        #expect(cursor.receive(try snapshot(0), authoritative: true) == .accept)
        for (classID, sessionID, target, role) in [
            (UUID(), sessionID, "fr", "student"),
            (classID, UUID(), "fr", "student"),
            (classID, sessionID, "xx", "student"),
            (classID, sessionID, "fr", "host")
        ] {
            let crossed = try snapshot(1, classID: classID, sessionID: sessionID, target: target, role: role)
            #expect(cursor.receive(crossed, authoritative: true) == .ignore)
            #expect(cursor.sequence == 0)
        }
    }

    @Test func transportRecognizesHeartbeatFramesAndScopedErrors() {
        var parser = LiveClassSSE()
        #expect(parser.receive(": keepalive") == nil)
        #expect(parser.receive("") == nil)
        #expect(parser.receive("id: 3") == nil)
        #expect(parser.receive("event: snapshot") == nil)
        #expect(parser.receive("data: {\"sequence\":") == nil)
        #expect(parser.receive("data: 3}") == nil)
        #expect(parser.receive("") == .snapshot(Data("{\"sequence\":\n3}".utf8)))
        #expect(parser.receive("event: error") == nil)
        #expect(parser.receive("data: {\"error\":\"scope_denied\"}") == nil)
        #expect(parser.receive("") == .rejected(Data("{\"error\":\"scope_denied\"}".utf8)))
        #expect(parser.receive("") == nil)
    }

    @Test func twoFailedConnectionsEnablePollingAndRenewalClearsTransientCount() {
        var recovery = LiveClassRecovery()
        recovery.failed()
        #expect(!recovery.polling)
        recovery.renewed()
        recovery.failed()
        #expect(!recovery.polling)
        recovery.failed()
        #expect(recovery.polling)
    }

    @Test func questionRequiresReviewedCorrectOptionAndPollOmitsKey() {
        var step = LiveClassDraftStep(prompt: "Select the French word.", options: [
            LiveClassOption(id: "a", text: "banc"), LiveClassOption(id: "b", text: "stand")
        ], correctOptionID: "a")
        #expect(!step.ready)
        step.approved = true
        #expect(step.ready)
        step.kind = .poll
        #expect(step.submission.correctOptionID == nil)
        step.kind = .card
        step.sourceID = "shared-card"
        #expect(!step.ready)
        step.sourceRevision = "edition-1"
        #expect(step.ready)
        #expect(step.submission.options.isEmpty)
    }

    private func snapshot(_ sequence: Int, seconds: String = "01", classID: UUID? = nil, sessionID: UUID? = nil,
                          target: String = "fr", role: String = "student") throws -> LiveClassSnapshot {
        let wire = """
        {"classID":"\(classID ?? self.classID)","sessionID":"\(sessionID ?? self.sessionID)",
         "sequence":\(sequence),"phase":"open","role":"\(role)","targetLanguage":"\(target)",
         "serverTime":"2026-12-09T09:00:\(seconds).000Z",
         "step":{"id":"one","kind":"quiz","prompt":"Choose the French word.","options":[{"id":"a","text":"banc"}]},
         "self":{"answered":false,"points":0}}
        """
        return try LiveClassClient.decode(LiveClassSnapshot.self, data: Data(wire.utf8))
    }

}
