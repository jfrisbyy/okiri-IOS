import Foundation
@testable import Okiri

/// Local, deterministic teaching records for replay (test target only, never shipped in the app).
/// The catalog has no reviewed distribution profile.
nonisolated enum ScriptTeachingFixture {
    static let revision = "okiri-script-fixture-v1"
    private static let fixtureSource = "Okiri authored test fixture"

    struct Asset: Sendable {
        let id: String
        let targetCode: String
        let revision: String
        let provenance: ScriptTeachingPack.Provenance
        let source: String
        let availableInReplay: Bool
    }

    struct Word: Sendable {
        let id: String
        let span: SourceTextSpan
        let lemma: String
        let gloss: String
        let reading: String
        let morphemes: [String]
        let milliseconds: Range<Int>
    }

    struct Cue: Sendable {
        let cue: SourceTextCue
        let conceptID: String
        let reading: String
        let gloss: String
        let milliseconds: Range<Int>
        let words: [Word]

        var aid: ScriptReadingAid {
            ScriptReadingAid(reference: cue.reference, targetLanguageCode: cue.reference.targetLanguage,
                             conceptId: conceptID, sourceText: cue.text, reading: reading)
        }
    }

    struct Trace: Sendable {
        let reference: StrokeAssetReference
        let glyph: String
        let script: String
        let medians: [[TracePoint]]
        let alternateOrders: [[Int]]
    }

    static func pack(for targetCode: String) -> ScriptTeachingPack? {
        switch targetCode {
        case "ko": korean
        case "ru": russian
        default: nil
        }
    }

    static func cue(for targetCode: String) -> Cue? {
        switch targetCode {
        case "ko": koreanCue
        case "ru": russianCue
        default: nil
        }
    }

    /// Cue words that the synthetic learner has encountered.
    static func encounteredWords(for targetCode: String) -> [String] {
        guard let pack = pack(for: targetCode) else { return [] }
        var seen: Set<String> = []
        return pack.items.compactMap(\.audio?.word).filter { seen.insert($0).inserted }
    }

    /// The synthetic learner independently knows these words before the reading gate.
    static func knownWords(for targetCode: String) -> [String] {
        pack(for: targetCode)?.items.flatMap(\.gateWords).map(\.prompt) ?? []
    }

    static func assets(for targetCode: String) -> [Asset] {
        guard let cue = cue(for: targetCode), let trace = trace(for: targetCode) else { return [] }
        return [
            asset(cue.cue.reference.cueId, targetCode: targetCode),
            asset("\(targetCode)-caption-timing", targetCode: targetCode),
            asset("\(targetCode)-lexicon", targetCode: targetCode),
            asset(trace.reference.assetID, targetCode: targetCode),
            asset("\(targetCode)-audio", targetCode: targetCode, available: false),
        ]
    }

    private static func asset(_ id: String, targetCode: String, available: Bool = true) -> Asset {
        Asset(id: id, targetCode: targetCode, revision: revision, provenance: .synthetic,
              source: fixtureSource, availableInReplay: available)
    }

    static func trace(for targetCode: String) -> Trace? {
        switch targetCode {
        case "ko":
            Trace(reference: traceReference("ko"), glyph: "ㅏ", script: "Hang", medians: [
                [.init(x: 400, y: 820), .init(x: 400, y: 200)],
                [.init(x: 400, y: 500), .init(x: 660, y: 500)],
            ], alternateOrders: [])
        case "ru":
            Trace(reference: traceReference("ru"), glyph: "А", script: "Cyrl", medians: [
                [.init(x: 225, y: 210), .init(x: 500, y: 810)],
                [.init(x: 500, y: 810), .init(x: 775, y: 210)],
                [.init(x: 340, y: 465), .init(x: 655, y: 465)],
            ], alternateOrders: [[1, 0, 2]])
        default: nil
        }
    }

    /// Uses the same exact-reference/checksum path as a production stroke lookup in a caller-owned scratch directory.
    /// These hashes authenticate the replay vectors only. They carry no language or licence review sign-off.
    static func strokeAdapter(for targetCode: String, in directory: URL) throws -> StrokeAssetAdapter? {
        guard let trace = trace(for: targetCode) else { return nil }
        let licence = "Okiri synthetic replay fixture"
        let document: [String: Any] = [
            "glyph": trace.glyph, "script": trace.script, "source": fixtureSource, "licence": licence,
            "medians": trace.medians.map { stroke in stroke.map { [$0.x, $0.y] } },
            "altOrders": trace.alternateOrders,
        ]
        let data = try JSONSerialization.data(withJSONObject: document, options: [.sortedKeys])
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let file = directory.appendingPathComponent("\(trace.reference.assetID).json")
        try data.write(to: file, options: .atomic)
        let check = StrokeAssetApproval(script: trace.script, source: fixtureSource, sourceVersion: revision,
                                        licence: licence, attribution: fixtureSource,
                                        reviewedGlyphSHA256: [trace.glyph: SHA256Hex.hex(Array(data))])
        return StrokeAssetAdapter(files: [trace.reference: [trace.glyph: file]], approvals: [trace.reference: check])
    }

    private static func traceReference(_ targetCode: String) -> StrokeAssetReference {
        StrokeAssetReference(targetCode: targetCode, assetID: "\(targetCode)-synthetic-strokes", reviewedRevision: revision)
    }

    private typealias Recognition = (id: String, glyph: String, word: String, contrast: String)

    private static func recognitionItems(group: String, concept: String, units: [Recognition]) -> [ScriptTeachingItem] {
        units.flatMap { unit in
            let source = ScriptTeachingAudio(url: nil, word: unit.word, highlight: unit.glyph, duration: 0.8)
            return [
                ScriptTeachingItem(id: "\(group).\(unit.id).letter", conceptID: concept, groupID: group, unitID: unit.id,
                                   kind: .letter, prompt: "Listen to the example word.",
                                   choices: [unit.glyph, unit.contrast], answers: [unit.glyph], audio: source),
                ScriptTeachingItem(id: "\(group).\(unit.id).contrast", conceptID: concept, groupID: group, unitID: unit.id,
                                   kind: .confusable, prompt: "Which symbol did you hear?",
                                   choices: [unit.contrast, unit.glyph], answers: [unit.glyph], audio: source),
            ]
        }
    }

    private static let korean: ScriptTeachingPack = {
        let blocks: [Recognition] = [("a", "아", "아이", "어"), ("i", "이", "오이", "우"), ("u", "우", "우유", "오")]
        let vowels: [Recognition] = [("vowel-o", "오", "오이", "어"), ("vowel-eo", "어", "어제", "오")]
        let group1 = "ko.blocks"
        let group2 = "ko.vowels"
        let gate = "script-reading-fluency"
        let known = ["아이", "우유", "오이", "나무", "나라", "사람", "바다", "모자", "가방", "학교"]
        let items = recognitionItems(group: group1, concept: "script-hangul-blocks", units: blocks)
            + recognitionItems(group: group2, concept: "script-basic-vowels", units: vowels)
            + [
                ScriptTeachingItem(id: "ko.trace.a", conceptID: "script-handwriting-strokes", groupID: group1, unitID: "a",
                                   kind: .trace, prompt: "Trace ㅏ.", trace: .init(reference: traceReference("ko"), glyph: "ㅏ")),
                ScriptTeachingItem(id: "ko.build.han", conceptID: "script-hangul-blocks", groupID: group1, unitID: "a",
                                   kind: .build, prompt: "Build the first syllable of the Korean name for its alphabet.",
                                   choices: ["ᄒ", "ᅡ", "ᆫ", "ᅩ"], answers: ["한"]),
                ScriptTeachingItem(id: "ko.typed.milk", conceptID: "script-keyboard-input", kind: .typed,
                                   prompt: "Type the Hangul word for milk.", answers: ["우유"]),
                ScriptTeachingItem(id: "ko.gate", conceptID: gate, kind: .gate, prompt: "Read the ten known words without aids.",
                                   gateWords: known.map { ScriptTeachingGateWord(prompt: $0, answers: [$0]) }),
            ]
        return ScriptTeachingPack(targetCode: "ko", revision: revision, provenance: .synthetic,
                                  groups: [.init(id: group1, unitIDs: blocks.map(\.id)), .init(id: group2, unitIDs: vowels.map(\.id))],
                                  concepts: ["script-hangul-blocks", "script-basic-vowels", "script-handwriting-strokes",
                                             "script-keyboard-input", gate].map { .init(id: $0) },
                                  items: items, milestone: .timedReading(conceptID: gate, seconds: 40))
    }()

    private static let russian: ScriptTeachingPack = {
        let familiar: [Recognition] = [("a", "а", "мама", "о"), ("o", "о", "кот", "а"), ("e", "е", "нет", "э"),
                                       ("t", "т", "кот", "к"), ("k", "к", "кот", "т"), ("m", "м", "мама", "н")]
        let falseFriends: [Recognition] = [("n", "н", "нос", "м"), ("s", "с", "сок", "ш"), ("v", "в", "вода", "б"),
                                            ("r", "р", "рот", "п"), ("u", "у", "утка", "и"), ("kh", "х", "хлеб", "к")]
        let frequent: [Recognition] = [("i", "и", "мир", "й"), ("j", "й", "чай", "и")]
        let group1 = "ru.familiar"
        let group2 = "ru.false-friends"
        let group3 = "ru.new-frequent"
        let familiarID = "script-letters-familiar"
        let falseFriendsID = "script-letters-false-friends"
        let frequentID = "script-letters-new-frequent"
        let italicID = "script-italic-and-handwritten-forms"
        let otherItems: [ScriptTeachingItem] = [
            .init(id: "ru.overview", conceptID: "script-cyrillic-overview", kind: .reveal,
                  prompt: "Which way do you read a word in Russian?", choices: ["Left to right", "Right to left"], answers: ["Left to right"]),
            .init(id: "ru.overview.typed", conceptID: "script-cyrillic-overview", kind: .typed,
                  prompt: "Type the Russian phrase for the direction ‘left to right’.", answers: ["слева направо"]),
            .init(id: "ru.trace.a", conceptID: familiarID, groupID: group1, unitID: "a", kind: .trace,
                  prompt: "Trace uppercase А.", trace: .init(reference: traceReference("ru"), glyph: "А")),
            .init(id: "ru.familiar.typed", conceptID: familiarID, groupID: group1, kind: .typed,
                  prompt: "Type the Cyrillic word for a male cat.", answers: ["кот"]),
            .init(id: "ru.false-friends.typed", conceptID: falseFriendsID, groupID: group2, kind: .typed,
                  prompt: "Type the Cyrillic letter that resembles Latin H and sounds like n.", answers: ["н"]),
            .init(id: "ru.new-frequent.typed", conceptID: frequentID, groupID: group3, kind: .typed,
                  prompt: "Type the Cyrillic letter ‘short i’, with the mark above it.", answers: ["й"]),
            .init(id: "ru.vowels", conceptID: "script-vowel-letter-pairs", kind: .reveal,
                  prompt: "Which word means ‘hatch’ rather than ‘onion’?", choices: ["лук", "люк"], answers: ["люк"]),
            .init(id: "ru.vowels.typed", conceptID: "script-vowel-letter-pairs", kind: .typed,
                  prompt: "Type the Cyrillic word for ‘hatch’.", answers: ["люк"]),
            .init(id: "ru.hushing", conceptID: "script-hushing-letters", kind: .confusable,
                  prompt: "Which letter has a tail at its lower right?", choices: ["ш", "щ"], answers: ["щ"]),
            .init(id: "ru.hushing.typed", conceptID: "script-hushing-letters", kind: .typed,
                  prompt: "Type the hushing letter with the tail at its lower right.", answers: ["щ"]),
            .init(id: "ru.signs.choice", conceptID: "script-signs-and-rare-letters", kind: .reveal,
                  prompt: "Which word ends in a soft sign?", choices: ["конь", "кон"], answers: ["конь"]),
            .init(id: "ru.signs", conceptID: "script-signs-and-rare-letters", kind: .typed,
                  prompt: "Type the Russian word for ‘steed’. Include the soft sign.", answers: ["конь"]),
            .init(id: "ru.yo", conceptID: "script-yo-and-stress-marks", kind: .reveal,
                  prompt: "Choose the first letter in ёлка.", choices: ["е", "ё"], answers: ["ё"]),
            .init(id: "ru.yo.typed", conceptID: "script-yo-and-stress-marks", kind: .typed,
                  prompt: "Type the Russian word for a Christmas tree.", answers: ["ёлка"]),
            .init(id: "ru.italic", conceptID: italicID, kind: .reveal,
                  prompt: "In Russian italics this printed letter can look like a Latin m. Choose its Cyrillic form.",
                  choices: ["т", "м"], answers: ["т"]),
            .init(id: "ru.capitals", conceptID: "script-capitals-and-punctuation", kind: .reveal,
                  prompt: "Choose the usual spelling for the name of the Russian language in a sentence.",
                  choices: ["русский", "Русский"], answers: ["русский"]),
            .init(id: "ru.capitals.typed", conceptID: "script-capitals-and-punctuation", kind: .typed,
                  prompt: "Type the Russian word for the punctuation mark at the end of an ordinary sentence.", answers: ["точка"]),
            .init(id: "ru.typing.choice", conceptID: "script-typing-cyrillic", kind: .reveal,
                  prompt: "Choose the spelling written in Cyrillic.", choices: ["metro", "метро"], answers: ["метро"]),
            .init(id: "ru.typing", conceptID: "script-typing-cyrillic", kind: .typed,
                  prompt: "Type the Cyrillic word for the metro.", answers: ["метро"]),
            .init(id: "ru.loanwords.choice", conceptID: "script-loanwords-and-names", kind: .reveal,
                  prompt: "Choose the Russian word for ‘radio’.", choices: ["радио", "театр"], answers: ["радио"]),
            .init(id: "ru.loanwords", conceptID: "script-loanwords-and-names", kind: .typed,
                  prompt: "Type the Russian word for ‘radio’.", answers: ["радио"]),
            .init(id: "ru.spelling", conceptID: "alphabet-and-spelling-aloud", kind: .reveal,
                  prompt: "Choose the name of the letter М.", choices: ["эм", "эн"], answers: ["эм"]),
        ]
        let items = recognitionItems(group: group1, concept: familiarID, units: familiar)
            + recognitionItems(group: group2, concept: falseFriendsID, units: falseFriends)
            + recognitionItems(group: group3, concept: frequentID, units: frequent)
            + otherItems
        let conceptIDs = ["script-cyrillic-overview", familiarID, falseFriendsID, frequentID, "script-vowel-letter-pairs",
                          "script-hushing-letters", "script-signs-and-rare-letters", "script-yo-and-stress-marks", italicID,
                          "script-capitals-and-punctuation", "script-typing-cyrillic", "script-loanwords-and-names",
                          "alphabet-and-spelling-aloud"]
        return ScriptTeachingPack(targetCode: "ru", revision: revision, provenance: .synthetic,
                                  groups: [.init(id: group1, unitIDs: familiar.map(\.id)),
                                           .init(id: group2, unitIDs: falseFriends.map(\.id)),
                                           .init(id: group3, unitIDs: frequent.map(\.id))],
                                  concepts: conceptIDs.map { .init(id: $0, recognitionOnly: $0 == italicID) },
                                  items: items, milestone: .scriptConcepts)
    }()

    private static func sourceCue(_ targetCode: String, _ text: String) -> SourceTextCue {
        SourceTextCue(reference: .init(targetLanguage: targetCode, itemId: "script-fixture-\(targetCode)",
                                      cueId: "\(targetCode)-cue-1", textRevision: revision, sourceLanguage: targetCode), text: text)
    }

    private static func word(_ id: String, in cue: SourceTextCue, text: String, lemma: String, gloss: String,
                             reading: String, morphemes: [String], milliseconds: Range<Int>) -> Word {
        guard let range = cue.text.range(of: text), let span = SourceTextSpan(range: range, in: cue) else {
            preconditionFailure("Script replay word is missing from its source cue")
        }
        return Word(id: id, span: span, lemma: lemma, gloss: gloss, reading: reading,
                    morphemes: morphemes, milliseconds: milliseconds)
    }

    private static let koreanCue: Cue = {
        let cue = sourceCue("ko", "아이가 우유를 마셔요.")
        return Cue(cue: cue, conceptID: "script-hangul-blocks", reading: "Aiga uyureul masyeoyo.",
                   gloss: "The child drinks milk.", milliseconds: 0..<2350, words: [
                    word("ko-cue-1-child", in: cue, text: "아이가", lemma: "아이", gloss: "child", reading: "aiga",
                         morphemes: ["아이", "가"], milliseconds: 120..<680),
                    word("ko-cue-1-milk", in: cue, text: "우유를", lemma: "우유", gloss: "milk", reading: "uyureul",
                         morphemes: ["우유", "를"], milliseconds: 760..<1390),
                    word("ko-cue-1-drink", in: cue, text: "마셔요", lemma: "마시다", gloss: "drink", reading: "masyeoyo",
                         morphemes: ["마시-", "-어요"], milliseconds: 1490..<2220),
                   ])
    }()

    private static let russianCue: Cue = {
        let cue = sourceCue("ru", "Мама дома.")
        return Cue(cue: cue, conceptID: "script-yo-and-stress-marks", reading: "Ма́ма до́ма.",
                   gloss: "Mum is at home.", milliseconds: 0..<1550, words: [
                    word("ru-cue-1-mum", in: cue, text: "Мама", lemma: "мама", gloss: "mum", reading: "ма́ма",
                         morphemes: ["мам-", "-а"], milliseconds: 100..<650),
                    word("ru-cue-1-home", in: cue, text: "дома", lemma: "дома", gloss: "at home", reading: "до́ма",
                         morphemes: ["дома"], milliseconds: 730..<1430),
                   ])
    }()
}
