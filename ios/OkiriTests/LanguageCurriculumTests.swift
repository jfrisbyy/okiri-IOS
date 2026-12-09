//
//  LanguageCurriculumTests.swift
//  OkiriTests
//
//  Codex integration: a language other than French teaches from its own pack
//  (`FoundationContent.<code>.<variety>.json`): its own concept map, items, probes
//  and placement bank. French is unchanged, a language without a pack behaves as
//  before, and a pack in the bundle makes no language learnable: admission still
//  decides that. Runs on the shipped Spanish pack and on a small synthetic one.
//

import Foundation
import Testing
@testable import Okiri

@MainActor
struct LanguageCurriculumTests {
    private let now = EngineFixtures.now

    // MARK: Helpers

    /// The shipped Spanish pack, read from the bundle on a device and from
    /// `<cwd>/Resources` in the Linux harness.
    private func spanishPack() throws -> LanguageCurriculum {
        let name = "FoundationContent.es.latin-american-general.json"
        let url = URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Resources/\(name)")
        let file = try FoundationContentLoader.file(for: "es") ?? FoundationContentLoader.load(from: url)
        return try #require(LanguageCurriculum(file: file))
    }

    /// A two-concept pack for the synthetic language: one A1 grammar base concept and
    /// one A2 recognition-only concept that depends on it.
    private func syntheticPack(code: String = "xx") throws -> LanguageCurriculum {
        let json = """
        {"version": 3, "synthetic": false, "target": {"code": "\(code)", "variety": "standard"}, "skills": [
          {"id": "xx-base", "category": "grammar", "level": "A1", "name": "Base", "description": "d1", "prerequisites": [],
           "probes": [{"id": "xx-base-p1", "fr": "p", "en": "a", "options": ["b", "c"]}],
           "items": [{"id": "xx-base.1", "fr": "w1", "en": "e1", "ex": "x w1 y", "exEn": "t", "blank": "w1"},
                     {"id": "xx-base.2", "fr": "w2", "en": "e2", "ex": "x w2 y", "exEn": "t", "blank": "w2"}],
           "teaching": {"rule": "r"}},
          {"id": "xx-heard", "category": "pronunciation", "level": "A2", "name": "Heard", "description": "d2",
           "prerequisites": ["xx-base"], "probes": [],
           "items": [{"id": "xx-heard.1", "fr": "w3", "en": "e3", "testable": false}]}
        ]}
        """
        return try #require(LanguageCurriculum(file: FoundationContentLoader.decode(Data(json.utf8))))
    }

    /// A persisted store whose active language is `code`, teaching from `pack`.
    private func store(_ scratch: ScratchDefaults, active code: String, registry: [TargetLanguageConfig],
                       pack: LanguageCurriculum?) throws -> AppStore {
        scratch.defaults.set(try JSONEncoder().encode(LearnerLanguages(active: code)), forKey: AppStore.learnerLanguagesKey)
        let s = AppStore(persistence: scratch.defaults, languageRegistry: registry, allowsSyntheticLanguages: true)
        s.curriculumProvider = { $0 == pack?.languageCode ? pack : nil }
        return s
    }

    // MARK: The pack

    @Test func aPackCarriesItsOwnConceptMap() throws {
        let pack = try syntheticPack()
        #expect(pack.languageCode == "xx")
        #expect(pack.variety == "standard")
        #expect(pack.placementIdentity == PlacementPackIdentity(languageCode: "xx", variety: "standard", revision: "pack-3"))
        #expect(pack.conceptOrder == ["xx-base", "xx-heard"])
        #expect(pack.baseConceptIds == ["xx-base"])
        #expect(pack.bridgeOrder == ["xx-heard"])
        #expect(pack.level(of: "xx-heard") == .A2)
        #expect(pack.level(of: "negation") == nil)
        // Recognition-only: every practice item is marked not testable.
        #expect(pack.concepts.first { $0.id == "xx-heard" }?.productive == false)
        #expect(pack.concepts.first { $0.id == "xx-base" }?.productive == true)
        let gaps = pack.gaps(now: now)
        #expect(gaps.count == 3)
        #expect(gaps.allSatisfy { $0.language == "xx" && $0.id.hasPrefix("foundation-xx:standard:") })
        #expect(pack.firstRunConceptIds(seededMastered: ["xx-heard", "elsewhere"]) == ["xx-base", "xx-heard", "elsewhere"])
    }

    @Test func aFileWithoutATargetOrASyntheticFileIsNoPack() throws {
        let plain = FoundationContentFile(version: 2, skills: [])
        #expect(LanguageCurriculum(file: plain) == nil)
        let synthetic = try FoundationContentLoader.decode(Data("""
        {"version": 1, "synthetic": true, "target": {"code": "xx", "variety": "standard"},
         "skills": [{"id": "a", "category": "grammar", "level": "A1", "name": "n", "description": "d", "items": []}]}
        """.utf8))
        #expect(LanguageCurriculum(file: synthetic) == nil)
        // French never comes from a pack.
        #expect(LanguageCurriculum.bundled(code: "fr") == nil)
    }

