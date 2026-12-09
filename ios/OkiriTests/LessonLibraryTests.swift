//
//  LessonLibraryTests.swift
//  OkiriTests
//
//  Wave 2, the shared lesson library on the device: library items decode into the
//  feed's existing cards (micro lesson, quick check, pack, comprehension check);
//  typed recall from the library is graded by `AnswerGrader` and recorded through
//  the real `FeedModel`, so the mastery rule sees it like any lesson answer;
//  lenient grading accepts close-enough answers with the exact form shown;
//  comprehension checks are recognition evidence only; requests carry a coverage
//  profile, never a word list. The fixture is byte-identical with the backend's.
//  Placeholder text only (no target-language prose); every language-keyed test
//  runs for French and the synthetic "xx".
//

import Foundation
import Testing
@testable import Okiri

private func libraryFixture() throws -> [LibraryResponse] {
    struct File: Decodable { let v: Int; let responses: [LibraryResponse] }
    let file = try FeedContractFixtures.decode(File.self, "lessons/library_responses.json")
    #expect(file.v == LessonLibraryContract.version)
    return file.responses
}

private func fixtureItem(_ type: LibraryItemType, language: String? = nil) throws -> LibraryItem {
    let items = try libraryFixture().compactMap(\.item).filter { $0.type == type }
    return try #require(items.first { language == nil || $0.language == language } ?? items.first)
}

private func emptySources() -> FeedSources {
    FeedSources(fetch: { _ in FeedSourceBatch() }, transcript: { _ in .noCaptions })
}

/// A transport that answers from a fixed item and counts its calls.
private final class StubLibraryTransport: LessonLibraryTransport, @unchecked Sendable {
    private let lock = NSLock()
    private var _gets: [LibraryGetRequest] = []
    private var _outcomes: [LibraryOutcomeRequest] = []
    let reply: @Sendable (LibraryGetRequest) -> LibraryFetchResult

    init(reply: @escaping @Sendable (LibraryGetRequest) -> LibraryFetchResult) { self.reply = reply }

    var gets: [LibraryGetRequest] { lock.withLock { _gets } }
    var outcomes: [LibraryOutcomeRequest] { lock.withLock { _outcomes } }

    func get(_ request: LibraryGetRequest) async -> LibraryFetchResult {
        lock.withLock { _gets.append(request) }
        return reply(request)
    }

    func outcome(_ request: LibraryOutcomeRequest) async -> Bool {
        lock.withLock { _outcomes.append(request) }
        return true
    }
}

/// The fixture response re-keyed to a language (placeholder content is language-free).
private func response(_ type: LibraryItemType, as language: String) throws -> LibraryResponse {
    let data = try #require(FeedContractFixtures.data("lessons/library_responses.json"))
    let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
    let all = try #require(root["responses"] as? [[String: Any]])
    var match = try #require(all.first { (($0["item"] as? [String: Any])?["type"] as? String) == type.rawValue })
    var item = try #require(match["item"] as? [String: Any])
    item["language"] = language
    match["item"] = item
    return try JSONDecoder().decode(LibraryResponse.self, from: JSONSerialization.data(withJSONObject: match))
}

@MainActor
struct LessonLibraryTests {
    private let now = EngineFixtures.now

    // MARK: - Fixture and decoding

    @Test func everyFixtureItemDecodesAndMapsToItsCard() throws {
        let responses = try libraryFixture()
        #expect(responses.count == 5)
        #expect(responses.allSatisfy { $0.item != nil }, "every fixture item decodes whole")
        for item in responses.compactMap(\.item) {
            switch item.type {
            case .microLesson, .lessonSet: #expect(LessonLibraryCards.microLesson(from: item) != nil)
            case .wordPack, .phrasePack, .scenarioPack: #expect(LessonLibraryCards.pack(from: item) != nil)
            case .comprehensionCheck: #expect(LessonLibraryCards.comprehensionCheck(from: item) != nil)
            }
        }
        #expect(Set(responses.compactMap { $0.item?.language }) == Set(TargetLanguageConfig.testRuns.map(\.code)))
    }

