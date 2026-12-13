import Foundation
import Observation

nonisolated struct ContinuousPlacementScope: Codable, Hashable, Sendable {
    let learner: SpeakEvidenceLearner
    let workspace: SpeakEvidenceScope
    let languageCode: String
    let variety: String
}

nonisolated enum ContinuousPlacementUse: String, Codable, Sendable {
    case practice, probe, retention, scene, speakingSample
}

nonisolated struct ContinuousPlacementItem: Codable, Hashable, Sendable {
    let id: String
    let stimulusID: String
    let skill: ContinuousPlacementSkill
    let difficulty: Double
    var discrimination: Double = Tuning.continuousPlacementDefaultDiscrimination
    var guess: Double = Tuning.continuousPlacementDefaultGuess
    var calibrated = false
    var use: ContinuousPlacementUse = .practice

    fileprivate var isUsable: Bool {
        !id.isEmpty && !stimulusID.isEmpty && difficulty.isFinite
            && discrimination.isFinite && discrimination > 0
            && discrimination <= Tuning.continuousPlacementMaxDiscrimination
            && guess.isFinite && (0..<1).contains(guess)
    }

    fileprivate var gradedWeight: Double {
        switch use {
        case .practice, .probe:
            return calibrated ? Tuning.continuousPlacementCalibratedWeight : Tuning.continuousPlacementUncalibratedWeight
        case .scene: return Tuning.continuousPlacementSceneWeight
        case .speakingSample: return Tuning.continuousPlacementSpeakingSampleWeight
        case .retention: return 0
        }
    }
}

/// Supply from the current approved inventory. Withdrawal removes the inventory
/// or advances its revision. A revoked item in a still-active pack can also
/// be invalidated explicitly.
nonisolated struct ContinuousPlacementInventory: Sendable {
    let pack: PlacementPackIdentity
    let items: [ContinuousPlacementItem]

    fileprivate func item(_ id: String) -> ContinuousPlacementItem? {
        let matches = items.filter { $0.id == id }
        guard matches.count == 1, let item = matches.first, item.isUsable else { return nil }
        return item
    }
}

nonisolated struct ContinuousPlacementPace: Sendable {
    let cardsSinceProbe: Int
    let mediaCards: Int
    let learningSlots: Int
    let probes: Int
    let easingAfterMiss: Bool

    fileprivate func permitsProbe(calibrating: Bool) -> Bool {
        let spacing = calibrating
            ? Tuning.continuousPlacementProbeSpacingCalibrating : Tuning.continuousPlacementProbeSpacingCommitted
        let probeShare = calibrating
            ? Tuning.continuousPlacementProbeShareCalibrating : Tuning.continuousPlacementProbeShareCommitted
        guard !easingAfterMiss, cardsSinceProbe >= spacing,
              mediaCards >= 0, probes >= 0, learningSlots >= probes else { return false }
        let nextLearning = Double(learningSlots) + 1
        let nextProbes = Double(probes) + 1
        return nextProbes / nextLearning <= probeShare
            && Double(mediaCards) / (Double(mediaCards) + nextLearning) >= Tuning.continuousPlacementMinMediaShare
    }
}

nonisolated struct ContinuousPlacementRetention: Codable, Hashable, Sendable {
    let itemID: String
    let stimulusID: String
    let provenAt: Date
    let days: Int

    fileprivate func isDue(for item: ContinuousPlacementItem, at now: Date) -> Bool {
        let scheduled = Double(days) * 86_400
        let window = scheduled * Tuning.continuousPlacementRetentionEarlyFactor
            ... scheduled * Tuning.continuousPlacementRetentionLateFactor
        return Tuning.continuousPlacementRetentionDays.contains(days) && !itemID.isEmpty && !stimulusID.isEmpty
            && itemID != item.id && stimulusID != item.stimulusID
            && window.contains(now.timeIntervalSince(provenAt))
    }
}

nonisolated struct ContinuousPlacementRetentionResult: Equatable, Sendable {
    let itemID: String
    let correct: Bool
    let occurredAt: Date
    let anchor: ContinuousPlacementRetention
}

