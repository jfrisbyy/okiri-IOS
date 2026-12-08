//
//  RankerConfig.swift
//  Okiri
//
//  FE-10: the value model's coefficients (build plan §2.4 "Starting weights").
//  `RankerConfig.tuning` is the device default, read from `Tuning` (MARK "Feed
//  engine v1 — value model (FE-10)"). The server's `ranker_config` (FE-19) may
//  override any of them by version: `RankerConfigOverride` decodes the override
//  tolerantly (unknown keys ignored, every field optional) and `applied(to:)`
//  validates it — a non-finite value is dropped, every value is clamped to
//  `Tuning.feedValueOverrideRange` (weights), `feedValueBetaOverrideRange` (logit
//  coefficients) or `feedValueSourceBiasRange` — so a bad config can never turn
//  the feed upside down.
//  Pure, view-free.
//

import Foundation

nonisolated struct RankerConfig: Hashable, Sendable {
    /// Which config this is (0 = the device's own `Tuning`).
    var version: Int
    // Engagement weights.
    var weightComplete: Double
    var weightLike: Double
    var weightSave: Double
    var weightShare: Double
    var weightFastSkip: Double
    var weightNotInterested: Double
    /// w_L: the learning value's weight (owner decision 3).
    var weightLearning: Double
    var weightFresh: Double
    var weightExploration: Double
    // Logit coefficients.
    var betaAffinity: Double
    var betaCreator: Double
    var betaFormat: Double
    var betaFit: Double
    var betaNear: Double
    var betaMusic: Double
    /// β_src: a logit bias per candidate source (`FeedCandidateSource` raw value).
    var sourceBias: [String: Double]
    /// The load term: w_load, the expected unknown word types at P̂hard = 0.5, and the slope.
    var weightLoad: Double
    var loadFreeTypes: Double
    var loadSlope: Double
    /// The 85% rule's failure budget P̂hard is aimed at, and how fast session success moves it.
    var loadBudget: Double
    var loadBudgetGain: Double

    /// The device default.
    static let tuning = RankerConfig(
        version: 0,
        weightComplete: Tuning.feedValueWeightComplete, weightLike: Tuning.feedValueWeightLike,
        weightSave: Tuning.feedValueWeightSave, weightShare: Tuning.feedValueWeightShare,
        weightFastSkip: Tuning.feedValueWeightFastSkip, weightNotInterested: Tuning.feedValueWeightNotInterested,
        weightLearning: Tuning.feedValueWeightLearning, weightFresh: Tuning.feedValueWeightFresh,
        weightExploration: Tuning.feedValueWeightExploration,
        betaAffinity: Tuning.feedValueBetaAffinity, betaCreator: Tuning.feedValueBetaCreator,
        betaFormat: Tuning.feedValueBetaFormat, betaFit: Tuning.feedValueBetaFit,
        betaNear: Tuning.feedValueBetaNear, betaMusic: Tuning.feedValueBetaMusic,
        sourceBias: Tuning.feedValueSourceBias,
        weightLoad: Tuning.feedValueWeightLoad, loadFreeTypes: Tuning.feedValueLoadFreeTypes,
        loadSlope: Tuning.feedValueLoadSlope, loadBudget: Tuning.feedValueLoadBudget,
        loadBudgetGain: Tuning.feedValueLoadBudgetGain)
}

