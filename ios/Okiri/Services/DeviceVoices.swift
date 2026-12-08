//
//  DeviceVoices.swift
//  Okiri
//
//  Wave 5, task #41: the best voice the phone has for a language, and how good it is. Apple ships a compact (basic)
//  voice for many languages; enhanced and premium voices are downloaded by the learner in Settings (the app cannot
//  trigger that), so quality varies by phone. The voice router (`VoiceRouter`) reads `quality(for:)` to decide whether
//  the phone's own voice is good enough for a line, and `FrenchSpeech` speaks with `best(for:)`.
//  Novelty and Personal Voice voices are never used. Answers are cached until the installed voices change.
//

import AVFoundation
import Foundation

@MainActor
enum DeviceVoices {
    private static var cache: [String: AVSpeechSynthesisVoice?] = [:]
    private static var observer: NSObjectProtocol?

    /// The best installed voice for a BCP-47 tag ("fr-FR"): the highest quality in the language, the exact locale
    /// breaking ties. Nil when the phone has no voice in the language.
    static func best(for language: String) -> AVSpeechSynthesisVoice? {
        watchForChanges()
        let key = language.lowercased().replacingOccurrences(of: "_", with: "-")
        if let hit = cache[key] { return hit }
        let found = pick(key)
        cache[key] = found
        return found
    }

    /// How good the best installed voice for the language is.
    static func quality(for language: String) -> DeviceVoiceQuality {
        guard let voice = best(for: language) else { return .none }
        switch voice.quality {
        case .premium: return .premium
        case .enhanced: return .enhanced
        default: return .basic
        }
    }

    private static func pick(_ wanted: String) -> AVSpeechSynthesisVoice? {
        let base = SharedLineKey.languageCode(wanted)
        guard !base.isEmpty else { return nil }
        let candidates = AVSpeechSynthesisVoice.speechVoices().filter { voice in
            !voice.voiceTraits.contains(.isNoveltyVoice) && !voice.voiceTraits.contains(.isPersonalVoice)
                && SharedLineKey.languageCode(voice.language) == base
        }
        return candidates.max { score($0, wanted) < score($1, wanted) }
    }

    private static func score(_ voice: AVSpeechSynthesisVoice, _ wanted: String) -> Int {
        voice.quality.rawValue * 10 + (voice.language.lowercased() == wanted ? 5 : 0)
    }

    /// A voice downloaded (or removed) while the app runs takes effect on the next line.
    private static func watchForChanges() {
        guard observer == nil else { return }
        observer = NotificationCenter.default.addObserver(
            forName: AVSpeechSynthesizer.availableVoicesDidChangeNotification, object: nil, queue: .main
        ) { _ in
            MainActor.assumeIsolated { cache.removeAll() }
        }
    }
}
