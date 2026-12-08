//
//  NewsPreferences.swift
//  Okiri
//
//  FE-14 (build plan §2.9; pass 3, 7 December 2026 evening, "News from any outlet"):
//  what news a learner wants, per target language. The outlets are their follows
//  (FE-22); this holds the rest:
//   • the mix of International, My country and My interests, stated as an emphasis
//     per bucket (Less · Normal · More) over `Tuning.feedNewsMixDefault`, normalised;
//   • the country (the device region unless the learner picks another);
//   • what the learner's own behaviour taught: an engagement estimate per bucket,
//     which moves each bucket's share by at most `Tuning.feedNewsMixDrift` from the
//     stated mix (§2.9 "Feedback": persistent avoidance lowers a bucket's share).
//  The effective mix goes into every v2 request (`news`), so the server's news quota
//  is split by it. NewsAPI is retired: news comes from the pool only.
//
//  Pure value type, view-free. `NewsPreferenceStore` persists it per language.
//

import Foundation

/// The three news buckets of the request's mix (the server's `NewsBucket`).
nonisolated enum NewsMixBucket: String, Codable, CaseIterable, Hashable, Sendable, Identifiable {
    case intl, country, interests

    var id: String { rawValue }

    /// English UI copy for Settings.
    var label: String {
        switch self {
        case .intl: return "International"
        case .country: return "My country"
        case .interests: return "My interests"
        }
    }
}

/// How much of a bucket the learner wants, relative to the default.
nonisolated enum NewsEmphasis: String, Codable, CaseIterable, Hashable, Sendable, Identifiable {
    case less, normal, more

    var id: String { rawValue }

    var label: String {
        switch self {
        case .less: return "Less"
        case .normal: return "Normal"
        case .more: return "More"
        }
    }

    var weight: Double {
        switch self {
        case .less: return Tuning.feedNewsEmphasisWeights.less
        case .normal: return Tuning.feedNewsEmphasisWeights.normal
        case .more: return Tuning.feedNewsEmphasisWeights.more
        }
    }
}

/// A mix over the three buckets (each 0…1, summing to 1).
nonisolated struct NewsMix: Hashable, Sendable {
    var intl: Double
    var country: Double
    var interests: Double

    subscript(bucket: NewsMixBucket) -> Double {
        switch bucket {
        case .intl: return intl
        case .country: return country
        case .interests: return interests
        }
    }

    static var `default`: NewsMix {
        NewsMix(intl: Tuning.feedNewsMixDefault.intl, country: Tuning.feedNewsMixDefault.country,
                interests: Tuning.feedNewsMixDefault.interests).normalised
    }

    /// The same proportions summing to 1 (the default mix when nothing is positive).
    var normalised: NewsMix {
        let parts = [intl, country, interests].map { $0.isFinite ? max(0, $0) : 0 }
        let total = parts.reduce(0, +)
        guard total > 0 else { return NewsMix(intl: 1.0 / 3, country: 1.0 / 3, interests: 1.0 / 3) }
        return NewsMix(intl: parts[0] / total, country: parts[1] / total, interests: parts[2] / total)
    }
}

/// One language's news preferences.
nonisolated struct NewsPreferences: Codable, Hashable, Sendable {
    /// Emphasis per bucket (raw value → emphasis); a missing bucket is Normal.
    var emphasis: [String: NewsEmphasis] = [:]
    /// ISO 3166-1 alpha-2 country the learner chose; nil = the device region.
    var countryOverride: String? = nil
    /// Learned engagement per bucket (raw value → −1…1, an EWMA of the learner's signals).
    var engagement: [String: Double] = [:]

    func emphasis(for bucket: NewsMixBucket) -> NewsEmphasis { emphasis[bucket.rawValue] ?? .normal }

    mutating func setEmphasis(_ value: NewsEmphasis, for bucket: NewsMixBucket) {
        emphasis[bucket.rawValue] = value == .normal ? nil : value
    }

    /// The mix the learner stated: the default mix weighted by each bucket's emphasis, normalised.
    var statedMix: NewsMix {
        let d = NewsMix.default
        return NewsMix(intl: d.intl * emphasis(for: .intl).weight,
                       country: d.country * emphasis(for: .country).weight,
                       interests: d.interests * emphasis(for: .interests).weight).normalised
    }

    /// The mix sent with every request: the stated mix moved by learned engagement, each bucket
    /// by at most `Tuning.feedNewsMixDrift`, never below 0, summing to 1.
    var effectiveMix: NewsMix {
        let stated = statedMix
        let buckets = NewsMixBucket.allCases
        let e = buckets.map { b -> Double in
            let v = engagement[b.rawValue] ?? 0
            return v.isFinite ? min(1, max(-1, v)) : 0
        }
        let mean = e.reduce(0, +) / Double(e.count)
        let centred = e.map { $0 - mean }
        let scale = max(1, centred.map(abs).max() ?? 0)
        let drift = max(0, Tuning.feedNewsMixDrift)
        let moved = zip(buckets, centred).map { b, c in max(0, stated[b] + drift * c / scale) }
        return NewsMix(intl: moved[0], country: moved[1], interests: moved[2]).normalised
    }

    /// The country the request names: the learner's choice, else the device region; nil when neither
    /// is a two-letter code (the server then gives the country share to international).
    func country(deviceRegion: String?) -> String? {
        for raw in [countryOverride, deviceRegion] {
            if let code = raw?.uppercased(), Self.isCountryCode(code) { return code }
        }
        return nil
    }

    static func isCountryCode(_ code: String) -> Bool {
        code.count == 2 && code.unicodeScalars.allSatisfy { ("A"..."Z").contains($0) }
    }

    /// What one signal on a story of `bucket` says about that bucket: +1 engaged, −1 turned away,
    /// nil neutral (no update).
    static func engagementValue(_ signal: FeedSignal) -> Double? {
        switch signal {
        case .read(let fraction): return fraction >= Tuning.feedNewsMixReadFraction ? 1 : nil
        case .skippedFast, .notInterested: return -1
        case .liked, .saved, .shared, .openedFull: return 1
        default: return nil
        }
    }

    /// Learn from one signal on a news card of `bucket`. Returns whether anything changed.
    @discardableResult
    mutating func record(_ signal: FeedSignal, bucket: NewsMixBucket) -> Bool {
        guard let value = Self.engagementValue(signal) else { return false }
        let rate = min(1, max(0, Tuning.feedNewsMixLearnRate))
        let old = engagement[bucket.rawValue] ?? 0
        engagement[bucket.rawValue] = old + rate * (value - old)
        return true
    }

    /// The v2 request's news block for these preferences (outlets are the learner's follows).
    func wire(deviceRegion: String?, outlets: [String]) -> FeedV2NewsPrefs {
        let mix = effectiveMix
        return FeedV2NewsPrefs(intl: mix.intl, country: mix.country, interests: mix.interests,
                               countryCode: country(deviceRegion: deviceRegion), outlets: outlets)
    }

    /// Nothing chosen and nothing learned.
    var isDefault: Bool { emphasis.isEmpty && countryOverride == nil && engagement.isEmpty }
}

nonisolated extension NewsMixBucket {
    /// The bucket of a news card (its summary's `bucket`), nil for anything else.
    init?(item: FeedItem) {
        guard item.kind == .news, let raw = item.newsCredit?.bucket, let bucket = NewsMixBucket(rawValue: raw) else { return nil }
        self = bucket
    }
}