    @Test func refreshingKeepsLearnerStateAndFollowsTheMap() throws {
        let pack = try syntheticPack()
        var stale = try #require(pack.concepts.first)
        stale.name = "Old name"
        stale.cefrLevel = .B2
        stale.alpha = 7
        let stray = Concept(id: "tagger-made", name: "t", category: .vocabulary, cefrLevel: .A1, prerequisites: [], description: "d")
        let refreshed = pack.refreshed([stray, stale])
        #expect(refreshed.map(\.id) == ["tagger-made", "xx-base", "xx-heard"])
        #expect(refreshed[1].name == "Base")
        #expect(refreshed[1].cefrLevel == .A1)
        #expect(refreshed[1].alpha == 7)
    }

    // MARK: The shipped Spanish pack

    @Test func theSpanishPackIsCompleteAndSelfContained() throws {
        let pack = try spanishPack()
        #expect(pack.languageCode == "es")
        #expect(pack.variety == "latin-american-general")
        #expect(TargetLanguageConfig.spanish.allowedVarieties == [pack.variety])
        #expect(pack.concepts.count == 152)
        #expect(pack.concepts.allSatisfy { $0.cefrLevel == .A1 || $0.cefrLevel == .A2 || $0.cefrLevel == .B1 })
        let ids = Set(pack.conceptOrder)
        #expect(ids.count == pack.concepts.count)
        #expect(pack.concepts.allSatisfy { ids.isSuperset(of: $0.prerequisites) })
        #expect(!pack.baseConceptIds.isEmpty)
        #expect(pack.gaps(now: now).count == 1520)
        #expect(pack.gaps(now: now).allSatisfy { $0.language == "es" })
        #expect(pack.concepts.allSatisfy { pack.probes(for: $0.id).count == 3 && pack.teaching(for: $0.id) != nil })
        #expect(Set(pack.gaps(now: now).map(\.id)).count == 1520)
    }

    @Test func spanishB1FollowsA2AndRestsOnAuthoredFoundations() throws {
        let pack = try spanishPack()
        #expect(pack.revision == "2")
        #expect(pack.placementIdentity.revision == "pack-2")
        let b1 = pack.concepts.filter { $0.cefrLevel == .B1 }
        #expect(b1.count == 49)
        // B1 is loaded after A2: no A1 or A2 concept sits behind the first B1 concept.
        let firstB1 = try #require(pack.concepts.firstIndex { $0.cefrLevel == .B1 })
        #expect(firstB1 == 103)
        #expect(pack.concepts[firstB1...].allSatisfy { $0.cefrLevel == .B1 })
        // Every B1 prerequisite is an authored skill of this pack, at B1 or below, and
        // every B1 skill reaches an A1 or A2 foundation or has none in the map.
        let levels = Dictionary(uniqueKeysWithValues: pack.concepts.map { ($0.id, $0.cefrLevel) })
        #expect(b1.allSatisfy { $0.prerequisites.allSatisfy { levels[$0] != nil } })
        #expect(b1.contains { $0.prerequisites.contains { levels[$0] == .A1 || levels[$0] == .A2 } })
        #expect(b1.contains { $0.id == "presente-subjuntivo-forms" && Set($0.prerequisites) == ["irregular-yo-forms", "stem-changing-verbs"] })
        // B1 is neither the first-run spine nor the bridge seeded when reading opens.
        #expect(pack.baseConceptIds.isDisjoint(with: b1.map(\.id)))
        #expect(Set(pack.bridgeOrder).isDisjoint(with: b1.map(\.id)))
        #expect(pack.baseOrder.count + pack.bridgeOrder.count == 103)
        // B1 content is complete: ten items, three probes and a skill card each.
        #expect(b1.allSatisfy { pack.items(for: $0.id).count == 10 && pack.probes(for: $0.id).count == 3 })
        #expect(pack.placementInput.concepts.count == 152)
    }

    // MARK: The store

    @Test func aPackLanguageRunsOnItsOwnMapAndContent() throws {
        let pack = try syntheticPack()
        let s = try store(ScratchDefaults(), active: "xx", registry: TargetLanguageConfig.testRuns, pack: pack)
        #expect(s.activeLanguageCode == "xx")
        #expect(s.activePack?.languageCode == "xx")
        #expect(s.activeLanguageHasCurriculum)
        #expect(!s.activeLanguageHasAuthoredContent)
        // The record's concepts are the pack's map: nothing of the French taxonomy.
        #expect(s.concepts.map(\.id) == ["xx-base", "xx-heard"])
        #expect(s.curriculumBaseConceptIds == ["xx-base"])
        #expect(s.foundationTotal == 1)
        #expect(s.teachableConceptIds(now: now) == ["xx-base", "xx-heard"])
        #expect(s.hasProbeContent(for: "xx-base"))
        #expect(!s.hasProbeContent(for: "negation"))
        #expect(s.curriculumTeaching(for: "xx-base")?.rule == "r")
        #expect(s.curriculumTeaching(for: "negation") == nil)
        // Seeding takes the pack's items, stamped with the language.
        let slice = s.foundationSlice(conceptIds: ["xx-base"], now: now)
        #expect(slice.map(\.frenchWord) == ["w1", "w2"])
        #expect(slice.allSatisfy { $0.language == "xx" && $0.conceptId == "xx-base" })
        // Placement is the pack's bank, under the pack's identity.
        #expect(s.canTakePlacementTest)
        var engine = s.makePlacementTest(seed: 1)
        #expect(engine.next()?.french == "p")
    }

