//
//  KidsAudio.swift
//  OkiriKids
//
//  Plays a word, a fox line or a rhyme (docs/okiri-kids-v1-build.md §5 "Voices").
//  Order: a bundled audio file named in the content pack → the iPhone's own on-device voice
//  (AVSpeechSynthesizer). Nothing is fetched from the network and nothing is generated on demand:
//  every line is our own pre-written text, and synthesis happens on the device.
//

import AVFoundation
import Foundation
import Observation

@Observable
final class KidsAudio: NSObject, AVSpeechSynthesizerDelegate, AVAudioPlayerDelegate {
    /// True while something is playing; views show a gentle "listening" animation.
    private(set) var isPlaying = false

    private let synthesizer = AVSpeechSynthesizer()
    private var player: AVAudioPlayer?
    private var onFinish: (() -> Void)?

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    /// Plays `text` in `language` ("fr", "en"…), preferring the bundled file `audio` when present.
    /// `slow` is for pre-readers and the "listen again" button.
    func say(_ text: String, language: String, audio: String? = nil, slow: Bool = false,
             then: (() -> Void)? = nil) {
        stop()
        onFinish = then
        configureSession()
        if let audio, let url = Self.bundledURL(audio), let p = try? AVAudioPlayer(contentsOf: url) {
            player = p
            p.delegate = self
            p.enableRate = true
            p.rate = slow ? 0.8 : 1.0
            isPlaying = p.play()
            if isPlaying { return }
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = Self.voice(for: language)
        utterance.rate = slow ? AVSpeechUtteranceDefaultSpeechRate * 0.75 : AVSpeechUtteranceDefaultSpeechRate * 0.9
        utterance.pitchMultiplier = 1.05
        isPlaying = true
        synthesizer.speak(utterance)
    }

    func stop() {
        player?.stop()
        player = nil
        if synthesizer.isSpeaking { synthesizer.stopSpeaking(at: .immediate) }
        isPlaying = false
        onFinish = nil
    }

    // MARK: Delegates

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        Task { @MainActor in self.finished() }
    }

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in self.finished() }
    }

    private func finished() {
        isPlaying = false
        let done = onFinish
        onFinish = nil
        done?()
    }

    // MARK: Helpers

    private func configureSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
        try? session.setActive(true)
    }

    /// Audio files ship inside the app bundle (offline packs land in Application Support later).
    static func bundledURL(_ name: String) -> URL? {
        let ns = name as NSString
        let ext = ns.pathExtension.isEmpty ? "m4a" : ns.pathExtension
        return Bundle.main.url(forResource: ns.deletingPathExtension, withExtension: ext)
    }

    /// The best installed on-device voice for the language (premium → enhanced → default).
    static func voice(for language: String) -> AVSpeechSynthesisVoice? {
        let prefix = language.lowercased()
        let voices = AVSpeechSynthesisVoice.speechVoices().filter { $0.language.lowercased().hasPrefix(prefix) }
        let ranked = voices.sorted { $0.quality.rawValue > $1.quality.rawValue }
        return ranked.first ?? AVSpeechSynthesisVoice(language: language)
    }
}
