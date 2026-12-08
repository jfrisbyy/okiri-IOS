//
//  FeedCardDesign.swift
//  Okiri
//
//  Wave 5, the card overhaul (owner, 8 December 2026, "First open: a full, live, easy
//  feed": "Every card visually striking … every scroll should grab attention"). The
//  rules every feed card is drawn by, kept free of views so the Linux harness tests
//  them; the views (`FeedCardKit.swift` and the card files) only draw what this returns:
//   • `FeedCardFamily`: what a card is to the eye (video, music, an official Okiri item,
//     news, story, discover, mini lesson, pack, review, quick check, Say it, speaking
//     prompt, Talk, Text, progress), its kicker label, its symbol and its palette;
//   • `FeedCardPalette`: each family's colours (dark in both appearances, like every
//     full-bleed card: pass 3, light mode), with white text at AA contrast or better;
//   • `FeedCardCover`: an image-led card's cover: the item's photo when it has one
//     that loads, else a designed typographic cover (never a blank grey box), its
//     variant picked by a stable hash of the card id so neighbours differ;
//   • `FeedCardHeadline`: the headline's type size from its length;
//   • `FeedCreatorLine`: the creator row (monogram, name, detail, the source it opens);
//   • `FeedCardChrome`: what the bottom chrome shows on each card (the creator row or the
//     details pill, a Short's title line, and the badges).
//
//  No language is named and no target-language text is authored: every name and title
//  comes from the item; labels are English UI copy.
//

import Foundation

// MARK: - Article kind

nonisolated extension FeedItem {
    /// What an article card is (a news summary, a story or a discover piece); nil for any
    /// other card. The article's own kind wins; else the summary's bucket (wave 5 serves
    /// Okiri's stories and discover pieces as summary cards with bucket `story` / `discover`).
    var cardArticleKind: ArticleKind? {
        guard kind == .news else { return nil }
        if let own = article?.kind, own != .news { return own }
        switch newsCredit?.bucket {
        case ArticleKind.story.rawValue: return .story
        case ArticleKind.discover.rawValue: return .discover
        default: return .news
        }
    }
}

// MARK: - Family

/// What a card is to the eye.
nonisolated enum FeedCardFamily: String, CaseIterable, Hashable, Sendable {
    case video, music, official
    case news, story, discover
    case lesson, pack, review, check
    case sayIt, speak, talk, text
    case progress

    /// The family of a card.
    static func of(_ item: FeedItem) -> FeedCardFamily {
        if item.official != nil, item.kind.isVideo { return .official }
        switch item.kind {
        case .short, .clip:
            return item.isMusic ? .music : .video
        case .news:
            switch item.cardArticleKind ?? .news {
            case .news: return .news
            case .story: return .story
            case .discover: return .discover
            }
        case .microLesson:
            if PackReview.isReviewCard(item) { return .review }
            if MicroPackFlow.isPackCard(item) { return .pack }
            return .lesson
        case .quickCheck:
            return .check
        case .speakPrompt:
            return item.sayIt != nil ? .sayIt : .speak
        case .talkScene:
            return .talk
        case .textScene:
            return .text
        case .progress, .today:
            return .progress
        }
    }

    /// The kicker a card of this family wears (English UI copy).
    var kicker: String {
        switch self {
        case .video: return "Video"
        case .music: return "Music"
        case .official: return FeedOfficialCredit.badge
        case .news: return "News"
        case .story: return "Story"
        case .discover: return "Discover"
        case .lesson: return "Mini lesson"
        case .pack: return "Word pack"
        case .review: return "Review"
        case .check: return "Quick check"
        case .sayIt: return FeedSayItFlow.instruction
        case .speak: return "Say it out loud"
        case .talk: return FeedSceneFlow.modeLabel(.talk)
        case .text: return FeedSceneFlow.modeLabel(.text)
        case .progress: return "Progress"
        }
    }

    /// The kicker for one card: a pack names its kind ("Phrase pack"); the rest wear the family's.
    static func kicker(for item: FeedItem) -> String {
        let family = of(item)
        if family == .pack, let kind = MicroPackFlow.kind(ofCardId: item.id) {
            switch kind {
            case .word: return "Word pack"
            case .phrase: return "Phrase pack"
            case .scenario: return "Scenario pack"
            }
        }
        return family.kicker
    }

    /// SF Symbol for the kicker and the cover's watermark.
    var systemImage: String {
        switch self {
        case .video: return "play.rectangle.fill"
        case .music: return "music.note"
        case .official: return "checkmark.seal.fill"
        case .news: return "newspaper.fill"
        case .story: return "book.pages.fill"
        case .discover: return "sparkle.magnifyingglass"
        case .lesson: return "graduationcap.fill"
        case .pack: return "square.stack.3d.up.fill"
        case .review: return "arrow.triangle.2.circlepath"
        case .check: return "checkmark.circle.fill"
        case .sayIt, .speak: return "mic.fill"
        case .talk: return "waveform"
        case .text: return "message.fill"
        case .progress: return "chart.line.uptrend.xyaxis"
        }
    }

    /// True for the image-led article families (news, story, discover).
    var isArticle: Bool { self == .news || self == .story || self == .discover }
    /// True for families that play a video.
    var isVideo: Bool { self == .video || self == .music || self == .official }

    /// The family's colours.
    var palette: FeedCardPalette {
        switch self {
        case .video: return FeedCardPalette(top: "1F2937", bottom: "0B0B0F", glow: "F97316")
        case .music: return FeedCardPalette(top: "9D174D", bottom: "1F0612", glow: "F472B6")
        case .official: return FeedCardPalette(top: "C2410C", bottom: "1C0A04", glow: "FDBA74")
        case .news: return FeedCardPalette(top: "1E3A8A", bottom: "0B1220", glow: "38BDF8")
        case .story: return FeedCardPalette(top: "9A3412", bottom: "1C0A04", glow: "FB923C")
        case .discover: return FeedCardPalette(top: "065F46", bottom: "04140F", glow: "34D399")
        case .lesson: return FeedCardPalette(top: "9A3412", bottom: "120A06", glow: "F97316")
        case .pack: return FeedCardPalette(top: "5B21B6", bottom: "120724", glow: "A78BFA")
        case .review: return FeedCardPalette(top: "115E59", bottom: "05201D", glow: "2DD4BF")
        case .check: return FeedCardPalette(top: "155E75", bottom: "061A20", glow: "22D3EE")
        case .sayIt, .speak: return FeedCardPalette(top: "6D28D9", bottom: "160A2E", glow: "C084FC")
        case .talk: return FeedCardPalette(top: "115E59", bottom: "0B1026", glow: "14B8A6")
        case .text: return FeedCardPalette(top: "1D4ED8", bottom: "0A1030", glow: "60A5FA")
        case .progress: return FeedCardPalette(top: "3730A3", bottom: "0C0A1F", glow: "818CF8")
        }
    }
}