    @Test func anItemTheAppCannotGradeIsDroppedWholeNotShownHalfGradable() throws {
        let data = try #require(FeedContractFixtures.data("lessons/library_responses.json"))
        let root = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        var first = try #require((root["responses"] as? [[String: Any]])?.first)
        var item = try #require(first["item"] as? [String: Any])
        var questions = try #require(item["questions"] as? [[String: Any]])
        questions[0]["kind"] = "essay"
        item["questions"] = questions
        first["item"] = item
        let odd = try JSONDecoder().decode(LibraryResponse.self, from: JSONSerialization.data(withJSONObject: first))
        #expect(odd.item == nil)
        item["type"] = "poem"
        first["item"] = item
        #expect(try JSONDecoder().decode(LibraryResponse.self, from: JSONSerialization.data(withJSONObject: first)).item == nil)
    }

    // MARK: - Cards

    /// Prompt v2 (session 6): a true/false question may come with an empty line; the app shows its own.
    @Test func aTrueFalseQuestionWithAnEmptyLineGetsTheAppsOwnLine() throws {
        let item = try fixtureItem(.microLesson)
        let tf = try #require(item.questions.first { $0.kind == .tf })
        var raw = try #require(JSONSerialization.jsonObject(with: JSONEncoder().encode(EncodableQuestion(tf))) as? [String: Any])
        raw["prompt"] = ""
        let blank = try JSONDecoder().decode(LibraryQuestion.self, from: JSONSerialization.data(withJSONObject: raw))
        let micro = try #require(LessonLibraryCards.microItem(blank, item: item))
        #expect(micro.prompt == "True or false?")
        #expect(micro.statement == tf.statement)
        let kept = try #require(LessonLibraryCards.microItem(tf, item: item))
        #expect(kept.prompt == tf.prompt)
    }

    @Test func aLibraryMicroLessonOpensOnATapItemAndEndsOnTypedRecallWithItsLenientForms() throws {
        let item = try fixtureItem(.microLesson)
        let lesson = try #require(LessonLibraryCards.microLesson(from: item))
        #expect(lesson.conceptId == item.conceptId)
        #expect(lesson.items.count == 4)
        #expect(!lesson.items[0].isTyped && lesson.items.last?.isTyped == true)
        #expect(lesson.items[0].kind == .multipleChoice && lesson.items[1].kind == .trueFalse)
        #expect(lesson.items[1].correctIndex == 0, "a true statement is option 0, True")
        let fill = try #require(lesson.items[2].typed)
        #expect(fill.kind == .fillBlank && fill.answer == "tgt-vb" && fill.closeEnough == ["tgt-vb-y"])
        #expect(lesson.items[3].typed?.kind == .translation)
        let gaps = LessonLibraryCards.gaps(for: item, category: nil, now: now)
        #expect(gaps.count == 4, "every question grades a form with a meaning")
        let gapFill = try #require(gaps.first { $0.id == fill.gapId })
        #expect(gapFill.exampleSentence == "tgt-s1 tgt-vb-y tgt-s3." && gapFill.blankForm == "tgt-vb")
        #expect(gaps.allSatisfy { $0.sourceType == .foundation && $0.contentItemId?.hasPrefix("lib:") == true })
    }

    @Test func quickChecksComeFromFormPicksAndTypedRecall() throws {
        let item = try fixtureItem(.microLesson)
        let checks = LessonLibraryCards.quickChecks(from: item)
        #expect(checks.count == 3, "the meaning pick and the two typed items; a true/false is not a quick check")
        #expect(checks.filter(\.isRecall).count == 2)
        let pick = try #require(checks.first { !$0.isRecall })
        #expect(pick.french == "tgt-w1" && pick.options.count == 3 && pick.correctIndex == 0)
    }

