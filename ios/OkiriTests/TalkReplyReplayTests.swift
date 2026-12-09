import Foundation
import Testing
@testable import Okiri

extension TalkSurfaceTests {
    @Test func streamingReplyReplayRejectsCancelledAudioAndDuplicateCallbacks() async throws {
        let scenario = try #require(ConverseScenario.all.first)
        let promptA = "Je voudrais un café."
        let promptB = "Je préfère un thé."
        let answerB = "Voici votre thé. Vous désirez du lait ?"
        func request(_ text: String) -> ConverseDialogueRequest {
            ConverseService.dialogueRequest(
                scenario: scenario,
                level: .A1,
                history: [ChatTurn(role: .user, french: text, english: "", correction: nil)],
                concepts: []
            )
        }

        let waitingForStaleAudio = AsyncStream<Void>.makeStream()
        var releaseStaleAudio: CheckedContinuation<Void, Never>?
        var repeatPlaybackStart: (@MainActor () -> Void)?
        var stopIDs: [Int] = []
        var playedAudioIDs: [Int] = []
        var playedPrefixes: [String] = []
        var trace: [String] = []
        var committedIDs: [Int] = []
        var committedText: [String] = []

        let providers = ConverseReplyProviders { input in
            #expect(input.mode == .inCharacter)
            #expect(input.language == "fr")
            let prompt = input.messages.last?["content"]
            return AsyncThrowingStream { stream in
                switch prompt {
                case promptA:
                    stream.yield(.text("Voici votre café.", endsSegment: true))
                case promptB:
                    stream.yield(.text("Voici ", endsSegment: false))
                    stream.yield(.text("votre thé.", endsSegment: true))
                    stream.yield(.text(" Vous désirez du lait ?", endsSegment: true))
                    stream.yield(.details(ConverseReply(french: answerB, english: "Here is your tea. Would you like milk?", correction: nil)))
                default:
                    stream.finish(throwing: TalkServiceFailure.badResponse)
                    return
                }
                stream.finish()
            }
        } synthesize: { text, language in
            #expect(language == "fr")
            let isStaleAudio = text == "Voici votre café."
            if isStaleAudio {
                // Intentionally ignore cancellation to simulate a delayed provider response.
                await withCheckedContinuation { continuation in
                    releaseStaleAudio = continuation
                    waitingForStaleAudio.continuation.yield(())
                    waitingForStaleAudio.continuation.finish()
                }
            }
            return AsyncThrowingStream { stream in
                stream.yield(Data([isStaleAudio ? 0xA : 0xB]))
                stream.finish()
            }
        }

        let playback = TalkReplyPlayback<Int> { frame, started in
            playedAudioIDs.append(frame.id)
            #expect(frame.data == Data([0xB]))
            repeatPlaybackStart = started
            started()
            started()
            releaseStaleAudio?.resume()
            releaseStaleAudio = nil
            return .played
        } stop: { id in
            stopIDs.append(id)
        }

        let worker = ConverseReplyWorker(providers: providers, playback: playback) { signal in
            switch signal.event {
            case .firstToken: trace.append("\(signal.id) token")
            case .firstAudio: trace.append("\(signal.id) audio")
            case .playbackStarted: trace.append("\(signal.id) playback")
            case .playedPrefix(let prefix):
                trace.append("\(signal.id) prefix")
                playedPrefixes.append(prefix)
            case .completed(let details):
                trace.append("\(signal.id) complete")
                committedIDs.append(signal.id)
                if let details { committedText.append(details.french) }
            case .interrupted, .failed:
                Issue.record("A cancelled generation or successful replay emitted a terminal error")
            }
        }
        let taskA = try #require(worker.start(id: 1, request: request(promptA), canContinue: { true }))
        var staleAudio = waitingForStaleAudio.stream.makeAsyncIterator()
        _ = await staleAudio.next()
        worker.cancel(1)

        defer { releaseStaleAudio?.resume() }
        let taskB = try #require(worker.start(id: 2, request: request(promptB), canContinue: { true }))
        await taskB.value
        releaseStaleAudio?.resume()
        releaseStaleAudio = nil
        await taskA.value
        repeatPlaybackStart?()
        #expect(worker.start(id: 2, request: request(promptB), canContinue: { true }) == nil)
        worker.finish()
        worker.finish()
        #expect(worker.start(id: 3, request: request(promptB), canContinue: { true }) == nil)

        #expect(trace == ["1 token", "2 token", "2 audio", "2 playback", "2 prefix", "2 prefix", "2 complete"])
        #expect(stopIDs == [1])
        #expect(playedAudioIDs == [2, 2])
        #expect(playedPrefixes == ["Voici votre thé.", answerB])
        #expect(committedIDs == [2])
        #expect(committedText == [answerB])
    }

    @Test func streamingReplyReplayFinishDuringStopClosesAdmission() async throws {
        let scenario = try #require(ConverseScenario.all.first)
        let history = [ChatTurn(role: .user, french: "Je voudrais un café.", english: "", correction: nil)]
        let request = ConverseService.dialogueRequest(scenario: scenario, level: .A1, history: history, concepts: [])
        var stopped: [Int] = []
        weak var closingWorker: ConverseReplyWorker<Int>?
        let worker = ConverseReplyWorker(
            providers: ConverseReplyProviders(
                dialogue: { _ in
                    Issue.record("A generation reached dialogue after Finish")
                    throw TalkServiceFailure.badResponse
                },
                synthesize: { _, _ in throw MediaServiceFailure.serviceError }
            ),
            playback: TalkReplyPlayback<Int>(play: { _, _ in .failed }, stop: { id in
                stopped.append(id)
                closingWorker?.finish()
            }),
            observe: { _ in Issue.record("A generation emitted an event after Finish") }
        )
        closingWorker = worker
        let task = try #require(worker.start(id: 1, request: request, canContinue: { true }))
        #expect(worker.start(id: 2, request: request, canContinue: { true }) == nil)
        await task.value
        #expect(stopped == [1])
    }
}
