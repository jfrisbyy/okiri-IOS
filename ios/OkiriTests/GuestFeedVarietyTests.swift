//
//  GuestFeedVarietyTests.swift
//  OkiriTests
//
//  What a learner with no account is shown in For you (owner, 11 December 2026: "not seeing a full variety of
//  different cards", testing as a guest). The pool is `Fixtures/guestfeed/guest_feed_fr_<level>.json`: the shape of
//  three consecutive pages the production `feed` function served a guest that day (first-open request, French for
//  an English speaker), with every id, title, name, link and text replaced by a token. The device composes the
//  feed from it and the tests count the card kinds in the first 30 and 60 cards the guest scrolls through
//  (`GUESTFEED|…` lines in the test log are the measured counts).
//
//  The rules these tests hold:
//   • a guest is shown every card kind: scene and Say-it cards are composed with no account, and the card asks to
//     sign in when its action is tapped (`GuestCardGate`; FeedModel no longer leaves them out);
//   • bundled speaking prompts alone do not take every learning slot once each concept has had its card
//     (`LearningSlotPlanner.pick`): before, a guest with concepts in play met no Talk scene and no micro lesson
//     in 60 cards, only quick checks and then seven speaking prompts.
//
//  Measured and NOT changed here (the engine's own decision): news summaries are scarce for a new learner. The
//  vocabulary estimate rates most profiled A1 and A2 versions ineligible for a learner new to that level, so the
//  composer holds them back (`theVocabularyEstimateHoldsBackMostProfiledLevelVersions` prints the counts).
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct GuestFeedVarietyTests {
    /// Noon UTC on the day of the capture, so the pool's dates read as they did.
    private let now = Date(timeIntervalSince1970: 1_796_990_400)
    /// A1 concepts of the shipped map, with synthetic items (tokens, no French).
    private let concepts = ["present-er-verbs", "definite-articles", "negation", "questions", "c-est-il-y-a",
                            "everyday-vocab", "greetings-politeness", "food-drink-vocab"]

    /// How much the guest has done, before and during the session.
    enum Guest: String, CaseIterable, Sendable {
        /// Onboarded, nothing answered; scrolls past every learning card.
        case fresh
        /// Onboarded, nothing answered before; answers each micro lesson and quick check as it comes.
        case answering
        /// Answered on three concepts and reviewed three words the day before; scrolls past every learning card.
        case practised
    }

    /// A store with no account (a guest), at `level`.
    private func store(level: CEFRLevel, guest: Guest) -> AppStore {
        let s = EngineFixtures.store()
        s.foundationContent = EngineFixtures.syntheticContent(for: concepts, itemsEach: 6)
        s.gaps = s.foundationContent(now)
        if level == .A2 { s.abilityTheta = 0 }
        if guest == .practised {
            let yesterday = now.addingTimeInterval(-EngineFixtures.day)
            for id in concepts.prefix(3) {
                s.recordConceptAnswer(conceptId: id, correct: true, evidence: [.recognition], now: yesterday)
                if let gap = s.gaps.first(where: { $0.conceptId == id && !$0.isProbe }) {
                    s.recordReview(gapId: gap.id, correct: true, now: yesterday)
                }
            }
        }
        return s
    }

    private struct Capture: Decodable {
        let pages: [FeedV2Response]
    }

    private func capture(_ level: CEFRLevel) throws -> Capture {
        try FeedContractFixtures.decode(Capture.self, "guestfeed/guest_feed_fr_\(level.rawValue).json")
    }

    /// The captured pages as the device decodes them.
    private func pages(_ level: CEFRLevel) throws -> [PoolPage] {
        let tree = try FeedTopicTreeTests.shippedTree()
        let pages = try capture(level).pages.map {
            try #require(PoolFeedDecoding.page($0, request: nil, language: .french, tree: tree))
        }
        #expect(pages.allSatisfy { $0.info.droppedItems == 0 }, "every captured item decodes")
        return pages
    }

    /// The captured pages, one per request; nothing after them.
    private func sources(_ level: CEFRLevel) throws -> FeedSources {
        let pages = try pages(level)
        return FeedSources(
            fetch: { request in
                var batch = FeedSourceBatch()
                guard pages.indices.contains(request.page) else { return batch }
                batch.items = pages[request.page].items
                batch.pool = pages[request.page].info
                return batch
            },
            transcript: { _ in .noCaptions })
    }

    /// The label a card is counted under: its kind, with news split into news and discover, a speaking prompt
    /// into the open prompt and Say it.
    private func label(_ item: FeedItem) -> String {
        switch item.kind {
        case .news: return item.cardArticleKind == .discover ? "discover" : "news"
        case .speakPrompt: return item.sayIt == nil ? "speakPrompt" : "sayIt"
        default: return item.kind.rawValue
        }
    }

    /// The first `cards` cards a guest scrolls through: each card is shown, watched or read for a few seconds
    /// and left, and the feed recomposes and loads behind it as in the app. An `.answering` guest answers the
    /// micro lessons and quick checks (nothing that needs an account).
    private func scroll(level: CEFRLevel, guest: Guest, cards: Int, seed: UInt64 = 7) async throws -> [FeedItem] {
        let s = store(level: level, guest: guest)
        #expect(s.isGuest && s.learnerLevel == level)
        let model = FeedModel(store: s, language: .french, sources: try sources(level), seed: seed)
        model.tasteTree = try FeedTopicTreeTests.shippedTree()
        var when = now
        await model.load(now: when)
        var shown: [FeedItem] = []
        var index = 0
        while index < model.items.count && shown.count < cards {
            let item = model.items[index]
            shown.append(item)
            model.cardDidAppear(item, now: when)
            if guest == .answering { answer(item, model: model, now: when) }
            when = when.addingTimeInterval(12)
            model.cardDidDisappear(item, watchedSeconds: item.kind.isVideo ? 12 : nil, now: when)
            index += 1
            await model.loadMoreIfNeeded(currentIndex: index, now: when)
        }
        return shown
    }

    private func answer(_ item: FeedItem, model: FeedModel, now when: Date) {
        if let lesson = item.microLesson {
            for (index, question) in lesson.items.enumerated() {
                if let typed = question.typed {
                    model.answerMicroLessonTyped(item, itemIndex: index, typed: typed.answer, now: when)
                } else {
                    model.answerMicroLesson(item, itemIndex: index, optionIndex: question.correctIndex, now: when)
                }
            }
        } else if let check = item.quickCheck {
            if let recall = check.recall {
                model.answerRecallCheck(item, typed: recall.answer, now: when)
            } else {
                model.answerQuickCheck(item, optionIndex: check.correctIndex, now: when)
            }
        }
    }

    private func counts(_ cards: [FeedItem]) -> [String: Int] {
        Dictionary(grouping: cards.map(label), by: { $0 }).mapValues(\.count)
    }

    private func line(_ counts: [String: Int]) -> String {
        counts.sorted { $0.key < $1.key }.map { "\($0.key)=\($0.value)" }.joined(separator: " ")
    }

    // MARK: - The pool

    /// What the server had for a guest that day: videos, news summaries and discover pieces. No official item, no
    /// reverse video, no pack (their tables were empty; nothing on the device can show what is not served).
    @Test(arguments: [CEFRLevel.A1, .A2])
    func theCapturedPoolHoldsVideosNewsAndDiscoverOnly(level: CEFRLevel) throws {
        let items = try capture(level).pages.flatMap(\.items)
        #expect(Set(items.map(\.kind)) == ["short", "clip", "news"])
        #expect(items.contains { $0.news?.bucket == "discover" })
        #expect(items.contains { $0.news.map { $0.bucket != "discover" } ?? false })
        #expect(!items.contains { $0.official != nil } && !items.contains { $0.video?.isTargetLanguageAudio == false })
        #expect(try capture(level).pages.allSatisfy { $0.packs.isEmpty })
    }

    // MARK: - What the guest scrolls through

    @Test(arguments: [CEFRLevel.A1, .A2], Guest.allCases)
    func aGuestsFirstCardsHoldAVarietyOfKinds(level: CEFRLevel, guest: Guest) async throws {
        let shown = try await scroll(level: level, guest: guest, cards: 60)
        let first = counts(Array(shown.prefix(30)))
        let all = counts(shown)
        print("GUESTFEED|\(level.rawValue)|\(guest.rawValue)|first 30|\(line(first))")
        print("GUESTFEED|\(level.rawValue)|\(guest.rawValue)|first \(shown.count)|\(line(all))")
        print("GUESTFEED|\(level.rawValue)|\(guest.rawValue)|order|\(shown.map(label).joined(separator: ","))")
        #expect(shown.count == 60)
        let why = "\(level.rawValue) \(guest.rawValue): \(line(first))"
        // Videos of both kinds and Okiri's own articles in the first 30 cards. (News summaries are scarce for a
        // new learner: see the file header. They do come within 60.)
        for kind in ["short", "clip", "discover"] {
            #expect(first[kind, default: 0] > 0, "\(kind) in the first 30. \(why)")
        }
        #expect(all["news", default: 0] > 0, "news in the first 60: \(line(all))")
        // Learning cards of more than one kind in the first 30.
        let learning = ["microLesson", "quickCheck", "speakPrompt", "sayIt", "talkScene", "textScene"]
        #expect(learning.filter { first[$0, default: 0] > 0 }.count >= 2, "\(why)")
        switch guest {
        case .fresh:
            #expect(first["microLesson", default: 0] > 0 && first["speakPrompt", default: 0] > 0, "\(why)")
        case .answering:
            // Answering a micro lesson opens its concept: a quick check on it follows in the same session.
            #expect(all["microLesson", default: 0] > 0 && all["quickCheck", default: 0] > 0, "\(line(all))")
        case .practised:
            // A guest with concepts in play gets a scene in the first 30 (it was never composed for a guest before).
            #expect(first["talkScene", default: 0] + first["textScene", default: 0] > 0, "\(why)")
            #expect(first["quickCheck", default: 0] > 0, "\(why)")
        }
    }

    /// Over a longer scroll a guest with concepts in play meets both videos, news and discover, quick checks,
    /// micro lessons, a Talk scene and a Text scene. (Before: no scene at all for a guest, and the learning slots
    /// were quick checks, then speaking prompts to the end.)
    @Test(arguments: [CEFRLevel.A1, .A2])
    func aPractisedGuestMeetsEveryCardKindInSixtyCards(level: CEFRLevel) async throws {
        let shown = try await scroll(level: level, guest: .practised, cards: 60)
        let found = counts(shown)
        for kind in ["today", "short", "clip", "news", "discover", "quickCheck", "microLesson", "talkScene", "textScene"] {
            #expect(found[kind, default: 0] > 0, "\(kind) in the first 60: \(line(found))")
        }
        // Speaking prompts no longer take every learning slot once each concept has had its card (there were 7).
        #expect(found["speakPrompt", default: 0] <= 3, "\(line(found))")
        // Each card whose action needs an account asks this guest to sign in when it is tapped; no other card does.
        for card in shown {
            let asks = GuestCardGate.signInFeature(for: card, access: .signInPrompt) != nil
            #expect(asks == [.talkScene, .textScene, .speakPrompt].contains(card.kind))
        }
    }

    // MARK: - Why news is scarce for a new learner (measured, not changed here)

    /// The vocabulary estimate rates most profiled level versions (news summaries and discover pieces written at
    /// the learner's own level) ineligible for a learner new to that level, and the composer holds those back.
    /// This prints the counts; it holds only that the capture is what the measurement says it is.
    @Test(arguments: [CEFRLevel.A1, .A2])
    func theVocabularyEstimateHoldsBackMostProfiledLevelVersions(level: CEFRLevel) throws {
        let s = store(level: level, guest: .fresh)
        let model = FeedModel(store: s, language: .french, sources: try sources(level), seed: 7)
        model.tasteTree = try FeedTopicTreeTests.shippedTree()
        let inputs = model.scoringInputs(now: now)
        let snapshot = try #require(inputs.vocabulary)
        let context = try #require(inputs.comprehension)
        let articles = try pages(level).flatMap(\.items).filter { $0.kind == .news }
        #expect(articles.allSatisfy { $0.level == level }, "every served version is written at the request's level")
        for kind in ["news", "discover"] {
            let ofKind = articles.filter { label($0) == kind }
            let profiled = ofKind.filter { $0.lex != nil }
            let heldBack = profiled.filter {
                Comprehensibility.assess(lex: $0.lex, itemLevel: $0.level, title: $0.title, snapshot: snapshot,
                                         context: context).coverageClass == .ineligible
            }
            print("GUESTFEED|\(level.rawValue)|\(kind) versions|\(ofKind.count) served, \(profiled.count) profiled, \(heldBack.count) rated ineligible")
            #expect(!ofKind.isEmpty)
        }
    }
}
