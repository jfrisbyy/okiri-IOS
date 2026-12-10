//
//  ReadingContent.swift
//  Okiri
//
//  Curated reading library + shared reading types. Mirrors the Expo app's
//  built-in collection of stories, dialogues and articles used in Library view.
//

import Foundation
import SwiftUI

nonisolated enum ReadDifficulty: String, CaseIterable, Identifiable {
    case beginner, easy, medium, hard, university
    var id: String { rawValue }
    var label: String {
        switch self {
        case .beginner: return "Beginner"
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        case .university: return "University"
        }
    }
    var color: Color {
        switch self {
        case .beginner: return Theme.success
        case .easy: return Theme.primary
        case .medium: return Theme.warning
        case .hard: return Theme.secondary
        case .university: return Theme.purple
        }
    }
}

nonisolated enum ReadRegion: String, CaseIterable, Identifiable {
    // `tunisia` files "Histoire de Carthage" where Carthage stood, not under
    // France and the Europe filter (read-10-9).
    case france, senegal, morocco, tunisia, quebec, haiti, martinique, ivoryCoast, belgium, switzerland
    /// Codex integration (C8): the Indonesian graded readers.
    case indonesia
    var id: String { rawValue }
    var label: String {
        switch self {
        case .france: return "France"
        case .senegal: return "Senegal"
        case .morocco: return "Morocco"
        case .tunisia: return "Tunisia"
        case .quebec: return "Quebec"
        case .haiti: return "Haiti"
        case .martinique: return "Martinique"
        case .ivoryCoast: return "Ivory Coast"
        case .belgium: return "Belgium"
        case .switzerland: return "Switzerland"
        case .indonesia: return "Indonesia"
        }
    }
    var flag: String {
        switch self {
        case .france: return "🇫🇷"
        case .senegal: return "🇸🇳"
        case .morocco: return "🇲🇦"
        case .tunisia: return "🇹🇳"
        case .quebec: return "🇨🇦"
        case .haiti: return "🇭🇹"
        case .martinique, .ivoryCoast: return "🌍"
        case .belgium: return "🇧🇪"
        case .switzerland: return "🇨🇭"
        case .indonesia: return "🇮🇩"
        }
    }
    var group: ReadRegionGroup {
        switch self {
        case .france, .belgium, .switzerland: return .europe
        case .senegal, .morocco, .tunisia, .ivoryCoast: return .africa
        case .haiti, .martinique: return .caribbean
        case .quebec: return .canada
        case .indonesia: return .asia
        }
    }
}

