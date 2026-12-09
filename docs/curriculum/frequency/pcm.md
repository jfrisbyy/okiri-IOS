# Nigerian Pidgin (pcm, Naijá): frequency vocabulary plan

```gate
language: pcm
primary_source: UD_Naija-NSC (NaijaSynCor spoken treebank, dir. Bernard Caron), pcm_nsc-ud-train, -dev and -test .conllu, text_orthographic tier
primary_url: https://github.com/UniversalDependencies/UD_Naija-NSC
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/master/LICENSE.txt
licence_checked: 2026-12-09 [V] (LICENSE.txt and README.md re-fetched, HTTP 200; CC BY-SA 4.0 legal code at https://creativecommons.org/licenses/by-sa/4.0/legalcode re-read, HTTP 200)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: n/a for ranking: Naija has no inflection, so ranks are of normalised forms (Okiri's own regex tokeniser and spelling fold table, Okiri code, no third-party licence); the UD LEMMA column (automatic, CC BY-SA 4.0) only seeds the fold table
version_pin: UD_Naija-NSC master commit 8877d801f1ad9e5e7eb52f509d83f25d6695c2e1 (git ls-remote, 9 December 2026); counts in the map and notes were made from that branch's files on 9 December 2026
written_by: session 8 migration agent, 9 December 2026, from the reviewed interim notes (`notes/pcm.md` old §4)
```

**Status.** `docs/languages/STANDARD.md` §2.4. Built on 9 December 2026 from the reviewed interim
frequency plan (old `notes/pcm.md` §4, reviewed by both AI reviewers: findings B12, B13, B14 and A2
applied) and `docs/languages/pcm.md` §2. It applies `docs/vocabulary-frequency-plan.md` (French) to
Naija: the most-used words surface first in lessons and in the feed (owner decision D4).

**Licence re-read today (9 December 2026)** [V]. `LICENSE.txt` at the licence URL reads in full:
"The treebank is licensed under the Creative Commons License Attribution-ShareAlike 4.0
International. The complete license text is available at:
http://creativecommons.org/licenses/by-sa/4.0/legalcode". The README metadata reads "License: CC BY-SA
4.0", "Genre: spoken", "Lemmas: automatic", "UPOS: manual native", "Data available since: UD v2.2",
and names the contributors (Caron, Bernard; Strickland, Emmett; Courtin, Marine; Gerdes, Kim;
Guillaume, Bruno; Kahane, Sylvain; Ajede, Chika Kennedy; Onwuegbuzia, Emeka; Tella, Samson). The CC
BY-SA 4.0 legal code, re-read at creativecommons.org, grants the right to "reproduce and Share the
Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material", has no
NonCommercial term (the word does not occur in it), requires an Adapter's licence "with the same
License Elements, this version or later, or a BY-SA Compatible License", and forbids applying
"Effective Technological Measures to, the Licensed Material if doing so restricts exercise of the
Licensed Rights by any recipient" [V]. The interim primary therefore clears the rule (allowed licence,
commercial use yes); it is kept.

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| UD_Naija-NSC (NaijaSynCor) | Spoken form frequencies with UPOS, deprel and automatic lemmas | Transcribed monologues and dialogues recorded in Nigerian cities | Full: 9,240 sentences, 101,090 orthographic words; train + dev: 8,268 sentences, 91,083 words, 4,391 form types, 3,816 lemma types [V computed] | CC BY-SA 4.0 [V today] | [V] | **primary** (ranks 1–2,000; spoken cross-check above) |
| FineWeb-2 `pcm_Latn` | Written web frequencies (counts only) | Common Crawl web pages; 1,209 documents, 621,984 words, of which 166 documents (133,844 words) pidginbible.com and about 51 spam documents [V-doc map, measured 8 Dec 2026] | ~0.6 M words | ODC-By 1.0 (dataset card front matter `license: odc-by`, body "Open Data Commons Attribution License (ODC-By) v1.0 … also subject to CommonCrawl's Terms of Use"); front matter `license: odc-by` [V FineWeb-2 card metadata, huggingface.co/api/datasets/HuggingFaceFW/fineweb-2, read 2026-12-09]; body quote [V-doc interim notes, card fetched 9 Dec 2026] | [V] | **companion** (ranks above ~2,000, de-Bibled and de-spammed; written column) |
| Okiri clip-pool corrected captions | Spoken feed frequencies | Okiri's own corrected captions | grows; primary once ~20 h exist | okiri-own | [V-doc `docs/languages/pcm.md` §2] | companion (later primary) |
| Common Voice `pcm` | Read-speech transcripts | 987 sentences, 13 validated hours, 60 speakers [V Common Voice stats API, commonvoice.mozilla.org/api/v1/stats/languages, read 2026-12-09] | small | CC0 [I] (licence page not readable; Mozilla Data Collective) | [I] licence | cross-check internal until the licence is re-read |
| Nigerian Pidgin ASR 1.0 | Read-speech transcripts | ASR dataset | — | CC BY 4.0 (`license: cc-by-4.0`) [V Nigerian Pidgin ASR 1.0 card metadata, huggingface.co/api/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0, read 2026-12-09] | [V] | cross-check internal (read speech, ASR) |
| BBC News Pidgin | Written news spelling and counts | bbc.com/pidgin | — | BBC terms (no licence to reuse text) [V-doc] | [V-doc] | cross-check internal (counts only, never text) |
| Naija Wikipedia | SNO-like spellings for the normaliser | pcm.wikipedia.org, 1,743 articles [V pcm.wikipedia.org siteinfo API, pcm.wikipedia.org/w/api.php, read 2026-12-09] | small | CC BY-SA [V-doc] | [V-doc] | cross-check internal; normaliser lexicon |
| APiCS 17 examples | Attested forms | 269 examples | tiny | CC BY 4.0 (page licence statement) [V APiCS Online 17, apics-online.info/contributions/17, read 2026-12-09]; 269 examples for language 17 [V-att APiCS CLDF examples.csv, raw.githubusercontent.com/cldf-datasets/apics/master/cldf/, read 2026-12-09] | [V-doc] | rejected for ranking (too small); forms only |
| FrequencyWords, wordfreq | — | — | no `pcm` list [I] | — | [I] | rejected (does not exist) |
| FLEURS | — | — | no Naija [V-doc] | — | [V-doc] | rejected (does not exist) |
| Leipzig Corpora Collection | unknown | — | — | — | page blocked by an anti-bot challenge on 9 Dec 2026 | rejected for now (cannot be checked) |
| MMS `pcm` (models) | not a frequency source | — | — | CC-BY-NC [V-doc `docs/languages/pcm.md` §4] | — | rejected (NonCommercial; ASR checks only, pre-commercial) |

