import Foundation
import Testing
@testable import Okiri

@MainActor
struct SpeakJournalTests {
    private func context(target: String = "fr", owner: String = "guest:fixture",
                         consent: ConsentRecord? = nil, assignment: String? = nil) -> SpeakJournalContext {
        SpeakJournalContext(ownerID: owner, targetLanguage: target, nativeLanguage: "en", level: .A2,
                            processingConsent: consent, trainingConsent: nil, assignmentContextID: assignment)
    }

    @Test func guidedScopeSettlesOnceAndFreeEntryGetsNewIdentity() throws {
        let journal = SpeakJournal()
        let prompt = SpeakingPrompt(id: "fixture-prompt", text: "Décris le trajet.",
                                    challenge: "Donne deux détails.", vocabularyFocus: [])
        let guided = try #require(journal.begin(context: context(), prompt: prompt))
        #expect(guided.prompt == prompt)
        #expect(journal.begin(context: context(), prompt: nil) == nil)
        #expect(journal.beginFinish(guided))
        #expect(!journal.beginFinish(guided))
        #expect(journal.settle(guided, context: context()))
        #expect(!journal.settle(guided, context: context()))

        let free = try #require(journal.begin(context: context(), prompt: nil))
        #expect(free.prompt == nil)
        #expect(free.sessionID != guided.sessionID)
        #expect(free.generation > guided.generation)
        #expect(!journal.beginFinish(guided))
    }

