//
//  FeedDecisionLog.swift
//  Okiri
//
//  Engine v3 (docs/engine-v3-design.md §6): what the engine knew when it chose a card.
//
//  `FeedSlotDecision` is made by the ranker when it places a content card
//  (`FeedRanker.compose`) and kept by `FeedModel` until the card is seen and left.
//  Two things read it: the per-learner calibration, which checks the P(complete) the
//  scorer gave the card against what the learner then did (`FeedCalibration`), and
//  the decision record sent with the card's impression.
//
//  Pure and view-free.
//

import Foundation

/// What the composer knew when it filled one content slot.
nonisolated struct FeedSlotDecision: Sendable {
    /// The chosen card's value as it was scored for this compose: the total, its named
    /// terms, the six predictions, the comprehension estimate and the taste read.
    var value: FeedValue
    /// The per-learner calibration term that was inside `value.predictions.complete`
    /// (`FeedCalibration.logit`), so the uncalibrated prediction can be recovered.
    var calibration: Double = 0
}
