//
//  TranscriptLanguageTests.swift
//  OkiriTests
//
//  Wave 5 (privacy package): the caption waterfall follows the learner's ACTIVE
//  target language instead of French. Runs for French and the synthetic "xx"
//  language (`TargetLanguageConfig.testRuns`): every transport is asked for the
//  target's code, lines come back tagged `.target(code)`, the English stage is
//  asked for English and tagged `.english`, the translation pass tags its lines
//  with the target and names it in the prompt, and the feed asks for captions
//  in its own language. Caption text is placeholder tokens, not target-language text.
//

import Foundation
import Testing
@testable import Okiri

/// Records every transport call ("stage:lang").
nonisolated final class TransportLog: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [String] = []

    func append(_ entry: String) {
        lock.lock(); defer { lock.unlock() }
        stored.append(entry)
    }

    var entries: [String] {
        lock.lock(); defer { lock.unlock() }
        return stored
    }
}

@MainActor
struct TranscriptLanguageTests {
    private let now = EngineFixtures.now

    nonisolated private static func lines(_ prefix: String, count: Int = 3) -> [TranscriptSegment] {
        (0..<count).map { TranscriptSegment(id: "\(prefix)\($0)", text: "\(prefix)-w\($0)", start: Double($0) * 2, duration: 2) }
    }

    /// A transport where each stage answers only for the language `answers` names (nil: never), and logs every call.
    private func transport(log: TransportLog, shared: String? = nil, native: String? = nil, variant: String? = nil,
                           providerTranslated: String? = nil, english: Bool = false, provider: Bool = true,
                           backend: Bool = true) -> TranscriptService.Transport {
        TranscriptService.Transport(
            hasShared: true, hasProvider: provider, hasBackend: backend,
            shared: { _, lang in
                log.append("shared:\(lang)")
                return lang == shared ? .lines(Self.lines("s")) : .notServed(nil)
            },
            providerTranscript: { _, lang in
                log.append("provider:\(lang)")
                if lang == native { return .success(.init(segments: Self.lines("n"), availableLangs: [lang])) }
                if let variant, lang == variant { return .success(.init(segments: Self.lines("v"), availableLangs: [variant])) }
                if lang == "en" && english { return .success(.init(segments: Self.lines("e"), availableLangs: ["en"])) }
                return .success(.init(segments: [], availableLangs: variant.map { [$0] } ?? []))
            },
            providerTranslate: { _, lang in
                log.append("providerTranslate:\(lang)")
                return .success(lang == providerTranslated ? Self.lines("p") : [])
            },
            backendTranscript: { _, lang in
                log.append("backend:\(lang)")
                return .success([])
            },
            backendTranslate: { _, lang in
                log.append("backendTranslate:\(lang)")
                return .success([])
            }
        )
    }

