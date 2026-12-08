# Rhymes & tales · Pilot 1: *Le Corbeau et le Renard* (La Fontaine, 1668)

**Output:** `10-rhyme-corbeau.mp4` (≈ 75–80 s after the independent editor pass, 1080×1920), posted to TikTok / Reels and, as a YouTube upload, written
into the app as an official Okiri item (Okiri Stories) through `publish/official.mjs`.
**Format:** rhyme (skill `social-rhyme`): hook (English narration) → the fable performed whole in French with a literal
English gloss under every line → what it really means → where it comes from → end card. Paper cut-out illustrations.
**Level:** B1 (17th-century verse: *passé simple* « tint », « jura »; « alléché », « ramage »).
**Standard:** standard European French; the text is the sourced text, verbatim, so its period spelling and
typography are kept (lower-case « corbeau », « renard » in this edition).

## Rights
| What | Source | Licence | Verdict |
|---|---|---|---|
| The text (18 lines) | Wikisource, *Fables*, Bernardin-Béchet, Paris, 1874, Livre I, fable II (p. 30-31): https://fr.wikisource.org/wiki/Fables_de_La_Fontaine_(%C3%A9d._1874)/Le_Corbeau_et_le_Renard | Public domain (La Fontaine died 1695); the Wikisource transcription is CC BY-SA 4.0, credited on the end card | ✅ Fetched in this session (rendered page, curl) and copied byte for byte into `text_source.text`. **Not written from memory.** |
| The performance | Our own: ElevenLabs voices (the account narrator recites, a second French voice speaks the fox) | ours | ✅ No commercial recording, no third-party audio. |
| Melody | none (recited, not sung) | n/a | ✅ |
| Music bed | `story-warm` (Komiku, CC0) | CC0 | ✅ |
| Cues | `riser.mp3`, `sting.mp3`, synthesised by `engine/sfx_synth.py` | ours | ✅ |
| Pictures | 15 generated paper cut-out scenes (animals, a forest, a blank book, a blank scroll) | generated, no real people, no readable text | ✅ |

`checks/gates/typespec.py` (rhyme) re-checks on every run that each performed line equals a source line, in order.

## Accuracy pass: the performed text and its literal gloss
Every line is the source text; the English is ours and goes through the two language reviews.

| # | French (source, verbatim) | Literal gloss (ours) | Verdict |
|---|---|---|---|
| 1 | Maître corbeau, sur un arbre perché, | Master crow, perched on a tree, | ✅ « Maître » as a mock title. |
| 2 | Tenait en son bec un fromage. | Held a cheese in his beak. | ✅ Word order normalised in English; meaning exact. |
| 3 | Maître renard, par l'odeur alléché, | Master fox, lured by the smell, | ✅ « alléché » = enticed, lured. |
| 4 | Lui tint à peu près ce langage : | Spoke to him more or less like this: | ✅ « tenir un langage » = to speak in a certain way; « tint » is passé simple of *tenir*. Fully literal "held him roughly this language" is not English. |
| 5 | Hé ! bonjour, monsieur du corbeau. | Hey! Good day, Mister Crow. | ✅ « monsieur du corbeau »: a mock-noble « du »; the gloss cannot carry it (noted, not on screen). |
| 6 | Que vous êtes joli ! que vous me semblez beau ! | How pretty you are! How handsome you seem to me! | ✅ |
| 7 | Sans mentir, si votre ramage | Honestly, if your song | ✅ « sans mentir » = without lying → "honestly"; « ramage » = birdsong (Wiktionary, Larousse). |
| 8 | Se rapporte à votre plumage, | Matches your feathers, | ✅ « se rapporter à » = to correspond to. |
| 9 | Vous êtes le phénix des hôtes de ces bois. | You are the phoenix of the dwellers of these woods. | ✅ Literal; « hôtes » here = inhabitants. |
| 10 | À ces mots le corbeau ne se sent pas de joie ; | At these words the crow is beside himself with joy; | ✅ « ne pas se sentir de joie » = to be overjoyed; literal "doesn't feel himself for joy" would mislead. |
| 11 | Et, pour montrer sa belle voix, | And, to show off his beautiful voice, | ✅ |
| 12 | Il ouvre un large bec, laisse tomber sa proie. | He opens his beak wide, lets his prey fall. | ✅ |
| 13 | Le renard s'en saisit, et dit : Mon bon monsieur, | The fox grabs it, and says: My good sir, | ✅ |
| 14 | Apprenez que tout flatteur | Learn that every flatterer | ✅ |
| 15 | Vit aux dépens de celui qui l'écoute : | Lives at the expense of the one who listens to him: | ✅ Key « aux dépens » + card. |
| 16 | Cette leçon vaut bien un fromage, sans doute. | This lesson is well worth a cheese, no doubt. | ✅ |
| 17 | Le corbeau, honteux et confus, | The crow, ashamed and embarrassed, | ✅ « confus » here = embarrassed, abashed; "confused" would be a false friend, so the gloss gives the meaning. |
| 18 | Jura, mais un peu tard, qu'on ne l'y prendrait plus. | Swore, but a little late, that he'd never be caught that way again. | ✅ « on ne l'y prendrait plus » = he would not be caught (at it) again. |

