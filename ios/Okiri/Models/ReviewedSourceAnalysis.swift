import Foundation

/// The current pack projection supplies this independently of an annotation or
/// cached lesson. Losing the projection revokes that presentation.
nonisolated struct ReviewedSourceAuthority: Sendable {
    let reference: ReviewedSourceAnalysis.Reference
    let analyzerId: String
}

nonisolated struct ReviewedAnswerCommit: Sendable {
    let revision: UUID
    let text: String

    func matches(revision: UUID, text: String, hasMarkedText: Bool) -> Bool {
        !hasMarkedText && self.revision == revision && self.text.utf8.elementsEqual(text.utf8)
    }
}

/// Exact display text and reviewed offsets from a versioned pack projection.
nonisolated struct ReviewedSourceAnalysis: Codable, Sendable {
    nonisolated struct Reference: Codable, Hashable, Sendable {
        let targetLanguage: String
        let sourceLanguage: String
        let itemId: String
        let cueId: String
        let textRevision: String
        let variety: String
        let packVersion: String
        let sourceEdition: String

        var cueReference: SourceTextReference {
            .init(targetLanguage: targetLanguage, itemId: itemId, cueId: cueId,
                  textRevision: textRevision, sourceLanguage: sourceLanguage)
        }

        private var qualifiers: [String] { [variety, packVersion, sourceEdition] }

        static func == (lhs: Self, rhs: Self) -> Bool {
            lhs.cueReference == rhs.cueReference &&
                zip(lhs.qualifiers, rhs.qualifiers).allSatisfy { $0.utf8.elementsEqual($1.utf8) }
        }

        func hash(into hasher: inout Hasher) {
            hasher.combine(cueReference)
            for qualifier in qualifiers {
                hasher.combine(Array(qualifier.utf8))
            }
        }

        func matches(_ other: Self) -> Bool {
            cueReference.isComplete && qualifiers.allSatisfy { !$0.isEmpty } && self == other
        }
    }

    nonisolated struct Morpheme: Codable, Sendable {
        let start: Int
        let end: Int
        let surface: String
        var lemma: String?
    }

    nonisolated struct Word: Codable, Sendable {
        let start: Int
        let end: Int
        let surface: String
        var lemma: String?
        var morphemes: [Morpheme]?
        var reading: String?
        var senseId: String?
        var exampleProbeIds: [String]?

        func span(for reference: SourceTextReference) -> SourceTextSpan {
            .init(reference: reference, start: start, end: end)
        }
    }

    nonisolated struct Answers: Codable, Sendable {
        let canonical: String
        let accepted: [String]
    }

    var schemaVersion: Int = 1
    var provenance: String = "reviewed"
    let reference: Reference
    let analyzerId: String
    let offsetUnit: String
    let sourceText: String
    let words: [Word]
    var reading: String?
    var answers: Answers?

    var authority: ReviewedSourceAuthority {
        .init(reference: reference, analyzerId: analyzerId)
    }

    private struct Response: Decodable {
        let v: Int
        let status: String
        let analysis: ReviewedSourceAnalysis?
    }

    /// Re-read the exact active projection. The request carries source identity,
    /// never a learner's answer or a client assertion of rights.
    static func load(_ reference: Reference, session: URLSession = .shared) async -> Self? {
        guard let encoded = try? JSONEncoder().encode(reference),
              let fields = (try? JSONSerialization.jsonObject(with: encoded)) as? [String: Any],
              let request = await ProxyClient.post("lessons", json: [
                  "v": 1, "op": "reviewedScript", "reference": fields,
              ], timeout: Tuning.reviewedScriptRequestTimeout),
              let (data, response) = try? await session.data(for: request),
              (response as? HTTPURLResponse)?.statusCode == 200,
              !Task.isCancelled,
              let reply = try? JSONDecoder().decode(Response.self, from: data),
              reply.v == 1, reply.status == "available", let analysis = reply.analysis,
              analysis.reference.matches(reference),
              analysis.matches(.init(reference: reference.cueReference, text: analysis.sourceText),
                               active: analysis.authority) else { return nil }
        return analysis
    }

    func matches(_ cue: SourceTextCue, active: ReviewedSourceAuthority) -> Bool {
        guard schemaVersion == 1, provenance == "reviewed", offsetUnit == "utf16", !analyzerId.isEmpty,
              analyzerId.utf8.elementsEqual(active.analyzerId.utf8),
              reference.matches(active.reference), reference.cueReference == cue.reference,
              sourceText.utf8.elementsEqual(cue.text.utf8), !words.isEmpty else { return false }
        var end = 0
        for word in words {
            guard word.start >= end, let text = word.span(for: cue.reference).text(in: cue),
                  text.utf8.elementsEqual(word.surface.utf8) else { return false }
            var partEnd = word.start
            for part in word.morphemes ?? [] {
                let span = SourceTextSpan(reference: cue.reference, start: part.start, end: part.end)
                guard part.start >= partEnd, part.end <= word.end,
                      let surface = span.text(in: cue), surface.utf8.elementsEqual(part.surface.utf8) else { return false }
                partEnd = part.end
            }
            end = word.end
        }
        return true
    }

    func currentReading(in cue: SourceTextCue, active: ReviewedSourceAuthority) -> String? {
        guard matches(cue, active: active) else { return nil }
        return reading
    }

    func word(atUTF16 index: Int, in cue: SourceTextCue, active: ReviewedSourceAuthority) -> Word? {
        guard matches(cue, active: active) else { return nil }
        return words.first { $0.start <= index && index < $0.end }
    }

    func grade(_ typed: String, expected: String, target: TargetLanguageConfig,
               cue: SourceTextCue, active: ReviewedSourceAuthority) -> AnswerVerdict? {
        guard matches(cue, active: active), let answers,
              target.code.utf8.elementsEqual(reference.targetLanguage.utf8),
              reference.targetLanguage.utf8.elementsEqual(reference.sourceLanguage.utf8),
              target.profile?.packVersion?.utf8.elementsEqual(reference.packVersion.utf8) == true,
              !answers.canonical.isEmpty, answers.canonical == expected else { return nil }
        let rules = GraderLanguageRules.rules(for: target)
        guard rules.scriptComparison != .legacy, rules.containsTargetScript(answers.canonical) else { return nil }
        let comparison = rules.scriptKey(typed)
        guard rules.containsTargetScript(typed), !comparison.isEmpty else { return .incorrect }
        return ([answers.canonical] + answers.accepted).contains {
            rules.containsTargetScript($0) && rules.scriptKey($0) == comparison
        } ? .correct : .incorrect
    }
}
