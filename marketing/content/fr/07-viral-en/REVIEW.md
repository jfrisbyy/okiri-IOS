# 07 · Viral moment, English source → French: "Ain't nobody got time for that"

**Mode:** English source, French adaptation (`source_language: "en"`). The clip plays with English captions as the main line. The French version is revealed big in chalk, and the narrator explains why a French speaker would say it that way.

**Clip:** KFOR News Channel 4 (Oklahoma City), April 2012. Kimberly "Sweet Brown" Wilkins after escaping an apartment fire. Dailymotion re-upload x85q6da ("Ain't Nobody Got Time for That!-Original"), 15.0–27.0 s. The lower third with her name is cropped out; the station is credited on screen and in the end card.

## Flow
1. The clip plays (12 s) with English captions only. The last line, "Ain't nobody got time for that.", is the key line.
2. A tap on the key line opens a card: "In French?"
3. Chalk swap: « Personne n'a le temps pour ça » (word for word) is struck through, and « J'ai pas que ça à faire ! » is written in orange.
4. Card "Literally": "I don't only have that to do" = "I've got better things to do".
5. Card row: « je n'ai pas » → « j'ai pas » (the dropped « ne »).
6. « J'ai pas que ça à faire ! » is written big in chalk.
7. Replay of the line, with « ≈ J'ai pas que ça à faire ! » under the English.

## Source line (English, what she says)
| Line | Clip time | Check |
|---|---|---|
| Then I ran out. | 15.1–16.6 | faster-whisper large-v3 (en); matches the widely quoted transcript |
| I didn't grab no shoes or nothing, Jesus. | 16.6–18.9 | same |
| I ran for my life. | 19.1–21.2 | same; Wikipedia quotes "Ran for my life" |
| And then the smoke got me. | 21.3–23.2 | same |
| I got bronchitis. | 23.2–24.6 | same |
| Ain't nobody got time for that. | 25.3–26.8 | same; the title of the Wikipedia article and of every write-up |

## Facts
| Claim | Sources |
|---|---|
| Sweet Brown (Kimberly Wilkins), interviewed by KFOR-TV, Oklahoma City, after an apartment fire, in April 2012 | en.wikipedia.org/wiki/Sweet_Brown (aired 8 April 2012, KFOR-TV); wptv.com "Oklahoma woman gives instantly viral TV interview after escaping apartment fire"; thenextweb.com, 16 April 2012 |

## Accuracy pass (second, independent read, as a native French teacher would mark it)
| French | Where it comes from | Verdict |
|---|---|---|
| « Personne n'a le temps pour ça » | ours: the word-for-word rendering | Correct French, and a faithful literal translation. We claim only that it "sounds like a subtitle, not like someone who's fed up". That is true: as an exasperated reaction it is not what people say. We do not call it wrong; the narration says "It's correct…". |
| « J'ai pas que ça à faire ! » | ours: the natural adaptation | The idiomatic, everyday exasperated line: "I've got better things to do". Standard European French, informal register with « ne » dropped, which matches her very informal "ain't". Correct punctuation with a space before « ! ». |
| Literal gloss "I don't only have that to do" | ours | Correct: « ne … que » = only. « Je n'ai pas que ça à faire » = I don't have only that to do. |
| Gloss "I've got better things to do" | ours | Correct meaning in context. |
| « je n'ai pas » → « j'ai pas » | ours | Correct: the standard form keeps « ne »; everyday speech drops it. |
| Claim: "the missing « ne » keeps it casual, a bit like her ain't" | ours | Hedged ("a bit like"). Dropping « ne » is a marker of informal spoken French, and "ain't" is non-standard, informal English. The analogy is about register only, which is accurate. |
| Replay sub-line « ≈ J'ai pas que ça à faire ! » | ours | Marked "≈": an adaptation, not a translation. |

**Removed while writing:** an absolute claim that nobody ever says « Personne n'a le temps pour ça ». It is now "it sounds like a subtitle".

**Pronunciation check:** see the narration transcript in the render workdir (`voice.transcript.json`). The recogniser should read back « Personne n'a le temps pour ça », « J'ai pas que ça à faire » and « ne ».

## Narration (as generated, eleven_v4, voice Georges, one take)
> [curious] How would a French person say that? Word for word: « Personne n'a le temps pour ça ». It's correct… but it sounds like a subtitle, not like someone who's fed up. What you'd actually hear is: « J'ai pas que ça à faire ! » Literally, I don't only have that to do. In other words: I've got better things to do. And the missing « ne » keeps it casual, a bit like her ain't. [chuckles] So next time something's a hassle: « J'ai pas que ça à faire ! »

The first sentence is in the take but not used in the cut: the tap card already asks "In French?".

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | How do you say “ain't nobody got time” in **French**? | ✅ The English line is the clip line; the answer is voice 3. No new French. |
| hooks.bold_claim | Word for word sounds **wrong**. Here's the real French | ✅ Voice 1–3 say the word-for-word line sounds like a subtitle. "wrong" is softened on screen by the video's own hedge ("It's correct… but"). Kept: it is a claim about naturalness, not grammar. |
| ending_question | What do **you** say when you're fed up? | ✅ English only; invites viewers to answer, the video already gave the French. |
| caption | Ain't nobody got time for that → « J'ai pas que ça à faire ! » / Word for word, « Personne n'a le temps pour ça » sounds like a subtitle. What you'd actually hear: « J'ai pas que ça à faire ! » / #learnfrench #frenchlanguage #frenchlesson #spokenfrench | ✅ Both French lines are voice 1 and voice 3 verbatim. |
