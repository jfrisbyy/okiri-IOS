//
// SpeakJournal.swift
// Okiri
//

import Foundation
import Observation

/// The personal record allowed to own this entry. An assignment may supply a
/// prompt and a cancellation boundary, but never owns the resulting journal.
nonisolated struct SpeakJournalContext: Codable, Hashable, Sendable {
    let ownerID: String
    let targetLanguage: String
    let nativeLanguage: String
    let level: CEFRLevel
    let processingConsent: ConsentRecord?
    let trainingConsent: ConsentRecord?
    var assignmentContextID: String? = nil
    var activation: LearnerActivation? = nil
    var pack: SpeakEvidencePack? = nil
    /// Use the original calendar even if a late analysis returns in another time zone.
    var bookingCalendar: Calendar? = nil

    /// `activation` is an in-memory token (a new epoch every launch), so it is never archived:
    /// a context read back from the archive has none, and a replay is re-authorized by owner,
    /// target, consent and pack against the current context instead.
    private enum CodingKeys: String, CodingKey {
        case ownerID, targetLanguage, nativeLanguage, level, processingConsent, trainingConsent
        case assignmentContextID, pack, bookingCalendar
    }

    var accountID: String? {
        ownerID.hasPrefix("account:") ? String(ownerID.dropFirst("account:".count)) : nil
    }

    func hasSameAuthorization(as other: Self) -> Bool {
        let sameActivation = activation == nil || other.activation == nil || activation == other.activation
        return ownerID == other.ownerID
            && targetLanguage == other.targetLanguage
            && nativeLanguage == other.nativeLanguage
            && processingConsent == other.processingConsent
            && trainingConsent == other.trainingConsent
            && assignmentContextID == other.assignmentContextID
            && sameActivation
    }
}

nonisolated struct SpeakJournalScope: Hashable {
    let sessionID: String
    let generation: Int
    let context: SpeakJournalContext
    let prompt: SpeakingPrompt?
    let startedAt: Date
    /// A choice for this recording only. Processing permission does not grant audio storage.
    let saveAudio: Bool

    var activity: SpeakActivity { .journal }

    var archiveKey: SpeakArchiveKey {
        SpeakArchiveKey(ownerID: context.ownerID, language: context.targetLanguage, sessionID: sessionID)
    }
}

nonisolated struct SpeakJournalHint: Hashable, Identifiable {
    let id: Int
    let text: String
}

/// Session-relative receipt for the view that acknowledged an on-screen hint.
nonisolated struct SpeakJournalDisplayReceipt: Hashable, Sendable {
    let shownAt: TimeInterval
    let spanEndToDisplay: TimeInterval
}

/// Injected at the same request boundary as the device transport for transcript replays.
@MainActor
struct SpeakJournalAssist {
    typealias Authorization = @MainActor () -> Bool
    let segment: (SpanDetectionRequest, String?, Authorization) async -> SpanDetectionResponse?
    let bridge: (BridgeRequest, String?, Authorization) async throws -> BridgeResponse

    static let device = Self(
        segment: { request, account, authorized in
            guard let account else { return nil }
            return try? await SpeakAssistClient.segment(request, accountID: account, authorized: authorized)
        },
        bridge: { request, account, authorized in
            guard let account else { throw TalkServiceFailure.noKey }
            return try await SpeakAssistClient.bridge(request, accountID: account, authorized: authorized)
        }
    )
}

/// Carries the journal's ownership check through the recorder's existing
/// post-session transcription call. Other callers have no journal context.
@MainActor
final class SpeakJournalTranscription {
    @TaskLocal static var active: SpeakJournalTranscription?

    let origin: SpeakJournalScope
    let isAuthorized: () -> Bool
    let retainRecording: (URL) -> Void

    init(origin: SpeakJournalScope, isAuthorized: @escaping () -> Bool, retainRecording: @escaping (URL) -> Void) {
        self.origin = origin
        self.isAuthorized = isAuthorized
        self.retainRecording = retainRecording
    }

    func permits(_ request: URLRequest) -> Bool {
        guard !Task.isCancelled, isAuthorized(),
              origin.context.processingConsent != nil,
              let header = request.value(forHTTPHeaderField: "Authorization"),
              header.hasPrefix("Bearer "),
              let uid = AIConsentPolicy.userId(fromAccessToken: String(header.dropFirst(7))) else { return false }
        return origin.context.ownerID == "account:\(uid)"
    }
}

