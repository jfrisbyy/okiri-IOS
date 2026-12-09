import Foundation
import Testing
@testable import Okiri

@MainActor
struct TalkLiveSessionTests {
    private let date = Date(timeIntervalSince1970: 1_000)
    private let capture = SpeechCaptureScope(
        learner: .account(UUID().uuidString),
        origin: .classroom(id: "class-1", activityID: "activity-1"),
        targetLanguage: "fr", nativeLanguage: "en", sessionID: UUID().uuidString
    )

    @Test func expiryReplayPreservesDraftAndFinalAndRejectsOldEvents() async throws {
        let scope = try #require(TalkLiveScope(capture: capture))
        let session = TalkLiveSession(scope: scope, currentScope: { scope }, now: { date })
        var issued: [TalkLiveTicket] = []
        var closed: [TalkLiveTicket] = []
        var callbacks: [TalkLiveJoinAdapter.OnDisconnect] = []
        let adapter = TalkLiveJoinAdapter(
            authorize: { $0.scope == scope },
            issue: { ticket in
                issued.append(ticket)
                return .success(credential(for: ticket))
            },
            open: { credential, didDisconnect in
                callbacks.append(didDisconnect)
                return .success(TalkLiveConnection { closed.append(credential.ticket) })
            }
        )

        var draft = "Je voudrais"
        var completed: [String] = []
        await session.connect(using: adapter)
        let first = try #require(session.phase.ticket)
        let firstDisconnect = try #require(callbacks.first)
        #expect(session.accept(eventID: "partial-1", for: first))
        if session.accept(eventID: "final-1", for: first) { completed.append("Bonjour") }
        #expect(!session.accept(eventID: "final-1", for: first))

        firstDisconnect(.credentialExpired)
        #expect(session.phase == .fallback(.credentialExpired))
        #expect(session.permitsFallback)
        #expect(TalkLiveFallback.credentialExpired.message.contains("type your reply"))
        #expect(draft == "Je voudrais")
        #expect(closed == [first])

        await session.connect(using: adapter)
        let second = try #require(session.phase.ticket)
        #expect(callbacks.count == 2)
        let secondDisconnect = try #require(callbacks.last)
        #expect(second.callID == first.callID && second.scope == first.scope)
        #expect(second.generation == first.generation + 1)
        #expect(issued == [first, second])
        if session.accept(eventID: "late-partial", for: first) { draft = "Delayed partial" }
        if session.accept(eventID: "late-final", for: first) { completed.append("Delayed final") }
        firstDisconnect(.connectionLost)
        #expect(session.phase == .connected(second))
        #expect(draft == "Je voudrais")
        #expect(completed == ["Bonjour"])

        secondDisconnect(.connectionLost)
        #expect(session.phase == .fallback(.connectionLost))
        #expect(session.permitsFallback)
        session.finish()
        await session.connect(using: adapter)
        #expect(session.phase == .ended(.finished))
        #expect(!session.permitsFallback)
        #expect(issued == [first, second])
    }

    @Test func changesToAccountClassActivityOrLanguageEndOldScope() async throws {
        let scope = try #require(TalkLiveScope(capture: capture))
        let changedScopes = [
            changedScope(learner: .account(UUID().uuidString)),
            changedScope(origin: .classroom(id: "class-2", activityID: "activity-1")),
            changedScope(origin: .classroom(id: "class-1", activityID: "activity-2")),
            changedScope(target: "es"),
            changedScope(native: "es"),
        ]
        #expect(changedScopes.allSatisfy { $0 != nil })

        for changedScope in changedScopes + [nil] {
            var current: TalkLiveScope? = scope
            let session = TalkLiveSession(scope: scope, currentScope: { current }, now: { date })
            var issues = 0
            let adapter = TalkLiveJoinAdapter(
                authorize: { $0.scope == current },
                issue: { ticket in
                    issues += 1
                    return .success(credential(for: ticket))
                },
                open: { _, _ in .success(TalkLiveConnection(close: {})) }
            )
            await session.connect(using: adapter)
            let first = try #require(session.phase.ticket)
            session.didDisconnect(first, reason: .credentialExpired)
            #expect(session.permitsFallback)
            current = changedScope
            #expect(!session.permitsFallback)
            await session.connect(using: adapter)
            #expect(session.phase == .ended(.scopeChanged))
            #expect(!session.accept(eventID: "late", for: first))
            current = scope
            await session.connect(using: adapter)
            #expect(issues == 1)
        }
    }

    @Test func interruptionsRequireExplicitRetryAndExpiredCredentialNeverOpens() async throws {
        let scope = try #require(TalkLiveScope(capture: capture))
        let session = TalkLiveSession(scope: scope, currentScope: { scope }, now: { date })
        var issues = 0
        var opens = 0
        let adapter = TalkLiveJoinAdapter(
            authorize: { _ in true },
            issue: { ticket in
                issues += 1
                let expiry = issues == 1 ? date : date.addingTimeInterval(60)
                return .success(TalkLiveCredential(ticket: ticket, token: "synthetic", expiresAt: expiry))
            },
            open: { _, _ in
                opens += 1
                return .success(TalkLiveConnection(close: {}))
            }
        )

        await session.connect(using: adapter)
        #expect(session.phase == .fallback(.credentialExpired))
        #expect(opens == 0)
        await session.connect(using: adapter)
        let ticket = try #require(session.phase.ticket)
        session.suspend(.interrupted)
        session.suspend(.backgrounded)
        #expect(session.phase == .fallback(.suspended(.interrupted)))
        #expect(!session.accept(eventID: "interrupted-playback", for: ticket))
        await session.connect(using: adapter)
        #expect(issues == 2)
        session.resume(.backgrounded)
        #expect(!session.permitsFallback)
        session.resume(.interrupted)
        #expect(session.permitsFallback && session.permitsReconnect)
        #expect(issues == 2 && opens == 1)
        await session.connect(using: adapter)
        #expect(session.phase.ticket?.generation == ticket.generation + 1)
    }

