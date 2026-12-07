//
//  ConceptTaxonomyTests.swift
//  FluentFrenchIOSTests
//
//  Package D6.2 — the concept map is a directed acyclic graph and shipped ids are
//  permanent. These tests are the guard rail for the taxonomy itself: every
//  prerequisite resolves, nothing depends on a concept above its own CEFR band,
//  the graph never loops, and no concept id that has shipped (all 234 of the A1–C2
//  map, engine-11-7) can be renamed or removed — persisted learner state
//  (`gaps.conceptId`), `baseConceptIds` and the FoundationContent skill ids all
//  point at them by slug. A level may change only by owner decision: the frozen
//  lists below record each concept's CURRENT level, so a re-level is deliberate and
//  shows in review (7 December 2026: 17 concepts, curriculum-map.md §5).
//

import Foundation
import Testing
@testable import FluentFrenchIOS

@MainActor
struct ConceptTaxonomyTests {

    private let taxonomy = ConceptTaxonomy.seed()
    private var byId: [String: Concept] { Dictionary(taxonomy.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a }) }

    /// The 49 concepts that shipped before the A1–C1 extension, with their level.
    /// Hard-coded on purpose: this list is the regression guard, so it must not be
    /// derived from the taxonomy it is checking. Seven of them were re-levelled by
    /// the owner on 7 December 2026 (curriculum-map.md §5, D2) and carry their new
    /// level here: adjective-agreement, partitive-articles, near-future and liaison
    /// (A2 → A1), imparfait, object-pronouns and savoir-vs-connaitre (B1 → A2).
    private static let shippedIds: [(String, CEFRLevel)] = [
        ("definite-articles", .A1), ("indefinite-articles", .A1), ("noun-gender", .A1),
        ("subject-pronouns", .A1), ("present-er-verbs", .A1), ("present-irregular", .A1),
        ("basic-prepositions", .A1), ("plurals", .A1), ("negation", .A1), ("questions", .A1),
        ("possessive-adjectives", .A1), ("c-est-il-y-a", .A1), ("everyday-vocab", .A1),
        ("numbers-time", .A1), ("family-vocab", .A1), ("food-drink-vocab", .A1),
        ("home-vocab", .A1), ("colors-vocab", .A1), ("body-vocab", .A1), ("clothing-vocab", .A1),
        ("weather-vocab", .A1), ("places-town-vocab", .A1), ("directions-vocab", .A1),
        ("jobs-vocab", .A1), ("days-months-seasons", .A1), ("common-adjectives", .A1),
        ("common-verbs", .A1), ("guttural-r", .A1), ("nasal-vowels", .A1),
        ("greetings-politeness", .A1), ("tu-vs-vous", .A1),
        ("adjective-agreement", .A1), ("adjective-placement", .A2), ("partitive-articles", .A1),
        ("near-future", .A1), ("reflexive-verbs", .A2), ("passe-compose-avoir", .A2),
        ("passe-compose-etre", .A2), ("prepositions-place-time", .A2), ("liaison", .A1),
        ("everyday-connectors", .A2),
        ("imparfait", .A2), ("imparfait-vs-pc", .B1), ("object-pronouns", .A2),
        ("subjunctive-intro", .B1), ("savoir-vs-connaitre", .A2), ("spoken-fillers", .B1),
        ("idioms", .B1), ("formal-register", .B1),
    ]

    /// EVERY concept id that has shipped, with its level: the 181 of the A1–C1 map
    /// (engine-11-7) and the 53 the A1–C2 map added on 7 December 2026. Every one is written into each learner's persisted `concepts`
    /// blob and cloud snapshot, and since the A1/A2 content merge 82 of them carry
    /// content skill ids and seeded gaps — yet the guard above froze only the 49 that
    /// predate the extension, so renaming or re-levelling `il-faut-necessity` or
    /// `polite-requests` failed no test. Hard-coded for the same reason as
    /// `shippedIds`. This list may only GROW: a new concept is appended here when it
    /// ships, and no id in it is ever edited or removed. A level here changes only
    /// with an owner decision to re-level that concept (D2, 7 December 2026: the 17
    /// in `relevelledOn7December2026`); the store refreshes stored levels on load.
    private static let frozenIds: [(String, CEFRLevel)] = [
        ("definite-articles", .A1), ("indefinite-articles", .A1), ("noun-gender", .A1),
        ("subject-pronouns", .A1), ("present-er-verbs", .A1), ("present-irregular", .A1),
        ("basic-prepositions", .A1), ("plurals", .A1), ("negation", .A1), ("questions", .A1),
        ("possessive-adjectives", .A1), ("c-est-il-y-a", .A1), ("everyday-vocab", .A1), ("numbers-time", .A1),
        ("family-vocab", .A1), ("food-drink-vocab", .A1), ("home-vocab", .A1), ("colors-vocab", .A1),
        ("body-vocab", .A1), ("clothing-vocab", .A1), ("weather-vocab", .A1), ("places-town-vocab", .A1),
        ("directions-vocab", .A1), ("jobs-vocab", .A1), ("days-months-seasons", .A1),
        ("common-adjectives", .A1), ("common-verbs", .A1), ("guttural-r", .A1), ("nasal-vowels", .A1),
        ("greetings-politeness", .A1), ("silent-final-consonants", .A1), ("accent-marks", .A1),
        ("elision", .A1), ("avoir-expressions", .A1), ("tu-vs-vous", .A1), ("adjective-agreement", .A1),
        ("adjective-placement", .A2), ("partitive-articles", .A1), ("near-future", .A1),
        ("reflexive-verbs", .A2), ("passe-compose-avoir", .A2), ("passe-compose-etre", .A2),
        ("prepositions-place-time", .A2), ("liaison", .A1), ("everyday-connectors", .A2),
        ("present-ir-re-verbs", .A2), ("imperative", .A2), ("modal-verbs", .A1), ("il-faut-necessity", .A2),
        ("futur-simple", .A2), ("venir-de-recent-past", .A2), ("etre-en-train-de", .A2), ("on-pronoun", .A1),
        ("stressed-pronouns", .A1), ("contractions-au-du", .A1), ("de-after-negation", .A2),
        ("quantity-expressions", .A2), ("demonstrative-adjectives", .A2), ("comparatives-superlatives", .A2),
        ("adverb-formation", .A2), ("countries-prepositions", .A1), ("depuis-pendant-il-y-a", .A2),
        ("shopping-money-vocab", .A2), ("travel-transport-vocab", .A2), ("health-vocab", .A2),
        ("daily-routine-vocab", .A2), ("leisure-sports-vocab", .A2), ("describing-people", .A2),
        ("feelings-vocab", .A2), ("e-muet", .A2), ("vowel-contrasts", .A2), ("rhythm-and-stress", .A2),
        ("everyday-transactions", .A1), ("polite-requests", .A2), ("imparfait", .A2), ("imparfait-vs-pc", .B1),
        ("object-pronouns", .A2), ("subjunctive-intro", .B1), ("savoir-vs-connaitre", .A2),
        ("spoken-fillers", .B1), ("idioms", .B1), ("formal-register", .B1), ("en-y-pronouns", .B1),
        ("pronoun-order", .B1), ("imperative-with-pronouns", .B1), ("possessive-pronouns", .B1),
        ("demonstrative-pronouns", .B1), ("reversed-verbs-manquer-plaire", .B1), ("relative-qui-que", .A2),
        ("relative-dont-ou", .B1), ("interrogative-pronouns", .B1), ("plus-que-parfait", .B1),
        ("past-participle-agreement", .B1), ("conditionnel-present", .B1), ("si-clauses-present", .B1),
        ("si-clauses-imperfect", .B1), ("future-after-quand", .B1), ("subjunctive-after-emotion", .B1),
        ("gerund-en-participle", .B1), ("infinitive-complements", .B1), ("pronominal-verbs-uses", .B1),
        ("impersonal-expressions", .B1), ("negation-beyond-pas", .B1), ("irregular-comparatives", .B1),
        ("written-homophones", .B1), ("work-and-study-vocab", .B1), ("technology-internet-vocab", .B1),
        ("false-friends", .B1), ("leaving-verbs", .B1), ("bringing-taking-verbs", .B1), ("liaison-rules", .B1),
        ("intonation", .B1), ("sequencing-a-story", .B1), ("expressing-opinion", .B1),
        ("spoken-vs-written-french", .B1), ("subjunctive-after-conjunctions", .B2), ("subjunctive-past", .B2),
        ("subjunctive-vs-indicative", .B2), ("conditionnel-passe", .B2), ("si-clauses-past", .B2),
        ("reported-speech", .B2), ("reported-questions", .B2), ("passive-voice", .B2),
        ("passive-alternatives", .B2), ("causative-faire", .B2), ("relative-lequel", .B2),
        ("futur-anterieur", .B2), ("participle-agreement-pronominal", .B2), ("infinitive-clauses", .B2),
        ("adjective-position-meaning", .B2), ("indefinite-pronouns", .B2), ("prepositions-nuance", .B2),
        ("stylistic-inversion", .B2), ("news-and-media-vocab", .B2), ("society-politics-vocab", .B2),
        ("business-and-economy-vocab", .B2), ("science-environment-vocab", .B2), ("arts-culture-vocab", .B2),
        ("word-building", .B2), ("spoken-reductions", .B2), ("linking-and-enchainement", .B2),
        ("verb-noun-collocations", .B2), ("argument-connectors", .B2), ("structuring-an-argument", .B2),
        ("hedging-and-nuance", .B2), ("polite-disagreement", .B2), ("cleft-and-dislocation", .B2),
        ("reformulating", .B2), ("fixed-prepositional-phrases", .B2), ("soutenu-courant-familier", .B2),
        ("professional-writing-register", .B2), ("passe-simple", .B2), ("literary-tenses", .C1),
        ("subjunctive-in-relative-clauses", .C1), ("subjunctive-after-superlative", .C1),
        ("sequence-of-tenses", .C1), ("conditional-of-report", .B2), ("ne-expletif", .C1),
        ("soutenu-negation", .C1), ("participle-agreement-edge-cases", .C1),
        ("perception-and-causative-verbs", .C1), ("aspectual-periphrases", .C1), ("impersonal-soutenu", .C1),
        ("academic-lexicon", .C1), ("administrative-french", .C1), ("proverbs-and-references", .C1),
        ("anglicisms-and-neologisms", .C1), ("french-varieties", .C1), ("synonym-precision", .C1),
        ("regional-accents", .C2), ("expressive-intonation", .C1), ("idiomatic-fluency", .C1),
        ("irony-and-understatement", .C1), ("written-cohesion", .C1), ("debate-and-persuasion", .C1),
        ("storytelling-and-anecdote", .C1), ("register-switching", .C1), ("argot-and-familiar-speech", .C1),
        ("verlan-and-youth-language", .C1), ("strong-language-awareness", .C1),
        ("literary-and-journalistic-register", .C1),
        // The 53 added for the A1–C2 map (curriculum-map.md, D1, D2, D3, D9; 7 December 2026).
        ("introducing-yourself", .A1), ("likes-and-dislikes", .A1), ("alphabet-and-spelling-aloud", .A1),
        ("sound-spelling-patterns", .A1), ("question-intonation", .A1), ("simple-online-posts", .A1),
        ("relaying-simple-information", .A1), ("invitations-and-arrangements", .A2),
        ("informal-messages", .A2), ("nature-and-animals-vocab", .A2), ("dropped-ne-in-speech", .A2),
        ("online-transactions", .A2), ("relaying-the-main-point", .A2), ("group-task-language", .A2),
        ("cause-and-consequence", .B1), ("complaints-and-problems", .B1), ("hopes-plans-ambitions", .B1),
        ("reported-speech-present", .B1), ("housing-vocab", .B1), ("everyday-admin-vocab", .B1),
        ("online-comments-and-replies", .B1), ("summarising-a-short-text", .B1),
        ("checking-understanding", .B1), ("informal-go-between", .B1), ("concession-and-opposition", .B2),
        ("hypothesis-beyond-si", .B2), ("present-participle", .B2), ("nominalisation", .B2),
        ("online-collaboration", .B2), ("relaying-detailed-arguments", .B2),
        ("facilitating-a-discussion", .B2), ("absolute-participial-clauses", .C1),
        ("wordplay-and-humour", .C1), ("synthesis-of-sources", .C1), ("online-tone-and-register", .C1),
        ("steering-a-discussion", .C1), ("explaining-cultural-references", .C1),
        ("written-narrative-tenses", .C2), ("literary-concession-and-hypothesis", .C2), ("nominal-style", .C2),
        ("connotation-and-nuance", .C2), ("rare-and-literary-lexicon", .C2), ("prosody-for-precision", .C2),
        ("fine-modification", .C2), ("genre-conventions", .C2), ("self-repair-and-restructuring", .C2),
        ("allusion-and-wordplay", .C2), ("social-meaning-of-variation", .C2),
        ("institutional-and-diplomatic-register", .C2), ("explaining-how-a-text-works", .C2),
        ("building-consensus", .C2), ("cross-cultural-mediation", .C2), ("managing-online-friction", .C2),
    ]

    // MARK: Identity

    @Test func idsAreUniqueAndWellFormed() {
        let ids = taxonomy.map { $0.id }
        #expect(Set(ids).count == ids.count, "duplicate concept id")
        let allowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyz0123456789-")
        for concept in taxonomy {
            #expect(concept.id.unicodeScalars.allSatisfy { allowed.contains($0) },
                    "\(concept.id) is not a lowercase-hyphenated slug")
            #expect(!concept.name.isEmpty && !concept.description.isEmpty, "\(concept.id) needs a name and a description")
        }
    }

    /// Constraint 1: shipped slugs are load-bearing for persisted learner state.
    @Test func everyShippedConceptIsStillPresentAtItsFrozenLevel() throws {
        let map = byId
        #expect(Self.shippedIds.count == 49)
        for (id, level) in Self.shippedIds {
            let concept = try #require(map[id], "\(id) was removed or renamed — persisted gaps point at it")
            #expect(concept.cefrLevel == level, "\(id) was re-levelled from \(level) to \(concept.cefrLevel)")
        }
    }

    /// engine-11-7: no shipped concept — not only the first 49 — may be renamed or
    /// removed, nor re-levelled without an owner decision, and a concept added to the
    /// map must be frozen here.
    @Test func everyFrozenConceptIsStillPresentAtItsLevelAndNewOnesAreFrozen() throws {
        let map = byId
        #expect(Self.frozenIds.count >= 234, "the frozen list only grows; it held 234 ids after the A1–C2 map")
        #expect(Set(Self.frozenIds.map { $0.0 }).count == Self.frozenIds.count, "an id is frozen twice")
        for (id, level) in Self.frozenIds {
            let concept = try #require(map[id], "\(id) was removed or renamed — persisted concepts and gaps point at it")
            #expect(concept.cefrLevel == level, "\(id) was re-levelled from \(level) to \(concept.cefrLevel)")
        }
        let frozen = Set(Self.frozenIds.map { $0.0 })
        for concept in taxonomy where !frozen.contains(concept.id) {
            Issue.record("\(concept.id) is new: append it to frozenIds so its id is guarded from now on")
        }
        // The original 49 are a subset, at the same levels.
        let frozenLevels = Dictionary(Self.frozenIds.map { ($0.0, $0.1) }, uniquingKeysWith: { a, _ in a })
        for (id, level) in Self.shippedIds {
            #expect(frozenLevels[id] == level, "\(id) is missing from frozenIds or frozen at another level")
        }
    }

    @Test func baseConceptIdsAllResolve() {
        let map = byId
        for id in ConceptTaxonomy.baseConceptIds {
            #expect(map[id] != nil, "baseConceptIds references \(id), which is not in the taxonomy")
        }
        #expect(ConceptTaxonomy.ids == Set(taxonomy.map { $0.id }))
    }

    // MARK: The graph

    @Test func everyPrerequisiteResolves() {
        let map = byId
        for concept in taxonomy {
            for prerequisite in concept.prerequisites {
                #expect(map[prerequisite] != nil,
                        "\(concept.id) requires \(prerequisite), which is not a concept")
            }
        }
    }

    /// A prerequisite above its dependent's band is always an authoring bug: it makes
    /// the dependent unreachable inside the learner's own level.
    @Test func noPrerequisiteSitsAboveItsDependentsLevel() {
        let map = byId
        for concept in taxonomy {
            for prerequisite in concept.prerequisites {
                guard let required = map[prerequisite] else { continue }
                #expect(required.cefrLevel.order <= concept.cefrLevel.order,
                        "\(concept.id) (\(concept.cefrLevel)) requires \(prerequisite) (\(required.cefrLevel))")
            }
        }
    }

    /// Depth-first search with an explicit recursion stack: a prerequisite edge back
    /// into the stack is a cycle, and the selector would loop on it forever.
    @Test func theGraphIsAcyclic() {
        let map = byId
        var visited = Set<String>()
        var stack: [String] = []
        var onStack = Set<String>()
        var cycles: [String] = []

        func walk(_ id: String) {
            if onStack.contains(id) {
                let loop = stack.drop(while: { $0 != id }) + [id]
                cycles.append(loop.joined(separator: " → "))
                return
            }
            if visited.contains(id) { return }
            visited.insert(id)
            onStack.insert(id)
            stack.append(id)
            for prerequisite in map[id]?.prerequisites ?? [] where map[prerequisite] != nil {
                walk(prerequisite)
            }
            stack.removeLast()
            onStack.remove(id)
        }

        for concept in taxonomy { walk(concept.id) }
        #expect(cycles.isEmpty, "prerequisite cycle: \(cycles.joined(separator: "; "))")
        #expect(visited.count == taxonomy.count)
    }

    /// The taxonomy is listed in teaching order: every prerequisite comes before the
    /// concepts that need it, and the bands run A1 → C2 down the list.
    @Test func everyPrerequisiteIsListedBeforeItsDependents() {
        let position = Dictionary(taxonomy.enumerated().map { ($1.id, $0) }, uniquingKeysWith: { a, _ in a })
        for concept in taxonomy {
            for prerequisite in concept.prerequisites {
                guard let before = position[prerequisite], let after = position[concept.id] else { continue }
                #expect(before < after, "\(prerequisite) is listed after its dependent \(concept.id)")
            }
        }
        let orders = taxonomy.map { $0.cefrLevel.order }
        #expect(zip(orders, orders.dropFirst()).allSatisfy { $0 <= $1 }, "bands are listed A1 → C2")
    }

    @Test func noConceptRequiresItself() {
        for concept in taxonomy {
            #expect(!concept.prerequisites.contains(concept.id), "\(concept.id) requires itself")
            #expect(Set(concept.prerequisites).count == concept.prerequisites.count,
                    "\(concept.id) lists a prerequisite twice")
        }
    }

    // MARK: Coverage

    @Test func everyCategoryIsRepresented() {
        let byCategory = Dictionary(grouping: taxonomy, by: { $0.category })
        for category in GapCategory.allCases {
            #expect(!(byCategory[category] ?? []).isEmpty, "no concept in \(category.rawValue)")
        }
        // Phrasing is what separates B2 from B1, so it must exist above A2.
        #expect(taxonomy.contains { $0.category == .phrasing && $0.cefrLevel == .B2 })
        #expect(taxonomy.contains { $0.category == .phrasing && $0.cefrLevel == .C1 })
    }

    @Test func everyBandFromA1ToC1IsSubstantialAndC2IsMapped() {
        let byLevel = Dictionary(grouping: taxonomy, by: { $0.cefrLevel })
        for level in [CEFRLevel.A1, .A2, .B1, .B2, .C1] {
            let count = (byLevel[level] ?? []).count
            #expect(count >= 20, "\(level) has only \(count) concepts")
        }
        // D1 (7 December 2026): C2 is in scope and is its own level.
        #expect((byLevel[.C2] ?? []).count >= 10, "C2 is mapped (D1)")
        #expect(taxonomy.contains { $0.category == .phrasing && $0.cefrLevel == .C2 })
    }

    /// The A1–C2 map as the owner approved it (curriculum-map.md, "Implementation
    /// list"): 234 concepts, per band and per category.
    @Test func theMapHasTheApprovedShape() {
        #expect(taxonomy.count == 234)
        let perLevel = Dictionary(grouping: taxonomy, by: { $0.cefrLevel }).mapValues { $0.count }
        let levels: [CEFRLevel: Int] = [.A1: 52, .A2: 40, .B1: 47, .B2: 45, .C1: 33, .C2: 17]
        #expect(perLevel == levels, "per-level counts: \(perLevel)")
        let perCategory = Dictionary(grouping: taxonomy, by: { $0.category }).mapValues { $0.count }
        let categories: [GapCategory: Int] = [.grammar: 102, .phrasing: 49, .vocabulary: 46,
                                              .pronunciation: 19, .register: 18]
        #expect(perCategory == categories, "per-category counts: \(perCategory)")
    }

    /// D2: the 17 concepts the owner re-levelled, at their new band, ids unchanged,
    /// and each split's new lower concept wired in as a prerequisite of the concept
    /// it was split from (curriculum-map.md, recommended prerequisite additions).
    @Test func relevelledOn7December2026() {
        let map = byId
        let moves: [(String, CEFRLevel)] = [
            ("adjective-agreement", .A1), ("partitive-articles", .A1), ("near-future", .A1), ("liaison", .A1),
            ("modal-verbs", .A1), ("on-pronoun", .A1), ("stressed-pronouns", .A1), ("contractions-au-du", .A1),
            ("countries-prepositions", .A1), ("everyday-transactions", .A1),
            ("imparfait", .A2), ("object-pronouns", .A2), ("savoir-vs-connaitre", .A2), ("relative-qui-que", .A2),
            ("passe-simple", .B2), ("conditional-of-report", .B2), ("regional-accents", .C2),
        ]
        for (id, level) in moves {
            #expect(map[id]?.cefrLevel == level, "\(id) should be \(level)")
        }
        #expect(map["intonation"]?.prerequisites.contains("question-intonation") == true)
        #expect(map["spoken-vs-written-french"]?.prerequisites.contains("dropped-ne-in-speech") == true)
        #expect(map["administrative-french"]?.prerequisites.contains("everyday-admin-vocab") == true)
        #expect(map["reported-speech"]?.prerequisites.contains("reported-speech-present") == true)
    }

    /// Above A1 every concept hangs off something: a band-2-and-up concept with no
    /// prerequisites is an orphan the selector would offer to a day-one beginner.
    @Test func everyConceptAboveA1HasAPrerequisite() {
        for concept in taxonomy where concept.cefrLevel != .A1 {
            #expect(!concept.prerequisites.isEmpty, "\(concept.id) (\(concept.cefrLevel)) has no prerequisite")
        }
    }
}

