import Foundation
import Observation

@Observable final class LiveClassRoomModel {
    let scope: LiveClassScope
    let sessionID: UUID
    private let client = LiveClassClient()
    private var cursor: LiveClassCursor
    private var stepReceipt: ContinuousClock.Instant?
    private var stepID: String?
    private var pending: LiveClassClient.Request?
    private var answeredStepID: String?
    private var sending = false
    private let clock = ContinuousClock()
    private var cutoff: ContinuousClock.Instant?

    private(set) var state: LiveClassSnapshot?
    private(set) var options: [LiveClassOption] = []
    private(set) var polling = false
    private(set) var busy = false
    private(set) var retired = false
    private(set) var status: String?
    private(set) var pairing: LiveClassPair?
    var hasPendingHostCommand: Bool { scope.role == .host && pending != nil && !busy }

    init(scope: LiveClassScope, sessionID: UUID) {
        self.scope = scope
        self.sessionID = sessionID
        self.cursor = LiveClassCursor(scope: scope, sessionID: sessionID)
    }

    func follow() async {
        var recovery = LiveClassRecovery()
        polling = false
        while !Task.isCancelled && !retired {
            if await refreshAfterDisconnect() {
                if retired { return }
                await retryPendingAnswer()
                if !recovery.polling {
                    do {
                        try await client.stream(scope: scope, sessionID: sessionID) { [weak self] update in
                            guard let self else { throw CancellationError() }
                            try await self.receive(update)
                        }
                        recovery.renewed()
                        continue
                    } catch LiveClassClient.Failure.refresh {
                        suspend()
                        continue
                    } catch LiveClassClient.Failure.access {
                        if !Task.isCancelled { retire() }
                        return
                    } catch {
                        guard !Task.isCancelled, !retired else { return }
                        suspend()
                        recovery.failed()
                        polling = recovery.polling
                        if !polling { continue }
                    }
                }
            }
            try? await Task.sleep(for: .seconds(2))
        }
    }

    private func refreshAfterDisconnect() async -> Bool {
        do {
            try await refresh()
            return true
        } catch LiveClassClient.Failure.access {
            if !Task.isCancelled { retire() }
        } catch {
            if !Task.isCancelled { suspend() }
        }
        return false
    }

    func deliverPendingAnswer() async {
        while pending != nil && !Task.isCancelled && !retired {
            await retryPendingAnswer()
            if pending != nil { try? await Task.sleep(for: .seconds(2)) }
        }
    }

    func suspend() {
        state = nil
        pairing = nil
    }

    func answer(_ option: LiveClassOption) {
        guard let state, let step = state.step, state.phase == .open,
              state.learner?.answered != true, pending == nil,
              options.contains(option), canAnswer else { return }
        let elapsed = stepReceipt.map { receipt in
            let parts = receipt.duration(to: clock.now).components
            return Int(clamping: parts.seconds * 1_000 + parts.attoseconds / 1_000_000_000_000_000)
        }
        pending = LiveClassClient.Request(operation: "submit", classID: scope.classID, sessionID: sessionID,
                                           stepID: step.id, optionID: option.id, elapsedMs: elapsed)
        status = "Sending answer…"
    }

    var answered: Bool {
        state?.learner?.answered == true || (answeredStepID != nil && answeredStepID == state?.step?.id)
    }

    var canAnswer: Bool {
        !answered && pending == nil && (cutoff.map { clock.now < $0 } ?? true)
    }

    var secondsRemaining: Int? {
        cutoff.map { $0 <= clock.now ? 0 : Int(clock.now.duration(to: $0).components.seconds) + 1 }
    }

    func command(_ action: String) async {
        guard scope.role == .host, let state, pending == nil, !busy else { return }
        pending = LiveClassClient.Request(operation: "command", classID: scope.classID, sessionID: sessionID,
                                           expectedSequence: state.sequence, commandID: UUID(), action: action)
        await retryHostCommand()
    }

