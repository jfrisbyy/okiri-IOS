//
//  ArticleLayout.swift
//  Okiri
//
//  The magazine reader's rules, kept free of views so the Linux harness tests them:
//  what an article is (`ArticleKind`), its photos with their credits
//  (`ArticleImage`), the sources it was written from (`ArticleSourceRef`), and the
//  page plan (`ArticleLayout`): where each inline photo sits (the backend's
//  `afterParagraph`), the pull quote (the longest sentence of the middle third,
//  only in a long enough piece), the section breaks of a long piece, and the
//  reading time. The reader only draws what this returns.
//
//  No language is named here and no copy in the target language is authored: every
//  word of an article comes from the article.
//

import Foundation

// MARK: - Kind

/// What an Okiri original is (`originals_types.ts` `OriginalKind`).
nonisolated enum ArticleKind: String, Codable, Hashable, Sendable, CaseIterable {
    /// A story found by search, rewritten at the learner's level.
    case news
    /// Okiri's own researched piece (a place, an invention, a recipe…).
    case discover
    /// Okiri's own short fiction.
    case story

    /// The kicker a piece of this kind falls back to when it has no topic (English UI copy).
    var kickerLabel: String {
        switch self {
        case .news: return "News"
        case .discover: return "Discover"
        case .story: return "Story"
        }
    }

    /// The credit kind of a rewrite (`credit.kind`: okiri_summary, okiri_piece, okiri_story).
    static func fromCreditKind(_ kind: String?) -> ArticleKind? {
        switch kind {
        case "okiri_summary": return .news
        case "okiri_piece": return .discover
        case "okiri_story": return .story
        default: return nil
        }
    }
}

// MARK: - Images

