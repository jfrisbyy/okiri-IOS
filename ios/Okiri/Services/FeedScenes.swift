//
//  FeedScenes.swift
//  Okiri
//
//  Talk and Text cards in For you (docs/redesign-pass3-notes.md, "Talk and
//  Text cards in For you"). Both are optional cards: scroll past, or tap in.
//   • A TALK scene is a short situation with a character's opening line, then
//     "Answer out loud": a short voice exchange on that scene.
//   • A TEXT scene is an incoming message thread: the learner replies by typing
//     or with a suggested reply, and the thread continues.
//  Both run over the existing conversation service (`ConverseService`) on an
//  existing authored scenario (`ConverseScenario.all`, the Talk library): the
//  situation, the opening line and the first suggested reply are the
//  scenario's own; every later line comes from the conversation service. No
//  French is authored here.
//
//  A scene is a PROVING card (D6/D7): it targets one of the concepts the feed
//  works to prove (`FeedProving.targets`), those missing a productive use
//  first, and every reply the learner PRODUCES (spoken or typed) is judged by
//  `SceneJudge` — the pattern match on the concept's authored forms plus the
//  `SceneUseChecker` LLM check — and booked through the existing evidence API
//  (`AppStore.judgeSceneReply`): a correct use is a productive use, a misuse
//  the check rejects is a miss, a reply that never tried the form only counts
//  the day. A suggested reply the learner TAPS was not produced by them, so it
//  is never judged; it only counts the day. Either way a scene is learning
//  activity for the streak.
//
//  Scrolling away ends the scene (`FeedSceneController.end`): a tutor reply that
//  arrives afterwards is dropped, while a reply the learner already gave keeps
//  its judgement. Scenes stay a minority of the feed: the ranker inserts them
//  under the same cadence and share cap as every learning card
//  (`Tuning.feedSceneEvery`, `Tuning.feedMaxInsertShare`).
//
//  The views (`FeedSceneCards.swift`) only draw `FeedSceneState` and call the
//  controller; recording and playing audio are theirs.
//

import Foundation
import Observation

// MARK: - The scene a card carries

/// Talk (spoken) or Text (typed thread).
nonisolated enum FeedSceneMode: String, Codable, Hashable, Sendable {
    case talk
    case text

    /// The card kind for this mode.
    var kind: FeedKind { self == .talk ? .talkScene : .textScene }
}

/// One scene card: an authored scenario, the concept it gives the learner a chance
/// to use, and how it is played.
nonisolated struct FeedScene: Hashable, Sendable {
    let mode: FeedSceneMode
    /// The `ConverseScenario` it plays.
    let scenarioId: String
    /// The scenario's English title and situation.
    let title: String
    let situation: String
    let emoji: String
    /// The character's opening line (the scenario's authored greeting) and its English.
    let opening: String
    let openingEnglish: String
    /// The scenario's authored starter phrase: the first suggested reply in a Text scene.
    let starter: String
    let starterEnglish: String
    /// The concept the scene gives a chance to use (a proving target).
    let conceptId: String
    let conceptName: String
    /// The concept was proven once and slipped: the card is a refresher.
    let isRefresher: Bool
}

// MARK: - Building scene cards (pure)