    func retryHostCommand() async {
        guard scope.role == .host, let request = pending, !busy else { return }
        busy = true
        defer { busy = false }
        do {
            let update = try await client.transition(request, scope: scope)
            guard !Task.isCancelled, !retired else { return }
            pending = nil
            status = request.action == "revokeDisplay" ? "Projector disconnected." : nil
            if request.action == "revokeDisplay" { pairing = nil }
            // A mutation started before disconnect must not repopulate a suspended room.
            if state != nil { install(update, authoritative: true) }
        } catch LiveClassClient.Failure.conflict {
            pending = nil
            status = "The session changed. Check the current activity and try again."
            try? await refresh()
        } catch LiveClassClient.Failure.access {
            if !Task.isCancelled { retire() }
        } catch {
            if !Task.isCancelled { status = "Couldn’t confirm the command. Retry to check its result." }
        }
    }

    func pairDisplay() async {
        guard scope.role == .host, state != nil, !busy else { return }
        busy = true
        defer { busy = false }
        do {
            let newPairing = try await client.pair(scope: scope, sessionID: sessionID)
            guard !Task.isCancelled, !retired, state != nil else { return }
            pairing = newPairing
        } catch LiveClassClient.Failure.access {
            if !Task.isCancelled { retire() }
        } catch {
            if !Task.isCancelled { status = "Couldn’t pair the projector. Try again." }
        }
    }

    func retryPendingAnswer() async {
        guard scope.role == .student, let request = pending, !sending, !retired else { return }
        sending = true
        defer { sending = false }
        do {
            let update = try await client.transition(request, scope: scope)
            guard !Task.isCancelled, !retired, scope.permits(update), update.sessionID == sessionID else { return }
            pending = nil
            if state != nil { install(update, authoritative: true) }
            if request.stepID == stepID {
                if update.submission?.status == "missed" {
                    status = "The answer window has closed."
                } else {
                    answeredStepID = request.stepID
                    status = "Answer received."
                }
            }
        } catch LiveClassClient.Failure.conflict {
            pending = nil
            status = "The answer window has closed."
            try? await refresh()
        } catch LiveClassClient.Failure.access {
            if !Task.isCancelled { retire() }
        } catch {
            if !Task.isCancelled { status = "Waiting to send your answer." }
        }
    }

    private func refresh() async throws {
        let update = try await client.snapshot(scope, sessionID: sessionID)
        try Task.checkCancellation()
        guard scope.permits(update), update.sessionID == sessionID else { throw LiveClassClient.Failure.access }
        install(update, authoritative: true)
    }

    private func receive(_ update: LiveClassSnapshot) async throws {
        try Task.checkCancellation()
        guard scope.permits(update), update.sessionID == sessionID else { throw LiveClassClient.Failure.access }
        switch cursor.receive(update, authoritative: false) {
        case .refresh:
            suspend()
            try await refresh()
        case .accept:
            publish(update)
        case .ignore: break
        }
        if retired { throw CancellationError() }
        await retryPendingAnswer()
    }

    private func install(_ update: LiveClassSnapshot, authoritative: Bool) {
        guard cursor.receive(update, authoritative: authoritative) == .accept else { return }
        publish(update)
    }

    private func publish(_ update: LiveClassSnapshot) {
        guard !retired else { return }
        if update.phase == .ended {
            retire()
            return
        }
        if update.step?.id != stepID {
            options = update.step?.options?.shuffled() ?? []
            stepID = update.step?.id
            stepReceipt = nil
            if pending == nil { status = nil }
        }
        if update.phase == .open, stepReceipt == nil {
            options = update.step?.options?.shuffled() ?? []
            stepReceipt = clock.now
        }
        if let close = update.step?.closesAt, update.phase == .open {
            cutoff = clock.now.advanced(by: .seconds(close.timeIntervalSince(update.serverTime)))
        } else {
            cutoff = nil
        }
        state = update
    }

    private func retire() {
        suspend()
        pending = nil
        retired = true
    }
}
