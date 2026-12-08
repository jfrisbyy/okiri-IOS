//
//  VocabularyModel.swift
//  Okiri
//
//  FE-6 (build plan §2.4 item 2, §2.12; vocabulary plan §3.2): the learner's
//  vocabulary in ONE target language, keyed by the server lexicon's opaque lemma
//  ids and frequency bands (FE-5). Ranks never reach the device; band edges are
//  thresholds in the language config.
//
//  What it is (owner decision, 8 December 2026): an INTERNAL probability
//  estimate used only to choose content.
//   • Priors come from the word's frequency band and the learner's level: P(known)
//     is logistic in log-rank around a level-implied midpoint (`VocabularyPrior`).
//   • Graded evidence updates it: answers on items with a lemma id (lessons,
//     reviews, packs, quick checks, scenes) — per lemma, and per band (the X-Lex
//     method: the latest graded outcome of each answered lemma is one sample of
//     its band, a correct recognition guess-corrected).
//   • A tap is one "unknown" observation on that lemma; a swipe-review self-report
//     counts at the swipe weight. Neither is ever proof, and neither moves a band.
//   • Not tapping a word is NOT evidence: nothing here observes it.
//   • `isProven` mirrors the mastery rule for words: graded correct answers on at
//     least `vocabProofMinDays` distinct days, both recognition and recall. Proof
//     regresses after `vocabUnproveMisses` graded misses in a row (mastery can go
//     backwards; the level never does).
//
//  Privacy (§2.12, revised by the owner on 8 December 2026: "everything is stored
//  in the learner's account"): the model syncs with the learner's own account, in
//  the cloud snapshot (`ProgressSnapshot.vocabulary`, a compact copy:
//  `compactedForAccount()`), and two devices merge per lemma by observation time
//  (`merged(with:)`). It goes nowhere else: no event carries it, and a candidate
//  request still sends only `learningLemmaIds` (≤ 20, words being learned, not the
//  known set), plus the band-level estimate only if owner decision 6 allows
//  (`Tuning.telemetrySendsVocabEstimate`).
//
//  Pure value types; `AppStore` (MARK: FE-6 Vocabulary model) owns persistence.
//

import Foundation

// MARK: - Days

/// Day numbers for vocabulary evidence: whole calendar days, so "two distinct
/// days" means two dates in the learner's calendar (as the mastery rule's day keys).
nonisolated enum VocabularyDay {
    static func number(of date: Date, calendar: Calendar) -> Int {
        calendar.ordinality(of: .day, in: .era, for: date) ?? Int(date.timeIntervalSince1970 / 86_400)
    }
}

// MARK: - Evidence

/// Where a piece of word evidence came from.
nonisolated enum LemmaEvidenceSource: String, Codable, Hashable, Sendable {
    /// A graded answer on an item carrying the lemma id. The only proof.
    case graded
    /// Tap-to-learn on the word: one "unknown" observation, never proof.
    case tap
    /// A self-judged swipe review ("Knew it" / "Again"), at the swipe weight; never proof.
    case selfReport
}

/// One piece of evidence about one lemma.
nonisolated struct LemmaEvidence: Hashable, Sendable {
    let lemmaId: Int
    /// The lemma's frequency band (1…8).
    let band: Int
    let source: LemmaEvidenceSource
    /// Graded and self-report: right or wrong. A tap is always false.
    let correct: Bool
    /// Graded only: the kinds of answer it showed (`Tuning.masteryEvidence(for:)`).
    let kinds: Set<MasteryEvidenceKind>
    /// The `VocabularyDay` it happened on.
    let day: Int

    static func graded(lemmaId: Int, band: Int, correct: Bool, kinds: Set<MasteryEvidenceKind>, day: Int) -> LemmaEvidence {
        LemmaEvidence(lemmaId: lemmaId, band: band, source: .graded, correct: correct, kinds: kinds, day: day)
    }

    static func tap(lemmaId: Int, band: Int, day: Int) -> LemmaEvidence {
        LemmaEvidence(lemmaId: lemmaId, band: band, source: .tap, correct: false, kinds: [], day: day)
    }

    static func selfReport(lemmaId: Int, band: Int, knewIt: Bool, day: Int) -> LemmaEvidence {
        LemmaEvidence(lemmaId: lemmaId, band: band, source: .selfReport, correct: knewIt, kinds: [], day: day)
    }

    /// Only a graded answer that showed recognition or recall can count as graded
    /// evidence (a speaking/converse format shows neither: practice, not proof).
    var isGraded: Bool { source == .graded && !kinds.isDisjoint(with: [.recognition, .recall, .productive]) }
}

// MARK: - Per-lemma record

/// One observation kept on a lemma (compact keys: the model can track thousands).
nonisolated struct LemmaObservation: Codable, Hashable, Sendable {
    /// `VocabularyDay`.
    var day: Int
    /// What it said: 1 = known, 0 = unknown. A correct recognition is guess-corrected at read time.
    var known: Bool
    /// Observation weight before recency (`vocabTapUnknownWeight`, the swipe weight, 1 for graded).
    var weight: Double
    /// A graded answer that only showed recognition (a guess could have made it right).
    var recognitionOnly: Bool

    enum CodingKeys: String, CodingKey { case day = "d", known = "k", weight = "w", recognitionOnly = "r" }
}

