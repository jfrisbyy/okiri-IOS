//
//  ConverseView.swift
//  Okiri
//
//  A live conversation with an AI French tutor. Pick a scenario (locked until
//  Speaking is open and the scenario is at your level), then start a call: type
//  or speak your lines, hear the tutor, reveal translations, ask for a hint.
//  The end-of-call recap lists every correction the tutor made ("What to fix"),
//  saved to the deck as the corrected line — never the learner's slip — and
//  lets you keep any tutor phrase.
//
//  The surface refuses to open a call it cannot hold: no AI key and no network
//  are explicit states with honest copy, and the microphone reports exactly
//  why it cannot be used (permission / no speech key / no input device).
//
//  Redesign (docs/redesign-spec.md, "Talk"): the scenario list is glass rows on
//  the aura background. A call is drawn in the native kit's "Live conversation"
//  look (design/native-kit/references/interaction/speaking.jpg): cream paper,
//  Kiri's mark and name with a quiet End in the header, the partner's line in
//  play in a soft green block, earlier lines as a thread, suggested replies as
//  outlined rows, paper captions / mute / hint buttons around a deep-green mic,
//  then the recap on paper. What the status line shows is `CallScreen`
//  (view-free, harness-tested).
//

import AVFoundation
import Combine
import Foundation
import SwiftUI
import UIKit

struct ConverseView: View {
    /// Closes Converse back to Home (UX-03), drawn in Converse's own header beside the
    /// title: the section's one way out, as in Read and My words.
    let onClose: () -> Void

    init(onClose: @escaping () -> Void) {
        self.onClose = onClose
    }

    @Environment(AppStore.self) private var store
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.talkCallAudio) private var audio
    @State private var active: ConverseCallOpening? = nil
    @State private var reachability = NetworkReachability.shared

    /// The partner's colours: Okiri orange into rose.
    private static let partnerGradient = LinearGradient(
        colors: [Theme.primaryGradientStart, Color(hex: "E11D48")],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )

    /// Design values for this screen (not engine constants).
    private enum Layout {
        static let gutter: CGFloat = 20
        static let titleSize: CGFloat = 32
        static let cardRadius: CGFloat = 24
        static let emojiWell: CGFloat = 56
    }

    /// The engine's one notion of level (theta → CEFR), not a local gap-count rule.
    private var userLevel: CEFRLevel { store.learnerLevel }
    private var speakingReadiness: ModalityReadiness { store.readiness(for: .speaking) }

    /// Why no call can start right now (E11), independent of the scenario.
    private var serviceFailure: TalkServiceFailure? {
        if audio?.isReplay == true { return nil }
        if !ConverseService.hasKey { return .noKey }
        if !reachability.isReachable { return .offline }
        return nil
    }

    /// A guest cannot reach the tutor (no session): the sign-in call to action stands in for the failure banner.
    private var guestAccess: GuestAccess { audio?.isReplay == true ? .open : store.guestAccess() }

    var body: some View {
        ZStack {
            AuraBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: Space.lg) {
                    titleRow
                    if store.activeLanguageCode != TargetLanguageConfig.french.code {
                        Text("These Talk scenarios are available in French.")
                            .scaledFont(16).foregroundStyle(Theme.textSecondary)
                    } else if guestAccess.asksToSignIn {
                        GuestSignInCard(feature: .kiri)
                    } else if let failure = serviceFailure {
                        serviceBanner(failure)
                    } else if !speakingReadiness.isOpen, audio?.isReplay != true {
                        readinessBanner
                    }
                    Text("Choose a scenario")
                        .scaledFont(20, weight: .semibold)
                        .foregroundStyle(Theme.text)
                        .accessibilityAddTraits(.isHeader)
                        .padding(.top, Space.sm)
                    LazyVStack(spacing: Space.md) {
                        ForEach(ConverseScenario.all) { scenario in
                            scenarioCard(scenario)
                        }
                    }
                }
                .padding(.horizontal, Layout.gutter).padding(.top, Space.sm).padding(.bottom, 48)
            }
            .scrollIndicators(.hidden)
        }
        .task { reachability.start() }
        .fullScreenCover(item: $active) { opening in
            ConverseCallView(opening: opening, accent: Theme.primary, gradient: Self.partnerGradient)
                .environment(store)
        }
    }

    private var titleRow: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: Space.xs) {
                Text("Talk")
                    .tracking(-0.5)
                    .scaledFont(Layout.titleSize, weight: .heavy)
                    .foregroundStyle(Theme.text)
                    .accessibilityAddTraits(.isHeader)
                Text("Live calls with your AI French tutor")
                    .scaledFont(16).foregroundStyle(Theme.textSecondary)
            }
            Spacer()
            SectionCloseButton(action: onClose)
        }
    }

    // MARK: Availability states (E11 / E26)

    private func serviceBanner(_ failure: TalkServiceFailure) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(spacing: Space.sm) {
                Image(systemName: failure == .offline ? "wifi.slash" : "exclamationmark.triangle.fill")
                    .scaledFont(13).foregroundStyle(Theme.warningText)
                    .accessibilityHidden(true)
                Text(failure.title).scaledFont(15, weight: .bold).foregroundStyle(Theme.text)
            }
            Text(failure == .noKey
                 ? "Live conversation needs the AI tutor, which isn't included in this build. Your saved phrases and lessons still work."
                 : "A call needs a connection to reach the tutor. \(failure.message)")
                .scaledFont(13).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
            if failure.isRetryable {
                Button {
                    Haptics.tap()
                    reachability.refresh()
                } label: {
                    Text("Try again").scaledFont(13, weight: .semibold).foregroundStyle(Theme.warningText)
                        .minimumHitTarget()
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous), tint: Theme.warning.opacity(0.3))
    }

    private var readinessBanner: some View {
        HStack(spacing: Space.md) {
            Image(systemName: "lock.fill").scaledFont(13).foregroundStyle(Theme.textSecondary)
                .accessibilityHidden(true)
            Text(ConverseLockReason.speakingNotReady.message)
                .scaledFont(13).foregroundStyle(Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Space.lg)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
    }

    // MARK: Scenario cards (E12)

    private func scenarioCard(_ scenario: ConverseScenario) -> some View {
        let lockReason = audio?.isReplay == true ? nil : ConverseScenarioGate.lockReason(
            required: scenario.requiredLevel, learner: userLevel, readiness: speakingReadiness
        )
        let unavailable = serviceFailure != nil || guestAccess.asksToSignIn || store.activeLanguageCode != TargetLanguageConfig.french.code
        let locked = lockReason != nil || unavailable
        return Button {
            guard !locked else { Haptics.tap(); return }
            Haptics.select()
            let id = UUID()
            let scope = store.speechCaptureScope(origin: .conversation(scenario.id), sessionID: id.uuidString)
            active = ConverseCallOpening(id: id, scenario: scenario, scope: scope, level: userLevel,
                                         liveConsent: PrivacyStore.shared.consents.aiConsent, audio: audio)
        } label: {
            scenarioCardLabel(scenario, lockReason: lockReason, unavailable: unavailable, locked: locked)
        }
        .buttonStyle(.plain)
        .pressable()
        .accessibilityLabel(locked ? "\(scenario.title), locked" : "\(scenario.title), start call")
        .accessibilityHint(lockReason?.message ?? scenario.description)
    }

    private func scenarioCardLabel(_ scenario: ConverseScenario, lockReason: ConverseLockReason?,
                                   unavailable: Bool, locked: Bool) -> some View {
        HStack(spacing: 14) {
            Text(scenario.emoji).font(.system(.title)).minimumScaleFactor(0.6)
                .frame(width: Layout.emojiWell, height: Layout.emojiWell)
                .background(Circle().fill(Self.partnerGradient).opacity(locked ? 0.35 : 0.9))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: Space.xs) {
                HStack(spacing: Space.sm) {
                    Text(scenario.title).scaledFont(17, weight: .semibold).foregroundStyle(Theme.text)
                    Pill(text: scenario.requiredLevel.rawValue, color: locked ? Theme.textMuted : Theme.primary)
                }
                Text(scenario.description).scaledFont(14).foregroundStyle(Theme.textSecondary)
                    .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 2).multilineTextAlignment(.leading)
                if let lockReason, !unavailable {
                    Text(lockReason.message).scaledFont(12, weight: .semibold).foregroundStyle(Theme.textSecondary)
                }
            }
            Spacer(minLength: 0)
            Image(systemName: locked ? "lock.fill" : "phone.fill")
                .scaledFont(17, weight: .semibold)
                .foregroundStyle(locked ? Theme.textMuted : Color.white)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .glassSurface(in: Circle(), tint: locked ? nil : Theme.success)
                .accessibilityHidden(true)
        }
        .padding(14)
        .glassSurface(in: RoundedRectangle(cornerRadius: Layout.cardRadius, style: .continuous))
        .opacity(locked ? 0.7 : 1)
    }
}


/// Presents the same scoped conversation screen that Learn opens.
struct FeedTalkCallView: View {
    let item: FeedItem
    let onClose: () -> Void

    @Environment(AppStore.self) private var store
    @Environment(\.talkCallAudio) private var audio
    @State private var opening: ConverseCallOpening?

    static func scenario(for item: FeedItem) -> ConverseScenario? {
        guard let scene = item.scene, scene.mode == .talk else { return nil }
        return FeedScenes.tutorScenario(for: scene)
    }

    static func unavailability(for item: FeedItem, store: AppStore, audio: TalkCallAudio?) -> String? {
        guard let scenario = scenario(for: item), store.activeLanguageCode == TargetLanguageConfig.french.code else {
            return "This Talk scenario is unavailable for your current language."
        }
        if audio?.isReplay == true { return nil }
        if store.guestAccess(on: .card).asksToSignIn { return GuestAccessCopy.hint(.kiri) }
        guard RemoteConfigStore.shared.isOn(.kiriChat), ConverseService.hasKey || audio != nil else {
            return "Talk is unavailable in this build."
        }
        return ConverseScenarioGate.lockReason(required: scenario.requiredLevel, learner: store.learnerLevel,
                                                readiness: store.readiness(for: .speaking))?.message
    }

    /// A guest on a Talk post that could otherwise ring: the feature whose sign-in call to action picking up shows
    /// (`GuestCardGate`). Nil for a learner with a session, a replay, or a post that cannot open at all. The call
    /// itself stays closed to a guest (`unavailability`, `makeOpening`).
    static func signInFeature(for item: FeedItem, store: AppStore, audio: TalkCallAudio?) -> PaidFeature? {
        guard scenario(for: item) != nil, store.activeLanguageCode == TargetLanguageConfig.french.code,
              audio?.isReplay != true else { return nil }
        return GuestCardGate.signInFeature(for: item, access: store.guestAccess(on: .card))
    }

