//
//  MicroPackFlow.swift
//  Okiri
//
//  FE-13: micro packs, pure (build plan §2.7 "Packs", FE-13). A pack card shows
//  intro → items → sign-off: the intro lists the pack's words with their meanings,
//  the items are the drill (recognition first, then a recall item), and the
//  sign-off is the card's score. It rides on the micro-lesson card the feed already
//  shows (`FeedMicroLesson`), so no new view is needed; its id says it is a pack
//  (`pack:<kind>:<library item id>`) and its lexical profile carries the pack's
//  lemma ids and bands, which is how the planner values it
//  (`coreNeed(level) · unprovenShare`, FE-12).
//
//  Evidence: every drill question is a library gap (`AppStore.adoptLibraryGaps`)
//  stamped with its lemma, so an answer goes through `recordAnswer` like any
//  lesson answer and books graded word evidence through FE-6's one line in
//  `recordReview` (recognition for a tap, recall for a typed item). Every word of
//  the pack joins Learning (pass 3: "the word joins Learning automatically"): a
//  word no question drills gets its own review card, stamped with its lemma.
//
//  Choosing: the core-words track's order comes from the server and is consumed
//  as given — the device never sorts by rank. A pack whose words are all proven,
//  or already introduced, is skipped, and no more than `vocabNewWordsPerDay` new
//  words are introduced a day.
//
//  No target-language text is authored here: every string is the library item's.
//

import Foundation

/// Where a pack card is in its flow.
nonisolated enum MicroPackPhase: Hashable, Sendable {
    /// The words and their meanings.
    case intro
    /// Drill question `index` (recognition first, then recall).
    case item(Int)
    /// The card's score.
    case signOff
}