/// Everything the model keeps about one lemma.
nonisolated struct LemmaRecord: Codable, Hashable, Sendable {
    /// Frequency band, from the server (the latest one seen wins).
    var band: Int
    /// The most recent observations, oldest first (≤ `vocabObservationsKept`).
    var observations: [LemmaObservation] = []
    /// Days with a graded correct recognition, oldest first (≤ `vocabProofDaysKept`).
    var recognitionDays: [Int] = []
    /// Days with a graded correct recall (typed, arranged), oldest first.
    var recallDays: [Int] = []
    /// The latest graded outcome (nil = never graded): this lemma's sample of its band.
    var lastGradedCorrect: Bool? = nil
    /// Whether that latest graded answer showed recognition only.
    var lastGradedRecognitionOnly: Bool = false
    /// Graded misses in a row.
    var gradedMissStreak: Int = 0
    /// The day the proof completed; nil while not proven (or after it regressed).
    var provenDay: Int? = nil
    /// The day of the latest evidence of any kind.
    var lastEvidenceDay: Int

    enum CodingKeys: String, CodingKey {
        case band = "b", observations = "o", recognitionDays = "rc", recallDays = "rl"
        case lastGradedCorrect = "g", lastGradedRecognitionOnly = "gr", gradedMissStreak = "m"
        case provenDay = "p", lastEvidenceDay = "e"
    }

    init(band: Int, lastEvidenceDay: Int) {
        self.band = band
        self.lastEvidenceDay = lastEvidenceDay
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        band = try c.decodeIfPresent(Int.self, forKey: .band) ?? FeedContract.lexBands.upperBound
        observations = try c.decodeIfPresent([LemmaObservation].self, forKey: .observations) ?? []
        recognitionDays = try c.decodeIfPresent([Int].self, forKey: .recognitionDays) ?? []
        recallDays = try c.decodeIfPresent([Int].self, forKey: .recallDays) ?? []
        lastGradedCorrect = try c.decodeIfPresent(Bool.self, forKey: .lastGradedCorrect)
        lastGradedRecognitionOnly = try c.decodeIfPresent(Bool.self, forKey: .lastGradedRecognitionOnly) ?? false
        gradedMissStreak = try c.decodeIfPresent(Int.self, forKey: .gradedMissStreak) ?? 0
        provenDay = try c.decodeIfPresent(Int.self, forKey: .provenDay)
        lastEvidenceDay = try c.decodeIfPresent(Int.self, forKey: .lastEvidenceDay) ?? 0
    }

    var isProven: Bool { provenDay != nil }
}

// MARK: - Priors

