import Foundation

nonisolated struct ScriptTeachingProgress: Codable, Equatable, Sendable {
    let scopeKey: ScriptTeachingProgressKey
    private(set) var encounteredWords: Set<String> = []
    private(set) var encounteredWordIDs: Set<String> = []
    private(set) var knownWords: Set<String> = []
    private(set) var knownWordIDs: Set<String> = []
    private(set) var clipsSinceCard: Int? = nil
    private(set) var gatePassDays: Set<String> = []
    private(set) var independentRecognition: [String: Set<String>] = [:]
    private(set) var outcomes: [String: Set<ScriptTeachingResult.Outcome>] = [:]
    private var finishedAttempts: Set<UUID> = []

    init(scope: ScriptTeachingScope) {
        scopeKey = scope.progressKey
    }

    mutating func recordEncounteredWords(_ words: [String]) {
        encounteredWords.formUnion(words.map { Self.wordKey($0, targetCode: scopeKey.targetCode) }.filter { !$0.isEmpty })
    }

    mutating func recordEncounteredWordIDs(_ ids: [String]) {
        encounteredWordIDs.formUnion(ids.filter { !$0.isEmpty })
    }

    mutating func recordKnownWords(_ words: [String], wordIDs: [String] = []) {
        let normalized = words.map { Self.wordKey($0, targetCode: scopeKey.targetCode) }.filter { !$0.isEmpty }
        let ids = wordIDs.filter { !$0.isEmpty }
        knownWords.formUnion(normalized)
        knownWordIDs.formUnion(ids)
        encounteredWords.formUnion(normalized)
        encounteredWordIDs.formUnion(ids)
    }

    mutating func recordClip(encounteredWords words: [String] = [], wordIDs: [String] = []) {
        recordEncounteredWords(words)
        recordEncounteredWordIDs(wordIDs)
        // Saturates at the feed spacing: only `>= Tuning.feedScriptTeachingEvery` is ever asked.
        clipsSinceCard = min(Tuning.feedScriptTeachingEvery, (clipsSinceCard ?? 0) + 1)
    }

    mutating func recordFeedCardPresentation() {
        clipsSinceCard = 0
    }

    func hasEncountered(_ word: String, wordID: String? = nil) -> Bool {
        if let wordID { return encounteredWordIDs.contains(wordID) }
        return encounteredWords.contains(Self.wordKey(word, targetCode: scopeKey.targetCode))
    }

    func knows(_ word: String, wordID: String? = nil) -> Bool {
        if let wordID { return knownWordIDs.contains(wordID) }
        return knownWords.contains(Self.wordKey(word, targetCode: scopeKey.targetCode))
    }

    func hasIndependentSuccess(_ item: ScriptTeachingItem) -> Bool {
        let itemOutcomes = outcomes[item.id, default: []]
        return itemOutcomes.contains(.recognized) || itemOutcomes.contains(.produced)
    }

    func hasCompletedPractice(_ item: ScriptTeachingItem) -> Bool {
        hasIndependentSuccess(item) || (item.kind == .trace && outcomes[item.id, default: []].contains(.aided))
    }

    mutating func claim(_ attempt: ScriptTeachingAttempt) -> Bool {
        finishedAttempts.insert(attempt.id).inserted
    }

    mutating func record(_ outcome: ScriptTeachingResult.Outcome, item: ScriptTeachingItem) {
        outcomes[item.id, default: []].insert(outcome)
        if outcome == .recognized, let unitID = item.unitID, item.kind == .letter || item.kind == .confusable {
            independentRecognition[unitID, default: []].insert(item.id)
        }
    }

    mutating func recordGatePass(on day: String) {
        gatePassDays.insert(day)
    }

    private static func wordKey(_ word: String, targetCode: String) -> String {
        GraderLanguageRules.rules(for: targetCode).scriptKey(word)
    }
}

nonisolated struct ScriptTeachingProgressStore {
    var defaults: UserDefaults = .standard

    func load(scope: ScriptTeachingScope) -> ScriptTeachingProgress {
        guard let key = key(for: scope), let data = defaults.data(forKey: key),
              let progress = try? JSONDecoder().decode(ScriptTeachingProgress.self, from: data),
              progress.scopeKey == scope.progressKey else { return ScriptTeachingProgress(scope: scope) }
        return progress
    }

    @discardableResult
    func save(_ progress: ScriptTeachingProgress, scope: ScriptTeachingScope) -> Bool {
        guard progress.scopeKey == scope.progressKey, let key = key(for: scope),
              let data = try? JSONEncoder().encode(progress) else { return false }
        defaults.set(data, forKey: key)
        return true
    }

    private func key(for scope: ScriptTeachingScope) -> String? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        guard let data = try? encoder.encode(scope.progressKey) else { return nil }
        return "script-teaching.v1." + SHA256Hex.hex(Array(data))
    }
}
