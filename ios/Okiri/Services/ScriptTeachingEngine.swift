import Foundation

nonisolated struct ScriptTeachingStatus: Equatable, Sendable {
    let complete: Bool
    let reason: String
}

nonisolated struct ScriptTeachingEngine {
    let scope: ScriptTeachingScope
    let pack: ScriptTeachingPack
    private let strokeAssets: StrokeAssetAdapter?
    private let rules: GraderLanguageRules
    private let calendar: Calendar

    init?(scope: ScriptTeachingScope, pack: ScriptTeachingPack, strokeAssets: StrokeAssetAdapter? = nil,
          reviewedRevision: String? = nil, allowsSynthetic: Bool = false, calendar: Calendar = .current) {
        let rules = GraderLanguageRules.rules(for: scope.targetCode)
        guard !scope.accountID.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              scope.targetCode == pack.targetCode, scope.varietyID == pack.varietyID, rules.scriptComparison != .legacy,
              !scope.revision.isEmpty, scope.revision == pack.revision,
              Self.isAdmitted(pack, reviewedRevision: reviewedRevision, allowsSynthetic: allowsSynthetic),
              Self.isValid(pack, rules: rules) else { return nil }
        self.scope = scope
        self.pack = pack
        self.strokeAssets = strokeAssets
        self.rules = rules
        self.calendar = calendar
    }

    /// Whether a target has a script course at all: its grader compares a non-Latin script (Hangul, Cyrillic).
    static func teachesScript(for targetCode: String) -> Bool {
        GraderLanguageRules.rules(for: targetCode).scriptComparison != .legacy
    }

    func open(_ item: ScriptTeachingItem, now: Date = Date()) -> ScriptTeachingAttempt? {
        guard now.timeIntervalSinceReferenceDate.isFinite, pack.items.contains(item), cueInstalled(item),
              item.kind != .trace || traceGlyph(for: item) != nil else { return nil }
        return ScriptTeachingAttempt(id: UUID(), item: item, scope: scope, startedAt: now,
                                     dayKey: DayKey.key(for: now, calendar: calendar))
    }

    func traceGlyph(for item: ScriptTeachingItem) -> TraceGlyph? {
        guard item.kind == .trace, pack.items.contains(item), let trace = item.trace else { return nil }
        return strokeAssets?.resolve(activeTargetCode: scope.targetCode, reference: trace.reference, glyph: trace.glyph).glyph
    }

    func nextPractice(progress: ScriptTeachingProgress, masteredConceptIDs: Set<String> = []) -> ScriptTeachingItem? {
        guard progress.scopeKey == scope.progressKey else { return nil }
        let candidates = practiceItems(progress)
        let requiredPractice = candidates.filter { $0.kind != .trace }
        if let next = requiredPractice.first(where: { !progress.hasIndependentSuccess($0) }) { return next }
        let complete = milestone(progress: progress, masteredConceptIDs: masteredConceptIDs)
        if !complete, let gate = pack.items.first(where: { $0.kind == .gate && gateWordsKnown($0, progress: progress) }) {
            return gate
        }
        if let trace = candidates.first(where: { $0.kind == .trace && !progress.hasCompletedPractice($0) }) { return trace }
        return complete ? nil : requiredPractice.first { !masteredConceptIDs.contains($0.conceptID) }
    }

    /// Choose at most one script card in a feed batch. Log actual presentation separately.
    func nextFeedCard(progress: ScriptTeachingProgress, clipsSinceLastCard: Int? = nil,
                      masteredConceptIDs: Set<String> = []) -> ScriptTeachingItem? {
        guard progress.scopeKey == scope.progressKey,
              !milestone(progress: progress, masteredConceptIDs: masteredConceptIDs) else { return nil }
        let clips = clipsSinceLastCard ?? progress.clipsSinceCard
        if let clips, clips < Tuning.feedScriptTeachingEvery { return nil }
        return practiceItems(progress).first { !progress.hasCompletedPractice($0) }
    }

    func submit(_ attempt: ScriptTeachingAttempt, response: ScriptTeachingResponse, currentScope: ScriptTeachingScope,
                assisted: Bool = false, cuePlayed: Bool = false,
                now: Date = Date(), progress: inout ScriptTeachingProgress) -> ScriptTeachingResult {
        guard currentScope == scope, attempt.scope == scope, progress.scopeKey == scope.progressKey,
              now >= attempt.startedAt, pack.items.contains(attempt.item),
              attempt.item.groupID.map(unlockedGroups(progress).contains) ?? true,
              progress.claim(attempt) else { return ScriptTeachingResult(outcome: .stale) }

        let item = attempt.item
        var result = ScriptTeachingResult(outcome: .incorrect, conceptID: item.conceptID)
        switch (item.kind, response) {
        case (.letter, .choice(let selection)), (.confusable, .choice(let selection)), (.reveal, .choice(let selection)):
            if audioReady(item, progress: progress, cuePlayed: cuePlayed),
               item.choices.contains(selection), item.answers.contains(selection) {
                result = ScriptTeachingResult(outcome: assisted ? .aided : .recognized, conceptID: item.conceptID)
            }
        case (.typed, .typed(let text)):
            if matches(text, answers: item.answers) { result.outcome = assisted ? .aided : .produced }
        case (.build, .tiles(let tiles)):
            if canBuild(tiles, with: item.choices),
               matches(tiles.joined().precomposedStringWithCompatibilityMapping, answers: item.answers) {
                result.outcome = assisted ? .aided : .produced
            }
        case (.trace, .trace(let paths)):
            guard let glyph = traceGlyph(for: item) else { return ScriptTeachingResult(outcome: .stale) }
            let verdict = StrokeTracing.score(paths, against: glyph)
            result.traceResult = verdict
            if verdict == .accepted { result.outcome = assisted ? .aided : .produced }
        case (.gate, .gate(let answers)):
            result = gradeGate(item, answers: answers, assisted: assisted, attempt: attempt, now: now, progress: &progress)
        default:
            break
        }
        progress.record(result.outcome, item: item)
        return result
    }

    func milestone(progress: ScriptTeachingProgress, masteredConceptIDs: Set<String> = []) -> Bool {
        guard progress.scopeKey == scope.progressKey else { return false }
        switch pack.milestone {
        case .timedReading: return progress.gatePassDays.count >= Tuning.scriptTeachingGatePassDays
        case .scriptConcepts: return requiredConcepts.isSubset(of: masteredConceptIDs)
        }
    }

    func status(progress: ScriptTeachingProgress, masteredConceptIDs: Set<String> = []) -> ScriptTeachingStatus {
        guard progress.scopeKey == scope.progressKey else {
            return ScriptTeachingStatus(complete: false, reason: "This practice belongs to another learning profile.")
        }
        if milestone(progress: progress, masteredConceptIDs: masteredConceptIDs) {
            return ScriptTeachingStatus(complete: true, reason: "Script milestone complete")
        }
        switch pack.milestone {
        case .timedReading:
            let remaining = Tuning.scriptTeachingGatePassDays - progress.gatePassDays.count
            return ScriptTeachingStatus(complete: false, reason: remaining == 1
                ? "Pass the unaided reading check on one more day."
                : "Read at least \(Tuning.scriptTeachingGateMinCorrect) of \(Tuning.scriptTeachingGateWordCount) familiar words "
                    + "in time on \(Tuning.scriptTeachingGatePassDays) different days.")
        case .scriptConcepts:
            let remaining = requiredConcepts.subtracting(masteredConceptIDs).count
            return ScriptTeachingStatus(complete: false, reason: remaining == 1
                ? "One A1 script skill still needs mastery."
                : "\(remaining) A1 script skills still need mastery.")
        }
    }

    func a1Complete(normalA1Complete: Bool, progress: ScriptTeachingProgress,
                    masteredConceptIDs: Set<String> = []) -> Bool {
        normalA1Complete && milestone(progress: progress, masteredConceptIDs: masteredConceptIDs)
    }

    private var requiredConcepts: Set<String> {
        Set(pack.concepts.filter { $0.isA1 && $0.id.hasPrefix("script-") && !$0.recognitionOnly }.map(\.id))
    }

    private func unlockedGroups(_ progress: ScriptTeachingProgress) -> Set<String> {
        var unlocked: Set<String> = []
        for group in pack.groups {
            unlocked.insert(group.id)
            if !group.unitIDs.allSatisfy({ Self.unitUnlocked($0, progress: progress) }) { break }
        }
        return unlocked
    }

    private static func unitUnlocked(_ unit: String, progress: ScriptTeachingProgress) -> Bool {
        progress.independentRecognition[unit, default: []].count >= Tuning.scriptTeachingUnitRecognitionsToUnlock
    }

    private func available(_ item: ScriptTeachingItem, progress: ScriptTeachingProgress, unlocked: Set<String>) -> Bool {
        guard item.groupID.map(unlocked.contains) ?? true, cueInstalled(item) else { return false }
        if let audio = item.audio, !progress.hasEncountered(audio.word, wordID: audio.wordID) { return false }
        if !item.kind.isRecognition {
            if let unit = item.unitID {
                guard Self.unitUnlocked(unit, progress: progress) else { return false }
            } else if let group = pack.groups.first(where: { $0.id == item.groupID }) ?? pack.groups.first {
                guard group.unitIDs.allSatisfy({ Self.unitUnlocked($0, progress: progress) }) else { return false }
            }
        }
        if item.kind == .trace { return traceGlyph(for: item) != nil }
        return true
    }

    private func practiceItems(_ progress: ScriptTeachingProgress) -> [ScriptTeachingItem] {
        let unlocked = unlockedGroups(progress)
        return pack.items.filter { $0.kind != .gate && available($0, progress: progress, unlocked: unlocked) }
    }

    private func audioReady(_ item: ScriptTeachingItem, progress: ScriptTeachingProgress, cuePlayed: Bool) -> Bool {
        guard let audio = item.audio else { return true }
        return progress.hasEncountered(audio.word, wordID: audio.wordID) && (pack.provenance == .synthetic || (cuePlayed && cueInstalled(item)))
    }

    private func cueInstalled(_ item: ScriptTeachingItem) -> Bool {
        guard pack.provenance == .reviewed, let audio = item.audio else { return true }
        guard let url = audio.url, url.isFileURL else { return false }
        return FileManager.default.isReadableFile(atPath: url.path)
    }

    private func matches(_ value: String, answers: [String]) -> Bool {
        let keyed = AnswerGrader.commaless(rules.scriptKey(value))
        return !keyed.isEmpty && answers.contains { AnswerGrader.commaless(rules.scriptKey($0)) == keyed }
    }

    private func canBuild(_ tiles: [String], with choices: [String]) -> Bool {
        guard !tiles.isEmpty else { return false }
        var available = choices
        for tile in tiles {
            guard let index = available.firstIndex(of: tile) else { return false }
            available.remove(at: index)
        }
        return true
    }

    private func gateWordsKnown(_ item: ScriptTeachingItem, progress: ScriptTeachingProgress) -> Bool {
        item.gateWords.allSatisfy { progress.knows($0.prompt, wordID: $0.wordID) }
    }

    private func gradeGate(_ item: ScriptTeachingItem, answers: [String], assisted: Bool,
                           attempt: ScriptTeachingAttempt, now: Date,
                           progress: inout ScriptTeachingProgress) -> ScriptTeachingResult {
        var result = ScriptTeachingResult(outcome: .incorrect, conceptID: item.conceptID)
        guard case let .timedReading(id, seconds) = pack.milestone, id == item.conceptID,
              answers.count == Tuning.scriptTeachingGateWordCount, item.gateWords.count == Tuning.scriptTeachingGateWordCount,
              gateWordsKnown(item, progress: progress) else { return result }
        let correct = zip(answers, item.gateWords).filter { matches($0.0, answers: $0.1.answers) }.count
        result.correctCount = correct
        guard correct >= Tuning.scriptTeachingGateMinCorrect,
              now.timeIntervalSince(attempt.startedAt) <= seconds else { return result }
        result.outcome = assisted ? .aided : .produced
        if !assisted { progress.recordGatePass(on: attempt.dayKey) }
        return result
    }

    private static func isAdmitted(_ pack: ScriptTeachingPack, reviewedRevision: String?, allowsSynthetic: Bool) -> Bool {
        switch pack.provenance {
        case .synthetic: return allowsSynthetic
        case .reviewed: return reviewedRevision == pack.revision
        }
    }

    private static func isValid(_ pack: ScriptTeachingPack, rules: GraderLanguageRules) -> Bool {
        let conceptIDs = Set(pack.concepts.map(\.id))
        let groupIDs = Set(pack.groups.map(\.id))
        let unitIDs = pack.groups.flatMap(\.unitIDs)
        guard !pack.groups.isEmpty, groupIDs.count == pack.groups.count,
              Set(unitIDs).count == unitIDs.count, conceptIDs.count == pack.concepts.count,
              !pack.items.isEmpty, Set(pack.items.map(\.id)).count == pack.items.count,
              pack.groups.allSatisfy({ !$0.id.isEmpty && !$0.unitIDs.isEmpty }),
              pack.items.allSatisfy({ item in
                  !item.id.isEmpty && !item.prompt.isEmpty && conceptIDs.contains(item.conceptID)
                      && (item.groupID.map(groupIDs.contains) ?? true)
                      && (item.unitID.map { unit in pack.groups.contains { $0.id == item.groupID && $0.unitIDs.contains(unit) } } ?? true)
                      && validItem(item, pack: pack, rules: rules)
              }) else { return false }
        guard unitIDs.allSatisfy({ unit in
            pack.items.filter { $0.unitID == unit && ($0.kind == .letter || $0.kind == .confusable) }.count
                >= Tuning.scriptTeachingUnitRecognitionsToUnlock
        }) else { return false }
        switch (rules.scriptComparison, pack.milestone) {
        case let (.hangul, .timedReading(conceptID, seconds)):
            let gates = pack.items.filter { $0.kind == .gate }
            return conceptID == "script-reading-fluency" && seconds.isFinite && seconds > 0
                && !gates.isEmpty && gates.allSatisfy { $0.conceptID == conceptID }
        case (.cyrillic, .scriptConcepts):
            return !pack.items.contains { $0.kind == .gate } && pack.concepts.contains {
                $0.isA1 && $0.id.hasPrefix("script-") && !$0.recognitionOnly
            }
        default:
            return false
        }
    }

    private static func validItem(_ item: ScriptTeachingItem, pack: ScriptTeachingPack, rules: GraderLanguageRules) -> Bool {
        if pack.provenance == .reviewed {
            guard item.reviewReference?.isEmpty == false else { return false }
            if let audio = item.audio {
                guard audio.wordID?.isEmpty == false, audio.url?.isFileURL != false else { return false }
            }
        }
        if item.kind.isRecognition {
            guard item.choices.count >= 2, !item.answers.isEmpty,
                  item.answers.allSatisfy({ item.choices.contains($0) }) else { return false }
        }
        switch item.kind {
        case .letter:
            guard let audio = item.audio, !audio.word.isEmpty, !audio.highlight.isEmpty,
                  audio.word.contains(audio.highlight), item.unitID != nil else { return false }
            return true
        case .trace:
            return item.trace.map { $0.reference.targetCode == pack.targetCode && !$0.reference.reviewedRevision.isEmpty && !$0.glyph.isEmpty } ?? false
        case .build:
            return !item.choices.isEmpty && !item.answers.isEmpty
        case .typed:
            return !item.answers.isEmpty
        case .gate:
            let words = item.gateWords.map { rules.scriptKey($0.prompt) }
            let wordIDs = item.gateWords.compactMap(\.wordID)
            return words.count == Tuning.scriptTeachingGateWordCount && Set(words).count == words.count
                && words.allSatisfy { !$0.isEmpty }
                && (pack.provenance != .reviewed || (Set(wordIDs).count == words.count && wordIDs.allSatisfy { !$0.isEmpty }))
                && item.gateWords.allSatisfy { word in
                    guard !word.answers.isEmpty, rules.containsTargetScript(word.prompt) else { return false }
                    // A reviewed reading attempt must ask the learner to decode the prompt, rather than copy it.
                    return pack.provenance == .synthetic || word.answers.allSatisfy {
                        let answer = rules.scriptKey($0)
                        return !answer.isEmpty && answer != rules.scriptKey(word.prompt)
                    }
                }
        case .confusable, .reveal:
            return true
        }
    }
}