/// The level prior: P(known) per frequency band before any evidence, logistic in
/// log-rank around a midpoint the learner's level implies (vocabulary plan §3.2,
/// curriculum-map §7). The band edges are the language config's; nothing here
/// names a language.
nonisolated struct VocabularyPrior: Hashable, Sendable {
    /// Upper rank edges of bands 1…edges.count (band edges.count + 1 is open).
    let bandEdges: [Int]
    /// The rank at which P(known) = 0.5.
    let midpointRank: Double
    /// P(known) per band, index = band − 1, bands 1…edges.count + 1.
    let bandProbabilities: [Double]

    /// Number of bands (the last one open-ended).
    var bandCount: Int { bandProbabilities.count }

    static func make(config: TargetLanguageConfig, level: CEFRLevel?) -> VocabularyPrior {
        let edges = config.bandEdges.isEmpty ? [Tuning.vocabFallbackVocabularySize] : config.bandEdges
        let midpoint = max(1, midpointRank(config: config, level: level))
        return VocabularyPrior(bandEdges: edges, midpointRank: midpoint,
                               bandProbabilities: bandAverages(edges: edges, midpoint: midpoint, tokenWeighted: false))
    }

    // MARK: The level curve

    /// P(known) at one rank on the level curve: logistic in log-rank around `midpoint`.
    static func curve(rank: Double, midpoint: Double) -> Double {
        1 / (1 + exp(-Tuning.vocabPriorSlope * (log(max(1, midpoint)) - log(max(1, rank)))))
    }

    /// The rank ranges of every band, the open one sampled over one more width of the last band.
    static func bandRanges(_ edges: [Int]) -> [(low: Int, high: Int)] {
        guard let last = edges.last else { return [] }
        var ranges: [(low: Int, high: Int)] = []
        var low = 0
        for edge in edges {
            ranges.append((low, edge))
            low = edge
        }
        let previous = edges.count > 1 ? edges[edges.count - 2] : 0
        ranges.append((last, last + max(1, last - previous)))
        return ranges
    }

    /// The curve's average over ranks low…high: per LEMMA (uniform in rank: what a
    /// random word of the band is, the X-Lex sample) or per TOKEN (Zipf-weighted with
    /// `vocabTextZipfExponent`: what a word met in running text is, since text draws
    /// a band's frequent end far more often). Only band edges are used; no rank of any
    /// lemma reaches the device.
    static func curveAverage(low: Int, high: Int, midpoint: Double, tokenWeighted: Bool) -> Double {
        let samples = max(1, Tuning.vocabPriorSamplesPerBand)
        guard high > low else { return curve(rank: Double(max(1, high)), midpoint: midpoint) }
        if !tokenWeighted {
            var sum = 0.0
            for i in 0..<samples {
                sum += curve(rank: Double(low) + (Double(i) + 0.5) * Double(high - low) / Double(samples), midpoint: midpoint)
            }
            return sum / Double(samples)
        }
        // Per unit of log-rank, Zipf tokens weigh rank^(1 − s).
        let a = log(Double(max(1, low))), b = log(Double(max(low + 1, high)))
        let s = Tuning.vocabTextZipfExponent
        var sum = 0.0, weights = 0.0
        for i in 0..<samples {
            let logRank = a + (Double(i) + 0.5) * (b - a) / Double(samples)
            let w = exp((1 - s) * logRank)
            sum += w * curve(rank: exp(logRank), midpoint: midpoint)
            weights += w
        }
        return weights > 0 ? sum / weights : curve(rank: exp((a + b) / 2), midpoint: midpoint)
    }

    /// The curve's per-lemma or per-token average for every band.
    static func bandAverages(edges: [Int], midpoint: Double, tokenWeighted: Bool) -> [Double] {
        bandRanges(edges).map { curveAverage(low: $0.low, high: $0.high, midpoint: midpoint, tokenWeighted: tokenWeighted) }
    }

    /// The curve midpoint that best fits per-band P(known) values (weighted least
    /// squares over a log-spaced grid, then refined). Used to carry graded evidence
    /// from the per-lemma band average to the in-text probability, and to split a
    /// band that a target cuts through.
    static func fitMidpoint(edges: [Int], bandKnown: [Double], weights: [Double]) -> Double {
        let top = Double(max(10, (edges.last ?? Tuning.vocabFallbackVocabularySize) * 4))
        let steps = max(8, Tuning.vocabMidpointFitSteps)
        func loss(_ m: Double) -> Double {
            let model = bandAverages(edges: edges, midpoint: m, tokenWeighted: false)
            var total = 0.0
            for i in 0..<min(model.count, bandKnown.count) {
                let d = model[i] - bandKnown[i]
                total += (i < weights.count ? weights[i] : 1) * d * d
            }
            return total
        }
        let lo = log(1.0), hi = log(top)
        var best = lo, bestLoss = Double.infinity
        for i in 0...steps {
            let x = lo + Double(i) * (hi - lo) / Double(steps)
            let l = loss(exp(x))
            if l < bestLoss { bestLoss = l; best = x }
        }
        let width = (hi - lo) / Double(steps)
        for i in 0...steps {
            let x = best - width + 2 * width * Double(i) / Double(steps)
            let l = loss(exp(x))
            if l < bestLoss { bestLoss = l; best = x }
        }
        return exp(best)
    }

    /// The midpoint rank a level implies: a share of the level's cumulative
    /// receptive target (the language's `vocabularyTargets`); day one (no level)
    /// a smaller share of the first level's target. A level the config has no
    /// target for uses the nearest lower level's, else the nearest higher one's.
    static func midpointRank(config: TargetLanguageConfig, level: CEFRLevel?) -> Double {
        guard let level else {
            let first = CEFRLevel.allCases.lazy.compactMap { config.vocabularyTargets[$0] }.first
            return Double(first ?? Tuning.vocabFallbackVocabularySize) * Tuning.vocabPriorDayOneShare
        }
        return Double(target(config: config, level: level)) * Tuning.vocabPriorTargetShare
    }

    /// The cumulative receptive target at `level`, with the fallbacks of `midpointRank`.
    static func target(config: TargetLanguageConfig, level: CEFRLevel) -> Int {
        if let exact = config.vocabularyTargets[level] { return exact }
        let ordered = CEFRLevel.allCases
        let index = ordered.firstIndex(of: level) ?? 0
        if let lower = ordered[..<index].reversed().lazy.compactMap({ config.vocabularyTargets[$0] }).first { return lower }
        if let higher = ordered[index...].lazy.compactMap({ config.vocabularyTargets[$0] }).first { return higher }
        return config.bandEdges.last ?? Tuning.vocabFallbackVocabularySize
    }

    /// Lemmas in each closed band (bands 1…edges.count), index = band − 1.
    static func bandSizes(_ edges: [Int]) -> [Int] {
        edges.enumerated().map { i, edge in edge - (i == 0 ? 0 : edges[i - 1]) }
    }

    /// The prior for `band` (clamped into range).
    func probability(band: Int) -> Double {
        bandProbabilities[min(max(band, 1), bandCount) - 1]
    }
}

// MARK: - Estimate