nonisolated enum ContinuousPlacementOutcome: Codable, Equatable, Sendable {
    case graded(correct: Bool, assisted: Bool)
    case difficultyFeedback(tooHard: Bool)
    case wordTap
    case fastSkip(seconds: Double, session: Int, comfort: Bool)
    case watch
    case skipped

    fileprivate func likelihood(for item: ContinuousPlacementItem) -> (correct: Bool, weight: Double)? {
        switch self {
        case let .graded(correct, assisted) where !assisted: return (correct, item.gradedWeight)
        case let .difficultyFeedback(tooHard) where item.skill == .reading || item.skill == .listening:
            return (!tooHard, Tuning.continuousPlacementDifficultyFeedbackWeight)
        case .wordTap where item.skill == .vocabulary: return (false, Tuning.continuousPlacementWordTapWeight)
        case let .fastSkip(seconds, session, comfort)
            where comfort && (0..<Tuning.continuousPlacementFastSkipMaxSeconds).contains(seconds)
                && (1...Tuning.continuousPlacementFastSkipMaxSession).contains(session)
                && (item.skill == .reading || item.skill == .listening):
            return (false, Tuning.continuousPlacementFastSkipWeight)
        default: return nil
        }
    }
}

nonisolated enum ContinuousPlacementDecision: Equatable, Sendable {
    case accepted, duplicate, rejected
}

nonisolated struct ContinuousPlacementAttempt: Codable, Equatable, Sendable {
    fileprivate let id: UUID
    fileprivate let generation: UUID
    fileprivate let scope: ContinuousPlacementScope
    fileprivate let pack: PlacementPackIdentity
    fileprivate let item: ContinuousPlacementItem
    fileprivate let presentedAt: Date
    fileprivate let retention: ContinuousPlacementRetention?

    var itemID: String { item.id }
    var capturedItem: ContinuousPlacementItem { item }
}

/// Stores only item identifiers, scope, timing and scoring decisions. Lesson
/// text, learner answers, recordings and mastery records are outside this store.
@MainActor
@Observable
final class ContinuousPlacementStore {
    private struct Exposure: Codable {
        let id: UUID
        let generation: UUID
        let presentedAt: Date
        let pack: PlacementPackIdentity
        let item: ContinuousPlacementItem
        var result: ContinuousPlacementOutcome?
        var occurredAt: Date?
        let retention: ContinuousPlacementRetention?
    }

    private struct Profile: Codable {
        let beganAt: Date
        var exposures: [Exposure] = []
        var invalidItems: [PlacementPackIdentity: Set<String>] = [:]
        var startingPoint: CEFRLevel?
    }

    private static let key = "ff.continuousPlacement.v1"
    private let defaults: UserDefaults?
    private let storageUsable: Bool
    private var profiles: [ContinuousPlacementScope: Profile]
    private var activeScope: ContinuousPlacementScope?
    private var sourceEpoch: UUID?
    private var generation = UUID()

    init(defaults: UserDefaults?) {
        self.defaults = defaults
        if let data = defaults?.data(forKey: Self.key) {
            let loaded = try? JSONDecoder().decode([ContinuousPlacementScope: Profile].self, from: data)
            storageUsable = loaded != nil
            profiles = loaded ?? [:]
        } else {
            storageUsable = true
            profiles = [:]
        }
    }

    func activate(_ scope: ContinuousPlacementScope, epoch: UUID? = nil) {
        guard scope != activeScope || epoch != sourceEpoch else { return }
        activeScope = scope
        sourceEpoch = epoch
        generation = UUID()
    }

    func start(now: Date = Date()) {
        guard storageUsable, now.timeIntervalSinceReferenceDate.isFinite,
              let scope = activeScope, profiles[scope] == nil else { return }
        profiles[scope] = Profile(beganAt: now)
        save()
    }

    func hasStarted(learner: SpeakEvidenceLearner, languageCode: String) -> Bool {
        profiles.keys.contains { $0.learner == learner && $0.languageCode == languageCode && $0.workspace == .personal }
    }

    /// Safe to read from a view, including on a cold launch before activation.
    /// Reading the badge must never write a commitment or invalidate an attempt.
    func pendingDeadline(for scope: ContinuousPlacementScope) -> Date? {
        guard let profile = profiles[scope], profile.startingPoint == nil else { return nil }
        return ContinuousPlacementEstimate.calibrationDeadline(from: profile.beganAt)
    }

