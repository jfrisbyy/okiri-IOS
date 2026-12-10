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

import Foundation
import SwiftUI

/// Drawing values for the cards (design tokens).
enum SmartSearchCardLayout {
    static let radius: CGFloat = 22
    static let padding: CGFloat = 18
}

// MARK: - Card frame

struct SmartSearchCardFrame<Content: View>: View {
    let label: String
    let systemImage: String
    var tint: Color = Theme.primaryText
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Label(label, systemImage: systemImage)
                .scaledFont(12, weight: .heavy)
                .textCase(.uppercase)
                .foregroundStyle(tint)
                .accessibilityAddTraits(.isHeader)
            content()
        }
        .padding(SmartSearchCardLayout.padding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: SmartSearchCardLayout.radius, style: .continuous))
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
                .scaledFont(16, weight: .semibold)
                .foregroundStyle(Theme.text)
            Text(failure.message)
                .scaledFont(14)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            if failure.isRetryable {
                Button("Try again", action: retry)
                    .buttonStyle(.okiriGlass)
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
        SmartSearchCardFrame(label: "Translation", systemImage: "character.bubble") {
            Text(english)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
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
                             accent: Theme.primary, onSaved: { _ in })
                .environment(store)
                .presentationDetents([.medium, .large])
        }
    }

    @ViewBuilder
    private var result: some View {
        switch outcome {
        case nil:
            ProgressView()
                .tint(Theme.text)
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
        VStack(alignment: .leading, spacing: Space.md) {
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Text(target)
                    .scaledFont(26, weight: .bold, design: .serif)
                    .foregroundStyle(Theme.text)
                    .textSelection(.enabled)
                SmartSearchListenButton(text: target)
            }
            if let register = gloss?.register, !register.isEmpty {
                Text("Register: \(register)")
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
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
                .scaledFont(13, weight: .semibold)
                .foregroundStyle(Theme.textMuted)
            Text(text)
                .scaledFont(17, weight: .semibold)
                .foregroundStyle(Theme.text)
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
            .buttonStyle(.okiriGlass)
            .accessibilityHint("Practise saying it out loud")
        Button(action: onSave) { Label("Save to Library", systemImage: "bookmark") }
            .buttonStyle(.okiriGlass)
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
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(Theme.primaryText)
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
        SmartSearchCardFrame(label: "Meaning", systemImage: "text.book.closed") {
            HStack(alignment: .firstTextBaseline, spacing: Space.sm) {
                Text(term)
                    .scaledFont(26, weight: .bold, design: .serif)
                    .foregroundStyle(Theme.text)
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
                             accent: Theme.primary, onSaved: { _ in })
                .environment(store)
                .presentationDetents([.medium, .large])
        }
    }

    @ViewBuilder
    private var result: some View {
        switch lookup {
        case nil:
            ProgressView()
                .tint(Theme.text)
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
        lookup = await TranslationService.lookup(term: term)
    }
}

/// Meaning, register and the example (all from the gloss service).
struct SmartSearchGlossBody: View {
    let gloss: WordGloss

    var body: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(gloss.translation)
                .scaledFont(18, weight: .semibold)
                .foregroundStyle(Theme.text)
            if !gloss.register.isEmpty || !gloss.partOfSpeech.isEmpty {
                Text(SmartSearchText.detail([gloss.partOfSpeech, gloss.register]))
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
            }
            if !gloss.explanation.isEmpty {
                Text(gloss.explanation)
                    .scaledFont(14)
                    .foregroundStyle(Theme.textSecondary)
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
                    .scaledFont(16, design: .serif)
                    .italic()
                    .foregroundStyle(Theme.text)
                SmartSearchListenButton(text: example)
            }
            if !translation.isEmpty {
                Text(translation)
                    .scaledFont(13)
                    .foregroundStyle(Theme.textMuted)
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
                .scaledFont(13, weight: .semibold)
                .foregroundStyle(Theme.textMuted)
            ForEach(clips.prefix(3)) { clip in
                SmartSearchRowView(row: clip, compact: true) { onOpen(clip) }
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
        SmartSearchCardFrame(label: "Grammar", systemImage: "graduationcap.fill", tint: Theme.successText) {
            if let concept {
                SmartSearchConceptBody(concept: concept)
                conceptActions(concept)
                if let notice {
                    Text(notice)
                        .scaledFont(14)
                        .foregroundStyle(Theme.textSecondary)
                }
            } else {
                Text("This lesson isn't available yet.")
                    .scaledFont(15)
                    .foregroundStyle(Theme.textSecondary)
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
            .buttonStyle(.okiriGlass)
            .accessibilityHint("A short practice on \(concept.name)")
        }
        Button {
            present(store.lessonOutcome(for: .continueLesson))
        } label: {
            Label("Full lesson", systemImage: "book.fill")
        }
        .buttonStyle(.okiriGlass)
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
                .scaledFont(22, weight: .bold)
                .foregroundStyle(Theme.text)
            Text(concept.summary)
                .scaledFont(15)
                .foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: Space.sm) {
                Text(concept.level.rawValue)
                    .scaledFont(12, weight: .heavy)
                    .foregroundStyle(Theme.text)
                    .padding(.horizontal, Space.sm)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(Theme.backgroundTertiary))
                Text(concept.statusLine)
                    .scaledFont(13, weight: .semibold)
                    .foregroundStyle(Theme.textSecondary)
            }
            ProgressView(value: min(1, max(0, concept.mastery)))
                .tint(Theme.success)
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
            ForEach(rows.prefix(3)) { row in
                SmartSearchRowView(row: row, compact: true) { onOpen(row) }
            }
        }
    }
}

// MARK: - AI answer

struct SmartSearchAIAnswerCard: View {
    let answer: SmartSearchAIAnswer
    let onOpenSource: (SmartSearchSource) -> Void

    var body: some View {
        SmartSearchCardFrame(label: "AI answer", systemImage: "sparkles", tint: Theme.accent) {
            Text(answer.text)
                .scaledFont(17, design: .serif)
                .foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
                .textSelection(.enabled)
            Text("Written by AI from these sources. Check them before relying on it.")
                .scaledFont(12)
                .foregroundStyle(Theme.textMuted)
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
                    .scaledFont(12, weight: .semibold)
                    .foregroundStyle(Theme.accent)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 1) {
                    Text(source.title)
                        .scaledFont(14, weight: .semibold)
                        .foregroundStyle(Theme.text)
                        .lineLimit(2)
                    Text(source.site)
                        .scaledFont(12)
                        .foregroundStyle(Theme.textMuted)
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