/// The server's override (`ranker_config`, FE-19): every field optional, unknown
/// keys ignored. Never trusted as is: `applied(to:)` validates and clamps.
nonisolated struct RankerConfigOverride: Codable, Hashable, Sendable {
    var version: Int?
    var weightComplete: Double?
    var weightLike: Double?
    var weightSave: Double?
    var weightShare: Double?
    var weightFastSkip: Double?
    var weightNotInterested: Double?
    var weightLearning: Double?
    var weightFresh: Double?
    var weightExploration: Double?
    var betaAffinity: Double?
    var betaCreator: Double?
    var betaFormat: Double?
    var betaFit: Double?
    var betaNear: Double?
    var betaMusic: Double?
    var sourceBias: [String: Double]?
    var weightLoad: Double?
    var loadFreeTypes: Double?
    var loadSlope: Double?
    var loadBudget: Double?
    var loadBudgetGain: Double?

    init(version: Int? = nil, weightComplete: Double? = nil, weightLike: Double? = nil, weightSave: Double? = nil,
         weightShare: Double? = nil, weightFastSkip: Double? = nil, weightNotInterested: Double? = nil,
         weightLearning: Double? = nil, weightFresh: Double? = nil, weightExploration: Double? = nil,
         betaAffinity: Double? = nil, betaCreator: Double? = nil, betaFormat: Double? = nil, betaFit: Double? = nil,
         betaNear: Double? = nil, betaMusic: Double? = nil, sourceBias: [String: Double]? = nil,
         weightLoad: Double? = nil, loadFreeTypes: Double? = nil, loadSlope: Double? = nil,
         loadBudget: Double? = nil, loadBudgetGain: Double? = nil) {
        self.version = version
        self.weightComplete = weightComplete
        self.weightLike = weightLike
        self.weightSave = weightSave
        self.weightShare = weightShare
        self.weightFastSkip = weightFastSkip
        self.weightNotInterested = weightNotInterested
        self.weightLearning = weightLearning
        self.weightFresh = weightFresh
        self.weightExploration = weightExploration
        self.betaAffinity = betaAffinity
        self.betaCreator = betaCreator
        self.betaFormat = betaFormat
        self.betaFit = betaFit
        self.betaNear = betaNear
        self.betaMusic = betaMusic
        self.sourceBias = sourceBias
        self.weightLoad = weightLoad
        self.loadFreeTypes = loadFreeTypes
        self.loadSlope = loadSlope
        self.loadBudget = loadBudget
        self.loadBudgetGain = loadBudgetGain
    }

    /// Decode an override; nil for anything that is not a JSON object of this shape.
    static func decode(_ data: Data) -> RankerConfigOverride? {
        try? JSONDecoder().decode(RankerConfigOverride.self, from: data)
    }

    /// The config with this override applied: non-finite values are ignored, weights
    /// are clamped to `feedValueOverrideRange`, logit coefficients to
    /// `feedValueBetaOverrideRange` and source biases to `feedValueSourceBiasRange`.
    /// Unknown sources are dropped.
    func applied(to base: RankerConfig = .tuning) -> RankerConfig {
        func weight(_ value: Double?, _ fallback: Double) -> Double {
            guard let value, value.isFinite else { return fallback }
            return min(Tuning.feedValueOverrideRange.upperBound, max(Tuning.feedValueOverrideRange.lowerBound, value))
        }
        func beta(_ value: Double?, _ fallback: Double) -> Double {
            guard let value, value.isFinite else { return fallback }
            return min(Tuning.feedValueBetaOverrideRange.upperBound, max(Tuning.feedValueBetaOverrideRange.lowerBound, value))
        }
        var out = base
        if let version, version >= 0 { out.version = version }
        out.weightComplete = weight(weightComplete, base.weightComplete)
        out.weightLike = weight(weightLike, base.weightLike)
        out.weightSave = weight(weightSave, base.weightSave)
        out.weightShare = weight(weightShare, base.weightShare)
        out.weightFastSkip = weight(weightFastSkip, base.weightFastSkip)
        out.weightNotInterested = weight(weightNotInterested, base.weightNotInterested)
        out.weightLearning = weight(weightLearning, base.weightLearning)
        out.weightFresh = weight(weightFresh, base.weightFresh)
        out.weightExploration = weight(weightExploration, base.weightExploration)
        out.betaAffinity = beta(betaAffinity, base.betaAffinity)
        out.betaCreator = beta(betaCreator, base.betaCreator)
        out.betaFormat = beta(betaFormat, base.betaFormat)
        out.betaFit = beta(betaFit, base.betaFit)
        out.betaNear = beta(betaNear, base.betaNear)
        out.betaMusic = beta(betaMusic, base.betaMusic)
        out.weightLoad = weight(weightLoad, base.weightLoad)
        out.loadSlope = beta(loadSlope, base.loadSlope)
        out.loadBudgetGain = beta(loadBudgetGain, base.loadBudgetGain)
        if let loadBudget, loadBudget.isFinite {
            out.loadBudget = min(Tuning.feedValueLoadBudgetMax, max(0, loadBudget))
        }
        if let loadFreeTypes, loadFreeTypes.isFinite {
            let range = Tuning.feedValueLoadTypesRange
            out.loadFreeTypes = min(range.upperBound, max(range.lowerBound, loadFreeTypes))
        }
        if let sourceBias {
            for (key, value) in sourceBias where FeedCandidateSource(rawValue: key) != nil {
                guard value.isFinite else { continue }
                let range = Tuning.feedValueSourceBiasRange
                out.sourceBias[key] = min(range.upperBound, max(range.lowerBound, value))
            }
        }
        return out
    }
}