**Our own French on screen:** card « vivre **aux dépens** de quelqu'un » ✅ (standard idiom; « quelqu'un » placeholder) and
note « tout flatteur » ✅ (from line 14); number sub « Fables,
livre I » ✅ (the collection and the book; lower-case « livre » as a common noun); in-app title « Le Corbeau et le
Renard, de La Fontaine » ✅ (the work's title + « de » for the author, standard).
**Narration (English with French in « »):** none since the independent editor pass (the « Ramage » / « plumage » line
and its two chalk scribbles were cut; « ramage » is still glossed "song" under line 7).

## Facts (two independent sources each)
| Claim (as said) | Sources | Verdict |
|---|---|---|
| "Generations of French kids learned this fable by heart." | en.wikipedia "The Fox and the Crow (Aesop)" ("generations of French children commonly learned it by heart"); RTBF, "Pourquoi lit-on encore les Fables de La Fontaine à l'école ?" (the Fables learned at school, recitation as the classic exercise; names this fable) | ✅ (narrowed: "generations", not "every") |
| "La Fontaine published it in 1668." | fr.wikipedia "Le Corbeau et le Renard" (Book I, first published 1668); Larousse encyclopédie, *Fables* (« paraissent en 1668 ») | ✅ |
| On screen: « Fables, livre I » (second fable of Book I) | Wikisource 1874 edition (« Livre I », fable II); en.wikipedia "The Fox and the Crow (Aesop)" (I.2) | ✅ |
| "The story is older: the Latin poet Phaedrus told it, and it's among the fables credited to Aesop." | fr.wikipedia "Le Corbeau et le Renard" (sources: Ésope; Phèdre, I, 13); Larousse encyclopédie, *Fables* (La Fontaine drew on Ésope and Phèdre) | ✅ Hedged: "credited to Aesop" (the earliest surviving texts are 1st century CE; authorship by Aesop is not provable). |
| « ramage » = birdsong | fr.wiktionary "ramage" (« Chant des petits oiseaux »), Larousse « ramage » (« Chant de divers oiseaux ») | ✅ |

All pages above were fetched and read in this session (8 December 2026).

## Editor pass 1 (authoring session, before any credit)
Done by the authoring session as a second pass with the checklist (`social-engine` → "Editor pass"). The fresh-context
cold read it recommended is done: see "Independent editor pass" below. Draft → final: 81 → 58 words of our own (−28 %); the performed text is
never cut. Cut: "A crow, a fox, and a cheese." (the pictures say it); "The fox's trick is a rhyme: …" (cute framing,
replaced by what the two words mean); "as the second fable of his first book" (kept on screen only); "Roman poet" →
"Latin poet". No banned pattern, no dialogue run, the point at 0.35 s, the fable from ≈ 6 s (≈ 4 s after the independent pass).

## Independent editor pass (cold read, 8 December 2026)
A fresh-context editor read the script before this file, as a viewer scrolling TikTok, then applied the
`social-engine` checklist. **Our words: 58 → 38 (−34 %); the performed text is untouched (all 18 lines, verbatim).
The estimate goes from ≈ 87 s to ≈ 80 s (planning rates, end card included), and the fable now starts at ≈ 4 s
instead of ≈ 6 s.** The hook is still at 0.35 s.

| Line | Why | Now |
|---|---|---|
| t01 "Here it is, line by line." | A signpost that held the fable back by 2 s; the captions and glosses show it is line by line. | Cut. |
| t08 "« Ramage » is birdsong; « plumage », feathers." | It repeats the gloss viewers read under line 7 forty seconds earlier, and « ramage » is a rare literary word (not something to use this week). | Cut, with its two chalk scribbles. |
| t09 "Follow for more rhymes and tales." | A generic CTA. This same video is also the in-app item (Okiri Stories), where "follow" means nothing. | Cut. |
| t09 "…and it's among the fables credited to Aesop." | Wordy. | "…and it's credited to Aesop." (same hedge, same two sources) |

**Kept:** the hook "Generations of French kids learned this fable by heart." (plain, sourced, and it says why this
one); the one meaning line "When someone flatters you, ask what they want." (the format asks for one; it is concrete,
not a moral lecture); "La Fontaine published it in 1668." with the chalk year. No French changed: the card
(*vivre aux dépens de quelqu'un*, *tout flatteur*) and the in-app title are untouched. The pacing gate passes.

## Sensitivity
No violent or offensive content or origin (a fox tricks a crow out of a cheese). `sensitivity.origin_flag` false.

## Voice and visual plan (no credits spent)
- **Voice:** 9 takes, **901 characters ≈ 901 ElevenLabs credits** after the editor pass (was 1,025;
  `series_spec.py voice-plan`), one generation each (`generations_count: 1`): narrator Georges for the hook, meaning
  and origin (215 chars) and the recited lines (≈ 390 chars); Victor for the fox's lines (≈ 290 chars). No take has
  been recorded yet (the `rhyme-preview` workdir holds timing placeholders only), so nothing is reused or lost. Direct the performance with the text alone (punctuation,
  line breaks) and at most one tag such as `[storytelling]`; no tag inside a verse line, since the verbatim check
  strips tags but the voice reads them as direction. If a take comes out under the pacing floor, raise
  `voice_tempo` (≤ 1.15) rather than regenerating.
- **Pictures:** 15 generated paper cut-out scenes, prompts in `script.json` → `visuals` ≈ **11 Higgsfield credits**
  (0.75 each at 9:16, quoted in this session). Optional: one public-domain period illustration (Grandville 1838 or
  Doré 1868) from Wikimedia Commons to replace `g_book` (`wanted_archival`; not searched: Commons rate-limits this egress).
- **Estimated length:** ≈ 75–80 s (was ≈ 82 s from the planning-rate placeholder spec; ≈ 80 s by the pacing gate's
  estimate with the end card). The YouTube Short (the in-app item) is now allowed: the publisher caps a rhyme's Short
  at 90 s (`publish.platforms.youtube_shorts.max_duration_s_by_type.rhyme`; other types keep 60 s).

## Status
- Rights, verbatim text, facts, language (author's pass and a second cold pass), both editor passes (author's and independent): done.
- **Still required:** the two live language reviewers, the owner's review, voices, pictures, the render, then
  `checks/cli.py check … --video … --workdir …`.