**Why UD_Naija-NSC is the primary.** It is the only spoken, licensed, annotated Naija corpus found
[V-doc `docs/languages/pcm.md` §2]; its head (*dey, I, go, di, you, na, no, for, sey, e, wey, we, am,
de, so, con, be, dat* [V-doc map]) is exactly the A1–A2 grammar; its licence allows commercial use
(above). Its limits: small, single project, mostly monologues (life stories, radio), so content words
skew (*God* 289, *school*, *money* [V computed UD]); it cannot rank beyond about 3,800 lemmas.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:

- **Server-side ranking only** (ranks used on the server to order teaching and pre-teach clips): no
  share-alike consequence; credit in the app's credits page.
- **A rank/lemma table derived from UD bundled in the app** is Adapted Material: it must be released as a
  separate file under CC BY-SA 4.0 with credit to the NaijaSynCor project naming the README's
  contributors (above), a licence link and a "modified" notice. CC BY-SA 4.0 forbids effective
  technological measures on the shared material (§2(a)(5)(C), §3(b)) [V, legal code re-read today], so
  a **DRM-free public copy of the table (a TSV)** is required, not optional, and is the agreed
  mitigation for the bundled case.
- **Database-right caveat:** NaijaSynCor is a French ANR project, so the EU sui generis database right
  may apply; per-clip rank payloads sent to the app can add up to a substantial part of the database even
  if the table stays on the server (§1.2 gives this "medium" confidence) [V-doc].
- **Keep apart:** Okiri's glosses, lessons, code and clip-pool counts stay outside the share-alike
  boundary if kept in separate files. The fold table seeded from the UD LEMMA column is a derived work
  and is inside the boundary if shipped.
- **FineWeb-2:** ODC-By attribution only, no share-alike; the underlying web pages remain their owners'
  copyright, so Okiri keeps **counts only**, never text [V-doc interim notes].
- **Credits entry:** "UD_Naija-NSC, NaijaSynCor project (ANR-16-CE27-0007), CC BY-SA 4.0" and
  "FineWeb-2, Hugging Face, ODC-By 1.0" *(judgement on wording)*.