    @Test func aPackShowsItsWordsThenADrillThatOnlyUsesThem() throws {
        let item = try fixtureItem(.wordPack)
        let pack = try #require(LessonLibraryCards.pack(from: item))
        #expect(pack.entries.count == 4 && pack.drill.count == 3)
        #expect(pack.drill.last?.isTyped == true)
        #expect(LessonLibraryCards.pack(from: try fixtureItem(.microLesson)) == nil)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aComprehensionCheckIsAMicroLessonCardOfTapQuestionsWithAGapOnlyForItsWordQuestion(
        language: TargetLanguageConfig
    ) throws {
        let item = try #require(try response(.comprehensionCheck, as: language.code).item)
        let check = try #require(LessonLibraryCards.comprehensionCheck(from: item))
        #expect(check.items.count == 3 && check.items.allSatisfy { !$0.isTyped })
        #expect(check.roles.first == .gist)
        let card = LessonLibraryCards.comprehensionCard(check, contentItemId: "yt:vid00000001", conceptId: "everyday-vocab",
                                                        language: language)
        #expect(card.kind == .microLesson && card.id == "ccheck:yt:vid00000001:A2")
        let gaps = LessonLibraryCards.gaps(for: item, category: nil, now: now)
        #expect(gaps.count == 1, "gist and detail carry no evidence; only the word question grades a form")
    }

    // MARK: - Lenient grading

    @Test func closeEnoughAnswersAreAcceptedWithTheExactFormShown() throws {
        let item = try fixtureItem(.microLesson)
        let lesson = try #require(LessonLibraryCards.microLesson(from: item))
        let prompt = try #require(lesson.items[2].typed)
        let gap = try #require(LessonLibraryCards.gaps(for: item, category: nil, now: now).first { $0.id == prompt.gapId })
        #expect(LenientGrading.grade("tgt-vb", prompt: prompt, gap: gap) == .correct)
        #expect(LenientGrading.grade("TGT-VB-Y", prompt: prompt, gap: gap) == .closeEnough(expected: "tgt-vb"))
        #expect(LenientGrading.grade("tgt-zz", prompt: prompt, gap: gap) == .incorrect)
        // The whole word around the blank is close enough even when the item lists nothing.
        var bare = prompt
        bare.closeEnough = []
        #expect(LenientGrading.isCloseEnough("tgt-vb-y", prompt: bare))
        #expect(LenientGrading.wordAroundBlank("tgt-a _____, tgt-b.") == nil, "a blank on its own has no word around it")
        // A listed form that does not contain the answer is never accepted.
        var wrong = prompt
        wrong.closeEnough = ["tgt-other"]
        #expect(!LenientGrading.isCloseEnough("tgt-other", prompt: wrong))
        let verdict = FeedMicroLessonFlow.verdict(typed: FeedTypedAnswer(text: "tgt-vb-y", verdict: .closeEnough(expected: "tgt-vb")),
                                                  prompt: prompt)
        #expect(verdict.isCorrect && verdict.title.contains("tgt-vb"))
        #expect(AnswerVerdict.closeEnough(expected: "x").reviewGrade(format: .fillBlank, firstTry: true) == .hard)
        #expect(AnswerVerdict.closeEnough(expected: "x").countsAsCorrect)
    }

    // MARK: - Through the real FeedModel and the mastery rule

