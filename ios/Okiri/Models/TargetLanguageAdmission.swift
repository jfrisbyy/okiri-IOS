import Foundation

/// Versioned input from a reviewed pack inventory. The release owner decides which profiles ship.
nonisolated struct TargetLanguageProfile: Codable, Hashable, Sendable {
    enum Provenance: String, Codable, Hashable, Sendable {
        case reviewed, synthetic
    }

    let code: String
    let displayName: String
    let configVersion: String
    let packVersion: String?
    let provenance: Provenance
    let textLanguageTag: String
    let rightToLeft: Bool
    let analyzerID: String?
    let capabilities: Set<LanguageCapability>
    /// Keys are TargetSurface raw values. A missing observation is unverified.
    let surfaces: [String: SurfaceEvidence]

    var analyzer: String? {
        guard let identifier = analyzerID?.trimmingCharacters(in: .whitespacesAndNewlines),
              !identifier.isEmpty else { return nil }
        return identifier
    }

    func observation(for surface: TargetSurface) -> SurfaceEvidence? {
        guard let observation = surfaces[surface.rawValue],
              !observation.reason.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
        return observation
    }

    static func normalizedCode(_ raw: String) -> String? {
        let code = raw.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard (2...3).contains(code.utf8.count), code.utf8.allSatisfy({ (97...122).contains($0) }) else { return nil }
        return code
    }
}

nonisolated extension TargetLanguageConfig {
    /// Generic route. Feed and speech source defaults are intentionally empty until supplied.
    init?(profile: TargetLanguageProfile) {
        guard let code = TargetLanguageProfile.normalizedCode(profile.code),
              !profile.displayName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !profile.configVersion.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !profile.textLanguageTag.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
        self.init(
            code: code, displayName: profile.displayName, allowedVarieties: [],
            regionCode: "", relevanceLanguage: code, regionName: "",
            chartCategoryIds: [], shortsQueries: [], newsCategories: [], newsQueries: [:],
            newsApiLanguage: nil, asrLocale: nil, ttsLocale: nil,
            tokenizerId: profile.analyzer ?? "neutral-whitespace-v1",
            bandEdges: [], vocabularyTargets: [:], supportByLevel: Self.sharedSupportDefaults,
            coverageWindows: nil, capabilities: profile.capabilities, profile: profile
        )
    }
}

nonisolated enum TargetSurface: String, Codable, CaseIterable, Hashable, Sendable {
    case placement, content, feed, sourceSelection, segmentation, readings, imeTiles, grading
    case tracing, layout, review, speak

    static let activationRequirements: [Self] = [
        .placement, .content, .sourceSelection, .imeTiles, .grading, .layout, .review,
    ]

    var disableControl: RemoteSwitch? {
        switch self {
        case .speak: return .speech
        default: return nil
        }
    }
}

nonisolated struct SurfaceEvidence: Codable, Hashable, Sendable {
    enum Status: String, Codable, Hashable, Sendable {
        case ready, limited, blocked, unverified
    }

    let status: Status
    let reason: String
}

nonisolated struct TargetSurfaceAdmission: Hashable, Sendable {
    let target: String
    let surface: TargetSurface
    let configVersion: String?
    let packVersion: String?
    let measured: SurfaceEvidence
    /// The observation is bound to this target and an eligible pack version.
    let qualifiesAsEvidence: Bool
    let disableControl: RemoteSwitch?
    let disabledBySwitch: Bool

    /// These inputs are supplied by release and class policy owners.
    func access(releaseSelected: Bool, authorityGranted: Bool) -> Access {
        Access(measuredReady: measured.status == .ready, qualifiesAsEvidence: qualifiesAsEvidence,
               disabledBySwitch: disabledBySwitch, releaseSelected: releaseSelected, authorityGranted: authorityGranted)
    }

    struct Access: Hashable, Sendable {
        let measuredReady: Bool
        let qualifiesAsEvidence: Bool
        let disabledBySwitch: Bool
        let releaseSelected: Bool
        let authorityGranted: Bool
        var allowed: Bool { measuredReady && qualifiesAsEvidence && !disabledBySwitch && releaseSelected && authorityGranted }
    }
}

