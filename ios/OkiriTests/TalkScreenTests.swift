//
//  TalkScreenTests.swift
//  OkiriTests
//
//  The redesigned Speak and Talk screens' view-free decisions: where Speak
//  opens for a handed-in prompt (the feed's speak card), which of its screens
//  is up, the countdown ring, and the call screen's orb and status line.
//

import Foundation
import Testing
@testable import Okiri
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

@MainActor
struct TalkScreenTests {
    private let catalog = SpeakingData.categories

    // MARK: Speak entry

    @Test func noPromptOpensFreeModeOnTheFirstCategory() {
        let entry = SpeakScreen.entry(for: nil)
        #expect(entry == SpeakScreen.Entry(guided: false, categoryIndex: 0, promptIndex: 0, customPrompt: nil))
    }

    @Test func aCatalogPromptOpensGuidedOnItsCategoryAndPosition() throws {
        let c = try #require(catalog.indices.last)
        let p = try #require(catalog[c].prompts.indices.last)
        let entry = SpeakScreen.entry(for: catalog[c].prompts[p])
        #expect(entry.guided)
        #expect(entry.categoryIndex == c)
        #expect(entry.promptIndex == p)
        #expect(entry.customPrompt == nil)
    }

    @Test func theFrenchFeedCardSuppliesTheGuidedJournalPrompt() throws {
        var rng = LessonRandom(seed: 12)
        let cards = FeedInserts.speakPrompts(level: .A2, stretch: false, language: .french, rng: &rng)
        let prompt = try #require(cards.first { $0.id == "speak:d1" }?.speakPrompt)
        let entry = SpeakScreen.entry(for: prompt)
        #expect(entry.guided)
        #expect(entry.suppliedPrompt == prompt)
    }

    @Test func aPromptIsMatchedByTextWhenItsIdIsUnknown() throws {
        let original = try #require(catalog.first?.prompts.dropFirst().first)
        let copy = SpeakingPrompt(id: "elsewhere", text: original.text, challenge: "", vocabularyFocus: [])
        let entry = SpeakScreen.entry(for: copy)
        #expect(entry.guided && entry.categoryIndex == 0 && entry.promptIndex == 1 && entry.customPrompt == nil)
        #expect(entry.suppliedPrompt == copy)
    }

    @Test func aPromptOutsideTheCatalogIsShownAsGiven() {
        let outside = SpeakingPrompt(id: "x", text: "not-in-catalog", challenge: "c", vocabularyFocus: ["v"])
        let entry = SpeakScreen.entry(for: outside)
        #expect(entry.guided)
        #expect(entry.customPrompt == outside)
        #expect(entry.categoryIndex == 0 && entry.promptIndex == 0)
    }

    // MARK: Speak stages