    func discard(learner: SpeakEvidenceLearner) {
        profiles = profiles.filter { $0.key.learner != learner }
        save()
    }

    func begin(itemID: String, inventory: ContinuousPlacementInventory, now: Date = Date(),
               pace: ContinuousPlacementPace? = nil, retention: ContinuousPlacementRetention? = nil) -> ContinuousPlacementAttempt? {
        guard let scope = scope(for: inventory.pack), let item = inventory.item(itemID),
              now.timeIntervalSinceReferenceDate.isFinite else { return nil }
        if item.use == .probe {
            guard let pace, nextProbe(inventory: inventory, pace: pace, now: now)?.id == item.id else { return nil }
        }
        guard var profile = profiles[scope], now >= profile.beganAt,
              profile.invalidItems[inventory.pack]?.contains(itemID) != true,
              !profile.exposures.contains(where: { $0.item.id == itemID }) else { return nil }
        if item.use == .retention {
            guard let retention, retention.isDue(for: item, at: now),
                  !profile.exposures.contains(where: {
                      $0.item.stimulusID == item.stimulusID || $0.retention == retention
                  }) else { return nil }
        } else if retention != nil {
            return nil
        }
        let id = UUID()
        profile.exposures.append(Exposure(id: id, generation: generation, presentedAt: now, pack: inventory.pack,
                                          item: item, retention: retention))
        profiles[scope] = profile
        save()
        return ContinuousPlacementAttempt(id: id, generation: generation, scope: scope, pack: inventory.pack,
                                          item: item, presentedAt: now, retention: retention)
    }

    @discardableResult
    func record(_ attempt: ContinuousPlacementAttempt, outcome: ContinuousPlacementOutcome,
                inventory: ContinuousPlacementInventory, now: Date = Date()) -> ContinuousPlacementDecision {
        guard let scope = scope(for: inventory.pack), scope == attempt.scope,
              inventory.pack == attempt.pack, inventory.item(attempt.itemID) == attempt.item,
              var profile = profiles[scope], let index = profile.exposures.firstIndex(where: { $0.id == attempt.id }),
              profile.invalidItems[inventory.pack]?.contains(attempt.itemID) != true else { return .rejected }
        let exposure = profile.exposures[index]
        guard exposure.pack == attempt.pack, exposure.item == attempt.item, exposure.generation == attempt.generation,
              exposure.presentedAt == attempt.presentedAt, exposure.retention == attempt.retention else { return .rejected }
        if let existing = exposure.result { return existing == outcome ? .duplicate : .rejected }
        let window = 0...Tuning.continuousPlacementRecordWindowSeconds
        guard attempt.generation == generation, window.contains(now.timeIntervalSince(attempt.presentedAt)) else {
            return .rejected
        }
        profile.exposures[index].result = outcome
        profile.exposures[index].occurredAt = now
        profiles[scope] = profile
        _ = startingPoint(pack: inventory.pack, now: now)
        save()
        return .accepted
    }

    func invalidate(itemID: String, pack: PlacementPackIdentity) {
        guard let scope = scope(for: pack), var profile = profiles[scope] else { return }
        profile.invalidItems[pack, default: []].insert(itemID)
        profiles[scope] = profile
        save()
    }

    func estimate(pack: PlacementPackIdentity, now: Date = Date()) -> ContinuousPlacementEstimate? {
        guard let scope = scope(for: pack), let profile = profiles[scope] else { return nil }
        var stimulusCounts: [String: Int] = [:]
        var tapCounts: [String: Int] = [:]
        let signals = profile.exposures.compactMap { exposure -> ContinuousPlacementSignal? in
            let item = exposure.item
            guard exposure.pack == pack, profile.invalidItems[pack]?.contains(item.id) != true, item.use != .retention,
                  let occurredAt = exposure.occurredAt, occurredAt <= now, let outcome = exposure.result,
                  let scored = outcome.likelihood(for: item), scored.weight > 0 else { return nil }
            var weight = scored.weight
            if case .wordTap = outcome {
                tapCounts[item.stimulusID, default: 0] += 1
                guard tapCounts[item.stimulusID, default: 0] <= Tuning.continuousPlacementWordTapsPerStimulus else {
                    return nil
                }
            }
            let graded: Bool
            if case .graded = outcome {
                graded = true
                let key = item.skill.rawValue + ":" + item.stimulusID
                stimulusCounts[key, default: 0] += 1
                let count = stimulusCounts[key, default: 0]
                guard count <= Tuning.continuousPlacementGradedPerStimulus else { return nil }
                if count > 1 { weight *= Tuning.continuousPlacementRepeatGradedFactor }
            } else {
                graded = false
            }
            return ContinuousPlacementSignal(skill: item.skill, difficulty: item.difficulty, discrimination: item.discrimination,
                                             guess: item.guess, correct: scored.correct, weight: weight, occurredAt: occurredAt,
                                             eligibleForStartingPoint: graded)
        }
        return ContinuousPlacementEstimate(signals: signals, now: now)
    }

