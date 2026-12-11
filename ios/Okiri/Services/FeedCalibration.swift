//
//  FeedCalibration.swift
//  Okiri
//
//  Engine v3, per-learner calibration of P(complete) (docs/engine-v3-design.md §2.3 C3,
//  gap G4). The value model's predictions use coefficients set by hand and the same
//  for every learner, and nothing checked them against what happened: an impatient
//  skipper and a learner who finishes everything were predicted alike. The load term
//  and the flow controller both lean on these probabilities meaning what they say.
//
//  Four numbers per learner: a bias and one offset per content kind (Shorts, clips,
//  news). Their sum is one term on the logit of P(complete) (`FeedScorer.predict`).
//  After every content card the learner leaves, each is nudged by the prediction
//  error (what happened minus what the scorer said when it chose the card), with a
//  step that shrinks as cards accumulate (`FeedModel.cardDidDisappear`). This is
//  learning from each event as it arrives, at the only scale a launch has: one
//  learner, on their own phone.
//
//  Bounds and honesty:
//   • The term is held inside ±`Tuning.feedCalibrationMaxLogit`, and so is each
//     number: it can correct a learner's base rate, never drown taste and fit.
//   • It learns only from cards the engine chose to show, so it is a correction to
//     the predictions on those, not a model of the learner.
//   • It changes one prediction. The other five keep their hand-set form until the
//     decision log (`FeedDecisionLog`) has data to fit them from.
//   • It lives in `FeedTaste`, on the device (and the learner's own account mirror),
//     and "Reset what it learned" clears it with the rest. Nothing about it is sent
//     anywhere else. In Okiri Kids it stays on the device.
//
//  Pure and view-free.
//

import Foundation

nonisolated struct FeedCalibration: Codable, Hashable, Sendable {
    /// What this learner adds to the logit of P(complete) on every content card.
    private(set) var bias: Double = 0
    /// What each content kind adds on top, by `FeedKind.rawValue`.
    private(set) var kindOffset: [String: Double] = [:]
    /// Content cards learned from.
    private(set) var cards: Int = 0

    init() {}

    /// Nothing learned yet.
    var isEmpty: Bool { cards == 0 && bias == 0 && kindOffset.isEmpty }

    private static func bounded(_ x: Double) -> Double {
        guard x.isFinite else { return 0 }
        let limit = max(0, Tuning.feedCalibrationMaxLogit)
        return min(limit, max(-limit, x))
    }

    /// The term added to the logit of P(complete) for a card of `kind` (0 for a learning card).
    func logit(for kind: FeedKind) -> Double {
        guard Tuning.feedCalibrationEnabled, kind.isContent else { return 0 }
        return Self.bounded(bias + (kindOffset[kind.rawValue] ?? 0))
    }

    /// The step for the next card: large at first, shrinking as cards accumulate, never zero
    /// (a learner whose habits change is followed).
    static func step(after cards: Int) -> Double {
        Tuning.feedCalibrationStep / (1 + Tuning.feedCalibrationStepDecay * Double(max(0, cards) + 1))
            + Tuning.feedCalibrationStepFloor
    }

    /// Learn from one content card the learner left. `predicted` is the P(complete) the
    /// scorer gave the card when it was chosen (this calibration included); `completed`
    /// is whether the learner watched or read it to the end.
    mutating func observe(kind: FeedKind, predicted: Double, completed: Bool) {
        guard Tuning.feedCalibrationEnabled, kind.isContent, predicted.isFinite else { return }
        let error = (completed ? 1.0 : 0.0) - min(1, max(0, predicted))
        let step = Self.step(after: cards)
        let share = min(1, max(0, Tuning.feedCalibrationBiasShare))
        bias = Self.bounded(bias + step * share * error)
        kindOffset[kind.rawValue] = Self.bounded((kindOffset[kind.rawValue] ?? 0) + step * (1 - share) * error)
        cards += 1
    }

    /// Whether leaving a content card counts as completing it, in the sense the prior
    /// P(complete) has (the server's completion rate): not a fast skip, and a video
    /// watched, or a news card read, to `Tuning.tasteCompleteFraction` of it. Nil when
    /// the exit says nothing either way (a video that never played, a learning card).
    static func completed(_ item: FeedItem, dwellSeconds: Double, watchedSeconds: Double?) -> Bool? {
        guard item.kind.isContent, dwellSeconds.isFinite else { return nil }
        if item.kind.isVideo {
            guard FeedSignal.hasPlayback(watchedSeconds), let watchedSeconds else {
                return dwellSeconds < Tuning.feedFastSkipSeconds ? false : nil
            }
            if dwellSeconds < Tuning.feedFastSkipSeconds { return false }
            return item.watchedFraction(seconds: watchedSeconds) >= Tuning.tasteCompleteFraction
        }
        if dwellSeconds < Tuning.feedFastSkipSeconds { return false }
        guard Tuning.tasteNewsReadFullSeconds > 0 else { return nil }
        return dwellSeconds / Tuning.tasteNewsReadFullSeconds >= Tuning.tasteCompleteFraction
    }

    // MARK: Codable (every field optional; anything malformed is dropped)

    private enum CodingKeys: String, CodingKey { case bias, kindOffset, cards }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        bias = Self.bounded((try? c.decodeIfPresent(Double.self, forKey: .bias)) ?? 0)
        let raw = (try? c.decodeIfPresent([String: Double].self, forKey: .kindOffset)) ?? [:]
        for (key, value) in raw {
            guard let kind = FeedKind(rawValue: key), kind.isContent, value.isFinite else { continue }
            kindOffset[key] = Self.bounded(value)
        }
        cards = max(0, (try? c.decodeIfPresent(Int.self, forKey: .cards)) ?? 0)
    }
}