nonisolated enum ReadRegionGroup: String, CaseIterable, Identifiable {
    case all, europe, africa, caribbean, canada, asia
    var id: String { rawValue }
    var label: String { self == .all ? "All" : rawValue.capitalized }
    var emoji: String {
        switch self {
        case .all: return "🌍"
        case .europe: return "🇪🇺"
        case .africa: return "🌍"
        case .caribbean: return "🏝️"
        case .canada: return "🇨🇦"
        case .asia: return "🌏"
        }
    }

    /// The region a live news item belongs to, read off its outlet's name and web
    /// address: an explicit region word first ("RFI Afrique", "Radio-Canada"), then
    /// the country top-level domain, then a known European masthead. Returns nil
    /// when neither says — a story is filed under a region only when the app can
    /// justify it, never "Europe by default", because a wrong flag on the card and
    /// a region filter that hides the story are both worse than no region at all.
    static func forSource(name: String?, url: String?) -> ReadRegionGroup? {
        let host = hostOf(url)
        // Padded so a short masthead key (" rfi ") can be written as a whole word.
        let haystack = " " + (name ?? "").lowercased().replacingOccurrences(of: "\u{2019}", with: "'") + " " + host + " "
        for (needle, group) in regionWords where haystack.contains(needle) { return group }
        for (suffix, group) in hostSuffixes where host.hasSuffix(suffix) { return group }
        for masthead in europeanMastheads where haystack.contains(masthead) { return .europe }
        return nil
    }

    /// The lowercased host of a URL, without a leading "www." ("" when there is none).
    private static func hostOf(_ url: String?) -> String {
        guard let url, let host = URLComponents(string: url)?.host?.lowercased() else { return "" }
        return host.hasPrefix("www.") ? String(host.dropFirst(4)) : host
    }

    /// Region words that settle it wherever they appear (outlet name or host).
    private static let regionWords: [(String, ReadRegionGroup)] = [
        ("afrique", .africa), ("africa", .africa), ("african", .africa),
        ("sénégal", .africa), ("senegal", .africa), ("dakar", .africa),
        ("maroc", .africa), ("morocco", .africa), ("algér", .africa), ("alger", .africa),
        ("tunisie", .africa), ("abidjan", .africa), ("ivoir", .africa),
        ("cameroun", .africa), ("congo", .africa), ("bamako", .africa), ("burkina", .africa),
        ("québec", .canada), ("quebec", .canada), ("canada", .canada), ("canadien", .canada),
        ("montréal", .canada), ("montreal", .canada), ("le devoir", .canada), ("ledevoir", .canada),
        ("la presse", .canada), ("lapresse", .canada),
        ("haïti", .caribbean), ("haiti", .caribbean), ("antilles", .caribbean),
        ("martinique", .caribbean), ("guadeloupe", .caribbean), ("guyane", .caribbean),
        ("caraïbe", .caribbean), ("caribbean", .caribbean),
    ]

    /// Country top-level domains, checked after the region words so "rfi.fr"
    /// covering Africa is still filed by what its name says.
    private static let hostSuffixes: [(String, ReadRegionGroup)] = [
        (".sn", .africa), (".ci", .africa), (".ml", .africa), (".bf", .africa),
        (".cm", .africa), (".cd", .africa), (".tg", .africa), (".bj", .africa),
        (".mg", .africa), (".ma", .africa), (".dz", .africa), (".tn", .africa),
        (".ca", .canada), (".ht", .caribbean),
        (".fr", .europe), (".be", .europe), (".ch", .europe), (".lu", .europe), (".mc", .europe),
    ]

    /// French-language European mastheads that publish on a generic domain. Short
    /// names are written with their surrounding spaces so a source called "Sports"
    /// is not read as the Swiss broadcaster RTS.
    private static let europeanMastheads: [String] = [
        "le monde", "lemonde", "figaro", "libération", "liberation", "france 24", "france24",
        "franceinfo", "france info", "france culture", " bfm", "les échos", "lesechos",
        "l'équipe", "lequipe", "20 minutes", "20minutes", "ouest-france", "ouestfrance",
        "le parisien", "leparisien", "la croix", "lacroix", "mediapart", "nouvel obs",
        "nouvelobs", "l'obs", "sud ouest", "sudouest", "rtbf", "le soir", "lesoir",
        "le temps", "letemps", " rts ", "rts.ch", "euronews", " rfi ", "rfi.fr",
        "sciences et avenir",
    ]
}

nonisolated enum ReadCategory: String, CaseIterable, Identifiable {
    case dialogue, article, story, culture, history, literature, food, travel, science, news
    var id: String { rawValue }
    var label: String { rawValue.capitalized }
}

nonisolated struct ReadingPiece: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let category: ReadCategory
    let region: ReadRegion
    let difficulty: ReadDifficulty
    let minutes: Int
    let level: CEFRLevel
    let body: String
    /// The language the piece is written in. The curated shelf is French.
    var languageCode: String = "fr"
    /// Codex integration (C8): a graded reader's source credit, printed in the reader's footer.
    var sourceCredit: String? = nil
    /// The source edition, linked under the credit.
    var sourceURL: String? = nil
    var sourceName: String? = nil
    var tint: Color { difficulty.color }
    /// True for a graded reader (an Okiri retelling with a source), false for a curated piece.
    var isGradedReader: Bool { sourceCredit != nil }
}

// MARK: - Codex integration: graded readers on the shelf (C8)

nonisolated extension ReadingPiece {
    /// A bundled graded reader as a library piece. Nil for a language the shelf has no
    /// region for, so an unplanned language never appears under another country's flag.
    init?(_ reader: GradedReader) {
        guard let region = ReadingLibrary.gradedReaderRegions[reader.language] else { return nil }
        let difficulty: ReadDifficulty
        switch reader.level {
        case .A1: difficulty = .beginner
        case .A2: difficulty = .easy
        case .B1: difficulty = .medium
        default: return nil
        }
        self.init(id: reader.id, title: reader.title, subtitle: reader.subtitle, category: .story, region: region,
                  difficulty: difficulty, minutes: reader.minutes, level: reader.level, body: reader.body,
                  languageCode: reader.language, sourceCredit: reader.sourceCredit, sourceURL: reader.source.url,
                  sourceName: reader.sourceHost)
    }
}

