//
//  SmartSearchCards.swift
//  Okiri
//
//  The top answer, chosen by intent (docs/redesign-pass3-notes.md, "One box,
//  intent-aware results"). Each card uses the services that already exist and
//  invents nothing:
//    • translation: the translation service (English → target), then its gloss for
//      the register and a similar phrase; audio, "Say it", Save to Library;
//    • meaning: the gloss lookup (meaning, example, register) and the clips on the
//      page whose titles use the term;
//    • concept: the authored concept, the learner's mastery, practice and the next lesson;
//    • Library: the saved matches;
//    • AI answer: the web source's short answer, labelled AI, with its sources.
//  A failed lookup says why (`TranslationFailure`), never shows a made-up meaning.
//
//  Native kit look: each answer is a dictionary-style block on paper (a mint wash for a word,
//  a hairline-bordered cream block for the rest), the headword in the editorial serif, ink
//  text, teal for the one accent and outlined ink capsules for the actions.
//

import Foundation
import SwiftUI

/// Drawing values for the cards (design tokens).
enum SmartSearchCardLayout {
    static let radius: CGFloat = 12
    static let horizontalPadding: CGFloat = 16
    static let verticalPadding: CGFloat = 14
    static let kickerSpacing: CGFloat = 8
    /// The headword (kit: 30 pt serif) and an alternative's line.
    static let headword: CGFloat = 30
    /// The outlined action capsule's height inside its 44 pt hit target.
    static let actionHeight: CGFloat = 34
}

// MARK: - Card frame

/// How an answer block sits on paper.
enum SmartSearchCardSurface {
    /// A word or phrase: the kit's mint "In French" wash.
    case word
    /// Everything else: cream with a hairline border.
    case paper
}

struct SmartSearchCardFrame<Content: View>: View {
    let label: String
    let systemImage: String
    var surface: SmartSearchCardSurface = .paper
    @ViewBuilder var content: () -> Content

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: SmartSearchCardLayout.radius, style: .continuous)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: SmartSearchCardLayout.kickerSpacing) {
            // The kit's kicker is words only ("In French"); `systemImage` is kept so call sites stay as they are.
            Text(label)
                .kitSans(11, weight: .semibold)
                .foregroundStyle(Theme.kitTeal)
                .accessibilityAddTraits(.isHeader)
            content()
        }
        .padding(.horizontal, SmartSearchCardLayout.horizontalPadding)
        .padding(.vertical, SmartSearchCardLayout.verticalPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background { fill }
    }

    @ViewBuilder
    private var fill: some View {
        switch surface {
        case .word:
            shape.fill(Theme.kitMint)
        case .paper:
            shape.fill(Theme.kitMenuPaper)
                .overlay(shape.strokeBorder(Theme.kitBorder, lineWidth: KitMetrics.rule))
        }
    }
}

/// An answer's action on paper: an outlined ink capsule with a 44 pt hit target.
struct SmartSearchKitButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .kitSans(13, weight: .semibold)
            .multilineTextAlignment(.center)
            .foregroundStyle(Theme.kitInk)
            .padding(.horizontal, Space.md)
            .frame(minHeight: SmartSearchCardLayout.actionHeight)
            .overlay(Capsule().strokeBorder(Theme.kitInk, lineWidth: KitMetrics.rule))
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

/// The lookup's honest failure, with a retry when one could help.
struct SmartSearchLookupFailure: View {
    let failure: TranslationFailure
    let retry: () -> Void
    @Environment(AppStore.self) private var store: AppStore?

    var body: some View {
        // A guest's lookup was never sent (no session): the sign-in call to action replaces "not available".
        if failure == .notConfigured, store?.guestAccess().asksToSignIn == true {
            GuestSignInCard(feature: .tapToLearn)
        } else {
            failureText
        }
    }

    private var failureText: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(failure.title)
                .kitSans(15, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
            Text(failure.message)
                .kitSans(14)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            if failure.isRetryable {
                Button("Try again", action: retry)
                    .buttonStyle(SmartSearchKitButtonStyle())
            }
        }
    }
}

// MARK: - Translation ("how do you say …")

struct SmartSearchTranslationCard: View {
    let english: String

    @Environment(AppStore.self) private var store
    @State private var outcome: TranslationOutcome? = nil
    @State private var gloss: WordGloss? = nil
    @State private var attempt = 0
    @State private var sayIt: FeedShadowingRequest? = nil
    @State private var saveWord: SmartSearchSaveRequest? = nil

