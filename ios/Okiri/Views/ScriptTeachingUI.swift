import Foundation
import AVFoundation
import Observation
import SwiftUI

/// The native Feed and Learn share one session. Its caller supplies the current
/// learner scope so an open exercise cannot write after a language or account switch.
@MainActor @Observable
final class ScriptTeachingPresentation {
    let engine: ScriptTeachingEngine
    private(set) var progress: ScriptTeachingProgress
    private let storage: ScriptTeachingProgressStore
    private let currentScope: () -> ScriptTeachingScope?
    private let masteredConceptIDs: () -> Set<String>
    private let recordMastery: (String, Set<MasteryEvidenceKind>) -> Void
    private let playCue: (ScriptTeachingAudio) async -> Bool
    private var seenFeedItems: Set<String> = []

    init(engine: ScriptTeachingEngine, storage: ScriptTeachingProgressStore,
         currentScope: @escaping () -> ScriptTeachingScope?,
         masteredConceptIDs: @escaping () -> Set<String> = { [] },
         recordMastery: @escaping (String, Set<MasteryEvidenceKind>) -> Void = { _, _ in },
         playCue: @escaping (ScriptTeachingAudio) async -> Bool = { await ScriptTeachingAudioPlayer.play($0) }) {
        self.engine = engine
        self.storage = storage
        self.currentScope = currentScope
        self.masteredConceptIDs = masteredConceptIDs
        self.recordMastery = recordMastery
        self.playCue = playCue
        progress = storage.load(scope: engine.scope)
    }

    var isCurrent: Bool {
        #if !DEBUG
        guard engine.pack.provenance == .reviewed else { return false }
        #endif
        return currentScope() == engine.scope
    }
    var milestoneComplete: Bool { isCurrent && status.complete }
    var status: ScriptTeachingStatus { engine.status(progress: progress, masteredConceptIDs: masteredConceptIDs()) }

    var unavailablePracticeAssets: [String] {
        let items = engine.pack.items
        var notices: [String] = []
        if items.contains(where: { $0.audio != nil && engine.open($0) == nil }) {
            notices.append("Some listening exercises need their reviewed audio files.")
        }
        if items.contains(where: { $0.kind == .trace && engine.traceGlyph(for: $0) == nil }) {
            notices.append("Some tracing exercises need their reviewed stroke guides.")
        }
        return notices
    }

    func nextPractice() -> ScriptTeachingItem? {
        guard isCurrent else { return nil }
        return engine.nextPractice(progress: progress, masteredConceptIDs: masteredConceptIDs())
    }

    func optionalPractice(excluding itemID: String?) -> [ScriptTeachingItem] {
        guard isCurrent else { return [] }
        let learned = engine.pack.items.filter { $0.unitID != nil && $0.kind.isRecognition && progress.hasIndependentSuccess($0) }
        return Array(engine.pack.items.filter { item in
            item.id != itemID && (item.kind == .trace || item.kind == .build)
                && learned.contains { $0.groupID == item.groupID && $0.unitID == item.unitID }
                && engine.open(item) != nil
        }.prefix(2))
    }

    func nextFeedCard() -> FeedItem? {
        guard isCurrent, let item = engine.nextFeedCard(progress: progress, masteredConceptIDs: masteredConceptIDs()) else { return nil }
        return FeedItem.scriptLesson(item, scope: engine.scope)
    }

    func accepts(_ item: ScriptTeachingItem, scope: ScriptTeachingScope?) -> Bool {
        isCurrent && scope == engine.scope && engine.open(item, now: Date()) != nil
    }

    func recordFeedPresentation(_ item: FeedItem) {
        guard isCurrent, item.scriptTeachingScope == engine.scope, seenFeedItems.insert(item.id).inserted else { return }
        update { $0.recordFeedCardPresentation() }
    }

    func recordClip(encounteredWords: [String] = [], wordIDs: [String] = []) {
        guard isCurrent else { return }
        update { $0.recordClip(encounteredWords: encounteredWords, wordIDs: wordIDs) }
    }