nonisolated enum FeedScenes {
    /// The authored scenarios a learner at `level` can play: those whose required
    /// level is at or below it, in library order.
    static func scenarios(atOrBelow level: CEFRLevel,
                          from library: [ConverseScenario] = ConverseScenario.all) -> [ConverseScenario] {
        library.filter { $0.requiredLevel.order <= level.order }
    }

    /// The scenario a concept's scene plays on a given day: a stable pick (the same
    /// card on a rebuilt page), varied across concepts and days.
    static func scenario(for conceptId: String, dayKey: String, mode: FeedSceneMode,
                         among scenarios: [ConverseScenario]) -> ConverseScenario? {
        guard !scenarios.isEmpty else { return nil }
        let key = "\(conceptId)|\(dayKey)|\(mode.rawValue)"
        let sum = key.unicodeScalars.reduce(0) { $0 &+ Int($1.value) }
        return scenarios[abs(sum) % scenarios.count]
    }

    /// Talk and Text alternate, Talk first.
    static func mode(at index: Int) -> FeedSceneMode { index % 2 == 0 ? .talk : .text }

    /// The scene a scenario and a concept make.
    static func scene(_ mode: FeedSceneMode, scenario: ConverseScenario, conceptId: String, conceptName: String,
                      isRefresher: Bool) -> FeedScene {
        FeedScene(mode: mode, scenarioId: scenario.id, title: scenario.title, situation: scenario.description,
                  emoji: scenario.emoji, opening: scenario.greetingFrench, openingEnglish: scenario.greetingEnglish,
                  starter: scenario.starterPhraseFrench, starterEnglish: scenario.starterPhraseEnglish,
                  conceptId: conceptId, conceptName: conceptName, isRefresher: isRefresher)
    }

    /// The feed card for a scene (`scene:<mode>:<concept>:<day>`, one per concept,
    /// mode and day). A refresher says so; any other scene is a proving card.
    static func item(_ scene: FeedScene, level: CEFRLevel?, dayKey: String, tag: FeedProvingTag?,
                     language: FeedLanguage) -> FeedItem {
        let reason: FeedReason = scene.isRefresher ? .refresher : (tag == nil ? .scene : .proving)
        return FeedItem(id: "scene:\(scene.mode.rawValue):\(scene.conceptId):\(dayKey)", kind: scene.mode.kind,
                        topic: .learning, level: level, title: scene.title,
                        source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                        why: reason.line(language: language, kind: scene.mode.kind), scene: scene, proving: tag)
    }

    /// The scenario the conversation service plays: the authored one, with a brief
    /// (English, for the model) that keeps the exchange short and gives the learner
    /// natural chances to use the scene's concept. Nil when the scenario is gone.
    static func tutorScenario(for scene: FeedScene,
                              library: [ConverseScenario] = ConverseScenario.all) -> ConverseScenario? {
        guard let base = library.first(where: { $0.id == scene.scenarioId }) else { return nil }
        let medium = scene.mode == .talk ? "a short spoken exchange" : "a short text-message thread"
        let brief = "\(base.description) This is \(medium): keep each reply to one short sentence. "
            + "Give the learner natural chances to use \"\(scene.conceptName)\"."
        return ConverseScenario(id: base.id, title: base.title, titleFrench: base.titleFrench, description: brief,
                                emoji: base.emoji, requiredLevel: base.requiredLevel,
                                greetingFrench: base.greetingFrench, greetingEnglish: base.greetingEnglish,
                                starterPhraseFrench: base.starterPhraseFrench,
                                starterPhraseEnglish: base.starterPhraseEnglish)
    }

    /// Proving targets in the order scenes serve them: those still missing a
    /// productive use, then refreshers, then the rest.
    static func ordered(_ targets: [FeedProvingTarget]) -> [FeedProvingTarget] {
        let productive = targets.filter { $0.needs.contains(.productive) }
        let refreshers = targets.filter { !$0.needs.contains(.productive) && $0.isRefresher }
        let rest = targets.filter { !$0.needs.contains(.productive) && !$0.isRefresher }
        return productive + refreshers + rest
    }
}

// MARK: - A scene in play

/// How a learner reply reached the scene.
nonisolated enum FeedSceneReplySource: Hashable, Sendable {
    /// Said out loud and transcribed (Talk).
    case spoken
    /// Typed (Text).
    case typed
    /// A suggested reply the learner tapped: not their production, never judged.
    case suggestion

    var isJudged: Bool { self != .suggestion }
}

/// Where a scene stands.
nonisolated enum FeedSceneStatus: Hashable, Sendable {
    /// The learner's turn.
    case waiting
    /// The character is replying.
    case replying
    /// The character's reply did not come; the learner may try again.
    case failed(TalkServiceFailure)
    /// The exchange reached `Tuning.feedSceneMaxLearnerTurns` replies.
    case finished
    /// The learner scrolled away.
    case left

    /// Over: nothing more is sent or shown.
    var isOver: Bool { self == .finished || self == .left }
}

/// One scene's thread and what the judge said about each learner reply.
nonisolated struct FeedSceneState: Hashable, Sendable {
    var turns: [ChatTurn]
    /// The judge's word on each judged learner turn, by turn id.
    var judgements: [UUID: SceneJudgement] = [:]
    /// Suggested replies (Text): the scenario's starter, then the service's hints.
    var suggestions: [String] = []
    var status: FeedSceneStatus = .waiting
    /// Learner replies so far.
    var learnerTurns: Int = 0

    /// The newest `limit` turns (what a card shows).
    func visibleTurns(limit: Int = Tuning.feedSceneVisibleTurns) -> [ChatTurn] {
        Array(turns.suffix(max(1, limit)))
    }

    /// The judge's word on the learner's latest judged reply, if any.
    var latestJudgement: SceneJudgement? {
        guard let turn = turns.last(where: { $0.role == .user && judgements[$0.id] != nil }) else { return nil }
        return judgements[turn.id]
    }
}