extension AppStore {
    var speakJournalContext: SpeakJournalContext {
        let consent = PrivacyStore.shared.consents
        let ownerID = lastSignedInUserId.map { "account:\($0.lowercased())" } ?? "guest:\(guestRecordId)"
        return SpeakJournalContext(
            ownerID: ownerID,
            targetLanguage: activeLanguageCode,
            nativeLanguage: currentLanguagePair.native.code,
            level: learnerLevel,
            processingConsent: consent.permitsAI(for: lastSignedInUserId) ? consent.aiConsent : nil,
            trainingConsent: Tuning.aiTrainingConsentOffered ? consent.trainingConsent : nil,
            activation: learnerActivation, pack: activeSpeakEvidencePack, bookingCalendar: calendar
        )
    }

    /// Match IDs are meaningful only alongside the original transcript and the
    /// exact set of authored concepts from the personal target at close.
    func speakJournalAnalysisEvidence(for session: SpeakSession, now: Date) -> SpeakAnalysisEvidence {
        let matches = speakMatches(for: session, now: now)
        let conceptIDs = Set(matches.map(\.conceptId))
        let refs = concepts.filter { conceptIDs.contains($0.id) }.map {
            SpeakAnalysisRequest.ConceptRef(id: $0.id, name: $0.name, cat: $0.category.rawValue)
        }
        let request = SpeakAnalysisClient.request(for: session, evidence: SpeakAnalysisEvidence(concepts: refs, matches: matches))
        return SpeakAnalysisEvidence(concepts: request.concepts, matches: request.matches)
    }

    /// Bound while the authorized private entry is being closed, before any
    /// analysis or delivery. The archive carries this value through a restart.
    func journalBookingOrigin(for session: SpeakSession, context: SpeakJournalContext,
                              matches: [SpeakMatch]? = nil) -> SpeakEvidenceOrigin? {
        guard loadError == nil, !session.id.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              session.startedAt.timeIntervalSinceReferenceDate.isFinite,
              context.ownerID == speakJournalContext.ownerID, context.processingConsent != nil,
              context.assignmentContextID == nil, context.targetLanguage == session.language,
              session.activity == .journal, session.nativeLanguage == context.nativeLanguage,
              let pack = context.pack, pack.languageCode == session.language else { return nil }
        let links = pack == activeSpeakEvidencePack
            ? libraryLinks(for: session, matches: matches ?? speakMatches(for: session, now: session.startedAt)) : []
        return SpeakEvidenceOrigin(learner: speakEvidenceLearner, scope: .personal, languageCode: session.language,
                                   eventId: session.id, occurredAt: session.startedAt,
                                   dayKey: DayKey.key(for: session.startedAt, calendar: context.bookingCalendar ?? calendar),
                                   source: session.activity, pack: pack, libraryMatches: links.isEmpty ? nil : links)
    }

    private func libraryLinks(for session: SpeakSession, matches: [SpeakMatch]) -> [SpeakEvidenceCardMatch] {
        // Exact words (including accents) and concept must agree. Two saved senses of
        // the same expression cannot be distinguished from recognition alone.
        func words(_ text: String) -> [String] {
            text.lowercased().split(whereSeparator: \.isWhitespace)
                .map { $0.trimmingCharacters(in: .punctuationCharacters) }.filter { !$0.isEmpty }
        }
        let access = personalLibraryAccess
        let reviewed = gaps.filter { $0.contextualSelection?.scope == .personal && $0.reviewedSense != nil }
        return matches.compactMap { match in
            guard match.range.first >= 0, match.range.last < session.words.count else { return nil }
            let heard = words(session.text(in: match.range))
            guard !heard.isEmpty, heard == words(match.form) else { return nil }
            let cards = reviewed.filter { $0.conceptId == match.conceptId && words($0.frenchWord) == heard }
            guard cards.count == 1, let card = cards.first,
                  let sense = card.reviewedSense, let selection = card.contextualSelection,
                  canSaveContextualSelection(selection, access: access) else { return nil }
            let cues = selection.spans.map { SpeakEvidenceCardMatch.Locator(cueID: $0.cueID, revision: $0.revision, range: $0.range) }
            return SpeakEvidenceCardMatch(gapID: card.id, inventoryID: sense.inventoryID, senseID: sense.senseID,
                                          itemID: selection.itemID, cues: cues, conceptId: match.conceptId, range: match.range)
        }
    }

