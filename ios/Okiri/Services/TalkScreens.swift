//
//  TalkScreens.swift
//  Okiri
//
//  The view-free decisions behind the redesigned Speak and Talk screens
//  (docs/redesign-spec.md): where Speak opens when another surface (the feed's
//  speak-prompt card) hands it a prompt, which of Speak's three screens is up
//  (prompt, recording, review), how full the recording ring is, and what the
//  call screen's partner orb and status line say. Kept out of the views so the
//  Linux harness compiles and tests them.
//

import Foundation

/// Speak's prompt-first flow.
nonisolated enum SpeakScreen {
    /// Where Speak opens.
    struct Entry: Equatable {
        /// Open in Guided mode (a prompt was handed in) rather than Free.
        var guided: Bool
        var categoryIndex: Int
        var promptIndex: Int
        /// A handed-in prompt that is not in the catalog, shown exactly as given.
        /// nil when the prompt was found (or none was handed in).
        var customPrompt: SpeakingPrompt?
        /// The exact prompt supplied by the entry surface, including its ID.
        var suppliedPrompt: SpeakingPrompt? = nil
    }

    /// The entry for `prompt`: straight into Guided on that prompt's category and
    /// position, matched by id first and then by its French text. With no prompt,
    /// Speak opens in Free mode on the first category, as it always has. A prompt
    /// the catalog does not hold still opens Guided, shown as given.
    static func entry(for prompt: SpeakingPrompt?,
                      in categories: [PromptCategory] = SpeakingData.categories) -> Entry {
        guard let prompt else {
            return Entry(guided: false, categoryIndex: 0, promptIndex: 0, customPrompt: nil)
        }
        if let hit = locate(prompt, in: categories) {
            return Entry(guided: true, categoryIndex: hit.category, promptIndex: hit.prompt,
                         customPrompt: nil, suppliedPrompt: prompt)
        }
        return Entry(guided: true, categoryIndex: 0, promptIndex: 0,
                     customPrompt: prompt, suppliedPrompt: prompt)
    }

    private static func locate(_ prompt: SpeakingPrompt, in categories: [PromptCategory]) -> (category: Int, prompt: Int)? {
        for (c, category) in categories.enumerated() {
            if let p = category.prompts.firstIndex(where: { $0.id == prompt.id }) { return (c, p) }
        }
        let text = prompt.text.trimmingCharacters(in: .whitespacesAndNewlines)
        for (c, category) in categories.enumerated() {
            if let p = category.prompts.firstIndex(where: { $0.text == text }) { return (c, p) }
        }
        return nil
    }

    /// Which of Speak's screens is showing in Free and Guided mode.
    enum Stage: Equatable {
        /// The prompt (or the free-speech brief) with the mic, waiting.
        case prompt
        /// The microphone is capturing: countdown ring and waveform.
        case recording
        /// What we heard and the feedback on it, including the transcribing /
        /// grading steps on the way there and a failure to grade.
        case review
    }

    /// The stage for the round's state. Recording wins; then anything the round
    /// has produced (or is producing) is reviewed; otherwise the prompt is up.
    /// A mic notice alone ("nothing heard") stays on the prompt, so the learner
    /// can simply try again.
    static func stage(isRecording: Bool, isTranscribing: Bool, feedbackLoading: Bool,
                      hasSpokenText: Bool, hasFeedback: Bool, hasFailure: Bool) -> Stage {
        if isRecording { return .recording }
        if isTranscribing || feedbackLoading || hasSpokenText || hasFeedback || hasFailure { return .review }
        return .prompt
    }

    /// How full the countdown ring is: the share of the cap still left, 0...1.
    /// An unknown cap reads as empty rather than dividing by zero.
    static func remainingFraction(secondsLeft: Int, capSeconds: Int) -> Double {
        guard capSeconds > 0 else { return 0 }
        return min(1, max(0, Double(secondsLeft) / Double(capSeconds)))
    }
}

/// Talk's call screen.
nonisolated enum CallScreen {
    /// What the partner orb shows.
    enum OrbState: Equatable {
        /// The learner's microphone is capturing a reply.
        case listening
        /// The learner's spoken reply is being transcribed.
        case transcribing
        /// The tutor is composing an answer.
        case thinking
        /// The tutor's voice is playing.
        case speaking
        /// Nothing is happening: the learner's turn.
        case idle
    }

    /// The orb state. The learner speaking wins (nothing plays while the mic
    /// records); then work in flight; then the tutor's voice.
    static func orbState(isRecording: Bool, isTranscribing: Bool, tutorThinking: Bool, tutorSpeaking: Bool) -> OrbState {
        if isRecording { return .listening }
        if isTranscribing { return .transcribing }
        if tutorThinking { return .thinking }
        if tutorSpeaking { return .speaking }
        return .idle
    }

    /// The line under the scenario title: what is happening, or the call clock.
    static func statusLine(_ state: OrbState, elapsedSeconds: Int) -> String {
        switch state {
        case .listening: return "Listening…"
        case .transcribing: return "Transcribing what you said…"
        case .thinking: return "Tutor is replying…"
        case .speaking: return "Tutor is speaking"
        case .idle: return "Your tutor · \(clock(elapsedSeconds))"
        }
    }

    /// "02:05" style call clock.
    static func clock(_ seconds: Int) -> String {
        let s = max(0, seconds)
        return String(format: "%02d:%02d", s / 60, s % 60)
    }
}
