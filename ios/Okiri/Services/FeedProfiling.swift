//
//  FeedProfiling.swift
//  Okiri
//
//  FE-17 and FE-23 inside the feed. `FeedModel` calls these at its natural moments
//  (a card appearing, a card leaving, a compose, a pool request); everything they decide
//  is pure (`ProfilingAsks`, `ProfilePriors`).
//   • The profile's priors: the taste layer P(t) (`TasteReadContext.profileTopics`), the
//     request's `profileTopics`, the planner's `goalTopics` (goalMatch), and the level a
//     not-yet-placed learner said they have (the request's level is never lowered by it).
//   • The asks: after a card ends, `ProfilingAsks.nextAsk` may pick one; it becomes its own
//     small card placed after the card on screen (`FeedModel.placeProfilingCard`), so it
//     is never over a playing video and never before playback. The card's answer is
//     written through the owners' APIs (the profile, follows, news preferences, the hidden
//     kinds); scrolling past it is a skip (it may come back once, two days later).
//   • Telemetry: `profile_ask_shown`, `_answered` (an enumerated token) and `_skipped`.
//

import Foundation

/// This sitting's asks (never persisted; the history lives in the profile).
nonisolated struct FeedProfilingState: Sendable {
    var session = ProfilingSession()
    /// Ask cards placed this sitting, by card id.
    var asks: [String: ProfilingAsk] = [:]
    /// Ask cards answered, by card id.
    var answers: [String: ProfilingAnswer] = [:]
    /// Ask cards already counted as shown.
    var shown: Set<String> = []
    /// Ask cards already counted as skipped (left unanswered).
    var skipped: Set<String> = []
    /// The clock of the last moment (the simulation's clock; the wall clock in the app).
    var lastMoment: Date? = nil
    var placed = 0
}

nonisolated enum ProfilingCards {
    /// Every ask card's id starts with this ("ask:<askId>:<n>").
    static let idPrefix = "ask:"

    static func isAskCard(_ item: FeedItem) -> Bool { item.kind == .progress && item.id.hasPrefix(idPrefix) }

    /// The card for `ask`: a non-media card (`.progress` kind without a progress moment).
    static func card(for ask: ProfilingAsk, serial: Int, language: FeedLanguage) -> FeedItem {
        FeedItem(id: "\(idPrefix)\(ask.id.rawValue):\(serial)", kind: .progress, topic: .learning, level: nil,
                 title: ProfilingCopy.title(ask, languageName: language.displayName),
                 source: FeedSource(creator: "Okiri", platform: .okiri, url: nil),
                 why: ProfilingCopy.skipHint)
    }
}

extension FeedModel {
    // MARK: Profile priors (FE-17)

    /// The clock the profile reads: the last moment's (simulated in FE-1), else now.
    var profilingNow: Date { profiling.lastMoment ?? Date() }

    /// The current profile's priors for this feed's language (none in another language's feed).
    func profilePriorSet(now: Date) -> ProfilePriorSet {
        ProfilePriors.make(profilingStore.learnerProfiles.profile(language: language.code), tree: tasteTree, now: now)
    }

    /// The planner's goal match per topic id (goals and Kiri facts).
    func profileGoalTopics(now: Date) -> [String: Double] { profilePriorSet(now: now).goalTopics }

    /// Taste's profile layer, refreshed.
    func applyProfilePriors(now: Date) {
        tasteContext.profileTopics = profilePriorSet(now: now).topics
    }

    /// A pool request carries the profile's nodes, and a not-yet-placed learner's stated band
    /// raises the request's level (never lowers it).
    func applyProfile(to inputs: inout PoolFeedInputs, now: Date) {
        let priors = profilePriorSet(now: now)
        tasteContext.profileTopics = priors.topics
        inputs.profileTopics = priors.topics
        if !profilingStore.hasCompletedAssessment,
           let report = profilingStore.learnerProfiles.profile(language: language.code).levelSelfReport,
           report.level.order > inputs.level.order {
            inputs.level = report.level
        }
    }

    // MARK: Asks (FE-23)

    /// The ask a placed card shows (nil for any other card).
    func profilingAsk(for item: FeedItem) -> ProfilingAsk? { profiling.asks[item.id] }

    /// The answer the learner gave on an ask card this sitting.
    func profilingAnswer(for item: FeedItem) -> ProfilingAnswer? { profiling.answers[item.id] }

