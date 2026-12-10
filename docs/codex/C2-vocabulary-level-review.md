# C2 vocabulary-level review: de, it, pt-BR, nl, sv, pl, tr, id

Codex integration session, 9 December 2026. This closes the screen that Codex left open for eight of the nine
Foundation packs (`C2-REPORT.md`, "Open acceptance item"): every target-language word of every lesson was compared
with the lesson's level band, using the C1 lexicons, and every word outside its band now has a recorded decision.
**No pack text was changed.** 1,941 words are flagged and stay flagged; a rewrite is drafted for each, unapplied.

## What was compared

- **Band rule** (C2's own): an A1 lesson may use lemmas ranked 1–1,000, an A2 lesson 1–2,000, plus the words the
  lesson itself teaches and proper names.
- **Lexicons:** rebuilt from C1's pinned sources on this tree (`build_lexicon.py`, every input SHA-256 checked).
  The frequency screen gives exactly the counts in `C2-final-verification.md` for all eight languages.
- **Text screened:** teaching examples and contrasts, item headwords and example sentences, probe examples
  (`content/foundation/tools/audit_frequency.py`). Each word counts once per lesson.
- **Cases:** every (lesson, word) pair with no reading inside the band, or with readings on both sides of it,
  or missing from the lexicon: 7,783 pairs.

## Result

One row per pair is in `content/foundation/reviews/<code>-context-review.tsv`, in the format of the Spanish
register (`es-context-review.tsv`). No rank numbers are in the registers: the ranked lists stay out of git.

| Language | Pairs reviewed | T: taught by the lesson | N: name | B: in band in context | X: flagged, open | X by screen flag (above / not in lexicon / mixed) | Records with a drafted rewrite |
|---|---:|---:|---:|---:|---:|---|---:|
| de | 1,093 | 301 | 85 | 433 | 274 | 216 / 56 / 2 | 382 |
| it | 738 | 268 | 122 | 98 | 250 | 230 / 7 / 13 | 320 |
| pt-BR | 906 | 264 | 70 | 368 | 204 | 155 / 40 / 9 | 237 |
| nl | 862 | 319 | 51 | 238 | 254 | 189 / 59 / 6 | 343 |
| sv | 1,004 | 313 | 50 | 292 | 349 | 333 / 11 / 5 | 430 |
| pl | 1,322 | 382 | 96 | 593 | 251 | 229 / 12 / 10 | 273 |
| tr | 1,037 | 259 | 90 | 523 | 165 | 107 / 56 / 2 | 182 |
| id | 821 | 303 | 117 | 207 | 194 | 99 / 95 / 0 | 254 |
| **Total** | **7,783** | **2,409** | **681** | **2,752** | **1,941** | | **2,421** |

- **T:** the word, form, spelling or sound is what the lesson teaches (a vocabulary lesson's own topic words, the
  tested inflection, the sound being practised).
- **N:** a person, place, brand or title.
- **B:** the reviewer identified the lemma the sentence uses and that lemma is inside the band. This is the
  reviewer's reading of the sentence, marked `[I]` in the reason, as in the Spanish register.
- **X:** an incidental word outside the band (or absent from the lexicon and not resolvable to an in-band lemma).
  Not fixed. The reason column says which rewrite was drafted.

**The vocabulary gate is therefore not closed for any of the eight.** Spanish remains the only pack with no open
row. The validators still pass for all 18 language and level pairs. This review left the eight packs
byte-identical to Codex's delivery (the SHA-256 values in `C2-final-verification.md`); the only later changes
are the Q3 corrections (`docs/codex/Q3-corrections.md` on `claude/p24-codex-qa`): one Dutch rule, two Dutch
items, one Spanish and one Italian probe stem, and the probe `mode` key. None of them touches a screened
sentence except `nl` `alphabet-and-spelling-aloud.9` and `r-variants.p3`.

## Why the rewrites were drafted but not applied

Sixteen Sonnet reviewers (one per language and level) decided every pair and, where they judged a word incidental,
rewrote the sentence with an in-band word through a script that re-ran the validator. I read their reports and
reverted all of it, for three reasons:

1. **Many rewrites remove what the lesson teaches.** Examples from the reports: a German colours lesson where
   "Tomate" became "Auto" and "Banane" became "Haus"; a Dutch sound lesson on g and ch where "regen" became
   "auto"; Dutch vowel minimal pairs replaced by other words; an Italian lesson where "caffè" became "città" by
   substring replacement across the whole lesson; a Swedish placement-verbs lesson (stå, ligga, sitta) where
   the objects were swapped for other nouns; an Indonesian probe whose answer still says "Excuse me" after "Permisi" became "Maaf".
2. **The lexicons misjudge everyday words.** The tables are subtitle or social-media counts joined to a treebank.
   German "müde", "regnen", "Kleid" and "Oma" are missing; Italian "treno", "caffè", "pane" and "gatto", Dutch
   "fiets" and "brood", Swedish "nyckel", "jacka" and "äpple" rank outside the first 1,000. Replacing them makes
   the packs poorer (the same few nouns everywhere), not easier. For Swedish the table is from Twitter.
3. **Each change needs the two checks the Spanish review had** (a linguistic and a pedagogy read of the new
   sentence). One reviewer per change, with no second read, is below the standard the nine packs were written to.

The drafts are kept, in order, in `content/foundation/reviews/<code>-proposed-rewrites.jsonl` (9,239 field
patches on 2,421 records). Replayed in order on the delivered packs they reproduce the reviewers' rewritten
packs exactly, and those passed the structural validator. To take one after review:

```sh
python3 content/foundation/tools/apply_review_patches.py de content/foundation/reviews/de-proposed-rewrites.jsonl \
    --only kein-vs-nicht.2
```

## What the open rows need

- **A decision on the rule** (owner, or the languages lead): either the band is a screen that finds candidates
  for review, as C2 used it for Spanish, or it is a hard gate. As a hard gate with these tables it would remove
  ordinary beginner vocabulary. A workable middle: treat a word that is absent from the lexicon, or that a
  second frequency source places in band, as cleared; rewrite only words both sources place outside.
- **Then a reviewed pass** over the X rows per language, taking or rejecting each drafted rewrite with two reads.
  The X rows in vocabulary and pronunciation lessons are the ones most likely to be wrongly flagged.
- **Judgement calls worth a second look** (from the reviewers' reports): Indonesian A2 marks words taught in an
  A1 lesson but missing from the lexicon (nggak, udah, ayo, permisi, sarapan, payung, kemarin) as B; Turkish
  marks several verbs as B through a same-spelling noun entry (iç, bin, ye, yüz); Italian marks the participles
  aperto/aperta as B through "aprire"; Portuguese marks "comigo" as B through its parts.

## How it was run

```sh
python3 backend/tools/lexicon/prefetch_sources.py <cache> de          # curl into a digest-named cache
python3 -I backend/tools/lexicon/build_lexicon.py de --out <scratch>/lex/de --dry-run --source-cache <cache>
python3 -B content/foundation/tools/audit_frequency.py content/foundation/de.json <scratch>/lex/de \
    --cases <scratch>/de-cases.tsv --include-mixed
python3 ios/tools/validate_language_content.py content/foundation/de.json --lang de --level A1 --full
```

All reviewers were AI (Claude Sonnet), one pass each, with the C1 tables for lookups. No native speaker and no
learner saw any of it.