    func eligibleJournalCard(for link: SpeakEvidenceCardMatch) -> GapItem? {
        let access = personalLibraryAccess
        guard let card = openLibraryCard(.init(cardID: link.gapID, access: access), access: access),
              card.conceptId == link.conceptId, let sense = card.reviewedSense,
              sense.inventoryID.utf8.elementsEqual(link.inventoryID.utf8), sense.senseID.utf8.elementsEqual(link.senseID.utf8),
              let selection = card.contextualSelection, selection.itemID.utf8.elementsEqual(link.itemID.utf8),
              selection.spans.count == link.cues.count,
              zip(selection.spans, link.cues).allSatisfy({ span, locator in
                  span.cueID.utf8.elementsEqual(locator.cueID.utf8) && span.revision.utf8.elementsEqual(locator.revision.utf8)
                      && span.range == locator.range
              }), canSaveContextualSelection(selection, access: access) else { return nil }
        return card
    }

    @discardableResult
    func recordJournalEvidence(_ entry: SpeakArchiveEntry, authorizedBy original: SpeakJournalContext,
                               current: SpeakJournalContext) -> SpeakJournalEvidenceAdapter.Outcome {
        // No reviewed pack was active at close, so no origin was bound: book now under the
        // original authorization against the current record (the hub's path).
        if entry.evidenceOrigin == nil {
            guard original.processingConsent != nil, current.hasSameAuthorization(as: original),
                  entry.key.ownerID == original.ownerID, entry.key.language == original.targetLanguage else { return .discarded }
            let session = entry.session
            let evidence = SpeakJournalEvidenceOrigin(ownerID: entry.key.ownerID, sessionID: entry.key.sessionID,
                                                      generation: entry.generation, targetLanguage: entry.key.language,
                                                      nativeLanguage: original.nativeLanguage, startedAt: session.startedAt)
            return SpeakJournalEvidenceAdapter.recordClosed(session: session, origin: evidence, currentOwnerID: current.ownerID,
                                                            store: self, analysis: entry.analysis,
                                                            sentMatches: entry.analysisEvidence?.matches)
        }
        guard original.processingConsent != nil, original.assignmentContextID == nil,
              let sealed = entry.evidenceAuthorization, sealed.hasSameAuthorization(as: original), sealed.pack == original.pack,
              let booking = entry.evidenceOrigin, booking.pack != nil, booking.pack == original.pack,
              booking.occurredAt == entry.session.startedAt, booking.scope == .personal,
              entry.key.ownerID == original.ownerID, entry.key.language == original.targetLanguage,
              current.ownerID == original.ownerID, current.ownerID == speakJournalContext.ownerID,
              current.processingConsent == original.processingConsent,
              current.trainingConsent == original.trainingConsent else { return .discarded }
        guard entry.recap.state != .shell, current.hasSameAuthorization(as: original), current.pack == original.pack,
              booking.pack == activeSpeakEvidencePack else { return .deferred }
        let session = entry.session
        let evidence = SpeakJournalEvidenceOrigin(ownerID: entry.key.ownerID, sessionID: entry.key.sessionID,
                                                  generation: entry.generation, targetLanguage: entry.key.language,
                                                  nativeLanguage: original.nativeLanguage, startedAt: session.startedAt)
        return SpeakJournalEvidenceAdapter.recordClosed(session: session, origin: evidence, booking: booking,
                                                        currentOwnerID: current.ownerID, store: self,
                                                        analysis: entry.analysis, sentMatches: entry.analysisEvidence?.matches)
    }

    /// Reauthorize after the archive read, as the workspace or owner may have changed.
    func replayJournalEvidence(_ key: SpeakArchiveKey, in archive: SpeakArchive,
                               currentContext: () -> SpeakJournalContext) async throws -> SpeakJournalEvidenceAdapter.Outcome {
        let current = currentContext()
        guard current.ownerID == key.ownerID, current.processingConsent != nil else { return .discarded }
        guard current.assignmentContextID == nil, current.targetLanguage == key.language else { return .deferred }
        guard let entry = try await archive.entry(for: key), let original = entry.evidenceAuthorization else { return .discarded }
        return recordJournalEvidence(entry, authorizedBy: original, current: currentContext())
    }
}