    @Test func aPolicyRefusalStopsEveryAlternateCaptionSource() async {
        for code in ["store_mode", "not_in_pool"] {
            let log = TransportLog()
            var client = transport(log: log, native: "fr", english: true)
            client.shared = { _, _ in
                log.append("shared")
                return TranscriptService.sharedCaptionsOutcome(statusCode: 404,
                    data: Data("{\"status\":\"\(code)\"}".utf8), requested: "fr", videoId: "v")
            }
            let result = await TranscriptService.fetch(videoId: "v", languageCode: "fr", transport: client, retryDelay: 0)
            #expect(result == .noCaptions)
            #expect(log.entries == ["shared"])
        }
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theSharedCaptionsAreAskedForTheTargetLanguage(_ language: TargetLanguageConfig) async throws {
        let log = TransportLog()
        let result = await TranscriptService.fetch(videoId: "v", languageCode: language.code,
                                                   transport: transport(log: log, shared: language.code), retryDelay: 0)
        guard case .segments(let got, let lineLanguage, let origin) = result else { Issue.record("expected lines"); return }
        #expect(log.entries == ["shared:\(language.code)"])
        #expect(lineLanguage == .target(language.code))
        #expect(origin == .nativeFrench, "the video's own captions (in the target language)")
        #expect(got.allSatisfy { $0.language == .target(language.code) && $0.allowsWordLookup })
        #expect(language.accepts(lineLanguage), "the feed keeps them as its subtitles")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func eachStageAsksForTheTargetLanguageAndEnglishComesLast(_ language: TargetLanguageConfig) async throws {
        let code = language.code
        let log = TransportLog()
        let result = await TranscriptService.fetch(videoId: "v", languageCode: code,
                                                   transport: transport(log: log, english: true), retryDelay: 0)
        guard case .segments(let got, let lineLanguage, let origin) = result else { Issue.record("expected English lines"); return }
        #expect(log.entries == ["shared:\(code)", "provider:\(code)", "providerTranslate:\(code)", "backendTranslate:\(code)", "provider:en"],
                "never a fixed language: every target stage names \(code)")
        #expect(lineLanguage == .english && origin == .translatedFromEnglish)
        #expect(got.allSatisfy { $0.language == .english && !$0.allowsWordLookup })
        #expect(!language.accepts(lineLanguage), "English captions never stand in for the target language")
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func nativeAndProviderTranslatedLinesAreTaggedWithTheTarget(_ language: TargetLanguageConfig) async throws {
        let code = language.code
        let native = await TranscriptService.fetch(videoId: "v", languageCode: code.uppercased(),
                                                   transport: transport(log: TransportLog(), native: code), retryDelay: 0)
        guard case .segments(let n, .target(let nativeCode), .nativeFrench) = native else { Issue.record("expected native lines"); return }
        #expect(nativeCode == code, "an upper-case code is read as the language")
        #expect(n.map(\.id) == ["n0", "n1", "n2"] && n.allSatisfy { $0.language == .target(code) })

        let regional = "\(code)-ZZ"
        let log = TransportLog()
        let variant = await TranscriptService.fetch(videoId: "v", languageCode: code,
                                                    transport: transport(log: log, variant: regional), retryDelay: 0)
        guard case .segments(let v, .target(code), .nativeFrench) = variant else { Issue.record("expected the regional variant"); return }
        #expect(v.first?.id == "v0")
        #expect(log.entries == ["shared:\(code)", "provider:\(code)", "provider:\(regional)"])

        let translated = await TranscriptService.fetch(videoId: "v", languageCode: code,
                                                       transport: transport(log: TransportLog(), providerTranslated: code), retryDelay: 0)
        guard case .segments(let p, .target(code), .providerTranslated) = translated else { Issue.record("expected provider-translated lines"); return }
        #expect(p.allSatisfy { $0.language == .target(code) })
    }

    @Test func theBackendBackupIsAskedForTheTargetWhenTheProviderCannotAnswer() async {
        for language in TargetLanguageConfig.testRuns {
            let log = TransportLog()
            let result = await TranscriptService.fetch(videoId: "v", languageCode: language.code,
                                                       transport: transport(log: log, provider: false), retryDelay: 0)
            #expect(result == .noCaptions, "the backend answered: nothing, honestly")
            let firstPass = Array(log.entries.prefix(4))
            #expect(firstPass == ["shared:\(language.code)", "backend:\(language.code)", "backendTranslate:\(language.code)", "backend:en"])
        }
    }

    @Test func anEnglishTargetSkipsTheEnglishFallbackStage() async {
        let log = TransportLog()
        _ = await TranscriptService.fetch(videoId: "v", languageCode: "en", transport: transport(log: log), retryDelay: 0)
        #expect(log.entries.filter { $0 == "provider:en" }.count == 2, "once per pass (two passes), as the target stage only")
        #expect(TranscriptService.regionalVariant(of: "pt", in: ["en", "pt-BR"]) == "pt-BR")
        #expect(TranscriptService.regionalVariant(of: "pt", in: ["pt", "en"]) == nil)
    }

    @Test func theBackendURLCarriesTheRequestedLanguage() throws {
        for language in TargetLanguageConfig.testRuns {
            let url = try #require(TranscriptService.backendURL(base: "https://api.example.test/api", endpoint: "youtube-transcript-translate",
                                                                videoId: "abc_DEF-123", lang: language.code))
            let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? []
            #expect(items.first { $0.name == "lang" }?.value == language.code)
            #expect(items.first { $0.name == "videoId" }?.value == "abc_DEF-123")
        }
        #expect(TranscriptService.backendURL(base: "", endpoint: "x", videoId: "v", lang: "xx") == nil)
        let shared = try #require(TranscriptService.sharedCaptionsURL(base: "https://p.example.test/functions/v1", videoId: "v", lang: "xx"))
        #expect(shared.absoluteString.contains("lang=xx"))
    }

    // MARK: The translation pass

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theTranslationPassTagsItsLinesWithTheTargetAndNamesIt(_ language: TargetLanguageConfig) async {
        let english = (0..<4).map { TranscriptSegment(id: "e\($0)", text: "english \($0)", start: Double($0), duration: 1, language: .english) }
        let target = TranscriptLanguage.target(code: language.code)
        let final = await TranscriptTranslation.run(
            english, target: target, batchSize: 2, maxBatches: 5, budget: .infinity, maxConsecutiveFailures: 2,
            translator: { numbered in
                .success(numbered.split(separator: "\n").compactMap { line -> String? in
                    guard let match = TranscriptText.parseNumberedLine(String(line)) else { return nil }
                    return "[\(match.index)] t\(match.index)"
                }.joined(separator: "\n"))
            }
        )
        #expect(final.segments.allSatisfy { $0.language == target && $0.allowsWordLookup })
        #expect(final.coverage == .french, "every line is in the target language")
        let prompt = TranscriptService.translationPrompt("[0] english 0", languageName: language.displayName)
        #expect(prompt.contains("into \(language.displayName)."))
        #expect(prompt.hasSuffix("[0] english 0"))
    }

    @Test func transcriptLanguageCodes() {
        #expect(TranscriptLanguage.target(code: " FR-ca ") == .french)
        #expect(TranscriptLanguage.target(code: "xx_ZZ") == .target("xx"))
        #expect(TranscriptLanguage.target("xx").code == "xx" && TranscriptLanguage.english.code == "en")
        #expect(TranscriptLanguage.target("xx").isTarget && !TranscriptLanguage.english.isTarget)
        let line = TranscriptSegment(id: "a", text: "a", start: 0, duration: 1, language: .english)
        #expect(line.translated("b", into: .target("xx")).language == .target("xx"))
        #expect(line.tagged(.target("xx")).text == "a")
    }

    // MARK: The feed asks for captions in its own language

    private func clipSources(asked: TransportLog) -> FeedSources {
        FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard request.page == 0 else { return batch }
                batch.items = (0..<6).map { i in
                    let videoId = String(("cap\(i)" + "___________").prefix(11))
                    return FeedItem(id: "yt:\(videoId)", kind: .short, topic: .music, level: nil, title: "t-\(i)",
                                    source: FeedSource(creator: "c-\(i)", platform: .youtube, url: nil),
                                    video: FeedVideo(videoId: videoId, durationSeconds: 40, isShort: true,
                                                     thumbnailUrl: "", isTargetLanguageAudio: true,
                                                     requiresTargetTranscript: true))
                }
                return batch
            },
            transcript: { _ in .segments(Self.lines("legacy"), language: .french, origin: .nativeFrench) },
            captions: { _, language in
                asked.append(language.code)
                return .segments(Self.lines("c").map { $0.tagged(.target(code: language.code)) },
                                 language: .target(code: language.code), origin: .nativeFrench)
            }
        )
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theFeedAsksForCaptionsInItsLanguageAndKeepsThem(_ language: TargetLanguageConfig) async throws {
        let asked = TransportLog()
        let model = FeedModel(store: EngineFixtures.store(), language: language, sources: clipSources(asked: asked), seed: 3)
        await model.load(now: now)
        let clip = try #require(model.items.first { $0.kind.isVideo })
        await model.prepareClip(for: clip)
        #expect(asked.entries.allSatisfy { $0 == language.code } && !asked.entries.isEmpty)
        #expect(model.preparationState(for: clip) == .ready, "a clip that needs target captions keeps playing")
        #expect(model.subtitleSegments(for: clip)?.map(\.id) == ["c0", "c1", "c2"])
    }

    @Test func aStubWithoutCaptionsFallsBackToItsTranscriptClosure() async {
        let sources = FeedSources(fetch: { _ in FeedSourceBatch() }, transcript: { id in id == "v" ? .noCaptions : .unavailable(.offline) })
        #expect(await sources.captions("v", .synthetic()) == .noCaptions)
        #expect(await sources.captions("w", .french) == .unavailable(.offline))
    }
}
