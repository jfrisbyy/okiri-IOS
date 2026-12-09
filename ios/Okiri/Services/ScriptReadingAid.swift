import Foundation

/// One reviewed reading bound to an immutable cue and curriculum concept.
nonisolated struct ScriptReadingAid: Codable, Hashable, Sendable {
    let reference: SourceTextReference
    let targetLanguageCode: String
    let conceptId: String
    let sourceText: String
    let reading: String

    func matches(_ cue: SourceTextCue, conceptId: String) -> Bool {
        reference.isComplete && reference == cue.reference
            && targetLanguageCode.utf8.elementsEqual(reference.targetLanguage.utf8)
            && targetLanguageCode.utf8.elementsEqual(reference.sourceLanguage.utf8)
            && !conceptId.isEmpty && self.conceptId.utf8.elementsEqual(conceptId.utf8)
            && !cue.text.isEmpty && sourceText.utf16.elementsEqual(cue.text.utf16)
            && !reading.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    @MainActor
    func presentation(for cue: SourceTextCue, conceptId: String, in store: AppStore) -> ScriptReadingAidPresentation {
        guard targetLanguageCode.utf8.elementsEqual(store.activeLanguageCode.utf8),
              matches(cue, conceptId: conceptId) else { return .unavailable }

        let concept = store.concepts.first { $0.id.utf8.elementsEqual(conceptId.utf8) }
        switch concept?.masteryStatus ?? .learning {
        case .learning: return .shown(reading)
        case .mastered: return .faded(reading)
        case .slipping: return .returned(reading)
        }
    }
}

nonisolated enum ScriptReadingAidPresentation: Equatable, Sendable {
    case unavailable
    case shown(String)
    case faded(String)
    case returned(String)

    func visibleReading(revealed: Bool) -> String? {
        switch self {
        case .unavailable: return nil
        case .shown(let reading), .returned(let reading): return reading
        case .faded(let reading): return revealed ? reading : nil
        }
    }
}