@MainActor
@Observable
final class SpeakJournal {
    private enum Phase {
        case idle, recording, finishing, closed
    }

    private var generation = 0
    private var phase = Phase.idle
    private(set) var scope: SpeakJournalScope?
    private(set) var liveHint: SpeakJournalHint?
    private(set) var recap: SpeakRecap?
    private(set) var finalizedText: String?
    private(set) var archiveSaveFailed = false

    @ObservationIgnored private let assist: SpeakJournalAssist
    @ObservationIgnored private let archive: SpeakArchive
    @ObservationIgnored private let now: () -> Date
    @ObservationIgnored private let localLanguageID: () -> JournalLanguageID?
    @ObservationIgnored private var authorization: (() -> Bool)?
    @ObservationIgnored private var fallbackRecording: URL?
    @ObservationIgnored private var plan: SpeakTranscriptPlan?
    @ObservationIgnored private var timeline = SpeakTranscriptTimeline()
    @ObservationIgnored private var recognition: SpeakJournalRecognitionAdapter?
    @ObservationIgnored private var detector: IncrementalSpanDetection?
    @ObservationIgnored private var detectionTasks: [UUID: Task<Void, Never>] = [:]
    @ObservationIgnored private var sourceLanguages: Set<String> = []
    @ObservationIgnored private var vocabulary: VocabularySnapshot?
    @ObservationIgnored private var revision = 0
    @ObservationIgnored private var scheduler: SpeakHintScheduler?
    @ObservationIgnored private var offered: [SpeakWordRange: CodeSwitchSpan] = [:]
    @ObservationIgnored private var hintRevision = 0
    @ObservationIgnored private var activeHint: SpeakHintResult?
    @ObservationIgnored private var shownBridges: [ShownBridge] = []
    @ObservationIgnored private var lateBridges: [SpeakHintResult] = []
    @ObservationIgnored private var hintID = 0
    @ObservationIgnored private var recordedAt: Date?
    @ObservationIgnored private var endedAt: Date?
    @ObservationIgnored private var savedEntry = false

    init(assist: SpeakJournalAssist? = nil, archive: SpeakArchive = .shared, now: @escaping () -> Date = Date.init,
         localLanguageID: @escaping () -> JournalLanguageID? = { JournalLanguageID.bundled }) {
        self.assist = assist ?? .device
        self.archive = archive
        self.now = now
        self.localLanguageID = localLanguageID
    }

    func begin(context: SpeakJournalContext, prompt: SpeakingPrompt?, saveAudio: Bool = false, now: Date = Date()) -> SpeakJournalScope? {
        guard phase == .idle || phase == .closed else { return nil }
        cancel()
        generation &+= 1
        let next = SpeakJournalScope(
            sessionID: UUID().uuidString,
            generation: generation,
            context: context,
            prompt: prompt,
            startedAt: now,
            saveAudio: saveAudio
        )
        scope = next
        phase = .recording
        return next
    }

