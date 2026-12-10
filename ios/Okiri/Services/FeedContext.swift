//
//  FeedContext.swift
//  Okiri
//
//  Context signals (pass 3 notes, 8 December 2026: "the feed knows the learner's
//  context"; wave 4). The recommender reads the moment — time of day and day of week,
//  how long this sitting has gone on, the connection, and (with permission) the place
//  type and motion — and LEARNS per learner what they do in each context (speaking at
//  home, media only at work, audio in the car). The card mix and order then tilt toward
//  what this learner does there; they are never restricted to it.
//
//   • `FeedContextKey`: the coarse context bucket (daypart × weekend × place × motion).
//     Raw location never reaches this file: the phone works out place types itself and
//     only the label is used, and only with permission (`FeedPlaceType`).
//   • `FeedContextMemory`: per bucket, decayed counts of learning cards answered vs
//     scrolled past and of content completed vs skipped per kind. Per target language,
//     on the device only (UserDefaults), cleared with "Reset what it learned".
//   • `FeedContextTilt`: what the composer applies: a learning-share multiplier and a
//     small value bias per content kind, from this learner's own history in this bucket
//     (shrunk to neutral while evidence is thin), plus fixed rules: a long sitting leans
//     to comfort, a constrained connection leans to Shorts, offline asks nothing new,
//     and in a moving vehicle no card that needs reading or typing is offered (no
//     learning cards, no news; the hands-free car mode is a later package).
//
//  Pure value types; `FeedModel` gathers the inputs it has and applies the tilt. The
//  connectivity monitor lives in `FeedConnectivity` (the only part that imports Network).
//

import Foundation

// MARK: - Inputs

/// The connection as the feed reads it.
nonisolated enum FeedConnectivity: String, Codable, Hashable, Sendable, CaseIterable {
    /// Wi-Fi or wired, not constrained.
    case unmetered
    /// Cellular or another expensive path.
    case metered
    /// Low Data Mode (a constrained path).
    case constrained
    case offline
    case unknown
}

/// Motion, with motion permission (none gathered yet: `.unknown`).
nonisolated enum FeedMotion: String, Codable, Hashable, Sendable, CaseIterable {
    case still, walking, vehicle, unknown
}

/// The part of the day an hour falls in.
nonisolated enum FeedDaypart: String, Codable, Hashable, Sendable, CaseIterable {
    case morning, afternoon, evening, night

    init(hour: Int) {
        switch hour {
        case 5..<12: self = .morning
        case 12..<17: self = .afternoon
        case 17..<22: self = .evening
        default: self = .night
        }
    }
}

/// The context bucket the memory learns per (coarse on purpose: a handful of buckets
/// fill in within days).
nonisolated struct FeedContextKey: Hashable, Sendable, Codable {
    var daypart: FeedDaypart
    var weekend: Bool
    var place: FeedPlaceType
    var motion: FeedMotion

    var id: String { "\(daypart.rawValue)|\(weekend ? "we" : "wd")|\(place.rawValue)|\(motion.rawValue)" }

    init(daypart: FeedDaypart, weekend: Bool, place: FeedPlaceType = .unknown, motion: FeedMotion = .unknown) {
        self.daypart = daypart
        self.weekend = weekend
        self.place = place
        self.motion = motion
    }

    /// The bucket of a moment.
    init(date: Date, calendar: Calendar, place: FeedPlaceType = .unknown, motion: FeedMotion = .unknown) {
        let hour = calendar.component(.hour, from: date)
        let weekday = calendar.component(.weekday, from: date)
        self.init(daypart: FeedDaypart(hour: hour), weekend: weekday == 1 || weekday == 7, place: place, motion: motion)
    }
}

nonisolated extension FeedPlaceType: Codable {}

// MARK: - Memory

