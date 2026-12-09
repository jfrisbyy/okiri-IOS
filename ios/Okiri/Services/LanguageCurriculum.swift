//
//  LanguageCurriculum.swift
//  Okiri
//
//  One target language's curriculum: its concept map and the authored Foundation
//  content that proves it. French keeps its bundled path (`ConceptTaxonomy` and
//  `FoundationContent.json`); every other language gets its curriculum from a
//  target-qualified pack file, `FoundationContent.<code>.<variety>.json`, projected
//  from a reviewed target pack (`ios/tools/content-staging/import_foundation_pack.py`).
//  Such a file carries its own concept map (id, level, name, description and
//  prerequisites per skill), so the concept ids are that language's, never French's.
//
//  A pack in the bundle does not make a language learnable: `TargetAdmission`
//  decides that from the language's profile, and only a language in
//  `TargetLanguageConfig.shipped` reaches a picker. This type only answers
//  "what does this language teach, and with what".
//

import Foundation

nonisolated struct LanguageCurriculum {
    /// The language this curriculum teaches.
    let languageCode: String
    /// The variety the content is written in.
    let variety: String
    /// The pack's content version (its placement identity changes with it).
    let revision: String
    /// The authored content.
    let file: FoundationContentFile
    /// The language's concept map, in map order (the order concepts are seeded in).
    let concepts: [Concept]
    /// The A1 basics of this map: the Foundation spine and the reading-gate proxy.
    /// Vocabulary and grammar only, as for French: a text placement cannot judge the rest.
    let baseConceptIds: Set<String>
    private let byId: [String: Concept]

    /// A curriculum from a target-qualified content file; nil for a file with no
    /// target, a synthetic file, or a file that declares no usable concept.
    init?(file: FoundationContentFile) {
        guard let target = file.target, file.synthetic == false else { return nil }
        var concepts = FoundationContentLoader.concepts(from: file)
        guard !concepts.isEmpty else { return nil }
        // A skill whose every practice item is recognition-only is taught for
        // recognition, never asked for in production (content/foundation/README.md).
        let recognitionOnly = Set(file.skills.filter { !$0.items.isEmpty && $0.items.allSatisfy { !$0.isTestable } }.map(\.id))
        for index in concepts.indices where recognitionOnly.contains(concepts[index].id) {
            concepts[index].productive = false
        }
        self.languageCode = target.code
        self.variety = target.variety
        self.revision = String(file.version)
        self.file = file
        self.concepts = concepts
        self.baseConceptIds = Set(concepts.filter {
            $0.cefrLevel == .A1 && ($0.category == .vocabulary || $0.category == .grammar)
        }.map(\.id))
        self.byId = Dictionary(concepts.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
    }

    /// The bundled pack of a language other than French, nil when the bundle has
    /// none (or more than one variety, which the caller must then choose).
    static func bundled(code: String) -> LanguageCurriculum? {
        guard code != LanguageOffer.authoredContentLanguageCode,
              let file = FoundationContentLoader.file(for: code) else { return nil }
        return LanguageCurriculum(file: file)
    }

    // MARK: The map

    var conceptOrder: [String] { concepts.map(\.id) }

    func level(of id: String) -> CEFRLevel? { byId[id]?.cefrLevel }

    /// Base concept ids in map order: the first-run Foundation spine.
    var baseOrder: [String] { conceptOrder.filter { baseConceptIds.contains($0) } }

    /// Every concept up to A2 that is not a base concept, in map order (seeded when reading opens).
    var bridgeOrder: [String] {
        concepts.filter { !baseConceptIds.contains($0.id) && ($0.cefrLevel == .A1 || $0.cefrLevel == .A2) }.map(\.id)
    }

    /// What a first run seeds: the base set plus every placement-seeded concept, in map order.
    func firstRunConceptIds(seededMastered: [String]) -> [String] {
        let wanted = baseConceptIds.union(seededMastered)
        let order = conceptOrder
        return order.filter { wanted.contains($0) } + seededMastered.filter { byId[$0] == nil }
    }

    /// Stored concepts brought in line with this map, exactly as `ConceptTaxonomy.refreshed`
    /// does for French: map-owned fields are refreshed, learner state is kept, concepts the
    /// map does not define are untouched, and map concepts the record lacks are appended.
    func refreshed(_ stored: [Concept]) -> [Concept] {
        var result = stored.map { concept -> Concept in
            guard let entry = byId[concept.id] else { return concept }
            var updated = concept
            updated.name = entry.name
            updated.category = entry.category
            updated.cefrLevel = entry.cefrLevel
            updated.prerequisites = entry.prerequisites
            updated.description = entry.description
            updated.productive = entry.productive
            return updated
        }
        let present = Set(stored.map(\.id))
        result.append(contentsOf: concepts.filter { !present.contains($0.id) })
        return result
    }

    // MARK: The content

    func gaps(now: Date) -> [GapItem] { FoundationContentLoader.gaps(from: file, now: now) }

    func probes(for conceptId: String) -> [FoundationProbeContent] {
        FoundationContentLoader.probes(for: conceptId, in: file)
    }

    func items(for conceptId: String) -> [FoundationItemContent] {
        FoundationContentLoader.items(for: conceptId, in: file)
    }

    func teaching(for conceptId: String) -> FoundationTeachingContent? {
        FoundationContentLoader.teaching(for: conceptId, in: file)
    }

    // MARK: Placement

    /// The identity a placement taken on this pack is recorded under.
    var placementIdentity: PlacementPackIdentity {
        PlacementPackIdentity(languageCode: languageCode, variety: variety, revision: "pack-\(revision)")
    }

    /// The question bank and grading map of a placement test in this language.
    var placementInput: PlacementInput {
        var probes: [String: [FoundationProbeContent]] = [:]
        var items: [String: [FoundationItemContent]] = [:]
        for skill in file.skills {
            probes[skill.id] = skill.probes.filter(\.isUsable)
            items[skill.id] = skill.items
        }
        return PlacementInput(identity: placementIdentity, concepts: concepts, baseConceptIds: baseConceptIds,
                              probes: probes, items: items)
    }
}