    func recordEncountered(_ word: String, wordID: String? = nil) {
        guard isCurrent else { return }
        update { progress in
            progress.recordEncounteredWords([word])
            if let wordID { progress.recordEncounteredWordIDs([wordID]) }
        }
    }

    private func update(_ update: (inout ScriptTeachingProgress) -> Void) {
        var updated = progress
        update(&updated)
        if storage.save(updated, scope: engine.scope) { progress = updated }
    }

    func open(_ item: ScriptTeachingItem) -> ScriptTeachingAttempt? {
        guard isCurrent else { return nil }
        return engine.open(item, now: Date())
    }

    func hear(_ cue: ScriptTeachingAudio) async -> Bool {
        guard isCurrent else { return false }
        return await playCue(cue) && isCurrent && !Task.isCancelled
    }

    func submit(_ attempt: ScriptTeachingAttempt, response: ScriptTeachingResponse,
                assisted: Bool, cuePlayed: Bool) -> ScriptTeachingResult? {
        guard isCurrent, let scope = currentScope(), scope == engine.scope else { return nil }
        var updated = progress
        let result = engine.submit(attempt, response: response, currentScope: scope,
                                   assisted: assisted, cuePlayed: cuePlayed, progress: &updated)
        guard result.outcome != .stale else { return result }
        guard storage.save(updated, scope: scope) else { return nil }
        progress = updated
        if let conceptID = result.conceptID, !result.masteryEvidence.isEmpty {
            recordMastery(conceptID, result.masteryEvidence)
        }
        return result
    }
}

private struct ScriptTeachingPresentationKey: EnvironmentKey {
    static let defaultValue: ScriptTeachingPresentation? = nil
}

extension EnvironmentValues {
    var scriptTeaching: ScriptTeachingPresentation? {
        get { self[ScriptTeachingPresentationKey.self] }
        set { self[ScriptTeachingPresentationKey.self] = newValue }
    }
}

@MainActor
enum ScriptTeachingAudioPlayer {
    static func play(_ cue: ScriptTeachingAudio) async -> Bool {
        guard let url = cue.url else { return false }
        let item = AVPlayerItem(url: url)
        if let duration = cue.duration, duration.isFinite, duration > 0 {
            item.forwardPlaybackEndTime = CMTime(seconds: duration, preferredTimescale: 600)
        }
        let player = AVPlayer(playerItem: item)
        player.play()
        defer { player.pause() }

        let clock = ContinuousClock()
        let deadline = clock.now + .seconds(15)
        while clock.now < deadline && !Task.isCancelled {
            if item.status == .failed { return false }
            let duration = cue.duration ?? item.duration.seconds
            let position = player.currentTime().seconds
            if item.status == .readyToPlay, duration.isFinite, position.isFinite,
               position > 0, position >= duration - min(0.03, duration / 4) { return true }
            do { try await Task.sleep(for: .milliseconds(60)) }
            catch { return false }
        }
        return false
    }
}

struct ScriptTeachingSheet: Identifiable {
    let item: ScriptTeachingItem
    let presentation: ScriptTeachingPresentation
    var id: String { item.id }
}

struct ScriptTeachingFeedPage: View {
    let item: ScriptTeachingItem
    let insets: FeedChromeInsets
    let isEligible: Bool
    let isActive: Bool
    let open: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "character.book.closed")
                .font(.title)
                .foregroundStyle(Theme.primaryText)
                .accessibilityHidden(true)
            Text("Reading and writing")
                .font(.title.bold())
                .accessibilityAddTraits(.isHeader)
            if isEligible {
                Text(scriptTeachingTitle(item))
                    .foregroundStyle(Theme.textSecondary)
                Button("Start practice", action: open)
                    .buttonStyle(.borderedProminent)
                    .disabled(!isActive)
                    .accessibilityIdentifier("script-teaching.feed.open")
            } else {
                ScriptTeachingUnavailable("This exercise is no longer available for your current language or account.")
            }
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, 24)
        .padding(.top, insets.top)
        .padding(.bottom, insets.bottom)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .foregroundStyle(Theme.text)
        .background(AuraBackground())
        .accessibilityIdentifier("script-teaching.feed")
    }
}