/// The vocabulary-size estimate: X-Lex style, P(known) per band × the band's size,
/// with an 80% interval (normal approximation of the per-band Beta posteriors).
/// The band posteriors combine the level prior with graded samples only.
nonisolated struct VocabularyEstimate: Hashable, Sendable {
    /// P(known) per band, index = band − 1, every band including the open one. What
    /// the owner-gated `vocab_estimate` event's `bandEstimates` would carry.
    let bandKnown: [Double]
    /// Posterior variance of each band's P(known).
    let bandVariance: [Double]
    /// Graded lemmas behind each band (distinct lemmas, not answers).
    let gradedLemmasPerBand: [Int]
    /// The closed bands' sizes.
    let bandSizes: [Int]
    /// The level-curve midpoint fitted to `bandKnown`: how a band a limit cuts through
    /// splits (its frequent end is better known than its average).
    let fittedMidpoint: Double

    /// Estimated known lemmas, with an 80% interval, among ranks 1…`rankLimit`
    /// (bands partly inside count pro rata; the open band never counts).
    func knownWithin(rankLimit: Int) -> (estimate: Double, low: Double, high: Double) {
        var mean = 0.0, variance = 0.0, low = 0
        for (i, size) in bandSizes.enumerated() {
            let high = low + size
            let inside = max(0, min(high, rankLimit) - low)
            if inside > 0 {
                // A partial band: its known lemmas sit at its frequent end, by the fitted curve.
                var share = Double(inside) / Double(max(1, size))
                if inside < size {
                    let whole = VocabularyPrior.curveAverage(low: low, high: high, midpoint: fittedMidpoint, tokenWeighted: false)
                    let part = VocabularyPrior.curveAverage(low: low, high: low + inside, midpoint: fittedMidpoint, tokenWeighted: false)
                    if whole > 0 { share = min(1, share * part / whole) }
                }
                let lemmas = Double(size) * share
                mean += bandKnown[i] * lemmas
                variance += bandVariance[i] * lemmas * lemmas
            }
            low = high
        }
        let half = Tuning.vocabEstimateIntervalZ * variance.squareRoot()
        let cap = Double(min(rankLimit, bandSizes.reduce(0, +)))
        return (mean, max(0, mean - half), min(cap, mean + half))
    }

    /// Estimated known lemmas over every closed band.
    var knownLemmas: (estimate: Double, low: Double, high: Double) { knownWithin(rankLimit: bandSizes.reduce(0, +)) }

    /// Whether the estimate may be shown or gate a level-up at `target` lemmas
    /// ("never print a number the engine cannot defend"): every band holding part of
    /// ranks 1…target has `vocabEstimateMinChecks` graded lemmas, and the 80%
    /// interval is at most `vocabEstimateMaxIntervalShare` of the target. Ungraded
    /// evidence can never make it true.
    func isShowable(target: Int) -> Bool {
        guard target > 0 else { return false }
        var low = 0
        for (i, size) in bandSizes.enumerated() where low < target {
            if gradedLemmasPerBand[i] < Tuning.vocabEstimateMinChecks { return false }
            low += size
        }
        let interval = knownWithin(rankLimit: target)
        return interval.high - interval.low <= Tuning.vocabEstimateMaxIntervalShare * Double(target)
    }
}

// MARK: - The model