/// Decayed counts for one bucket.
nonisolated struct FeedContextCounts: Codable, Hashable, Sendable {
    var learningAnswered: Double = 0
    var learningSkipped: Double = 0
    /// Per content kind raw value: completed / left early.
    var completed: [String: Double] = [:]
    var skipped: [String: Double] = [:]

    enum CodingKeys: String, CodingKey { case learningAnswered = "la", learningSkipped = "ls", completed = "c", skipped = "s" }

    mutating func scale(_ k: Double) {
        learningAnswered *= k
        learningSkipped *= k
        completed = completed.mapValues { $0 * k }
        skipped = skipped.mapValues { $0 * k }
    }

    var learningEvidence: Double { learningAnswered + learningSkipped }
}

/// What this learner does in each context, per target language (device only).
nonisolated struct FeedContextMemory: Codable, Hashable, Sendable {
    var version = 1
    var buckets: [String: FeedContextCounts] = [:]
    /// Everything this learner did, all contexts together (the baseline a bucket is read against).
    var overall = FeedContextCounts()

    enum CodingKeys: String, CodingKey { case version = "v", buckets = "b", overall = "o" }

    /// A learning card left: answered or scrolled past.
    mutating func learningCard(answered: Bool, in key: FeedContextKey) {
        decayAll()
        for apply in [true, false] {
            var counts = apply ? (buckets[key.id] ?? FeedContextCounts()) : overall
            if answered { counts.learningAnswered += 1 } else { counts.learningSkipped += 1 }
            if apply { buckets[key.id] = counts } else { overall = counts }
        }
    }

    /// A content card left: completed (or read through) or not.
    mutating func contentCard(kind: FeedKind, completed: Bool, in key: FeedContextKey) {
        decayAll()
        for apply in [true, false] {
            var counts = apply ? (buckets[key.id] ?? FeedContextCounts()) : overall
            if completed { counts.completed[kind.rawValue, default: 0] += 1 } else { counts.skipped[kind.rawValue, default: 0] += 1 }
            if apply { buckets[key.id] = counts } else { overall = counts }
        }
    }

    /// Every count loses `feedContextDecayPerEvent` per new event, so old habits fade.
    private mutating func decayAll() {
        let k = max(0, min(1, 1 - Tuning.feedContextDecayPerEvent))
        guard k < 1 else { return }
        for key in buckets.keys { buckets[key]!.scale(k) }
        overall.scale(k)
        if buckets.count > Tuning.feedContextBucketCap {
            let weakest = buckets.sorted { $0.value.learningEvidence < $1.value.learningEvidence }.prefix(buckets.count - Tuning.feedContextBucketCap)
            for (key, _) in weakest { buckets[key] = nil }
        }
    }

    // MARK: Persistence (device only, per language)

    static func storageKey(language code: String) -> String { "ff.feedContext.v1.\(code)" }

    static func load(language code: String, defaults: UserDefaults = .standard) -> FeedContextMemory {
        guard let data = defaults.data(forKey: storageKey(language: code)),
              let memory = try? JSONDecoder().decode(FeedContextMemory.self, from: data) else { return FeedContextMemory() }
        return memory
    }

    func save(language code: String, defaults: UserDefaults = .standard) {
        guard let data = try? JSONEncoder().encode(self) else { return }
        defaults.set(data, forKey: Self.storageKey(language: code))
    }

    static func reset(language code: String, defaults: UserDefaults = .standard) {
        defaults.removeObject(forKey: storageKey(language: code))
    }
}

// MARK: - Tilt