    /// The feed call's colours (the full-screen cover and the inline post share them).
    static let gradient = LinearGradient(colors: [Theme.feedForest, Theme.feedInk], startPoint: .top, endPoint: .bottom)

    /// The scoped call a feed Talk post opens, or nil when it cannot open (`unavailability`).
    fileprivate static func makeOpening(for item: FeedItem, store: AppStore,
                                        audio: TalkCallAudio?) -> ConverseCallOpening? {
        guard unavailability(for: item, store: store, audio: audio) == nil,
              let scenario = scenario(for: item) else { return nil }
        let id = UUID()
        let scope = store.speechCaptureScope(origin: .conversation(scenario.id), sessionID: id.uuidString)
        return ConverseCallOpening(id: id, scenario: scenario, scope: scope, level: store.learnerLevel,
                                   liveConsent: PrivacyStore.shared.consents.aiConsent, audio: audio,
                                   feedConceptID: item.scene?.conceptId)
    }

    var body: some View {
        Group {
            if let opening {
                ConverseCallView(opening: opening, accent: Theme.feedForest, gradient: Self.gradient)
            } else if let notice = Self.unavailability(for: item, store: store, audio: audio) {
                ContentUnavailableView {
                    Label("Call unavailable", systemImage: "phone.down")
                } description: {
                    Text(notice)
                } actions: {
                    Button("Close", action: onClose)
                }
            } else {
                ProgressView("Opening call")
            }
        }
        .task {
            guard opening == nil else { return }
            opening = Self.makeOpening(for: item, store: store, audio: audio)
        }
    }
}

// MARK: - Inline call (the feed's Talk post)

/// How a call held inside a feed post ended.
enum ConverseInlineOutcome {
    /// Back to the invitation: the learner never said anything, or the call could not stay open.
    case closed
    /// Ended after at least one reply; the recap was recorded exactly as the full-screen call records it.
    case saved(FeedTalkCallSummary)
}

/// What an ended inline call recorded, from the call's own state only.
struct FeedTalkCallSummary: Hashable {
    /// The learner's replies in the call.
    let replies: Int
    /// Tutor corrections the store added to My words on leaving.
    let correctionsSaved: Int
    /// Tutor corrections that were already in My words.
    let correctionsAlreadySaved: Int
}

/// The call drawn in a feed post rather than presented: where it sits, whether its post is the
/// settled current page, and how it hands its end back to the post (never through `dismiss()`).
private struct ConverseInlineCall {
    let insets: FeedChromeInsets
    let isActive: Bool
    let onEnded: (ConverseInlineOutcome) -> Void
}

/// The feed's Talk post, picked up: the same scoped call `FeedTalkCallView` opens, drawn in the
/// post on its call ground. Scrolling away, leaving the screen or End all end it the way the
/// full-screen call's leave does; the post then shows what was saved.
struct FeedInlineTalkCall: View {
    let item: FeedItem
    let insets: FeedChromeInsets
    let isActive: Bool
    let onEnded: (ConverseInlineOutcome) -> Void

    @Environment(AppStore.self) private var store
    @Environment(\.talkCallAudio) private var audio
    @State private var opening: ConverseCallOpening?

    var body: some View {
        Group {
            if let opening {
                ConverseCallView(opening: opening, accent: Theme.feedForest, gradient: FeedTalkCallView.gradient,
                                 inline: ConverseInlineCall(insets: insets, isActive: isActive, onEnded: onEnded))
            } else {
                ProgressView()
                    .tint(.white)
                    .accessibilityLabel("Opening call")
            }
        }
        .task {
            guard opening == nil else { return }
            guard isActive, let made = FeedTalkCallView.makeOpening(for: item, store: store, audio: audio) else {
                onEnded(.closed)
                return
            }
            opening = made
        }
    }
}

// MARK: - Call screen

private struct ConverseCallOpening: Identifiable {
    let id: UUID
    let scenario: ConverseScenario
    let scope: SpeechCaptureScope
    let level: CEFRLevel
    let liveConsent: ConsentRecord?
    let audio: TalkCallAudio?
    var feedConceptID: String? = nil
}

private struct ConverseCallView: View {
    let opening: ConverseCallOpening
    private var scenario: ConverseScenario { opening.scenario }
    let accent: Color
    let gradient: LinearGradient
    /// Set when the call is drawn inside a feed post instead of presented full screen.
    var inline: ConverseInlineCall? = nil

    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @Environment(AppStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// The app leaving the foreground stops microphone capture (no background
    /// audio mode), so the recording has to stop with it (talkmedia-4-3).
    @Environment(\.scenePhase) private var scenePhase
    /// The orb and the call buttons are chrome: they grow with the text size, capped.
    @ScaledMetric(relativeTo: .title) private var chromeScaleRaw: CGFloat = 1

    private var currentScope: SpeechCaptureScope {
        store.speechCaptureScope(origin: opening.scope.origin, sessionID: opening.scope.sessionID)
    }

    @State private var live: TalkLiveSession?
    @State private var joinTask: Task<Void, Never>?
    @State private var listenTask: Task<Void, Never>?
    @State private var hintTask: Task<Void, Never>?
    @State private var started = false
    @State private var captureTicket: TalkLiveTicket?
    @State private var elapsed = 0
    @State private var ended = false
    @State private var transcript: [ChatTurn] = []
    @State private var revealed: Set<UUID> = []
    @State private var draft = ""
    @State private var tutorThinking = false
    @State private var creditedTurns: Set<UUID> = []
    @State private var hintLoading = false
    @State private var hintNotice: String? = nil
    /// A tutor suggestion held back because the learner had already typed
    /// something: it is offered with an explicit "Use this" instead of silently
    /// replacing their French (talkmedia-2-2).
    @State private var hintSuggestion: String? = nil
    @State private var turnFailure: TalkServiceFailure? = nil
    @State private var micNotice: String? = nil
    /// Shown when the system took the microphone mid-turn. It is separate from
    /// `micNotice` because the interrupted fragment is usually sent straight
    /// away, and `send()` clears `micNotice` — this notice has to outlive that
    /// send so the learner is told their turn was cut short (talkmedia-4-3).
    @State private var interruptionNotice: String? = nil
    /// The interruption notice waiting to be attached to the turn the fragment
    /// is about to become; `send()` promotes it to `interruptionNotice`.
    @State private var pendingInterruptionNotice: String? = nil
    /// Note shown when a dictation was added to a reply the learner had typed
    /// (talkmedia-3-3) — informational, not a microphone failure.
    @State private var dictationNotice: String? = nil
    @State private var showSettingsAlert = false
    @State private var savedTutorIds: Set<UUID> = []
    @State private var savedCorrectionIds: Set<UUID> = []
    @State private var duplicateCorrectionIds: Set<UUID> = []
    @State private var recapRecorded = false
    @State private var timer: Timer? = nil
    @State private var replyTask: Task<Void, Never>? = nil
    @State private var replyTicket: TalkLiveTicket?
    /// The spoken reply being transcribed. Held so ending or leaving the call can
    /// cancel it: a transcript that landed after End was sent as a turn, the tutor
    /// answered and spoke over the recap (or over Home), and its correction showed
    /// under "What to fix" without ever reaching the deck (talkmedia-11-4).
    @State private var transcribeTask: Task<Void, Never>? = nil
    @State private var recorder = VoiceRecorder()
    @FocusState private var inputFocused: Bool
    /// Captions on: the conversation shows as chat bubbles under the orb. Off:
    /// the orb fills the screen and the learner listens.
    @State private var showCaptions = true
    /// The tutor's lines are not read aloud on their own while muted; tapping a
    /// line's speaker still plays it.
    @State private var tutorMuted = false
    /// AS-2: the reply the learner long-pressed to report.
    @State private var reportReply: ChatTurn? = nil
    /// Inline: the post was told how the call ended (it is told once).
    @State private var inlineExited = false
    /// Inline: the learner asked for the text field ("Type instead").
    @State private var inlineTyping = false

    /// Design values for the call screen (not engine constants).
    private enum Layout {
        static let gutter: CGFloat = KitMetrics.pageMargin
        static let partnerMark: CGFloat = 44
        static let quietMark: CGFloat = 96
        static let partnerRadius: CGFloat = 22
        static let partnerPadding: CGFloat = 19
        static let statusDot: CGFloat = 7
        static let typingDot: CGFloat = 5
        static let replyRadius: CGFloat = 14
        static let fieldRadius: CGFloat = 22
        static let noticeRadius: CGFloat = 12
        static let suggestionRadius: CGFloat = 10
        static let suggestionHeight: CGFloat = 48
        static let micSize: CGFloat = 72
        static let ringLine: CGFloat = 4
        static let sendSize: CGFloat = 44
        static let threadInset: CGFloat = 40
        static let recapMark: CGFloat = 56
        static let disabledOpacity: Double = 0.45
        /// Inline (in a feed post): Kiri's mark, the partner card and its line.
        static let inlineMark: CGFloat = 36
        static let inlineCardPadding: CGFloat = 20
        static let inlineCardRadius: CGFloat = 20
        static let inlineCardNotch: CGFloat = 4
        static let inlineLineSize: CGFloat = 32
        static let inlineLineCompact: CGFloat = 24
    }

    /// The partner on the call: the same caller the feed's incoming Talk call names.
    private static let partnerName = "Kiri"
    private static let partnerMonogram = "k"
    /// The scroll anchor of the partner's block (the bottom of the conversation).
    private static let partnerAnchor = "partner"

    /// Talk scenarios are French-only: the list and the feed entry refuse any other language.
    private var languageName: String { TargetLanguageConfig.french.displayName }

    private var chromeScale: CGFloat { Theme.chromeScale(chromeScaleRaw) }

    private var orbState: CallScreen.OrbState {
        CallScreen.orbState(isRecording: recorder.isRecording, isTranscribing: recorder.isTranscribing,
                            tutorThinking: tutorThinking, tutorSpeaking: NaturalVoice.shared.isSpeaking)
    }

    private var statusLine: String { CallScreen.statusLine(orbState, elapsedSeconds: elapsed) }

    var body: some View {
        presentation
        .onAppear { appear() }
        .onDisappear {
            leaveInlineCall()
            teardown()
        }
        .onChange(of: currentScope) { _, scope in
            if scope != opening.scope {
                teardown(keepRecap: false)
                exitCall(.closed)
            }
        }
        // Inline: the post stopped being the feed's settled current page (scrolled away).
        .onChange(of: inline?.isActive) { _, active in
            if active == false { leaveInlineCall() }
        }
        .onChange(of: opening.audio.flatMap(authorizedLiveScope)) { _, _ in reconcileLiveScope() }
        .onReceive(NotificationCenter.default.publisher(for: UserDefaults.didChangeNotification)) { _ in
            reconcileLiveScope()
        }
        .onChange(of: live?.phase) { _, phase in
            if let captureTicket, phase != .connected(captureTicket) { cancelListening() }
            if let replyTicket, phase != .connected(replyTicket) { interruptLiveReply(replyTicket) }
        }
        .onChange(of: recorder.stoppedAtCap) { _, stopped in
            if stopped { finishListening() }
        }
        .onChange(of: recorder.interruptedSeconds) { _, seconds in
            handleInterruption(seconds)
        }
        // Only a real backgrounding stops capture. `.inactive` also arrives for a
        // Control Centre pull-down, the app switcher preview, and losing focus on
        // iPad — none of which stop the recorder — so treating it as an
        // interruption would cut a reply short and grade the fragment
        // (talkmedia-8-2). Calls and Siri are covered by
        // `AVAudioSession.interruptionNotification`, which the recorder observes.
        .onChange(of: scenePhase) { _, phase in
            if phase == .background {
                if let live {
                    cancelListening()
                    live.suspend(.backgrounded)
                } else {
                    recorder.noteInterrupted()
                }
            } else if phase == .active {
                live?.resume(.backgrounded)
            }
        }
        .alert(MicAvailability.permissionDenied.title, isPresented: $showSettingsAlert) {
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
            }
            Button("Not now", role: .cancel) {}
        } message: {
            Text(MicAvailability.permissionDenied.message(typedAlternative: "type your reply here"))
        }
        .sheet(item: $reportReply) { turn in
            AIReportSheet(language: store.activeLanguageCode, surface: .inCharacter, reply: turn.french)
        }
    }