nonisolated enum MicroPackFlow {
    /// Every pack card's id starts with this (`pack:<kind>:<library item id>`).
    static let cardIdPrefix = "pack:"

    static func cardId(kind: MicroPackKind, itemId: String) -> String { "\(cardIdPrefix)\(kind.rawValue):\(itemId)" }

    /// The pack kind a card id names; nil for any other card.
    static func kind(ofCardId id: String) -> MicroPackKind? {
        guard id.hasPrefix(cardIdPrefix) else { return nil }
        let parts = id.dropFirst(cardIdPrefix.count).split(separator: ":", maxSplits: 1)
        guard parts.count == 2 else { return nil }
        return MicroPackKind(rawValue: String(parts[0]))
    }

    /// Whether a feed card is a pack card.
    static func isPackCard(_ item: FeedItem) -> Bool { item.kind == .microLesson && kind(ofCardId: item.id) != nil }

    // MARK: Phases

    /// The phase a pack card is in: the intro until the learner moves on, then the
    /// first unanswered drill question in order, then the sign-off.
    static func phase(itemCount: Int, answered: Set<Int>, introDone: Bool) -> MicroPackPhase {
        guard introDone else { return .intro }
        for i in 0..<max(0, itemCount) where !answered.contains(i) { return .item(i) }
        return .signOff
    }

    /// The proof a correct answer on one drill question books (the mastery rule's mapping).
    static func evidence(of question: FeedMicroItem) -> Set<MasteryEvidenceKind> {
        Tuning.masteryEvidence(for: question.kind.answerFormat)
    }

    /// Recognition first, then recall: tap questions keep their order, typed ones follow in theirs.
    static func ordered<T>(_ drill: [(FeedMicroItem, T)]) -> [(FeedMicroItem, T)] {
        drill.filter { !$0.0.isTyped } + drill.filter { $0.0.isTyped }
    }

    // MARK: Targets

    /// How the server keys a word (`normalizeTarget`): NFC, straight apostrophes, single spaces, trimmed, lower-cased.
    static func normalized(_ s: String) -> String {
        var t = s.precomposedStringWithCanonicalMapping
        for quote in ["’", "‘", "`"] { t = t.replacingOccurrences(of: quote, with: "'") }
        let words = t.split(whereSeparator: { $0.isWhitespace })
        return words.joined(separator: " ").lowercased()
    }

    // MARK: Building

    /// The gap id of a pack word no drill question covers (its own review card).
    static func entryGapId(itemId: String, index: Int) -> String { "lib-\(itemId)-w\(index + 1)" }

    /// A library pack as the feed's micro pack. Nil when the item is not a pack, its
    /// size is outside `packMinItems…packMaxItems` (scenario packs up to
    /// `packScenarioMaxItems`), any drill question cannot be shown, or — for a core
    /// pack — the lemma map names a word the item does not teach.
    static func make(item: LibraryItem, lemmaMap: CorePackLemmaMap? = nil, topicIds: [String] = []) -> MicroPack? {
        guard let kind = MicroPackKind(item.type) else { return nil }
        let maxItems = kind == .scenario ? Tuning.packScenarioMaxItems : Tuning.packMaxItems
        guard item.entries.count >= Tuning.packMinItems, item.entries.count <= maxItems else { return nil }
        var lemmaOf: [String: CorePackLemma] = [:]
        for lemma in lemmaMap?.lemmas ?? [] where FeedContract.lexBands.contains(lemma.band) {
            lemmaOf[normalized(lemma.target)] = lemma
        }
        let entryKeys = item.entries.map { normalized($0.form) }
        if let map = lemmaMap {
            // A core pack teaches every lemma it names, or it is not shown.
            guard !map.lemmas.isEmpty, map.lemmas.allSatisfy({ entryKeys.contains(normalized($0.target)) }) else { return nil }
        }
        // The drill: every question must show; each books on the lemma it is about.
        var drill: [(FeedMicroItem, Int?)] = []
        var drilledKeys: [String: String] = [:]   // entry key → the question gap that drills it
        for q in item.questions {
            guard let shown = LessonLibraryCards.microItem(q, item: item) else { return nil }
            let keys = ([q.form].compactMap { $0 } + q.targets).map(normalized)
            let key = keys.first { entryKeys.contains($0) }
            drill.append((shown, key.flatMap { lemmaOf[$0]?.lemmaId }))
            if let key, drilledKeys[key] == nil, LessonLibraryCards.gradedForm(q) != nil {
                drilledKeys[key] = LessonLibraryCards.gapId(itemId: item.id, questionId: q.id)
            }
        }
        guard !drill.isEmpty else { return nil }
        let ordered = ordered(drill)
        let items = item.entries.enumerated().map { i, entry -> PackItem in
            let key = entryKeys[i]
            let lemma = lemmaOf[key]
            return PackItem(lemmaId: lemma?.lemmaId, band: lemma?.band, form: entry.form, meaning: entry.meaning,
                            example: entry.example, exampleMeaning: entry.exampleMeaning,
                            gapSeedId: drilledKeys[key] ?? entryGapId(itemId: item.id, index: i))
        }
        return MicroPack(id: item.id, packId: lemmaMap?.packId, kind: kind, level: item.level,
                         topicIds: topicIds, conceptIds: [item.conceptId].compactMap { $0 }, title: item.title,
                         scenario: item.scenario, items: items, drill: ordered.map(\.0), drillLemmaIds: ordered.map(\.1))
    }

    /// The lemma stamps the pack's library gaps need: one per drill question that grades a
    /// form and is about a lemma (gap id, lemma id, band).
    static func stamps(for pack: MicroPack) -> [(gapId: String, lemmaId: Int, band: Int)] {
        var out: [(gapId: String, lemmaId: Int, band: Int)] = []
        for (question, lemmaId) in zip(pack.drill, pack.drillLemmaIds) {
            guard let lemmaId, let band = pack.items.first(where: { $0.lemmaId == lemmaId })?.band else { continue }
            out.append((question.gapId, lemmaId, band))
        }
        return out
    }

    /// The review cards of the pack words no drill question covers, each stamped with its lemma
    /// (pass 3: "the word joins Learning automatically").
    static func entryGaps(for pack: MicroPack, category: GapCategory?, conceptId: String?, now: Date) -> [GapItem] {
        pack.items.enumerated().compactMap { i, word -> GapItem? in
            guard word.gapSeedId == entryGapId(itemId: pack.id, index: i) else { return nil }
            let difficulty = GapDifficulty.okay
            var gap = GapItem(
                id: word.gapSeedId,
                frenchWord: word.form,
                englishTranslation: word.meaning,
                explanation: "",
                exampleSentence: word.example ?? "",
                exampleTranslation: word.exampleMeaning ?? "",
                pronunciation: nil,
                sourceType: .foundation,
                category: category ?? .vocabulary,
                difficulty: difficulty,
                reviewCount: 0,
                consecutiveCorrect: 0,
                lastReviewedAt: nil,
                nextReviewAt: now,
                masteredAt: nil,
                createdAt: now,
                cefrLevel: pack.level,
                easeFactor: 2.5,
                currentInterval: 0,
                irtDifficulty: FoundationContentLoader.irtDifficulty(level: pack.level, difficulty: difficulty),
                fsrs: FSRS.makeUnseenState(now: now),
                originalContext: nil,
                confusionLinks: [],
                conceptId: conceptId
            )
            gap.isTestable = true
            gap.contentItemId = "lib:\(pack.id):w\(i + 1)"
            gap.lemmaId = word.lemmaId
            gap.frequencyBand = word.band
            return gap
        }
    }

    /// The pack's lexical profile: its lemma ids and bands (one count each), so the planner
    /// can read the core-word value and the context bonus. Nil when no word has a lemma.
    static func lex(_ pack: MicroPack) -> FeedLexProfile? {
        var ids: [Int] = [], bands: [Int] = [], forms: [String: Int] = [:]
        for word in pack.items {
            guard let id = word.lemmaId, let band = word.band, !ids.contains(id) else { continue }
            ids.append(id)
            bands.append(band)
            forms[normalized(word.form)] = id
        }
        guard !ids.isEmpty else { return nil }
        return FeedLexProfile(lemmaIds: ids, counts: Array(repeating: 1, count: ids.count), bands: bands, forms: forms,
                              wps: nil, sps: nil)
    }

    /// The intro line: the words with their meanings, in pack order (the item's own text).
    static func introLine(_ pack: MicroPack) -> String {
        pack.items.map { "\($0.form) — \($0.meaning)" }.joined(separator: " · ")
    }

    /// The pack as a feed card: a micro-lesson card whose rule line lists the words, whose
    /// example is the first word's example, and whose items are the drill.
    static func card(_ pack: MicroPack, language: FeedLanguage) -> FeedItem {
        let example = pack.items.first { $0.example?.isEmpty == false }
        let lesson = FeedMicroLesson(conceptId: pack.conceptIds.first ?? "", conceptName: pack.title.isEmpty ? (pack.scenario ?? "") : pack.title,
                                     rule: introLine(pack), exampleFrench: example?.example,
                                     exampleEnglish: example?.exampleMeaning, commonMistake: pack.scenario,
                                     items: pack.drill)
        var item = FeedItem(id: cardId(kind: pack.kind, itemId: pack.id), kind: .microLesson, topic: .learning, level: pack.level,
                            title: lesson.conceptName,
                            source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                            why: FeedReason.microLesson.line(language: language, kind: .microLesson), microLesson: lesson)
        item.lex = lex(pack)
        return item
    }

    // MARK: Checks on pack words

    /// A typed recall check on a pack word ends with this (`check:<gap id>:recall`), a meaning
    /// pick with `:word`, apart from the casual meaning pick on the same gap (`check:<gap id>`).
    static let recallCheckSuffix = ":recall"
    static let recognitionCheckSuffix = ":word"

    /// Whether a feed card is a graded check on a pack word (recall or recognition).
    static func isPackWordCheck(_ item: FeedItem) -> Bool {
        item.kind == .quickCheck && item.id.hasPrefix("check:lib-")
            && (item.id.hasSuffix(recallCheckSuffix) || item.id.hasSuffix(recognitionCheckSuffix))
    }

    /// Whether a feed card is a typed recall check on a pack word.
    static func isPackRecallCheck(_ item: FeedItem) -> Bool {
        isPackWordCheck(item) && item.id.hasSuffix(recallCheckSuffix) && item.quickCheck?.recall != nil
    }

    /// Graded checks on pack words (build plan §2.7: a pack's words are graded; a word's proof
    /// needs recognition AND recall, on two days): for each pack word met on an earlier day and
    /// not proven, the kind it still misses — recall once it was recognised on an earlier day, or
    /// with no recognition yet a meaning pick first. Written from the word's own gap (the item's
    /// text: no authored target language); nothing a word already booked today. Most recently
    /// met first, at most `limit`.
    static func wordChecks(gaps: [GapItem], model: VocabularyModel, day: Int, calendar: Calendar,
                           language: FeedLanguage, limit: Int) -> [FeedItem] {
        var out: [FeedItem] = []
        var lemmas = Set<Int>()
        let packGaps = gaps.filter { $0.id.hasPrefix("lib-") && $0.lemmaId != nil && $0.frequencyBand != nil }
        let candidates = packGaps.sorted { ($0.createdAt, $0.id) > ($1.createdAt, $1.id) }
        var rng = LessonRandom(seed: UInt64(max(0, day)) &* 7_919 &+ 13)
        for gap in candidates where out.count < max(0, limit) {
            guard let lemmaId = gap.lemmaId, let band = gap.frequencyBand, !lemmas.contains(lemmaId),
                  VocabularyDay.number(of: gap.createdAt, calendar: calendar) < day, !model.isProven(lemmaId) else { continue }
            let record = model.record(for: lemmaId)
            if record?.observations.last?.day == day { continue }   // one graded check a word a day
            let word = gap.frenchWord.trimmingCharacters(in: .whitespacesAndNewlines)
            let meaning = gap.englishTranslation.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !word.isEmpty, !meaning.isEmpty else { continue }
            // Recall waits for a later day than the first recognition; until then a meaning pick.
            let recognisedBefore = record?.recognitionDays.contains { $0 < day } == true
            var item: FeedItem
            if recognisedBefore {
                let prompt = FeedTypedPrompt(gapId: gap.id, conceptId: nil, kind: .translation,
                                             prompt: "Write it in \(language.displayName):", statement: meaning, hint: nil,
                                             answer: word, explanation: gap.exampleSentence.isEmpty ? nil : gap.exampleSentence)
                item = FeedItem(id: "check:\(gap.id)\(recallCheckSuffix)", kind: .quickCheck, topic: .learning, level: gap.cefrLevel,
                                title: meaning,
                                source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                                quickCheck: FeedQuickCheck(gapId: gap.id, french: "", options: [], correctIndex: -1,
                                                           conceptId: nil, recall: prompt),
                                why: FeedReason.metWord.line(language: language, kind: .quickCheck))
            } else {
                guard var check = FeedInserts.quickCheck(for: gap, meaningPool: packGaps, rng: &rng) else { continue }
                check.conceptId = nil
                item = FeedItem(id: "check:\(gap.id)\(recognitionCheckSuffix)", kind: .quickCheck, topic: .learning,
                                level: gap.cefrLevel, title: word,
                                source: FeedSource(creator: FeedInserts.practiceCreator, platform: .okiri, url: nil),
                                quickCheck: check, why: FeedReason.metWord.line(language: language, kind: .quickCheck))
            }
            lemmas.insert(lemmaId)
            item.lex = FeedLexProfile(lemmaIds: [lemmaId], counts: [1], bands: [band], forms: [normalized(word): lemmaId],
                                      wps: nil, sps: nil)
            out.append(item)
        }
        return out
    }

    // MARK: The planner

    /// A pack card as the planner's candidate: its kind, its lemmas (the core-word value),
    /// recognition and recall from its drill, and its concept when it has one. Nil for any other card.
    static func candidate(_ item: FeedItem) -> LearningCardCandidate? {
        if isPackWordCheck(item), let check = item.quickCheck {
            let recall = check.recall != nil
            return LearningCardCandidate(id: item.id, kind: recall ? .recallCheck : .meaningCheck,
                                         lemmaIds: item.lex?.lemmaIds ?? [], evidenceKinds: recall ? [.recall] : [.recognition],
                                         level: item.level)
        }
        guard item.kind == .microLesson, let kind = kind(ofCardId: item.id), let lesson = item.microLesson else { return nil }
        var kinds: Set<MasteryEvidenceKind> = []
        for question in lesson.items { kinds.formUnion(evidence(of: question)) }
        return LearningCardCandidate(id: item.id, kind: kind.cardKind,
                                     conceptId: lesson.conceptId.isEmpty ? nil : lesson.conceptId,
                                     lemmaIds: item.lex?.lemmaIds ?? [], evidenceKinds: kinds,
                                     primaryEvidence: [.recognition], level: item.level, teaches: true)
    }

    // MARK: Choosing

    /// Whether every word of a pack is proven (it is then skipped).
    static func isAllProven(_ lemmaIds: [Int], snapshot: VocabularySnapshot) -> Bool {
        !lemmaIds.isEmpty && lemmaIds.allSatisfy(snapshot.isProven)
    }

    /// The packs to fetch next, in the server's order as given (never re-sorted): skipping
    /// packs already consumed, packs whose words are all proven, and packs that bring no word
    /// the learner has not met yet; at most `limit`.
    static func next(_ refs: [CorePackRef], snapshot: VocabularySnapshot, introduced: Set<Int>, consumed: Set<String>,
                     limit: Int) -> [CorePackRef] {
        var out: [CorePackRef] = []
        for ref in refs where out.count < max(0, limit) {
            guard ref.isWellFormed, !consumed.contains(ref.packId), !isAllProven(ref.lemmaIds, snapshot: snapshot) else { continue }
            guard ref.lemmaIds.contains(where: { !introduced.contains($0) && !snapshot.isProven($0) }) else { continue }
            out.append(ref)
        }
        return out
    }

    /// Lemmas the learner has met in a pack or a review card (a gap stamped with a lemma).
    static func introducedLemmas(_ gaps: [GapItem]) -> Set<Int> { Set(gaps.compactMap(\.lemmaId)) }

    /// New words introduced through packs on `day` (`VocabularyDay` numbers): stamped library
    /// gaps created that day, one per lemma.
    static func newWords(on day: Int, gaps: [GapItem], calendar: Calendar) -> Int {
        Set(gaps.filter { $0.id.hasPrefix("lib-") && VocabularyDay.number(of: $0.createdAt, calendar: calendar) == day }
            .compactMap(\.lemmaId)).count
    }

    /// How many more packs of `packSize` words fit in today's new-word budget (`vocabNewWordsPerDay`).
    static func packsAllowed(newWordsToday: Int, packSize: Int) -> Int {
        let left = max(0, Tuning.vocabNewWordsPerDay - max(0, newWordsToday))
        return packSize <= 0 ? 0 : Int((Double(left) / Double(packSize)).rounded(.up))
    }
}