nonisolated struct TargetAdmission: Hashable, Sendable {
    enum State: String, Hashable, Sendable { case unconfigured, blocked, available }

    let state: State
    let reasons: [String]
    let surfaces: [TargetSurfaceAdmission]
    var configured: Bool { state != .unconfigured }
    var available: Bool { state == .available }

    static func check(code: String, config: TargetLanguageConfig?,
                      effectiveConfig: RemoteConfig = RemoteConfigState.current,
                      allowsSynthetic: Bool = false) -> Self {
        let code = TargetLanguageProfile.normalizedCode(code) ?? code
        let matching = config?.code == code ? config : nil
        let profile = matching?.profile
        let bundled = matching == .french
        let blockers = profileBlockers(code: code, config: config, bundled: bundled, allowsSynthetic: allowsSynthetic)
        let surfaces = TargetSurface.allCases.map { surface in
            let observation = profile?.observation(for: surface)
            let measured = evidence(for: surface, config: matching, bundled: bundled, observation: observation)
            let control = surface.disableControl
            return TargetSurfaceAdmission(
                target: code, surface: surface,
                configVersion: profile?.configVersion ?? (bundled ? "bundled-fr" : nil),
                packVersion: profile?.packVersion ?? (bundled ? "bundled-foundation-fr" : nil),
                measured: measured,
                qualifiesAsEvidence: blockers.isEmpty && (bundled || observation != nil),
                disableControl: control,
                disabledBySwitch: control.map { !effectiveConfig.isOn($0) } ?? false
            )
        }

        guard config != nil else { return Self(state: .unconfigured, reasons: blockers, surfaces: surfaces) }
        if bundled { return Self(state: .available, reasons: [], surfaces: surfaces) }

        let required = surfaces.filter {
            TargetSurface.activationRequirements.contains($0.surface) && $0.measured.status != .ready
        }
        let reasons = blockers + required.map { $0.measured.reason }
        return Self(state: reasons.isEmpty ? .available : .blocked, reasons: reasons, surfaces: surfaces)
    }

    private static func profileBlockers(code: String, config: TargetLanguageConfig?, bundled: Bool,
                                        allowsSynthetic: Bool) -> [String] {
        guard let config else { return ["Target configuration is missing"] }
        guard config.code == code else { return ["Target configuration does not match this language"] }
        if bundled { return [] }
        guard let profile = config.profile else { return ["Versioned target profile is missing"] }
        guard TargetLanguageProfile.normalizedCode(profile.code) == code,
              !profile.configVersion.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return ["Target profile does not match this language or version"]
        }

        var reasons = [String]()
        if profile.provenance == .synthetic && !allowsSynthetic {
            reasons.append("Synthetic profile requires reviewed replacement")
        }
        if profile.packVersion?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty != false {
            reasons.append("Reviewed content pack is missing")
        }
        return reasons
    }

    private static func evidence(for surface: TargetSurface, config: TargetLanguageConfig?, bundled: Bool,
                                 observation: SurfaceEvidence?) -> SurfaceEvidence {
        guard let config else { return SurfaceEvidence(status: .unverified, reason: "Target configuration is missing") }
        if bundled { return bundledEvidence(for: surface, config: config) }

        switch surface {
        case .segmentation where config.profile?.analyzer == nil:
            return SurfaceEvidence(status: .limited, reason: "Script analyser is missing. Plain source selection remains available")
        case .feed where !config.readiness.isFeedReady:
            let missing = LanguageReadiness.feedReadyRequirements.filter { !config.has($0) }.map(\.rawValue)
            return SurfaceEvidence(status: .blocked, reason: "Feed data missing: \(missing.joined(separator: ", "))")
        default:
            return observation ?? SurfaceEvidence(status: .unverified, reason: "\(surface.rawValue) evidence is missing")
        }
    }

    private static func bundledEvidence(for surface: TargetSurface, config: TargetLanguageConfig) -> SurfaceEvidence {
        switch surface {
        case .placement, .content, .review:
            return SurfaceEvidence(status: .ready, reason: "Bundled French curriculum and probes")
        case .sourceSelection, .segmentation, .imeTiles, .grading, .layout:
            return SurfaceEvidence(status: .ready, reason: "Existing French script path")
        case .feed:
            let missing = LanguageReadiness.feedReadyRequirements.filter { !config.has($0) }.map(\.rawValue)
            return SurfaceEvidence(status: .limited, reason: "Existing French feed falls back without \(missing.joined(separator: ", "))")
        case .readings, .tracing:
            return SurfaceEvidence(status: .limited, reason: "No reviewed script aid or tracing pack")
        case .speak:
            return SurfaceEvidence(status: .unverified, reason: "French route is configured. Live provider quality requires measurement")
        }
    }
}