    var body: some View {
        SmartSearchCardFrame(label: "Translation", systemImage: "character.bubble", surface: .word) {
            Text(english)
                .kitSans(14)
                .foregroundStyle(Theme.kitSoft)
            result
        }
        .task(id: "\(english)|\(attempt)") { await load() }
        .sheet(item: $sayIt) { request in
            FeedShadowingSheet(request: request)
                .environment(store)
                .presentationDetents([.medium, .large])
        }
        .sheet(item: $saveWord) { request in
            WordCaptureSheet(word: request.word, context: "", origin: .translatedFromEnglish,
                             accent: Theme.kitTeal, onSaved: { _ in })
                .environment(store)
                .presentationDetents([.medium, .large])
        }
    }

    @ViewBuilder
    private var result: some View {
        switch outcome {
        case nil:
            ProgressView()
                .tint(Theme.kitTeal)
                .accessibilityLabel("Translating")
        case .some(.unavailable(let failure)):
            SmartSearchLookupFailure(failure: failure) { attempt += 1 }
        case .some(.translated(let target)):
            SmartSearchTranslationBody(target: target, gloss: gloss,
                                       onSayIt: { sayIt = FeedShadowingRequest(line: target, title: english) },
                                       onSave: { saveWord = SmartSearchSaveRequest(word: target) })
        }
    }

    private func load() async {
        outcome = nil
        gloss = nil
        let translated = await TranslationService.translation(of: english, from: .english, to: .french)
        outcome = translated
        if let target = translated.text {
            gloss = await TranslationService.lookup(term: target).gloss
        }
    }
}

struct SmartSearchSaveRequest: Identifiable {
    let id = UUID()
    let word: String
}

/// The translation, its register and a similar phrase from the gloss, and the actions.
struct SmartSearchTranslationBody: View {
    let target: String
    let gloss: WordGloss?
    let onSayIt: () -> Void
    let onSave: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Text(target)
                    .kitDisplay(SmartSearchCardLayout.headword)
                    .foregroundStyle(Theme.kitForest)
                    .textSelection(.enabled)
                SmartSearchListenButton(text: target)
            }
            if let register = gloss?.register, !register.isEmpty {
                Text("Register: \(register)")
                    .kitSans(13, weight: .medium)
                    .foregroundStyle(Theme.kitSoft)
            }
            if let alternative = gloss?.similarPhrases.first, !alternative.isEmpty {
                SmartSearchAlternativeLine(text: alternative)
            }
            SmartSearchCardActions(onSayIt: onSayIt, onSave: onSave)
        }
    }
}

/// "Also said: …" with its own audio.
struct SmartSearchAlternativeLine: View {
    let text: String

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
            Text("Also said")
                .kitSans(13, weight: .medium)
                .foregroundStyle(Theme.kitSoft)
            Text(text)
                .kitDisplay(19)
                .foregroundStyle(Theme.kitInk)
            SmartSearchListenButton(text: text)
        }
        .accessibilityElement(children: .combine)
    }
}

/// "Say it" and "Save".
struct SmartSearchCardActions: View {
    let onSayIt: () -> Void
    let onSave: () -> Void

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: Space.sm) { buttons }
            VStack(alignment: .leading, spacing: Space.sm) { buttons }
        }
    }

    @ViewBuilder
    private var buttons: some View {
        Button(action: onSayIt) { Label("Say it", systemImage: "mic.fill") }
            .buttonStyle(SmartSearchKitButtonStyle())
            .accessibilityHint("Practise saying it out loud")
        Button(action: onSave) { Label("Save to Library", systemImage: "bookmark") }
            .buttonStyle(SmartSearchKitButtonStyle())
    }
}

/// Plays a line in the target language's voice (the device voice; nothing when the language has none).
struct SmartSearchListenButton: View {
    let text: String
    @Environment(AppStore.self) private var store

    var body: some View {
        if let locale = store.currentTargetLanguage.ttsLocale {
            Button {
                Haptics.tap()
                FrenchSpeech.shared.speakAny(text, language: locale)
            } label: {
                Image(systemName: "speaker.wave.2.fill")
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Listen to \(text)")
        }
    }
}

// MARK: - Meaning (a target-language word or phrase)

struct SmartSearchMeaningCard: View {
    let term: String
    /// Video rows on the page whose titles use the term ("clips where it's used").
    let clips: [SmartSearchResult]
    let onOpen: (SmartSearchResult) -> Void