    /// Full screen: the call and its recap on paper. Inline: the call in the feed post.
    @ViewBuilder
    private var presentation: some View {
        if let inline {
            inlinePage(inline)
        } else {
            callPage
        }
    }

    /// The call and its recap on cream paper. The light scheme is forced on this content only, so
    /// the text field and progress views draw for paper; the alert and the report sheet are
    /// attached outside it and keep the app's own scheme.
    private var callPage: some View {
        ZStack {
            Theme.kitCream.ignoresSafeArea()
            if ended { reviewView } else { chatView }
        }
        .foregroundStyle(Theme.kitInk)
        .tint(Theme.kitForest)
        .environment(\.colorScheme, .light)
    }

    // MARK: Call

    private var chatView: some View {
        VStack(spacing: 0) {
            callHeader
            KitRule().padding(.horizontal, Layout.gutter)
            conversation
            inputBar
        }
    }

    /// Kiri's mark and name, the scene and language, and the End control (the call's hang-up).
    private var callHeader: some View {
        HStack(spacing: Space.sm) {
            leaveButton
            FeedCreatorMark(monogram: Self.partnerMonogram, size: Layout.partnerMark, tone: .paper)
            partnerTitle
            Spacer(minLength: 0)
            endButton
        }
        .padding(.trailing, Layout.gutter)
        .padding(.leading, Space.xs)
        .padding(.vertical, Space.sm)
    }

    /// Leaving is the same exit as ending the call (E10): the recap is shown and
    /// every tutor correction is saved — unless the learner never said anything,
    /// when there is nothing to recap.
    private var leaveButton: some View {
        Button { Haptics.tap(); leaveCall() } label: {
            Image(systemName: "chevron.down")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Theme.kitInk)
                .frame(width: Theme.minimumHitTarget, height: Theme.minimumHitTarget)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Leave conversation")
    }