    @Test(arguments: TargetLanguageConfig.testRuns)
    func typedRecallFromTheLibraryIsGradedAndRecordedLikeALessonAnswer(language: TargetLanguageConfig) async throws {
        let item = try #require(try response(.microLesson, as: language.code).item)
        let s = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        try #require(s.switchTargetLanguage(to: language.code, now: now))
        let conceptId = try #require(item.conceptId)
        try #require(s.concept(conceptId) != nil)
        #expect(s.adoptLibraryGaps(for: item, now: now) == 4)
        #expect(s.adoptLibraryGaps(for: item, now: now) == 0, "adopted once")
        let model = FeedModel(store: s, language: language, sources: emptySources(), seed: 3)
        let checks = LessonLibraryCards.quickChecks(from: item).filter(\.isRecall)
        let exact = try #require(checks.first { $0.recall?.kind == .translation }?.recall)
        let card = FeedProving.recallCheckItem(exact, title: item.title, level: item.level,
                                               dayKey: s.dayKey(now), tag: nil, language: language)
        #expect(model.answerRecallCheck(card, typed: exact.answer, now: now) == .correct)
        let concept = try #require(s.concept(conceptId))
        #expect(concept.proof.has(.recall), "typed recall from the library is recall proof under the mastery rule")
        let reviewed = try #require(s.gaps.first { $0.id == exact.gapId })
        #expect(reviewed.reviewCount == 1)

        // Close enough: accepted, booked as a .hard success, exact form shown.
        let fill = try #require(checks.first { $0.recall?.kind == .fillBlank }?.recall)
        let fillCard = FeedProving.recallCheckItem(fill, title: item.title, level: item.level,
                                                   dayKey: s.dayKey(now), tag: nil, language: language)
        #expect(model.answerRecallCheck(fillCard, typed: "tgt-vb-y", now: now) == .closeEnough(expected: "tgt-vb"))
        let fillGap = try #require(s.gaps.first { $0.id == fill.gapId })
        #expect(fillGap.reviewCount == 1 && fillGap.consecutiveCorrect == 1)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func comprehensionAnswersAreRecognitionEvidenceOnlyAndOnlyForTheWordTheyTarget(language: TargetLanguageConfig) async throws {
        let item = try #require(try response(.comprehensionCheck, as: language.code).item)
        let s = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        try #require(s.switchTargetLanguage(to: language.code, now: now))
        let target = "everyday-vocab"
        try #require(s.concept(target) != nil)
        let before = try #require(s.concept(target))
        #expect(s.adoptLibraryGaps(for: item, now: now) == 1)
        let check = try #require(LessonLibraryCards.comprehensionCheck(from: item))
        let card = LessonLibraryCards.comprehensionCard(check, contentItemId: "yt:vid00000001", conceptId: target, language: language)
        let model = FeedModel(store: s, language: language, sources: emptySources(), seed: 4)
        let lesson = try #require(card.microLesson)
        // Gist: right, but nothing is booked on any concept.
        #expect(model.answerMicroLesson(card, itemIndex: 0, optionIndex: lesson.items[0].correctIndex, now: now) == true)
        #expect(s.concept(target)?.observationCount == before.observationCount)
        // The word question: recognition proof on its concept, never recall.
        #expect(model.answerMicroLesson(card, itemIndex: 2, optionIndex: lesson.items[2].correctIndex, now: now) == true)
        let after = try #require(s.concept(target))
        #expect(after.proof.has(.recognition) && !after.proof.has(.recall))
    }