/// The learner's vocabulary in one target language. Keyed per language by the
/// store (`LanguageKeyed<VocabularyModel>`), so evidence never mixes languages.
nonisolated struct VocabularyModel: Codable, Hashable, Sendable {
    /// Persisted format version.
    static let formatVersion = 1
    var version: Int = VocabularyModel.formatVersion
    /// Tracked lemmas by lemma id.
    private(set) var lemmas: [Int: LemmaRecord] = [:]

    init() {}

    enum CodingKeys: String, CodingKey { case version = "v", lemmas = "l" }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        version = try c.decodeIfPresent(Int.self, forKey: .version) ?? Self.formatVersion
        lemmas = try c.decodeIfPresent([Int: LemmaRecord].self, forKey: .lemmas) ?? [:]
    }

    /// Lemmas with any evidence.
    var trackedCount: Int { lemmas.count }

    func record(for lemmaId: Int) -> LemmaRecord? { lemmas[lemmaId] }

    // MARK: Recording

    /// Book one piece of evidence. A graded answer that shows no recognition or recall
    /// (Say it, free conversation) is not word evidence and is ignored; a band outside
    /// 1…8 is clamped.
    mutating func record(_ evidence: LemmaEvidence) {
        if evidence.source == .graded && !evidence.isGraded { return }
        let band = min(max(evidence.band, FeedContract.lexBands.lowerBound), FeedContract.lexBands.upperBound)
        var record = lemmas[evidence.lemmaId] ?? LemmaRecord(band: band, lastEvidenceDay: evidence.day)
        record.band = band
        record.lastEvidenceDay = max(record.lastEvidenceDay, evidence.day)
        let recognitionOnly = evidence.source == .graded && evidence.correct
            && evidence.kinds.contains(.recognition) && !evidence.kinds.contains(.recall)
        let weight: Double
        switch evidence.source {
        case .graded: weight = 1
        case .tap: weight = Tuning.vocabTapUnknownWeight
        case .selfReport: weight = Tuning.swipeReviewEvidenceWeight
        }
        record.observations.append(LemmaObservation(day: evidence.day, known: evidence.correct, weight: weight,
                                                    recognitionOnly: recognitionOnly))
        if record.observations.count > Tuning.vocabObservationsKept {
            record.observations.removeFirst(record.observations.count - Tuning.vocabObservationsKept)
        }
        if evidence.source == .graded {
            record.lastGradedCorrect = evidence.correct
            record.lastGradedRecognitionOnly = recognitionOnly
            if evidence.correct {
                record.gradedMissStreak = 0
                if evidence.kinds.contains(.recognition) { Self.append(evidence.day, to: &record.recognitionDays) }
                if evidence.kinds.contains(.recall) { Self.append(evidence.day, to: &record.recallDays) }
            } else {
                record.gradedMissStreak += 1
            }
            Self.updateProof(&record, day: evidence.day)
        }
        lemmas[evidence.lemmaId] = record
        trimIfNeeded()
    }

    private static func append(_ day: Int, to days: inout [Int]) {
        guard !days.contains(day) else { return }
        days.append(day)
        days.sort()
        let keep = max(Tuning.vocabProofMinDays, Tuning.vocabProofDaysKept)
        if days.count > keep { days.removeFirst(days.count - keep) }
    }

    /// The word-level mastery rule: graded correct answers on ≥ `vocabProofMinDays`
    /// distinct days, recognition AND recall; `vocabUnproveMisses` graded misses in a
    /// row take the proof back, and it must be earned again from scratch.
    private static func updateProof(_ record: inout LemmaRecord, day: Int) {
        if record.gradedMissStreak >= Tuning.vocabUnproveMisses {
            record.provenDay = nil
            record.recognitionDays = []
            record.recallDays = []
            return
        }
        guard record.provenDay == nil else { return }
        let days = Set(record.recognitionDays).union(record.recallDays)
        if !record.recognitionDays.isEmpty && !record.recallDays.isEmpty
            && days.count >= max(1, Tuning.vocabProofMinDays) && record.lastGradedCorrect == true {
            record.provenDay = day
        }
    }

    /// Keep the model bounded: past `vocabTrackedLemmaCap`, drop the unproven lemmas
    /// with the oldest evidence (proof is never dropped).
    private mutating func trimIfNeeded() {
        guard lemmas.count > Tuning.vocabTrackedLemmaCap else { return }
        let excess = lemmas.count - Tuning.vocabTrackedLemmaCap
        let drop = lemmas.filter { !$0.value.isProven }
            .sorted { ($0.value.lastEvidenceDay, $0.key) < ($1.value.lastEvidenceDay, $1.key) }
            .prefix(excess).map(\.key)
        for id in drop { lemmas[id] = nil }
    }

    // MARK: Account sync (wave 2)

    /// The copy the account snapshot carries: at most `lemmaCap` lemmas (proven ones
    /// first, then the most recently observed) with their `observationsKept` most
    /// recent observations. Proof, band samples and streaks travel whole.
    func compactedForAccount(lemmaCap: Int = Tuning.vocabSnapshotLemmaCap,
                             observationsKept: Int = Tuning.vocabSnapshotObservationsKept) -> VocabularyModel {
        var out = VocabularyModel()
        out.version = version
        let kept = lemmas.sorted { a, b in
            if a.value.isProven != b.value.isProven { return a.value.isProven }
            if a.value.lastEvidenceDay != b.value.lastEvidenceDay { return a.value.lastEvidenceDay > b.value.lastEvidenceDay }
            return a.key < b.key
        }.prefix(max(0, lemmaCap))
        for (id, record) in kept {
            var copy = record
            let keep = max(0, observationsKept)
            if copy.observations.count > keep { copy.observations.removeFirst(copy.observations.count - keep) }
            out.lemmas[id] = copy
        }
        return out
    }

    /// Two devices' models merged per lemma by observation time: for each lemma the
    /// record whose latest evidence is later wins (`LemmaRecord.lastEvidenceDay`); on
    /// the same day the one holding more observations, then `other` (the account's
    /// copy). A lemma only one side has is kept. The tracked-lemma cap applies after.
    func merged(with other: VocabularyModel) -> VocabularyModel {
        var out = self
        out.version = max(version, other.version)
        for (id, theirs) in other.lemmas {
            guard let mine = out.lemmas[id] else {
                out.lemmas[id] = theirs
                continue
            }
            if Self.prefers(theirs, over: mine) { out.lemmas[id] = theirs }
        }
        out.trimIfNeeded()
        return out
    }

    /// Whether `a` (the incoming record) replaces `b` in a merge.
    static func prefers(_ a: LemmaRecord, over b: LemmaRecord) -> Bool {
        if a.lastEvidenceDay != b.lastEvidenceDay { return a.lastEvidenceDay > b.lastEvidenceDay }
        return a.observations.count >= b.observations.count
    }

    // MARK: Reading: proof and learning

    /// Proven in graded practice (the word-level mastery rule).
    func isProven(_ lemmaId: Int) -> Bool { lemmas[lemmaId]?.isProven ?? false }

    /// Proven lemma ids.
    var provenLemmaIds: Set<Int> { Set(lemmas.filter { $0.value.isProven }.keys) }

    /// Proven lemmas per band, index = band − 1 (bands 1…8).
    var provenPerBand: [Int] {
        var counts = [Int](repeating: 0, count: FeedContract.lexBands.upperBound)
        for record in lemmas.values where record.isProven { counts[min(max(record.band, 1), counts.count) - 1] += 1 }
        return counts
    }

    /// Words currently being learned — tracked, not proven, with evidence in the last
    /// `vocabLearningWindowDays`, and not already known on the evidence — newest
    /// evidence first, then by id. The only lemma ids that may leave the device (a
    /// candidate request's `learningLemmaIds`, ≤ `FeedContract.maxLearningLemmas`).
    func learningLemmaIds(day: Int, prior: VocabularyPrior, limit: Int = FeedContract.maxLearningLemmas) -> [Int] {
        learningLemmaIds(day: day, bands: bands(prior: prior), limit: limit)
    }

    func learningLemmaIds(day: Int, bands: VocabularyBands, limit: Int = FeedContract.maxLearningLemmas) -> [Int] {
        lemmas.filter { _, record in
            !record.isProven && day - record.lastEvidenceDay <= Tuning.vocabLearningWindowDays
                && !Self.isTrackedKnown(record, bands: bands, day: day)
        }
        .sorted { ($0.value.lastEvidenceDay, -$0.key) > ($1.value.lastEvidenceDay, -$1.key) }
        .prefix(max(0, min(limit, FeedContract.maxLearningLemmas))).map(\.key)
    }

    /// Wins the learner actually earned: words proven in graded practice.
    func wins(sinceDay: Int) -> VocabularyWins {
        let proven = lemmas.values.compactMap(\.provenDay)
        return VocabularyWins(provenWords: proven.filter { $0 >= sinceDay }.count, provenWordsTotal: proven.count,
                              sinceDay: sinceDay)
    }

    // MARK: Reading: probabilities

    /// What the model believes per band (see `VocabularyBands`). The band posteriors
    /// are the level prior (strength `vocabBandPriorStrength`) plus one sample per
    /// GRADED lemma — its latest outcome; a correct recognition-only answer counts as
    /// P(known | right) = p / (p + (1 − p)·g), with p the band's belief (refined in a
    /// second pass). Taps and self-reports never move a band.
    func bands(prior: VocabularyPrior) -> VocabularyBands {
        let count = prior.bandCount
        let strength = Tuning.vocabBandPriorStrength
        var graded = [Int](repeating: 0, count: count)
        var samples: [(band: Int, correct: Bool, recognitionOnly: Bool)] = []
        for record in lemmas.values {
            guard let correct = record.lastGradedCorrect else { continue }
            let i = min(max(record.band, 1), count) - 1
            samples.append((i, correct, record.lastGradedRecognitionOnly))
            graded[i] += 1
        }
        var belief = prior.bandProbabilities
        var a: [Double] = [], b: [Double] = []
        for _ in 0..<2 {
            a = prior.bandProbabilities.map { $0 * strength }
            b = prior.bandProbabilities.map { (1 - $0) * strength }
            for sample in samples {
                let known: Double = sample.correct ? (sample.recognitionOnly ? Self.guessCorrected(belief[sample.band]) : 1) : 0
                a[sample.band] += known
                b[sample.band] += 1 - known
            }
            belief = (0..<count).map { i -> Double in
                let n: Double = a[i] + b[i]
                return n > 0 ? a[i] / n : prior.bandProbabilities[i]
            }
        }
        let variance = (0..<count).map { i -> Double in
            let n = a[i] + b[i]
            return n > 0 ? a[i] * b[i] / (n * n * (n + 1)) : 0.25
        }
        // Fit the level curve to the posteriors, then carry each band's posterior from
        // the per-lemma average to the per-token (in-text) average on that curve's shape.
        let weights = graded.map { Double($0) + strength }
        let midpoint = samples.isEmpty
            ? prior.midpointRank
            : VocabularyPrior.fitMidpoint(edges: prior.bandEdges, bandKnown: belief, weights: weights)
        let typeCurve = VocabularyPrior.bandAverages(edges: prior.bandEdges, midpoint: midpoint, tokenWeighted: false)
        let tokenCurve = VocabularyPrior.bandAverages(edges: prior.bandEdges, midpoint: midpoint, tokenWeighted: true)
        let text = (0..<count).map { i -> Double in
            let shift = Self.logit(tokenCurve[i]) - Self.logit(typeCurve[i])
            return 1 / (1 + exp(-(Self.logit(belief[i]) + shift)))
        }
        return VocabularyBands(typeKnown: belief, variance: variance, graded: graded, midpointRank: midpoint, textKnown: text)
    }

    /// logit, clamped away from 0 and 1.
    static func logit(_ p: Double) -> Double {
        let q = min(1 - Tuning.vocabProbabilityFloor, max(Tuning.vocabProbabilityFloor, p))
        return log(q / (1 - q))
    }

    /// P(known | a correct recognition answer) for a word with prior P(known) = p:
    /// a right pick among options is a guess with probability `vocabRecognitionGuessRate`.
    static func guessCorrected(_ p: Double) -> Double {
        let g = Tuning.vocabRecognitionGuessRate
        let denominator = p + (1 - p) * g
        return denominator > 0 ? p / denominator : 0
    }

    /// P(known) of a lemma met in text: a tracked lemma's own estimate, else its band's
    /// in-text belief.
    func knownProbability(_ lemmaId: Int, band: Int, bands: VocabularyBands, day: Int) -> Double {
        guard let record = lemmas[lemmaId] else { return bands.text(band: band) }
        return Self.knownProbability(record, bands: bands, day: day)
    }

    /// P(known) of a tracked lemma: its band's in-text belief as a prior (strength
    /// `vocabLemmaPriorStrength`), plus its own observations, each weighted by
    /// recency (half-life `vocabEvidenceHalfLifeDays`), so old evidence fades back to
    /// the band. A proven lemma is known (1).
    static func knownProbability(_ record: LemmaRecord, bands: VocabularyBands, day: Int) -> Double {
        if record.isProven { return 1 }
        let p = bands.text(band: record.band)
        let strength = Tuning.vocabLemmaPriorStrength
        var a = p * strength, b = (1 - p) * strength
        let halfLife = max(1, Tuning.vocabEvidenceHalfLifeDays)
        for o in record.observations {
            let w = o.weight * pow(0.5, Double(max(0, day - o.day)) / halfLife)
            let known = o.known ? (o.recognitionOnly ? guessCorrected(p) : 1) : 0
            a += w * known
            b += w * (1 - known)
        }
        return a + b > 0 ? a / (a + b) : p
    }

    /// Tracked-known: proven, or P(known) ≥ `vocabKnownRetrievability` with the latest
    /// observation positive (no negative evidence since).
    static func isTrackedKnown(_ record: LemmaRecord, bands: VocabularyBands, day: Int) -> Bool {
        if record.isProven { return true }
        guard record.observations.last?.known == true else { return false }
        return knownProbability(record, bands: bands, day: day) >= Tuning.vocabKnownRetrievability
    }

    /// The size estimate with its interval.
    func estimate(prior: VocabularyPrior) -> VocabularyEstimate {
        let b = bands(prior: prior)
        return VocabularyEstimate(bandKnown: b.typeKnown, bandVariance: b.variance, gradedLemmasPerBand: b.graded,
                                  bandSizes: VocabularyPrior.bandSizes(prior.bandEdges), fittedMidpoint: b.midpointRank)
    }

    /// The vocabulary part of a level-up at `level` (FE-18): measured only once the
    /// estimate is showable, passed at `vocabLevelGateShare` of the level's target.
    func levelGate(level: CEFRLevel, config: TargetLanguageConfig, prior: VocabularyPrior) -> VocabularyGateStatus {
        let target = VocabularyPrior.target(config: config, level: level)
        let estimate = estimate(prior: prior)
        guard estimate.isShowable(target: target) else { return .notMeasured }
        let known = Int(estimate.knownWithin(rankLimit: target).estimate.rounded())
        let needed = Int((Tuning.vocabLevelGateShare * Double(target)).rounded(.up))
        return known >= needed ? .passed(known: known, needed: needed) : .notYet(known: known, needed: needed)
    }

    // MARK: Snapshot

    /// The read-only view one recompose uses (see `VocabularySnapshot`).
    func snapshot(config: TargetLanguageConfig, level: CEFRLevel?, day: Int) -> VocabularySnapshot {
        let prior = VocabularyPrior.make(config: config, level: level)
        let b = bands(prior: prior)
        var known: [Int: Double] = [:]
        known.reserveCapacity(lemmas.count)
        var proven = Set<Int>()
        for (id, record) in lemmas {
            known[id] = Self.knownProbability(record, bands: b, day: day)
            if record.isProven { proven.insert(id) }
        }
        return VocabularySnapshot(languageCode: config.code, day: day, level: level, bandKnown: b.typeKnown,
                                  textBandKnown: b.textKnown, trackedKnown: known, proven: proven,
                                  learningLemmaIds: learningLemmaIds(day: day, bands: b))
    }
}

