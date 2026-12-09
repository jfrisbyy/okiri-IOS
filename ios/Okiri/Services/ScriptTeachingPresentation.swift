import Foundation
import Observation

/// The native Feed and Learn share one session. Its caller supplies the current
/// learner scope so an open exercise cannot write after a language or account switch.
/// The host passes `ScriptTeachingAudioPlayer.play` as `playCue` on device; tests pass a stub.
@MainActor @Observable
final class ScriptTeachingPresentation {
    let engine: ScriptTeachingEngine
    private(set) var progress: ScriptTeachingProgress
    private let storage: ScriptTeachingProgressStore
    private let currentScope: () -> ScriptTeachingScope?
    private let masteredConceptIDs: () -> Set<String>
    private let recordMastery: (String, Set<MasteryEvidenceKind>) -> Void
    private let playCue: (ScriptTeachingAudio) async -> Bool
    private var seenFeedItems: Set<String> = []

    init(engine: ScriptTeachingEngine, storage: ScriptTeachingProgressStore,
         currentScope: @escaping () -> ScriptTeachingScope?,
         masteredConceptIDs: @escaping () -> Set<String> = { [] },
         recordMastery: @escaping (String, Set<MasteryEvidenceKind>) -> Void = { _, _ in },
         playCue: @escaping (ScriptTeachingAudio) async -> Bool) {
        self.engine = engine
        self.storage = storage
        self.currentScope = currentScope
        self.masteredConceptIDs = masteredConceptIDs
        self.recordMastery = recordMastery
        self.playCue = playCue
        progress = storage.load(scope: engine.scope)
    }

    var isCurrent: Bool {
        #if !DEBUG
        guard engine.pack.provenance == .reviewed else { return false }
        #endif
        return currentScope() == engine.scope
    }
    var milestoneComplete: Bool { isCurrent && status.complete }
    var status: ScriptTeachingStatus { engine.status(progress: progress, masteredConceptIDs: masteredConceptIDs()) }

    var unavailablePracticeAssets: [String] {
        let items = engine.pack.items
        var notices: [String] = []
        if items.contains(where: { $0.audio != nil && engine.open($0) == nil }) {
            notices.append("Some listening exercises need their reviewed audio files.")
        }
        if items.contains(where: { $0.kind == .trace && engine.traceGlyph(for: $0) == nil }) {
            notices.append("Some tracing exercises need their reviewed stroke guides.")
        }
        return notices
    }

    func nextPractice() -> ScriptTeachingItem? {
        guard isCurrent else { return nil }
        return engine.nextPractice(progress: progress, masteredConceptIDs: masteredConceptIDs())
    }

    func optionalPractice(excluding itemID: String?) -> [ScriptTeachingItem] {
        guard isCurrent else { return [] }
        let learned = engine.pack.items.filter { $0.unitID != nil && $0.kind.isRecognition && progress.hasIndependentSuccess($0) }
        return Array(engine.pack.items.filter { item in
            item.id != itemID && (item.kind == .trace || item.kind == .build)
                && learned.contains { $0.groupID == item.groupID && $0.unitID == item.unitID }
                && engine.open(item) != nil
        }.prefix(Tuning.scriptTeachingOptionalPracticeMax))
    }

    func nextFeedCard() -> FeedItem? {
        guard isCurrent, let item = engine.nextFeedCard(progress: progress, masteredConceptIDs: masteredConceptIDs()) else { return nil }
        return FeedItem.scriptLesson(item, scope: engine.scope)
    }

    func accepts(_ item: ScriptTeachingItem, scope: ScriptTeachingScope?) -> Bool {
        isCurrent && scope == engine.scope && engine.open(item, now: Date()) != nil
    }

    func recordFeedPresentation(_ item: FeedItem) {
        guard isCurrent, item.scriptTeachingScope == engine.scope, seenFeedItems.insert(item.id).inserted else { return }
        update { $0.recordFeedCardPresentation() }
    }

    func recordClip(encounteredWords: [String] = [], wordIDs: [String] = []) {
        guard isCurrent else { return }
        update { $0.recordClip(encounteredWords: encounteredWords, wordIDs: wordIDs) }
    }

    func recordEncountered(_ word: String, wordID: String? = nil) {
        guard isCurrent else { return }
        update { progress in
            progress.recordEncounteredWords([word])
            if let wordID { progress.recordEncounteredWordIDs([wordID]) }
        }
    }

    private func update(_ update: (inout ScriptTeachingProgress) -> Void) {
        var updated = progress
        update(&updated)
        if storage.save(updated, scope: engine.scope) { progress = updated }
    }

    func open(_ item: ScriptTeachingItem) -> ScriptTeachingAttempt? {
        guard isCurrent else { return nil }
        return engine.open(item, now: Date())
    }

    func hear(_ cue: ScriptTeachingAudio) async -> Bool {
        guard isCurrent else { return false }
        return await playCue(cue) && isCurrent && !Task.isCancelled
    }

    func submit(_ attempt: ScriptTeachingAttempt, response: ScriptTeachingResponse,
                assisted: Bool, cuePlayed: Bool) -> ScriptTeachingResult? {
        guard isCurrent, let scope = currentScope(), scope == engine.scope else { return nil }
        var updated = progress
        let result = engine.submit(attempt, response: response, currentScope: scope,
                                   assisted: assisted, cuePlayed: cuePlayed, progress: &updated)
        guard result.outcome != .stale else { return result }
        guard storage.save(updated, scope: scope) else { return nil }
        progress = updated
        if let conceptID = result.conceptID, !result.masteryEvidence.isEmpty {
            recordMastery(conceptID, result.masteryEvidence)
        }
        return result
    }
}
