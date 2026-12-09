import Foundation
import Testing
@testable import Okiri

@MainActor
struct LearningLoopJourneyTests {
    let start = EngineFixtures.now
    let conceptID = "greetings"

    /// S06 fr-v1 supplies the greeting, reviewed sense, source and cue. The two
    /// other authored items come from the shipped French pack, so both the word
    /// and its alternatives compete with ordinary, eligible material.
    func inventory() throws -> [GapItem] {
        let url = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
            .appendingPathComponent("Resources/FoundationContent.json")
        let file = try FoundationContentLoader.file ?? FoundationContentLoader.load(from: url)
        let all = FoundationContentLoader.gaps(from: file, now: start)
        var cue = try #require(all.first { $0.contentItemId == "greetings-politeness.1" })
        cue.id = "greet-item"
        cue.conceptId = conceptID
        var otherGreeting = try #require(all.first { $0.contentItemId == "greetings-politeness.2" })
        otherGreeting.id = "greetings-politeness.2"
        otherGreeting.conceptId = conceptID
        var distractors = all.filter { ["everyday-vocab.1", "everyday-vocab.2"].contains($0.contentItemId) }
        #expect(distractors.count == 2)
        for i in distractors.indices {
            distractors[i].id = try #require(distractors[i].contentItemId)
        }
        return [cue, otherGreeting] + distractors
    }

    func open(_ storage: ScratchDefaults, content: [GapItem]) throws -> AppStore {
        let store = AppStore(persistence: storage.defaults)
        store.calendar.timeZone = .gmt
        store.foundationContent = { _ in content }
        store.speakPackInventory = {
            $0 == "fr" ? SpeakEvidencePack(languageCode: "fr", variety: "standard-european", revision: "fr-v1") : nil
        }
        let source = try currentSource()
        store.maySaveContextualSelection = { source.validates($0) && $1.scope == .personal }
        return store
    }

