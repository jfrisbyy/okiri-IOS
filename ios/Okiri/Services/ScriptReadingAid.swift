import Foundation

/// One reviewed reading for a whole cue. The content adapter supplies the exact
/// source text and the concept ID of the reading unit in the target's curriculum.
nonisolated struct ScriptReadingAid: Codable, Hashable, Sendable {
    let targetLanguageCode: String
    let conceptId: String
    let sourceText: String
    let reading: String

    @MainActor
    func presentation(for source: String, in store: AppStore) -> ScriptReadingAidPresentation {
        guard targetLanguageCode == store.activeLanguageCode, !conceptId.isEmpty, !source.isEmpty,
              sourceText.utf16.elementsEqual(source.utf16),
              !reading.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return .unavailable }

        switch store.concept(conceptId)?.masteryStatus ?? .learning {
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
