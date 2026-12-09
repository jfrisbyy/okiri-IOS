//
//  KidsGamesTests.swift
//  OkiriKidsTests
//
//  Round builders and game state: listen-and-tap options (count by band, distractors from other
//  categories, deterministic shuffle), memory match (faces by band, flip / match / mismatch,
//  evidence), sentence blocks (shuffle, check, hint), teach the fox, sing-along drop-outs, home hunt.
//

import Foundation
import Testing
@testable import OkiriKids

@MainActor
struct KidsGamesTests {
    private typealias F = KidsFixtures
    private let pool = [F.chat, F.chien, F.rouge, F.bleu, F.main, F.w1, F.w2, F.w3]

    // MARK: Listen and tap

    @Test func listenAndTapOptionCountsFollowTheBand() {
        for round in 0..<KidsTuning.earlyTwoOptionRounds {
            #expect(KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .early, roundIndex: round, seed: 1).options.count == 2)
        }
        #expect(KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .early, roundIndex: 3, seed: 1).options.count == 3)
        #expect(KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .middle, roundIndex: 0, seed: 1).options.count == 3)
        #expect(KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .older, roundIndex: 0, seed: 1).options.count == 4)
        #expect(KidsGames.listenAndTapRound(target: F.chat, pool: [F.chat, F.rouge], band: .older, roundIndex: 0, seed: 1)
            .options.count == 2, "capped by what the pack has")
    }

    @Test func listenAndTapHasTheTargetOnceAndDistractorsFromOtherCategories() {
        for seed in UInt64(0)..<20 {
            let r = KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .middle, roundIndex: 0, seed: seed)
            #expect(r.options.filter { $0.id == F.chat.id }.count == 1)
            #expect(r.options.filter { $0.id != F.chat.id }.allSatisfy { $0.category != "animals" },
                    "le chien (same category) is never needed while other categories have words")
            #expect(Set(r.options.map(\.id)).count == r.options.count)
        }
        let onlyAnimals = KidsGames.listenAndTapRound(target: F.chat, pool: [F.chat, F.chien], band: .early, roundIndex: 0, seed: 3)
        #expect(Set(onlyAnimals.options.map(\.id)) == [F.chat.id, F.chien.id], "same category when nothing else exists")
    }

    @Test func listenAndTapIsDeterministicAndShuffles() {
        let a = KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .older, roundIndex: 0, seed: 99)
        let b = KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .older, roundIndex: 0, seed: 99)
        #expect(a == b)
        let positions = Set((UInt64(0)..<30).map { s in
            KidsGames.listenAndTapRound(target: F.chat, pool: pool, band: .older, roundIndex: 0, seed: s)
                .options.firstIndex { $0.id == F.chat.id }!
        })
        #expect(positions.count > 1, "the target is not always in the same place")
    }

    @Test func listenAndTapAnswersMakeRecognitionEvidence() {
        let r = KidsGames.listenAndTapRound(target: F.rouge, pool: pool, band: .middle, roundIndex: 0, seed: 5)
        let wrongId = r.options.first { $0.id != F.rouge.id }!.id
        #expect(r.isCorrect(F.rouge.id) && !r.isCorrect(wrongId))
        let right = r.evidence(tapped: F.rouge.id, day: F.today)
        #expect(right == KidsEvidence(wordId: F.rouge.id, kind: .recognition, correct: true, day: F.today, activity: .listenAndTap))
        #expect(!r.evidence(tapped: wrongId, day: F.today).correct)
    }

    @Test func listenAndTapRoundsFollowTheStep() {
        let step = AdventureStep(id: "s", kind: .listenAndTap, wordIds: [F.chat.id, F.rouge.id, "missing"], rhymeId: nil, sentenceId: nil)
        let rounds = KidsGames.listenAndTapRounds(step: step, pack: F.pack, band: .early, seed: 1)
        #expect(rounds.map(\.target.id) == [F.chat.id, F.rouge.id])
        #expect(rounds.allSatisfy { $0.options.allSatisfy { $0.minBand == .early } }, "distractors fit the band")
    }

    // MARK: Memory match

    @Test func memoryDeckFacesFollowTheBand() {
        let pre = KidsGames.memoryMatchDeck(words: pool, band: .early, seed: 1)
        #expect(pre.cards.count == 2 * KidsTuning.memoryMatchPairs(.early))
        #expect(Set(pre.cards.map(\.face)) == [.picture, .sound], "pre-readers match picture ↔ sound")
        let readers = KidsGames.memoryMatchDeck(words: pool, band: .older, seed: 1)
        #expect(readers.cards.count == 2 * KidsTuning.memoryMatchPairs(.older))
        #expect(Set(readers.cards.map(\.face)) == [.picture, .word])
        #expect(Set(readers.cards.map(\.id)) == Set(0..<readers.cards.count))
        for wordId in Set(readers.cards.map(\.wordId)) {
            #expect(readers.cards.filter { $0.wordId == wordId }.count == 2)
        }
        #expect(KidsGames.memoryMatchDeck(words: [F.chat, F.chat, F.rouge], band: .middle, seed: 1).cards.count == 4,
                "one pair per distinct word")
        #expect(pre == KidsGames.memoryMatchDeck(words: pool, band: .early, seed: 1))
    }

    @Test func memoryMatchFlipMatchAndMismatch() {
        var game = KidsGames.memoryMatchDeck(words: [F.chat, F.rouge], band: .middle, seed: 4)
        let chatCards = game.cards.filter { $0.wordId == F.chat.id }.map(\.id)
        let rougeCards = game.cards.filter { $0.wordId == F.rouge.id }.map(\.id)

        #expect(game.flip(cardId: chatCards[0]) == .flipped)
        #expect(game.flip(cardId: chatCards[0]) == .ignored, "an up card can't be flipped again")
        #expect(game.flip(cardId: rougeCards[0]) == .mismatch)
        #expect(game.cards.filter(\.isFaceUp).count == 2)
        game.turnBackMismatched()
        #expect(game.cards.filter(\.isFaceUp).isEmpty)

        #expect(game.flip(cardId: chatCards[0]) == .flipped)
        #expect(game.flip(cardId: chatCards[1]) == .matched(wordId: F.chat.id))
        #expect(game.flip(cardId: chatCards[1]) == .ignored)
        #expect(!game.isComplete)
        #expect(game.flip(cardId: rougeCards[0]) == .flipped)
        #expect(game.flip(cardId: rougeCards[1]) == .matched(wordId: F.rouge.id))
        #expect(game.isComplete)
        let ev = game.evidence(day: F.today)
        #expect(ev.count == 2 && ev.allSatisfy { $0.kind == .recognition && $0.activity == .memoryMatch })
        #expect(ev.allSatisfy { !$0.correct }, "both words were part of a miss first")
    }

    @Test func aCleanMatchIsCorrectEvidenceAndMismatchesTurnBackOnTheNextFlip() {
        var game = KidsGames.memoryMatchDeck(words: [F.chat, F.rouge, F.bleu], band: .middle, seed: 8)
        let ids = { (w: String) in game.cards.filter { $0.wordId == w }.map(\.id) }
        let chat = ids(F.chat.id), rouge = ids(F.rouge.id), bleu = ids(F.bleu.id)
        _ = game.flip(cardId: rouge[0])
        _ = game.flip(cardId: bleu[0])                     // mismatch rouge / bleu
        #expect(game.flip(cardId: chat[0]) == .flipped)    // turns the mismatch back first
        #expect(game.cards.filter(\.isFaceUp).map(\.id) == [chat[0]])
        #expect(game.flip(cardId: chat[1]) == .matched(wordId: F.chat.id))
        let ev = game.evidence(day: F.today)
        #expect(ev == [KidsEvidence(wordId: F.chat.id, kind: .recognition, correct: true, day: F.today, activity: .memoryMatch)])
    }

    // MARK: Sentence blocks

    @Test func sentenceBlocksShuffleCheckAndHint() {
        var game = KidsGames.sentenceBlocks(KidsFixtures.s1, seed: 3)
        #expect(game.tray.map(\.text) != KidsFixtures.s1.blocks, "never handed out already solved")
        #expect(game.tray.map(\.text).sorted() == KidsFixtures.s1.blocks.sorted())
        #expect(game.check() == .incomplete)

        // Wrong first block.
        let wrong = game.tray.first { $0.text != "b1" }!
        game.place(blockId: wrong.id)
        #expect(game.check() == .tryAgain(firstWrongIndex: 0))
        game.remove(blockId: wrong.id)
        #expect(game.placed.isEmpty && game.tray.count == 3)

        // Hint: first block.
        game.hintFirstBlock()
        #expect(game.usedHint && game.placed.map(\.text) == ["b1"])
        #expect(game.check() == .incomplete)
        for text in ["b2", "b3 ?"] { game.place(blockId: game.tray.first { $0.text == text }!.id) }
        #expect(game.check() == .correct)
        #expect(game.placedText == "b1 b2 b3 ?")
        #expect(KidsGames.sentenceBlocks(KidsFixtures.s1, seed: 3).tray == KidsGames.sentenceBlocks(KidsFixtures.s1, seed: 3).tray)
    }

    @Test func hintClearsAWrongRow() {
        var game = KidsGames.sentenceBlocks(KidsFixtures.s2, seed: 1)
        game.place(blockId: game.tray.first { $0.text == "c2" }!.id)
        game.hintFirstBlock()
        #expect(game.placed.map(\.text) == ["c1"] && game.tray.map(\.text) == ["c2"])
        game.place(blockId: game.tray[0].id)
        #expect(game.check() == .correct)
    }

    // MARK: Teach the fox

    @Test func teachTheFoxTapsAndSpeech() {
        let round = KidsGames.teachTheFox(word: F.chat, pool: pool, band: .early, seed: 2)
        #expect(round.options.count == 2 && round.options.contains(F.chat))
        #expect(KidsGames.teachTheFox(word: F.chat, pool: pool, band: .older, seed: 2).options.count == 3)
        #expect(round.isCorrect(tapped: F.chat.id))
        let tap = round.evidence(tapped: F.chat.id, day: F.today)
        #expect(tap.kind == .recall && tap.correct && tap.activity == .teachTheFox)
        #expect(round.answer(transcripts: ["chat"]) == .match)
        #expect(round.answer(transcripts: ["banana"]) == .noMatch)
        #expect(round.evidence(spoken: .close, day: F.today).correct == false, "close is kind words, not proof")
        #expect(round == KidsGames.teachTheFox(word: F.chat, pool: pool, band: .early, seed: 2))
    }

    @Test func listenAndRepeatEvidenceIsRecall() {
        let e = KidsGames.listenAndRepeatEvidence(word: F.bleu, result: .match, day: F.today)
        #expect(e == KidsEvidence(wordId: F.bleu.id, kind: .recall, correct: true, day: F.today, activity: .listenAndRepeat))
    }

    // MARK: Sing-along

    @Test func singAlongDropsAKeyWordFromALine() throws {
        let round = try #require(KidsGames.singAlong(rhyme: F.song, pack: F.pack, seed: 1))
        let line = F.song.lines[round.lineIndex].text
        #expect(round.before + round.missing + round.after == line, "the line is rebuilt exactly")
        #expect(round.keyWordId == "w1" || round.keyWordId == F.rouge.id)
        #expect(round.options.contains(round.missing))
        #expect(Set(round.options).count == round.options.count)
        #expect(round.isCorrect(tapped: round.missing))
        #expect(round.answer(transcripts: [round.missing], word: F.pack.word(id: round.keyWordId)) == .match)
        let ev = round.evidence(correct: true, day: F.today)
        #expect(ev.activity == .singAlong && !ev.activity.isProof, "singing never proves a word")
        #expect(KidsGames.singAlong(rhyme: F.song, pack: F.pack, seed: 1) == round)
        let seen = Set((UInt64(0)..<20).compactMap { KidsGames.singAlong(rhyme: F.song, pack: F.pack, seed: $0)?.keyWordId })
        #expect(seen == ["w1", F.rouge.id], "the seed picks among every key word that appears")
    }

    @Test func singAlongMatchesWholeWordsOnly() {
        var rhyme = F.song
        rhyme.lines = [KidsLine(text: "w12 xw1", english: nil, start: nil, end: nil)]
        rhyme.keyWords = ["w1"]
        #expect(KidsGames.singAlong(rhyme: rhyme, pack: F.pack, seed: 1) == nil)
        #expect(KidsGames.wholeWordRange(of: "Rouge", in: "un ROUGE.") != nil)
        #expect(KidsGames.wholeWordRange(of: "chat", in: "chaton") == nil)
    }

    // MARK: Home hunt

    @Test func homeHuntOnlyForColourWords() throws {
        let prompt = try #require(KidsGames.homeHunt(word: F.rouge))
        #expect(prompt.target == "rouge" && prompt.english == "red" && prompt.wordId == F.rouge.id)
        #expect(KidsGames.homeHunt(word: F.chat) == nil)
        let found = prompt.foundEvidence(day: F.today)
        #expect(found.correct && !found.activity.isProof, "home hunt is practice, not proof")
    }

    @Test func gamesHaveNoTimersLivesOrCoins() {
        // The tuning has no such constants and the game state carries none; this guards the names.
        let names = [String(describing: MemoryMatchGame.self), String(describing: SentenceBlocksGame.self)]
        #expect(names.allSatisfy { !$0.lowercased().contains("timer") })
        let mirror = Mirror(reflecting: KidsGames.memoryMatchDeck(words: pool, band: .early, seed: 1))
        let labels = mirror.children.compactMap(\.label).map { $0.lowercased() }
        #expect(!labels.contains { $0.contains("time") || $0.contains("lives") || $0.contains("coin") || $0.contains("score") })
    }
}