/// The A1–C2 map re-levelled 17 concepts (curriculum-map.md §5, D2). A stored
/// concept is a copy of its taxonomy entry plus the learner's evidence, so the store
/// refreshes the taxonomy-owned fields on every load and every applied cloud
/// snapshot (`ConceptTaxonomy.refreshed`), and re-bands the Foundation cards it
/// seeded for them (`FoundationContentLoader.relevelledSeeded`).
@MainActor
struct ConceptTaxonomyRefreshTests {
    private let now = EngineFixtures.now

    private func taxonomyEntry(_ id: String) throws -> Concept {
        try #require(ConceptTaxonomy.seed().first { $0.id == id })
    }

    /// A copy of `id` as an older build stored it, with learner evidence on it.
    private func stale(_ id: String, level: CEFRLevel) throws -> Concept {
        var c = try taxonomyEntry(id)
        c.name = "Old name"
        c.category = .vocabulary
        c.cefrLevel = level
        c.prerequisites = ["noun-gender"]
        c.description = "Old description."
        c.alpha = 6.5
        c.beta = 1.5
        c.lastTestedAt = now
        c.observationCount = 7
        c.inferredObservations = 1
        c.lastTaughtSession = 12
        c.newlyUnlocked = true
        c.isProvisional = true
        c.provisionalPasses = 2
        c.nextCheckInAt = now.addingTimeInterval(86_400)
        c.checkInIntervalDays = 3
        c.lapsedAt = now.addingTimeInterval(-86_400)
        c.stallAttempts = 1
        c.lastTaughtState = .learning
        return c
    }