    @Test func recordingWinsThenAnyRoundOutputIsReviewed() {
        #expect(SpeakScreen.stage(isRecording: true, isTranscribing: true, feedbackLoading: true,
                                  hasSpokenText: true, hasFeedback: true, hasFailure: true) == .recording)
        #expect(SpeakScreen.stage(isRecording: false, isTranscribing: true, feedbackLoading: false,
                                  hasSpokenText: false, hasFeedback: false, hasFailure: false) == .review)
        #expect(SpeakScreen.stage(isRecording: false, isTranscribing: false, feedbackLoading: true,
                                  hasSpokenText: true, hasFeedback: false, hasFailure: false) == .review)
        #expect(SpeakScreen.stage(isRecording: false, isTranscribing: false, feedbackLoading: false,
                                  hasSpokenText: false, hasFeedback: false, hasFailure: true) == .review)
        #expect(SpeakScreen.stage(isRecording: false, isTranscribing: false, feedbackLoading: false,
                                  hasSpokenText: false, hasFeedback: false, hasFailure: false) == .prompt)
    }

    @Test func theRingShowsTheShareOfTheCapLeft() {
        #expect(SpeakScreen.remainingFraction(secondsLeft: 30, capSeconds: 120) == 0.25)
        #expect(SpeakScreen.remainingFraction(secondsLeft: 200, capSeconds: 120) == 1)
        #expect(SpeakScreen.remainingFraction(secondsLeft: -3, capSeconds: 120) == 0)
        #expect(SpeakScreen.remainingFraction(secondsLeft: 10, capSeconds: 0) == 0)
    }

    @Test func replacingTheSameLearnerActivationRetiresSpeechAndJournalScope() {
        let store = EngineFixtures.store(concepts: [], gaps: [])
        let originalCall = store.speechCaptureScope(origin: .conversation("cafe"), sessionID: "call")
        let originalJournal = store.speakJournalContext

        store.invalidateLearnerActivation()

        let replacement = store.speechCaptureScope(origin: .conversation("cafe"), sessionID: "call")
        #expect(replacement.learner == originalCall.learner)
        #expect(replacement.targetLanguage == originalCall.targetLanguage)
        #expect(replacement != originalCall)
        #expect(!store.speakJournalContext.hasSameAuthorization(as: originalJournal))
    }

    @Test func scopedFinishDrainsOnceAndKeepsTheCallerSession() throws {
        let scope = SpeechCaptureScope(learner: .guest("learner"), origin: .speak("journal"),
                                       targetLanguage: "fr", nativeLanguage: "en", sessionID: "speak-from-learn")
        var gate = SpeechCaptureGate()
        let opening = gate.begin(scope)
        let first = try #require(opening)
        let beforeStart = gate.beginFinish(scope)
        #expect(beforeStart == nil)
        let started = gate.didStart(first)
        #expect(started)
        let drain = gate.beginFinish(scope)
        #expect(drain == first)
        let repeatedDrain = gate.beginFinish(scope)
        #expect(repeatedDrain == nil)
        #expect(first.scope.sessionID == "speak-from-learn")
        let finished = gate.didFinish(first)
        #expect(finished)
        let alreadyFinished = gate.didFinish(first)
        #expect(!alreadyFinished)
    }

    @Test func cancelledFrenchCaptureCannotFinishInASpanishScope() throws {
        let firstScope = SpeechCaptureScope(learner: .account("learner"), origin: .conversation("cafe"),
                                            targetLanguage: "fr", nativeLanguage: "en", sessionID: "talk-fr")
        let newScope = SpeechCaptureScope(learner: .account("learner"), origin: .speak("journal"),
                                          targetLanguage: "es", nativeLanguage: "en", sessionID: "speak-es")
        var gate = SpeechCaptureGate()
        let frenchOpening = gate.begin(firstScope)
        let first = try #require(frenchOpening)
        gate.cancel()
        let spanishOpening = gate.begin(newScope)
        let second = try #require(spanishOpening)
        #expect(second.generation > first.generation)
        let staleStart = gate.didStart(first)
        let staleFinish = gate.didFinish(first)
        #expect(!staleStart && !staleFinish)
        let started = gate.didStart(second)
        #expect(started)
        let wrongDrain = gate.beginFinish(firstScope)
        #expect(wrongDrain == nil)
        let drain = gate.beginFinish(newScope)
        #expect(drain == second)
    }

    // MARK: Call screen

    @Test func theOrbFollowsTheLearnerThenWorkThenTheTutorsVoice() {
        #expect(CallScreen.orbState(isRecording: true, isTranscribing: false, tutorThinking: true, tutorSpeaking: true) == .listening)
        #expect(CallScreen.orbState(isRecording: false, isTranscribing: true, tutorThinking: true, tutorSpeaking: false) == .transcribing)
        #expect(CallScreen.orbState(isRecording: false, isTranscribing: false, tutorThinking: true, tutorSpeaking: true) == .thinking)
        #expect(CallScreen.orbState(isRecording: false, isTranscribing: false, tutorThinking: false, tutorSpeaking: true) == .speaking)
        #expect(CallScreen.orbState(isRecording: false, isTranscribing: false, tutorThinking: false, tutorSpeaking: false) == .idle)
    }

    @Test func theIdleStatusLineCarriesTheCallClock() {
        #expect(CallScreen.statusLine(.idle, elapsedSeconds: 125) == "Your tutor · 02:05")
        #expect(CallScreen.statusLine(.thinking, elapsedSeconds: 125) == "Tutor is replying…")
        #expect(CallScreen.clock(-4) == "00:00")
    }
}