// MARK: - Palette

/// A card's colours as hex (the views make `Color(hex:)` of them): a top and bottom for
/// the ground's gradient and a glow for its light. Text on them is white.
nonisolated struct FeedCardPalette: Hashable, Sendable {
    let top: String
    let bottom: String
    let glow: String

    /// The WCAG contrast ratio of white on `hex` (1…21).
    static func whiteContrast(onHex hex: String) -> Double {
        guard let l = luminance(hex: hex) else { return 1 }
        return 1.05 / (l + 0.05)
    }

    /// True when white text reads on both ends of the gradient at `minimum` contrast.
    func whiteTextReads(minimum: Double = Tuning.feedCardMinTextContrast) -> Bool {
        Self.whiteContrast(onHex: top) >= minimum && Self.whiteContrast(onHex: bottom) >= minimum
    }

    /// Relative luminance of a 6-digit hex colour; nil when it is not one.
    static func luminance(hex: String) -> Double? {
        let h = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        guard h.count == 6, let v = UInt32(h, radix: 16) else { return nil }
        func channel(_ c: UInt32) -> Double {
            let s = Double(c) / 255
            return s <= 0.03928 ? s / 12.92 : pow((s + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * channel(v >> 16 & 0xFF) + 0.7152 * channel(v >> 8 & 0xFF) + 0.0722 * channel(v & 0xFF)
    }
}

// MARK: - Cover

/// An image-led card's cover: the item's photo, or a designed typographic cover.
nonisolated enum FeedCardCover: Hashable, Sendable {
    /// The photo at this https address.
    case image(url: String)
    /// No photo: the family's gradient, a big watermark and the headline set large; the
    /// variant (0 ..< `Tuning.feedCardCoverVariants`) moves the glow so neighbours differ.
    case typographic(variant: Int)

    /// The cover for a card.
    static func of(_ item: FeedItem) -> FeedCardCover {
        if let url = imageURL(for: item) { return .image(url: url) }
        return .typographic(variant: variant(for: item.id))
    }

    /// The card's photo: an article's lead image (the photo it marks, else its card image), a
    /// video's thumbnail; only an https address. Nil when there is none to load.
    static func imageURL(for item: FeedItem) -> String? {
        if let lead = item.article?.leadImage, lead.isLoadable { return lead.url }
        if let thumb = item.video?.thumbnailUrl, isLoadable(thumb) { return thumb }
        return nil
    }

    /// True for an absolute https address.
    static func isLoadable(_ url: String) -> Bool {
        let u = url.trimmingCharacters(in: .whitespacesAndNewlines)
        return u.hasPrefix("https://") && u.count > "https://".count && URL(string: u) != nil
    }

    /// A stable variant for a card id (FNV-1a, so it is the same on every launch and device).
    static func variant(for id: String, count: Int = Tuning.feedCardCoverVariants) -> Int {
        guard count > 1 else { return 0 }
        var hash: UInt64 = 0xcbf2_9ce4_8422_2325
        for byte in id.utf8 {
            hash ^= UInt64(byte)
            hash = hash &* 0x0000_0100_0000_01b3
        }
        return Int(hash % UInt64(count))
    }

    /// Where the typographic cover's glow sits for a variant (unit coordinates x, y).
    static func glowCenter(variant: Int) -> (x: Double, y: Double) {
        switch ((variant % 4) + 4) % 4 {
        case 0: return (0.15, 0.1)
        case 1: return (0.9, 0.2)
        case 2: return (0.2, 0.55)
        default: return (0.85, 0.6)
        }
    }

    /// The big watermark letter on a typographic cover: the first letter of the headline,
    /// upper-cased (a grapheme, so accented and non-Latin letters stay whole); nil when the
    /// headline starts with no letter.
    static func watermark(for title: String) -> String? {
        guard let first = title.trimmingCharacters(in: .whitespacesAndNewlines).first,
              first.isLetter else { return nil }
        return String(first).uppercased()
    }
}

// MARK: - Headline

/// The headline's design size: short headlines are set big, long ones smaller, so a card
/// never needs more than `Tuning.feedCardHeadlineMaxLines` lines at the default text size.
nonisolated enum FeedCardHeadline {
    static func size(for text: String,
                     shortChars: Int = Tuning.feedCardHeadlineShortChars,
                     mediumChars: Int = Tuning.feedCardHeadlineMediumChars,
                     sizes: [Double] = Tuning.feedCardHeadlineSizes) -> Double {
        guard sizes.count >= 3 else { return sizes.first ?? 28 }
        let count = text.trimmingCharacters(in: .whitespacesAndNewlines).count
        if count <= shortChars { return sizes[0] }
        if count <= mediumChars { return sizes[1] }
        return sizes[2]
    }
}

// MARK: - Creator row

/// The creator row a card shows: a monogram, the name (tappable when it opens a page), and
/// one detail line.
nonisolated struct FeedCreatorLine: Hashable, Sendable {
    /// The channel, outlet or Okiri account name.
    let name: String
    /// "YouTube", "Okiri summary · 3 Dec 2026", a date; nil when there is nothing to add.
    let detail: String?
    /// The letter in the avatar circle.
    let monogram: String
    /// The page the name opens; nil when there is none (the name then opens the details sheet).
    let source: SourceRef?
    /// True for an official Okiri account (the avatar carries the seal).
    let isOfficial: Bool
    /// What VoiceOver reads for the row.
    let accessibilityLabel: String

    /// True when tapping the name opens a source page.
    var opensSource: Bool { source != nil }

    /// The VoiceOver hint for the row.
    var accessibilityHint: String {
        opensSource ? "Opens \(name)'s page" : "Shows details about this card"
    }

    /// The row for a card.
    static func of(_ item: FeedItem, locale: Locale = .current, timeZone: TimeZone = .current) -> FeedCreatorLine {
        let source = SourceRef.of(item)
        let date = PublishedDate.label(item.publishedAt, locale: locale, timeZone: timeZone)
        let name: String
        let detail: String?
        var label: String
        if let official = item.official {
            name = official.name
            detail = item.source.platform.label
            label = PublishedDate.creditLine([official.name, item.source.platform.label])
        } else if item.kind == .news {
            switch item.cardArticleKind ?? .news {
            case .story, .discover:
                name = source?.name ?? item.source.creator
                detail = date
                label = PublishedDate.creditLine([name, date])
            case .news:
                if let credit = item.newsCredit {
                    // Honesty (FE-8): the text is Okiri's summary; the outlet is where the facts come from.
                    name = credit.outletName
                    detail = PublishedDate.creditLine([FeedV2NewsSummary.creditLabel, date])
                    label = item.newsCreditLine(locale: locale, timeZone: timeZone) ?? name
                } else {
                    name = item.article?.source ?? item.source.creator
                    detail = date
                    label = PublishedDate.creditLine([name, date])
                }
            }
        } else {
            name = item.source.creator
            detail = item.kind.isVideo ? item.source.platform.label : nil
            label = PublishedDate.creditLine([name, detail])
        }
        let shown = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if label.isEmpty { label = shown }
        return FeedCreatorLine(name: shown, detail: detail.flatMap { $0.isEmpty ? nil : $0 },
                               monogram: monogram(for: shown), source: source,
                               isOfficial: item.official != nil, accessibilityLabel: label)
    }

    /// The first letter of a name, upper-cased; "•" when the name has no letter or digit.
    static func monogram(for name: String) -> String {
        guard let first = name.first(where: { $0.isLetter || $0.isNumber }) else { return "•" }
        return String(first).uppercased()
    }
}

// MARK: - Chrome

/// What the bottom chrome of a card shows.
nonisolated enum FeedCardChrome {
    /// How a card's creator appears in the chrome row.
    enum CreatorSlot: Hashable, Sendable {
        /// The creator row (avatar, name, detail): video cards.
        case creatorRow
        /// The small source pill that opens the details sheet: practice cards.
        case detailsPill
        /// Nothing: the card draws its own creator row (news, story, discover).
        case hidden
    }

    /// The chrome's creator slot for a card.
    static func creatorSlot(for item: FeedItem) -> CreatorSlot {
        if item.kind.isVideo { return .creatorRow }
        if item.kind == .news { return .hidden }
        return .detailsPill
    }

    /// True when a card shows its title under the creator row (a Short; a clip prints its
    /// title above the player, an article in its headline).
    static func showsTitleLine(for item: FeedItem) -> Bool {
        item.kind == .short && !item.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    /// A badge next to the creator.
    enum Badge: Hashable, Sendable {
        /// A reverse video (native audio, target subtitles): "EN → FR".
        case reverse(String)
        /// A music video.
        case music
        /// An official Okiri account's card.
        case official

        var label: String {
            switch self {
            case .reverse(let pair): return pair
            case .music: return FeedContentType.music.label ?? "Music"
            case .official: return FeedOfficialCredit.badge
            }
        }

        var systemImage: String {
            switch self {
            case .reverse: return "captions.bubble.fill"
            case .music: return FeedContentType.music.systemImage
            case .official: return "checkmark.seal.fill"
            }
        }

        /// What VoiceOver reads.
        func accessibilityLabel(nativeName: String, targetName: String) -> String {
            switch self {
            case .reverse: return "\(nativeName) audio with \(targetName) subtitles"
            case .music, .official: return label
            }
        }
    }

    /// The badges a video card shows, in priority order, at most `Tuning.feedCardMaxBadges`:
    /// a reverse video's language pair (the audio is not the feed language), music, official.
    static func badges(for item: FeedItem, nativeCode: String, targetCode: String,
                       limit: Int = Tuning.feedCardMaxBadges) -> [Badge] {
        guard item.kind.isVideo else { return [] }
        var out: [Badge] = []
        if let video = item.video, !video.isTargetLanguageAudio, !nativeCode.isEmpty, !targetCode.isEmpty,
           nativeCode.lowercased() != targetCode.lowercased() {
            out.append(.reverse("\(nativeCode.uppercased()) → \(targetCode.uppercased())"))
        }
        if item.isMusic { out.append(.music) }
        if item.official != nil { out.append(.official) }
        return Array(out.prefix(max(0, limit)))
    }
}

// MARK: - The card context (what every card reads from the learner)

/// What the cards need from the learner, read once per page: the headline stage and the
/// two languages' names and codes.
nonisolated struct FeedCardContext: Hashable, Sendable {
    let stage: HeadlineStage
    /// The target language's English name, from its config ("French").
    let targetName: String
    let targetCode: String
    /// The learner's native language's English name ("English").
    let nativeName: String
    let nativeCode: String

    init(level: CEFRLevel, targetName: String, targetCode: String, nativeName: String, nativeCode: String) {
        stage = HeadlineStage.stage(level: level)
        self.targetName = targetName
        self.targetCode = targetCode
        self.nativeName = nativeName
        self.nativeCode = nativeCode
    }
}

extension FeedModel {
    /// The learner context every card reads (headline stage, language names and codes).
    var cardContext: FeedCardContext {
        let store = profilingStore
        let pair = store.currentLanguagePair
        return FeedCardContext(level: store.learnerLevel, targetName: language.displayName, targetCode: language.code,
                               nativeName: pair.native.label, nativeCode: pair.native.code)
    }
}