/// What the composer applies for this moment.
nonisolated struct FeedContextTilt: Hashable, Sendable {
    /// Multiplies the session's learning share (1 = neutral).
    var learningShare: Double = 1
    /// Added to a content card's value, per kind (0 = neutral).
    var kindBias: [FeedKind: Double] = [:]
    /// No learning cards and no reading cards (a moving vehicle).
    var handsFreeOnly: Bool = false
    /// Lean to comfort (a long sitting).
    var comfort: Bool = false

    static let neutral = FeedContextTilt()

    /// The tilt for a moment: this learner's history in the bucket against their overall
    /// rates (shrunk by `feedContextShrinkEvidence`), then the fixed rules.
    static func make(memory: FeedContextMemory, key: FeedContextKey, connectivity: FeedConnectivity,
                     sessionMinutes: Double) -> FeedContextTilt {
        var tilt = FeedContextTilt()
        let bucket = memory.buckets[key.id] ?? FeedContextCounts()
        let shrink = max(0, Tuning.feedContextShrinkEvidence)
        // Learning: answered share here vs overall. The bucket is shrunk toward the learner's
        // OWN overall rate, read as it stands (one half with no evidence). It used to be
        // compared with an overall rate smoothed toward one half, which made "here" differ
        // from "overall" for a learner who has only ever used the feed in one context, where
        // the two are the same cards: someone who answers nine learning cards in ten then
        // got 5–10 % more of them everywhere, on no evidence about the moment (gate G2).
        let evidence = memory.overall.learningEvidence
        let overallRate = evidence > 0 ? memory.overall.learningAnswered / evidence : 0.5
        let hereRate = (bucket.learningAnswered + overallRate * shrink) / max(1e-9, bucket.learningEvidence + shrink)
        let span = max(0, Tuning.feedContextLearningTiltMax)
        tilt.learningShare = min(1 + span, max(1 - span, 1 + 2 * (hereRate - overallRate)))
        // Kinds: completion share here vs overall, per kind. (The overall rate here IS still
        // smoothed toward one half, so with one context a kind the learner mostly finishes
        // gets a small bonus and one they mostly leave a small penalty. That is a preference
        // for a kind, not a fact about the moment. It is left as it was: removing it changed
        // the mix of kinds in the simulation with no measured gain, and the preference
        // belongs in the taste model before it is taken out of here.)
        for kind in FeedKind.allCases where kind.isContent {
            let k = kind.rawValue
            let overallDone = memory.overall.completed[k] ?? 0, overallSkip = memory.overall.skipped[k] ?? 0
            let base = (overallDone + 1) / (overallDone + overallSkip + 2)
            let done = bucket.completed[k] ?? 0, skip = bucket.skipped[k] ?? 0
            let here = (done + base * shrink) / (done + skip + shrink)
            let bias = min(Tuning.feedContextKindBiasMax, max(-Tuning.feedContextKindBiasMax, Tuning.feedContextKindBiasGain * (here - base)))
            if abs(bias) > 1e-9 { tilt.kindBias[kind] = bias }
        }
        // Fixed rules.
        if connectivity == .constrained || connectivity == .metered {
            let lean = connectivity == .constrained ? Tuning.feedContextConstrainedClipBias : Tuning.feedContextMeteredClipBias
            tilt.kindBias[.clip, default: 0] += lean
        }
        if sessionMinutes >= Tuning.feedContextLongSessionMinutes { tilt.comfort = true }
        if key.motion == .vehicle {
            tilt.handsFreeOnly = true
            tilt.learningShare = 0
            tilt.kindBias[.news] = -Double.greatestFiniteMagnitude / 4
        }
        return tilt
    }

    /// The session mix under this tilt (FE-12's mix, the learning share scaled, within its floor
    /// unless hands-free).
    func apply(to mix: FeedSessionMix) -> FeedSessionMix {
        let learning = handsFreeOnly ? 0 : max(Tuning.feedMixLearningShareFloor, min(Tuning.feedMaxInsertShare / (1 + Tuning.feedMaxInsertShare), mix.learning * learningShare))
        let stretch = comfort ? mix.stretch * max(0, 1 - Tuning.feedFlowComfortTilt) : mix.stretch
        return FeedSessionMix(learning: learning, stretch: min(max(0, stretch), max(0, 1 - learning)))
    }
}

// MARK: - The learner's switch

/// "Fit the feed to the moment" in Feed preferences (pass 3 notes: "everything can be turned
/// off in Settings"). Off: the feed neither reads the moment nor learns context habits; the
/// memory already learned stays until "Reset what it learned". On by default. One switch for
/// every language, on this device only.
nonisolated enum FeedContextPreference {
    static let storageKey = "ff.feedContext.enabled.v1"

    static func isEnabled(defaults: UserDefaults = .standard) -> Bool {
        defaults.object(forKey: storageKey) == nil ? true : defaults.bool(forKey: storageKey)
    }

    static func setEnabled(_ on: Bool, defaults: UserDefaults = .standard) {
        defaults.set(on, forKey: storageKey)
    }
}