struct ScriptTeachingLearnPanel: View {
    let targetCode: String
    @Environment(\.scriptTeaching) private var presentation
    @State private var selection: ScriptTeachingSheet?

    @ViewBuilder var body: some View {
        if targetCode == "ko" || targetCode == "ru" {
            VStack(alignment: .leading, spacing: 12) {
                Text("Reading and writing")
                    .font(.title2.bold())
                    .accessibilityAddTraits(.isHeader)
                if let presentation, presentation.isCurrent, presentation.engine.scope.targetCode == targetCode {
                    let next = presentation.nextPractice()
                    Text(presentation.status.reason)
                        .font(.callout)
                        .foregroundStyle(Theme.textSecondary)
                        .accessibilityIdentifier("script-teaching.learn.milestone")
                    ForEach(presentation.unavailablePracticeAssets, id: \.self) { notice in
                        ScriptTeachingUnavailable(notice)
                    }
                    if let item = next {
                        Button {
                            selection = ScriptTeachingSheet(item: item, presentation: presentation)
                        } label: {
                            Label(scriptTeachingTitle(item), systemImage: "character.book.closed")
                        }
                        .buttonStyle(.borderedProminent)
                        .accessibilityIdentifier("script-teaching.learn.open")
                    } else if !presentation.milestoneComplete {
                        ScriptTeachingUnavailable("No new script exercise is ready for this pack.")
                    }
                    ForEach(presentation.optionalPractice(excluding: next?.id)) { item in
                        Button(scriptTeachingTitle(item)) {
                            selection = ScriptTeachingSheet(item: item, presentation: presentation)
                        }
                        .buttonStyle(.bordered)
                        .accessibilityIdentifier(item.kind == .trace ? "script-teaching.learn.trace" : "script-teaching.learn.build")
                    }
                } else {
                    ScriptTeachingUnavailable("Reviewed script practice isn’t available for this language pack yet.")
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityIdentifier("script-teaching.learn")
            .sheet(item: $selection) { selection in
                ScriptTeachingExercise(sheet: selection)
            }
            .onChange(of: presentation.map { ObjectIdentifier($0) }) { _, _ in selection = nil }
        }
    }
}

private func scriptTeachingTitle(_ item: ScriptTeachingItem) -> String {
    switch item.kind {
    case .letter: "Listen for the sound"
    case .confusable: "Tell the symbols apart"
    case .trace: "Trace the shape"
    case .build: "Build the word"
    case .reveal, .typed: "Write the answer"
    case .gate: "Read the words"
    }
}

struct ScriptTeachingExercise: View {
    let sheet: ScriptTeachingSheet
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @State private var attempt: ScriptTeachingAttempt?
    @State private var audioTask: Task<Void, Never>?
    @State private var heardWord = false
    @State private var audioError = false
    @State private var typed = ""
    @State private var tileIndices: [Int] = []
    @State private var trace: [[TracePoint]] = []
    @State private var gateAnswers: [String] = []
    @State private var assisted = false
    @State private var outcome: ScriptTeachingResult?
    @State private var saveError = false

    private var item: ScriptTeachingItem { sheet.item }
    private var presentation: ScriptTeachingPresentation { sheet.presentation }
    private var completed: Bool {
        guard let outcome else { return false }
        switch outcome.outcome {
        case .recognized, .produced, .aided: return true
        case .incorrect, .stale: return false
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if !presentation.isCurrent || outcome?.outcome == .stale {
                        ScriptTeachingUnavailable("Your language or account changed. Open practice again to continue.")
                    } else if attempt == nil {
                        ScriptTeachingUnavailable("This exercise is unavailable in your active pack.")
                    } else {
                        if let audio = item.audio { sound(audio) }
                        if item.audio == nil || heardWord { exercise }
                        feedback
                    }
                }
                .frame(maxWidth: 540, alignment: .leading)
                .padding(24)
                .frame(maxWidth: .infinity)
            }
            .background(AuraBackground())
            .navigationTitle(scriptTeachingTitle(item))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                        .accessibilityIdentifier("script-teaching.close")
                }
            }
        }
        .task {
            attempt = presentation.open(item)
            gateAnswers = Array(repeating: "", count: item.gateWords.count)
        }
        .onDisappear { stopAudio() }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active { stopAudio() }
        }
        .onChange(of: presentation.isCurrent) { _, isCurrent in
            if !isCurrent { stopAudio() }
        }
    }

    private func sound(_ cue: ScriptTeachingAudio) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Button {
                audioError = false
                audioTask = Task {
                    let completed = await presentation.hear(cue)
                    guard !Task.isCancelled else { return }
                    if completed { heardWord = true } else { audioError = true }
                    audioTask = nil
                }
            } label: {
                Label(heardWord ? "Hear it again" : "Hear the word", systemImage: "speaker.wave.2")
            }
            .buttonStyle(.borderedProminent)
            .disabled(audioTask != nil)
            .accessibilityIdentifier("script-teaching.hear")
            if audioTask != nil { ProgressView("Playing word") }
            if audioError { ScriptTeachingUnavailable("The word audio couldn’t play. Try again to reveal the word.") }
            if heardWord && (completed || assisted) {
                highlightedWord(cue)
                    .font(.largeTitle.weight(.semibold))
                    .accessibilityLabel(cue.word)
                    .accessibilityIdentifier("script-teaching.word")
            } else if heardWord {
                Button("Show the word") { assisted = true }
                    .accessibilityIdentifier("script-teaching.show-word")
            }
        }
    }

    private func highlightedWord(_ cue: ScriptTeachingAudio) -> Text {
        guard let range = cue.word.range(of: cue.highlight) else { return Text(cue.word) }
        return Text(String(cue.word[..<range.lowerBound]))
            + Text(String(cue.word[range])).bold().foregroundColor(Theme.primaryText)
            + Text(String(cue.word[range.upperBound...]))
    }

    private func stopAudio() {
        audioTask?.cancel()
        audioTask = nil
    }

    private var exercise: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(item.prompt)
                .font(.title3.weight(.semibold))
                .accessibilityIdentifier("script-teaching.prompt")
            Group {
                switch item.kind {
                case .letter, .confusable: choices
                case .reveal: recognitionWithHint
                case .build: tiles
                case .typed: writing
                case .trace: tracing
                case .gate: readingGate
                }
            }
            .disabled(completed)
        }
    }

    private var choices: some View {
        VStack(spacing: 10) {
            ForEach(item.choices.indices, id: \.self) { index in
                Button { submit(.choice(item.choices[index])) } label: {
                    Text(item.choices[index])
                        .font(.title2.weight(.semibold))
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .buttonStyle(.bordered)
                .accessibilityIdentifier("script-teaching.choice.\(index)")
            }
        }
    }

    private var tiles: some View {
        VStack(alignment: .leading, spacing: 12) {
            if !tileIndices.isEmpty {
                Text(tileIndices.map { item.choices[$0] }.joined())
                    .font(.title)
                    .accessibilityIdentifier("script-teaching.assembled")
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 58))], spacing: 10) {
                ForEach(item.choices.indices, id: \.self) { index in
                    Button(item.choices[index]) { tileIndices.append(index) }
                        .buttonStyle(.bordered)
                        .disabled(tileIndices.contains(index))
                        .accessibilityIdentifier("script-teaching.tile.\(index)")
                }
            }
            Button("Undo last tile") { if !tileIndices.isEmpty { tileIndices.removeLast() } }
                .disabled(tileIndices.isEmpty)
            Button("Check") { submit(.tiles(tileIndices.map { item.choices[$0] })) }
                .buttonStyle(.borderedProminent)
                .disabled(tileIndices.isEmpty)
                .accessibilityIdentifier("script-teaching.check")
        }
    }

    private var recognitionWithHint: some View {
        VStack(alignment: .leading, spacing: 12) {
            hint
            choices
        }
    }

    @ViewBuilder private var hint: some View {
        if assisted, let answer = item.answers.first {
            Text(answer).accessibilityIdentifier("script-teaching.hint")
        } else if !item.answers.isEmpty {
            Button("Show answer") { assisted = true }
                .accessibilityIdentifier("script-teaching.reveal")
        }
    }

    private var writing: some View {
        VStack(alignment: .leading, spacing: 12) {
            TextField("Your answer", text: $typed)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .accessibilityIdentifier("script-teaching.typed")
            hint
            Button("Check") { submit(.typed(typed)) }
                .buttonStyle(.borderedProminent)
                .disabled(typed.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .accessibilityIdentifier("script-teaching.check")
        }
    }

    @ViewBuilder private var tracing: some View {
        if let glyph = presentation.engine.traceGlyph(for: item) {
            if !assisted {
                Button("Show tracing guide") { assisted = true }
                    .accessibilityIdentifier("script-teaching.trace.guide")
            }
            ScriptTeachingTracePad(glyph: glyph, showsGuide: assisted, paths: $trace)
            Button("Check tracing") { submit(.trace(trace)) }
                .buttonStyle(.borderedProminent)
                .disabled(trace.isEmpty)
                .accessibilityIdentifier("script-teaching.trace.check")
        } else {
            ScriptTeachingUnavailable("The reviewed tracing guide isn’t available for this exercise.")
        }
        Button("Skip tracing") { dismiss() }
            .accessibilityIdentifier("script-teaching.trace.skip")
    }

    private var readingGate: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(gateAnswers.indices, id: \.self) { index in
                TextField(item.gateWords[index].prompt, text: $gateAnswers[index])
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .accessibilityIdentifier("script-teaching.gate.\(index)")
            }
            Button("Check") { submit(.gate(gateAnswers)) }
                .buttonStyle(.borderedProminent)
                .disabled(gateAnswers.isEmpty || gateAnswers.contains { $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty })
                .accessibilityIdentifier("script-teaching.check")
        }
    }

    @ViewBuilder private var feedback: some View {
        if saveError {
            ScriptTeachingUnavailable("Your attempt couldn’t be saved. Try again in your current practice.")
        } else if let outcome {
            let label = feedbackText(outcome)
            Label(label, systemImage: completed ? "checkmark.circle" : "arrow.counterclockwise")
                .font(.callout.weight(.semibold))
                .accessibilityIdentifier("script-teaching.feedback")
        }
    }

    private func feedbackText(_ result: ScriptTeachingResult) -> String {
        switch result.outcome {
        case .recognized: return "You recognized it."
        case .produced: return "You produced it on your own."
        case .aided: return "Practiced with help."
        case .stale: return "Your practice changed. Open it again."
        case .incorrect:
            switch result.traceResult {
            case .direction?: return "Try the stroke in the other direction."
            case .strokeCount?: return "Check how many strokes the shape needs."
            case .order?: return "Try the strokes in a different order."
            case .dotsLast?: return "Add the dots last."
            case .headlineLast?: return "Draw the headline last."
            case .shape?: return "Follow the shape of the guide and try again."
            default: return "Try again."
            }
        }
    }

    private func submit(_ response: ScriptTeachingResponse) {
        guard let attempt, item.audio == nil || heardWord else { return }
        outcome = presentation.submit(attempt, response: response, assisted: assisted, cuePlayed: heardWord)
        saveError = outcome == nil
        if outcome?.outcome == .incorrect { self.attempt = presentation.open(item) }
    }
}

private struct ScriptTeachingUnavailable: View {
    let message: String
    init(_ message: String) { self.message = message }

    var body: some View {
        Label(message, systemImage: "info.circle")
            .font(.callout)
            .foregroundStyle(Theme.textSecondary)
            .accessibilityIdentifier("script-teaching.unavailable")
    }
}
