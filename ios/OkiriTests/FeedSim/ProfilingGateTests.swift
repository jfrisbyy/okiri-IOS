//
//  ProfilingGateTests.swift
//  OkiriTests
//
//  FE-23's FE-1 gates. The fast suite runs 3 sim days, so "profileCompleteness ≥ 0.75
//  by day 7" cannot be read there; this suite runs the answering archetypes (every one
//  but "never answers asks") for a week through the REAL engine, French and "xx", with
//  the viewer answering the engine's ask cards truthfully at its response rate, and
//  asserts G11b. G11a (no ask in the first quiet cards, ≤ 1 per session) is asserted
//  here too, and in the fast suite.
//
//  The viewer's answers are tokens and synthetic goals; no target-language text.
//

import Foundation
import Testing
@testable import Okiri

/// How the synthetic viewer answers an ask card, and what the runs measure.
@MainActor
enum SimAsks {
    /// Answers `item` (an ask card) as the viewer would; true when it answered.
    static func answer(_ item: FeedItem, model: FeedModel, viewer: SyntheticViewer, now: Date) -> Bool {
        guard let ask = model.profilingAsk(for: item), viewer.answersAsk() else { return false }
        let answer: ProfilingAnswer
        var goals: Set<LearnerGoal> = []
        switch ask.id {
        case .moreLikeThis: answer = .yes
        case .newsWanted: answer = .mix
        case .goals:
            answer = .goals
            goals = [LearnerGoal.allCases[viewer.spec.number % LearnerGoal.allCases.count]]
        case .levelBand:
            switch viewer.spec.level {
            case nil, .A1?: answer = .noneYet
            case .A2?: answer = .some
            default: answer = .aLot
            }
        case .followTopic: answer = .follow
        case .newsCountry: answer = .notReally
        }
        return model.answerProfilingAsk(item, answer: answer, goals: goals, now: now)
    }

    /// Ask cards shown over the sessions, and those shown before `profilingQuietCards` content
    /// cards had left the screen in their session.
    static func counts(_ sessions: [SimSessionRecord]) -> (shown: Int, early: Int) {
        var shown = 0, early = 0
        for session in sessions {
            var content = 0
            for card in session.cards {
                if card.kind.isContent { content += 1 }
                if card.feedId.hasPrefix(ProfilingCards.idPrefix) {
                    shown += 1
                    if content < Tuning.profilingQuietCards { early += 1 }
                }
            }
        }
        return (shown, early)
    }

    /// G11b over `runs`: among the answering archetypes' runs that reached day 7, the share at
    /// or above the completeness bar. Report-only when no run reached day 7 (the fast suite).
    static func g11b(_ runs: [SimMetrics]) -> SimGate {
        let answering = runs.filter { $0.archetype.spec.askResponseRate > 0 }
        let day7 = answering.compactMap(\.profileCompletenessDay7)
        let tailored = day7.filter { $0 >= FeedSimGates.profileCompletenessDay7 - 1e-9 }.count
        let share = day7.isEmpty ? 0 : Double(tailored) / Double(day7.count)
        let text = "profileCompleteness ≥ \(FeedSimGates.profileCompletenessDay7) by day 7 for ≥ \(Int(FeedSimGates.profileCompleteLearnerShare * 100))% of answering archetypes"
        guard !day7.isEmpty else {
            return SimGate(id: "G11b", text: text, expectedToFailUntil: nil, passed: true,
                           detail: "these runs end before day 7", reportOnly: "asserted by ProfilingGateTests (7 sim days)")
        }
        let rows = answering.compactMap { m in m.profileCompletenessDay7.map { "\(m.archetype.spec.number)\(m.languageCode):\(SimReport.num($0))" } }
        return SimGate(id: "G11b", text: text, expectedToFailUntil: nil,
                       passed: share >= FeedSimGates.profileCompleteLearnerShare,
                       detail: "\(tailored) of \(day7.count) runs tailored (\(SimReport.pct(share).trimmingCharacters(in: .whitespaces))); \(rows.joined(separator: " "))")
    }
}

@MainActor
struct ProfilingGateTests {
    static let days = 7
    /// Shorter sittings than the fast suite (the gate is about days and asks, not card counts).
    static let cards = 24

    @Test func g11bTheFeedIsTailoredByDaySeven() async throws {
        var runs: [SimMetrics] = []
        for language in TargetLanguageConfig.testRuns {
            for archetype in SimArchetype.allCases {
                runs.append(await SimWorld.run(archetype, config: SimRunConfig(language: language, mode: FeedSimulationTests.gateMode,
                                                                               days: Self.days, cardsPerSession: Self.cards, seed: 1,
                                                                               selectsTarget: true)))
            }
        }
        let gate = SimAsks.g11b(runs)
        print("FE-23 G11b: \(gate.status) — \(gate.detail)")
        print("FE-23 asks: shown \(runs.map(\.asksShown).reduce(0, +)), in the first \(Tuning.profilingQuietCards) cards \(runs.map(\.asksInFirst6Cards).reduce(0, +)); per run \(runs.map { "\($0.archetype.spec.number)\($0.languageCode):\($0.asksShown)" }.joined(separator: " "))")
        #expect(gate.isAsserted && gate.passed, "\(gate.text): \(gate.detail)")
        // G11a over the week: never in the first quiet cards, at most one per session.
        #expect(runs.allSatisfy { $0.asksInFirst6Cards == 0 })
        #expect(runs.allSatisfy { $0.asksShown <= FeedSimGates.maxAsksPerSession * $0.sessions })
        // The learner who never answers is asked, but never becomes "tailored" by answers it did not give.
        let silent = runs.filter { $0.archetype.spec.askResponseRate == 0 }
        #expect(!silent.isEmpty && silent.allSatisfy { $0.asksShown > 0 })
    }
}