/// What a scene asks of the outside world: the character's next line, a suggested
/// reply, and the LLM check behind the judge. Live by default; tests swap it.
nonisolated struct FeedSceneResponder: Sendable {
    var reply: @Sendable (ConverseScenario, CEFRLevel, [ChatTurn], [Concept]) async -> Result<ConverseReply, TalkServiceFailure>
    var hint: @Sendable (ConverseScenario, CEFRLevel, [ChatTurn]) async -> Result<ConverseReply, TalkServiceFailure>
    var checker: any SceneUseChecker

    /// The conversation service (`ConverseService`) and the live scene check.
    static let live = FeedSceneResponder(
        reply: { scenario, level, history, concepts in
            await ConverseService.reply(scenario: scenario, level: level, history: history, concepts: concepts)
        },
        hint: { scenario, level, history in
            await ConverseService.hint(scenario: scenario, level: level, history: history)
        },
        checker: LiveSceneUseChecker())
}

/// The scenes in play on the feed, by card id. View-free: the cards draw
/// `state(for:)` and call `start`, `send` and `end`.
@MainActor
@Observable
final class FeedSceneController {
    private(set) var states: [String: FeedSceneState] = [:]

    @ObservationIgnored private let store: AppStore
    @ObservationIgnored private let responder: FeedSceneResponder

    init(store: AppStore, responder: FeedSceneResponder = .live) {
        self.store = store
        self.responder = responder
    }

    func state(for item: FeedItem) -> FeedSceneState? { states[item.id] }

    /// Open a scene: the character's opening line, and (Text) the scenario's starter
    /// as the first suggested reply. Idempotent; a scene that is over stays over.
    func start(_ item: FeedItem) {
        guard let scene = item.scene, states[item.id] == nil else { return }
        let opening = ChatTurn(role: .tutor, french: scene.opening, english: scene.openingEnglish, correction: nil)
        let starter = scene.starter.trimmingCharacters(in: .whitespacesAndNewlines)
        states[item.id] = FeedSceneState(turns: [opening],
                                         suggestions: scene.mode == .text && !starter.isEmpty ? [starter] : [])
    }

    /// The learner replied. The reply joins the thread; a reply they produced is
    /// judged and booked (`AppStore.judgeSceneReply`), a tapped suggestion only
    /// counts the day; then the character answers through the conversation
    /// service. Returns the task doing that (nil when nothing was sent: no scene,
    /// not the learner's turn, over, or empty).
    @discardableResult
    func send(_ item: FeedItem, reply text: String, source: FeedSceneReplySource,
              now: Date = Date()) -> Task<Void, Never>? {
        let reply = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let scene = item.scene, var state = states[item.id], !reply.isEmpty else { return nil }
        switch state.status {
        case .waiting, .failed: break
        case .replying, .finished, .left: return nil
        }
        let turn = ChatTurn(role: .user, french: reply, english: "", correction: nil)
        state.turns.append(turn)
        state.learnerTurns += 1
        state.suggestions = []
        state.status = .replying
        states[item.id] = state
        let id = item.id
        let activation = store.learnerActivation
        return Task { [weak self] in
            guard let self, store.isCurrentActivation(activation) else { return }
            if source.isJudged,
               let judgement = await self.store.judgeSceneReply(reply, conceptId: scene.conceptId,
                                                                checker: self.responder.checker, now: now) {
                guard store.isCurrentActivation(activation) else { return }
                if self.states[id]?.turns.contains(where: { $0.id == turn.id }) == true {
                    self.states[id]?.judgements[turn.id] = judgement
                }
            } else {
                guard store.isCurrentActivation(activation) else { return }
                self.store.recordLearningActivity(now: now)
            }
            guard self.states[id]?.turns.contains(where: { $0.id == turn.id }) == true else { return }
            await self.respond(id, scene: scene, activation: activation)
        }
    }

    /// Ask the character for the next line again after a failure.
    @discardableResult
    func retry(_ item: FeedItem) -> Task<Void, Never>? {
        guard let scene = item.scene, case .failed = states[item.id]?.status else { return nil }
        states[item.id]?.status = .replying
        let id = item.id
        let activation = store.learnerActivation
        return Task { [weak self] in await self?.respond(id, scene: scene, activation: activation) }
    }

    /// Scrolling away ends the scene. A reply the learner gave keeps its judgement;
    /// a character line that arrives afterwards is dropped.
    func end(_ itemId: String) {
        guard let status = states[itemId]?.status, !status.isOver else { return }
        states[itemId]?.status = .left
    }

    /// Forget every scene (a feed refresh).
    func reset() { states = [:] }