    func configure(_ origin: SpeakJournalScope, plan: SpeakTranscriptPlan, table: SpeakRoutingTable = .empty,
                   vocabulary: VocabularySnapshot? = nil, isAuthorized: @escaping () -> Bool) {
        guard phase == .recording, scope == origin, self.plan == nil, isAuthorized(),
              plan.language == SpeakRouting.normalised(origin.context.targetLanguage) else { return }
        self.plan = plan
        self.vocabulary = vocabulary
        authorization = isAuthorized
        recordedAt = now()
        sourceLanguages = Set(table.recognisers.filter { $0.value == .liveTagged }.map(\.key))
        if plan.source == .liveTagged || plan.source == .liveTarget {
            recognition = SpeakJournalRecognitionAdapter(sessionID: origin.sessionID, generation: origin.generation,
                                                         targetLanguage: origin.context.targetLanguage,
                                                         nativeLanguage: origin.context.nativeLanguage,
                                                         sourceLanguages: sourceLanguages,
                                                         tagsAreEvidence: plan.source == .liveTagged)
        }
        detector = IncrementalSpanDetection(sessionId: origin.sessionID, language: origin.context.targetLanguage,
                                            nativeLanguage: origin.context.nativeLanguage, generation: origin.generation,
                                            sourceLanguages: sourceLanguages)
        if plan.source == .liveTagged, plan.decision.liveBridges {
            let hintScope = SpeakHintScope(sessionId: origin.sessionID, generation: origin.generation,
                                          language: origin.context.targetLanguage, nativeLanguage: origin.context.nativeLanguage,
                                          level: origin.context.level)
            let assist = self.assist
            scheduler = SpeakHintScheduler(scope: hintScope, sessionStartedAt: recordedAt ?? origin.startedAt,
                                           request: { [weak self] request in
                guard let self else { throw TalkServiceFailure.noKey }
                return try await assist.bridge(request, origin.context.accountID) { self.permitsEvents(from: origin) }
            }, now: now)
        }
        #if os(iOS)
        if plan.source == .chunked {
            if origin.saveAudio { SpeakJournalRecording.begin(origin.sessionID) }
            SpeakChunkedCapture.register(sessionID: origin.sessionID, ownerID: origin.context.ownerID,
                                         canSend: { [weak self] in self?.permitsEvents(from: origin) == true },
                                         onTranscript: { [weak self] result in self?.receive(result, from: origin) })
        }
        #endif
    }

    func isCurrent(_ origin: SpeakJournalScope, context: SpeakJournalContext) -> Bool {
        scope == origin && origin.context.hasSameAuthorization(as: context)
    }

    /// Shared capture adapters deliver session-relative timestamps and assign the
    /// session identity before starting. The same entry accepts replay events.
    func receive(_ event: SpeakTimelineEvent, from origin: SpeakJournalScope) {
        guard permitsEvents(from: origin), phase == .recording || phase == .finishing,
              let snapshot = timeline.apply(event) else { return }
        process(snapshot, origin: origin)
    }

    func receive(_ packet: SpeakJournalRecognitionPacket, from origin: SpeakJournalScope) {
        guard permitsEvents(from: origin), phase == .recording || phase == .finishing,
              let event = recognition?.receive(packet) else { return }
        receive(event, from: origin)
    }

    private func receive(_ result: SpeakTranscriptResult, from origin: SpeakJournalScope) {
        guard permitsEvents(from: origin), phase == .recording || phase == .finishing,
              let snapshot = timeline.apply(result) else { return }
        process(snapshot, origin: origin)
    }

    private func permitsEvents(from origin: SpeakJournalScope) -> Bool {
        scope == origin && origin.context.processingConsent != nil && authorization?() == true
    }

    var displayLatencies: [TimeInterval] { scheduler?.displayLatencies ?? [] }

    private func process(_ snapshot: SpeakTimelineSnapshot, origin: SpeakJournalScope, ended: Bool = false) {
        guard permitsEvents(from: origin) else { return }
        revision &+= 1
        // Only settled sentences cross the transport boundary. The open tail
        // can still be used by the tagged recognizer to time a candidate.
        let requests = detector?.requests(words: snapshot.words, sentences: snapshot.sentences,
                                          revision: revision, sessionEnded: ended) ?? []
        for request in requests {
            let id = UUID()
            detectionTasks[id] = Task { [weak self] in
                guard let self else { return }
                defer { self.detectionTasks.removeValue(forKey: id) }
                guard self.permitsEvents(from: origin) else { return }
                let response = await self.assist.segment(request, origin.context.accountID) {
                    self.permitsEvents(from: origin)
                }
                guard !Task.isCancelled, self.permitsEvents(from: origin),
                      self.detector?.accept(response, for: request, words: self.timeline.snapshot.words) == true else { return }
                self.offerHints(self.timeline.snapshot, origin: origin)
            }
        }
        offerHints(snapshot, origin: origin)
    }

    private func segmentOptions(origin: SpeakJournalScope, ended: Bool) -> CodeSwitchSegmenter.Options {
        CodeSwitchSegmenter.Options(tagsAreEvidence: plan?.source == .liveTagged, sessionEnded: ended,
                                    clock: now().timeIntervalSince(recordedAt ?? origin.startedAt),
                                    sourceLanguages: sourceLanguages)
    }