/// One photo of an article, with the credit that must travel with it (`OriginalImage`).
nonisolated struct ArticleImage: Codable, Hashable, Sendable, Identifiable {
    /// Absolute https address of the file.
    let url: String
    /// The lead photo (the top of the article); exactly one per original.
    var isLead: Bool
    /// Index of the paragraph an inline photo follows; nil for the lead.
    var afterParagraph: Int?
    /// The credit as recorded ("Jane Doe / Unsplash", "Image: Le Monde").
    var credit: String
    /// The photo's page or its licence page.
    var creditUrl: String?
    /// Alt text (in the source's language), when the source gave one.
    var alt: String?
    var width: Int?
    var height: Int?
    /// search_result, article, feed, source_page, stock or wikimedia.
    var origin: String
    /// "outlet", "source", "unsplash", "pexels", "cc-by-sa-4.0", …
    var license: String

    var id: String { "\(isLead ? "lead" : "p\(afterParagraph ?? -1)")|\(url)" }

    init(url: String, isLead: Bool, afterParagraph: Int? = nil, credit: String, creditUrl: String? = nil,
         alt: String? = nil, width: Int? = nil, height: Int? = nil, origin: String, license: String) {
        self.url = url
        self.isLead = isLead
        self.afterParagraph = afterParagraph
        self.credit = credit
        self.creditUrl = creditUrl
        self.alt = alt
        self.width = width
        self.height = height
        self.origin = origin
        self.license = license
    }

    /// Origins that mean the outlet's own photo: credited "Image: <outlet>", no licence named.
    static let outletOrigins: Set<String> = ["search_result", "article", "feed", "source_page", "outlet"]
    /// Licence names that are not a public licence to show ("the outlet's own").
    static let unnamedLicences: Set<String> = ["", "outlet", "source", "unknown"]

    /// True for an address the reader may load (never http or relative).
    var isLoadable: Bool { url.hasPrefix("https://") && URL(string: url) != nil }

    /// Width over height when both are known and sane, clamped to the reader's range
    /// (a panorama or a sliver would otherwise take over the page); nil when unknown.
    var aspectRatio: Double? {
        guard let width, let height, width > 0, height > 0 else { return nil }
        let raw = Double(width) / Double(height)
        return min(max(raw, Tuning.articleImageMinAspect), Tuning.articleImageMaxAspect)
    }

    /// The aspect ratio to draw at: the photo's own, else the reader's default.
    var displayAspectRatio: Double { aspectRatio ?? Tuning.articleImageDefaultAspect }

    /// True when the photo is clearly taller than wide (drawn inset rather than full width).
    var isPortrait: Bool { (aspectRatio ?? Tuning.articleImageDefaultAspect) < Tuning.articleInsetFigureMaxAspect }

    /// The credited name without a "Photo:" / "Image:" label the source may already carry.
    var creditName: String {
        var name = credit.trimmingCharacters(in: .whitespacesAndNewlines)
        for label in ["Photo:", "Image:", "Photo :", "Image :", "©"] where name.lowercased().hasPrefix(label.lowercased()) {
            name = String(name.dropFirst(label.count)).trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return name
    }

    /// The licence as a reader would recognise it ("CC BY-SA 4.0", "Unsplash Licence"),
    /// nil for the outlet's own photo.
    var licenseLabel: String? {
        let raw = license.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !Self.unnamedLicences.contains(raw) else { return nil }
        switch raw {
        case "unsplash": return "Unsplash Licence"
        case "pexels": return "Pexels Licence"
        case "public-domain", "pd", "cc0", "cc0-1.0": return raw.hasPrefix("cc0") ? "CC0" : "Public domain"
        default: break
        }
        if raw.hasPrefix("cc-") {
            // cc-by-sa-4.0 → CC BY-SA 4.0
            var parts = raw.split(separator: "-").map(String.init)
            parts.removeFirst()
            let version = parts.last.flatMap { $0.first?.isNumber == true ? $0 : nil }
            if version != nil { parts.removeLast() }
            let terms = parts.map { $0.uppercased() }.joined(separator: "-")
            return (["CC", terms] + [version].compactMap { $0 }).filter { !$0.isEmpty }.joined(separator: " ")
        }
        return license.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// True for the outlet's own photo.
    var isOutletPhoto: Bool { Self.outletOrigins.contains(origin) }

    /// The caption credit: "Image: Le Monde" for the outlet's own photo, "Photo: Jane Doe ·
    /// CC BY-SA 4.0" for a licensed one (the licence left out when the credit already names
    /// it). Nil when there is no one to credit.
    var creditLine: String? {
        let name = creditName
        guard !name.isEmpty else { return nil }
        let label = isOutletPhoto ? "Image" : "Photo"
        guard let licence = licenseLabel, !isOutletPhoto else { return "\(label): \(name)" }
        let firstWord = licence.split(separator: " ").first.map { String($0).lowercased() } ?? ""
        if firstWord.count > 2, name.lowercased().contains(firstWord) { return "\(label): \(name)" }
        return "\(label): \(name) · \(licence)"
    }

    /// The credit link, when it is https.
    var creditLink: URL? {
        guard let creditUrl, creditUrl.hasPrefix("https://") else { return nil }
        return URL(string: creditUrl)
    }

    /// What VoiceOver says for the photo itself: its alt text, else a plain "Photo".
    var spokenDescription: String {
        let text = alt?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return text.isEmpty ? "Photo" : text
    }
}

/// A rewrite's or a card's image on the wire, read leniently: every field but the
/// address is optional, so a partial record still shows (with whatever credit it has).
nonisolated struct ArticleImageWire: Decodable, Hashable, Sendable {
    let url: String
    let lead: Bool?
    let afterParagraph: Int?
    let credit: String?
    let creditUrl: String?
    let alt: String?
    let width: Int?
    let height: Int?
    let origin: String?
    let license: String?

    init(url: String, lead: Bool? = nil, afterParagraph: Int? = nil, credit: String? = nil, creditUrl: String? = nil,
         alt: String? = nil, width: Int? = nil, height: Int? = nil, origin: String? = nil, license: String? = nil) {
        self.url = url
        self.lead = lead
        self.afterParagraph = afterParagraph
        self.credit = credit
        self.creditUrl = creditUrl
        self.alt = alt
        self.width = width
        self.height = height
        self.origin = origin
        self.license = license
    }

    private enum CodingKeys: String, CodingKey {
        case url, lead, afterParagraph, credit, creditUrl, alt, width, height, origin, license
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        url = try c.decode(String.self, forKey: .url)
        lead = (try? c.decodeIfPresent(Bool.self, forKey: .lead)) ?? nil
        afterParagraph = (try? c.decodeIfPresent(Int.self, forKey: .afterParagraph)) ?? nil
        credit = (try? c.decodeIfPresent(String.self, forKey: .credit)) ?? nil
        creditUrl = (try? c.decodeIfPresent(String.self, forKey: .creditUrl)) ?? nil
        alt = (try? c.decodeIfPresent(String.self, forKey: .alt)) ?? nil
        width = (try? c.decodeIfPresent(Int.self, forKey: .width)) ?? nil
        height = (try? c.decodeIfPresent(Int.self, forKey: .height)) ?? nil
        origin = (try? c.decodeIfPresent(String.self, forKey: .origin)) ?? nil
        license = (try? c.decodeIfPresent(String.self, forKey: .license)) ?? nil
    }

    /// The reader's image, or nil for an address it may not load. `outletCredit` names the
    /// outlet for its own photo when the record carries no credit.
    func image(outletCredit: String? = nil) -> ArticleImage? {
        guard url.hasPrefix("https://") else { return nil }
        let origin = origin ?? "search_result"
        let recorded = credit?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let fallback = ArticleImage.outletOrigins.contains(origin) ? (outletCredit ?? "") : ""
        return ArticleImage(url: url, isLead: lead == true, afterParagraph: lead == true ? nil : afterParagraph,
                            credit: recorded.isEmpty ? fallback : recorded,
                            creditUrl: creditUrl, alt: alt, width: width, height: height,
                            origin: origin, license: license ?? "source")
    }
}

// MARK: - Sources

/// A page an article's facts came from (`OriginalSource`).
nonisolated struct ArticleSourceRef: Codable, Hashable, Sendable, Identifiable {
    let url: String
    let title: String?
    let host: String
    /// Share-alike text (CC BY-SA): the footer must say so.
    var shareAlike: Bool = false

    var id: String { url }

    /// What the footer prints: the page title, else its host.
    var label: String {
        let t = title?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return t.isEmpty ? host : t
    }

    var link: URL? { url.hasPrefix("https://") ? URL(string: url) : nil }
}

nonisolated struct ArticleSourceWire: Decodable, Hashable, Sendable {
    let url: String
    let title: String?
    let host: String?
    let shareAlike: Bool?

    var source: ArticleSourceRef? {
        guard url.hasPrefix("https://") else { return nil }
        let host = (host?.isEmpty == false ? host : nil) ?? URL(string: url)?.host ?? ""
        return ArticleSourceRef(url: url, title: title, host: host.replacingOccurrences(of: "www.", with: ""),
                                shareAlike: shareAlike == true)
    }
}

// MARK: - Page plan

/// How an inline photo is set.
nonisolated enum ArticleFigureStyle: String, Hashable, Sendable {
    /// Edge to edge across the page.
    case fullWidth
    /// Narrower and centred, inside the text column (portrait photos).
    case inset
}

/// One piece of the article body, top to bottom.
nonisolated enum ArticleSegment: Hashable, Sendable, Identifiable {
    /// The paragraph at this index of `ArticleLayout.paragraphs(from:)`.
    case paragraph(Int)
    /// A photo with its caption.
    case figure(ArticleImage, ArticleFigureStyle)
    /// A sentence of the article, set large between paragraphs.
    case pullQuote(String)
    /// A typographic break between sections of a long piece (after paragraph `n`).
    case sectionBreak(after: Int)

    var id: String {
        switch self {
        case .paragraph(let i): return "p\(i)"
        case .figure(let image, _): return "f\(image.id)"
        case .pullQuote: return "q"
        case .sectionBreak(let n): return "s\(n)"
        }
    }
}

/// The whole page: the lead photo (nil: the text-first masthead layout) and the body.
nonisolated struct ArticlePlan: Hashable, Sendable {
    let lead: ArticleImage?
    let segments: [ArticleSegment]
    /// Inline photos in page order (lead excluded): what the footer credits after the lead.
    var inlineImages: [ArticleImage] {
        segments.compactMap { if case .figure(let image, _) = $0 { return image } else { return nil } }
    }
}

nonisolated enum ArticleLayout {
    /// The article's paragraphs. Blank lines separate paragraphs (every rewrite and level
    /// version is written that way, and `afterParagraph` counts them); a text with no
    /// blank line (a curated piece) is one paragraph per line.
    static func paragraphs(from text: String) -> [String] {
        let normalized = text.replacingOccurrences(of: "\r\n", with: "\n")
        let separator = normalized.range(of: #"\n[ \t]*\n"#, options: .regularExpression) == nil ? "\n" : "\n\n"
        let chunks: [String]
        if separator == "\n\n" {
            chunks = normalized.components(separatedBy: "\n")
                .reduce(into: [[String]]([[]])) { acc, line in
                    if line.trimmingCharacters(in: .whitespaces).isEmpty {
                        if !(acc.last?.isEmpty ?? true) { acc.append([]) }
                    } else {
                        acc[acc.count - 1].append(line)
                    }
                }
                .map { $0.joined(separator: "\n") }
        } else {
            chunks = normalized.components(separatedBy: "\n")
        }
        return chunks.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
    }

    /// The lead photo: the one marked lead, else a first photo that sits nowhere in the
    /// text. Only loadable photos count.
    static func lead(in images: [ArticleImage]) -> ArticleImage? {
        let loadable = images.filter(\.isLoadable)
        if let lead = loadable.first(where: \.isLead) { return lead }
        if let first = loadable.first, first.afterParagraph == nil { return first }
        return nil
    }

    /// The page plan for `paragraphs` and `images`.
    /// - Each inline photo follows its `afterParagraph` (clamped into the text; a photo with
    ///   no place sits after the middle paragraph). Never more than one photo after the same
    ///   paragraph: a second one moves to the next free paragraph, and one that finds none is
    ///   dropped rather than stacked. A photo never comes before the first paragraph.
    /// - The pull quote (`pullQuote`) follows the paragraph after the one it quotes, in a slot
    ///   no photo holds; with no free slot there is no pull quote.
    /// - A long piece gets a section break every `Tuning.articleSectionBreakEvery`
    ///   paragraphs, never after a paragraph a photo or the pull quote follows, and never after
    ///   the last paragraph.
    static func plan(paragraphs: [String], images: [ArticleImage]) -> ArticlePlan {
        let count = paragraphs.count
        let leadImage = Self.lead(in: images)
        guard count > 0 else { return ArticlePlan(lead: leadImage, segments: []) }

        // Inline photos by slot (the paragraph they follow).
        var figures: [Int: ArticleImage] = [:]
        let inline = images.filter { $0.isLoadable && $0 != leadImage && !$0.isLead }
        let ordered = inline.enumerated().sorted { a, b in
            let pa = a.element.afterParagraph ?? count / 2
            let pb = b.element.afterParagraph ?? count / 2
            return pa != pb ? pa < pb : a.offset < b.offset
        }.map(\.element)
        for image in ordered.prefix(max(0, Tuning.articleMaxInlineImages)) {
            let wanted = min(max(image.afterParagraph ?? count / 2, 0), count - 1)
            guard let slot = (wanted..<count).first(where: { figures[$0] == nil }) else { continue }
            figures[slot] = image
        }

        // The pull quote, in the first free slot after its own paragraph (never after the last).
        var quote: (slot: Int, text: String)? = nil
        if let picked = pullQuote(paragraphs: paragraphs) {
            let from = picked.paragraph + 1
            if from < count - 1, let slot = (from..<(count - 1)).first(where: { figures[$0] == nil }) {
                quote = (slot, picked.text)
            }
        }

        // Section breaks in a long piece, in slots nothing else holds.
        var breaks: Set<Int> = []
        let every = Tuning.articleSectionBreakEvery
        if count >= Tuning.articleSectionBreakMinParagraphs, every > 0 {
            var slot = every - 1
            while slot < count - 1 {
                if figures[slot] == nil, quote?.slot != slot { breaks.insert(slot) }
                slot += every
            }
        }

        var segments: [ArticleSegment] = []
        for i in 0..<count {
            segments.append(.paragraph(i))
            if let image = figures[i] {
                segments.append(.figure(image, image.isPortrait ? .inset : .fullWidth))
            }
            if let quote, quote.slot == i { segments.append(.pullQuote(quote.text)) }
            if breaks.contains(i) { segments.append(.sectionBreak(after: i)) }
        }
        return ArticlePlan(lead: leadImage, segments: segments)
    }

    /// The pull quote: the longest sentence of the middle third of the piece whose length
    /// suits a pull quote, chosen the same way every time; nil when the piece is too short
    /// or no sentence fits. Returns the paragraph it came from.
    static func pullQuote(paragraphs: [String]) -> (paragraph: Int, text: String)? {
        let count = paragraphs.count
        guard count >= Tuning.articlePullQuoteMinParagraphs,
              wordCount(paragraphs.joined(separator: " ")) >= Tuning.articlePullQuoteMinWords else { return nil }
        let lower = count / 3
        let upper = max(lower + 1, (2 * count + 2) / 3)
        var best: (paragraph: Int, text: String, words: Int)? = nil
        for index in lower..<min(upper, count) {
            for sentence in sentences(in: paragraphs[index]) {
                let words = wordCount(sentence)
                guard words >= Tuning.articlePullQuoteMinSentenceWords,
                      words <= Tuning.articlePullQuoteMaxSentenceWords else { continue }
                if words > (best?.words ?? 0) { best = (index, sentence, words) }
            }
        }
        return best.map { ($0.paragraph, $0.text) }
    }

    /// A paragraph's sentences: split after . ! ? … (and a closing quote or bracket),
    /// trimmed. Abbreviations may split early; a pull quote only needs whole-looking ones.
    static func sentences(in paragraph: String) -> [String] {
        let closers: Set<Character> = ["»", "”", "\"", "'", ")", "]"]
        // A space before a closing-only mark (« Oui. ») keeps the mark with its sentence.
        let thinSpaces: Set<Character> = ["\u{00A0}", "\u{202F}", " "]
        let closingOnly: Set<Character> = ["»", "”", ")", "]"]
        var out: [String] = []
        var current = ""
        let chars = Array(paragraph)
        var i = 0
        while i < chars.count {
            let ch = chars[i]
            current.append(ch)
            i += 1
            guard ".!?…".contains(ch) else { continue }
            // Keep a closing quote or bracket (French puts a no-break space before »).
            while i < chars.count {
                if closers.contains(chars[i]) {
                    current.append(chars[i]); i += 1
                } else if thinSpaces.contains(chars[i]), i + 1 < chars.count, closingOnly.contains(chars[i + 1]) {
                    current.append(chars[i]); i += 1
                } else {
                    break
                }
            }
            if i >= chars.count || chars[i].isWhitespace {
                let s = current.trimmingCharacters(in: .whitespacesAndNewlines)
                if !s.isEmpty { out.append(s) }
                current = ""
            }
        }
        let rest = current.trimmingCharacters(in: .whitespacesAndNewlines)
        if !rest.isEmpty { out.append(rest) }
        return out
    }

    static func wordCount(_ text: String) -> Int {
        text.split(whereSeparator: { $0.isWhitespace }).filter { $0.contains(where: \.isLetter) }.count
    }

    /// Minutes to read `text` at `level` (a learner reads more slowly at a lower level),
    /// never less than one.
    static func readingMinutes(_ text: String, level: CEFRLevel) -> Int {
        let wpm = max(1, Tuning.articleReadingWordsPerMinute[level] ?? Tuning.articleReadingWordsPerMinuteFallback)
        return max(1, Int((Double(wordCount(text)) / wpm).rounded(.up)))
    }

    /// The first letter of the first paragraph set as a drop cap, and the rest of that word;
    /// nil when the paragraph does not open on a letter (a quote mark, a number) or is too
    /// short to carry one.
    static func dropCap(for firstWord: String, paragraphWords: Int) -> (cap: String, rest: String)? {
        guard paragraphWords >= Tuning.articleDropCapMinWords, let first = firstWord.first, first.isLetter else { return nil }
        return (String(first).uppercased(), String(firstWord.dropFirst()))
    }
}