    /// What the scheduler reads about the learner and this feed.
    func profilingFeedState(now: Date) -> ProfilingFeedState {
        let content = items.filter { $0.kind.isContent }
        let news = content.filter { $0.kind == .news }.count
        return profilingStore.profilingFeedState(language: language.code, now: now, taste: profilingStore.feedTaste,
                                                 newsShare: content.isEmpty ? 0 : Double(news) / Double(content.count))
    }

    /// `profileCompleteness` of this language now (0…1).
    func profileCompleteness(now: Date = Date()) -> Double {
        profilingStore.profileCompleteness(language: language.code, now: now, taste: profilingStore.feedTaste)
    }

    /// A card came on screen: day 1 starts at the first card; an ask card counts as shown.
    func profilingCardAppeared(_ item: FeedItem, now: Date) {
        touchProfilingClock(now)
        profilingStore.learnerProfiles.update(language: language.code) { $0.profiling.noteOpened(at: now) }
        guard let ask = profiling.asks[item.id], profiling.shown.insert(item.id).inserted else { return }
        let day = profilingStore.learnerProfiles.profile(language: language.code).profiling.dayIndex(at: now, calendar: profilingStore.calendar)
        profilingStore.learnerProfiles.update(language: language.code) { $0.profiling.noteShown(ask.id, day: day, at: now) }
        profilingStore.telemetry.record(TelemetryEvents.profileAsk(.profileAskShown, askId: ask.id.rawValue, trigger: ask.trigger,
                                                          dayIndex: day), language: language.code, now: now)
        profilingStore.save()
    }

    /// A content card left the screen: book the moment, maybe place an ask.
    func profilingContentLeft(_ item: FeedItem, signal: FeedSignal?, watchedSeconds: Double?, dwell: Double, now: Date) {
        touchProfilingClock(now)
        let moment = ProfilingMoment.contentLeft(contentMoment(item, signal: signal, watchedSeconds: watchedSeconds, dwell: dwell))
        profiling.session.note(moment)
        considerAsk(at: moment, after: item, now: now)
    }

    /// Any other card left the screen: an unanswered ask card is a skip; a learning card is a moment.
    func profilingCardLeft(_ item: FeedItem, answered: Bool, now: Date) {
        touchProfilingClock(now)
        if let ask = profiling.asks[item.id] {
            // Left unanswered: a skip, counted once (the card may still be scrolled back to and answered).
            guard profiling.answers[item.id] == nil, profiling.shown.contains(item.id),
                  profiling.skipped.insert(item.id).inserted else { return }
            profilingStore.learnerProfiles.update(language: language.code) { $0.profiling.noteSkipped(ask.id, at: now) }
            let day = profilingStore.learnerProfiles.profile(language: language.code).profiling.dayIndex(at: now, calendar: profilingStore.calendar)
            profilingStore.telemetry.record(TelemetryEvents.profileAsk(.profileAskSkipped, askId: ask.id.rawValue, trigger: ask.trigger,
                                                              dayIndex: day), language: language.code, now: now)
            profilingStore.save()
            return
        }
        guard FeedFlow.isLearning(item) else { return }
        let moment = ProfilingMoment.learningLeft(isPack: MicroPackFlow.isPackCard(item), answered: answered)
        profiling.session.note(moment)
        considerAsk(at: moment, after: item, now: now)
    }