    @Test func frenchAndALanguageWithoutAPackAreUntouched() throws {
        let french = try store(ScratchDefaults(), active: "fr", registry: TargetLanguageConfig.testRuns, pack: try syntheticPack())
        #expect(french.activePack == nil)
        #expect(french.activeLanguageHasAuthoredContent)
        #expect(french.concepts.map(\.id) == ConceptTaxonomy.seed().map(\.id))
        #expect(french.curriculumBaseConceptIds == ConceptTaxonomy.baseConceptIds)

        let bare = try store(ScratchDefaults(), active: "xx", registry: TargetLanguageConfig.testRuns, pack: nil)
        #expect(bare.activePack == nil)
        #expect(!bare.activeLanguageHasCurriculum)
        #expect(bare.concepts.map(\.id) == ConceptTaxonomy.seed().map(\.id))
        #expect(bare.foundationSlice(conceptIds: ["negation"], now: now).isEmpty)
        #expect(!bare.canTakePlacementTest)
    }

    @Test func switchingLanguagesSwapsTheCurriculum() throws {
        let pack = try syntheticPack()
        let s = try store(ScratchDefaults(), active: "fr", registry: TargetLanguageConfig.testRuns, pack: pack)
        let frenchTeachable = s.teachableConceptIds(now: now)
        #expect(s.switchTargetLanguage(to: "xx", now: now))
        #expect(s.concepts.map(\.id) == ["xx-base", "xx-heard"])
        #expect(s.teachableConceptIds(now: now) == ["xx-base", "xx-heard"])
        #expect(s.switchTargetLanguage(to: "fr", now: now))
        #expect(s.concepts.map(\.id) == ConceptTaxonomy.seed().map(\.id))
        #expect(s.teachableConceptIds(now: now) == frenchTeachable)
    }

    @Test func seededCardsFollowThePackAfterAContentChange() throws {
        let pack = try syntheticPack()
        let scratch = ScratchDefaults()
        let s = try store(scratch, active: "xx", registry: TargetLanguageConfig.testRuns, pack: pack)
        s.gaps = s.foundationSlice(conceptIds: ["xx-base"], now: now)
        s.save(); s.flush()
        // The same pack with a corrected translation and the concept re-levelled.
        let corrected = try #require(LanguageCurriculum(file: FoundationContentLoader.decode(Data("""
        {"version": 4, "synthetic": false, "target": {"code": "xx", "variety": "standard"}, "skills": [
          {"id": "xx-base", "category": "grammar", "level": "A2", "name": "Base", "description": "d1", "prerequisites": [],
           "items": [{"id": "xx-base.1", "fr": "w1", "en": "e1 fixed", "ex": "x w1 y", "exEn": "t", "blank": "w1"},
                     {"id": "xx-base.2", "fr": "w2", "en": "e2", "ex": "x w2 y", "exEn": "t", "blank": "w2"}]}
        ]}
        """.utf8))))
        let relaunched = AppStore(persistence: scratch.defaults, languageRegistry: TargetLanguageConfig.testRuns,
                                  allowsSyntheticLanguages: true)
        relaunched.curriculumProvider = { $0 == "xx" ? corrected : nil }
        #expect(relaunched.switchTargetLanguage(to: "fr", now: now))
        #expect(relaunched.switchTargetLanguage(to: "xx", now: now))
        let card = try #require(relaunched.gaps.first { $0.contentItemId == "xx-base.1" })
        #expect(card.englishTranslation == "e1 fixed")
        #expect(card.cefrLevel == .A2)
    }

    // MARK: The gate

    @Test func aBundledPackMakesNoLanguageLearnable() {
        // Only French ships. Spanish is configured behind the gate and has a pack in the bundle.
        #expect(TargetLanguageConfig.shipped.map(\.code) == ["fr"])
        let shipped = AppStore(persistence: nil)
        #expect(!shipped.targetAdmission(code: "es").available)
        #expect(!shipped.switchTargetLanguage(to: "es"))
        // Even in a registry that names it, Spanish stays blocked: its profile holds no ready evidence.
        let named = AppStore(persistence: nil, languageRegistry: [.french, .spanish])
        let admission = named.targetAdmission(code: "es")
        #expect(admission.configured)
        #expect(!admission.available)
        #expect(!named.switchTargetLanguage(to: "es"))
    }
}