    @Environment(AppStore.self) private var store
    @State private var lookup: GlossLookup? = nil
    @State private var attempt = 0
    @State private var sayIt: FeedShadowingRequest? = nil
    @State private var saveWord: SmartSearchSaveRequest? = nil

    var body: some View {
        SmartSearchCardFrame(label: "Meaning", systemImage: "text.book.closed", surface: .word) {
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Text(term)
                    .kitDisplay(SmartSearchCardLayout.headword)
                    .foregroundStyle(Theme.kitForest)
                SmartSearchListenButton(text: term)
            }
            result
            if !clips.isEmpty {
                SmartSearchClipStrip(clips: clips, onOpen: onOpen)
            }
        }
        .task(id: "\(term)|\(attempt)") { await load() }
        .sheet(item: $sayIt) { request in
            FeedShadowingSheet(request: request)
                .environment(store)
                .presentationDetents([.medium, .large])
        }
        .sheet(item: $saveWord) { request in
            WordCaptureSheet(word: request.word, context: lookup?.gloss?.example ?? "", origin: .translatedFromEnglish,
                             accent: Theme.kitTeal, onSaved: { _ in })
                .environment(store)
                .presentationDetents([.medium, .large])
        }
    }

    @ViewBuilder
    private var result: some View {
        switch lookup {
        case nil:
            ProgressView()
                .tint(Theme.kitTeal)
                .accessibilityLabel("Looking it up")
        case .some(.unavailable(let failure)):
            SmartSearchLookupFailure(failure: failure) { attempt += 1 }
        case .some(.gloss(let gloss)):
            SmartSearchGlossBody(gloss: gloss)
            SmartSearchCardActions(onSayIt: { sayIt = FeedShadowingRequest(line: term, title: gloss.translation) },
                                   onSave: { saveWord = SmartSearchSaveRequest(word: term) })
        }
    }

    private func load() async {
        lookup = nil
        lookup = await TranslationService.lookup(term: term, interactive: true)
    }
}

/// Meaning, register and the example (all from the gloss service).
struct SmartSearchGlossBody: View {
    let gloss: WordGloss

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(gloss.translation)
                .kitSans(15, weight: .medium)
                .foregroundStyle(Theme.kitInk)
            if !gloss.register.isEmpty || !gloss.partOfSpeech.isEmpty {
                Text(SmartSearchText.detail([gloss.partOfSpeech, gloss.register]))
                    .kitSans(12, weight: .medium)
                    .foregroundStyle(Theme.kitSoft)
            }
            if !gloss.explanation.isEmpty {
                Text(gloss.explanation)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !gloss.example.isEmpty {
                SmartSearchExampleLine(example: gloss.example, translation: gloss.exampleTranslation)
            }
        }
    }
}

struct SmartSearchExampleLine: View {
    let example: String
    let translation: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(alignment: .firstTextBaseline, spacing: Space.xs) {
                Text(example)
                    .kitDisplay(17, italic: true)
                    .foregroundStyle(Theme.kitInk)
                SmartSearchListenButton(text: example)
            }
            if !translation.isEmpty {
                Text(translation)
                    .kitSans(13)
                    .foregroundStyle(Theme.kitSoft)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

/// Up to three clips where the term is used.
struct SmartSearchClipStrip: View {
    let clips: [SmartSearchResult]
    let onOpen: (SmartSearchResult) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text("Clips where it's used")
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .padding(.top, Space.xs)
            VStack(alignment: .leading, spacing: 0) {
                ForEach(clips.prefix(3)) { clip in
                    SmartSearchRowView(row: clip, compact: true) { onOpen(clip) }
                }
            }
        }
    }
}

// MARK: - Concept

struct SmartSearchConceptCard: View {
    let conceptId: String

    @Environment(AppStore.self) private var store
    @State private var activeLesson: AssembledLesson? = nil
    @State private var notice: String? = nil

    private var concept: LibraryConcept? { store.libraryConcepts.first { $0.id == conceptId } }

    var body: some View {
        SmartSearchCardFrame(label: "Grammar", systemImage: "graduationcap.fill") {
            if let concept {
                SmartSearchConceptBody(concept: concept)
                conceptActions(concept)
                if let notice {
                    Text(notice)
                        .kitSans(14)
                        .foregroundStyle(Theme.kitSoft)
                }
            } else {
                Text("This lesson isn't available yet.")
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
            }
        }
        .fullScreenCover(item: $activeLesson) { lesson in
            LessonView(gaps: lesson.gaps, assembled: lesson, isCapstone: lesson.isCapstone)
                .environment(store)
        }
    }

