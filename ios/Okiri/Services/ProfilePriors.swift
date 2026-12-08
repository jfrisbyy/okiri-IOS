//
//  ProfilePriors.swift
//  Okiri
//
//  FE-17 (build plan §2.11, §2.4 item 3, §2.7): the profile as the engine reads it.
//  Pure and view-free.
//   • P(t), the profile layer of taste (`TasteReadContext.profileTopics`, also sent as
//     the request's `profileTopics`): goals at `profileGoalWeight` on the nodes each goal
//     names (by tree slug), declared interests at `profileDeclaredInterestWeight`, and
//     every active Kiri fact at its weight × its fade. Per node the strongest wins, never
//     above 1 (taste's own clamp then holds: `TasteScore.combined` ∈ −1…1).
//   • goalMatch, the planner's `goalTopics` (§2.7): each goal or fact node AND its
//     descendants, so a scenario pack tagged with a level-2 node under "travel" matches a
//     travel goal. Goals match fully (1); a fact matches by its fade.
//   • Scenario themes and pack ids (`scenarioPackIds`) the goals and facts point at, for
//     the scenario packs a learner is offered.
//  An expired fact contributes nothing. Nothing here reads a conversation: Kiri's memory
//  reaches the engine only as ids, weights and dates.
//

import Foundation

/// The profile's priors for one compose or request.
nonisolated struct ProfilePriorSet: Hashable, Sendable {
    /// Node → prior (0…1), strongest first, at most `profilePriorRequestTopics`.
    var topics: [FeedTopicWeight] = []
    /// Topic id (as the planner keys it, a decimal string) → goal match 0…1.
    var goalTopics: [String: Double] = [:]
    /// Scenario theme or pack id → match 0…1.
    var scenarioMatch: [String: Double] = [:]

    static let empty = ProfilePriorSet()

    var isEmpty: Bool { topics.isEmpty && goalTopics.isEmpty && scenarioMatch.isEmpty }

    /// How well a scenario pack (or a scene) fits the learner's goals and Kiri facts (0…1):
    /// its topic nodes, its pack id and its scenario theme.
    func goalMatch(topicIds: [String], packId: String? = nil, scenario: String? = nil) -> Double {
        var best = topicIds.compactMap { goalTopics[$0] }.max() ?? 0
        if let packId, let m = scenarioMatch[packId] { best = max(best, m) }
        if let scenario, let m = scenarioMatch[scenario.lowercased()] { best = max(best, m) }
        return min(1, max(0, best))
    }
}

nonisolated enum ProfilePriors {
    /// The priors of `profile` at `now`, read against `tree` (an empty tree gives none:
    /// node ids mean nothing without it).
    static func make(_ profile: LearnerProfile, tree: FeedTopicTree, now: Date) -> ProfilePriorSet {
        var prior: [Int: Double] = [:]
        var goal: [Int: Double] = [:]
        var scenario: [String: Double] = [:]
        func raise(_ map: inout [Int: Double], _ id: Int, _ w: Double) {
            guard w > 0, w.isFinite, tree.contains(id), tree.isTaste(id) else { return }
            map[id] = min(1, max(map[id] ?? 0, w))
        }
        let goalWeight = min(1, max(0, Tuning.profileGoalWeight))
        for g in profile.goals {
            for slug in g.topicSlugs {
                guard let id = tree.id(forSlug: slug) else { continue }
                raise(&prior, id, goalWeight)
                raise(&goal, id, 1)
            }
            for theme in g.scenarioThemes { scenario[theme] = 1 }
        }
        let interestWeight = min(1, max(0, Tuning.profileDeclaredInterestWeight))
        for id in profile.declaredInterests { raise(&prior, id, interestWeight) }
        for fact in profile.facts {
            let w = fact.effectiveWeight(at: now)
            let fade = fact.fade(at: now)
            guard w > 0 else { continue }
            for id in fact.topicIds {
                raise(&prior, id, w)
                raise(&goal, id, fade)
            }
            for key in fact.scenarioPackIds where !key.isEmpty {
                scenario[key.lowercased()] = max(scenario[key.lowercased()] ?? 0, fade)
            }
        }
        // goalMatch reaches the descendants of every goal node (a pack's level-2 node under a goal's domain).
        var goalTopics: [String: Double] = [:]
        for (id, m) in goal {
            for node in [id] + descendants(of: id, in: tree) {
                goalTopics[String(node)] = max(goalTopics[String(node)] ?? 0, m)
            }
        }
        let topics = prior
            .sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }
            .prefix(max(0, Tuning.profilePriorRequestTopics))
            .map { FeedTopicWeight(id: $0.key, w: $0.value) }
        return ProfilePriorSet(topics: Array(topics), goalTopics: goalTopics, scenarioMatch: scenario)
    }

    static func descendants(of id: Int, in tree: FeedTopicTree) -> [Int] {
        var out: [Int] = []
        var queue = tree.children(of: id)
        while let next = queue.first {
            queue.removeFirst()
            out.append(next)
            queue.append(contentsOf: tree.children(of: next))
        }
        return out
    }
}