    private var partnerTitle: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(Self.partnerName)
                .kitSans(17, weight: .semibold, tight: true)
                .foregroundStyle(Theme.kitInk)
                .lineLimit(1)
            HStack(spacing: 4) {
                Text("\(scenario.titleFrench) · \(languageName)")
                    .lineLimit(1)
                Text("· \(scenario.requiredLevel.rawValue)")
                    .accessibilityLabel("Level \(scenario.requiredLevel.rawValue)")
            }
            .kitSans(12)
            .foregroundStyle(Theme.kitSoft)
            .minimumScaleFactor(0.8)
        }
        .accessibilityElement(children: .combine)
    }

    private var endButton: some View {
        Button { Haptics.select(); endCall() } label: {
            HStack(spacing: 6) {
                Image(systemName: "phone.down")
                    .font(.system(size: 13, weight: .semibold))
                    .accessibilityHidden(true)
                Text("End")
                    .kitSans(15, weight: .semibold)
            }
            .foregroundStyle(Theme.kitAmberText)
            .padding(.horizontal, Space.xs)
            .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("End call and see recap")
    }

    /// The conversation: earlier lines as a thread, then the partner's block with the line
    /// in play. Each line shows once — the block holds the partner's line only while it is
    /// the last turn — and the view follows the newest turn.
    private var conversation: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: Space.lg) {
                    if showCaptions {
                        ForEach(threadTurns) { turn in
                            threadLine(turn).id(turn.id)
                        }
                    }
                    partnerBlock.id(Self.partnerAnchor)
                }
                .padding(.horizontal, Layout.gutter).padding(.top, Space.lg).padding(.bottom, Space.sm)
            }
            .scrollIndicators(.hidden)
            .onChange(of: transcript.count) { _, _ in scrollToEnd(proxy) }
            .onChange(of: tutorThinking) { _, _ in scrollToEnd(proxy) }
            .onAppear { scrollToEnd(proxy) }
        }
    }

    /// The partner's line in the block: the last turn, while it is the partner's.
    private var currentPartnerTurn: ChatTurn? {
        guard let last = transcript.last, last.role == .tutor else { return nil }
        return last
    }

    /// Every other turn, in order.
    private var threadTurns: [ChatTurn] {
        guard let current = currentPartnerTurn else { return transcript }
        return transcript.filter { $0.id != current.id }
    }

    private var lastReplyID: UUID? { transcript.last(where: { $0.role == .user })?.id }

    // MARK: Partner block

    /// The soft green block: what the partner is doing, and their line in play. With
    /// captions off it holds only the status and Kiri's mark, and the learner listens.
    private var partnerBlock: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            partnerStatusRow
            if showCaptions {
                if let turn = currentPartnerTurn { partnerLine(turn) }
            } else {
                FeedCreatorMark(monogram: Self.partnerMonogram, size: Layout.quietMark * chromeScale, tone: .paper)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, Space.lg)
            }
        }
        .padding(Layout.partnerPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitMint, in: RoundedRectangle(cornerRadius: Layout.partnerRadius, style: .continuous))
    }

    private var partnerStatusRow: some View {
        HStack(spacing: Space.sm) {
            HStack(spacing: Space.sm) {
                Circle().fill(Theme.kitMoss)
                    .frame(width: Layout.statusDot, height: Layout.statusDot)
                Text(statusLine)
                    .kitSans(12, weight: .semibold)
                    .foregroundStyle(Theme.kitForest)
                    .monospacedDigit()
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Your tutor")
            .accessibilityValue(statusLine)
            if tutorThinking { typingIndicator }
        }
    }

    private var typingIndicator: some View {
        HStack(spacing: 4) {
            ForEach(0..<3) { i in
                Circle().fill(Theme.kitMoss).frame(width: Layout.typingDot, height: Layout.typingDot)
                    .opacity(0.5)
                    .reducedMotionAnimation(.easeInOut(duration: 0.6).repeatForever().delay(Double(i) * 0.18), value: tutorThinking)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Tutor is replying")
    }

    private func partnerLine(_ turn: ChatTurn) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(turn.french)
                .kitDisplay(28)
                .foregroundStyle(Theme.kitForest)
                .fixedSize(horizontal: false, vertical: true)
            if revealed.contains(turn.id), !turn.english.isEmpty {
                Text(turn.english)
                    .kitSans(15)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            lineActions(turn)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contextMenu { reportMenu(turn) }
        .transition(lineTransition(isTutor: true))
    }

    // MARK: Thread

    @ViewBuilder
    private func threadLine(_ turn: ChatTurn) -> some View {
        switch turn.role {
        case .tutor: partnerThreadLine(turn)
        case .user: learnerThreadLine(turn)
        }
    }

    private func partnerThreadLine(_ turn: ChatTurn) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(Self.partnerName)
                .kitSans(11, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
            Text(turn.french)
                .kitDisplay(20)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            if revealed.contains(turn.id), !turn.english.isEmpty {
                Text(turn.english)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            lineActions(turn)
        }
        .padding(.trailing, Layout.threadInset)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contextMenu { reportMenu(turn) }
        .transition(lineTransition(isTutor: true))
    }

    private func learnerThreadLine(_ turn: ChatTurn) -> some View {
        VStack(alignment: .trailing, spacing: Space.xs) {
            if turn.id == lastReplyID {
                Text("Your last reply")
                    .kitSans(11, weight: .semibold)
                    .foregroundStyle(Theme.kitSoft)
            }
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(turn.french)
                    .kitSans(16)
                    .foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
                if revealed.contains(turn.id), !turn.english.isEmpty {
                    Text(turn.english)
                        .kitSans(14)
                        .foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
                lineActions(turn)
            }
            .padding(.horizontal, 14).padding(.top, Space.md).padding(.bottom, 2)
            .background(Theme.kitSelectedFill,
                        in: RoundedRectangle(cornerRadius: Layout.replyRadius, style: .continuous))
        }
        .padding(.leading, Layout.threadInset)
        .frame(maxWidth: .infinity, alignment: .trailing)
        .transition(lineTransition(isTutor: false))
    }

    /// A line's quiet actions: hear it again, and the English when it has one.
    private func lineActions(_ turn: ChatTurn) -> some View {
        let isTutor = turn.role == .tutor
        let isRevealed = revealed.contains(turn.id)
        return HStack(spacing: Space.lg) {
            Button {
                Haptics.tap()
                speak(turn.french, voice: isTutor ? .female : .male, surface: isTutor ? .kiriReply : .personal)
            } label: {
                quietActionLabel(systemImage: "speaker.wave.2.fill", text: "Hear it")
            }
            .buttonStyle(.plain)
            // Playback would end a reply being recorded (talkmedia-10-8).
            .disabled(recorder.isRecording)
            .accessibilityLabel("Hear this line")
            if !turn.english.isEmpty {
                Button {
                    Haptics.tap()
                    if isRevealed { revealed.remove(turn.id) } else { revealed.insert(turn.id) }
                } label: {
                    quietActionLabel(systemImage: "character.bubble", text: isRevealed ? "Hide" : "Translate")
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isRevealed ? "Hide the English translation" : "Show the English translation")
            }
        }
    }

    private func quietActionLabel(systemImage: String, text: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: systemImage)
                .font(.system(size: 12, weight: .semibold))
                .accessibilityHidden(true)
            Text(text)
                .kitSans(13, weight: .semibold)
        }
        .foregroundStyle(Theme.kitForest)
        .minimumHitTarget()
    }

    /// AS-2: "Report this reply" on the AI's lines.
    @ViewBuilder
    private func reportMenu(_ turn: ChatTurn) -> some View {
        if turn.role == .tutor, opening.audio?.isReplay != true {
            AIReportMenuItem { reportReply = turn }
        }
    }

    private func lineTransition(isTutor: Bool) -> AnyTransition {
        if reduceMotion { return AnyTransition.opacity }
        return AnyTransition.move(edge: isTutor ? .leading : .trailing).combined(with: .opacity)
    }

    // MARK: Input bar

    private var micState: MicAvailability {
        if opening.audio?.isReplay == true {
            return connectedTicket != nil ? .ready : .transcriptionUnavailable
        }
        if connectedTicket != nil {
            return .resolve(hasTranscriptionKey: true,
                            inputAvailable: AVAudioSession.sharedInstance().isInputAvailable,
                            permissionDenied: AVAudioApplication.shared.recordPermission == .denied)
        }
        return recorder.availability
    }

    private var connectedTicket: TalkLiveTicket? {
        if case .connected(let ticket) = live?.phase { return ticket }
        return nil
    }

    /// A guest's call cannot reach the tutor or the recogniser (no session); a replay needs neither.
    private var guestAccess: GuestAccess { opening.audio?.isReplay == true ? .open : store.guestAccess() }

    private var inputBar: some View {
        VStack(spacing: Space.sm) {
            if let failure = turnFailure {
                if failure == .noKey, guestAccess.asksToSignIn {
                    GuestSignInCard(feature: .kiri)
                } else {
                    turnFailureBanner(failure)
                }
            }
            if let correction = lastCorrection { correctionBanner(correction) }
            hintRow
            liveRouteStatus
            if let micNotice { noticeRow(icon: "mic.slash", text: micNotice, color: Theme.kitAmberText) }
            if let interruptionNotice {
                noticeRow(icon: "exclamationmark.bubble", text: interruptionNotice, color: Theme.kitAmberText)
            }
            if let dictationNotice { noticeRow(icon: "text.append", text: dictationNotice, color: Theme.kitForest) }
            replyRow
            micStatusRow
            controlRow
        }
        .padding(.horizontal, Layout.gutter).padding(.top, Space.sm).padding(.bottom, Space.md)
    }

    @ViewBuilder
    private var liveRouteStatus: some View {
        if let live {
            switch live.phase {
            case .joining:
                ProgressView("Connecting live audio…")
                    .controlSize(.small)
                    .foregroundStyle(Theme.kitSoft)
            case .fallback(let reason):
                reconnectNotice(reason.message, canReconnect: live.permitsReconnect)
            case .connected:
                Button(opening.audio?.isReplay == true ? "Type your reply" : "Use push-to-talk or type") {
                    cancelListening()
                    live.useFallback()
                    inputFocused = true
                }
                .buttonStyle(KitOutlineButtonStyle(tint: Theme.kitTeal))
            case .idle, .ended:
                EmptyView()
            }
        }
    }

    private var reconnectBlocked: Bool {
        recorder.isRecording || recorder.isStarting || recorder.isTranscribing
    }

    private func reconnectNotice(_ message: String, canReconnect: Bool) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            Text(message)
                .kitSans(13)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
            if canReconnect {
                Button("Reconnect live audio", action: connectLive)
                    .buttonStyle(KitOutlineButtonStyle())
                    .disabled(reconnectBlocked)
                    .opacity(reconnectBlocked ? Layout.disabledOpacity : 1)
            }
        }
        .callNoticeSurface(radius: Layout.noticeRadius)
    }

    private var replyRow: some View {
        HStack(alignment: .bottom, spacing: Space.sm) {
            replyField
            sendButton()
        }
    }

    private var replyField: some View {
        TextField("Reply in French…", text: $draft, axis: .vertical)
            .kitSans(17)
            .lineLimit(1...4)
            .foregroundStyle(Theme.kitInk)
            .focused($inputFocused)
            .submitLabel(.send)
            .onSubmit(send)
            .padding(.horizontal, Space.lg).padding(.vertical, 10)
            .frame(minHeight: Theme.minimumHitTarget)
            .background(Theme.kitMenuPaper,
                        in: RoundedRectangle(cornerRadius: Layout.fieldRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.fieldRadius, style: .continuous)
                .strokeBorder(Theme.kitBorder, lineWidth: 1))
            .accessibilityLabel("Your reply in French")
    }

    private func sendButton(fill: Color = Theme.kitForest, glyph: Color = Theme.kitCream) -> some View {
        Button { send() } label: {
            Image(systemName: "arrow.up")
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(glyph)
                .frame(width: Layout.sendSize, height: Layout.sendSize)
                .background(fill, in: Circle())
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .disabled(!canSend)
        .opacity(canSend ? 1 : Layout.disabledOpacity)
        .accessibilityLabel("Send reply")
    }

    /// The call's controls: captions, mute, the mic, and a hint. The hang-up is
    /// the End control in the header.
    private var controlRow: some View {
        VStack(spacing: Space.xs) {
            HStack(alignment: .center, spacing: Space.xl) {
                captionsButton
                muteButton
                micControl
                hintButton
            }
            micCaption
        }
        .frame(maxWidth: .infinity)
    }

    private var captionsButton: some View {
        CallPaperCircleButton(systemImage: showCaptions ? "captions.bubble.fill" : "captions.bubble",
                              accessibilityLabel: showCaptions ? "Hide captions" : "Show captions",
                              isOn: showCaptions) {
            Haptics.tap()
            withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
                showCaptions.toggle()
            }
        }
    }

    private var muteButton: some View {
        CallPaperCircleButton(systemImage: tutorMuted ? "speaker.slash.fill" : "speaker.wave.2.fill",
                              accessibilityLabel: tutorMuted ? "Unmute the tutor's voice" : "Mute the tutor's voice",
                              isOn: tutorMuted) {
            Haptics.tap()
            tutorMuted.toggle()
            if tutorMuted {
                NaturalVoice.shared.stop()
                if let ticket = connectedTicket { opening.audio?.interruptReply?(ticket) }
            }
        }
    }

    private var hintButton: some View {
        CallPaperCircleButton(systemImage: hintLoading ? "hourglass" : "lightbulb.fill",
                              accessibilityLabel: hintLoading ? "Fetching a hint" : "Suggest what to say",
                              isOn: false) {
            Haptics.tap(); requestHint()
        }
        .disabled(hintLoading || tutorThinking)
    }

    /// The mic: shown only when voice input can work (E14); the status row
    /// says why when it can't. While recording, a ring counts the cap down.
    @ViewBuilder
    private var micControl: some View {
        if micState.isReady {
            Button { toggleListening() } label: {
                micFace(recording: recorder.isRecording, size: Layout.micSize * chromeScale)
            }
            .buttonStyle(.plain)
            .disabled(micDisabled)
            .opacity(micDisabled ? Layout.disabledOpacity : 1)
            .accessibilityLabel(micLabel)
        }
    }

    private var micDisabled: Bool {
        recorder.isStarting || recorder.isTranscribing || (tutorThinking && !canInterruptLiveReply) ||
            (live != nil && connectedTicket == nil && live?.permitsFallback != true)
    }

    private var micLabel: String {
        if recorder.isRecording { return "Stop recording" }
        return recorder.isTranscribing ? "Transcribing" : "Speak your reply"
    }

    private var micGlyph: String {
        if recorder.isTranscribing { return "hourglass" }
        return recorder.isRecording ? "stop.fill" : "mic.fill"
    }

    private func micFace(recording: Bool, size: CGFloat, idleFill: Color = Theme.kitForest,
                         idleGlyph: Color = Theme.kitCream) -> some View {
        ZStack {
            if recording {
                ProgressRing(fraction: SpeakScreen.remainingFraction(secondsLeft: recorder.secondsLeft,
                                                                     capSeconds: recorder.capSeconds),
                             lineWidth: Layout.ringLine, color: Theme.kitAmber)
                    .frame(width: size + Layout.ringLine * 3, height: size + Layout.ringLine * 3)
            }
            Image(systemName: micGlyph)
                .font(.system(size: size * 0.36, weight: .bold))
                .foregroundStyle(recording ? Theme.kitCream : idleGlyph)
                .frame(width: size, height: size)
                .background(recording ? Theme.kitAmber : idleFill, in: Circle())
        }
        .contentShape(Circle())
    }

    /// The mic's caption, the same words as its accessibility label (so hidden from VoiceOver).
    @ViewBuilder
    private var micCaption: some View {
        if micState.isReady {
            Text(micLabel)
                .kitSans(13, weight: .semibold)
                .foregroundStyle(Theme.kitInk)
                .accessibilityHidden(true)
        }
    }

    /// One honest line about the microphone (E14): the countdown while
    /// recording, otherwise why voice input is unavailable — with the Settings
    /// link when that is the fix.
    @ViewBuilder
    private var micStatusRow: some View {
        if recorder.isRecording {
            HStack(spacing: 6) {
                Image(systemName: "waveform").scaledFont(11).foregroundStyle(Theme.kitAmberText)
                    .accessibilityHidden(true)
                Text("Listening… \(SpeakRecordingCap.countdown(secondsLeft: recorder.secondsLeft)) left, tap stop when done")
                    .kitSans(12, weight: .medium).foregroundStyle(Theme.kitSoft)
            }
        } else if recorder.isTranscribing {
            HStack(spacing: 6) {
                ProgressView().controlSize(.mini).accessibilityHidden(true)
                Text("Transcribing what you said…").kitSans(12).foregroundStyle(Theme.kitSoft)
            }
        } else if !micState.isReady {
            micUnavailableNotice
        }
    }

    private var micUnavailableNotice: some View {
        HStack(alignment: .center, spacing: Space.sm) {
            Image(systemName: "mic.slash.fill").scaledFont(13).foregroundStyle(Theme.kitSoft)
                .accessibilityHidden(true)
            Text(micState.message(typedAlternative: "type your reply"))
                .kitSans(13).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
            if micState.canOpenSettings {
                Button {
                    Haptics.tap()
                    if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
                } label: {
                    Text("Open Settings").kitSans(13, weight: .semibold).foregroundStyle(Theme.kitTeal)
                        .minimumHitTarget()
                }
                .buttonStyle(.plain)
            }
        }
        .callNoticeSurface(radius: Layout.noticeRadius)
    }

    private func correctionBanner(_ turn: ChatTurn) -> some View {
        HStack(alignment: .top, spacing: Space.sm) {
            Image(systemName: "checkmark.bubble.fill").scaledFont(13).foregroundStyle(Theme.kitAmberText)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                if let corrected = turn.correctedFrench {
                    Text(corrected).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let note = turn.correction {
                    Text(note).kitSans(13).foregroundStyle(Theme.kitAmberText)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .callNoticeSurface(radius: Layout.noticeRadius)
    }

    private func turnFailureBanner(_ failure: TalkServiceFailure) -> some View {
        HStack(alignment: .top, spacing: Space.sm) {
            Image(systemName: failure == .offline ? "wifi.slash" : "exclamationmark.triangle.fill")
                .scaledFont(13).foregroundStyle(Theme.kitAmberText)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(failure.title).kitSans(15, weight: .semibold).foregroundStyle(Theme.kitInk)
                Text(failure.message).kitSans(13).foregroundStyle(Theme.kitInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if failure.isRetryable {
                Button("Retry") { Haptics.tap(); retryTurn() }
                    .buttonStyle(KitOutlineButtonStyle())
            }
        }
        .callNoticeSurface(radius: Layout.noticeRadius)
    }

    /// The hint line: the tutor's note, and — when the learner already had a
    /// reply in progress — the suggested line as a "Try a reply" row ("Use this")
    /// with "Keep mine". Nothing here ever overwrites the draft on its own (talkmedia-2-2).
    @ViewBuilder
    private var hintRow: some View {
        if hintNotice != nil || hintSuggestion != nil {
            VStack(alignment: .leading, spacing: Space.sm) {
                if hintSuggestion != nil {
                    Text("Try a reply")
                        .kitSans(12, weight: .medium)
                        .foregroundStyle(Theme.kitSoft)
                        .accessibilityAddTraits(.isHeader)
                }
                if let hintNotice {
                    Text(hintNotice).kitSans(13).foregroundStyle(Theme.kitSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let suggestion = hintSuggestion {
                    suggestionRow(suggestion)
                    Button { Haptics.tap(); dismissHint() } label: {
                        Text("Keep mine").kitSans(13, weight: .semibold).foregroundStyle(Theme.kitTeal)
                            .minimumHitTarget()
                    }
                    .buttonStyle(.plain)
                    .accessibilityHint("Dismisses the suggestion and keeps your reply")
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    /// A suggested reply as a full-width outlined row; tapping it is "Use this".
    private func suggestionRow(_ suggestion: String) -> some View {
        Button { Haptics.tap(); useSuggestion(suggestion) } label: {
            HStack(spacing: Space.sm) {
                Text(suggestion)
                    .kitSans(15, weight: .semibold)
                    .foregroundStyle(Theme.kitInk)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                Image(systemName: "arrow.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Theme.kitSoft)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Space.lg).padding(.vertical, Space.sm)
            .frame(maxWidth: .infinity, minHeight: Layout.suggestionHeight, alignment: .leading)
            .background(Theme.kitMenuPaper,
                        in: RoundedRectangle(cornerRadius: Layout.suggestionRadius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Layout.suggestionRadius, style: .continuous)
                .strokeBorder(Theme.kitBorder, lineWidth: 1))
            .contentShape(RoundedRectangle(cornerRadius: Layout.suggestionRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Use this")
        .accessibilityValue(suggestion)
        .accessibilityHint("Replaces what you have typed with the suggested line")
    }

    private func noticeRow(icon: String, text: String, color: Color) -> some View {
        HStack(alignment: .top, spacing: Space.sm) {
            Image(systemName: icon).scaledFont(13).foregroundStyle(color)
                .accessibilityHidden(true)
            Text(text).kitSans(13).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .callNoticeSurface(radius: Layout.noticeRadius)
    }

    private var canSend: Bool { permitsInput && !draft.trimmingCharacters(in: .whitespaces).isEmpty && !tutorThinking }

    /// The latest tutor turn that fixed something (shown until the next reply).
    private var lastCorrection: ChatTurn? {
        guard let turn = transcript.last(where: { $0.role == .tutor }),
              turn.correctedFrench != nil || turn.correction != nil else { return nil }
        return turn
    }

    private func scrollToEnd(_ proxy: ScrollViewProxy) {
        withAnimation(Theme.motion(.easeOut(duration: 0.25), reduceMotion: reduceMotion)) {
            proxy.scrollTo(Self.partnerAnchor, anchor: .bottom)
        }
    }

    // MARK: Inline (in a feed post)

    /// The call inside a feed post, on the post's call ground: only the newest exchange, and no
    /// scroll view or anything else that takes vertical drags, so a swipe still pages the feed.
    private func inlinePage(_ inline: ConverseInlineCall) -> some View {
        VStack(alignment: .leading, spacing: Space.md) {
            inlineHeader
            Spacer(minLength: 0)
            inlineExchange
            Spacer(minLength: 0)
            inlineNotices
            if showsInlineField { inlineReplyRow }
            inlineControls
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(.horizontal, Layout.gutter)
        .padding(.top, inline.insets.top)
        .padding(.bottom, inline.insets.bottom)
        .tint(Theme.kitForest)
        .environment(\.colorScheme, .light)
    }

    /// Kiri's mark and name, the scene and language, what Kiri is doing with the time, and End.
    private var inlineHeader: some View {
        HStack(spacing: Space.sm) {
            FeedCreatorMark(monogram: Self.partnerMonogram, size: Layout.inlineMark, tone: .picture)
            inlineTitle
            Spacer(minLength: Space.xs)
            inlineEndButton
        }
    }

    private var inlineTitle: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(Self.partnerName)
                .kitSans(17, weight: .semibold, tight: true)
                .foregroundStyle(.white)
            Text("\(scenario.titleFrench) · \(languageName)")
                .kitSans(12)
                .foregroundStyle(.white.opacity(0.8))
            Text(statusLine)
                .kitSans(12, weight: .semibold)
                .monospacedDigit()
                .foregroundStyle(Theme.kitLime)
        }
        .lineLimit(1)
        .minimumScaleFactor(0.8)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("feed-talk-live")
    }

    /// Ends the call the way the chevron leaves it: corrections saved, unless nothing was said.
    private var inlineEndButton: some View {
        Button { Haptics.select(); leaveCall() } label: {
            HStack(spacing: 6) {
                Image(systemName: "phone.down.fill")
                    .font(.system(size: 13, weight: .semibold))
                    .accessibilityHidden(true)
                Text("End")
                    .kitSans(15, weight: .semibold)
            }
            .foregroundStyle(Theme.kitMenuPaper)
            .padding(.horizontal, Space.md)
            .frame(minWidth: Theme.minimumHitTarget, minHeight: Theme.minimumHitTarget)
            .background(Theme.kitAmber, in: Capsule())
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("End call")
        .accessibilityHint("Ends the call and saves the tutor's corrections")
        .accessibilityIdentifier("feed-talk-end")
    }

    /// Kiri's newest line, then the learner's last reply with its correction.
    private var inlineExchange: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            if let turn = transcript.last(where: { $0.role == .tutor }) {
                inlinePartnerCard(turn)
            }
            if let reply = transcript.last(where: { $0.role == .user }) {
                inlineReply(reply)
            }
        }
    }

    private func inlinePartnerCard(_ turn: ChatTurn) -> some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            HStack(spacing: Space.sm) {
                Text("\(Self.partnerName) says")
                    .kitSans(12)
                    .foregroundStyle(Theme.kitSoft)
                if tutorThinking { typingIndicator }
            }
            inlinePartnerText(turn)
            if revealed.contains(turn.id), !turn.english.isEmpty {
                Text(turn.english)
                    .kitSans(14)
                    .foregroundStyle(Theme.kitSoft)
                    .lineLimit(3)
                    .minimumScaleFactor(0.8)
            }
            lineActions(turn)
        }
        .padding(Layout.inlineCardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.kitMenuPaper, in: inlineCardShape)
        .contextMenu { reportMenu(turn) }
    }

    /// The line large when it fits, smaller and scaled when it does not (never a scroll view).
    private func inlinePartnerText(_ turn: ChatTurn) -> some View {
        ViewThatFits(in: .vertical) {
            Text(turn.french)
                .kitDisplay(Layout.inlineLineSize)
                .fixedSize(horizontal: false, vertical: true)
            Text(turn.french)
                .kitDisplay(Layout.inlineLineCompact)
                .lineLimit(5)
                .minimumScaleFactor(0.6)
        }
        .foregroundStyle(Theme.kitInk)
    }

    private var inlineCardShape: UnevenRoundedRectangle {
        UnevenRoundedRectangle(topLeadingRadius: Layout.inlineCardNotch, bottomLeadingRadius: Layout.inlineCardRadius,
                               bottomTrailingRadius: Layout.inlineCardRadius, topTrailingRadius: Layout.inlineCardRadius,
                               style: .continuous)
    }

    private func inlineReply(_ turn: ChatTurn) -> some View {
        VStack(alignment: .trailing, spacing: Space.xs) {
            Text(turn.french)
                .kitSans(15)
                .foregroundStyle(.white)
                .lineLimit(3)
                .minimumScaleFactor(0.8)
                .padding(.vertical, 10)
                .padding(.horizontal, 14)
                .background(Theme.kitMoss, in: RoundedRectangle(cornerRadius: Layout.replyRadius, style: .continuous))
                .accessibilityLabel("Your last reply: \(turn.french)")
            if let correction = inlineCorrection { inlineCorrectionLine(correction) }
        }
        .padding(.leading, Layout.threadInset)
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    /// The call's correction line (`lastCorrection`), shown under the reply it answers.
    private var inlineCorrection: ChatTurn? {
        guard let turn = lastCorrection,
              let at = transcript.lastIndex(where: { $0.id == turn.id }),
              let reply = transcript.lastIndex(where: { $0.role == .user }), at > reply else { return nil }
        return turn
    }

    private func inlineCorrectionLine(_ turn: ChatTurn) -> some View {
        VStack(alignment: .trailing, spacing: 2) {
            if let corrected = turn.correctedFrench {
                HStack(spacing: Space.xs) {
                    Image(systemName: "checkmark.bubble.fill")
                        .font(.system(size: 12, weight: .semibold))
                        .accessibilityHidden(true)
                    Text(corrected)
                        .kitSans(14, weight: .semibold)
                        .lineLimit(2)
                }
                .foregroundStyle(Theme.kitLime)
            }
            if let note = turn.correction {
                Text(note)
                    .kitSans(12)
                    .foregroundStyle(Theme.kitPeach)
                    .lineLimit(2)
            }
        }
        .multilineTextAlignment(.trailing)
        .minimumScaleFactor(0.8)
        .accessibilityElement(children: .combine)
    }

    /// The call's notices, each on the kit's sand block so it reads on the green ground.
    private var inlineNotices: some View {
        VStack(spacing: Space.xs) {
            if let failure = turnFailure {
                // A guest's reply was never sent (no session): say what signing in opens, in a post without a button.
                if failure == .noKey, guestAccess.asksToSignIn {
                    noticeRow(icon: "person.crop.circle.badge.plus", text: GuestAccessCopy.hint(.kiri), color: Theme.kitForest)
                } else {
                    turnFailureBanner(failure)
                }
            }
            if hintNotice != nil || hintSuggestion != nil {
                hintRow.callNoticeSurface(radius: Layout.noticeRadius)
            }
            inlineLiveRoute
            if let micNotice { noticeRow(icon: "mic.slash", text: micNotice, color: Theme.kitAmberText) }
            if let interruptionNotice {
                noticeRow(icon: "exclamationmark.bubble", text: interruptionNotice, color: Theme.kitAmberText)
            }
            if let dictationNotice { noticeRow(icon: "text.append", text: dictationNotice, color: Theme.kitForest) }
            inlineMicStatus
        }
    }

    @ViewBuilder
    private var inlineLiveRoute: some View {
        if liveRouteNeedsSurface {
            liveRouteStatus.callNoticeSurface(radius: Layout.noticeRadius)
        } else {
            liveRouteStatus
        }
    }

    /// Joining and the connected route's button are drawn bare on paper; the fallback is already a block.
    private var liveRouteNeedsSurface: Bool {
        switch live?.phase {
        case .joining?, .connected?: return true
        case .fallback?, .idle?, .ended?, nil: return false
        }
    }

    @ViewBuilder
    private var inlineMicStatus: some View {
        if recorder.isRecording || recorder.isTranscribing {
            micStatusRow.callNoticeSurface(radius: Layout.noticeRadius)
        } else {
            micStatusRow
        }
    }

    /// The field shows when the learner asks for it, while it holds or is about to take a reply,
    /// and whenever the microphone cannot be used.
    private var showsInlineField: Bool {
        inlineTyping || inputFocused || !draft.isEmpty || !micState.isReady
    }

    private var inlineReplyRow: some View {
        HStack(alignment: .bottom, spacing: Space.sm) {
            replyField
                .onAppear {
                    if inlineTyping { inputFocused = true }
                }
            sendButton(fill: Theme.kitLime, glyph: Theme.kitForest)
        }
    }

    /// Type instead, the mic, and a hint.
    private var inlineControls: some View {
        VStack(spacing: Space.xs) {
            HStack(alignment: .center, spacing: Space.xl) {
                typeInsteadButton
                inlineMicControl
                hintButton
            }
            inlineMicCaption
        }
        .frame(maxWidth: .infinity)
    }

    private var typeInsteadButton: some View {
        CallPaperCircleButton(systemImage: "keyboard",
                              accessibilityLabel: inlineTyping ? "Hide the text field" : "Type instead",
                              isOn: inlineTyping) {
            Haptics.tap()
            inlineTyping.toggle()
            if !inlineTyping { inputFocused = false }
        }
    }

    @ViewBuilder
    private var inlineMicControl: some View {
        if micState.isReady {
            Button { toggleListening() } label: {
                micFace(recording: recorder.isRecording, size: Layout.micSize * chromeScale,
                        idleFill: Theme.kitLime, idleGlyph: Theme.kitForest)
            }
            .buttonStyle(.plain)
            .disabled(micDisabled)
            .opacity(micDisabled ? Layout.disabledOpacity : 1)
            .accessibilityLabel(micLabel)
        }
    }

    @ViewBuilder
    private var inlineMicCaption: some View {
        if micState.isReady {
            Text(micLabel)
                .kitSans(13, weight: .semibold)
                .foregroundStyle(.white)
                .accessibilityHidden(true)
        }
    }

    // MARK: Actions

    /// Inline, a post that is no longer the current page when the call appears never starts it.
    private func appear() {
        if inline?.isActive == false {
            exitCall(.closed)
            return
        }
        startCall()
    }

    private func startCall() {
        guard !started, currentScope == opening.scope else { return }
        started = true
        let greeting = ChatTurn(role: .tutor, french: scenario.greetingFrench, english: scenario.greetingEnglish, correction: nil)
        transcript = [greeting]
        if !tutorMuted { speak(scenario.greetingFrench, surface: .lessonLine) }
        if let audio = opening.audio, let scope = authorizedLiveScope(audio) {
            audio.prepare?(opening.scope, opening.level)
            live = TalkLiveSession(scope: scope, currentScope: { authorizedLiveScope(audio) })
            connectLive()
        }
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            Task { @MainActor in elapsed += 1 }
        }
    }

    private func speak(_ text: String, voice: NaturalVoiceID = .female, surface: VoiceSurface) {
        guard opening.audio?.isReplay != true else { return }
        NaturalVoice.shared.speak(text, voice: voice, surface: surface)
    }

    private func authorizedLiveScope(_ audio: TalkCallAudio) -> TalkLiveScope? {
        guard currentScope == opening.scope, audio.allowsLive(opening.scope) else { return nil }
        if !audio.isReplay {
            let privacy = PrivacyStore.shared.consents
            guard privacy.hasCurrentAIConsent, privacy.aiConsent == opening.liveConsent,
                  !privacy.pendingAIWithdrawal else { return nil }
        }
        return TalkLiveScope(capture: opening.scope, isReplay: audio.isReplay)
    }

    private var canInterruptLiveReply: Bool {
        connectedTicket != nil && opening.audio?.interruptReply != nil
    }

    private func interruptLiveReply(_ ticket: TalkLiveTicket) {
        replyTask?.cancel()
        replyTask = nil
        replyTicket = nil
        tutorThinking = false
        opening.audio?.interruptReply?(ticket)
    }

    private func reconcileLiveScope() {
        guard let live, !live.checkScope() else { return }
        cancelListening()
        if let replyTicket { interruptLiveReply(replyTicket) }
    }

    private func connectLive() {
        guard let audio = opening.audio, let live else { return }
        joinTask?.cancel()
        joinTask = Task { await live.connect(using: audio.join) }
    }

    private func cancelListening() {
        listenTask?.cancel()
        listenTask = nil
        transcribeTask?.cancel()
        transcribeTask = nil
        captureTicket = nil
        recorder.cancel()
    }

    /// Stop everything that is running. Also records the recap, so a call that
    /// is swiped away (onDisappear) keeps its corrections; `recordRecap` runs once.
    private func teardown(keepRecap: Bool = true, finished: Bool = false) {
        timer?.invalidate()
        timer = nil
        if let replyTicket { interruptLiveReply(replyTicket) }
        replyTask?.cancel()
        replyTask = nil
        joinTask?.cancel()
        joinTask = nil
        hintTask?.cancel()
        hintTask = nil
        cancelListening()
        if finished { live?.finish() } else { live?.cancel() }
        tutorThinking = false
        NaturalVoice.shared.stop()
        if keepRecap { recordRecap() } else { recapRecorded = true }
    }

    /// The call is still running: not ended, and its recap not yet recorded (a
    /// call left with the chevron or swiped away is torn down without `ended`).
    /// Nothing may be sent to, or answered by, the tutor after that (talkmedia-11-4).
    private var callIsLive: Bool { started && !ended && !recapRecorded && currentScope == opening.scope }

    private var permitsInput: Bool {
        guard callIsLive else { return false }
        guard let live else { return true }
        if connectedTicket != nil, let audio = opening.audio {
            return authorizedLiveScope(audio) != nil
        }
        return live.permitsFallback
    }

    private func toggleListening() {
        guard permitsInput, !recorder.isStarting, !recorder.isTranscribing, !recorder.stoppedAtCap else { return }
        if tutorThinking {
            guard canInterruptLiveReply, let ticket = connectedTicket else { return }
            interruptLiveReply(ticket)
        }
        if recorder.isRecording {
            Haptics.select()
            finishListening()
            return
        }
        Haptics.tap()
        micNotice = nil
        dictationNotice = nil
        interruptionNotice = nil
        pendingInterruptionNotice = nil
        NaturalVoice.shared.stop()
        let ticket = connectedTicket
        let selected: VoiceRecorder.Route
        if let ticket, let audio = opening.audio {
            guard authorizedLiveScope(audio) != nil else {
                live?.checkScope()
                return
            }
            selected = .live(audio.voice(ticket, opening.scope, opening.level))
        } else {
            guard live == nil || live?.permitsFallback == true, opening.audio?.isReplay != true else { return }
            selected = .clip(language: "fra")
        }
        captureTicket = ticket
        listenTask = Task {
            guard !Task.isCancelled, callIsLive else { return }
            let result = await recorder.start(
                maxSeconds: Tuning.converseRecordingSeconds, scope: opening.scope, route: selected,
                currentScope: {
                    guard callIsLive else { return nil }
                    if let ticket, let audio = opening.audio,
                       authorizedLiveScope(audio) == nil || connectedTicket != ticket { return nil }
                    return currentScope
                },
                onYield: { finishListening() }
            )
            guard !Task.isCancelled, callIsLive else { return }
            listenTask = nil
            if case .failure(let failure) = result {
                captureTicket = nil
                switch failure {
                case .unavailable(.permissionDenied): showSettingsAlert = true
                case .unavailable(let state): micNotice = state.message(typedAlternative: "type your reply")
                case .audioSessionFailed: micNotice = "The microphone couldn't start. Try again, or type your reply."
                case .alreadyRecording, .invalidScope: break
                }
            }
        }
    }

    /// Something took the microphone mid-turn (a call, Siri, leaving the app):
    /// say so, naming what was captured, and only transcribe the fragment when
    /// there is enough of it to be a reply (talkmedia-4-3).
    private func handleInterruption(_ seconds: Int?) {
        guard let seconds else { return }
        let notice = InterruptedRecording.notice(secondsCaptured: seconds)
        interruptionNotice = notice
        if let live, captureTicket != nil {
            cancelListening()
            live.suspend(.interrupted)
            live.resume(.interrupted)
        } else if InterruptedRecording.isWorthTranscribing(secondsCaptured: seconds) {
            // The fragment usually goes straight out as a turn; carry the notice
            // across that send so it survives `send()` clearing the notice rows.
            pendingInterruptionNotice = notice
            finishListening()
        } else {
            recorder.cancel()
        }
    }

    /// Stop the recording (or pick up one the cap stopped) and use what was heard.
    /// A reply the learner had already typed is never thrown away: speech is
    /// appended to it and left for them to send (talkmedia-3-3).
    private func finishListening() {
        guard callIsLive, transcribeTask == nil else { return }
        let ticket = captureTicket
        transcribeTask = Task {
            let result = await recorder.finish(scope: opening.scope)
            guard !Task.isCancelled, callIsLive else { return }
            transcribeTask = nil
            captureTicket = nil
            guard let result else { return }
            if let ticket, live?.accept(eventID: "capture.\(result.identity.generation)", for: ticket) != true { return }
            let outcome = result.outcome
            switch outcome {
            case .text(let text):
                if ticket != nil { opening.audio?.acknowledgeCapture?(result.identity) }
                let merge = DictationMerge.apply(heard: text, toDraft: draft)
                switch merge {
                case .send(let spoken):
                    draft = spoken
                    send()
                case .appended(let merged):
                    draft = merged
                    dictationNotice = merge.notice
                    inputFocused = true
                    pendingInterruptionNotice = nil
                case .nothing:
                    micNotice = TranscriptionOutcome.nothingHeard.message
                    pendingInterruptionNotice = nil
                }
            case .nothingHeard, .failed:
                if case .failed(.noKey) = outcome, guestAccess.asksToSignIn {
                    micNotice = GuestAccessCopy.hint(.speaking)
                } else {
                    micNotice = outcome.message
                }
                pendingInterruptionNotice = nil
            }
        }
    }

    private func send() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard permitsInput, !text.isEmpty, !tutorThinking else { return }
        Haptics.tap()
        draft = ""
        hintNotice = nil
        hintSuggestion = nil
        micNotice = nil
        dictationNotice = nil
        // An interruption notice belongs to the turn being sent, not the last one.
        interruptionNotice = pendingInterruptionNotice
        pendingInterruptionNotice = nil
        turnFailure = nil
        inputFocused = false
        withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.85), reduceMotion: reduceMotion)) {
            transcript.append(ChatTurn(role: .user, french: text, english: "", correction: nil))
        }
        respond()
    }

    /// Ask the tutor for the next turn. A failure is shown as a banner with
    /// Retry — never faked as a tutor line. The request itself is bounded by
    /// `Tuning.converseReplyTimeout`.
    private func respond() {
        guard permitsInput, !tutorThinking else { return }
        tutorThinking = true
        turnFailure = nil
        let history = transcript
        let level = opening.level
        let concepts = store.concepts
        let ticket = connectedTicket
        let eventID = UUID().uuidString
        replyTask?.cancel()
        replyTicket = ticket
        replyTask = Task {
            guard !Task.isCancelled else { return }
            guard permitsInput, connectedTicket == ticket else {
                replyTicket = nil
                tutorThinking = false
                return
            }
            let result: Result<ConverseReply, TalkServiceFailure>
            if let audio = opening.audio, ticket != nil || audio.isReplay {
                result = await audio.reply(ticket, history)
            } else {
                result = await ConverseService.reply(scenario: scenario, level: level, history: history, concepts: concepts)
            }
            // A cancelled request never leaves the mic disabled behind "Tutor is replying…" (E26),
            // and a reply to a call that is over is never shown or spoken (talkmedia-11-4).
            guard !Task.isCancelled, callIsLive else { return }
            replyTicket = nil
            tutorThinking = false
            if let ticket, live?.accept(eventID: eventID, for: ticket) != true { return }
            switch result {
            case .success(let reply):
                if let conceptID = opening.feedConceptID, opening.audio?.isReplay != true,
                   let learnerTurn = history.last, learnerTurn.role == .user,
                   creditedTurns.insert(learnerTurn.id).inserted {
                    creditFeedReply(learnerTurn, conceptID: conceptID)
                }
                let turn = ChatTurn(role: .tutor, french: reply.french, english: reply.english, correction: reply.correction,
                                    correctedFrench: reply.correctedFrench, correctedEnglish: reply.correctedEnglish,
                                    conceptId: reply.conceptId)
                withAnimation(Theme.motion(.spring(response: 0.35, dampingFraction: 0.85), reduceMotion: reduceMotion)) { transcript.append(turn) }
                // Muted, the reply is only shown; its speaker still plays it on a tap.
                if ticket == nil, !tutorMuted { speak(turn.french, surface: .kiriReply) }
            case .failure(let failure):
                // A withheld reply (guardrails): the message leaves the transcript, so it is never sent again.
                if failure.isSafetyDecline { transcript = TalkSafety.afterDecline(transcript) }
                turnFailure = failure
            }
        }
    }

    private func creditFeedReply(_ turn: ChatTurn, conceptID: String) {
        let activation = store.learnerActivation
        let store = store
        Task {
            guard store.isCurrentActivation(activation) else { return }
            let judgement = await store.judgeSceneReply(turn.french, conceptId: conceptID)
            if judgement == nil, store.isCurrentActivation(activation) {
                store.recordLearningActivity()
            }
        }
    }

    private func retryTurn() {
        guard transcript.last?.role == .user else { turnFailure = nil; return }
        respond()
    }

    /// A hint from the tutor, or — honestly labelled — the scenario's starter
    /// phrase when the tutor can't be reached (E11).
    private func requestHint() {
        guard permitsInput, !hintLoading, !tutorThinking else { return }
        hintNotice = nil
        hintSuggestion = nil
        guard ConverseService.hasKey, opening.audio?.isReplay != true else {
            offer(suggestion: scenario.starterPhraseFrench,
                  notice: "Hints from the tutor aren't available in this build — here's a starter phrase for this scene instead.")
            return
        }
        hintLoading = true
        let history = transcript
        let level = opening.level
        hintTask = Task {
            let result = await ConverseService.hint(scenario: scenario, level: level, history: history)
            guard !Task.isCancelled, callIsLive else { return }
            hintLoading = false
            guard permitsInput else { return }
            switch result {
            case .success(let hint):
                offer(suggestion: hint.french, notice: nil)
            case .failure(let failure):
                let reason = failure == .noKey && guestAccess.asksToSignIn ? GuestAccessCopy.hint(.kiri) : failure.message
                offer(suggestion: scenario.starterPhraseFrench,
                      notice: "\(reason) Here's a starter phrase for this scene instead.")
            }
        }
    }

    /// Put a suggestion in front of the learner without ever destroying the reply
    /// they were writing (talkmedia-2-2): an empty box is filled straight away, a
    /// box with typed French keeps it and gets "Use this" in the hint row.
    private func offer(suggestion text: String, notice: String?) {
        let suggestion = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !suggestion.isEmpty else {
            hintNotice = notice
            return
        }
        if draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            draft = suggestion
            hintNotice = notice
            inputFocused = true
        } else {
            hintSuggestion = suggestion
            hintNotice = notice ?? "One way to say it — your reply is untouched."
        }
    }

    /// "Use this": the learner asked for the suggestion, so it replaces the draft.
    private func useSuggestion(_ text: String) {
        draft = text
        hintSuggestion = nil
        hintNotice = nil
        inputFocused = true
    }

    /// "Keep mine": drop the suggestion, leave the draft alone.
    private func dismissHint() {
        hintSuggestion = nil
        hintNotice = nil
    }

    private func endCall() {
        teardown(finished: true)
        // Inline, the recap is not shown: the post shows what was saved instead.
        if inline != nil {
            ended = true
            exitCall(.saved(inlineSummary))
            return
        }
        withAnimation(Theme.motion(.spring(response: 0.45, dampingFraction: 0.85), reduceMotion: reduceMotion)) { ended = true }
    }

    /// The header chevron: a call the learner took part in ends like the End
    /// button (recap + corrections saved); one they never spoke in just closes.
    /// Inline, End, scrolling away and leaving the screen all take this exit.
    private func leaveCall() {
        if userExchanges == 0 {
            teardown()
            exitCall(.closed)
        } else {
            endCall()
        }
    }

    /// Inline: the post scrolled away or left the screen. Ends the call once, like the chevron.
    private func leaveInlineCall() {
        guard inline != nil, !inlineExited else { return }
        leaveCall()
    }

    /// Leave the call screen. Full screen that is `dismiss()`; inline it never dismisses (inside
    /// the feed that could pop the app's navigation): the post is told the outcome, once.
    private func exitCall(_ outcome: ConverseInlineOutcome) {
        guard let inline else {
            dismiss()
            return
        }
        guard !inlineExited else { return }
        inlineExited = true
        inputFocused = false
        inline.onEnded(outcome)
    }

    /// What the inline call recorded (read after `teardown` has run `recordRecap`).
    private var inlineSummary: FeedTalkCallSummary {
        FeedTalkCallSummary(replies: userExchanges, correctionsSaved: savedCorrectionIds.count,
                            correctionsAlreadySaved: duplicateCorrectionIds.count)
    }

    /// Save every tutor correction through the store once (E10): the corrected
    /// line becomes a deck gap carrying the slip as evidence. Then, since the
    /// tutor was reachable, fill in any deck cards still waiting for a meaning.
    private func recordRecap() {
        guard !recapRecorded else { return }
        recapRecorded = true
        guard currentScope == opening.scope, opening.audio?.isReplay != true else { return }
        let corrections = ConverseRecap.corrections(in: transcript)
        if !corrections.isEmpty {
            // The store decides what was added: it shortens a long correction to
            // the part that changed and dedupes on THAT, so the recap cannot
            // pre-guess with the full corrected line (talkmedia-7-2).
            var added: Set<UUID> = []
            var already: Set<UUID> = []
            for (id, outcome) in store.recordConverseCorrections(corrections) {
                switch outcome {
                case .saved: added.insert(id)
                case .duplicate: already.insert(id)
                case .rejected: break
                }
            }
            savedCorrectionIds = added
            duplicateCorrectionIds = already
        }
        // Corrections and tutor phrases saved without English wait for a meaning;
        // the call proved the service reachable, so fill them in now. The store
        // outlives this view, so the work finishes even after dismissal.
        if ConverseService.hasKey, !store.pendingTranslations.isEmpty {
            let store = store
            Task { await store.resolvePendingTranslations(using: TranslationService.lookup(term:context:)) }
        }
    }

    private var timeString: String { CallScreen.clock(elapsed) }

    // MARK: Recap

    private var corrections: [ConverseCorrection] { ConverseRecap.corrections(in: transcript) }
    private var unsavableNotes: [String] { ConverseRecap.unsavableNotes(in: transcript) }
    private var userExchanges: Int { transcript.filter { $0.role == .user }.count }

    private var reviewView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.xl) {
                recapHeader
                recapStats
                whatToFixSection
                transcriptSection
                Button { Haptics.tap(); dismiss() } label: {
                    Text("Done")
                }
                .buttonStyle(KitFilledButtonStyle(fullWidth: true))
            }
            .padding(.horizontal, Layout.gutter).padding(.top, Space.xxl).padding(.bottom, 40)
        }
        .scrollIndicators(.hidden)
    }

    private var recapHeader: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            FeedCreatorMark(monogram: Self.partnerMonogram, size: Layout.recapMark, tone: .paper)
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: "checkmark.seal.fill").scaledFont(20).foregroundStyle(Theme.kitMoss)
                        .background(Circle().fill(Theme.kitCream).padding(2))
                        .accessibilityHidden(true)
                }
            Text("Conversation recap")
                .kitDisplay(34)
                .foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            Text(scenario.title).kitSans(15).foregroundStyle(Theme.kitSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var recapStats: some View {
        VStack(spacing: 0) {
            KitRule()
            HStack(alignment: .top, spacing: Space.md) {
                recapStat(value: timeString, label: "Duration")
                recapStat(value: "\(userExchanges)", label: "Your lines")
                recapStat(value: "\(corrections.count + unsavableNotes.count)", label: "To fix")
            }
            .padding(.vertical, Space.md)
            KitRule()
        }
    }

    private func recapSectionLabel(_ text: String) -> some View {
        Text(text)
            .kitSans(12, weight: .semibold)
            .foregroundStyle(Theme.kitSoft)
            .accessibilityAddTraits(.isHeader)
    }

    private var transcriptSection: some View {
        VStack(alignment: .leading, spacing: Space.sm) {
            recapSectionLabel("Transcript")
            ForEach(transcript) { turn in
                recapLine(turn)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// Every correction the tutor made, paired with the slip it fixes (E10).
    private var whatToFixSection: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            recapSectionLabel("What to fix")
            if corrections.isEmpty && unsavableNotes.isEmpty {
                Text(userExchanges == 0
                     ? "You didn't say anything this time — next call, try the starter phrase."
                     : "No corrections — the tutor had nothing to fix. Nice work.")
                    .kitSans(15).foregroundStyle(Theme.kitSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
            ForEach(corrections) { correction in
                correctionCard(correction)
            }
            ForEach(Array(unsavableNotes.enumerated()), id: \.offset) { _, note in
                unsavableNote(note)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func unsavableNote(_ note: String) -> some View {
        HStack(alignment: .top, spacing: Space.sm) {
            Image(systemName: "lightbulb.fill").scaledFont(13).foregroundStyle(Theme.kitAmberText)
                .accessibilityHidden(true)
            Text(note).kitSans(13).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func correctionCard(_ correction: ConverseCorrection) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(correction.originalFrench).strikethrough().kitSans(13).foregroundStyle(Theme.kitSoft)
                .accessibilityLabel("You said: \(correction.originalFrench)")
            HStack(alignment: .top, spacing: Space.sm) {
                Image(systemName: "arrow.turn.down.right").scaledFont(12).foregroundStyle(Theme.kitMoss)
                    .accessibilityHidden(true)
                correctionText(correction)
                Spacer(minLength: 0)
                if opening.audio?.isReplay != true {
                    Button { Haptics.tap(); speak(correction.correctedFrench, surface: .personal) } label: {
                        Image(systemName: "speaker.wave.2.fill").scaledFont(12).foregroundStyle(Theme.kitForest)
                            .frame(width: 44, height: 44)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Hear the corrected line")
                }
            }
            correctionFooter(correction)
        }
        .padding(.bottom, Space.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .kitRuleBelow()
    }

    private func correctionText(_ correction: ConverseCorrection) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(correction.correctedFrench).kitDisplay(20).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityLabel("Corrected: \(correction.correctedFrench)")
            if let english = correction.englishTranslation {
                Text(english).kitSans(13).foregroundStyle(Theme.kitSoft)
            }
            if !correction.explanation.isEmpty {
                Text(correction.explanation).kitSans(13).foregroundStyle(Theme.kitAmberText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func correctionFooter(_ correction: ConverseCorrection) -> some View {
        let saved = savedCorrectionIds.contains(correction.id)
        let duplicate = duplicateCorrectionIds.contains(correction.id)
        return HStack(spacing: Space.sm) {
            // A concept is named only when the app has material behind it: a
            // B1–C1 label on a slip with no lesson, card or probe to open is a
            // diagnosis the learner cannot act on (store-6-3, talkmedia-10-7).
            // The evidence itself is recorded either way.
            if let id = correction.conceptId, store.hasTeachableMaterial(id),
               let name = store.concept(id)?.name {
                Text(name)
                    .kitSans(11, weight: .semibold)
                    .foregroundStyle(Theme.kitForest)
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(Theme.kitSelectedFill, in: Capsule())
            }
            Spacer(minLength: 0)
            Label(saved ? HomeCopy.savedToMyWords : (duplicate ? HomeCopy.alreadyInMyWords : "Nothing to save"),
                  systemImage: saved || duplicate ? "checkmark.circle.fill" : "circle.dashed")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(saved || duplicate ? Theme.kitForest : Theme.kitSoft)
        }
    }

    private func recapStat(value: String, label: String) -> some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(value).kitDisplay(28).foregroundStyle(Theme.kitInk)
                .monospacedDigit()
                .lineLimit(1).minimumScaleFactor(0.7)
            Text(label).kitSans(12).foregroundStyle(Theme.kitSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    /// A transcript line. Tutor lines can be saved as said; a learner line
    /// shows whether its correction was saved and never offers to save the
    /// learner's own French (E9).
    private func recapLine(_ turn: ChatTurn) -> some View {
        let isTutor = turn.role == .tutor
        return VStack(alignment: .leading, spacing: Space.xs) {
            HStack {
                Text(isTutor ? "Tutor" : "You").kitSans(12, weight: .bold)
                    .foregroundStyle(isTutor ? Theme.kitForest : Theme.kitAmberText)
                Spacer()
                if opening.audio?.isReplay != true { recapLineAction(turn) }
            }
            recapLineText(turn)
            if !turn.english.isEmpty {
                Text(turn.english).kitSans(13).foregroundStyle(Theme.kitSoft)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 6)
        .kitRuleBelow()
    }

    @ViewBuilder
    private func recapLineText(_ turn: ChatTurn) -> some View {
        switch turn.role {
        case .tutor:
            Text(turn.french).kitDisplay(20).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
        case .user:
            Text(turn.french).kitSans(16).foregroundStyle(Theme.kitInk)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    @ViewBuilder
    private func recapLineAction(_ turn: ChatTurn) -> some View {
        switch ConverseRecap.saveCandidate(for: turn, in: transcript) {
        case .some(.tutorPhrase(let french, let english)):
            let saved = savedTutorIds.contains(turn.id) || store.hasGap(forWord: french)
            Button { savePhrase(turn, french: french, english: english) } label: {
                Image(systemName: saved ? "checkmark.circle.fill" : "plus.circle")
                    .scaledFont(17).foregroundStyle(saved ? Theme.kitForest : Theme.kitSoft)
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.plain).disabled(saved)
            .accessibilityLabel(saved ? HomeCopy.savedToMyWords : HomeCopy.saveItemToMyWords("this phrase"))
        case .some(.correction(let correction)):
            let kept = savedCorrectionIds.contains(correction.id) || duplicateCorrectionIds.contains(correction.id)
            Label(kept ? "Correction saved" : "Corrected above", systemImage: kept ? "checkmark.circle.fill" : "arrow.turn.down.right")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(kept ? Theme.kitForest : Theme.kitSoft)
        case .some(.tooLongForACard):
            // The store would refuse this line, so the recap says why
            // instead of showing a save button that does nothing (talkmedia-4-1).
            Label("Too long for a card", systemImage: "text.alignleft")
                .kitSans(12, weight: .semibold)
                .foregroundStyle(Theme.kitSoft)
                .accessibilityLabel("Too long to save as a card — a card holds a word or a short phrase from one sentence")
        case .none:
            EmptyView()
        }
    }

    private func savePhrase(_ turn: ChatTurn, french: String, english: String) {
        guard opening.audio?.isReplay != true, currentScope == opening.scope, !savedTutorIds.contains(turn.id) else { return }
        guard store.captureConversePhrase(french: french, english: english, scenarioTitle: scenario.title) else {
            savedTutorIds.insert(turn.id)
            return
        }
        Haptics.success()
        savedTutorIds.insert(turn.id)
    }
}

// MARK: - Paper call controls

/// A round secondary call control on paper (captions, mute, hint): a private paper
/// counterpart of the shared glass circle button. "On" reads as the kit's selected wash.
private struct CallPaperCircleButton: View {
    let systemImage: String
    let accessibilityLabel: String
    let isOn: Bool
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    private enum Layout {
        static let size: CGFloat = 44
        static let glyph: CGFloat = 17
        static let disabledOpacity: Double = 0.45
    }

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: Layout.glyph, weight: .semibold))
                .foregroundStyle(isOn ? Theme.kitForest : Theme.kitInk)
                .frame(width: Layout.size, height: Layout.size)
                .background(isOn ? Theme.kitSelectedFill : Theme.kitMenuPaper, in: Circle())
                .overlay(Circle().strokeBorder(isOn ? Theme.kitSelectedStroke : Theme.kitBorder, lineWidth: 1))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .opacity(isEnabled ? 1 : Layout.disabledOpacity)
        .accessibilityLabel(accessibilityLabel)
    }
}

private extension View {
    /// A call notice on paper (a reconnect, a failed turn, the microphone, a correction): a sand block.
    func callNoticeSurface(radius: CGFloat) -> some View {
        padding(.horizontal, Space.md)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.kitSand, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}
