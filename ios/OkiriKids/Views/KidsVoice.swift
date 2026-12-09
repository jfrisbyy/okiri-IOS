//
//  KidsVoice.swift
//  OkiriKids
//
//  Small view-side helpers over the app model's audio and speech, so every game speaks the same
//  way: fox lines are English and come from the pack (`model.audio.say(line.text, language: "en",
//  audio: line.audio)`); target words are said in the child's language with the word's own audio.
//  The async forms wait until the voice has finished (or a safety timeout), so a game can say a
//  line and then move on without depending on a callback that a stop() could swallow.
//

import Foundation
import SwiftUI

extension KidsAppModel {
    /// The language the active child is learning.
    var playLanguage: String { activeProfile?.language ?? pack?.language ?? "en" }

    /// The active child's band (a sensible middle when none is chosen).
    var playBand: KidsAgeBand { activeProfile?.band ?? .middle }

    /// True while a game is on screen (the play clock may run).
    var isGameShowing: Bool { currentStep != nil }

    /// On-device listening is allowed by the parent AND possible on this device right now.
    var canListen: Bool {
        guard session?.controls.microphoneAllowed == true else { return false }
        return speech.availability(language: playLanguage) == .ready
    }

    // MARK: Fire and forget

    func sayFoxNow(_ id: String, slow: Bool = false) {
        guard let line = foxLine(id) else { return }
        audio.say(line.text, language: "en", audio: line.audio, slow: slow)
    }

    func sayWordNow(_ word: KidsWord, slow: Bool = false) {
        audio.say(word.target, language: playLanguage, audio: word.audio, slow: slow)
    }

    // MARK: Say and wait

    /// Says a scripted fox line and waits until it is done.
    func sayFox(_ id: String, slow: Bool = false) async {
        guard let line = foxLine(id) else { return }
        await speak(line.text, language: "en", audio: line.audio, slow: slow)
    }

    /// Says a target word in the child's language and waits until it is done.
    func sayWord(_ word: KidsWord, slow: Bool = false) async {
        await speak(word.target, language: playLanguage, audio: word.audio, slow: slow)
    }

    /// Says any pack text and waits (up to `maxSeconds`) until the voice is quiet again.
    func speak(_ text: String, language: String, audio file: String? = nil, slow: Bool = false,
               maxSeconds: Double = 15) async {
        audio.say(text, language: language, audio: file, slow: slow)
        let start = Date()
        try? await Task.sleep(for: .milliseconds(250))
        while audio.isPlaying, !Task.isCancelled, Date().timeIntervalSince(start) < maxSeconds {
            try? await Task.sleep(for: .milliseconds(120))
        }
    }

    /// A calm pause between spoken bits.
    func pause(_ seconds: Double) async {
        try? await Task.sleep(for: .milliseconds(Int(seconds * 1000)))
    }
}
