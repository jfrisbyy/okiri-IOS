//
//  AssessmentView.swift
//  Okiri
//
//  The adaptive placement check — the front door that routes each new learner. It
//  draws frequency-banded recognition items, adapts up/down by answer, stops early
//  once confident (or bottoms out for a true beginner), and estimates vocab and
//  grammar separately. The results screen shows both scores and where the learner
//  is headed: straight to content, or Foundation first. Re-runnable from Profile.
//
//  Since redesign pass 2 the first run is reached from the placement choice
//  (`PlacementChoiceView`, "Take a placement test"), which passes `onLeave` so
//  the learner can go back to that choice. Dark glass styling; logic unchanged.
//

import SwiftUI

struct AssessmentView: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// Icon gutters grow with the type ratio so glyphs stay inside them at large
    /// text sizes (G1). Only used for the small 22–28 pt gutters: the body curve
    /// reaches ~3.1x at the largest accessibility sizes, which would make big
    /// chrome wider than the screen.
    @ScaledMetric(relativeTo: .body) private var typeScale: CGFloat = 1
    /// Clamped multiplier for icon tiles, matching `HomeView`/`ProfileView`.
    private var tile: CGFloat { Theme.chromeScale(typeScale) }
    /// Hero chrome follows the large-title curve (the curve the numbers inside
    /// them use) and is clamped so the disc never outgrows the narrowest phone.
    @ScaledMetric(relativeTo: .largeTitle) private var introDiscSize: CGFloat = 104
    @ScaledMetric(relativeTo: .largeTitle) private var ringSize: CGFloat = 130
    private var introDisc: CGFloat { min(introDiscSize, 160) }
    private var ring: CGFloat { min(ringSize, 200) }

    /// True on first launch (starts the record from zero); false when re-taking
    /// ("Recalibrate": the result blends with existing evidence, D8).
    let isFirstRun: Bool
    /// Leaves the check without placing. Set by the placement choice so a first
    /// run can go back to it; nil leaves through `dismiss` (a retake from Profile).
    var onLeave: (() -> Void)? = nil

    private enum Stage { case intro, quiz, results }

    @State private var stage: Stage = .intro
    /// Replaced with a content-backed bank in `beginQuiz` (the store is not
    /// available to a property initializer).
    @State private var engine = PlacementEngine(bank: [])
    @State private var current: AssessmentQuestion? = nil
    @State private var selected: String? = nil
    @State private var revealed = false
    @State private var result: PlacementResult? = nil
    /// VoiceOver focus moves to the explanation when an answer is checked, so
    /// the reason for the result is heard instead of having to be hunted for.
    @AccessibilityFocusState private var explanationFocused: Bool

    /// The check's fills (disc, ring, progress) and its accent: Okiri orange on
    /// the dark glass system; `accentText` is the AA-safe orange for text.
    private static let indigo = Theme.primaryGradient
    private static let accent = Theme.primary
    private static let accentText = Theme.primaryText

    private enum Layout {
        static let cardRadius: CGFloat = 24
        static let optionRadius: CGFloat = 22
    }

    /// Whether the learner can leave: always on a retake, and on a first run
    /// reached from the placement choice.
    private var canLeave: Bool { !isFirstRun || onLeave != nil }

    var body: some View {
        ZStack {
            AuraBackground()
            if store.canTakePlacementTest {
                switch stage {
                case .intro: introStage
                case .quiz: quizStage
                case .results: resultsStage
                }
            } else {
                VStack(spacing: Space.lg) {
                    Text("The level check is unavailable for this language.")
                        .foregroundStyle(Theme.text)
                        .multilineTextAlignment(.center)
                    primaryButton("Close") { leave() }
                }
                .padding(Space.xl)
            }
        }
    }

    // MARK: Intro

    private var introStage: some View {
        VStack(spacing: Space.lg) {
            if canLeave { topClose }
            Spacer()
            ZStack {
                Circle().fill(Self.indigo)
                    .frame(width: introDisc, height: introDisc)
                    .shadow(color: Theme.primary.opacity(0.4), radius: 24, y: 8)
                Image(systemName: "graduationcap.fill").scaledFont(44).foregroundStyle(.white)
            }
            .accessibilityHidden(true)
            Text(isFirstRun ? "Welcome! Let's find your level" : "Retake the level check")
                .scaledFont(30, weight: .heavy).tracking(-0.5).foregroundStyle(Theme.text).multilineTextAlignment(.center)
                .accessibilityAddTraits(.isHeader)
            Text(HomeCopy.placementIntro(isFirstRun: isFirstRun))   // firstrun-11-2
                .scaledFont(16).foregroundStyle(Theme.textSecondary).multilineTextAlignment(.center)
                .padding(.horizontal, 8)
            VStack(spacing: 10) {
                infoRow("dial.medium.fill", "Adapts as you answer — up to \(engineMax) questions, fewer if we can tell sooner")
                infoRow("textformat.abc", "Estimates vocabulary & grammar separately")
                if isFirstRun {
                    infoRow("signpost.right.fill", "Routes you to the right starting point")
                } else {
                    // firstrun-10-2: a slip is weighed against practice, never promised to lose to it.
                    infoRow("arrow.triangle.merge", "One slip is weighed against all the practice you've put in")
                    infoRow("plus.circle", "Anything you miss gets added to your lessons")
                }
            }
            .padding(Space.lg)
            .frame(maxWidth: .infinity)
            .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
            Spacer()
            primaryButton("Start") { beginQuiz() }
            if isFirstRun {
                Button { declareBeginner() } label: {
                    Text("I'm a complete beginner")
                        .scaledFont(14, weight: .semibold).foregroundStyle(Self.accentText)
                        .minimumHitTarget()
                }
                .accessibilityHint("Skips the questions and starts you from the very first words")
            }
        }
        .padding(Space.xl)
    }

    private func infoRow(_ icon: String, _ text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).scaledFont(18).foregroundStyle(Self.accentText)
                .frame(width: 28 * Theme.chromeScale(typeScale))
                .accessibilityHidden(true)
            Text(text).scaledFont(16).foregroundStyle(Theme.text)
                .fixedSize(horizontal: false, vertical: true)
            Spacer()
        }
        .accessibilityElement(children: .combine)
    }

    /// The staircase's bounds, read from the engine (never hard-coded in copy — D17).
    private var engineMin: Int { engine.minItems }
    private var engineMax: Int { engine.maxItems }

    // MARK: Quiz

    @ViewBuilder
    private var quizStage: some View {
        if let q = current {
            VStack(spacing: 0) {
                quizBar
                ScrollView {
                    VStack(alignment: .leading, spacing: Space.xl) {
                        HStack(spacing: 8) {
                            Pill(text: bandLabel(q.band), color: Self.accent)
                            Pill(text: q.category.label, color: q.category.color)
                            Spacer()
                        }
                        Text(q.prompt).scaledFont(22, weight: .bold).foregroundStyle(Theme.text)
                            .fixedSize(horizontal: false, vertical: true)
                        VStack(spacing: 10) {
                            ForEach(q.options, id: \.self) { option in optionRow(option, q: q) }
                        }
                        if revealed { explanation(q) }
                    }
                    .padding(Space.xl)
                    .id(q.id)
                    .transition(questionTransition)
                }
                bottomBar(q)
            }
            .onChange(of: revealed) { _, isRevealed in
                if isRevealed { explanationFocused = true }
            }
        } else {
            ProgressView().tint(Self.accent)
        }
    }

    /// Reduce Motion drops the large horizontal slide; the cross-fade stays so
    /// the change is still visible.
    private var questionTransition: AnyTransition {
        if reduceMotion { return .opacity }
        return .asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                           removal: .move(edge: .leading).combined(with: .opacity))
    }

    private var feedbackTransition: AnyTransition {
        reduceMotion ? .opacity : .move(edge: .bottom).combined(with: .opacity)
    }

    private var quizBar: some View {
        HStack(spacing: 12) {
            if canLeave {
                GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") { leave() }
                    .accessibilityHint("Leaves the placement check")
            }
            // The adaptive test has no fixed length: the bar fills toward the engine's
            // maximum as evidence accumulates, with a tick at its minimum (D17). Once
            // a category has bottomed out the staircase may stop BEFORE that minimum
            // (`PlacementEngine.next()` returns nil on a full bottom-out ahead of the
            // `minItems` guard), so the tick — and the "at least" it promises — is
            // withdrawn rather than left as a mark the bar can never reach.
            GeometryReader { geo in
                let fraction = min(1, Double(engine.asked.count) / Double(max(engineMax, 1)))
                let minFraction = Double(engineMin) / Double(max(engineMax, 1))
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.14)).frame(height: 10)
                    Capsule().fill(Self.indigo)
                        .frame(width: max(10, geo.size.width * fraction), height: 10)
                        .reducedMotionAnimation(.spring(response: 0.5, dampingFraction: 0.8), value: engine.asked.count)
                    if minimumStillApplies {
                        Rectangle().fill(Theme.background.opacity(0.9))
                            .frame(width: 2, height: 10)
                            .offset(x: geo.size.width * minFraction)
                    }
                }
                .frame(height: 10)
            }
            .frame(height: 10)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Placement progress")
            .accessibilityValue(minimumStillApplies
                                ? "Question \(questionNumber) of at most \(engineMax); at least \(engineMin)"
                                : "Question \(questionNumber) of at most \(engineMax)")
            Text("Q\(questionNumber)").scaledFont(13, weight: .semibold).foregroundStyle(Theme.textSecondary)
                .accessibilityHidden(true)
        }
        .padding(.horizontal, Space.xl).padding(.top, 16).padding(.bottom, 8)
    }

    /// The question number shown on the bar (the one on screen until it is checked).
    private var questionNumber: Int { engine.asked.count + (revealed ? 0 : 1) }

    /// Whether the "at least `engineMin` questions" floor is still true. A category
    /// that has bottomed out at the lowest band can end the test early, so the floor
    /// stops being a promise the moment one does.
    private var minimumStillApplies: Bool { engine.bottomedOutCategories.isEmpty }

    private func bandLabel(_ band: Int) -> String {
        switch band {
        case 1: return "Common"
        case 2: return "Frequent"
        case 3: return "Intermediate"
        default: return "Advanced"
        }
    }

    private func optionRow(_ option: String, q: AssessmentQuestion) -> some View {
        let isSelected = selected == option
        let isCorrect = option == q.correctAnswer
        let bg: Color = {
            guard revealed else { return isSelected ? Self.accent.opacity(0.18) : .clear }
            if isCorrect { return Theme.success.opacity(0.18) }
            if isSelected { return Theme.error.opacity(0.18) }
            return .clear
        }()
        let stroke: Color = {
            guard revealed else { return isSelected ? Self.accent : .clear }
            if isCorrect { return Theme.success }
            if isSelected { return Theme.error }
            return .clear
        }()
        let shape = RoundedRectangle(cornerRadius: Layout.optionRadius, style: .continuous)
        return Button {
            guard !revealed else { return }
            Haptics.tap(); selected = option
        } label: {
            HStack {
                Text(option).scaledFont(16, weight: .medium).foregroundStyle(Theme.text)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if revealed && isCorrect {
                    Image(systemName: "checkmark.circle.fill").foregroundStyle(Theme.success).accessibilityHidden(true)
                } else if revealed && isSelected {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(Theme.error).accessibilityHidden(true)
                }
            }
            .padding(Space.lg)
            .background(shape.fill(bg))
            .glassSurface(in: shape, interactive: !revealed)
            .overlay(shape.stroke(stroke, lineWidth: 1.5))
            .frame(minHeight: Theme.minimumHitTarget)
            .contentShape(shape)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(option)
        .accessibilityValue(revealed ? (isCorrect ? "Correct answer" : (isSelected ? "Your answer, incorrect" : "")) : (isSelected ? "Selected" : ""))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func explanation(_ q: AssessmentQuestion) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: selected == q.correctAnswer ? "checkmark.circle.fill" : "info.circle.fill")
                    .foregroundStyle(selected == q.correctAnswer ? Theme.success : Self.accentText)
                    .accessibilityHidden(true)
                Text(selected == q.correctAnswer ? "Correct!" : "Answer: \(q.correctAnswer)")
                    .scaledFont(15, weight: .semibold)
                    .foregroundStyle(selected == q.correctAnswer ? Theme.successText : Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !q.explanation.isEmpty {
                Text(q.explanation).scaledFont(14).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            // The item's own example, in French and English (firstrun-8-1). Almost
            // every placement item is a content probe, and those carry no authored
            // `explanation` — without this the reveal is a bare "Answer: la" and a
            // missed item teaches nothing.
            if !q.exampleSentence.isEmpty {
                VStack(alignment: .leading, spacing: 2) {
                    Text(q.exampleSentence).scaledFont(14, weight: .medium).foregroundStyle(Theme.text)
                        .fixedSize(horizontal: false, vertical: true)
                    if !q.exampleTranslation.isEmpty {
                        Text(q.exampleTranslation).scaledFont(13).foregroundStyle(Theme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous),
                      tint: selected == q.correctAnswer ? Theme.success : Self.accent)
        .accessibilityElement(children: .combine)
        .accessibilityFocused($explanationFocused)
        .transition(feedbackTransition)
    }

    private func bottomBar(_ q: AssessmentQuestion) -> some View {
        let title = revealed ? "Continue" : "Check"
        return primaryButton(title, enabled: selected != nil) {
            if revealed { advance() } else { check(q) }
        }
        .padding(Space.xl)
    }

    // MARK: Results

    @ViewBuilder
    private var resultsStage: some View {
        if let result {
            ScrollView {
                VStack(spacing: Space.lg) {
                    Spacer().frame(height: 30)
                    ZStack {
                        Circle().fill(Self.indigo)
                            .frame(width: ring, height: ring)
                            .shadow(color: Theme.primary.opacity(0.4), radius: 24, y: 8)
                        VStack(spacing: 0) {
                            Text(displayedLevel(result).rawValue).scaledFont(40, weight: .heavy).foregroundStyle(.white)
                                .lineLimit(1).minimumScaleFactor(0.6)
                            Text("placed at").scaledFont(13, weight: .semibold).foregroundStyle(.white.opacity(0.85))
                                .lineLimit(1).minimumScaleFactor(0.6)
                        }
                        .padding(.horizontal, 12)
                        .frame(maxWidth: ring)
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Placed at \(displayedLevel(result).rawValue)")
                    Text(headline(result)).scaledFont(28, weight: .heavy).tracking(-0.4).foregroundStyle(Theme.text)
                        .multilineTextAlignment(.center)
                    Text(blurb(result)).scaledFont(15).foregroundStyle(Theme.textSecondary).multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)

                    scoreCard(result)
                    routeCard(result)

                    primaryButton(entersFoundation(result) ? "Start building the basics" : "Start learning") { finish(result) }
                }
                .padding(Space.xl)
            }
        } else {
            ProgressView().tint(Self.accent)
        }
    }

    /// The two separate estimates — vocabulary coverage and grammar control.
    private func scoreCard(_ result: PlacementResult) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Your profile").scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                .accessibilityAddTraits(.isHeader)
            scoreRow("textformat", "Vocabulary", result.vocabBand, Self.accentText)
            scoreRow("curlybraces", "Grammar", result.grammarBand, Theme.secondary)
            // Nothing was asked (the "I'm a complete beginner" shortcut), so there
            // is no score to report — an invented "0/1" would read as a failed test.
            if result.askedCount > 0 {
                HStack(spacing: 12) {
                    Image(systemName: "checkmark.seal.fill").foregroundStyle(Theme.success)
                        .frame(width: 28 * Theme.chromeScale(typeScale))
                        .accessibilityHidden(true)
                    Text("Answered correctly").scaledFont(14).foregroundStyle(Theme.textSecondary)
                    Spacer()
                    Text("\(result.correctCount)/\(result.askedCount)")
                        .scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Answered correctly")
                .accessibilityValue("\(result.correctCount) of \(result.askedCount)")
            }
        }
        .padding(Space.lg).frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    private func scoreRow(_ icon: String, _ label: String, _ band: Int, _ tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 10) {
                Image(systemName: icon).scaledFont(14).foregroundStyle(tint)
                    .frame(width: 22 * Theme.chromeScale(typeScale))
                    .accessibilityHidden(true)
                Text(label).scaledFont(15, weight: .semibold).foregroundStyle(Theme.text)
                Spacer()
                // The words carry the meaning; the tinted bar only echoes them.
                Text(bandStrength(band)).scaledFont(12, weight: .semibold).foregroundStyle(tint)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.14)).frame(height: 8)
                    Capsule().fill(tint)
                        .frame(width: geo.size.width * CGFloat(Double(band) / 4.0), height: 8)
                }
            }
            .frame(height: 8)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(label) strength")
        .accessibilityValue(bandStrength(band))
    }

    private func bandStrength(_ band: Int) -> String {
        switch band {
        case 0: return "Just starting"
        case 1: return "Basics"
        case 2: return "Building"
        case 3: return "Solid"
        default: return "Strong"
        }
    }

    /// Whether the results screen should promise a Foundation start.
    ///
    /// "True beginner" routes to Foundation outright only on the FIRST run. A
    /// retake defers wholly to `store.willEnterFoundation(after:)`, which never
    /// promises a restart the app won't perform: a learner whose reading is
    /// already open stays open (`applyPlacement`'s retake branch only ever adds
    /// evidence — it never re-locks reading, resets coverage or reseeds
    /// Foundation), while a learner still behind the reading bar is routed by
    /// `isTrueBeginner` or the coverage gate, and Foundation is where they are.
    private func entersFoundation(_ result: PlacementResult) -> Bool {
        if isFirstRun && result.isTrueBeginner { return true }
        return store.willEnterFoundation(after: result)
    }

    /// Where the learner is headed — straight to content or Foundation first.
    private func routeCard(_ result: PlacementResult) -> some View {
        let foundation = entersFoundation(result)
        return HStack(spacing: 14) {
            Image(systemName: foundation ? "building.columns.fill" : "book.fill")
                .scaledFont(20).foregroundStyle(.white)
                .frame(width: 46 * tile, height: 46 * tile)
                .background(foundation ? Theme.secondary : Theme.success)
                .clipShape(.rect(cornerRadius: 13))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(foundation ? "Starting with Foundation" : "Straight to reading")
                    .scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
                    .fixedSize(horizontal: false, vertical: true)
                Text(foundation
                     ? "We'll build the core basics first, alongside real French matched to your level."
                     : "You're ready for real articles and videos at your level.")
                    .scaledFont(12).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(Space.lg).frame(maxWidth: .infinity, alignment: .leading)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    /// The level the results screen reports. A retake only ever ADDS evidence
    /// (AppStore.applyPlacement), so it shows the level the learner keeps — never
    /// a lower one than they walked in with.
    private func displayedLevel(_ result: PlacementResult) -> CEFRLevel {
        if isFirstRun { return result.estimatedLevel }
        return result.estimatedLevel.order >= store.assessedLevel.order
            ? result.estimatedLevel
            : store.assessedLevel
    }

    private func headline(_ result: PlacementResult) -> String {
        if isFirstRun && result.isTrueBeginner { return "Starting fresh" }
        switch displayedLevel(result) {
        case .A1: return "Just getting started"
        case .A2: return "Building your basics"
        case .B1: return "Solid intermediate"
        default: return "Advanced learner"
        }
    }

    /// The result's explanation; the copy lives in `HomeCopy` so it can only promise
    /// what the routing does (firstrun-11-2).
    private func blurb(_ result: PlacementResult) -> String {
        HomeCopy.placementBlurb(isFirstRun: isFirstRun, isTrueBeginner: result.isTrueBeginner,
                                leadingCategory: result.leadingCategory)
    }

    // MARK: Logic

    private func beginQuiz() {
        Haptics.select()
        engine = store.makePlacementTest()
        result = nil
        loadNext()
        withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) { stage = .quiz }
    }

    private func declareBeginner() {
        Haptics.select()
        engine = store.makePlacementTest()
        engine.declareBeginner()
        let r = engine.result()
        result = r
        withAnimation(Theme.motion(.spring(response: 0.45, dampingFraction: 0.85), reduceMotion: reduceMotion)) { stage = .results }
    }

    private func loadNext() {
        selected = nil
        revealed = false
        current = engine.next()
    }

    private func check(_ q: AssessmentQuestion) {
        guard let selected else { return }
        let correct = selected == q.correctAnswer
        guard store.recordPlacementAnswer(q, correct: correct, in: &engine) else { leave(); return }
        if correct { Haptics.success() }
        else { Haptics.error() }
        withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.8), reduceMotion: reduceMotion)) { revealed = true }
    }

    private func advance() {
        if let nextQ = engine.next() {
            withAnimation(Theme.motion(.spring(response: 0.4, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                current = nextQ
                selected = nil
                revealed = false
            }
        } else {
            result = engine.result()
            withAnimation(Theme.motion(.spring(response: 0.45, dampingFraction: 0.85), reduceMotion: reduceMotion)) { stage = .results }
        }
    }

    private func finish(_ result: PlacementResult) {
        Haptics.success()
        store.applyPlacementTest(result)
        dismiss()
    }

    // MARK: Shared bits

    private var topClose: some View {
        HStack {
            Spacer()
            GlassCircleButton(systemImage: "xmark", accessibilityLabel: "Close") { leave() }
                .accessibilityHint(onLeave != nil ? "Goes back to the placement choice" : "Leaves the placement check")
        }
    }

    /// Leave without placing: back to the placement choice, or dismiss a retake.
    private func leave() {
        if let onLeave { onLeave() } else { dismiss() }
    }

    private func primaryButton(_ title: String, enabled: Bool = true, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
        }
        .buttonStyle(.okiriPrimary)
        .disabled(!enabled)
    }
}