    private func conceptActions(_ concept: LibraryConcept) -> some View {
        let practiceIds = store.libraryPracticeIds(conceptId: concept.id)
        return ViewThatFits(in: .horizontal) {
            HStack(spacing: Space.sm) { actionButtons(concept, practiceIds: practiceIds) }
            VStack(alignment: .leading, spacing: Space.sm) { actionButtons(concept, practiceIds: practiceIds) }
        }
    }

    @ViewBuilder
    private func actionButtons(_ concept: LibraryConcept, practiceIds: [String]) -> some View {
        if !practiceIds.isEmpty {
            Button {
                present(LessonPipeline(store: store).outcome(for: .gapIds(practiceIds, name: concept.name)))
            } label: {
                Label("Micro lesson", systemImage: "bolt.fill")
            }
            .buttonStyle(SmartSearchKitButtonStyle())
            .accessibilityHint("A short practice on \(concept.name)")
        }
        Button {
            present(store.lessonOutcome(for: .continueLesson))
        } label: {
            Label("Full lesson", systemImage: "book.fill")
        }
        .buttonStyle(SmartSearchKitButtonStyle())
        .accessibilityHint("Your next full lesson on the path")
    }

    private func present(_ outcome: LessonOutcome) {
        Haptics.select()
        switch outcome {
        case .lesson(let lesson): activeLesson = lesson
        case .empty(let headline): notice = headline
        }
    }
}

/// Name, level, summary and the learner's mastery.
struct SmartSearchConceptBody: View {
    let concept: LibraryConcept

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(concept.name)
                .kitDisplay(26)
                .foregroundStyle(Theme.kitInk)
            Text(concept.summary)
                .kitSans(15)
                .foregroundStyle(Theme.kitSoft)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: Space.sm) {
                Text(concept.level.rawValue)
                    .kitSans(12, weight: .semibold)
                    .foregroundStyle(Theme.kitInk)
                    .padding(.horizontal, Space.sm)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(Theme.kitFill))
                Text(concept.statusLine)
                    .kitSans(13, weight: .medium)
                    .foregroundStyle(Theme.kitSoft)
            }
            ProgressView(value: min(1, max(0, concept.mastery)))
                .tint(Theme.kitTeal)
                .accessibilityLabel("Mastery")
                .accessibilityValue("\(Int((min(1, max(0, concept.mastery)) * 100).rounded())) percent")
        }
    }
}

// MARK: - Library matches

struct SmartSearchLibraryCard: View {
    let rows: [SmartSearchResult]
    let onOpen: (SmartSearchResult) -> Void

    var body: some View {
        SmartSearchCardFrame(label: "In your Library", systemImage: "books.vertical.fill") {
            VStack(alignment: .leading, spacing: 0) {
                ForEach(rows.prefix(3)) { row in
                    SmartSearchRowView(row: row, compact: true) { onOpen(row) }
                }
            }
        }
    }
}

// MARK: - AI answer

struct SmartSearchAIAnswerCard: View {
    let answer: SmartSearchAIAnswer
    let onOpenSource: (SmartSearchSource) -> Void

    var body: some View {
        SmartSearchCardFrame(label: "AI answer", systemImage: "sparkles") {
            Text(answer.text)
                .kitDisplay(18)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .textSelection(.enabled)
            Text("Written by AI from these sources. Check them before relying on it.")
                .kitSans(12)
                .foregroundStyle(Theme.kitSoft)
            ForEach(answer.sources) { source in
                SmartSearchSourceLink(source: source) { onOpenSource(source) }
            }
        }
        .accessibilityElement(children: .contain)
    }
}

struct SmartSearchSourceLink: View {
    let source: SmartSearchSource
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.sm) {
                Image(systemName: "link")
                    .kitSans(12, weight: .semibold)
                    .foregroundStyle(Theme.kitTeal)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text(source.title)
                        .kitSans(14, weight: .semibold)
                        .foregroundStyle(Theme.kitInk)
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                    Text(source.site)
                        .kitSans(12)
                        .foregroundStyle(Theme.kitSoft)
                }
                Spacer(minLength: 0)
            }
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Source: \(source.title), \(source.site)")
        .accessibilityHint("Opens the page")
    }
}