    /// Every learner-owned field of `a` equals `b`'s.
    private func sameLearnerState(_ a: Concept, _ b: Concept) -> Bool {
        a.alpha == b.alpha && a.beta == b.beta && a.lastTestedAt == b.lastTestedAt
            && a.observationCount == b.observationCount && a.inferredObservations == b.inferredObservations
            && a.lastTaughtSession == b.lastTaughtSession && a.newlyUnlocked == b.newlyUnlocked
            && a.isProvisional == b.isProvisional && a.provisionalPasses == b.provisionalPasses
            && a.nextCheckInAt == b.nextCheckInAt && a.checkInIntervalDays == b.checkInIntervalDays
            && a.lapsedAt == b.lapsedAt && a.stallAttempts == b.stallAttempts
            && a.lastTaughtState == b.lastTaughtState
    }

    private func hasTaxonomyFields(_ c: Concept, of entry: Concept) -> Bool {
        c.name == entry.name && c.category == entry.category && c.cefrLevel == entry.cefrLevel
            && c.prerequisites == entry.prerequisites && c.description == entry.description
    }

    @Test func refreshTakesTaxonomyFieldsAndKeepsLearnerState() throws {
        let old = try stale("near-future", level: .A2)
        var tagged = Concept(id: "my-own-concept", name: "Mine", category: .phrasing, cefrLevel: .B1,
                             prerequisites: ["questions"], description: "Proposed on device.")
        tagged.alpha = 3
        tagged.observationCount = 2
        // An older install: no `introducing-yourself`, and a tagger concept that
        // claimed an id the taxonomy adopted later.
        var claimed = try stale("likes-and-dislikes", level: .B2)
        claimed.name = "Liking things"
        let dropped: Set<String> = ["near-future", "introducing-yourself", "likes-and-dislikes"]
        let stored = ConceptTaxonomy.seed().filter { !dropped.contains($0.id) } + [old, tagged, claimed]

        let refreshed = ConceptTaxonomy.refreshed(stored)
        #expect(refreshed.count == ConceptTaxonomy.seed().count + 1)
        #expect(Set(refreshed.map { $0.id }).count == refreshed.count)

        let nearFuture = try #require(refreshed.first { $0.id == "near-future" })
        #expect(nearFuture.cefrLevel == .A1)
        #expect(hasTaxonomyFields(nearFuture, of: try taxonomyEntry("near-future")))
        #expect(sameLearnerState(nearFuture, old), "learner evidence survives the refresh")

        let likes = try #require(refreshed.first { $0.id == "likes-and-dislikes" })
        #expect(hasTaxonomyFields(likes, of: try taxonomyEntry("likes-and-dislikes")),
                "the taxonomy wins for an id it defines")
        #expect(sameLearnerState(likes, claimed))