    @Test func archivedAudioDurationExcludesPausesAndPreservesTheEndDate() async throws {
        let clock = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let assist = SpeakJournalAssist(segment: { _, _, _ in nil }, bridge: { _, _, _ in throw CancellationError() })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { clock.now }, localLanguageID: { nil })
        let french = context(consent: ConsentRecord(version: 1, grantedAt: clock.now))
        let scope = try #require(journal.begin(context: french, prompt: nil, now: clock.now))
        journal.configure(scope, plan: .journal(language: "fr", nativeLanguage: "en", table: .empty), isAuthorized: { true })
        clock.now += 670
        #expect(journal.beginFinish(scope))
        #expect(await journal.finish(scope, outcome: .text("Je rentre maintenant."), reason: .swipe,
                                     currentContext: { french }, capturedSeconds: 19.75))
        let entry = try #require(await archive.entry(for: scope.archiveKey))
        #expect(entry.session.audioSeconds == 19.75)
        #expect(entry.session.endedAt == clock.now)
    }

    @Test func cancellationAndContextChangesRejectPriorResult() throws {
        let journal = SpeakJournal()
        let granted = ConsentRecord(version: 1, grantedAt: Date(timeIntervalSince1970: 0))
        let original = context(consent: granted, assignment: "fixture-assignment")
        let french = try #require(journal.begin(context: original, prompt: nil))
        #expect(journal.beginFinish(french))
        #expect(!journal.settle(french, context: context(consent: granted)))
        #expect(!journal.settle(french, context: context(assignment: "fixture-assignment")))
        #expect(!journal.settle(french, context: context(owner: "guest:next", consent: granted, assignment: "fixture-assignment")))
        journal.cancel()
        let spanish = try #require(journal.begin(context: context(target: "es"), prompt: nil))
        #expect(!journal.settle(french, context: spanish.context))
        #expect(journal.isCurrent(spanish, context: spanish.context))
    }

    #if DEBUG
    @Test func providerReplayShowsPriorSentenceHintWhileNextSentenceContinues() async throws {
        let clock = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let pending = PendingBridge()
        defer { pending.resolve() }
        var detections: [SpanDetectionRequest] = []
        let assist = SpeakJournalAssist(segment: { request, _, authorized in
            guard authorized() else { return nil }
            detections.append(request)
            return SpanDetectionResponse(spans: [], sessionId: request.sessionId, generation: request.generation,
                                         revision: request.revision, range: request.range)
        }, bridge: { request, _, _ in
            clock.requests.append(request)
            return await pending.request(request)
        })
        let archive = SpeakArchive(root: root)
        let journal = SpeakJournal(assist: assist, archive: archive, now: { clock.now }, localLanguageID: { nil })
        let french = context(consent: ConsentRecord(version: 1, grantedAt: clock.now))
        let prompt = SpeakingPrompt(id: "fixture-feed", text: "Raconte ta journée.", challenge: "", vocabularyFocus: [])
        let scope = try #require(journal.begin(context: french, prompt: prompt, now: clock.now))
        let table = SpeakJournalReplay.table
        let plan = SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true)
        journal.configure(scope, plan: plan, table: table, isAuthorized: { true })
        let packets = SpeakJournalReplay.packets(for: scope)
        journal.receive(packets[0], from: scope)
        journal.receive(packets[1], from: scope)
        await Task.yield()
        #expect(clock.requests.isEmpty)
        #expect(detections.isEmpty)

        clock.now += 1.7
        journal.receive(packets[2], from: scope)
        journal.receive(packets[3], from: scope)
        try await waitUntil { pending.pending != nil }
        let bridge = try #require(clock.requests.first)
        #expect(bridge.sessionId == scope.sessionID)
        #expect(bridge.generation == scope.generation)
        #expect(bridge.span == "hardware store")
        #expect(bridge.before == "Hier je suis allé au")
        #expect(bridge.after == "pour réparer.")
        #expect(bridge.range == SpeakWordRange(5, 6))

        clock.now += 1.1
        journal.receive(packets[4], from: scope)
        pending.resolve()
        try await waitUntil { journal.liveHint != nil }
        #expect(journal.displayLatencies.isEmpty)
        let live = try #require(journal.liveHint)
        #expect(live.text == SpeakJournalReplay.hint)
        let receipt = try #require(journal.markHintDisplayed(live))
        #expect(abs(receipt.shownAt - 2.8) < 0.001)
        #expect(abs(receipt.spanEndToDisplay - 1.6) < 0.001)
        #expect(journal.markHintDisplayed(live) == nil)
        #expect(journal.beginFinish(scope))
        #expect(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french }))

        let entry = try #require(await SpeakArchive(root: root).entry(for: scope.archiveKey))
        #expect(entry.session.activity == .journal)
        #expect(entry.session.promptId == prompt.id)
        #expect(entry.session.words.map(\.text).joined(separator: " ") == "Hier je suis allé au hardware store pour réparer. Ensuite je rentre.")
        #expect(entry.session.words.last?.lang == .unsure)
        #expect(entry.session.sentences == [SpeakWordRange(0, 8), SpeakWordRange(9, 11)])
        #expect(entry.session.bridges.map(\.fragment) == [SpeakJournalReplay.hint])
        #expect(entry.session.bridges.first?.shownAt == receipt.shownAt)
        #expect(clock.requests.count == 1)
        #expect(detections.map { $0.words.map(\.w).joined(separator: " ") } == [
            "Hier je suis allé au hardware store pour réparer.", SpeakJournalReplay.continued,
        ])
    }

    @Test(arguments: [false, true], [false, true])
    func provisionalRecognitionFallsBackOrCancelsWithoutLeavingLocalAudio(_ cancelled: Bool, _ saveAudio: Bool) async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let source = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let audio = Data([5, 1, 4])
        try audio.write(to: source)
        defer {
            try? FileManager.default.removeItem(at: root)
            try? FileManager.default.removeItem(at: source)
        }
        let assist = SpeakJournalAssist(segment: { _, _, _ in nil }, bridge: { _, _, _ in
            Issue.record("Provisional words must not trigger assistance")
            throw CancellationError()
        })
        let archive = SpeakArchive(root: root)
        let journal = SpeakJournal(assist: assist, archive: archive, localLanguageID: { nil })
        let french = context(consent: ConsentRecord(version: 1, grantedAt: Date()))
        // Exercise the default when no one chose to save this recording.
        let scope = try #require(saveAudio
            ? journal.begin(context: french, prompt: nil, saveAudio: true)
            : journal.begin(context: french, prompt: nil))
        let table = SpeakJournalReplay.table
        #expect(SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: false).source == .afterSession)
        journal.configure(scope, plan: .journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true),
                          table: table, isAuthorized: { true })
        journal.receive(try #require(SpeakJournalReplay.packets(for: scope).first), from: scope)
        #expect(!journal.hasSettledRecognition(scope))
        #expect(journal.beginFinish(scope))
        let outcome = await journal.transcribe(scope) {
            SpeakJournalTranscription.active?.retainRecording(source)
            return .text("Je rentre maintenant.")
        }
        let provisional = FileManager.default.temporaryDirectory.appendingPathComponent("journal-\(scope.sessionID).m4a")
        #expect(FileManager.default.fileExists(atPath: provisional.path) == saveAudio)
        if cancelled { journal.cancel() }
        let finished = await journal.finish(scope, outcome: outcome, reason: .swipe, currentContext: { french })
        #expect(finished == !cancelled)
        #expect(!FileManager.default.fileExists(atPath: provisional.path))
        if cancelled {
            #expect(try await archive.entry(for: scope.archiveKey) == nil)
        } else {
            let entry = try #require(await archive.entry(for: scope.archiveKey))
            #expect(entry.session.words.map(\.text) == ["Je", "rentre", "maintenant."])
            #expect(entry.session.bridges.isEmpty)
            let recording = try await archive.recordingURL(for: scope.archiveKey)
            if saveAudio {
                let url = try #require(recording)
                #expect(try Data(contentsOf: url) == audio)
            } else {
                #expect(recording == nil)
            }
        }
    }
    #endif

    @Test func liveMixedLanguageReplayClosesAndReopensUnderOriginalScope() async throws {
        let date = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let assist = SpeakJournalAssist(segment: { request, _, authorized in
            guard authorized(), let word = request.words.first(where: { $0.w == "ferretería" }) else {
                return SpanDetectionResponse(spans: [], sessionId: request.sessionId, generation: request.generation,
                                             revision: request.revision, range: request.range)
            }
            let spanish = DetectedSpan(range: SpeakWordRange(word.i, word.i), lang: .unsure, said: word.w, sourceLanguage: "es")
            return SpanDetectionResponse(spans: [spanish], sessionId: request.sessionId, generation: request.generation,
                                         revision: request.revision, range: request.range)
        }, bridge: { request, _, _ in
            date.requests.append(request)
            return BridgeResponse(aside: false, isTargetWord: false, candidates: [
                BridgeCandidate(replaceBefore: 1, fragment: "à la quincaillerie", lex: SpeakLex(lemmaIds: [42], bands: [7]))
            ])
        })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { date.now })
        let consent = ConsentRecord(version: 1, grantedAt: date.now)
        let store = EngineFixtures.store(concepts: [], gaps: [])
        let french = context(owner: store.speakJournalContext.ownerID, consent: consent)
        let prompt = SpeakingPrompt(id: "fixture-feed", text: "Raconte ton trajet.", challenge: "", vocabularyFocus: [])
        let scope = try #require(journal.begin(context: french, prompt: prompt, now: date.now))
        let table = SpeakRoutingTable(version: 2, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged, "es": .liveTagged])
        let plan = SpeakTranscriptPlan.journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true)
        journal.configure(scope, plan: plan, table: table, isAuthorized: { true })
        let first = event(0, ["Hier", "je", "suis", "allé", "au", "hardware", "store", "pour."], native: 5...6)
        date.now += 2.2
        journal.receive(first, from: scope)
        journal.receive(first, from: scope)
        try await waitUntil { journal.liveHint != nil }
        let live = try #require(journal.liveHint)
        #expect(live.text == "à la quincaillerie")
        #expect(journal.displayLatencies.isEmpty)
        date.now += 0.4
        let receipt = try #require(journal.markHintDisplayed(live))
        #expect(journal.markHintDisplayed(live) == nil)
        #expect(abs(receipt.shownAt - 2.6) < 0.001)
        #expect(abs(receipt.spanEndToDisplay - 1.2) < 0.001)
        #expect(journal.displayLatencies.count == 1)
        #expect(abs((journal.displayLatencies.first ?? 0) - 1.2) < 0.001)

        date.now += 3
        journal.receive(event(1, ["Ensuite", "la", "ferretería", "a", "fermé."]), from: scope)
        try await waitUntil { journal.liveHint?.id != live.id && journal.liveHint != nil }
        journal.markHintDisplayed(try #require(journal.liveHint))
        #expect(date.requests.count == 2)
        #expect(date.requests.last?.sourceLanguage == "es")
        date.now += 20
        #expect(journal.beginFinish(scope))
        #expect(journal.liveHint == nil)
        #expect(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french }, store: store))
        #expect(!(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french }, store: store)))
        let reopened = SpeakArchive(root: root)
        let saved = try #require(await reopened.entry(for: scope.archiveKey))
        #expect(saved.session.promptId == prompt.id)
        #expect(saved.session.bridges.map(\.fragment) == ["à la quincaillerie", "à la quincaillerie"])
        #expect(saved.session.words.first(where: { $0.text == "ferretería" })?.sourceLanguage == "es")
        #expect(try await reopened.entries(ownerID: french.ownerID, language: "es").isEmpty)
        let phrase = try #require(store.speakEvidenceLedger(language: "fr").phraseTargets.first)
        #expect(phrase.text == "à la quincaillerie")
        #expect(phrase.timesNeeded == 1)
        #expect(store.speakEvidenceLedger(language: "es").phraseTargets.isEmpty)
    }

    @Test func cancelledCaptureIgnoresOldRecognitionAndNeverArchivesIt() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let journal = SpeakJournal(archive: archive)
        let consent = ConsentRecord(version: 1, grantedAt: Date())
        let french = try #require(journal.begin(context: context(consent: consent), prompt: nil))
        journal.configure(french, plan: .journal(language: "fr", nativeLanguage: "en", table: .empty), isAuthorized: { true })
        journal.cancel()
        let spanish = try #require(journal.begin(context: context(target: "es", consent: consent), prompt: nil))
        journal.configure(spanish, plan: .journal(language: "es", nativeLanguage: "en", table: .empty), isAuthorized: { true })
        journal.receive(event(0, ["Cancelled", "fixture."]), from: french)
        #expect(journal.liveHint == nil)
        #expect(!(await journal.finish(french, outcome: .text("Cancelled fixture."), reason: .swipe, currentContext: { spanish.context })))
        #expect(try await archive.entry(for: french.archiveKey) == nil)
    }

    @Test func pendingHintCannotReachNewTargetAfterContextSwitch() async throws {
        let date = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let bridge = PendingBridge()
        defer { bridge.resolve() }
        let assist = SpeakJournalAssist(segment: { _, _, _ in nil }, bridge: { request, _, authorized in
            try #require(authorized())
            return await bridge.request(request)
        })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { date.now })
        let consent = ConsentRecord(version: 1, grantedAt: date.now)
        let french = context(consent: consent)
        let spanish = context(target: "es", consent: consent)
        var active = french
        let table = SpeakRoutingTable(version: 2, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged, "es": .liveTagged])
        let prompt = SpeakingPrompt(id: "fixture-feed", text: "Raconte ton trajet.", challenge: "", vocabularyFocus: [])
        let old = try #require(journal.begin(context: french, prompt: prompt, now: date.now))
        journal.configure(old, plan: .journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true),
                          table: table, isAuthorized: { french.hasSameAuthorization(as: active) })
        date.now += 2.6
        journal.receive(event(0, ["Hier", "je", "suis", "allé", "au", "hardware", "store", "pour."], native: 5...6), from: old)
        try await waitUntil { bridge.pending != nil }
        #expect(bridge.origin == old.sessionID)
        #expect(journal.liveHint == nil)

        active = spanish
        #expect(!journal.isCurrent(old, context: active))
        journal.cancel()
        let current = try #require(journal.begin(context: spanish, prompt: nil, now: date.now))
        journal.configure(current, plan: .journal(language: "es", nativeLanguage: "en", table: table, liveStreaming: true),
                          table: table, isAuthorized: { spanish.hasSameAuthorization(as: active) })
        bridge.resolve()
        try await waitUntil { bridge.returned }
        journal.receive(event(0, ["Hoy", "caminé."]), from: current)
        #expect(journal.liveHint == nil)
        #expect(journal.displayLatencies.isEmpty)
        #expect(journal.beginFinish(current))
        #expect(await journal.finish(current, outcome: .nothingHeard, reason: .swipe, currentContext: { active }))
        #expect(try await archive.entry(for: old.archiveKey) == nil)
        let saved = try #require(await archive.entry(for: current.archiveKey))
        #expect(saved.session.words.map(\.text) == ["Hoy", "caminé."])
        #expect(saved.session.bridges.isEmpty)
        #expect(!saved.recap.everything.contains { $0.kind == .bridge })
    }

    @Test(arguments: [false, true])
    func readyHintCrossingRenderCutoffGoesToRecapUnlessSuperseded(_ superseded: Bool) async throws {
        let date = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let detector = PendingDetection()
        defer { detector.resolve() }
        let assist = SpeakJournalAssist(segment: { request, _, _ in
            guard superseded else { return nil }
            return await detector.request(request)
        }, bridge: { _, _, _ in PendingBridge.answer })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { date.now })
        let french = context(consent: ConsentRecord(version: 1, grantedAt: date.now))
        let scope = try #require(journal.begin(context: french, prompt: nil, now: date.now))
        let table = SpeakRoutingTable(version: 2, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged])
        journal.configure(scope, plan: .journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true),
                          table: table, isAuthorized: { true })
        date.now += 2.6
        journal.receive(event(0, ["Hier", "je", "suis", "allé", "au", "hardware", "store", "pour."], native: 5...6), from: scope)
        try await waitUntil { journal.liveHint != nil }
        let pending = try #require(journal.liveHint)
        date.now += 4.81 // 6.01 seconds after the span ended.
        #expect(journal.markHintDisplayed(pending) == nil)
        #expect(journal.liveHint == nil)
        #expect(journal.displayLatencies.isEmpty)
        if superseded {
            try await waitUntil { detector.pending != nil }
            detector.resolve()
        }
        #expect(journal.beginFinish(scope))
        #expect(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french }))
        let saved = try #require(await archive.entry(for: scope.archiveKey))
        #expect(saved.session.bridges.isEmpty)
        let late = saved.recap.everything.first { $0.kind == .bridge }
        if superseded {
            #expect(late == nil)
        } else {
            #expect(late?.range == SpeakWordRange(5, 6))
            #expect(late?.better == "à la quincaillerie")
        }
    }

    @Test func delayedReplyEnrichesTheOriginalArchiveAfterFinish() async throws {
        let date = ReplayClock()
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let archive = SpeakArchive(root: root)
        let bridge = PendingBridge()
        defer { bridge.resolve() }
        let assist = SpeakJournalAssist(segment: { _, _, _ in nil }, bridge: { request, _, _ in await bridge.request(request) })
        let journal = SpeakJournal(assist: assist, archive: archive, now: { date.now })
        let french = context(consent: ConsentRecord(version: 1, grantedAt: date.now))
        let scope = try #require(journal.begin(context: french, prompt: nil, now: date.now))
        let table = SpeakRoutingTable(version: 2, agentLanguages: [], recognisers: ["fr": .liveTagged, "en": .liveTagged])
        journal.configure(scope, plan: .journal(language: "fr", nativeLanguage: "en", table: table, liveStreaming: true),
                          table: table, isAuthorized: { true })
        date.now += 2.6
        journal.receive(event(0, ["Hier", "je", "suis", "allé", "au", "hardware", "store", "pour."], native: 5...6), from: scope)
        try await waitUntil { bridge.pending != nil }
        #expect(journal.beginFinish(scope))
        #expect(await journal.finish(scope, outcome: .nothingHeard, reason: .swipe, currentContext: { french }))
        #expect(try await archive.entry(for: scope.archiveKey) != nil)

        date.now += 4.81
        bridge.resolve()
        try await waitUntil { journal.recap?.everything.contains { $0.kind == .bridge } == true }
        #expect(journal.liveHint == nil)
        #expect(journal.displayLatencies.isEmpty)
        let reopened = SpeakArchive(root: root)
        let original = try #require(await reopened.entry(for: scope.archiveKey))
        #expect(original.session.bridges.isEmpty)
        #expect(original.recap.everything.first { $0.kind == .bridge }?.better == "à la quincaillerie")
        #expect(try await reopened.entries(ownerID: french.ownerID, language: "es").isEmpty)
    }

    @Test func closeUsesShippedFrenchEnglishExamplesOnlyForUnansweredDetection() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let contentURL = try #require([
            Bundle.main.url(forResource: "FoundationContent", withExtension: "json"),
            URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("Okiri/Resources/FoundationContent.json"),
            URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Resources/FoundationContent.json"),
        ].compactMap { $0 }.first { FileManager.default.fileExists(atPath: $0.path) })
        let languageID = try JournalLanguageID(content: FoundationContentLoader.load(from: contentURL))
        let transcript = "Je voudrais coffee with bread puis Claude dit ‘with bread’ et cherche ferretería ou coffee."
        let consent = ConsentRecord(version: 1, grantedAt: Date())
        let cases = [(target: "fr", detectorAnswered: false, expected: ["coffee", "with", "bread"]),
                     (target: "fr", detectorAnswered: true, expected: []),
                     (target: "es", detectorAnswered: false, expected: [])]
        for sample in cases {
            let archive = SpeakArchive(root: root)
            let assist = SpeakJournalAssist(segment: { request, _, _ in
                guard sample.detectorAnswered else { return nil }
                return SpanDetectionResponse(spans: [], sessionId: request.sessionId, generation: request.generation,
                                             revision: request.revision, range: request.range)
            }, bridge: { _, _, _ in
                Issue.record("The close-time lexical fallback must not request a live bridge")
                return BridgeResponse(aside: false, isTargetWord: false, candidates: [])
            })
            var lexiconLoads = 0
            let journal = SpeakJournal(assist: assist, archive: archive, localLanguageID: {
                lexiconLoads += 1
                return languageID
            })
            let original = context(target: sample.target, consent: consent)
            let scope = try #require(journal.begin(context: original, prompt: nil))
            journal.configure(scope, plan: .journal(language: sample.target, nativeLanguage: "en", table: .empty), isAuthorized: { true })
            #expect(journal.beginFinish(scope))
            #expect(await journal.finish(scope, outcome: .text(transcript), reason: .swipe, currentContext: { original }))
            #expect(journal.liveHint == nil)
            #expect(lexiconLoads == (sample.target == "fr" ? 1 : 0))

            let reopened = SpeakArchive(root: root)
            let entry = try #require(await reopened.entry(for: scope.archiveKey))
            #expect(entry.session.words.filter { $0.lang == .native }.map(\.text) == sample.expected)
            #expect(SpeakAnalysisClient.request(for: entry.session).words.filter { $0.l == .native }.map(\.w) == sample.expected)
            #expect(entry.session.words.allSatisfy { $0.sourceLanguage == nil })
        }
    }

    private func event(_ sequence: Int, _ tokens: [String], native: ClosedRange<Int>? = nil) -> SpeakTimelineEvent {
        let words = tokens.enumerated().map { offset, token in
            let start = Double(sequence * 3) + Double(offset) * 0.2
            return SpokenWord(index: offset, text: token, start: start, end: start + 0.2, confidence: 0.95,
                              lang: native?.contains(offset) == true ? .native : .target)
        }
        return SpeakTimelineEvent(sequence: sequence, revision: 1, words: words, sentences: [SpeakWordRange(0, words.count - 1)], isFinal: true)
    }

    private func waitUntil(_ condition: () -> Bool) async throws {
        // Counted, not timed: every pass needs the main actor, so a loaded full run (long main-actor
        // simulations in other suites) slows the loop down instead of exhausting a wall-clock deadline.
        for _ in 0..<4000 where !condition() { try await Task.sleep(for: .milliseconds(1)) }
        try #require(condition())
    }

    private final class ReplayClock {
        var now = Date(timeIntervalSince1970: 100)
        var requests: [BridgeRequest] = []
    }

    private final class PendingBridge {
        static let answer = BridgeResponse(aside: false, isTargetWord: false, candidates: [
            BridgeCandidate(replaceBefore: 1, fragment: "à la quincaillerie", lex: nil)
        ])
        var origin: String?
        var pending: CheckedContinuation<BridgeResponse, Never>?
        var returned = false

        func request(_ request: BridgeRequest) async -> BridgeResponse {
            origin = request.sessionId
            defer { returned = true }
            return await withCheckedContinuation { pending = $0 }
        }

        func resolve() {
            let waiting = pending
            pending = nil
            waiting?.resume(returning: Self.answer)
        }
    }

    private final class PendingDetection {
        var pending: CheckedContinuation<SpanDetectionResponse?, Never>?
        private var submitted: SpanDetectionRequest?

        func request(_ request: SpanDetectionRequest) async -> SpanDetectionResponse? {
            submitted = request
            return await withCheckedContinuation { pending = $0 }
        }

        func resolve() {
            guard let request = submitted, let waiting = pending else { return }
            pending = nil
            let aside = DetectedSpan(range: SpeakWordRange(5, 6), lang: .unsure, said: "hardware store", aside: true)
            waiting.resume(returning: SpanDetectionResponse(spans: [aside], sessionId: request.sessionId,
                                                           generation: request.generation, revision: request.revision,
                                                           range: request.range))
        }
    }
}
