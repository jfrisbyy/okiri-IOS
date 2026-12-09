import Foundation
import Testing
@testable import Okiri

@MainActor
struct ScriptTeachingFeedTests {
    private func korean() throws -> TargetLanguageConfig {
        try synthetic(code: "ko", displayName: "Korean")
    }

    private func synthetic(code: String, displayName: String) throws -> TargetLanguageConfig {
        let surfaces = Dictionary(uniqueKeysWithValues: TargetSurface.activationRequirements.map {
            ($0.rawValue, SurfaceEvidence(status: .ready, reason: "Synthetic test configuration"))
        })
        return try #require(TargetLanguageConfig(profile: TargetLanguageProfile(
            code: code, displayName: displayName, configVersion: ScriptTeachingFixture.revision,
            packVersion: ScriptTeachingFixture.revision, provenance: .synthetic, textLanguageTag: code,
            rightToLeft: false, analyzerID: nil, capabilities: [], surfaces: surfaces
        )))
    }

    private func videos() -> [FeedItem] {
        (1...9).map { index in
            FeedItem(id: "script-teaching-test-video-\(index)", kind: .clip, topic: .entertainment,
                     level: .A1, title: "Fixture clip",
                     source: FeedSource(creator: "Fixture creator \(index)", platform: .youtube, url: nil),
                     video: FeedVideo(videoId: "fixture-\(index)", durationSeconds: 60, isShort: false,
                                      thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false))
        }
    }

    @Test func normalFeedLoadInsertsSharedCardAndPreservesExplicitFilters() async throws {
        let language = try korean()
        let pack = try #require(ScriptTeachingFixture.pack(for: language.code))
        let scope = ScriptTeachingScope(accountID: "fixture-learner", targetCode: language.code,
                                        activationID: UUID(), revision: pack.revision)
        let engine = try #require(ScriptTeachingEngine(scope: scope, pack: pack, allowsSynthetic: true))
        var progress = ScriptTeachingProgress(scope: scope)
        progress.recordEncounteredWords(ScriptTeachingFixture.encounteredWords(for: language.code))
        progress.recordEncounteredWordIDs(pack.items.compactMap(\.audio?.wordID))
        let offered = try #require(engine.nextFeedCard(progress: progress))
        #expect(engine.nextPractice(progress: progress) == offered)
        let feedCard = FeedItem.scriptLesson(offered, scope: scope)
        let clips = videos()
        let sources = FeedSources(fetch: { _ in FeedSourceBatch(items: clips) }, transcript: { _ in .noCaptions })
        let defaults = ScratchDefaults()
        let store = AppStore(persistence: defaults.defaults, languageRegistry: [.french, language],
                             allowsSyntheticLanguages: true)
        try #require(store.switchTargetLanguage(to: language.code, now: EngineFixtures.now))
        let model = FeedModel(store: store, sources: sources, seed: 7)
        model.scriptTeachingCard = { feedCard }
        await model.load(now: EngineFixtures.now)

        let position = try #require(model.items.firstIndex { $0.id == feedCard.id })
        #expect(position < 5)
        #expect(model.items.prefix(position).filter { $0.kind.isVideo }.count == Tuning.feedScriptTeachingEvery)
        #expect(model.items[position].scriptTeachingScope == scope)
        #expect(model.items[position].scriptTeaching == offered)
        #expect(model.items.dropFirst(position + 1).contains { $0.kind.isVideo })
        #expect(model.items.filter { $0.id == feedCard.id }.count == 1)

        let flowBeforePractice = model.flowState
        model.cardDidAppear(feedCard, now: EngineFixtures.now)
        model.cardDidDisappear(feedCard, now: EngineFixtures.now.addingTimeInterval(3))
        #expect(model.flowState == flowBeforePractice, "the legacy lesson recorder does not mark script practice skipped")

        store.feedTaste.hiddenKinds.insert(.microLesson)
        await model.refresh(now: EngineFixtures.now)
        #expect(!model.items.contains { $0.scriptTeaching != nil })
        #expect(model.items.contains { $0.kind.isVideo })

        store.feedTaste.hiddenKinds.remove(.microLesson)
        model.scriptTeachingCard = { nil }
        await model.refresh(now: EngineFixtures.now)
        #expect(!model.items.contains { $0.scriptTeaching != nil })
        #expect(model.items.contains { $0.kind.isVideo })
    }

    @Test func returningToFrenchKeepsBothLearnerRecordsAndScriptProgress() throws {
        let language = try korean()
        let defaults = ScratchDefaults()
        let registry: [TargetLanguageConfig] = [.french, language]
        let store = AppStore(persistence: defaults.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        store.feedTaste.markSeen("french-fixture-history")
        try #require(store.switchTargetLanguage(to: language.code, now: EngineFixtures.now))

        let pack = try #require(ScriptTeachingFixture.pack(for: language.code))
        let scope = ScriptTeachingScope(accountID: "fixture-learner", targetCode: language.code,
                                        activationID: UUID(), revision: pack.revision)
        let engine = try #require(ScriptTeachingEngine(scope: scope, pack: pack, allowsSynthetic: true))
        let item = try #require(pack.items.first { $0.kind == .typed })
        let answer = try #require(item.answers.first)
        let attempt = try #require(engine.open(item))
        var progress = ScriptTeachingProgress(scope: scope)
        let graded = engine.submit(attempt, response: .typed(answer), currentScope: scope, progress: &progress)
        #expect(graded.outcome == .produced)
        let ledger = ScriptTeachingProgressStore(defaults: defaults.defaults)
        try #require(ledger.save(progress, scope: scope))

        try #require(store.switchTargetLanguage(to: "fr", now: EngineFixtures.now))
        let restored = AppStore(persistence: defaults.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        #expect(restored.activeLanguageCode == "fr")
        #expect(restored.feedTaste.hasSeen("french-fixture-history"))
        #expect(ScriptTeachingFixture.pack(for: restored.activeLanguageCode) == nil)
        try #require(restored.switchTargetLanguage(to: language.code, now: EngineFixtures.now))
        let reactivation = ScriptTeachingScope(accountID: scope.accountID, targetCode: language.code,
                                               activationID: UUID(), revision: pack.revision)
        #expect(ScriptTeachingProgressStore(defaults: defaults.defaults).load(scope: reactivation) == progress)
    }

    @Test func scriptTraceRequiresTheLocalGlyphAndARealDirectedStroke() throws {
        let pack = try #require(ScriptTeachingFixture.pack(for: "ko"))
        let scope = ScriptTeachingScope(accountID: "fixture-learner", targetCode: "ko",
                                        activationID: UUID(), revision: pack.revision)
        let item = try #require(pack.items.first { $0.kind == .trace })
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let installed = try ScriptTeachingFixture.strokeAdapter(for: "ko", in: directory)
        let adapter = try #require(installed)
        let engine = try #require(ScriptTeachingEngine(scope: scope, pack: pack, strokeAssets: adapter,
                                                       allowsSynthetic: true))
        let noAssets = try #require(ScriptTeachingEngine(scope: scope, pack: pack, allowsSynthetic: true))
        #expect(noAssets.open(item) == nil)
        let guide = try #require(engine.traceGlyph(for: item)).guideStrokes
        var progress = ScriptTeachingProgress(scope: scope)

        let tap = try #require(engine.open(item))
        let tapped = engine.submit(tap, response: .trace(guide.map { Array($0.prefix(1)) }),
                                   currentScope: scope, progress: &progress)
        #expect(tapped.outcome == .incorrect)
        #expect(tapped.masteryEvidence.isEmpty)
        let backwards = try #require(engine.open(item))
        let reversed = engine.submit(backwards, response: .trace(guide.map { Array($0.reversed()) }),
                                     currentScope: scope, progress: &progress)
        #expect(reversed.outcome == .incorrect)
        let forward = try #require(engine.open(item))
        let traced = engine.submit(forward, response: .trace(guide), currentScope: scope, progress: &progress)
        #expect(traced.outcome == .produced)
        #expect(traced.traceResult == .accepted)
    }

    @Test func groupsAdvanceAfterIndependentRecognitionAndReturnToMediaBetweenCards() throws {
        let pack = try #require(ScriptTeachingFixture.pack(for: "ko"))
        let scope = ScriptTeachingScope(accountID: "fixture-learner", targetCode: "ko",
                                        activationID: UUID(), revision: pack.revision)
        let engine = try #require(ScriptTeachingEngine(scope: scope, pack: pack, allowsSynthetic: true))
        let first = try #require(pack.groups.first)
        let second = try #require(pack.groups.dropFirst().first)
        let recognition = pack.items.filter { $0.groupID == first.id && $0.kind.isRecognition }
        let last = try #require(recognition.last)
        var progress = ScriptTeachingProgress(scope: scope)
        progress.recordEncounteredWords(ScriptTeachingFixture.encounteredWords(for: "ko"))
        progress.recordEncounteredWordIDs(pack.items.compactMap(\.audio?.wordID))
        for item in recognition.dropLast() {
            let answer = try #require(item.answers.first)
            let attempt = try #require(engine.open(item))
            #expect(engine.submit(attempt, response: .choice(answer), currentScope: scope,
                                  progress: &progress).outcome == .recognized)
        }

        let answer = try #require(last.answers.first)
        let aided = try #require(engine.open(last))
        #expect(engine.submit(aided, response: .choice(answer), currentScope: scope,
                              assisted: true, progress: &progress).outcome == .aided)
        #expect(engine.nextFeedCard(progress: progress, clipsSinceLastCard: 4) == last)
        let independent = try #require(engine.open(last))
        #expect(engine.submit(independent, response: .choice(answer), currentScope: scope,
                              progress: &progress).outcome == .recognized)

        progress.recordFeedCardPresentation()
        for _ in 1..<Tuning.feedScriptTeachingEvery {
            progress.recordClip()
            #expect(engine.nextFeedCard(progress: progress) == nil, "the engine spaces cards like the feed ranker")
        }
        progress.recordClip()
        #expect(engine.nextFeedCard(progress: progress)?.groupID == second.id)
    }

    @Test func foreignOrUnspacedExerciseNeverTakesAMediaSlot() throws {
        let language = try korean()
        let pack = try #require(ScriptTeachingFixture.pack(for: language.code))
        let item = try #require(pack.items.first)
        let scope = ScriptTeachingScope(accountID: "fixture-learner", targetCode: language.code,
                                        activationID: UUID(), revision: pack.revision)
        let card = FeedItem.scriptLesson(item, scope: scope)
        let clips = videos()
        var ranker = FeedRanker(seed: 11)
        let french = FeedRankContext(level: .A1, taste: FeedTaste(), now: EngineFixtures.now,
                                    watchingUnlocked: false, language: .french)
        let otherLanguage = ranker.compose(candidates: clips, quickChecks: [], speakPrompts: [],
                                           context: french, scriptTeaching: card)
        #expect(!otherLanguage.items.contains { $0.scriptTeaching != nil })
        #expect(!otherLanguage.items.isEmpty)

        let korean = FeedRankContext(level: .A1, taste: FeedTaste(), now: EngineFixtures.now,
                                    watchingUnlocked: false, language: language)
        let twoClips = ranker.compose(candidates: Array(clips.prefix(2)), quickChecks: [], speakPrompts: [],
                                      context: korean, scriptTeaching: card)
        #expect(twoClips.items.map(\.kind) == [.clip, .clip])
        let next = ranker.compose(candidates: Array(clips.dropFirst(2).prefix(1)), quickChecks: [], speakPrompts: [],
                                  context: korean, cadence: twoClips.cadence, scriptTeaching: card)
        #expect(next.items.map(\.kind) == [.clip, .microLesson])
        #expect(next.cadence.videosSinceScriptTeaching == 0)
    }

    @Test(arguments: [("ko", "Korean"), ("ru", "Russian")])
    func missingScriptHostNeverCapsAScriptLearnerAtA1(code: String, displayName: String) throws {
        let language = try synthetic(code: code, displayName: displayName)
        #expect(GraderLanguageRules.rules(for: language).scriptComparison != .legacy)
        let defaults = ScratchDefaults()
        let store = AppStore(persistence: defaults.defaults, languageRegistry: [.french, language],
                             allowsSyntheticLanguages: true)
        try #require(store.switchTargetLanguage(to: language.code, now: EngineFixtures.now))
        let authored: [CEFRLevel: Set<String>] = [.A1: ["normal-a1"]]
        let certified = {
            LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["normal-a1"],
                                         scriptMilestoneMet: { store.scriptTeachingMilestoneMet })
        }

        #expect(store.scriptTeachingMilestone == nil)
        #expect(store.scriptTeachingMilestoneMet, "no reviewed script pack host: the gate stays open")
        #expect(certified() == .A2)

        var asked: [String] = []
        store.scriptTeachingMilestone = { asked.append($0); return false }
        #expect(!store.scriptTeachingMilestoneMet)
        #expect(certified() == .A1, "an installed host that reports the milestone unmet holds the learner at A1")
        #expect(asked.allSatisfy { $0 == language.code } && !asked.isEmpty)

        store.scriptTeachingMilestone = { _ in true }
        #expect(certified() == .A2)
    }

    @Test func certificationStillRequiresNormalA1ProofAndVocabulary() {
        let authored: [CEFRLevel: Set<String>] = [.A1: ["normal-a1"]]
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["normal-a1"],
                                             scriptMilestoneMet: { false }) == .A1)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: [],
                                             scriptMilestoneMet: { true }) == .A1)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["normal-a1"],
                                             scriptMilestoneMet: { true }, vocabularyHeld: { _ in false }) == .A1)
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: ["normal-a1"],
                                             scriptMilestoneMet: { true }) == .A2)
    }
}
