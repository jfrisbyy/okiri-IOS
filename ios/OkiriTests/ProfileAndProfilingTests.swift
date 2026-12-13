//
//  ProfileAndProfilingTests.swift
//  OkiriTests
//
//  FE-17 (profile priors and the Kiri memory interface) and FE-23 (progressive
//  profiling), French and the synthetic "xx". Topic nodes come from the shipped,
//  language-neutral tree; no target-language text appears anywhere.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct ProfileAndProfilingTests {
    private let now = EngineFixtures.now
    private let day = EngineFixtures.day

    // MARK: Helpers

    private func tree() throws -> FeedTopicTree { try FeedTopicTreeTests.shippedTree() }

    /// An in-memory store whose active language is `language`.
    private func store(_ language: TargetLanguageConfig) -> AppStore {
        let s = AppStore(persistence: nil, languageRegistry: TargetLanguageConfig.testRuns, allowsSyntheticLanguages: true)
        s.probeContent = EngineFixtures.syntheticProbes
        _ = s.switchTargetLanguage(to: language.code, now: now)
        return s
    }

    private func travelFact(days: Int, tree: FeedTopicTree) -> KiriFactProposal {
        KiriFactProposal(label: "fact-label", topicSlugs: ["travel"], scenarioPackIds: ["hotel"], days: days, source: .kiri)
    }

    private func video(_ n: Int, channel: String, topics: [FeedTopicWeight], duration: Int = 30) -> FeedItem {
        let videoId = String(("v\(n)" + "___________").prefix(11))
        var item = FeedItem(id: "yt:\(videoId)", kind: .short, topic: .travel, level: .A2, title: "t-\(n)",
                            source: FeedSource(creator: "creator-\(channel)", platform: .youtube, url: nil),
                            video: FeedVideo(videoId: videoId, durationSeconds: duration, isShort: true, thumbnailUrl: "",
                                             isTargetLanguageAudio: true, requiresTargetTranscript: false))
        item.topics = topics
        item.channelId = "UC" + String((channel + String(repeating: "x", count: 22)).prefix(22))
        return item
    }

    // MARK: - FE-17: priors

    @Test(arguments: TargetLanguageConfig.testRuns)
    func anExpiredFactContributesNothing(_ language: TargetLanguageConfig) throws {
        let tree = try tree()
        let s = store(language)
        #expect(s.currentTargetLanguage.code == language.code)
        guard case .success(let fact) = s.rememberKiriFact(travelFact(days: 14, tree: tree), tree: tree, now: now) else {
            Issue.record("the fact was refused"); return
        }
        let travel = try #require(tree.id(forSlug: "travel"))
        #expect(fact.topicIds == [travel])
        for d in 0..<14 {
            let priors = s.profilePriors(tree: tree, now: now.addingTimeInterval(Double(d) * day + 3_600))
            #expect((priors.topics.first { $0.id == travel }?.w ?? 0) > 0, "day \(d)")
        }
        for d in [14, 15, 40] {
            let priors = s.profilePriors(tree: tree, now: now.addingTimeInterval(Double(d) * day + 1))
            #expect(priors.isEmpty, "day \(d): \(priors.topics)")
        }
        // The fade: full for most of the life, then down to nothing at expiry.
        #expect(fact.fade(at: now.addingTimeInterval(day)) == 1)
        #expect(fact.fade(at: now.addingTimeInterval(13 * day)) < 1)
        #expect(fact.effectiveWeight(at: now.addingTimeInterval(14 * day)) == 0)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func goalsMapToScenarioPacksAndTheirTopics(_ language: TargetLanguageConfig) throws {
        let tree = try tree()
        var profile = LearnerProfile()
        profile.setGoals([.travel], now: now)
        let priors = ProfilePriors.make(profile, tree: tree, now: now)
        let travel = try #require(tree.id(forSlug: "travel"))
        let tips = try #require(tree.id(forSlug: "travel_tips"))
        let recipes = try #require(tree.id(forSlug: "recipes"))
        #expect(priors.goalMatch(topicIds: [String(tips)]) == 1, "a level-2 node under the goal's domain")
        #expect(priors.goalMatch(topicIds: [String(recipes)]) == 0)
        #expect(priors.goalMatch(topicIds: [], scenario: "Hotel") == 1)
        #expect(priors.goalMatch(topicIds: [], scenario: "office") == 0)
        #expect(priors.topics.contains { $0.id == travel && abs($0.w - Tuning.profileGoalWeight) < 1e-9 })
        // The planner values a travel scenario pack above an unrelated one through goalMatch.
        let pack = LearningCardCandidate(id: "pack:scenario:a", kind: .scenarioPack, topicIds: [String(tips)])
        let other = LearningCardCandidate(id: "pack:scenario:b", kind: .scenarioPack, topicIds: [String(recipes)])
        let planner = LearningPlannerProfile(level: .A2, goalTopics: priors.goalTopics)
        let v1 = LearningSlotPlanner.value(pack, targets: [:], session: LearningPlannerSession(), profile: planner)
        let v2 = LearningSlotPlanner.value(other, targets: [:], session: LearningPlannerSession(), profile: planner)
        #expect(v1 > v2)
        // No goals: no match, no priors.
        #expect(ProfilePriors.make(LearnerProfile(), tree: tree, now: now).isEmpty)
        // No tree on the device: node ids mean nothing, so no priors (never a crash).
        #expect(ProfilePriors.make(profile, tree: .empty, now: now).topics.isEmpty)
        _ = language
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func thePriorsNeverExceedTheAffinityClamp(_ language: TargetLanguageConfig) throws {
        let tree = try tree()
        var profile = LearnerProfile()
        profile.setGoals(Set(LearnerGoal.allCases), now: now)
        let travel = try #require(tree.id(forSlug: "travel"))
        profile.declareInterest([travel], now: now)
        for i in 0..<5 {
            profile.facts.append(KiriFact(id: "f\(i)", label: "x", topicIds: [travel], weight: 1, createdAt: now,
                                          expiresAt: now.addingTimeInterval(30 * day)))
        }
        // A weight decoded out of range is clamped too.
        var wild = KiriFact(label: "y", topicIds: [travel], createdAt: now)
        wild.weight = 7
        profile.facts.append(wild)
        let priors = ProfilePriors.make(profile, tree: tree, now: now)
        #expect(!priors.topics.isEmpty && priors.topics.count <= Tuning.profilePriorRequestTopics)
        #expect(priors.topics.allSatisfy { $0.w > 0 && $0.w <= 1 })
        #expect(priors.goalTopics.values.allSatisfy { $0 >= 0 && $0 <= 1 })
        // Taste's combined read stays inside its clamp with the strongest profile layer.
        var taste = FeedTaste()
        let item = video(1, channel: "a", topics: [FeedTopicWeight(id: travel, w: 1)])
        for _ in 0..<40 { taste.record(.liked, item: item, features: TasteItemFeatures(item: item, tree: tree), fit: .comfort, tree: tree, now: now) }
        let snapshot = TasteSnapshot(taste: taste, context: TasteReadContext(profileTopics: priors.topics), tree: tree, now: now)
        let score = snapshot.score(TasteItemFeatures(item: item, tree: tree))
        #expect(score.combined <= 1 && score.combined >= -1)
        _ = language
    }

    @Test func profileDecodingIsTolerant() throws {
        let json = """
        {"goals": ["travel", "space-travel", 3], "goalsSkipped": "yes", "declaredInterests": [51, -4, 0],
         "levelSelfReport": "fluent", "facts": [
            {"id": "a", "label": "ok", "topicIds": [51], "createdAt": 0, "weight": 9},
            {"label": "no id"},
            {"id": "b", "createdAt": "not a date"}
         ], "forgottenFacts": {"c": 0}, "profiling": {"records": {"goals": {"shown": -3, "lastAnswer": "nope"}}},
         "unknownField": true}
        """
        let profile = try JSONDecoder().decode(LearnerProfile.self, from: Data(json.utf8))
        #expect(profile.goals.isEmpty, "a mixed array falls back to no goals")
        #expect(!profile.goalsSkipped)
        #expect(profile.declaredInterests == [51])
        #expect(profile.levelSelfReport == nil)
        #expect(profile.facts.map(\.id) == ["a"])
        #expect(profile.facts.first?.weight == 1)
        #expect(profile.forgottenFacts.keys.sorted() == ["c"])
        #expect(profile.profiling.record(.goals).shown == 0 && profile.profiling.record(.goals).lastAnswer == nil)
        // An empty object and a garbage book decode to defaults.
        #expect(try JSONDecoder().decode(LearnerProfile.self, from: Data("{}".utf8)) == LearnerProfile())
        let book = try JSONDecoder().decode(LearnerProfileBook.self, from: Data(#"{"profiles": 4, "memory": {"usesMemory": "x"}}"#.utf8))
        #expect(book == LearnerProfileBook())
        // A round trip keeps everything.
        var full = LearnerProfile()
        full.setGoals([.work, .exams], now: now)
        full.setLevelSelfReport(.some, now: now)
        full.declareInterest([51, 5101], now: now)
        full.facts = [KiriFact(id: "z", label: "l", topicIds: [51], scenarioPackIds: ["hotel"], createdAt: now, source: .learner)]
        full.profiling.noteShown(.goals, day: 2, at: now)
        let again = try JSONDecoder().decode(LearnerProfile.self, from: JSONEncoder().encode(full))
        #expect(again == full)
    }

    // MARK: - FE-17: Kiri memory

    @Test(arguments: TargetLanguageConfig.testRuns)
    func kiriMemoryIsSmallDeletableAndBehindConsent(_ language: TargetLanguageConfig) throws {
        let tree = try tree()
        let s = store(language)
        // Journal facts need the opt-in; memory off refuses everything.
        var journal = travelFact(days: 10, tree: tree)
        journal.source = .journal
        #expect(s.rememberKiriFact(journal, tree: tree, now: now) == .failure(.journalNotAllowed))
        s.setKiriMemory(remembersJournals: true, now: now)
        #expect((try? s.rememberKiriFact(journal, tree: tree, now: now).get()) != nil)
        s.setKiriMemory(usesMemory: false, now: now)
        #expect(s.rememberKiriFact(travelFact(days: 10, tree: tree), tree: tree, now: now) == .failure(.memoryOff))
        s.setKiriMemory(usesMemory: true, now: now)
        // Nothing the engine can read, or no label: refused.
        #expect(s.rememberKiriFact(KiriFactProposal(label: "x", topicSlugs: ["no_such_slug"]), tree: tree, now: now) == .failure(.empty))
        #expect(s.rememberKiriFact(KiriFactProposal(label: "  ", topicSlugs: ["travel"]), tree: tree, now: now) == .failure(.empty))
        // Small: the cap holds, the soonest to expire goes first.
        for i in 0..<(Tuning.kiriMemoryMaxFacts + 5) {
            _ = s.rememberKiriFact(KiriFactProposal(label: "f\(i)", topicSlugs: ["food"], days: 10 + i), tree: tree, now: now)
        }
        #expect(s.learnerProfile.facts.count == Tuning.kiriMemoryMaxFacts)
        #expect(!s.learnerProfile.facts.contains { $0.label == "f0" })
        // Labels are one trimmed line within the budget.
        #expect(KiriMemory.cleanLabel("a\n  b   c") == "a b c")
        #expect(KiriMemory.cleanLabel(String(repeating: "x", count: 500)).count == Tuning.kiriFactLabelMaxChars)
        // Kiri may name its facts only with the memory setting AND the AI consent.
        #expect(s.kiriPromptContext(consent: FixedKiriConsent(allowsAI: false), now: now) == nil)
        let context = try #require(s.kiriPromptContext(consent: FixedKiriConsent(allowsAI: true), now: now))
        #expect(context.facts.count == Tuning.kiriMemoryMaxFacts)
        #expect(context.promptSection.contains("f24"))
        s.setKiriMemory(usesMemory: false, now: now)
        #expect(s.kiriPromptContext(consent: FixedKiriConsent(allowsAI: true), now: now) == nil)
        s.setKiriMemory(usesMemory: true, now: now)
        // Deletable: one, then all.
        let first = try #require(s.learnerProfile.facts.first)
        s.forgetKiriFact(first.id, now: now)
        #expect(!s.learnerProfile.facts.contains { $0.id == first.id })
        #expect(s.learnerProfile.forgottenFacts[first.id] != nil)
        s.forgetAllKiriFacts(now: now)
        #expect(s.learnerProfile.facts.isEmpty)
        #expect(s.profilePriors(tree: tree, now: now).isEmpty)
        // The App Store package's consent store backs the default adapter.
        let privacy = PrivacyStore(defaults: nil)
        #expect(!PrivacyStoreKiriConsent(store: privacy).allowsAI)
        privacy.grantAI(now: now, accountID: "u-1")
        #expect(PrivacyStoreKiriConsent(store: privacy).allowsAI)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func theProfileTravelsInTheAccountAndForgottenFactsStayForgotten(_ language: TargetLanguageConfig) throws {
        let tree = try tree()
        let a = store(language)
        a.setLearnerGoals([.travel, .culture], now: now)
        a.setLevelSelfReport(.aLot, now: now)
        let kept = try a.rememberKiriFact(travelFact(days: 30, tree: tree), tree: tree, now: now).get()
        let row = try JSONDecoder().decode(ProgressSnapshot.self, from: JSONEncoder().encode(a.makeSnapshot()))
        #expect(row.learnerProfile?.profiles[language.code] != nil)

        let b = store(language)
        b.apply(snapshot: row)
        #expect(b.learnerProfile.goals == [.travel, .culture])
        #expect(b.learnerProfile.levelSelfReport == .aLot)
        #expect(b.learnerProfile.facts.map(\.id) == [kept.id])

        // Forgotten on B later; A's older copy of the fact never brings it back.
        b.forgetKiriFact(kept.id, now: now.addingTimeInterval(day))
        let rowB = try JSONDecoder().decode(ProgressSnapshot.self, from: JSONEncoder().encode(b.makeSnapshot()))
        a.apply(snapshot: rowB)
        #expect(a.learnerProfile.facts.isEmpty)
        let rowA = try JSONDecoder().decode(ProgressSnapshot.self, from: JSONEncoder().encode(a.makeSnapshot()))
        b.apply(snapshot: rowA)
        #expect(b.learnerProfile.facts.isEmpty)

        // Newest goals win; an earlier row without the field keeps the device's.
        a.setLearnerGoals([.work], now: now.addingTimeInterval(2 * day))
        var old = a.makeSnapshot()
        old.learnerProfile = nil
        b.apply(snapshot: old)
        #expect(b.learnerProfile.goals == [.travel, .culture])
        b.apply(snapshot: a.makeSnapshot())
        #expect(b.learnerProfile.goals == [.work])

        // Sign-out clears the device copy (the account keeps its own).
        b.clearForSignOut()
        #expect(b.learnerProfile == LearnerProfile())
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aProfileNeverLeaksIntoAnotherLanguage(_ language: TargetLanguageConfig) throws {
        let tree = try tree()
        let s = store(language)
        s.setLearnerGoals([.exams], now: now)
        _ = s.rememberKiriFact(travelFact(days: 30, tree: tree), tree: tree, now: now)
        let other = TargetLanguageConfig.testRuns.first { $0.code != language.code }!
        #expect(s.switchTargetLanguage(to: other.code, now: now))
        #expect(s.learnerProfile == LearnerProfile())
        #expect(s.profilePriors(tree: tree, now: now).isEmpty)
        #expect(s.switchTargetLanguage(to: language.code, now: now))
        #expect(s.learnerProfile.goals == [.exams] && s.learnerProfile.facts.count == 1)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func aFactRaisesItsContentForItsLifeThenStops(_ language: TargetLanguageConfig) throws {
        // FE-17's acceptance, at the component level: a "travel, 14 days" fact raises travel
        // content's taste read and travel scenario packs for 14 days, then nothing.
        let tree = try tree()
        let s = store(language)
        _ = try s.rememberKiriFact(travelFact(days: 14, tree: tree), tree: tree, now: now).get()
        let tips = try #require(tree.id(forSlug: "travel_tips"))
        let recipes = try #require(tree.id(forSlug: "recipes"))
        let travelItem = video(1, channel: "a", topics: [FeedTopicWeight(id: tips, w: 1)])
        let foodItem = video(2, channel: "b", topics: [FeedTopicWeight(id: recipes, w: 1)])
        func reads(at t: Date) -> (travel: Double, food: Double, pack: Double) {
            let priors = s.profilePriors(tree: tree, now: t)
            let snap = TasteSnapshot(taste: FeedTaste(), context: TasteReadContext(profileTopics: priors.topics), tree: tree, now: t)
            return (snap.score(TasteItemFeatures(item: travelItem, tree: tree)).combined,
                    snap.score(TasteItemFeatures(item: foodItem, tree: tree)).combined,
                    priors.goalMatch(topicIds: [String(tips)], scenario: "hotel"))
        }
        for d in [0, 7, 13] {
            let r = reads(at: now.addingTimeInterval(Double(d) * day + 60))
            #expect(r.travel > r.food, "day \(d)")
            #expect(r.pack > 0, "day \(d)")
        }
        let after = reads(at: now.addingTimeInterval(14 * day + 60))
        #expect(after.travel == after.food && after.pack == 0)
        // The pool request carries the same nodes while the fact lives, none after.
        var inputs = s.poolFeedInputs(language: language, requestId: "11111111-1111-4111-8111-111111111111", held: [], now: now)
        inputs.profileTopics = s.profilePriors(tree: tree, now: now).topics
        let request = try #require(PoolFeedRequests.request(inputs))
        #expect(!request.profileTopics.isEmpty && request.profileTopics.allSatisfy { $0.w > 0 && $0.w <= 1 })
        inputs.profileTopics = s.profilePriors(tree: tree, now: now.addingTimeInterval(15 * day)).topics
        #expect(PoolFeedRequests.request(inputs)?.profileTopics.isEmpty == true)
    }

    // MARK: - FE-23: the scheduler

    private func feedState(day: Int = 1, newsShare: Double = 0, levelKnown: Bool = true) -> ProfilingFeedState {
        ProfilingFeedState(dayIndex: day, newsHidden: false, newsShare: newsShare, newsSet: false, levelKnown: levelKnown,
                           countryKnown: true, followsCount: 0, domainsWithEvidence: 0)
    }

    private func longWatch(node: Int? = nil, lowEvidence: Bool = true, creator: String = "UCa") -> ProfilingMoment {
        .contentLeft(ProfilingContentMoment(isVideo: true, watchedFraction: 1, dwellSeconds: 30,
                                            creatorHandle: FeedFollowHandle(kind: .channel, ref: creator, label: "c"),
                                            domainLowEvidence: lowEvidence, level2Node: node, topicIds: node.map { [$0] } ?? []))
    }

    private func session(contentCards: Int) -> ProfilingSession {
        var s = ProfilingSession()
        for _ in 0..<contentCards { s.note(.contentLeft(ProfilingContentMoment(isVideo: true, watchedFraction: 0.1, dwellSeconds: 3))) }
        return s
    }

    @Test func noAskAtFirstOpenOrInTheFirstQuietCards() {
        let profile = LearnerProfile()
        for cards in 0..<Tuning.profilingQuietCards {
            var s = session(contentCards: cards)
            s.note(longWatch())
            let shownAfter = s.contentCardsLeft
            let ask = ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: s, feed: feedState(day: 3),
                                            moment: longWatch(), now: now)
            #expect(shownAfter < Tuning.profilingQuietCards ? ask == nil : true, "after \(shownAfter) cards")
        }
        var s = session(contentCards: Tuning.profilingQuietCards)
        s.note(longWatch())
        #expect(ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: s, feed: feedState(day: 3),
                                      moment: longWatch(), now: now) != nil)
    }

    @Test func capsPerSessionAndPerDayHold() {
        var profile = LearnerProfile()
        var s = session(contentCards: 10)
        s.note(longWatch())
        #expect(ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: s, feed: feedState(day: 3),
                                      moment: longWatch(), now: now) != nil)
        s.noteShown()
        #expect(Tuning.profilingMaxAsksPerSession == 1)
        #expect(ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: s, feed: feedState(day: 3),
                                      moment: longWatch(), now: now) == nil, "one per session")
        // Two shown today: a fresh session still gets none today.
        profile.profiling.noteShown(.goals, day: 3, at: now)
        profile.profiling.noteShown(.levelBand, day: 3, at: now)
        var fresh = session(contentCards: 10)
        fresh.note(longWatch())
        #expect(ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: fresh, feed: feedState(day: 3),
                                      moment: longWatch(creator: "UCb"), now: now.addingTimeInterval(3_600)) == nil, "two per day")
        #expect(ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: fresh, feed: feedState(day: 4),
                                      moment: longWatch(creator: "UCb"), now: now.addingTimeInterval(day + 3_600)) != nil, "a new day")
        // After the first week only "More like this?" stays, every 3 days at most.
        var late = LearnerProfile()
        late.profiling.noteShown(.moreLikeThis, day: 9, at: now)
        let lateAsk = ProfilingAsks.nextAsk(state: late.profiling, profile: late, session: fresh, feed: feedState(day: 10),
                                            moment: longWatch(), now: now.addingTimeInterval(day + 60))
        #expect(lateAsk == nil, "within 3 days of the last ask")
        let later = ProfilingAsks.nextAsk(state: late.profiling, profile: late, session: fresh, feed: feedState(day: 12, levelKnown: false),
                                          moment: longWatch(), now: now.addingTimeInterval(3 * day + 60))
        #expect(later?.id == .moreLikeThis)
    }

    @Test func aSkippedAskReturnsAtMostOnce() {
        var state = ProfilingState()
        state.noteShown(.goals, day: 2, at: now)
        state.noteSkipped(.goals, at: now)
        #expect(!state.isOpen(.goals, at: now.addingTimeInterval(day)))
        #expect(state.isOpen(.goals, at: now.addingTimeInterval(Double(Tuning.profilingRetryAfterDays) * day + 1)))
        state.noteShown(.goals, day: 4, at: now.addingTimeInterval(2 * day + 1))
        state.noteSkipped(.goals, at: now.addingTimeInterval(2 * day + 2))
        #expect(!state.isOpen(.goals, at: now.addingTimeInterval(30 * day)), "never a third time")
        // Answered: closed for good.
        var answered = ProfilingState()
        answered.noteAnswered(.levelBand, answer: .some, at: now)
        #expect(!answered.isOpen(.levelBand, at: now.addingTimeInterval(30 * day)))
        // "More like this?" repeats, but two skips in a row stop it.
        var more = ProfilingState()
        more.noteAnswered(.moreLikeThis, answer: .yes, at: now)
        #expect(more.isOpen(.moreLikeThis, at: now.addingTimeInterval(2 * day)))
        more.noteSkipped(.moreLikeThis, at: now)
        more.noteSkipped(.moreLikeThis, at: now)
        #expect(!more.isOpen(.moreLikeThis, at: now.addingTimeInterval(9 * day)))
    }

    @Test func theValueOrderPrefersTheNewsAskOnceTheNewsShareIsAboveZero() {
        let profile = LearnerProfile()
        let node = 5107
        var s = session(contentCards: 8)
        let read = ProfilingMoment.contentLeft(ProfilingContentMoment(isNews: true, dwellSeconds: 40, level2Node: node,
                                                                      level2Label: "n", topicIds: [node]))
        for _ in 0..<Tuning.profilingTopicCompletions { s.note(read) }
        let none = ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: s, feed: feedState(day: 1, newsShare: 0),
                                         moment: read, now: now)
        let some = ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: s, feed: feedState(day: 1, newsShare: 0.2),
                                         moment: read, now: now)
        #expect(none?.id == .followTopic)
        #expect(some?.id == .newsWanted)
        // The level ask outranks both while the band is wide.
        var wide = s
        wide.note(.learningLeft(isPack: true, answered: true))
        let level = ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: wide,
                                          feed: feedState(day: 1, newsShare: 0.2, levelKnown: false), moment: read, now: now)
        #expect(level?.id == .levelBand)
    }

    @Test func completenessMath() {
        var profile = LearnerProfile()
        var feed = ProfilingFeedState()
        #expect(ProfilingAsks.profileCompleteness(profile: profile, feed: feed) == 0)
        feed.domainsWithEvidence = 1
        #expect(abs(ProfilingAsks.profileCompleteness(profile: profile, feed: feed) - (1.0 / 3) / 4) < 1e-9)
        feed.domainsWithEvidence = 5
        #expect(ProfilingAsks.profileCompleteness(profile: profile, feed: feed) == 0.25)
        feed.newsHidden = true
        #expect(ProfilingAsks.profileCompleteness(profile: profile, feed: feed) == 0.5)
        profile.skipGoals(now: now)
        #expect(ProfilingAsks.profileCompleteness(profile: profile, feed: feed) == 0.75)
        #expect(ProfilingAsks.isTailored(profile: profile, feed: feed))
        profile.setLevelSelfReport(.some, now: now)
        #expect(ProfilingAsks.profileCompleteness(profile: profile, feed: feed) == 1)
        feed = ProfilingFeedState(followsCount: 1)
        #expect(ProfilingAsks.tastePart(feed) == 1)
    }

    // MARK: - FE-23 inside the feed

    private func sources(_ items: [FeedItem]) -> FeedSources {
        FeedSources(fetch: { request in
            var batch = FeedSourceBatch()
            batch.items = request.page == 0 ? items : []
            return batch
        }, transcript: { _ in .noCaptions })
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func anAskIsItsOwnCardAfterTheCardOnScreenAndEveryAnswerIsReversible(_ language: TargetLanguageConfig) async throws {
        let tree = try tree()
        let s = store(language)
        let nodes = [try #require(tree.id(forSlug: "travel_tips")), try #require(tree.id(forSlug: "recipes")),
                     try #require(tree.id(forSlug: "city_guides"))]
        let items = (0..<40).map { video($0, channel: "c\($0 % 13)", topics: [FeedTopicWeight(id: nodes[$0 % 3], w: 1)]) }
        s.setLevelSelfReport(.some, now: now)   // a narrow band: the level ask is not due
        let model = FeedModel(store: s, language: language, sources: sources(items), seed: 7)
        model.tasteTree = tree
        model.firstCardBudgetMs = 0
        await model.load(now: now)
        var t = now
        var placedAt: (ask: Int, onScreen: Int)? = nil
        var contentBefore = 0
        var position = 0
        while position < model.items.count && position < 30 {
            let item = model.items[position]
            model.cardDidAppear(item, now: t)
            if ProfilingCards.isAskCard(item) { break }
            if item.kind.isContent {
                model.playbackDidStart(now: t)
                t = t.addingTimeInterval(31)
                model.playbackDidStop(now: t)
                model.cardDidDisappear(item, watchedSeconds: 31, now: t)
                contentBefore += 1
            } else {
                t = t.addingTimeInterval(5)
                model.cardDidDisappear(item, now: t)
            }
            if placedAt == nil, let index = model.items.firstIndex(where: ProfilingCards.isAskCard),
               let left = model.items.firstIndex(where: { $0.id == item.id }) {
                placedAt = (index, left)
            }
            position += 1
            t = t.addingTimeInterval(1)
        }
        let placed = try #require(placedAt, "an ask was placed")
        #expect(placed.ask >= placed.onScreen + 2, "after the card on screen and the one after it: never over or before playback")
        #expect(contentBefore >= Tuning.profilingQuietCards, "never in the first \(Tuning.profilingQuietCards) cards")
        let card = model.items[placed.ask]
        let ask = try #require(model.profilingAsk(for: card))
        #expect(!card.kind.isContent && !card.kind.isVideo, "an ask is not media")
        #expect(ask.id == .moreLikeThis, "\(ask.id)")
        #expect(s.learnerProfile.profiling.record(.moreLikeThis).shown == 1)

        // "Follow <creator>" follows through FE-22's list; Settings' unfollow reverses it.
        let handle = try #require(ask.handle)
        #expect(model.answerProfilingAsk(card, answer: .follow, now: t))
        #expect(!model.answerProfilingAsk(card, answer: .yes, now: t), "one answer per card")
        #expect(model.followList.isFollowing(handle))
        model.unfollow(handle, now: t)
        #expect(!model.followList.isFollowing(handle))
        #expect(s.learnerProfile.profiling.record(.moreLikeThis).answered == 1)
        // Leaving an answered card is not a skip.
        model.cardDidDisappear(card, now: t.addingTimeInterval(2))
        #expect(s.learnerProfile.profiling.record(.moreLikeThis).skipped == 0)
    }

    @Test(arguments: TargetLanguageConfig.testRuns)
    func everyAnswerWritesThroughItsOwnerAndIsReversibleInSettings(_ language: TargetLanguageConfig) async throws {
        let tree = try tree()
        let s = store(language)
        let model = FeedModel(store: s, language: language, sources: sources([]), seed: 3)
        model.tasteTree = tree
        func card(_ ask: ProfilingAsk, _ n: Int) -> FeedItem {
            let c = ProfilingCards.card(for: ask, serial: 100 + n, language: language)
            model.profiling.asks[c.id] = ask
            return c
        }
        let travel = try #require(tree.id(forSlug: "travel"))
        // Goals → Settings clears them.
        #expect(model.answerProfilingAsk(card(ProfilingAsk(id: .goals), 1), answer: .goals, goals: [.travel, .work], now: now))
        #expect(s.learnerProfile.goals == [.travel, .work])
        s.setLearnerGoals([], now: now.addingTimeInterval(1))
        #expect(s.learnerProfile.goals.isEmpty)
        // Level → Settings clears it.
        #expect(model.answerProfilingAsk(card(ProfilingAsk(id: .levelBand), 2), answer: .some, now: now))
        #expect(s.learnerProfile.levelSelfReport == .some)
        s.setLevelSelfReport(nil, now: now.addingTimeInterval(1))
        #expect(s.learnerProfile.levelSelfReport == nil)
        // News → the mix in News settings.
        #expect(model.answerProfilingAsk(card(ProfilingAsk(id: .newsWanted), 3), answer: .country, now: now))
        #expect(s.newsPreferences.preferences(language: language.code).emphasis(for: .country) == .more)
        s.newsPreferences.update(language: language.code) { $0.setEmphasis(.normal, for: .country) }
        #expect(s.newsPreferences.preferences(language: language.code).emphasis.isEmpty)
        // "No news" hides news; the feed settings' toggle shows it again.
        #expect(model.answerProfilingAsk(card(ProfilingAsk(id: .newsWanted), 4), answer: .off, now: now))
        #expect(s.feedTaste.isHidden(.news))
        model.setHidden(.news, false)
        #expect(!s.feedTaste.isHidden(.news))
        // More like this → a declared interest; Settings removes it.
        #expect(model.answerProfilingAsk(card(ProfilingAsk(id: .moreLikeThis, topicIds: [travel]), 5), answer: .yes, now: now))
        #expect(s.learnerProfile.declaredInterests == [travel])
        s.removeDeclaredInterest(travel, now: now.addingTimeInterval(1))
        #expect(s.learnerProfile.declaredInterests.isEmpty)
        // Topic follow → FE-22's list; unfollow reverses.
        let topic = FeedFollowHandle(kind: .topic, ref: String(travel), label: "Travel")
        #expect(model.answerProfilingAsk(card(ProfilingAsk(id: .followTopic, handle: topic, topicIds: [travel]), 6), answer: .follow, now: now))
        #expect(model.followList.isFollowing(topic))
        model.unfollow(topic, now: now)
        #expect(!model.followList.isFollowing(topic))
        // An answer the card does not offer is refused.
        #expect(!model.answerProfilingAsk(card(ProfilingAsk(id: .levelBand), 7), answer: .follow, now: now))
    }
}