    /// The first committed starting estimate is retained independently of mastery.
    func startingPoint(pack: PlacementPackIdentity, now: Date = Date()) -> CEFRLevel? {
        guard let scope = scope(for: pack), var profile = profiles[scope] else { return nil }
        if let existing = profile.startingPoint { return existing }
        guard let band = estimate(pack: pack, now: now)?.startingBand(now: now, beganAt: profile.beganAt) else { return nil }
        profile.startingPoint = band
        profiles[scope] = profile
        save()
        return band
    }

    func retentionResults(pack: PlacementPackIdentity) -> [ContinuousPlacementRetentionResult] {
        guard let scope = scope(for: pack), let profile = profiles[scope] else { return [] }
        return profile.exposures.compactMap { exposure in
            guard exposure.pack == pack, profile.invalidItems[pack]?.contains(exposure.item.id) != true,
                  let anchor = exposure.retention,
                  let occurredAt = exposure.occurredAt, case .graded(let correct, false) = exposure.result else { return nil }
            return ContinuousPlacementRetentionResult(itemID: exposure.item.id, correct: correct,
                                                      occurredAt: occurredAt, anchor: anchor)
        }
    }

    func nextProbe(inventory: ContinuousPlacementInventory, pace: ContinuousPlacementPace,
                   now: Date = Date()) -> ContinuousPlacementItem? {
        guard let scope = scope(for: inventory.pack), let profile = profiles[scope],
              let estimate = estimate(pack: inventory.pack, now: now) else { return nil }
        let calibrating = startingPoint(pack: inventory.pack, now: now) == nil
        guard pace.permitsProbe(calibrating: calibrating) else { return nil }
        let exposed = Set(profile.exposures.map { $0.item.stimulusID })
        let itemCounts = Dictionary(grouping: inventory.items, by: \.id).mapValues(\.count)
        let candidates = inventory.items.compactMap { item -> (item: ContinuousPlacementItem, gain: Double)? in
            guard item.use == .probe, itemCounts[item.id] == 1, item.isUsable, !exposed.contains(item.stimulusID),
                  profile.invalidItems[inventory.pack]?.contains(item.id) != true,
                  calibrating
                    || estimate.belief(for: item.skill).standardError > Tuning.continuousPlacementProbeMinStandardError
            else { return nil }
            let success = estimate.predictedSuccess(skill: item.skill, difficulty: item.difficulty,
                                                    discrimination: item.discrimination, guess: item.guess)
            guard Tuning.continuousPlacementProbeSuccessRange.contains(success) else { return nil }
            let weight = calibrating && (item.skill == .grammar || item.skill == .vocabulary)
                ? Tuning.continuousPlacementFloorSkillProbeBoost : 1
            let gain = estimate.informationGain(skill: item.skill, difficulty: item.difficulty,
                                                discrimination: item.discrimination, guess: item.guess, weight: item.gradedWeight)
            return (item, weight * gain)
        }
        return candidates.sorted {
            $0.gain == $1.gain ? $0.item.id < $1.item.id : $0.gain > $1.gain
        }.first?.item
    }

    private func scope(for pack: PlacementPackIdentity) -> ContinuousPlacementScope? {
        guard let scope = activeScope, scope.languageCode == pack.languageCode,
              scope.variety == pack.variety, !pack.revision.isEmpty else { return nil }
        return scope
    }

    private func save() {
        guard storageUsable, let defaults, let data = try? JSONEncoder().encode(profiles) else { return }
        defaults.set(data, forKey: Self.key)
    }
}