    private func currentSource() throws -> ContextualCaptureSource {
        try #require(ContextualCaptureSource(
            scope: .personal, targetLanguageCode: "fr", itemID: "greet-item", attributionID: "tone-source",
            cues: [.init(id: "greet-cue", revision: "1", text: "Bonjour", timestamp: 0, tokenRanges: [0..<7])],
            allowsCrossCueSelection: false
        ))
    }

    func saveEncounter(in store: AppStore, at date: Date) throws -> GapItem {
        let source = try currentSource()
        let token = ContextualCaptureSource.Token(cueID: "greet-cue", index: 0)
        let selection = try #require(source.select(from: token, through: token))
        let gloss = WordGloss(term: "Bonjour", translation: "Hello", explanation: "", example: "", exampleTranslation: "")
        let sense = ReviewedSense(inventoryID: "fr-v1", senseID: "greet-sense", examples: [])
        let draft = try #require(CaptureBuilder.contextualDraft(
            selection: selection, access: store.personalLibraryAccess, sourceType: .listening,
            sourceTab: "watch", lookup: .gloss(gloss),
            reviewed: .init(selection: selection, gloss: gloss, sense: sense, conceptID: conceptID)
        ))
        guard case let .saved(gap) = store.capture(draft, now: date) else {
            throw JourneyError.missingCapture
        }
        #expect(gap.conceptId == conceptID)
        #expect(gap.contextualSelection?.spans.first?.revision == "1")
        #expect(gap.reviewedSense == sense)
        #expect(gap.nextReviewAt == date && gap.reviewCount == 0)
        return gap
    }

    private enum JourneyError: Error { case missingCapture, missingBooking, missingOffer }

    func context(for store: AppStore) -> SpeakJournalContext {
        let owner = store.speakJournalContext
        return SpeakJournalContext(ownerID: owner.ownerID, targetLanguage: owner.targetLanguage,
                                   nativeLanguage: owner.nativeLanguage, level: owner.level,
                                   processingConsent: ConsentRecord(version: 1, grantedAt: start), trainingConsent: nil,
                                   pack: owner.pack, bookingCalendar: owner.bookingCalendar)
    }

    func closeHint(in store: AppStore, archiveRoot: URL, at date: Date) async throws -> SpeakArchiveKey {
        let archive = SpeakArchive(root: archiveRoot, analyze: { _, _, _, _ in nil })
        let key = try await LearningLoopLiveSpeak.closeHint(in: store, context: context(for: store),
                                                            archive: archive, at: date)
        let retained = try #require(await archive.entry(for: key))
        let origin = try #require(retained.evidenceOrigin)
        #expect(origin.eventId == key.sessionID && origin.dayKey == store.dayKey(date))
        let link = try #require(origin.libraryMatches?.first)
        #expect(link.conceptId == conceptID && link.itemID == "greet-item" && link.senseID == "greet-sense")
        #expect(link.cues.map(\.cueID) == ["greet-cue"] && link.cues.map(\.revision) == ["1"])
        let account = try #require(store.lastSignedInUserId)
        #expect(origin.scope == .personal && origin.learner == .account(account))
        #expect(origin.pack == SpeakEvidencePack(languageCode: "fr", variety: "standard-european", revision: "fr-v1"))
        print("LearningLoop \(account) event=\(key.sessionID) origin=personal/journal observedUTC=\(origin.occurredAt) day=\(origin.dayKey) pack=fr/standard-european/fr-v1 item=greet-item cue=greet-cue@1 sense=greet-sense")
        return key
    }

    var catalogue: FeedSources {
        FeedSources(fetch: { request in
            let topics: [FeedTopic] = [.culture, .science, .sports, .music, .environment, .travel]
            let items = (0..<Tuning.feedPageSize).map { index in
                let topic = topics[index % topics.count]
                let creator = "source-\(index)"
                if index.isMultiple(of: 2) {
                    let id = String(format: "fx%09d", request.page * Tuning.feedPageSize + index)
                    let kind: FeedKind = index.isMultiple(of: 4) ? .short : .clip
                    let video = FeedVideo(videoId: id, durationSeconds: kind == .short ? 45 : 120,
                                          isShort: kind == .short, thumbnailUrl: "", isTargetLanguageAudio: true,
                                          requiresTargetTranscript: false)
                    return FeedItem(id: "yt:\(id)", kind: kind, topic: topic, level: .A1, title: id,
                                    source: FeedSource(creator: creator, platform: .youtube, url: nil), video: video)
                }
                let id = "news:fixture-\(request.page)-\(index)"
                return FeedItem(id: id, kind: .news, topic: topic, level: .A1, title: id,
                                source: FeedSource(creator: creator, platform: .news, url: nil))
            }
            return FeedSourceBatch(items: items)
        }, transcript: { _ in .noCaptions })
    }

    func page(_ store: AppStore, at date: Date) async -> FeedModel {
        let feed = FeedModel(store: store, sources: catalogue, seed: 17)
        await feed.load(now: date)
        return feed
    }

    /// Move through the unlocked tail as the feed view does. A media exit may
    /// recompose the next cards, so resolve each position after the prior exit.
    private func scroll(_ feed: FeedModel, from date: Date,
                        until matches: (FeedItem) -> Bool) async throws -> (card: FeedItem, position: Int, at: Date) {
        for index in 0..<(4 * Tuning.feedPageSize) {
            let shownAt = date + Double(index * 4)
            await feed.loadMoreIfNeeded(currentIndex: index, now: shownAt)
            guard feed.items.indices.contains(index) else { break }
            let card = feed.items[index]
            feed.cardDidAppear(card, awaitingFrame: card.kind.isVideo, now: shownAt)
            if card.kind.isVideo { feed.cardPlaybackBecameUseful(card, now: shownAt) }
            if matches(card) { return (card, index + 1, shownAt) }
            feed.cardDidDisappear(card, watchedSeconds: card.kind.isVideo ? 3 : nil, now: shownAt + 3)
        }
        throw JourneyError.missingOffer
    }

    /// Compare actions and concepts across accounts. The Library assigns its own
    /// private card ID to each save, so raw card IDs would fabricate a divergence.
    private func actions(_ model: FeedModel) -> [String] {
        model.items.map { item in
            if let check = item.quickCheck {
                if let recall = check.recall, let origin = recall.practiceOrigin,
                   let binding = origin.libraryMatches?.first(where: { $0.gapID == recall.gapId }) {
                    return "recall/saved:\(binding.senseID)"
                }
                if let recall = check.recall { return "recall/authored:\(recall.gapId)" }
                return "recognize/\(check.conceptId ?? "unlinked")"
            }
            if let micro = item.microLesson { return "lesson/\(micro.conceptId)" }
            return item.id
        }
    }

    @Test func oneCueTravelsFromLibraryAndSpeakThroughRecallAndRescheduling() async throws {
        let content = try inventory()
        let names = ["loop-a", "loop-b", "loop-control", "loop-recognition-only"]
        let disks = names.map { _ in ScratchDefaults() }
        let archiveRoot = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: archiveRoot) }
        let journalAt = start + 60
        var keys: [SpeakArchiveKey] = []
        var savedIDs: [String] = []

        // Everyone sees and saves the same cue. The control has exactly the same
        // Library inventory, including the saved word, but receives no journal event.
        for (name, disk) in zip(names, disks) {
            let store = try open(disk, content: content)
            store.beginSession(userId: name)
            store.concepts.append(EngineFixtures.concept(conceptID, category: .vocabulary))
            // The pack knows both forms. Bonsoir already belongs to these decks;
            // Bonjour first enters each learner's deck via the reviewed cue below.
            store.gaps = content.filter { $0.id != "greet-item" }
            let saved = try saveEncounter(in: store, at: start)
            savedIDs.append(saved.id)
            if name == "loop-a" || name == "loop-b" {
                keys.append(try await closeHint(in: store, archiveRoot: archiveRoot, at: journalAt))
            }
            #expect(store.concept(conceptID)?.proof.isEmpty == true)
            store.save(pushToCloud: false)
            store.flush()
        }

        let beforeRecognition = journalAt + 180
        var utc = Calendar(identifier: .gregorian)
        utc.timeZone = .gmt
        let dayTwo = try #require(utc.date(byAdding: .day, value: 1, to: start))
        var dayOneActions: [[String]] = []
        for (i, disk) in disks.enumerated() {
            let store = try open(disk, content: content)
            let saved = try #require(store.openLibraryCard(.init(cardID: savedIDs[i], access: store.personalLibraryAccess),
                                                           access: store.personalLibraryAccess))
            #expect(saved.reviewedSense?.senseID == "greet-sense" && saved.contextualSelection?.itemID == "greet-item")
            if i < keys.count {
                let archive = SpeakArchive(root: archiveRoot, analyze: { _, _, _, _ in nil })
                let delivered = try await store.replayJournalEvidence(keys[i], in: archive) { context(for: store) }
                guard case let .applied(plan, observations) = delivered else {
                    throw JourneyError.missingBooking
                }
                #expect(plan.decisions.isEmpty)
                let assisted = try #require(observations.first { $0.id.kind == .assistedUse })
                #expect(assisted.id.reference == .concept(conceptID) && assisted.assistance != nil)
            }
            #expect(store.activePackSpeakReceipts.count == (i < keys.count ? 1 : 0))
            let weight = store.feedConceptTargets(now: beforeRecognition)[conceptID]?.gapWeight ?? 0
            #expect(i < 2 ? weight > 0 : weight == 0)
            #expect(store.concept(conceptID)?.proof.isEmpty == true)
            let model = await page(store, at: beforeRecognition)
            let trace = actions(model)
            dayOneActions.append(trace)
            print("LearningLoop \(names[i]) day1 gapWeight=\(weight) scroll=\(trace)")
            let eligibleMedia = model.items.filter(\.kind.isContent)
            #expect(Set(eligibleMedia.map(\.topic)).count >= 3)
            #expect(Set(eligibleMedia.map(\.kind)).count >= 2)
            #expect(store.concept(conceptID)?.proof.isEmpty == true, "preload gives no proof")
            #expect(!model.items.contains { $0.quickCheck?.recall?.gapId == saved.id })
            let shown = try await scroll(model, from: beforeRecognition) { $0.quickCheck?.gapId == saved.id }
            if i != 2 {
                let card = shown.card
                let check = try #require(card.quickCheck)
                print("LearningLoop \(names[i]) first meaning check scroll=\(shown.position) reason=\(card.why ?? "unknown") savedDueUTC=\(saved.nextReviewAt)")
                #expect(shown.position > 1 && model.items.prefix(shown.position - 1).contains { $0.kind.isContent })
                #expect(check.conceptId == conceptID && !check.isRecall)
                let choice = try #require(check.options.firstIndex(of: "Hello"))
                #expect(model.answerQuickCheck(card, optionIndex: choice, now: shown.at) == true)
                #expect(store.concept(conceptID)?.proof.recognitionDays == [store.dayKey(start)])
                #expect(store.concept(conceptID)?.proof.productiveDays.isEmpty == true)
                #expect(store.gaps.first { $0.id == saved.id }?.nextReviewAt == saved.nextReviewAt)
            }
            model.cardDidDisappear(shown.card, now: shown.at + 1)
            store.save(pushToCloud: false)
            store.flush()
        }
        #expect(dayOneActions[0] == dayOneActions[1])
        let initialDifference = zip(dayOneActions[0], dayOneActions[2]).enumerated().first { $0.element.0 != $0.element.1 }
        if let initialDifference {
            print("LearningLoop day1 first different offer vs control (one-based)=\(initialDifference.offset + 1) assisted=\(initialDifference.element.0) control=\(initialDifference.element.1)")
        } else {
            print("LearningLoop day1 same offers: the control also saved a current word eligible for a meaning check")
        }

        var dayTwoActions: [[String]] = []
        var nextDue: Date?
        for (i, disk) in disks.enumerated() {
            let store = try open(disk, content: content)
            let model = await page(store, at: dayTwo)
            let trace = actions(model)
            dayTwoActions.append(trace)
            print("LearningLoop \(names[i]) day2 scroll=\(trace)")
            let positions = model.items.indices.filter { model.items[$0].quickCheck?.recall?.gapId == savedIDs[i] }
            if i >= 2 {
                #expect(positions.isEmpty)
                if i == 2 {
                    #expect(store.concept(conceptID)?.proof.isEmpty == true)
                } else {
                    #expect(store.concept(conceptID)?.proof.recognitionDays == [store.dayKey(start)])
                    let generic = try await scroll(model, from: dayTwo) { $0.quickCheck?.recall?.conceptId == conceptID }
                    #expect(generic.card.quickCheck?.recall?.gapId == "greetings-politeness.2")
                    #expect(generic.card.quickCheck?.recall?.practiceOrigin == nil)
                    print("LearningLoop recognition-only first authored recall scroll=\(generic.position)")
                }
                continue
            }
            let shown = try await scroll(model, from: dayTwo) { $0.quickCheck?.recall?.gapId == savedIDs[i] }
            let card = shown.card
            let prompt = try #require(card.quickCheck?.recall)
            print("LearningLoop \(names[i]) first due recall scroll=\(shown.position) reason=\(card.why ?? "unknown") event=\(prompt.practiceOrigin?.eventId ?? "missing")")
            #expect(shown.position > 1 && card.proving?.requirement == .recall)
            #expect(prompt.gapId == savedIDs[i])
            #expect(prompt.practiceOrigin?.eventId == keys[i].sessionID)
            #expect(prompt.practiceOrigin?.dayKey == store.dayKey(journalAt))
            #expect(store.feedConceptTargets(now: dayTwo)[conceptID]?.servableEvidence.contains(.recall) == true)
            let before = try #require(store.gaps.first { $0.id == prompt.gapId })
            if i == 0 {
                model.cardDidDisappear(card, now: shown.at + 0.5)
                #expect(store.concept(conceptID)?.proof.recallDays.isEmpty == true)
                #expect(store.gaps.first { $0.id == before.id }?.nextReviewAt == before.nextReviewAt)
            } else {
                #expect(model.answerRecallCheck(card, typed: "bonjour", now: shown.at) == .correct)
                #expect(model.answerRecallCheck(card, typed: "bonjour", now: shown.at) == nil)
                let after = try #require(store.gaps.first { $0.id == before.id })
                #expect(after.reviewCount == before.reviewCount + 1)
                #expect(after.nextReviewAt > dayTwo)
                #expect(store.concept(conceptID)?.proof.recallDays == [store.dayKey(dayTwo)])
                #expect(store.concept(conceptID)?.proof.productiveDays == [store.dayKey(dayTwo)])
                model.cardDidDisappear(card, now: shown.at + 0.5)
                nextDue = after.nextReviewAt
                print("LearningLoop loop-b reviewCount=\(after.reviewCount) nextDueUTC=\(after.nextReviewAt)")
            }
            store.save(pushToCloud: false)
            store.flush()
        }
        #expect(dayTwoActions[0] == dayTwoActions[1])
        let matched = try #require(zip(dayTwoActions[0], dayTwoActions[3]).enumerated().first { $0.element.0 != $0.element.1 })
        print("LearningLoop day2 vs recognition-only first divergent scroll=\(matched.offset + 1) assisted=\(matched.element.0) matchedControl=\(matched.element.1)")

        let due = try #require(nextDue)
        let dayThree = try #require(utc.date(byAdding: .day, value: 1, to: dayTwo))
        #expect(dayThree < due)
        var afterOffers: [[(position: Int, action: String)]] = []
        for (i, disk) in disks.enumerated() {
            let store = try open(disk, content: content)
            let model = await page(store, at: dayThree)
            let trace = actions(model)
            afterOffers.append(model.items.enumerated().compactMap { index, item in
                FeedFlow.isLearning(item) ? (index + 1, trace[index]) : nil
            })
            let stillOwed = store.feedConceptTargets(now: dayThree)[conceptID]?.servableEvidence.contains(.recall) == true
            #expect(stillOwed == (i == 0 || i == 3))
            #expect(model.items.contains { $0.quickCheck?.recall?.practiceOrigin != nil } == (i == 0))
            if i == 1 {
                #expect(!store.dueNow(at: due - 1).contains { $0.id == savedIDs[i] })
                #expect(store.dueNow(at: due).contains { $0.id == savedIDs[i] })
                let later = await page(store, at: due)
                #expect(later.items.contains { $0.kind.isContent })
                print("LearningLoop loop-b at scheduled deadline scroll=\(actions(later))")
            }
        }
        let divergent = try #require(zip(afterOffers[0], afterOffers[1]).first { $0.0.action != $0.1.action })
        print("LearningLoop after recall first changed learning offer A(scroll=\(divergent.0.position))=\(divergent.0.action) B(scroll=\(divergent.1.position))=\(divergent.1.action)")
    }
}