        #expect(refreshed.first { $0.id == "my-own-concept" } == tagged,
                "a concept the taxonomy does not define is untouched")
        let introducing = try taxonomyEntry("introducing-yourself")
        #expect(refreshed.first { $0.id == "introducing-yourself" } == introducing)
        // Stored order is kept; missing taxonomy concepts are appended after it.
        #expect(Array(refreshed.prefix(stored.count).map { $0.id }) == stored.map { $0.id })
        #expect(ConceptTaxonomy.refreshed(refreshed) == refreshed, "idempotent")
    }

    @Test func seededFoundationCardsFollowTheirConceptsNewBand() {
        var seeded = EngineFixtures.gap("seeded", concept: "near-future", level: .A2, difficulty: .hard)
        seeded.irtDifficulty = FoundationContentLoader.irtDifficulty(level: .A2, difficulty: .hard)
        seeded.reviewCount = 4
        let captured = EngineFixtures.gap("captured", concept: "near-future", level: .B1, sourceType: .reading)
        let current = EngineFixtures.gap("current", concept: "negation", level: .A1)
        let untagged = EngineFixtures.gap("untagged", concept: nil, level: .B2)

        let out = FoundationContentLoader.relevelledSeeded([seeded, captured, current, untagged])
        #expect(out[0].cefrLevel == .A1)
        #expect(out[0].irtDifficulty == FoundationContentLoader.irtDifficulty(level: .A1, difficulty: .hard))
        #expect(out[0].reviewCount == 4 && out[0].id == "seeded", "only the band moves")
        #expect(out[1] == captured, "a capture keeps the level of the text it came from")
        #expect(out[2] == current && out[3] == untagged)
    }

    /// Persisted-state round trip: a device that saved the old levels reloads with
    /// the new ones and every bit of learner state intact.
    @Test func aStoredRecordWithOldLevelsReloadsWithTheNewOnes() throws {
        let scratch = ScratchDefaults()
        let first = AppStore(persistence: scratch.defaults)
        let old = try stale("imparfait", level: .B1)
        let idx = try #require(first.concepts.firstIndex { $0.id == "imparfait" })
        first.concepts[idx] = old
        first.concepts.removeAll { $0.id == "building-consensus" }
        var card = EngineFixtures.gap("imparfait-card", concept: "imparfait", level: .B1)
        card.irtDifficulty = FoundationContentLoader.irtDifficulty(level: .B1, difficulty: .okay)
        first.gaps = [card]
        first.save()
        first.flush()

        // The blob on disk really is the old record.
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let blob = try #require(scratch.defaults.data(forKey: "ff.concepts.v1"))
        let onDisk = try decoder.decode([Concept].self, from: blob)
        #expect(onDisk.first { $0.id == "imparfait" }?.cefrLevel == .B1)
        #expect(!onDisk.contains { $0.id == "building-consensus" })

        let reloaded = AppStore(persistence: scratch.defaults)
        #expect(reloaded.loadError == nil)
        let imparfait = try #require(reloaded.concept("imparfait"))
        #expect(imparfait.cefrLevel == .A2)
        #expect(hasTaxonomyFields(imparfait, of: try taxonomyEntry("imparfait")))
        #expect(sameLearnerState(imparfait, old))
        #expect(reloaded.concept("building-consensus")?.cefrLevel == .C2)
        #expect(reloaded.concepts.count == ConceptTaxonomy.seed().count)
        let reloadedCard = try #require(reloaded.gaps.first { $0.id == "imparfait-card" })
        #expect(reloadedCard.cefrLevel == .A2)
        #expect(reloadedCard.irtDifficulty == FoundationContentLoader.irtDifficulty(level: .A2, difficulty: .okay))
    }

    /// A cloud row written before the change must not put the old levels back.
    @Test func applyingAnOlderCloudSnapshotDoesNotRevertLevels() throws {
        let writer = AppStore(persistence: nil)
        let old = try stale("regional-accents", level: .C1)
        let idx = try #require(writer.concepts.firstIndex { $0.id == "regional-accents" })
        writer.concepts[idx] = old
        writer.concepts.removeAll { $0.id == "question-intonation" }
        let snapshot = writer.makeSnapshot()
        #expect(snapshot.concepts.first { $0.id == "regional-accents" }?.cefrLevel == .C1)

        let scratch = ScratchDefaults()
        let device = AppStore(persistence: scratch.defaults)
        device.apply(snapshot: snapshot)
        let accents = try #require(device.concept("regional-accents"))
        #expect(accents.cefrLevel == .C2)
        #expect(sameLearnerState(accents, old), "the row's evidence is applied")
        #expect(device.concept("question-intonation")?.cefrLevel == .A1)

        // What the device then persists, and would push, carries the new level.
        let reloaded = AppStore(persistence: scratch.defaults)
        #expect(reloaded.concept("regional-accents")?.cefrLevel == .C2)
        #expect(reloaded.makeSnapshot().concepts.first { $0.id == "regional-accents" }?.cefrLevel == .C2)
    }
}