/// What the vocabulary model believes per frequency band (index = band − 1, every
/// band including the open one).
nonisolated struct VocabularyBands: Hashable, Sendable {
    /// P(known) of a random lemma of the band (the X-Lex quantity: the size estimate,
    /// "assumed known" and the frontier read it).
    let typeKnown: [Double]
    /// Posterior variance of `typeKnown`.
    let variance: [Double]
    /// Graded lemmas behind each band.
    let graded: [Int]
    /// The level-curve midpoint fitted to `typeKnown` (the prior's when nothing is graded).
    let midpointRank: Double
    /// P(known) of a lemma MET IN TEXT in the band: running text draws a band's
    /// frequent end far more often (Zipf), and those words are better known, so this is
    /// above `typeKnown`. Coverage and every per-item reading use it.
    let textKnown: [Double]

    func text(band: Int) -> Double { textKnown[min(max(band, 1), textKnown.count) - 1] }
}

// MARK: - Snapshot

/// An immutable view of the vocabulary model for one recompose, cheap to query per
/// lemma (the scorer touches ~100 lemmas × ~200 candidates). Never encoded, never
/// sent (the model itself syncs with the account; this view does not).
nonisolated struct VocabularySnapshot: Hashable, Sendable {
    let languageCode: String
    /// The `VocabularyDay` it was taken on.
    let day: Int
    /// The level the prior used (nil = day one).
    let level: CEFRLevel?
    /// P(known) of a random lemma per band (posterior), index = band − 1, bands
    /// 1…edges.count + 1: "assumed known" and the frontier read it.
    let bandKnown: [Double]
    /// P(known) of a lemma met in text per band (`VocabularyBands.textKnown`): what an
    /// untracked lemma of an item counts for.
    let textBandKnown: [Double]
    /// P(known) of every tracked lemma (proven = 1).
    let trackedKnown: [Int: Double]
    /// Lemmas proven in graded practice.
    let proven: Set<Int>
    /// Words being learned, newest evidence first (≤ 20; the request's `learningLemmaIds`).
    let learningLemmaIds: [Int]
    /// The same, as a set.
    let learning: Set<Int>

    /// `textBandKnown` nil = the same as `bandKnown` (fixtures).
    init(languageCode: String, day: Int, level: CEFRLevel?, bandKnown: [Double], textBandKnown: [Double]? = nil,
         trackedKnown: [Int: Double], proven: Set<Int>, learningLemmaIds: [Int]) {
        self.languageCode = languageCode
        self.day = day
        self.level = level
        self.bandKnown = bandKnown.isEmpty ? [0] : bandKnown
        let text = textBandKnown ?? bandKnown
        self.textBandKnown = text.count == self.bandKnown.count ? text : self.bandKnown
        self.trackedKnown = trackedKnown
        self.proven = proven
        self.learningLemmaIds = learningLemmaIds
        learning = Set(learningLemmaIds)
    }

    /// A snapshot with no evidence: the level prior alone.
    static func prior(config: TargetLanguageConfig, level: CEFRLevel?, day: Int = 0) -> VocabularySnapshot {
        VocabularyModel().snapshot(config: config, level: level, day: day)
    }

    /// Highest band index (the open band).
    var bandCount: Int { bandKnown.count }

    /// P(known) for a lemma of `band` met in an item.
    func knownProbability(lemmaId: Int, band: Int) -> Double {
        trackedKnown[lemmaId] ?? textBandKnown[min(max(band, 1), bandCount) - 1]
    }

    func isProven(_ lemmaId: Int) -> Bool { proven.contains(lemmaId) }

    /// The highest band b such that every band 1…b has P(known) ≥ `vocabAssumedKnownBandP`
    /// (0 = none): "assumed known" for ranking only, never proof.
    var assumedKnownBand: Int {
        var contiguous = 0
        for p in bandKnown {
            guard p >= Tuning.vocabAssumedKnownBandP else { break }
            contiguous += 1
        }
        return contiguous
    }

    /// The first band the learner is not assumed to know: where next words come from.
    var frontierBand: Int { min(bandCount, assumedKnownBand + 1) }

    /// The core track's current band, by the device's own estimate (the server's pack
    /// order may override it through `ComprehensionContext`).
    var coreBand: Int { frontierBand }

    /// Share of `lemmaIds` not yet proven (a pack's `unprovenShare(k)`, §2.7); 0 for none.
    func unprovenShare(of lemmaIds: [Int]) -> Double {
        let unique = Set(lemmaIds)
        guard !unique.isEmpty else { return 0 }
        return Double(unique.filter { !proven.contains($0) }.count) / Double(unique.count)
    }
}