- **If UD were withdrawn or the licence questioned:** FineWeb-2 (ODC-By) plus Okiri's clip-pool counts
  clear on their own; a commissioned, Okiri-owned transcription of 20 h of licensed audio would remove
  all third-party terms.

## Build

- **Lemmatisation.** Naija has no inflection, so lemmatisation is spelling normalisation plus a few
  English-leaning folds. The UD `LEMMA` column (automatic, per the README [V]) seeds the fold table. A
  Stanza `pcm` model trained on this treebank may exist (code Apache 2.0) [I]; not needed and not
  recommended, because its model weights would raise their own licence question.
- **Tokenisation.** Okiri's own regex word tokeniser on the `text_orthographic` tier (lowercase,
  letters and apostrophes; the rule used for every count in the map and notes). A multi-word count
  such as *now now* or *on top* is the number of adjacent token pairs in that stream, so prosodic marks
  of the `text` tier never split or join a pair (review B13).
- **Normalisation rules** *(judgement, extends `docs/languages/pcm.md` §2)*:
  1. Lowercase; strip SNO acute accents for the count key (keep them in the display table).
  2. One key per spelling variant, decided by part of speech where a form has two jobs: *sey/se* for
     the complementiser (SCONJ), with *say* counted as the verb lemma (UD *say* 630, all VERB; *sey*
     1,595, all SCONJ, train + dev [V computed]); *dey* for the marker and verb, with *de* in a marker
     or verb slot folded in, but *de* in a subject slot counted as the pronoun "they" (UD *de* 1,104:
     PRON 1,104, nsubj 1,076 [V computed]); *wey/we* (only where the relative is meant),
     *wetin/wetyn*, *pipo/people/pipul*, *afta/after*, *wen/when*, *con/kon/come* (only for the
     sequential marker, AUX), *make/mek/meh* for the AUX and SCONJ uses (*meh* 185: AUX 136, SCONJ 37
     [V computed]).
  3. English-leaning inflections fold to the base (*-s*, *-ing*, *-ed*) but are counted as variants.
  4. Tag tokens `en` (English-only), `yo`/`ig`/`ha` (insertions) but keep them.
  5. Interjections and fillers (*ehn*, *eh*) ranked separately, not in the lemma bands.
- **Filtering.** Proper nouns (UPOS PROPN) and transcription artefacts (false starts, truncations marked
  in the treebank) are dropped from the ranks *(judgement)*; FineWeb-2 loses pidginbible.com and the
  spam documents before counting (map measurement [V-doc]); Bible text never enters the ranks.
- **Hand-pinned lists** (front-loaded regardless of rank) *(judgement)*: numbers and prices; pronouns
  (*I/a, me, you, im, e, we, una, dem, de*); the preverbal markers and function words (*dey, don, bin,
  go, wey, na, sey, con, am, make, for, no*); particles (*o, sha, sef, abi, shebi*); greetings (*how
  far, how body*); the Naija-only core (*pikin, sabi, wahala, oga, comot, chop, waka, yarn, oya*).
- **Version pin.** UD_Naija-NSC master commit `8877d801f1ad9e5e7eb52f509d83f25d6695c2e1`
  (9 December 2026) [V]; FineWeb-2 measured from the dataset as fetched on 8 December 2026 [V-doc map];
  a rebuild records the new commit and dataset revision.

## Targets and bands

Cumulative receptive lemma targets per level, from the map's summary table (planning numbers, not
measured): A1 ~1,000, A2 ~2,000, B1 ~3,000, B2 ~4,500, C1 ~6,500+, C2 ~9,000+. They are lower than the
default 1k / 2k / 3k / 5k / 8k / 12k (curriculum-map D5) because written Naija borrows English
vocabulary on demand above everyday topics *(judgement, map "Lower upper targets")*.