    private func offerHints(_ snapshot: SpeakTimelineSnapshot, origin: SpeakJournalScope) {
        guard phase == .recording || phase == .finishing, let scheduler else { return }
        let spans = CodeSwitchSegmenter.hintCandidates(words: snapshot.words, options: segmentOptions(origin: origin, ended: false),
                                                      languageID: nil, detected: detector?.known ?? [])
            .filter { span in
                snapshot.sentences.contains { $0.contains(span.range.first) && $0.contains(span.range.last) }
            }
        let eligible = Dictionary(uniqueKeysWithValues: spans.map { ($0.range, $0) })
        hintRevision &+= 1
        for (range, previous) in offered where eligible[range] != previous {
            scheduler.supersede(overlapping: range, withRevision: hintRevision)
            offered.removeValue(forKey: range)
            lateBridges.removeAll { $0.range == range }
            if activeHint?.range == range {
                activeHint = nil
                liveHint = nil
            }
        }
        guard phase == .recording else { return }
        for span in spans where offered[span.range] == nil {
            offered[span.range] = span
            let snapshotVocabulary = vocabulary
            scheduler.submit(span: span, revision: hintRevision, words: snapshot.words, sentences: snapshot.sentences,
                             spanEndedAt: (recordedAt ?? origin.startedAt).addingTimeInterval(span.end),
                             sourceLanguage: span.sourceLanguage, learning: snapshotVocabulary?.learning ?? [],
                             knownProbability: { id, band in snapshotVocabulary?.knownProbability(lemmaId: id, band: band) ?? 0 },
                             authorized: { [weak self] in self?.permitsEvents(from: origin) == true }) { [weak self] hint, destination in
                self?.accept(hint, destination: destination, origin: origin)
            }
        }
    }

    private func accept(_ result: SpeakHintResult, destination: SpeakHintDestination, origin: SpeakJournalScope) {
        guard permitsEvents(from: origin) else { return }
        switch destination {
        case .live:
            guard phase == .recording else { return }
            hintID &+= 1
            activeHint = result
            liveHint = SpeakJournalHint(id: hintID, text: result.display.fragment)
        case .recap:
            if activeHint == result {
                activeHint = nil
                liveHint = nil
            }
            guard savedEntry else {
                lateBridges.append(result)
                return
            }
            Task { [weak self] in
                guard let self, self.permitsEvents(from: origin) else { return }
                await self.saveLateHint(result, origin: origin)
            }
        }
    }

    @discardableResult
    func markHintDisplayed(_ hint: SpeakJournalHint) -> SpeakJournalDisplayReceipt? {
        guard liveHint == hint, let activeHint else { return nil }
        let displayedAt = now()
        guard let shown = scheduler?.didDisplay(activeHint, at: displayedAt) else { return nil }
        shownBridges.append(shown)
        return SpeakJournalDisplayReceipt(shownAt: shown.shownAt, spanEndToDisplay: displayedAt.timeIntervalSince(activeHint.spanEndedAt))
    }

    func beginFinish(_ origin: SpeakJournalScope) -> Bool {
        guard scope == origin, phase == .recording else { return false }
        phase = .finishing
        endedAt = now()
        liveHint = nil
        scheduler?.finish()
        return true
    }

    func hasSettledRecognition(_ origin: SpeakJournalScope) -> Bool {
        recognition != nil && permitsEvents(from: origin) && timeline.snapshot.words.contains { $0.state == .final }
    }

    func transcribe(_ origin: SpeakJournalScope,
                    using capture: () async -> TranscriptionOutcome) async -> TranscriptionOutcome {
        guard scope == origin, phase == .finishing else { return .nothingHeard }
        let transcription = SpeakJournalTranscription(
            origin: origin,
            isAuthorized: { [weak self] in
                guard let self, self.scope == origin, self.phase == .finishing else { return false }
                return self.authorization?() ?? false
            },
            retainRecording: { [weak self] url in self?.retainFallbackRecording(url, origin: origin) }
        )
        return await SpeakJournalTranscription.$active.withValue(transcription) { await capture() }
    }

    private func retainFallbackRecording(_ source: URL, origin: SpeakJournalScope) {
        guard origin.saveAudio, scope == origin, phase == .finishing, authorization?() == true, fallbackRecording == nil else { return }
        let destination = FileManager.default.temporaryDirectory.appendingPathComponent("journal-\(origin.sessionID).m4a")
        do {
            try FileManager.default.copyItem(at: source, to: destination)
            #if os(iOS)
            try FileManager.default.setAttributes([.protectionKey: FileProtectionType.complete], ofItemAtPath: destination.path)
            #endif
            fallbackRecording = destination
        } catch {
            try? FileManager.default.removeItem(at: destination)
        }
    }