    // MARK: - Requests

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aRequestCarriesARoundedCoverageProfileAndSlugsNeverAWordList(language: TargetLanguageConfig) throws {
        let learner = LessonLibraryRequests.learner(
            coverageByBand: [0.98765, 0.9, 1.4, -0.2, .nan, 0.5, 0.4, 0.3, 0.2, 0.1],
            recurringErrors: ["negation", "Free text!", "negation"], interests: ["basketball", "x y"],
            seenItemIds: ["6F1C2D3E-0000-4000-8000-000000000001", "nope"])
        #expect(learner.coverageByBand == [0.99, 0.9, 1, 0, 0, 0.5, 0.4, 0.3])
        #expect(learner.recurringErrors == ["negation"] && learner.interests == ["basketball"])
        #expect(learner.seenItemIds == ["6f1c2d3e-0000-4000-8000-000000000001"])
        let need = LessonLibraryRequests.need(.wordPack, language: language, nativeLanguageCode: "en", level: .A1,
                                              targets: ["tgt-a", "TGT-A", " tgt-b ", String(repeating: "x", count: 80)],
                                              theme: "Not A Slug")
        #expect(need.language == language.code && need.targets == ["tgt-a", "tgt-b"] && need.theme == nil)
        let body = LibraryGetRequest(requestId: "0c0c0c0c-0000-4000-8000-000000000001", entitlement: nil, need: need, learner: learner)
        let json = try #require(String(data: JSONEncoder().encode(body), encoding: .utf8))
        #expect(json.contains("\"coverageByBand\"") && json.contains("\"op\":\"get\"") && json.contains("\"v\":1"))
        for forbidden in ["knownWords", "lemmaIds", "known\"", "words\""] { #expect(!json.contains(forbidden)) }
    }

    @Test func aContentCardNamesItsCheckSourceTheWayTheServerKeysIt() throws {
        var clip = FeedItem(id: "yt:vid00000001", kind: .clip, topic: .music, level: nil, title: "t",
                            source: FeedSource(creator: "c", platform: .youtube, url: nil))
        clip.video = FeedVideo(videoId: "vid00000001", durationSeconds: 900, clipStart: 30.4, clipEnd: 89.2, isShort: false,
                               thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false)
        #expect(LessonLibraryRequests.comprehensionSource(for: clip) == .clip(videoId: "vid00000001", start: 30, end: 90))
        let source = try #require(LessonLibraryRequests.comprehensionSource(for: clip))
        let encoded = try #require(String(data: JSONEncoder().encode(source), encoding: .utf8))
        #expect(encoded.contains("\"kind\":\"clip\"") && encoded.contains("\"videoId\":\"vid00000001\""))
        let news = FeedItem(id: "news:0B0B0B0B-0000-4000-8000-000000000009:xx:B2", kind: .news, topic: .news, level: .B2, title: "t",
                            source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        #expect(LessonLibraryRequests.comprehensionSource(for: news) == .article(originalId: "0b0b0b0b-0000-4000-8000-000000000009"))
        let practice = FeedItem(id: "today:x", kind: .today, topic: .learning, level: nil, title: "t",
                                source: FeedSource(creator: "Okiri", platform: .okiri, url: nil))
        #expect(LessonLibraryRequests.comprehensionSource(for: practice) == nil)
    }

    @Test func outcomesCountCloseEnoughApartFromExactAnswers() {
        let o = LessonLibraryOutcomes.outcome(score: FeedMicroScore(correct: 3, answered: 4, total: 4),
                                              typedVerdicts: [.closeEnough(expected: "a"), .correct])
        #expect(o.completed && o.answered == 4 && o.correct == 2 && o.closeEnough == 1 && !o.report)
    }

    // MARK: - Client

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theClientAdoptsGapsCachesByNeedAndRejectsAnItemForAnotherNeed(language: TargetLanguageConfig) async throws {
        let reply = try response(.microLesson, as: language.code)
        let transport = StubLibraryTransport { _ in .response(reply) }
        let s = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        #expect(s.switchTargetLanguage(to: language.code))
        let client = LessonLibraryClient(store: s, nativeLanguageCode: "en", transport: transport)
        let learner = LessonLibraryRequests.learner(coverageByBand: [0.9], recurringErrors: [], interests: [], seenItemIds: [])
        let need = LessonLibraryRequests.need(.microLesson, language: language, nativeLanguageCode: "en", level: .A2,
                                              conceptId: reply.item?.conceptId)
        let item = try #require(await client.fetch(need, learner: learner, now: now))
        #expect(s.gaps.contains { $0.id == LessonLibraryCards.gapId(itemId: item.id, questionId: "q3") })
        #expect(await client.fetch(need, learner: learner, now: now) == item)
        #expect(transport.gets.count == 1, "the second ask is a cache hit")
        #expect(client.seenItemIds == [item.id])
        let pack = LessonLibraryRequests.need(.wordPack, language: language, nativeLanguageCode: "en", level: .A1, targets: ["tgt-a"])
        #expect(await client.fetch(pack, learner: learner, now: now) == nil, "an item of another type is refused")
        #expect(await client.report(itemId: item.id, outcome: LessonLibraryOutcomes.outcome(
            score: FeedMicroScore(correct: 4, answered: 4, total: 4), typedVerdicts: [])))
        #expect(transport.outcomes.first?.itemId == item.id)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aPreparedComprehensionCheckIsWhatTheFeedsCheckSourceReturns(language: TargetLanguageConfig) async throws {
        let reply = try response(.comprehensionCheck, as: language.code)
        let transport = StubLibraryTransport { _ in .response(reply) }
        let store = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        #expect(store.switchTargetLanguage(to: language.code))
        let client = LessonLibraryClient(store: store, nativeLanguageCode: "en", transport: transport)
        var clip = FeedItem(id: "yt:vid00000001", kind: .clip, topic: .music, level: nil, title: "t",
                            source: FeedSource(creator: "c", platform: .youtube, url: nil))
        clip.video = FeedVideo(videoId: "vid00000001", durationSeconds: 900, clipStart: 30, clipEnd: 90, isShort: false,
                               thumbnailUrl: "", isTargetLanguageAudio: true, requiresTargetTranscript: false)
        let learner = LessonLibraryRequests.learner(coverageByBand: [], recurringErrors: [], interests: [], seenItemIds: [])
        let source = client.comprehensionCheckSource(targetLanguage: language.code)
        #expect(source.check(clip, .A2) == nil, "nothing is ready before it is prepared")
        let card = try #require(await client.prepareComprehensionCheck(for: clip, level: .A2, language: language,
                                                                        learner: learner, now: now))
        #expect(source.check(clip, .A2)?.id == card.id)
        #expect(source.check(clip, .B1) == nil, "a check is per level")
        let other = try #require(TargetLanguageConfig.testRuns.first { $0.code != language.code })
        #expect(client.comprehensionCheckSource(targetLanguage: other.code).check(clip, .A2) == nil)
        let sent = try #require(transport.gets.first)
        #expect(sent.need.type == .comprehensionCheck && sent.need.source == .clip(videoId: "vid00000001", start: 30, end: 90))
        _ = await client.prepareComprehensionCheck(for: clip, level: .A2, language: language, learner: learner, now: now)
        #expect(transport.gets.count == 1)
    }

    @Test func aFailedFetchIsRememberedAndReturnsNothing() async {
        let transport = StubLibraryTransport { _ in .failed(status: 404) }
        let client = LessonLibraryClient(store: EngineFixtures.store(), nativeLanguageCode: "en", transport: transport)
        let need = LessonLibraryRequests.need(.wordPack, language: .french, nativeLanguageCode: "en", level: .A1, targets: ["tgt-a"])
        let learner = LessonLibraryRequests.learner(coverageByBand: [], recurringErrors: [], interests: [], seenItemIds: [])
        #expect(await client.fetch(need, learner: learner) == nil)
        #expect(client.lastFailure == .failed(status: 404))
    }
}

/// The few question fields a test re-encodes to change one of them.
private struct EncodableQuestion: Encodable {
    let id: String, kind: String, promptLanguage: String, prompt: String
    let statement: String?, correct: Bool?
    let options: [String], accepted: [String], closeEnough: [String], targets: [String]
    init(_ q: LibraryQuestion) {
        id = q.id; kind = q.kind.rawValue; promptLanguage = q.promptLanguage.rawValue; prompt = q.prompt
        statement = q.statement; correct = q.correct
        options = q.options; accepted = q.accepted; closeEnough = q.closeEnough; targets = q.targets
    }
}
