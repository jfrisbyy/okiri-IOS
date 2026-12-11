//
//  KidsTuning.swift
//  OkiriKids
//
//  Every constant the Kids engine uses, in one place (docs/okiri-kids-v1-build.md §3): adventure
//  lengths and recipes per band, new-word caps, game sizes, the mastery rule, daily limits
//  (15 / 20 / 25 minutes), the parental gate and PIN settings, speech leniency, rewards and retention.
//  Nothing else in Engine/ hard-codes a number that a designer might want to change.
//
//  The rules behind the numbers (docs/okiri-kids-spec.md §5): bounded sessions of 6–10 steps, no
//  timers / lives / coins in games, proof needs two distinct days, no streaks.
//

import Foundation

nonisolated enum KidsTuning {

    // MARK: - Content packs

    /// The pack schema this engine reads. A newer pack is refused rather than half-read.
    static let supportedSchemaVersion = 1
    /// Kinds a `KidsRhyme` may have.
    static let rhymeKinds: Set<String> = ["song", "rhyme", "tale"]
    /// Rhyme kinds the sing-along uses; tales are for the story step.
    static let singAlongKinds: Set<String> = ["song", "rhyme"]
    static let storyKind = "tale"
    /// The category home hunt draws from ("Find something red!").
    static let homeHuntCategory = "colors"

    // MARK: - Today's adventure (spec §5.4)

    /// Steps in Today's adventure, then the fox sleeps. Always inside 6...10 (build §1 rule 5).
    static func adventureLength(_ band: KidsAgeBand) -> Int {
        switch band {
        case .early: return 6
        case .middle: return 8
        case .older: return 10
        }
    }

    static let adventureLengthRange = 6...10

    /// The step plan per band, before parent controls and content apply. `listenAndRepeat` slots are
    /// dropped (replaced by `micOffReplacement`) when the microphone is off; a step that the pack
    /// cannot fill falls back through `fallback(for:)`.
    static func recipe(_ band: KidsAgeBand) -> [KidsActivityKind] {
        switch band {
        case .early:
            return [.listenAndTap, .singAlong, .guidedTalk, .teachTheFox, .listenAndRepeat, .homeHunt]
        case .middle:
            return [.listenAndTap, .guidedTalk, .singAlong, .teachTheFox, .sentenceBlocks,
                    .listenAndRepeat, .homeHunt, .story]
        case .older:
            return [.listenAndTap, .sentenceBlocks, .memoryMatch, .singAlong, .teachTheFox,
                    .listenAndRepeat, .sentenceBlocks, .story, .guidedTalk, .teachTheFox]
        }
    }

    /// Guided talk's slot becomes this when a parent has guided talk off (`KidsControls.guidedTalkAllowed`)
    /// or the pack is too small for it: the game it took the place of.
    static let guidedTalkReplacement: KidsActivityKind = .memoryMatch

    /// What a `listenAndRepeat` slot becomes when the parent has the microphone off.
    static func micOffReplacement(_ band: KidsAgeBand) -> KidsActivityKind {
        band == .early ? .listenAndTap : .teachTheFox
    }

    /// Games each band may ever see (4–6 is audio and pictures only).
    static func allowedActivities(_ band: KidsAgeBand) -> Set<KidsActivityKind> {
        switch band {
        case .early:
            return [.listenAndTap, .memoryMatch, .singAlong, .teachTheFox, .homeHunt, .listenAndRepeat,
                    .colouring, .simonSays, .guidedTalk]
        case .middle:
            return Set(KidsActivityKind.allCases)
        case .older:
            return Set(KidsActivityKind.allCases).subtracting(youngerOnlyActivities)
        }
    }

    /// Games only for 4–6 and 7–9 (spec §5.5).
    static let youngerOnlyActivities: Set<KidsActivityKind> = [.colouring, .simonSays]

    /// When the pack has nothing for a step (no fitting tale, sentence, colour word, rhyme).
    static func fallback(for kind: KidsActivityKind) -> KidsActivityKind {
        switch kind {
        case .singAlong, .story, .listenAndRepeat: return .listenAndTap
        case .sentenceBlocks, .homeHunt: return .teachTheFox
        case .colouring, .simonSays: return .homeHunt
        case .guidedTalk: return guidedTalkReplacement
        case .listenAndTap, .memoryMatch, .teachTheFox: return .memoryMatch
        }
    }

    /// Words one adventure works on (due words first, then filled from the rest of the pack).
    static func adventureWordCount(_ band: KidsAgeBand) -> Int {
        switch band {
        case .early: return 4
        case .middle: return 5
        case .older: return 6
        }
    }

    /// New words introduced in one adventure, at most.
    static func newWordsPerAdventure(_ band: KidsAgeBand) -> Int {
        switch band {
        case .early: return 2
        case .middle: return 3
        case .older: return 4
        }
    }

    /// Target words per listen-and-tap / listen-and-repeat step (one round per word).
    static func roundsPerStep(_ band: KidsAgeBand) -> Int {
        switch band {
        case .early: return 3
        case .middle: return 3
        case .older: return 4
        }
    }

    // MARK: - Games (spec §5.5) — never timers, lives or coins

    /// Listen-and-tap rounds for 4–6 with only two pictures, before going to three.
    static let earlyTwoOptionRounds = 3

    /// Pictures shown in a listen-and-tap round (target included), before capping by the pack.
    static func listenAndTapOptions(_ band: KidsAgeBand, roundIndex: Int) -> Int {
        switch band {
        case .early: return roundIndex < earlyTwoOptionRounds ? 2 : 3
        case .middle: return 3
        case .older: return 4
        }
    }

    /// Pairs in a memory-match deck.
    static func memoryMatchPairs(_ band: KidsAgeBand) -> Int {
        switch band {
        case .early: return 3
        case .middle: return 4
        case .older: return 5
        }
    }

    /// Choices the fox offers in teach-the-fox and in a sing-along drop-out (answer included).
    static func teachTheFoxOptions(_ band: KidsAgeBand) -> Int {
        band == .early ? 2 : 3
    }

    static let singAlongOptions = 3

    /// What kind of proof a correct answer in each game is (spec §5.5: recognition = picked it,
    /// recall = said or built it). Teach-the-fox goes picture → word, the production direction, so a
    /// tap there counts as recall; that is how a child with the microphone off can prove a word.
    static func evidenceKind(for activity: KidsActivityKind) -> KidsEvidenceKind {
        switch activity {
        case .listenAndTap, .memoryMatch, .singAlong, .homeHunt, .story, .colouring, .simonSays, .guidedTalk: return .recognition
        case .teachTheFox, .listenAndRepeat, .sentenceBlocks: return .recall
        }
    }

    // MARK: - Guided talk (spec §3.1) — a fixed script, no free text, no model on the device

    /// Questions the fox asks in one guided talk (one picture answer each).
    static func guidedTalkTurns(_ band: KidsAgeBand) -> Int {
        band == .early ? 3 : 4
    }

    /// Picture answers offered per question.
    static func guidedTalkOptions(_ band: KidsAgeBand) -> Int {
        band == .early ? 2 : 3
    }

    /// The scripted question lines, used in turn ("talk.q.1", "talk.q.2", …); every pack must have them.
    static let guidedTalkQuestionLines = ["talk.q.1", "talk.q.2", "talk.q.3", "talk.q.4"]

    // MARK: - The practice slot: home hunt, Simon says, colouring (practice, not proof)

    /// The recipe's practice slot. On each day it becomes one game of `practiceRotation`, in turn by
    /// the day's number (days since 1970-01-01), so a child meets all three over three days. Lengths
    /// and every other slot stay as they are; a game the pack can't fill falls back (`fallback`).
    static let practiceSlot: KidsActivityKind = .homeHunt
    static let practiceRotation: [KidsActivityKind] = [.homeHunt, .simonSays, .colouring]

    // MARK: - Colouring pages (spec §5.5) — stays on the device

    /// The category colouring takes its palette from (the same colour words as home hunt).
    static let colouringPaletteCategory = "colors"

    /// Colours in the palette (fewer when the pack has fewer). A page needs at least `colouringMinPalette`.
    static func colouringPaletteSize(_ band: KidsAgeBand) -> Int {
        band == .early ? 5 : 6
    }

    static let colouringMinPalette = 3

    /// What each colour word paints with, keyed by its English meaning (lowercased, any "(…)" note
    /// dropped). A colour word whose meaning isn't here never joins the palette.
    static let colouringSwatches: [String: KidsRGB] = [
        "red": KidsRGB(0.93, 0.33, 0.31),
        "blue": KidsRGB(0.29, 0.53, 0.89),
        "light blue": KidsRGB(0.62, 0.82, 0.96),
        "green": KidsRGB(0.40, 0.73, 0.38),
        "yellow": KidsRGB(1.00, 0.84, 0.25),
        "orange": KidsRGB(0.98, 0.60, 0.22),
        "pink": KidsRGB(0.98, 0.62, 0.76),
        "purple": KidsRGB(0.62, 0.45, 0.82),
        "brown": KidsRGB(0.60, 0.42, 0.28),
        "black": KidsRGB(0.20, 0.20, 0.22),
        "white": KidsRGB(1.00, 1.00, 1.00),
        "grey": KidsRGB(0.62, 0.63, 0.66),
    ]

    // MARK: - Simon says (spec §5.5) — no elimination, no lives, no timers

    /// Rounds in one Simon says step (fewer when the pack has fewer commands / body words).
    static func simonSaysRounds(_ band: KidsAgeBand) -> Int {
        band == .early ? 4 : 5
    }

    /// Pictures shown per round: 1 means "do it, then tap Done!" (or the picture); 2+ means "tap the
    /// one you touched" (a wrong tap only gets a giggle and the next round).
    static func simonSaysPictures(_ band: KidsAgeBand) -> Int {
        band == .early ? 1 : 2
    }

    /// The category the body-word fallback uses when a pack has no commands.
    static let simonSaysBodyCategory = "body"
    /// Body words a child can't touch on themselves (matched on the English meaning).
    static let simonSaysSkippedMeanings: Set<String> = ["beard"]

    // MARK: - Mastery (spec §5.5: "two days, recognition plus recall")

    /// Correct proof answers must span at least this many distinct days.
    static let masteryProofMinDays = 2
    /// Evidence rows kept per word per child (oldest dropped first; a proven word stays proven).
    static let evidenceKeptPerWord = 20

    // MARK: - Speech (spec §5.8) — lenient, never a score

    /// Edit distance accepted as a match / as "close" for an expected answer of `length` letters.
    static func speechTolerance(length: Int) -> (match: Int, close: Int) {
        switch length {
        case ..<4: return (0, 1)
        case 4...6: return (1, 2)
        case 7...10: return (2, 3)
        default: return (3, 5)
        }
    }

    /// Leading articles the matcher ignores ("le chat" ≈ "chat"), after apostrophes become spaces.
    static let speechDroppedArticles: Set<String> = ["le", "la", "les", "l", "un", "une", "des"]

    // MARK: - Time limits (spec §5.9)

    static func defaultDailyMinutes(_ band: KidsAgeBand) -> Int {
        switch band {
        case .early: return 15
        case .middle: return 20
        case .older: return 25
        }
    }

    static let dailyMinutesRange = 5...60
    static let defaultExtraPlayMinutes = 10
    /// Quiet hours a new profile starts with (the parent can turn them off).
    static let defaultQuietStart = (hour: 20, minute: 0)
    static let defaultQuietEnd = (hour: 7, minute: 0)

    // MARK: - Parental gate and PIN

    static let gateMaxFailures = 3
    static let gateLockoutSeconds: TimeInterval = 60
    /// Every gate answer has at least this many digits, so a small child can't guess it.
    static let gateMinAnswer = 10
    static let gateMaxAnswer = 99
    static let pinLength = 4
    static let pinSaltBytes = 16
    /// SHA-256 rounds over salt + PIN. A 4-digit PIN is never strong; the rounds only slow a copy.
    static let pinHashRounds = 1_000

    // MARK: - Rewards (spec §5.6) — no streaks, no loss

    static let daysInWeekRow = 7
    /// Played days remembered (enough for this week's row).
    static let playedDaysKept = 14
    static let stickerArt = ["⭐️", "🌈", "🎈", "🌻", "🐞", "🍓", "🚂", "🪁", "🌙", "🐳", "🍀", "🎵"]

    // MARK: - Learn together (spec §5.7) — nothing is ever recorded about the grown-up

    /// Games that turn into two-player turns ("Your turn!" / "Grown-up's turn!") in learn-together.
    static let twoPlayerActivities: Set<KidsActivityKind> = [.listenAndTap, .memoryMatch, .teachTheFox]
    /// "Use these at home today" words shown to heritage families at the end of the adventure.
    static let homeWordsCount = 3
    /// Learn-together starts remembered per child, for "played together N times this week" (counts only).
    static let togetherStartsKept = 30

    // MARK: - Family, retention and the parent summary

    static let maxProfiles = 5
    /// Per-day minutes are kept this long, then dropped (privacy retention).
    static let minutesRetentionDays = 90
    static let summaryDays = 7

    // MARK: - Parent sync (spec §5.9; the `kids` function, backend KIDS_CONFIG). Parent-only; off until a parent signs in.

    /// The parent notice version `create_profile` records (KIDS_PARENT_NOTICE_VERSION on the backend).
    static let parentNoticeVersion = 1
    /// Pairing codes as the backend makes them (KIDS_CONFIG.pairing): 8 letters from an unambiguous alphabet.
    static let pairingCodeLength = 8
    static let pairingCodeAlphabet = "ABCDEFGHJKMNPQRSTUVWXYZ23456789"
    /// The one-time sign-in code the parent gets by email.
    static let parentEmailCodeLength = 6
    /// Two syncs are never closer than this unless a parent asks ("Sync now").
    static let syncMinInterval: TimeInterval = 15 * 60
    /// Days of counts one progress post carries (KIDS_CONFIG.progress.maxDaysPerPost; the backend keeps the larger value).
    static let syncProgressDays = 14
    /// A cached weekly pack is dropped when it has been this long since the device last synced, whatever its lease says.
    static let packCacheMaxAgeDays = 7
    /// A parent session is refreshed when it has less than this long to live.
    static let sessionRefreshLead: TimeInterval = 120
    /// Request timeout for every call to our backend.
    static let syncRequestTimeout: TimeInterval = 20
    /// Pack files larger than this are refused (KIDS_CONFIG.packs.maxBytes).
    static let packMaxBytes = 4_000_000
}
