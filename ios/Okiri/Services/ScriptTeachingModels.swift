import Foundation

nonisolated struct ScriptTeachingScope: Hashable, Sendable {
    let accountID: String
    let targetCode: String
    var varietyID: String? = nil
    let activationID: UUID
    let revision: String

    var progressKey: ScriptTeachingProgressKey {
        ScriptTeachingProgressKey(accountID: accountID, targetCode: targetCode, varietyID: varietyID, revision: revision)
    }
}

nonisolated struct ScriptTeachingProgressKey: Hashable, Codable, Sendable {
    let accountID: String
    let targetCode: String
    let varietyID: String?
    let revision: String
}

nonisolated struct ScriptTeachingGroup: Sendable {
    let id: String
    let unitIDs: [String]
}

nonisolated struct ScriptTeachingConcept: Sendable {
    let id: String
    var isA1 = true
    var recognitionOnly = false
}

nonisolated struct ScriptTeachingAudio: Hashable, Sendable {
    let url: URL?
    let word: String
    let highlight: String
    var duration: TimeInterval? = nil
    var wordID: String? = nil
}

nonisolated struct ScriptTeachingTrace: Hashable, Sendable {
    let reference: StrokeAssetReference
    let glyph: String
}

nonisolated struct ScriptTeachingGateWord: Hashable, Sendable {
    let prompt: String
    let answers: [String]
    var wordID: String? = nil
}

nonisolated struct ScriptTeachingItem: Hashable, Identifiable, Sendable {
    enum Kind: String, Hashable, Sendable {
        case letter, confusable, trace, build, reveal, typed, gate

        var isRecognition: Bool {
            self == .letter || self == .confusable || self == .reveal
        }
    }

    let id: String
    let conceptID: String
    var groupID: String? = nil
    var unitID: String? = nil
    let kind: Kind
    let prompt: String
    var choices: [String] = []
    var answers: [String] = []
    var audio: ScriptTeachingAudio? = nil
    var trace: ScriptTeachingTrace? = nil
    var gateWords: [ScriptTeachingGateWord] = []
    var reviewReference: String? = nil
}

nonisolated enum ScriptTeachingMilestoneRule: Sendable {
    case timedReading(conceptID: String, seconds: TimeInterval)
    case scriptConcepts
}

nonisolated struct ScriptTeachingPack: Sendable {
    enum Provenance: Sendable { case reviewed, synthetic }

    let targetCode: String
    let revision: String
    let provenance: Provenance
    let groups: [ScriptTeachingGroup]
    let concepts: [ScriptTeachingConcept]
    let items: [ScriptTeachingItem]
    let milestone: ScriptTeachingMilestoneRule
    var varietyID: String? = nil
}

nonisolated enum ScriptTeachingResponse: Sendable {
    case choice(String), typed(String), tiles([String]), trace([[TracePoint]]), gate([String])
}

nonisolated struct ScriptTeachingAttempt: Sendable {
    let id: UUID
    let item: ScriptTeachingItem
    let scope: ScriptTeachingScope
    let startedAt: Date
    let dayKey: String
}

nonisolated struct ScriptTeachingResult: Equatable, Sendable {
    enum Outcome: String, Codable, Equatable, Sendable {
        case recognized, produced, aided, incorrect, stale
    }

    var outcome: Outcome
    var conceptID: String? = nil
    var traceResult: StrokeTracing.Result? = nil
    var correctCount: Int? = nil

    /// Project only independent success to the normal scoped mastery recorder.
    var masteryEvidence: Set<MasteryEvidenceKind> {
        switch outcome {
        case .recognized: [.recognition]
        case .produced: [.recall, .productive]
        case .aided, .incorrect, .stale: []
        }
    }
}