    private func respond(_ id: String, scene: FeedScene, activation: LearnerActivation) async {
        guard store.isCurrentActivation(activation) else { return }
        guard let history = states[id]?.turns, states[id]?.status.isOver == false,
              let scenario = FeedScenes.tutorScenario(for: scene) else {
            if states[id]?.status == .replying { states[id]?.status = .failed(.badResponse) }
            return
        }
        let level = store.learnerLevel
        let result = await responder.reply(scenario, level, history, store.concepts)
        guard !Task.isCancelled, store.isCurrentActivation(activation),
              var state = states[id], !state.status.isOver, state.turns == history else { return }
        switch result {
        case .failure(let failure):
            // A reply the guardrails withheld: the learner's message leaves the thread,
            // so the next request never carries it back (wave 3, SafetyGuard.swift).
            if failure.isSafetyDecline { state.turns = TalkSafety.afterDecline(state.turns) }
            state.status = .failed(failure)
            states[id] = state
            return
        case .success(let reply):
            state.turns.append(ChatTurn(role: .tutor, french: reply.french, english: reply.english,  // language-lint: allow ChatTurn/ConverseReply field names (shared Talk model, not a language branch)
                                        correction: reply.correction, correctedFrench: reply.correctedFrench,
                                        correctedEnglish: reply.correctedEnglish, conceptId: reply.conceptId))
            state.status = state.learnerTurns >= max(1, Tuning.feedSceneMaxLearnerTurns) ? .finished : .waiting
            states[id] = state
        }
        guard scene.mode == .text, states[id]?.status == .waiting, let thread = states[id]?.turns else { return }
        // A suggested reply for the next turn; none when the service cannot give one.
        if case .success(let hint) = await responder.hint(scenario, level, thread),
           !Task.isCancelled, store.isCurrentActivation(activation),
           states[id]?.status == .waiting, states[id]?.turns == thread {
            states[id]?.suggestions = [hint.french]  // language-lint: allow the conversation hint's target-language field name
        }
    }
}

// MARK: - What the cards say

nonisolated enum FeedSceneFlow {
    /// The Talk card's call to action.
    static let talkAction = "Answer out loud"
    /// The Text card's call to action.
    static let textAction = "Reply"
    /// The Text card's field placeholder, naming the target language (FE-21).
    static func typePlaceholder(_ language: FeedLanguage) -> String { "Type your reply in \(language.displayName)" }
    /// While the character composes a line.
    static let replyingLine = "Replying…"
    /// Once the scene is over.
    static let overLine = "Scene over. Swipe up to keep going."

    /// The line naming what the scene gives a chance to practise.
    static func practiceLine(_ scene: FeedScene) -> String { "Try using: \(scene.conceptName)" }

    /// Light feedback on a judged reply: warm, never a score, never "worse".
    static func judgementLine(_ judgement: SceneJudgement, conceptName: String) -> String? {
        switch judgement {
        case .correctUse: return "Nice: you used \(conceptName)."
        case .misuse(let form): return "Almost. Have another look at “\(form)”."
        case .notUsed: return nil
        }
    }

    /// The pill on the card.
    static func modeLabel(_ mode: FeedSceneMode) -> String { mode == .talk ? "Talk" : "Text" }
}

// MARK: - Store-reading builder

extension AppStore {
    /// Scene cards for the proving targets (`FeedScenes.ordered`): one per target
    /// whose concept has target forms the judge can match (`sceneTarget`), Talk and
    /// Text in turn, on a scenario at or below the learner's level, at most `limit`.
    /// FE-21: a language without speech recognition (`LanguageReadiness.offersProduction`)
    /// gets Text scenes only, since a Talk scene needs the learner's speech heard.
    func feedSceneCards(targets: [FeedProvingTarget], limit: Int = Tuning.feedScenePoolSize,
                        now: Date = Date(), language: FeedLanguage = .default) -> [FeedItem] {
        guard limit > 0 else { return [] }
        let day = dayKey(now)
        let scenarios = FeedScenes.scenarios(atOrBelow: learnerLevel)
        var out: [FeedItem] = []
        for target in FeedScenes.ordered(targets) where out.count < limit {
            guard let concept = concept(target.conceptId), sceneTarget(for: concept.id, now: now) != nil else { continue }
            let mode = language.readiness.offersProduction ? FeedScenes.mode(at: out.count) : .text
            guard let scenario = FeedScenes.scenario(for: concept.id, dayKey: day, mode: mode, among: scenarios)
            else { continue }
            let scene = FeedScenes.scene(mode, scenario: scenario, conceptId: concept.id, conceptName: concept.name,
                                         isRefresher: target.isRefresher)
            let tag = FeedProvingTag(conceptId: concept.id,
                                     requirement: target.needs.contains(.productive) ? .productive : target.requirement)
            out.append(FeedScenes.item(scene, level: concept.cefrLevel, dayKey: day, tag: tag, language: language))
        }
        return out
    }
}
