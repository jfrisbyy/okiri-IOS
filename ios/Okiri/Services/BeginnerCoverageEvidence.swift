import Foundation

/// Experimental ranking input. The app has no enabled-by-default path to gradedCoverage.
nonisolated enum BeginnerDifficultyPolicy {
    case control, gradedCoverage
}

/// Session-local samples for untracked vocabulary. Never persisted as word evidence.
/// The first pair from a frequency band can lower its coverage estimate. A single
/// sample (or one from each of two different bands) leaves that band uncertain.
nonisolated struct BeginnerCoverageEvidence {
    enum Support: Equatable {
        case insufficient(Int)
        case paired
    }

    private var samples: [LemmaEvidence] = []
    var count: Int { samples.count }

    func support(for band: Int, on day: Int) -> Support {
        let n = samples.count { $0.band == band && $0.day <= day }
        return n == 2 ? .paired : .insufficient(n)
    }

    mutating func observe(_ evidence: LemmaEvidence) {
        guard evidence.isGraded, evidence.lemmaId > 0, (1...8).contains(evidence.band),
              !samples.contains(where: { $0.lemmaId == evidence.lemmaId }),
              samples.count(where: { $0.band == evidence.band }) < 2 else { return }
        samples.append(evidence)
    }

    func adjusted(_ snapshot: VocabularySnapshot) -> VocabularySnapshot {
        guard count >= 2 else { return snapshot }
        var text = snapshot.textBandKnown
        for index in text.indices where support(for: index + 1, on: snapshot.day) == .paired {
            // Earlier pack words are a selected sample. Give recognition half the
            // weight of recall, shrink against eight prior observations and cap the
            // adjustment. Compare word types with the type prior before shifting text.
            var residual = 0.0
            var weight = 0.0
            for sample in samples where sample.band == index + 1 && sample.day <= snapshot.day {
                let w = sample.kinds.contains(.recall) ? 1.0 : 0.5
                residual += w * ((sample.correct ? 1.0 : 0.0) - snapshot.bandKnown[index])
                weight += w
            }
            text[index] = max(0, text[index] + max(-0.08, min(0, residual / (8 + weight))))
        }
        guard text != snapshot.textBandKnown else { return snapshot }
        return VocabularySnapshot(languageCode: snapshot.languageCode, day: snapshot.day, level: snapshot.level,
            bandKnown: snapshot.bandKnown, textBandKnown: text, trackedKnown: snapshot.trackedKnown,
            proven: snapshot.proven, learningLemmaIds: snapshot.learningLemmaIds)
    }
}
