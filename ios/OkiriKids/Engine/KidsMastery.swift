//
//  KidsMastery.swift
//  OkiriKids
//
//  Per-word evidence → a state the engine and the parent summary use (docs/okiri-kids-spec.md §5.5):
//
//    new         no evidence yet
//    seen        met it (a song, a home hunt, a wrong answer) but no correct proof answer yet
//    practising  at least one correct answer in a proof game, not proven yet
//    proven      a correct RECOGNITION and a correct RECALL, from proof games, whose correct proof
//                answers span ≥ 2 distinct days (the main app's D6 rule for vocabulary)
//
//  Practice-only games (sing-along, home hunt, story) never count as proof (`isProven` reads
//  `KidsActivityKind.isProof`). A proven word stays proven: the store latches it, so trimming old
//  evidence can never take it away and the parent never sees a word "lost".
//
//  Due order for the composer: practising words not seen today, then seen words not seen today,
//  then new words (capped per adventure by band). Within a group, the word seen longest ago first,
//  then pack order. No taste ranking.
//

import Foundation

nonisolated enum KidsWordState: String, Codable, Hashable, Sendable, CaseIterable {
    case new
    case seen
    case practising
    case proven
}

nonisolated enum KidsMastery {
    /// The state of one word from its evidence (rows for other words are ignored).
    /// `latchedProven` holds words proven earlier whose old evidence may have been trimmed.
    static func state(for wordId: String, evidence: [KidsEvidence], latchedProven: Set<String> = []) -> KidsWordState {
        if latchedProven.contains(wordId) { return .proven }
        let rows = evidence.filter { $0.wordId == wordId }
        if rows.isEmpty { return .new }
        if isProven(rows) { return .proven }
        if rows.contains(where: { $0.correct && $0.activity.isProof }) { return .practising }
        return .seen
    }

    /// States for every word that has evidence (or is latched). Words not in the map are `.new`.
    static func states(evidence: [KidsEvidence], latchedProven: Set<String> = []) -> [String: KidsWordState] {
        var out: [String: KidsWordState] = [:]
        for id in Set(evidence.map(\.wordId)).union(latchedProven) {
            out[id] = state(for: id, evidence: evidence, latchedProven: latchedProven)
        }
        return out
    }

    /// The proof rule, for one word's evidence.
    static func isProven(_ rows: [KidsEvidence]) -> Bool {
        let proof = rows.filter { $0.correct && $0.activity.isProof }
        let hasRecognition = proof.contains { $0.kind == .recognition }
        let hasRecall = proof.contains { $0.kind == .recall }
        let days = Set(proof.map(\.day))
        return hasRecognition && hasRecall && days.count >= KidsTuning.masteryProofMinDays
    }

    /// The most recent day this word has any evidence, or nil.
    static func lastSeenDay(_ wordId: String, evidence: [KidsEvidence]) -> String? {
        evidence.filter { $0.wordId == wordId }.map(\.day).max()
    }

    /// Words due today, in the order the composer should use them:
    /// practising (not seen today) → seen (not seen today) → new (at most `newCap`).
    /// Proven words and words already met today are left out; the composer fills from them only
    /// when this list is too short.
    static func dueWords(_ words: [KidsWord], evidence: [KidsEvidence], today: String,
                         newCap: Int, latchedProven: Set<String> = []) -> [KidsWord] {
        var practising: [(KidsWord, String, Int)] = []
        var seen: [(KidsWord, String, Int)] = []
        var fresh: [KidsWord] = []
        for (index, w) in words.enumerated() {
            let st = state(for: w.id, evidence: evidence, latchedProven: latchedProven)
            let last = lastSeenDay(w.id, evidence: evidence) ?? ""
            switch st {
            case .new: fresh.append(w)
            case .proven: continue
            case .practising, .seen:
                if last == today { continue }
                if st == .practising { practising.append((w, last, index)) } else { seen.append((w, last, index)) }
            }
        }
        func ordered(_ group: [(KidsWord, String, Int)]) -> [KidsWord] {
            group.sorted { ($0.1, $0.2) < ($1.1, $1.2) }.map(\.0)
        }
        return ordered(practising) + ordered(seen) + Array(fresh.prefix(max(0, newCap)))
    }
}