// MARK: - Foundation lemma bands

/// `Resources/FoundationLemmaBands.json` (FE-5's `stamp_foundation_lemmas.py`): for
/// Okiri's own foundation items, content item id → `{lemmaId, band}`. Bands only,
/// never ranks. The file exists only once a language's lexicon is loaded; every
/// reader tolerates its absence.
nonisolated struct FoundationLemmaBands: Hashable, Sendable {
    struct Entry: Codable, Hashable, Sendable {
        let lemmaId: Int
        let band: Int
    }

    let language: String?
    let items: [String: Entry]

    static let empty = FoundationLemmaBands(language: nil, items: [:])
    static let resourceName = "FoundationLemmaBands"

    private struct File: Decodable {
        let language: String?
        let items: [String: Entry]?
    }

    /// Decode the file; nil when it is not the expected shape.
    static func decode(_ data: Data) -> FoundationLemmaBands? {
        guard let file = try? JSONDecoder().decode(File.self, from: data) else { return nil }
        let items = (file.items ?? [:]).filter { FeedContract.lexBands.contains($0.value.band) }
        return FoundationLemmaBands(language: file.language, items: items)
    }

    /// The bundled file for `languageCode`, or `.empty` when there is none (or it is
    /// another language's). On Linux the harness's working directory holds Resources/.
    static func bundled(languageCode: String) -> FoundationLemmaBands {
        let urls = [Bundle.main.url(forResource: resourceName, withExtension: "json"),
                     URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
                        .appendingPathComponent("Resources/\(resourceName).json")]
        for case let url? in urls {
            if let data = try? Data(contentsOf: url), let bands = decode(data),
               bands.language == nil || bands.language == languageCode {
                return bands
            }
        }
        return .empty
    }

    /// The lemma and band of a seeded gap, by its content item id.
    func entry(contentItemId: String?) -> Entry? { contentItemId.flatMap { items[$0] } }
}