nonisolated extension ReadingLibrary {
    /// Where each graded-reader language is shelved.
    static let gradedReaderRegions: [String: ReadRegion] = ["fr": .france, "id": .indonesia]

    /// The bundled graded readers of every language, as library pieces.
    static let gradedPieces: [ReadingPiece] = GradedReaderLibrary.bundled.compactMap { ReadingPiece($0) }

    /// The library of one target language: its curated pieces, then its graded readers.
    /// The language gate of the Read section: nothing of another language is ever returned,
    /// and callers pass the learner's active language, which admission already cleared.
    static func pieces(for languageCode: String, graded: [ReadingPiece] = gradedPieces) -> [ReadingPiece] {
        pieces.filter { $0.languageCode == languageCode } + graded.filter { $0.languageCode == languageCode }
    }
}

// MARK: - Level-aware shelf (E20 / D5)

/// Which curated pieces a learner sees, and in what order, given the reading
/// gate and their level. Pure so the harness tests it; the Library view only
/// renders what this returns.
nonisolated enum ReadingShelf {
    /// How a piece relates to the learner's level, for honest labelling.
    enum Fit: Equatable {
        case atLevel        // within `Tuning.readingLevelWindow` bands
        case stretch        // above the window
        case easy           // below the window
    }

    /// The pieces the learner may open. In the bridge (`.foundation`) state only
    /// short curated pieces at or below `Tuning.readingBridgeMaxLevel` are shown,
    /// easiest first; when reading is unlocked every piece is shown, closest to
    /// the learner's level first (ties: shorter first). A locked gate shows nothing.
    static func pieces(for learnerLevel: CEFRLevel, readiness: ModalityReadiness,
                       from library: [ReadingPiece] = ReadingLibrary.pieces) -> [ReadingPiece] {
        switch readiness {
        case .locked:
            return []
        case .foundation:
            return library
                .filter { rank($0.level) <= rank(Tuning.readingBridgeMaxLevel) }
                .sorted { a, b in
                    if a.level != b.level { return rank(a.level) < rank(b.level) }
                    return a.minutes < b.minutes
                }
        case .unlocked:
            return library.sorted { a, b in
                let da = abs(rank(a.level) - rank(learnerLevel)), db = abs(rank(b.level) - rank(learnerLevel))
                if da != db { return da < db }
                if a.level != b.level { return rank(a.level) < rank(b.level) }
                return a.minutes < b.minutes
            }
        }
    }

    // MARK: Filter options that can actually match

    /// The levels present on a shelf, in canonical order. The library builds its
    /// Level menu from this rather than from `ReadDifficulty.allCases`: in the
    /// bridge state the shelf holds three short pieces, so offering "University"
    /// only leads to "No short pieces match these filters yet".
    static func availableDifficulties(in pieces: [ReadingPiece]) -> [ReadDifficulty] {
        let present = Set(pieces.map(\.difficulty))
        return ReadDifficulty.allCases.filter { present.contains($0) }
    }

    /// The piece types present on a shelf, in canonical order (no curated piece
    /// is a "News" item, so that option is never offered).
    static func availableCategories(in pieces: [ReadingPiece]) -> [ReadCategory] {
        let present = Set(pieces.map(\.category))
        return ReadCategory.allCases.filter { present.contains($0) }
    }

    /// The region groups present on a shelf, `.all` first — the region pills a
    /// library can offer.
    static func availableRegionGroups(in pieces: [ReadingPiece]) -> [ReadRegionGroup] {
        let present = Set(pieces.map(\.region.group))
        return ReadRegionGroup.allCases.filter { $0 == .all || present.contains($0) }
    }

    /// Where a piece sits relative to the learner.
    static func fit(of level: CEFRLevel, for learnerLevel: CEFRLevel) -> Fit {
        let delta = rank(level) - rank(learnerLevel)
        if abs(delta) <= Tuning.readingLevelWindow { return .atLevel }
        return delta > 0 ? .stretch : .easy
    }

    static func rank(_ level: CEFRLevel) -> Int {
        CEFRLevel.allCases.firstIndex(of: level) ?? 0
    }
}