    @Test func cancelDuringAuthorizationPreventsIssuance() async throws {
        let scope = try #require(TalkLiveScope(capture: capture))
        let session = TalkLiveSession(scope: scope, currentScope: { scope }, now: { date })
        var allow: CheckedContinuation<Bool, Never>?
        var request: Task<Void, Never>?
        await withCheckedContinuation { authorizationStarted in
            let adapter = TalkLiveJoinAdapter(
                authorize: { _ in
                    await withCheckedContinuation { continuation in
                        allow = continuation
                        authorizationStarted.resume()
                    }
                },
                issue: { _ in
                    Issue.record("Cancelled join attempted to issue a credential")
                    return .failure(.badResponse)
                },
                open: { _, _ in
                    Issue.record("Cancelled join attempted to open")
                    return .failure(.badResponse)
                }
            )
            request = Task { await session.connect(using: adapter) }
        }

        session.cancel()
        allow?.resume(returning: true)
        await request?.value
        #expect(session.phase == .ended(.cancelled))
        #expect(!session.permitsFallback && !session.permitsReconnect)
    }

    @Test func lateOpenedConnectionIsClosedAfterReplacementJoins() async throws {
        let scope = try #require(TalkLiveScope(capture: capture))
        let session = TalkLiveSession(scope: scope, currentScope: { scope }, now: { date })
        var release: CheckedContinuation<Result<TalkLiveConnection, TalkServiceFailure>, Never>?
        var request: Task<Void, Never>?
        await withCheckedContinuation { openingStarted in
            let delayed = TalkLiveJoinAdapter(
                authorize: { _ in true },
                issue: { .success(credential(for: $0)) },
                open: { _, _ in
                    await withCheckedContinuation { continuation in
                        release = continuation
                        openingStarted.resume()
                    }
                }
            )
            request = Task { await session.connect(using: delayed) }
        }

        let first = try #require(session.phase.ticket)
        session.didDisconnect(first)
        var currentClosed = false
        let replacement = TalkLiveJoinAdapter(
            authorize: { _ in true },
            issue: { .success(credential(for: $0)) },
            open: { _, _ in .success(TalkLiveConnection { currentClosed = true }) }
        )
        await session.connect(using: replacement)
        let second = try #require(session.phase.ticket)
        var staleClosed = false
        release?.resume(returning: .success(TalkLiveConnection { staleClosed = true }))
        await request?.value

        #expect(staleClosed && !currentClosed)
        #expect(session.phase == .connected(second))
        session.finish()
        #expect(currentClosed)
    }

    private func credential(for ticket: TalkLiveTicket) -> TalkLiveCredential {
        TalkLiveCredential(ticket: ticket, token: "synthetic", expiresAt: date.addingTimeInterval(60))
    }

    @Test func revokedClassAuthorizationPreventsReplacementAndGuestNeedsReplay() async throws {
        #expect(changedScope(learner: .guest("guest")) == nil)
        #expect(changedScope(learner: .guest("guest"), isReplay: true) != nil)

        let scope = try #require(TalkLiveScope(capture: capture))
        let session = TalkLiveSession(scope: scope, currentScope: { scope }, now: { date })
        var membershipIsCurrent = true
        var issued: [TalkLiveTicket] = []
        let adapter = TalkLiveJoinAdapter(
            authorize: {
                $0.scope.capture.origin == .classroom(id: "class-1", activityID: "activity-1") &&
                    membershipIsCurrent
            },
            issue: {
                issued.append($0)
                return .success(credential(for: $0))
            },
            open: { _, _ in .success(TalkLiveConnection(close: {})) }
        )
        await session.connect(using: adapter)
        let ticket = try #require(session.phase.ticket)
        session.didDisconnect(ticket)
        membershipIsCurrent = false
        await session.connect(using: adapter)
        #expect(session.phase == .ended(.scopeChanged))
        #expect(!session.permitsFallback && issued == [ticket])
    }

    private func changedScope(
        learner: SpeechCaptureScope.Learner? = nil,
        origin: SpeechCaptureScope.Origin? = nil,
        target: String? = nil,
        native: String? = nil,
        isReplay: Bool = false
    ) -> TalkLiveScope? {
        TalkLiveScope(capture: SpeechCaptureScope(
            learner: learner ?? capture.learner,
            origin: origin ?? capture.origin,
            targetLanguage: target ?? capture.targetLanguage,
            nativeLanguage: native ?? capture.nativeLanguage,
            sessionID: capture.sessionID
        ), isReplay: isReplay)
    }
}