    /// The learner answered an ask card. `goals` carries the goals ask's choice.
    @discardableResult
    func answerProfilingAsk(_ item: FeedItem, answer: ProfilingAnswer, goals: Set<LearnerGoal> = [],
                            now: Date = Date()) -> Bool {
        guard let ask = profiling.asks[item.id], profiling.answers[item.id] == nil, ask.answers.contains(answer) else { return false }
        profiling.answers[item.id] = answer
        let code = language.code
        switch (ask.id, answer) {
        case (.moreLikeThis, .yes):
            profilingStore.learnerProfiles.declareInterest(ask.topicIds, language: code, now: now)
        case (.moreLikeThis, .follow), (.followTopic, .follow):
            if let handle = ask.handle { follow(handle, surface: .ask, now: now) }
        case (.newsWanted, .intl), (.newsWanted, .country), (.newsWanted, .interests):
            let bucket: NewsMixBucket = answer == .intl ? .intl : (answer == .country ? .country : .interests)
            profilingStore.newsPreferences.update(language: code) { $0.setEmphasis(.more, for: bucket) }
        case (.newsWanted, .off):
            setHidden(.news, true)
        case (.goals, .goals):
            if goals.isEmpty {
                profilingStore.learnerProfiles.update(language: code) { $0.skipGoals(now: now) }
            } else {
                profilingStore.learnerProfiles.setGoals(goals, language: code, now: now)
            }
        case (.goals, .skip):
            profilingStore.learnerProfiles.update(language: code) { $0.skipGoals(now: now) }
        case (.levelBand, .noneYet): profilingStore.learnerProfiles.setLevelSelfReport(.noneYet, language: code, now: now)
        case (.levelBand, .some): profilingStore.learnerProfiles.setLevelSelfReport(.some, language: code, now: now)
        case (.levelBand, .aLot): profilingStore.learnerProfiles.setLevelSelfReport(.aLot, language: code, now: now)
        default:
            break   // "Not really", "A mix", "Choose a country" (the card opens the news settings): answered, nothing else
        }
        profilingStore.learnerProfiles.update(language: code) { $0.profiling.noteAnswered(ask.id, answer: answer, at: now) }
        let day = profilingStore.learnerProfiles.profile(language: code).profiling.dayIndex(at: now, calendar: profilingStore.calendar)
        profilingStore.telemetry.record(TelemetryEvents.profileAsk(.profileAskAnswered, askId: ask.id.rawValue, trigger: ask.trigger,
                                                          dayIndex: day, answer: answer.rawValue), language: code, now: now)
        profilingStore.save()
        applyProfilePriors(now: now)
        return true
    }

    // MARK: Private

    private func touchProfilingClock(_ now: Date) {
        if let last = profiling.lastMoment,
           now.timeIntervalSince(last) > Tuning.feedSessionIdleResetMinutes * 60 {
            profiling.session = ProfilingSession()   // a new sitting
        }
        profiling.lastMoment = now
    }

    private func considerAsk(at moment: ProfilingMoment, after left: FeedItem, now: Date) {
        let profile = profilingStore.learnerProfiles.profile(language: language.code)
        guard let ask = ProfilingAsks.nextAsk(state: profile.profiling, profile: profile, session: profiling.session,
                                              feed: profilingFeedState(now: now), moment: moment, now: now) else { return }
        profiling.placed += 1
        let card = ProfilingCards.card(for: ask, serial: profiling.placed, language: language)
        guard placeProfilingCard(card, after: left) else { return }
        profiling.asks[card.id] = ask
        profiling.session.noteShown()
    }

    private func contentMoment(_ item: FeedItem, signal: FeedSignal?, watchedSeconds: Double?, dwell: Double) -> ProfilingContentMoment {
        let tree = tasteTree
        let topics = item.topics.sorted { $0.w != $1.w ? $0.w > $1.w : $0.id < $1.id }
        let level2 = topics.lazy.compactMap { t -> Int? in
            guard tree.contains(t.id), tree.isTaste(t.id) else { return nil }
            let depth = tree.depth(of: t.id) ?? 1
            if depth == 2 { return t.id }
            if depth == 3 { return tree.parent(of: t.id) }
            return nil
        }.first
        let creator = followHandles(for: item).first { $0.kind != .topic }
        let fraction = item.kind.isVideo ? watchedSeconds.map { item.watchedFraction(seconds: $0) } : nil
        let window = item.playWindow?.duration ?? 0
        let looped = item.kind.isVideo && window > 0 && (watchedSeconds ?? 0) > window * 1.05
        let domain = topics.first.flatMap { tree.level1(of: $0.id) }
        let zone = flowZone(for: item)
        let snapshot = domain.map { _ in tasteSnapshot(now: profilingNow) }
        return ProfilingContentMoment(
            isVideo: item.kind.isVideo,
            isNews: item.kind == .news,
            watchedFraction: fraction,
            looped: looped,
            dwellSeconds: dwell,
            creatorHandle: creator,
            creatorFollowed: creator.map { followList.isFollowing($0) } ?? false,
            domainLowEvidence: domain.flatMap { d in snapshot?.hasLowEvidence(domain: d) } ?? false,
            level2Node: level2,
            level2Label: level2.flatMap { tree.label(of: $0) },
            level2Followed: level2.map { node in followList.followedTopics.contains(node) } ?? false,
            topicIds: topics.map(\.id).filter { tree.contains($0) },
            comfortable: zone == .comfort,
            tooHard: zone == .hard && signal == .skippedFast)
    }
}