nonisolated enum ReadingLibrary {
    static let pieces: [ReadingPiece] = [
        ReadingPiece(id: "r1", title: "Un café à Montmartre", subtitle: "A morning in Paris", category: .story, region: .france, difficulty: .easy, minutes: 4, level: .A2,
                     body: "Ce matin, je suis allé dans un petit café à Montmartre. Le serveur m'a souri et m'a demandé ce que je voulais. J'ai commandé un café crème et un croissant tout chaud. Du coup, j'ai découvert que j'adore les matins parisiens, quand la ville se réveille doucement et que les rues sentent le pain frais."),
        ReadingPiece(id: "r2", title: "La cuisine du Sénégal", subtitle: "Food & culture", category: .food, region: .senegal, difficulty: .medium, minutes: 6, level: .B1,
                     body: "Le thiéboudienne est le plat national du Sénégal. Il faut que tu goûtes ce plat de riz et de poisson au moins une fois dans ta vie. Les épices sont riches, le goût est inoubliable, et chaque famille a sa propre recette transmise de génération en génération."),
        ReadingPiece(id: "r3", title: "Actualités : la technologie", subtitle: "Tech news in French", category: .science, region: .france, difficulty: .hard, minutes: 5, level: .B2,
                     body: "Les scientifiques ont découvert une nouvelle manière de produire de l'énergie propre. Cette innovation pourrait changer la façon dont nous vivons et travaillons. Connaissez-vous déjà ces avancées ? Beaucoup d'experts pensent qu'elles transformeront notre quotidien d'ici quelques années."),
        ReadingPiece(id: "r4", title: "Le marché de Marrakech", subtitle: "Sights and sounds", category: .travel, region: .morocco, difficulty: .medium, minutes: 5, level: .B1,
                     body: "Au cœur de Marrakech, le souk déborde de couleurs et de parfums. Les marchands appellent les passants, les épices forment des pyramides orange et rouges, et le thé à la menthe coule à flots. Il faut négocier avec le sourire : c'est une tradition autant qu'un jeu."),
        ReadingPiece(id: "r5", title: "Au téléphone", subtitle: "Everyday dialogue", category: .dialogue, region: .france, difficulty: .beginner, minutes: 3, level: .A1,
                     body: "— Allô, bonjour, je voudrais parler à Marie. — C'est de la part de qui ? — De la part de Paul. — Un instant, je vous la passe. — Merci beaucoup. — Je vous en prie, bonne journée !"),
        ReadingPiece(id: "r6", title: "L'hiver à Québec", subtitle: "A Canadian winter", category: .culture, region: .quebec, difficulty: .medium, minutes: 6, level: .B1,
                     body: "À Québec, l'hiver n'est pas une saison qu'on subit : c'est une fête. Les gens patinent sur les rivières gelées, dégustent de la tire d'érable sur la neige, et le Carnaval illumine la ville. Malgré le froid, l'ambiance est toujours chaleureuse."),
        ReadingPiece(id: "r8", title: "Histoire de Carthage", subtitle: "Ancient history", category: .history, region: .tunisia, difficulty: .university, minutes: 8, level: .C1,
                     body: "Fondée au IXe siècle avant notre ère, Carthage devint l'une des plus grandes puissances de la Méditerranée. Sa rivalité avec Rome aboutit aux guerres puniques, dont l'issue détermina le destin du monde antique pour des siècles."),
        ReadingPiece(id: "r9", title: "Une journée à Bruxelles", subtitle: "City guide", category: .travel, region: .belgium, difficulty: .easy, minutes: 4, level: .A2,
                     body: "À Bruxelles, on commence par une gaufre chaude sur la Grand-Place. Ensuite, on visite les musées, on admire l'Atomium, et on termine la journée avec des frites et du chocolat. La ville mélange les langues et les cultures avec élégance."),
        ReadingPiece(id: "r10", title: "La rentrée scolaire", subtitle: "Back to school", category: .article, region: .france, difficulty: .medium, minutes: 5, level: .B1,
                     body: "Chaque mois de septembre, des millions d'élèves français reprennent le chemin de l'école. Les parents achètent les fournitures, les enfants retrouvent leurs amis, et une nouvelle année pleine de promesses commence. La rentrée est un rituel national."),
    ]
}
