//
//  SpeakAnalysisParser.swift
//  Okiri
//
//  SE-5: re-validates the post-session analysis (docs/speaking-engine-design.md
//  §2.2) before anything reads it. The server enforces a JSON schema; the phone
//  trusts nothing:
//   • unknown concept ids are dropped (an issue keeps its correction, without a concept);
//   • spans out of range are dropped;
//   • every `said` must echo the transcript's words at its span (folded as the
//     shadowing scorer folds them), or the finding is a hallucinated span and goes;
//   • a `grammar` switch needs a known concept (it is a concept signal), or it goes;
//   • `uses` answer only match ids the phone sent;
//   • each list is capped.
//  Pure.
//

import Foundation

nonisolated enum SpeakAnalysisParser {
    /// The analysis in a server body, validated against the session; nil when the body
    /// is not the contract, or answers another session.
    static func parse(_ data: Data, session: SpeakSession, knownConceptIds: Set<String>,
                      sentMatchIds: Set<String>) -> SpeakAnalysis? {
        guard let raw = try? JSONDecoder().decode(SpeakAnalysis.self, from: data),
              raw.sessionId == session.id, raw.v == SpeakSession.contractVersion else { return nil }
        return validated(raw, session: session, knownConceptIds: knownConceptIds, sentMatchIds: sentMatchIds)
    }

    static func validated(_ raw: SpeakAnalysis, session: SpeakSession, knownConceptIds: Set<String>,
                          sentMatchIds: Set<String>) -> SpeakAnalysis {
        func final(_ range: SpeakWordRange) -> Bool {
            range.first >= 0 && range.last < session.words.count && SpeechEvidenceGuard.isFinal(range, in: session)
        }

        func echoes(_ said: String, _ range: SpeakWordRange) -> Bool {
            guard final(range) else { return false }
            let heard = ShadowingScorer.parts(of: session.text(in: range))
            return !heard.isEmpty && heard == ShadowingScorer.parts(of: said)
        }
        func concept(_ id: String?) -> String? {
            guard let id = id?.trimmingCharacters(in: .whitespacesAndNewlines), knownConceptIds.contains(id) else { return nil }
            return id
        }

        let issues = raw.issues.compactMap { issue -> SpeakIssue? in
            guard echoes(issue.said, issue.range),
                  (0...1).contains(issue.confidence),
                  !issue.better.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return nil }
            return SpeakIssue(type: issue.type, range: issue.range, said: issue.said, better: issue.better,
                              meaning: issue.meaning, explanation: issue.explanation, conceptId: concept(issue.conceptId),
                              audible: issue.audible, severity: issue.severity, confidence: issue.confidence)
        }
        let switches = raw.switches.compactMap { item -> SpeakSwitch? in
            guard echoes(item.said, item.range) else { return nil }
            let conceptId = concept(item.conceptId)
            if item.kind == .grammar && conceptId == nil { return nil }
            return SpeakSwitch(range: item.range, said: item.said, target: item.target, kind: item.kind,
                               conceptId: conceptId, asked: item.asked, lex: item.lex)
        }
        // Retain contradictory grades so the evidence planner can reject the match.
        var seenUses: Set<SpeakUse> = []
        let uses = raw.uses.filter { sentMatchIds.contains($0.m) && seenUses.insert($0).inserted }
        let wentWell = raw.wentWell.compactMap { item -> SpeakWentWell? in
            guard final(item.range) else { return nil }
            return SpeakWentWell(range: item.range, conceptId: concept(item.conceptId))
        }
        let notes = raw.pronunciationNotes.filter { final($0.range) }

        var out = SpeakAnalysis(sessionId: raw.sessionId)
        out.issues = Array(issues.prefix(max(0, Tuning.speakAnalysisMaxIssues)))
        out.switches = Array(switches.prefix(max(0, Tuning.speakAnalysisMaxSwitches)))
        out.uses = uses
        out.wentWell = Array(wentWell.prefix(max(0, Tuning.speakAnalysisMaxWentWell)))
        out.topics = raw.topics
        out.style = raw.style
        out.pronunciationNotes = notes
        return out
    }
}