| Level | Cumulative target | Rank band | Source of the band |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | UD (covers 93.9% of lemma tokens, train + dev [V computed]) |
| A2 | ~2,000 | 1,001–2,000 | UD, checked against clip pool |
| B1 | ~3,000 | 2,001–3,000 | FineWeb-2 (de-Bibled, de-spammed) + clip pool; UD as a spoken cross-check only |
| B2 | ~4,500 | 3,001–4,500 | FineWeb-2 + clip pool; low confidence |
| C1 | ~6,500+ | 4,501–6,500 | FineWeb-2 + clip pool + Naija Wikipedia; low confidence |
| C2 | ~9,000+ | 6,501–9,000 | same; low confidence |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.pcm.bandEdges` (proposal; no
pcm config exists yet): `[500, 1_000, 2_000, 3_000, 4_500, 6_500, 9_000]`, the default's first four
edges with the upper edges moved to the pcm targets *(judgement)*.

**Splice rule** (review B14). Ranks above about 2,000 cannot come from UD: in 91k words with 3,816
lemma types, ranks 2,001–3,000 are counts of one or two [V computed]. Every source is first mapped to
the same normalised key, counts become per-million rates per source, and the merged rate is a weighted
mean with spoken sources (UD, clip pool) weighted at least as high as written ones (FineWeb-2,
Wikipedia) *(judgement)*; FineWeb-2's SNO-like spellings (*pipul*, *chenj*) fold through the same
table.

## Lessons and feed

- **Vocabulary concepts draw from the bands** by their size lines in the notes: the A1 topic concepts
  (`everyday-vocab` … `common-verbs`) from ranks 1–1,000 (`numbers-time` within 1–2,000); the A2 topic
  concepts from 1–2,000; B1 from 2,001–3,000; B2 from 3,001–4,500; C1 from 4,501–6,500; C2 from
  6,501–9,000. `ideophones-pcm`, `afrobeats-and-street-lexicon` and `lagos-street-slang` take their
  items from feed counts (comedy and lyrics, counts only), not from UD.
- **Words beyond the topic concepts** (review B9). The vocabulary concepts carry roughly 930 lemmas at
  A1 and about 330, 330 and 530 more at A2, B1 and B2. The rest of each band (roughly 700 at A2, 700 at
  B1 and 1,000 at B2 and more above) is not a concept: it is taught and counted through the vocabulary
  model and the feed's word cards and quick checks, ordered by rank band. Those words count toward the
  receptive targets, never toward concept mastery *(judgement)*. Whether that route ships for pcm is an
  owner item (`reviews/pcm.md`).
- **English cognates.** English-cognate lemmas count toward receptive targets but are tracked
  separately from the Naija-only layer, which is front-loaded regardless of rank (map vocabulary
  section).
- **Feed.** Clip ranking and pre-teaching use the band of each clip's lemmas: a clip is pre-taught with
  its out-of-band Naija-only words; English cognates are not pre-taught to English natives
  *(judgement)*.

## Checks

- **Coverage** [V computed, train + dev]: by form, top 100 = 66.8%, 500 = 87.0%, 1,000 = 92.7%,
  2,000 = 96.8%; by lemma, 68.9%, 88.7%, 93.9%, 97.7%. These match the map's full-treebank form figures
  (66.8%, 86.8%, 92.5%, 96.6%) [V-doc map], and the curve is almost the same as Lingala's (66.4%,
  84.2%, 88.9%, `lingala-frequency.md`) [V-doc map].
- **Reproduction.** The resolver recounted every UD figure cited by either reviewer from the train, dev
  and test files on 9 December 2026, and all reproduced [V-doc `reviews/pcm.md`]. *now now* is 26
  (train + dev) or 28 (full) on the `text_orthographic` tier; a different tier and tokeniser gave 30,
  which is why the tier and bigram rule are stated in Build.
- **Known data problems.** Small single-project corpus skewed to monologues; *de* vs *dey* and *say* vs
  *sey* must be split by part of speech (rule 2); FineWeb-2 is about a fifth Bible text by words (133,844 of 621,984 [V-doc map]) and has spam; ranks
  above ~2,000 are low confidence; habitual *kin* (reported for some varieties [I]) has 0 tokens in UD
  train + dev [V computed]. Common Voice's CC0 licence is not re-verified [I]; Leipzig could not be
  checked.
- **Cross-checks to run when the list is built** *(judgement)*: the UD top 1,000 against the clip-pool
  captions and BBC News Pidgin counts; the Naija-only layer against the map's A1–A2 forms.

## Sources fetched in the evidence pass (2026-12-09)

- FineWeb-2 dataset metadata (`license: odc-by`): https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2
- Nigerian Pidgin ASR 1.0 metadata (`license: cc-by-4.0`): https://huggingface.co/api/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0
- Common Voice statistics: https://commonvoice.mozilla.org/api/v1/stats/languages
- Naija Wikipedia site statistics: https://pcm.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics&format=json
- APiCS Online 17: https://apics-online.info/contributions/17 ; CLDF export https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/