    /// The view rechecks its current scope after capture drains. Duplicate finish
    /// callbacks, old recognizers, and cancelled work cannot claim this close.
    func settle(_ origin: SpeakJournalScope, context: SpeakJournalContext) -> Bool {
        guard phase == .finishing, isCurrent(origin, context: context) else { return false }
        phase = .closed
        return true
    }

    func finish(_ origin: SpeakJournalScope, outcome: TranscriptionOutcome, reason: SpeakEndReason, store: AppStore) async -> Bool {
        await finish(origin, outcome: outcome, reason: reason, currentContext: { store.speakJournalContext }, store: store)
    }

    func finish(_ origin: SpeakJournalScope, outcome: TranscriptionOutcome, reason: SpeakEndReason,
                currentContext: @escaping () -> SpeakJournalContext, store: AppStore? = nil,
                capturedSeconds: TimeInterval? = nil) async -> Bool {
        guard scope == origin, phase == .finishing, permitsEvents(from: origin) else { return false }
        if !timeline.snapshot.words.contains(where: { $0.state == .final }), case let .text(text) = outcome {
            timeline = SpeakTranscriptTimeline()
            _ = timeline.apply(.fromText(text))
        }
        let final = timeline.finish()
        process(final, origin: origin, ended: true)
        let clock = ContinuousClock()
        let deadline = clock.now.advanced(by: .milliseconds(750))
        while !detectionTasks.isEmpty, clock.now < deadline, permitsEvents(from: origin), !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(25))
        }
        var recording = fallbackRecording
        fallbackRecording = nil
        #if os(iOS)
        if origin.saveAudio, recording == nil, plan?.source == .chunked {
            recording = await SpeakJournalRecording.takeRecording(origin.sessionID)
        }
        #endif
        defer {
            if let recording { try? FileManager.default.removeItem(at: recording) }
            #if os(iOS)
            SpeakChunkedCapture.unregister(sessionID: origin.sessionID)
            #endif
        }
        guard !Task.isCancelled, settle(origin, context: currentContext()) else { return false }
        for task in detectionTasks.values { task.cancel() }
        let localNative: Set<Int>
        if JournalLanguageID.supports(target: origin.context.targetLanguage, native: origin.context.nativeLanguage),
           let languageID = localLanguageID() {
            localNative = languageID.nativeIndices(words: final.words, sentences: final.sentences,
                                                   answered: detector?.answeredRanges ?? [])
        } else {
            localNative = []
        }
        let spans = CodeSwitchSegmenter.segment(words: final.words, options: segmentOptions(origin: origin, ended: true),
                                               detected: detector?.known ?? [], localNativeIndices: localNative)
        let start = recordedAt ?? origin.startedAt
        let end = endedAt ?? now()
        let session = SpeakSession(id: origin.sessionID, language: origin.context.targetLanguage,
                                   nativeLanguage: origin.context.nativeLanguage, level: origin.context.level,
                                   promptId: origin.prompt?.id, mode: .speech, activity: origin.activity,
                                   route: plan?.decision.route ?? .ownPipeline, startedAt: start, endedAt: end, endedBy: reason,
                                   words: CodeSwitchSegmenter.retagged(final.words, spans: spans), sentences: final.sentences,
                                   spans: spans, bridges: shownBridges, audioSeconds: max(0, capturedSeconds ?? end.timeIntervalSince(start)))
        finalizedText = session.words.isEmpty ? nil : session.words.map(\.text).joined(separator: " ")
        guard !session.words.isEmpty || recording != nil else { return true }
        let canAnalyze = store != nil && origin.context.accountID != nil
            && (session.audioSeconds ?? 0) >= Tuning.speakMinSecondsForRecap
            && session.words.filter { $0.state == .final }.count >= Tuning.speakMinTargetWordsForRecap
        let evidence = origin.context.pack == store?.activeSpeakEvidencePack
            ? store?.speakJournalAnalysisEvidence(for: session, now: end) : nil
        let booking = store?.journalBookingOrigin(for: session, context: origin.context, matches: evidence?.matches)
        do {
            let entry = try await archive.finish(key: origin.archiveKey, generation: origin.generation, session: session,
                                                 recordingURL: origin.saveAudio ? recording : nil,
                                                 analysisPending: canAnalyze, analysisEvidence: evidence,
                                                 evidenceOrigin: booking, evidenceAuthorization: booking == nil ? nil : origin.context)
            if scope == origin {
                savedEntry = true
                recap = entry.recap
                let buffered = lateBridges
                lateBridges.removeAll()
                for hint in buffered where permitsEvents(from: origin) { await saveLateHint(hint, origin: origin) }
            }
            if let store {
                if entry.recap.state == .shell {
                    analyze(entry, origin: origin, store: store, currentContext: currentContext)
                } else {
                    store.recordJournalEvidence(entry, authorizedBy: origin.context, current: currentContext())
                }
            }
            #if os(iOS)
            try? await archive.thin(ownerID: origin.context.ownerID, language: origin.context.targetLanguage,
                                    makeHighlight: { source, destination, seconds in
                try await SpeakJournalRecording.highlight(source: source, destination: destination, seconds: seconds)
            })
            #endif
        } catch {
            if scope == origin { archiveSaveFailed = true }
        }
        return scope == origin
    }

    private func saveLateHint(_ result: SpeakHintResult, origin: SpeakJournalScope) async {
        let hint = ShownBridge(range: result.range, span: result.span, fragment: result.display.fragment,
                               replaceBefore: result.replaceBefore, lemmaIds: result.lemmaIds, shownAt: 0)
        try? await archive.applyLateHint(key: origin.archiveKey, generation: origin.generation, hint: hint)
        if let entry = try? await archive.entry(for: origin.archiveKey), permitsEvents(from: origin) {
            recap = entry.recap
        }
    }

    private func analyze(_ entry: SpeakArchiveEntry, origin: SpeakJournalScope, store: AppStore,
                         currentContext: @escaping @MainActor () -> SpeakJournalContext) {
        guard let account = origin.context.accountID else { return }
        let archive = self.archive
        // Closing created a private entry. A valid reply can update that entry
        // after the view left, with a fresh owner/consent and existence check.
        Task { [weak self, weak store] in
            let authorized: @Sendable () async -> Bool = {
                let current = await currentContext()
                return current.ownerID == origin.context.ownerID
                    && current.processingConsent == origin.context.processingConsent
                    && current.assignmentContextID == origin.context.assignmentContextID
            }
            guard await authorized() else { return }
            if let updated = try? await archive.retryAnalysis(key: entry.key, generation: entry.generation,
                                                               accountID: account, isAuthorized: authorized) {
                if self?.permitsEvents(from: origin) == true { self?.recap = updated.recap }
                if let store {
                    store.recordJournalEvidence(updated, authorizedBy: origin.context, current: currentContext())
                }
            } else if await authorized(),
                      let updated = try? await archive.markAnalysisIncomplete(key: entry.key, generation: entry.generation) {
                if self?.permitsEvents(from: origin) == true { self?.recap = updated.recap }
                if let store {
                    store.recordJournalEvidence(updated, authorizedBy: origin.context, current: currentContext())
                }
            }
        }
    }

    func cancel() {
        #if os(iOS)
        if let scope {
            SpeakChunkedCapture.unregister(sessionID: scope.sessionID)
            SpeakJournalRecording.discard(scope.sessionID)
        }
        #endif
        for task in detectionTasks.values { task.cancel() }
        detectionTasks.removeAll()
        scheduler?.cancel()
        scheduler = nil
        offered.removeAll()
        hintRevision = 0
        if let fallbackRecording { try? FileManager.default.removeItem(at: fallbackRecording) }
        fallbackRecording = nil
        authorization = nil
        plan = nil
        timeline = SpeakTranscriptTimeline()
        recognition = nil
        detector = nil
        sourceLanguages = []
        vocabulary = nil
        revision = 0
        activeHint = nil
        liveHint = nil
        shownBridges.removeAll()
        lateBridges.removeAll()
        recap = nil
        finalizedText = nil
        archiveSaveFailed = false
        recordedAt = nil
        endedAt = nil
        savedEntry = false
        scope = nil
        phase = .idle
    }
}