/// D1: C2 is a reachable level with concepts of its own. Everything that bands or
/// enumerates levels has to carry it, and the 53 concepts with no content yet must
/// not break the level rule, the placement or the selector.
@MainActor
struct C2LevelSupportTests {
    @Test func everyLevelHasItsOwnPlacementBand() {
        let bands = CEFRLevel.allCases.map { AssessmentService.bandForLevel($0) }
        #expect(bands == [1, 2, 3, 4, 5, 6], "one band per level: C1 and C2 no longer share B2's")
        for level in CEFRLevel.allCases {
            #expect(AssessmentService.level(forBand: AssessmentService.bandForLevel(level)) == level)
        }
        #expect(AssessmentService.level(forBand: 0) == .A1)
        // The staircase still tops out at B2: a text placement never reports C1 or C2.
        #expect(AssessmentService.level(forBand: Tuning.placementMaxBand) == .B2)
    }

    /// A C1/C2 concept's probes are never placement items: no answer to them could
    /// clear a band or seed mastery, so they would only spend the test.
    @Test func conceptsAbovePlacementsTopBandGiveItNoItems() throws {
        let probes = [FoundationProbeContent(fr: "x", en: "a", options: ["b", "c"])]
        let byId = Dictionary(ConceptTaxonomy.seed().map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        let b2 = try #require(byId["conditional-of-report"])
        let c1 = try #require(byId["sequence-of-tenses"])
        let c2 = try #require(byId["written-narrative-tenses"])
        #expect(b2.cefrLevel == .B2 && c1.cefrLevel == .C1 && c2.cefrLevel == .C2)
        #expect(AssessmentService.questions(fromProbes: probes, for: b2).first?.band == 4)
        #expect(AssessmentService.questions(fromProbes: probes, for: c1).isEmpty)
        #expect(AssessmentService.questions(fromProbes: probes, for: c2).isEmpty)
        // An all-correct run with every concept probed is never seeded above B2.
        let bank = AssessmentService.contentBank(concepts: ConceptTaxonomy.seed(), probes: { _ in probes })
        #expect(bank.allSatisfy { $0.band <= Tuning.placementMaxBand })
    }

    /// The displayed level climbs into C2 once every C1 concept is proven mastered, and
    /// stays at C2 (the top) when C2's are mastered too (either path supplies the proof).
    @Test func c2IsReachableByMasteringTheBandsBelow() {
        var authored: [CEFRLevel: Set<String>] = [:]
        for level in CEFRLevel.allCases { authored[level] = ["\(level.rawValue)-concept"] }
        let throughC1 = Set(CEFRLevel.allCases.filter { $0 != .C2 }.map { "\($0.rawValue)-concept" })
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: throughC1) == .C2)
        let everything = throughC1.union(["C2-concept"])
        #expect(LevelProgress.certifiedLevel(floor: .A1, authoredByBand: authored, mastered: everything) == .C2)
        #expect(LevelProgress.progress(in: .C2, authoredByBand: authored, mastered: everything).isPassed)
        #expect(LevelProgress.next(after: .C2) == nil)
        #expect(LevelProgress.levelUp(from: .C1, to: .C2, at: EngineFixtures.now)?.to == .C2)
    }

    /// The level rule counts AUTHORED concepts only, so the unauthored new concepts
    /// neither block a band nor inflate it: the band totals are exactly the authored
    /// concepts per taxonomy band (content shaped like the shipped file's skills).
    @Test func unauthoredConceptsDoNotCountTowardsABand() {
        let store = EngineFixtures.store()
        store.foundationContent = EngineFixtures.syntheticContent(for: Array(EngineFixtures.authoredConceptIds))
        let teachable = store.teachableConceptIds()
        #expect(teachable == EngineFixtures.authoredConceptIds)
        let byBand = store.authoredConceptsByBand
        // Pronunciation is authored but does not count toward a level yet (D8).
        let countable = teachable.filter { id in
            store.concept(id).map { Tuning.countsTowardLevel($0.category) } ?? false
        }
        #expect(countable.count < teachable.count, "some authored pronunciation is left out")
        #expect(byBand.values.reduce(0) { $0 + $1.count } == countable.count)
        #expect(Set(byBand.values.flatMap { $0 }) == countable)
        let unauthored = ConceptTaxonomy.ids.subtracting(teachable)
        for (_, ids) in byBand { #expect(ids.isDisjoint(with: unauthored)) }
        // The moved concepts' content now counts toward A1 / A2.
        #expect(byBand[.A1]?.contains("near-future") == true)
        #expect(byBand[.A2]?.contains("imparfait") == true)
        #expect(byBand[.C2] == nil, "nothing is authored at C2 yet")
        // Nothing unauthored is offered as a lesson target.
        let eligible = ConceptSelector(store: store).eligibleConcepts(now: EngineFixtures.now)
        #expect(eligible.allSatisfy { teachable.contains($0.id) })
    }
}
