//
//  FeedCalibrationTests.swift
//  OkiriTests
//
//  Engine v3, per-learner calibration of P(complete) (`FeedCalibration`): four numbers
//  per learner, nudged by the prediction error after every content card, bounded,
//  cleared by "Reset what it learned", and one term in `FeedScorer.predict`.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
@Suite("Feed calibration (engine v3)")
struct FeedCalibrationTests {
    private let t0 = EngineFixtures.now

    private func short(_ id: String, seconds: Int = 40) -> FeedItem {
        let videoId = String((id + "___________").prefix(11))
        return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(id)",
                        source: FeedSource(creator: "c-\(id)", platform: .youtube, url: nil),
                        video: FeedVideo(videoId: videoId, durationSeconds: seconds, isShort: true, thumbnailUrl: "",
                                         isTargetLanguageAudio: true, requiresTargetTranscript: false))
    }

    private func news(_ id: String) -> FeedItem {
        FeedItem(id: "news:\(id)", kind: .news, topic: .news, level: .A1, title: "t-\(id)",
                 source: FeedSource(creator: "outlet-\(id)", platform: .news, url: nil))
    }

    // MARK: The rule

    @Test("Nothing learned adds nothing")
    func emptyIsNeutral() {
        let calibration = FeedCalibration()
        #expect(calibration.isEmpty)
        for kind in FeedKind.allCases { #expect(calibration.logit(for: kind) == 0) }
    }

    @Test("Each card moves the term toward what happened, by a step that shrinks")
    func learnsFromThePredictionError() {
        var skipper = FeedCalibration()
        var finisher = FeedCalibration()
        var previous = 0.0
        var steps: [Double] = []
        for _ in 0..<8 {
            skipper.observe(kind: .short, predicted: 0.5, completed: false)
            finisher.observe(kind: .short, predicted: 0.5, completed: true)
            let now = skipper.logit(for: .short)
            steps.append(previous - now)
            previous = now
        }
        #expect(skipper.logit(for: .short) < -0.5)
        #expect(finisher.logit(for: .short) > 0.5)
        #expect(abs(skipper.logit(for: .short) + finisher.logit(for: .short)) < 1e-9, "gain and loss are symmetric")
        #expect(steps.allSatisfy { $0 > 0 })
        #expect(zip(steps, steps.dropFirst()).allSatisfy { $0 > $1 }, "each step is smaller than the last")
        #expect(FeedCalibration.step(after: 0) > 3 * FeedCalibration.step(after: 100), "the step shrinks as cards accumulate")
        #expect(FeedCalibration.step(after: 10_000) >= Tuning.feedCalibrationStepFloor, "and never reaches zero")
        #expect(skipper.cards == 8)
        // The error shrinks as the prediction follows the learner, so the term settles
        // where the prediction meets what the learner does (here: finishes 1 card in 5).
        var settling = FeedCalibration()
        for i in 0..<400 {
            let predicted = FeedScorer.sigmoid(settling.logit(for: .short))   // a card the model calls 50:50 before calibration
            settling.observe(kind: .short, predicted: predicted, completed: i % 5 == 0)
        }
        #expect(abs(FeedScorer.sigmoid(settling.logit(for: .short)) - 0.2) < 0.08)
        // A prediction that is right on average moves nothing on average.
        var steady = FeedCalibration()
        for i in 0..<200 { steady.observe(kind: .clip, predicted: 0.5, completed: i % 2 == 0) }
        #expect(abs(steady.logit(for: .clip)) < 0.2)
    }

    @Test("A kind has its own offset on top of the learner's bias")
    func perKindOffsets() {
        var calibration = FeedCalibration()
        for _ in 0..<30 {
            calibration.observe(kind: .short, predicted: 0.5, completed: true)
            calibration.observe(kind: .news, predicted: 0.5, completed: false)
        }
        #expect(calibration.logit(for: .short) > calibration.logit(for: .clip))
        #expect(calibration.logit(for: .clip) > calibration.logit(for: .news))
        #expect(abs(calibration.logit(for: .clip) - calibration.bias) < 1e-12, "a kind never seen reads the bias alone")
        // Learning cards are not content: nothing is learned from them and nothing added.
        let before = calibration
        calibration.observe(kind: .quickCheck, predicted: 0.1, completed: true)
        #expect(calibration == before)
        #expect(calibration.logit(for: .quickCheck) == 0)
    }

    @Test("The term stays inside ±2.5 on the logit, whatever the learner does")
    func bounded() {
        #expect(Tuning.feedCalibrationMaxLogit == 2.5)
        var calibration = FeedCalibration()
        for _ in 0..<5_000 { calibration.observe(kind: .short, predicted: 0.99, completed: false) }
        #expect(calibration.logit(for: .short) >= -Tuning.feedCalibrationMaxLogit)
        #expect(calibration.bias >= -Tuning.feedCalibrationMaxLogit)
        #expect(abs(calibration.logit(for: .short) + Tuning.feedCalibrationMaxLogit) < 1e-9)
        for _ in 0..<10_000 { calibration.observe(kind: .short, predicted: 0.01, completed: true) }
        #expect(calibration.logit(for: .short) <= Tuning.feedCalibrationMaxLogit)
        // Not-a-number predictions are ignored.
        let before = calibration
        calibration.observe(kind: .short, predicted: .nan, completed: true)
        #expect(calibration == before)
    }

    @Test("What counts as finishing a card")
    func completion() {
        let video = short("a", seconds: 40)
        #expect(FeedCalibration.completed(video, dwellSeconds: 41, watchedSeconds: 40) == true)
        #expect(FeedCalibration.completed(video, dwellSeconds: 33, watchedSeconds: 32) == true, "80 % of the window")
        #expect(FeedCalibration.completed(video, dwellSeconds: 20, watchedSeconds: 19) == false)
        #expect(FeedCalibration.completed(video, dwellSeconds: 1, watchedSeconds: 1) == false, "a fast skip")
        #expect(FeedCalibration.completed(video, dwellSeconds: 1, watchedSeconds: nil) == false, "a fast skip before it played")
        #expect(FeedCalibration.completed(video, dwellSeconds: 9, watchedSeconds: nil) == nil, "a video that never played says nothing")
        let article = news("a")
        #expect(FeedCalibration.completed(article, dwellSeconds: 1, watchedSeconds: nil) == false)
        #expect(FeedCalibration.completed(article, dwellSeconds: 10, watchedSeconds: nil) == false)
        #expect(FeedCalibration.completed(article, dwellSeconds: Tuning.tasteNewsReadFullSeconds, watchedSeconds: nil) == true)
        let check = FeedItem(id: "qc:a", kind: .quickCheck, topic: .news, level: .A1, title: "t",
                             source: FeedSource(creator: "okiri", platform: .news, url: nil))
        #expect(FeedCalibration.completed(check, dwellSeconds: 30, watchedSeconds: nil) == nil)
    }

    @Test("It rides the taste record: stored, merged by evidence, and cleared by a reset")
    func ridesTheTasteRecord() throws {
        var taste = FeedTaste()
        #expect(taste.calibration.isEmpty)
        let empty = try JSONEncoder().encode(taste)
        #expect(!String(decoding: empty, as: UTF8.self).contains("calibration"), "nothing learned, nothing stored")
        for _ in 0..<12 { taste.learnCompletion(kind: .short, predicted: 0.6, completed: false) }
        let stored = try JSONDecoder().decode(FeedTaste.self, from: JSONEncoder().encode(taste))
        #expect(stored.calibration == taste.calibration)
        #expect(stored.calibration.cards == 12)
        // The side that has seen more cards wins the account merge.
        var other = FeedTaste()
        other.learnCompletion(kind: .short, predicted: 0.5, completed: true)
        #expect(taste.merged(with: other).calibration == taste.calibration)
        #expect(other.merged(with: taste).calibration == taste.calibration)
        // "Reset what it learned" clears it with the rest.
        taste.reset()
        #expect(taste.calibration.isEmpty)
        // A stored value outside the bounds, or for a kind that is not content, is not trusted.
        let hostile = #"{"calibration":{"bias":40,"kindOffset":{"short":-9,"quickCheck":1,"nonsense":1},"cards":-3}}"#
        let read = try JSONDecoder().decode(FeedTaste.self, from: Data(hostile.utf8))
        #expect(read.calibration.bias == Tuning.feedCalibrationMaxLogit)
        #expect(read.calibration.kindOffset == ["short": -Tuning.feedCalibrationMaxLogit])
        #expect(read.calibration.cards == 0)
        #expect(read.calibration.logit(for: .short) == 0)
    }

    // MARK: In the scorer

    @Test("One term in P(complete): the other predictions do not move")
    func oneTermInTheScorer() {
        let item = short("a")
        var plain = FeedTaste()
        var impatient = plain
        for _ in 0..<25 { impatient.learnCompletion(kind: .short, predicted: 0.5, completed: false) }
        _ = plain.calibration
        plain.reset()
        func predictions(_ taste: FeedTaste) -> FeedPredictions {
            let scorer = FeedScorer(context: FeedRankContext(level: .A2, taste: taste, now: t0, watchingUnlocked: true, language: .french))
            return scorer.predict(item, taste: TasteScore(), fit: 0.8)
        }
        let a = predictions(plain), b = predictions(impatient)
        let term = impatient.calibration.logit(for: .short)
        #expect(term < 0)
        #expect(b.complete < a.complete)
        #expect(abs(FeedScorer.logit(b.complete) - FeedScorer.logit(a.complete) - term) < 1e-9)
        #expect(a.like == b.like && a.save == b.save && a.share == b.share)
        #expect(a.fastSkip == b.fastSkip && a.notInterested == b.notInterested)
        // A news card reads the bias and its own offset, which has not been learned.
        let article = news("n")
        let scorer = FeedScorer(context: FeedRankContext(level: .A2, taste: impatient, now: t0, watchingUnlocked: true, language: .french))
        let base = FeedScorer(context: FeedRankContext(level: .A2, taste: plain, now: t0, watchingUnlocked: true, language: .french))
        let shift = FeedScorer.logit(scorer.predict(article, taste: TasteScore(), fit: 0.8).complete)
            - FeedScorer.logit(base.predict(article, taste: TasteScore(), fit: 0.8).complete)
        #expect(abs(shift - impatient.calibration.bias) < 1e-9)
    }

    // MARK: In the feed model

    private func sources() -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard request.page < 2 else { return batch }
                batch.items = (0..<Tuning.feedPageSize).map { i in
                    let id = "cal\(request.page)x\(i)"
                    let videoId = String((id + "___________").prefix(11))
                    return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(id)",
                                    source: FeedSource(creator: "c-\(id)", platform: .youtube, url: nil),
                                    video: FeedVideo(videoId: videoId, durationSeconds: 40, isShort: true,
                                                     thumbnailUrl: "", isTargetLanguageAudio: true,
                                                     requiresTargetTranscript: false))
                }
                return batch
            },
            transcript: { _ in .noCaptions }
        )
    }

    @Test("Every content card left teaches the calibration once, from the prediction made when it was chosen")
    func theFeedModelLearns() async throws {
        let store = EngineFixtures.store(selecting: .french, now: t0)
        let model = FeedModel(store: store, language: .french, sources: sources(), seed: 4)
        await model.load(now: t0)
        let content = model.items.filter { $0.kind.isContent }
        #expect(content.count >= 6)
        // The composer kept what it predicted for every content card it placed.
        #expect(content.allSatisfy { model.slotDecisions[$0.id] != nil })
        #expect(store.feedTaste.calibration.isEmpty)

        var t = t0
        var left = 0
        for item in model.items.prefix(8) {
            t = t.addingTimeInterval(1)
            model.cardDidAppear(item, now: t)
            let predicted = model.slotDecisions[item.id]?.value.predictions.complete
            let before = store.feedTaste.calibration
            t = t.addingTimeInterval(6)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isVideo ? 5 : nil, now: t)   // 5 s of 40: not finished
            if item.kind.isContent, let predicted {
                left += 1
                var expected = before
                expected.observe(kind: item.kind, predicted: predicted, completed: false)
                #expect(store.feedTaste.calibration == expected)
            } else {
                #expect(store.feedTaste.calibration == before, "a learning card teaches it nothing")
            }
        }
        #expect(left >= 4)
        #expect(store.feedTaste.calibration.cards == left)
        #expect(store.feedTaste.calibration.logit(for: .short) < 0, "a learner who finishes nothing is predicted to finish less")
        // The cards composed after it read the correction.
        let later = model.items.filter { $0.kind == .short }.last.flatMap { model.slotDecisions[$0.id] }
        #expect((later?.calibration ?? 0) < 0)

        model.resetTaste(now: t)
        #expect(store.feedTaste.calibration.isEmpty, "Reset what it learned clears it")
    }
}
