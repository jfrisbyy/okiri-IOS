# Danish (`da`): frequency vocabulary plan

**Status:** written 9 December 2026 under `docs/languages/STANDARD.md` §2.4. Documents only; no
code or data in the repository changes. It applies `docs/vocabulary-frequency-plan.md` (French)
to Danish and refines the source table in the readiness brief `docs/languages/da.md` §2 and the
map `docs/curriculum/da.md` §3. It **supersedes the brief's choice of Danish Dynaword `spont` as
the primary ranking source** (reasons under Sources); `spont` stays, as the spoken companion.

**Evidence tags** (STANDARD ground rules). **[V]** read today, 9 December 2026, at the URL named;
**[V computed]** computed today from a file downloaded from the URL named, with the method
stated; **[V-doc]** from the Okiri document named; **[I]** my knowledge, unverified;
*(judgement)* a decision of mine. Licence reasoning is not legal advice (as
`vocabulary-frequency-plan.md` §1.5). Downloads were saved to a private scratch folder, treated
as untrusted data and read only with `python3 -I` scripts (the Parquet file with `pyarrow` 26.0.1
in a separate virtual environment); nothing downloaded was executed. Danish forms below are
single words quoted from the downloaded lists or from the map; no Danish sentence is authored.

```gate
language: da
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), da_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/da/da_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement "CC-by-sa-4.0 for content" read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md; MIT for code read in its LICENSE; legal code read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: COR1 1.5.1.0 full-form lexicon (Dansk Sprognævn; CC0 [I, inferred from the old-versions page, where "Licens: CC0" stands under the historical downloads [V] https://ordregister.dk/doc/Gamle-udgaver.html; the main page states no licence for COR1 1.5.1.0 [V] https://ordregister.dk, read 2026-12-09; to confirm with Dansk Sprognævn]) for lookup, with Stanza 1.15.1 (code Apache-2.0 [V] https://pypi.org/pypi/stanza/json) and its Danish model, trained on UD Danish-DDT [I] (treebank "License: CC BY-SA 4.0" [V] https://universaldependencies.org/treebanks/da_ddt/index.html; model-weights terms [I]) for unknown forms and homographs in running text; plus Okiri's own rules for spoken forms, ASCII spellings and compounds (okiri-own)
version_pin: hermitdave/FrequencyWords commit 525f9b560de45753a5ea01069454e72e9aa541c6 (HEAD on 2026-12-09 by git ls-remote); content/2018/da/da_full.txt, 9,581,891 bytes, 688,551 lines, sha256 4a935f9edcb610082f71d5961e30fa8e147fd980c2dbfdf8c8d985c10ebe8115
```

**Summary.**
- **Primary: FrequencyWords 2018 `da_full.txt`** (OpenSubtitles 2018 word counts), content
  **CC BY-SA 4.0** [V]. 88,649,523 running words, 688,551 word forms [V computed]. Ranks are
  dependable far past the C2 target: the form at rank 12,000 still occurs 270 times [V computed].
  It is forms, not lemmas, so it is lemmatised with COR1 (CC0 inferred for 1.5.1.0 [I], see
  Sources row 4) and Stanza (Apache-2.0 [V]).
- **Spoken companion: Danish Dynaword `spont`** (Aarhus University conversations), **CC0** per
  its card [V]. Real conversation, but small (639,835 words by my tokeniser) and full of
  experiment-task words, so it re-weights only discourse particles, interjections and function
  words in bands 1–3 (Build step 6).
- **Future re-rank:** Okiri's own pool-caption counts, held server-side [V-doc
  `docs/languages/da.md` §2.1].
- **Internal cross-checks:** the DSL lemma frequency list (lemmatised, 1,100M written words,
  but DSL's own terms forbid "any other product which is in competition with DSL's own
  products" [V], so it is not in the allowed licence set); Danish Dynaword `opensubtitles`
  (CC0 label on the card [V], provenance doubtful [V-doc map §6 item 8]).
- **Rejected or blocked:** wordfreq (sunset; Danish is a small 4-source list [V]); Leipzig (bot
  wall today, licence unread [V]); no SUBTLEX-style list for Danish is known to me [I].

---

## Sources

| # | Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|---|
| 1 | **FrequencyWords 2018, `da/da_full.txt`** (Hermit Dave) | Word-form counts, lower-cased, no lemmas, apostrophes almost all stripped | OpenSubtitles 2018 (film and TV subtitles) | 688,551 forms, 88,649,523 tokens; 378,525 forms occur once; 153,133 occur 5 or more times [V computed: count column of the file] | Content CC BY-SA 4.0, code MIT [V README and LICENSE] | [V] file downloaded today (HTTP 200, pin in the gate block) | **Primary** |
| 2 | **Danish Dynaword `spont`** (`danish-foundation-models/danish-dynaword`, `data/spont/data.parquet`) | Running transcribed conversation (two speakers; face-to-face or chat; puzzles, getting to know each other, joint decisions) [V card] | Aarhus University, Interacting Minds Centre and the Puzzle of Danish project [V card] | 411 documents, 1.56M Llama-3 tokens [V card]; 639,835 words and 11,299 types by my tokeniser [V computed]; Parquet 1,806,926 bytes, sha256 a449836c80c99f439fd8b43205f164c2f16ffe8aa7793026a19200cf6aedab40, at dataset commit 01d4b48cec5dca1fb2bf9238b95284604b340b59 (last modified 2026-10-29) [V https://huggingface.co/api/datasets/danish-foundation-models/danish-dynaword] | `license: cc0-1.0` in the subset card, and "The participants have agreed on releasing anonymized transcripts" [V https://huggingface.co/datasets/danish-foundation-models/danish-dynaword/raw/main/data/spont/spont.md]; CC0 legal code read at https://creativecommons.org/publicdomain/zero/1.0/legalcode.en [V] | [V] downloaded | **Spoken companion**: re-weights discourse particles, interjections and function words in bands 1–3; running text for particle-verb and spoken-form counts |
| 3 | **Okiri pool captions** (manual Danish captions first, then corrected automatic captions) | What learners hear in the feed | Okiri's clip pool | Target ≥ 2M running words [V-doc `docs/languages/da.md` §2.1, tagged I there] | Counts only, never redistributed [V-doc same]; counts are Okiri's own measurements (okiri-own) *(judgement)* | Not built | **Future re-rank** of bands 1–5 once large enough |
| 4 | **COR1** 1.5.1.0, *Det Centrale Ordregister* (Dansk Sprognævn and DSL) | Lemma ids, parts of speech, every inflected form, normed or not | Retskrivningsordbogen 5.1 (16 Dec 2025) [V https://ordregister.dk] | `cor1.5.1.0.tsv`, 31,206,228 bytes, last modified 16 Dec 2025 [V HTTP header] | "Licens: CC0" on the old-versions page [V https://ordregister.dk/doc/Gamle-udgaver.html]; the current-version page and COR-README state no licence [V], so the CC0 reading for 1.5.1.0 is inferred from the series [I]. The extension COR.SEM.EXT is "CC BY-NC-ND" [V https://ordregister.dk] and is **not used** | [V] pages read; first lines of the TSV read | **Lemmatiser lexicon** (form → lemma, part of speech) |
| 5 | **Stanza** 1.15.1 with its Danish model | Tokeniser, tagger, lemmatiser for running text | — | — | Code Apache-2.0 [V https://pypi.org/pypi/stanza/json]; model trained on source 6 [I] | [V] code licence | **Lemmatiser fallback** for forms COR1 lacks, and part-of-speech shares for homographs |
| 6 | **UD Danish-DDT** | Lemmatised, tagged, parsed text | Danish Dependency Treebank [I] | Not checked | "License: CC BY-SA 4.0" [V https://universaldependencies.org/treebanks/da_ddt/index.html] | [V] | Stanza's training data; lemma sanity check |
| 7 | **DSL frequency list** ("De hyppigste ord i dansk", Jørg Asmussen, DSL) | **Lemmas** with part of speech and relative frequency; 30,000 lemmas, with and without proper nouns and numerals | BAKSPEJLET 2024, about 1,100M tokens of written Danish, 1983–2024 [V https://korpus.dsl.dk/resources/details/freq-lemmas.html] | `freq-lemma.zip`, 629,148 bytes, last modified 20 Mar 2024 [V HTTP header; not downloaded] | DSL open terms: commercial use, editing and redistribution allowed, **but** "you may not use the resources to publish a dictionary in any form or any other product which is in competition with DSL's own products"; credit and a link to dsl.dk requested [V https://korpus.dsl.dk/resources/licences/dsl-open.html] | [V] terms read; file not downloaded (downloading accepts the terms; an owner decision) | **Cross-check internal** only, after the owner accepts the terms; never ranks, never ships |
| 8 | **Danish Dynaword `opensubtitles`** | Running subtitle text (keeps apostrophes and case [I]) | OpenSubtitles, Danish subsection, deduplicated, some documents removed "due to copyright concerns" [V card] | 29.82K documents, 271.60M Llama-3 tokens [V https://huggingface.co/datasets/danish-foundation-models/danish-dynaword/raw/main/data/opensubtitles/opensubtitles.md] | `license: cc0-1.0` on the card [V]; OpenSubtitles text has no formal licence elsewhere [V-doc `vocabulary-frequency-plan.md` §1.1, inferred there], so the CC0 label is doubtful [V-doc `docs/curriculum/da.md` §6 item 8] | [V] card read; not downloaded | **Cross-check internal** (running-text check of the primary's apostrophe and case losses) until the maintainers confirm the label |
| 9 | **Danish Dynaword other spoken subsets** (`ft` Folketinget, `danske-taler`, `naat`) | Formal speech | — | 114.1M, 8.7M, 0.29M tokens [V-doc `docs/languages/da.md` §2.1] | CC-0 per the dataset card's licence table [V https://huggingface.co/datasets/danish-foundation-models/danish-dynaword/raw/main/README.md] | [V] card | **Companion for bands 5–8** (formal and news-adjacent register: B2–C2 topic concepts), down-weighted *(judgement)* |
| 10 | **wordfreq** (rspeer) | Blended word frequencies | Wikipedia, subtitles, web, Twitter for Danish | Danish: 4 sources, not "Large" [V README table] | Data CC BY-SA 4.0, code Apache; "the data is unlikely to be updated again"; the author asks that it not be converted to CSV [V https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md] | [V] | **Rejected** (sunset, forms only, smaller than source 1, attribution request) |
| 11 | **Leipzig Corpora Collection**, Danish news and web | Word counts | Leipzig | Not checked | CC BY 4.0 per Wiktionary [V-doc `vocabulary-frequency-plan.md` §1.1, unverified at source]; https://wortschatz.uni-leipzig.de/en/download/Danish served an "Anubis" bot check to scripts today [V]. I did not try to get round it | Licence unverified | **Not used** until the terms are read in a browser |
| 12 | **SUBTLEX-style list for Danish** | — | — | — | — | None known to me [I] | — |
| 13 | **COR.TALE** (a COR2 resource, Dansk Sprognævn) | Spoken-form entries keyed to COR lemmas [I for the content] | — | 630k entries [V https://ordregister.dk, COR2 table, read 2026-12-09] | "CC0" in the COR2 licence column [V same page] | [V] listing read; not downloaded | **Candidate companion** for the spoken-form table of Build step 4 (to evaluate before the build; added in the review resolution) |

**Why this choice.**
- **Licence first.** The primary must allow commercial use and derivatives (STANDARD §2.4).
  Sources 1 (CC BY-SA 4.0) and 2 (CC0) are verified today and are in the allowed set. Source 7
  is the best-made Danish list (lemmatised, huge) but its non-compete clause is not one of the
  allowed licences and could be read against a vocabulary app with glosses [I]; it stays an
  internal cross-check. Source 8's CC0 label is doubtful.
- **Why not `spont` as primary** (the brief's plan [V-doc `docs/languages/da.md` §2.1]).
  Computed today: `spont` has 639,835 words and 11,299 types, so it cannot rank 12,000 lemmas;
  its top 100 includes experiment-task words (*tap*, *toeren*, *etteren*, *prikker*, *pletter*)
  and the transcription mark *xxx*; and only 52.2% of its top 1,000 forms are in source 1's top
  1,000 [V computed, Checks]. It is real speech, so it is the right **re-weighting** source for
  the particles and fillers that subtitles under-count.
- **Spoken first.** The map asks for spoken sources first [V-doc `docs/curriculum/da.md` §3].
  Source 1 is subtitle speech, large enough for all eight bands; source 2 corrects it towards
  conversation at the top.
- **A deliberate departure from the French reference.** `vocabulary-frequency-plan.md` §1.3,
  item 6, says: "**Do not** use wordfreq (sunset, forms only), raw FrequencyWords (forms only,
  uncleaned)" [V-doc]. French had a cleaned, lemmatised CC BY-SA alternative (Lexique), so raw
  FrequencyWords was not needed there. Danish has no such list: `spont` is too small to rank
  12,000 lemmas, the DSL lemma list has a non-compete clause outside the allowed set, and Dynaword
  `opensubtitles` has a doubtful CC0 label (rows 2, 7, 8). So the raw list is the primary, and the
  cleaning and lemmatising that French got from Lexique is done in this plan's Build steps 3–7
  (ASCII spellings, spoken and apostrophe forms, artefacts and names, lemmatisation, re-weighting)
  *(judgement)*. Logged as a deliberate deviation in `docs/curriculum/reviews/da.md`.
- **Not `da_50k.txt`.** The full list is pinned; the 50k file is a prefix of it [I], and the full
  file keeps the long tail for band 8.

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], whose reading of CC BY-SA 4.0 I re-checked
today against the legal code at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en: the
page has Section 3 "License Conditions", the "Adapter's License" terms and Section 4 "Sui Generis
Database Rights" as quoted there [V]. CC0 1.0 was read at
https://creativecommons.org/publicdomain/zero/1.0/legalcode.en ("Waiver", "Public License
Fallback") [V].

| Use | What Okiri must do |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`; clients receive "teach these next" or per-clip band shares) | Nothing is required: the list is used, not shared [V-doc §1.2, inferred there]. Credit anyway. Watch the "insubstantial portions add up" risk if per-clip payloads carry ranks for thousands of lemmas [V-doc §1.2] |
| **B. Bundled rank file** (`da` lemma, rank, band, part of speech, form-to-lemma map, spoken-form flags) | Release **that file only** under CC BY-SA 4.0: credit Hermit Dave's FrequencyWords and OpenSubtitles (www.opensubtitles.org) as the corpus, and the Aarhus University `spont` transcripts via Danish Dynaword; name the commit pins; link the licence; say it was modified (lemmatised, filtered, re-weighted, re-ranked). No technical measure on it; also publish the same TSV at a public URL, DRM-free [V-doc §1.2] |
| **C. One word's rank shown in the UI** | Nothing on its own; covered by B [V-doc §1.2] |
| **D. Okiri content** (lessons, glosses, examples, app, backend, user data) | Nothing is released. **Glosses live in a separate file keyed by lemma**, never as columns of the CC BY-SA table [V-doc §1.2] |

- **`spont` is CC0** [V]; **COR1 1.5.1.0 is CC0 by inference only** [I, inferred from the
  old-versions page; to confirm with Dansk Sprognævn before the form-to-lemma map ships; map §6
  call 11]: no condition,
  so mixing them into the CC BY-SA file is allowed; the file stays CC BY-SA 4.0 because it is
  adapted from source 1 *(judgement)*. The form-to-lemma map, if it copies COR1 rows, may be
  credited to Dansk Sprognævn as a courtesy.
- **Stanza's model** is used as a tool; its output lemmas are facts about forms, not a copy of
  the treebank [I]. The model-weights terms are to be read before the build [I].
- **Danish Dynaword `ft`, `danske-taler`, `naat`** (CC-0 per the card [V]): counts may enter the
  server-side ranking for bands 5–8; no extra obligation *(judgement)*.
- **DSL list and Dynaword `opensubtitles`** (sources 7 and 8) never enter the shipped file or the
  server table; they are used only to find errors. Downloading source 7 accepts DSL's terms, so it
  waits for an owner decision *(judgement)*.
- **Credits entry** (About → Credits, and the published TSV header): "Danish word frequencies
  adapted from FrequencyWords by Hermit Dave (CC BY-SA 4.0), built from OpenSubtitles 2018, and
  re-weighted with the Aarhus University conversation transcripts in Danish Dynaword (CC0);
  lemmatised with Det Centrale Ordregister COR1 (Dansk Sprognævn) and Stanza (Apache-2.0).
  Modified by Okiri. Licence: https://creativecommons.org/licenses/by-sa/4.0/". English wording
  only; no Danish text is authored here. The credits name no licence for COR1 until Dansk
  Sprognævn confirms CC0 for 1.5.1.0 [I, inferred].
- **For a lawyer before launch:** whether OpenSubtitles' own terms reach a third-party count list
  (FrequencyWords asserts CC BY-SA for its content [V], but the underlying subtitles are not
  FrequencyWords' work) [I]; and whether DSL's non-compete clause would cover Okiri if source 7
  were ever used beyond checking [I].

---

## Build

**Order of steps** *(judgement)*:
1. **Fetch and pin** `da_full.txt` at the commit in the gate block; check the sha256. Pin the
   Dynaword commit and the `spont` Parquet sha256 (Sources row 2) and COR1 1.5.1.0.
2. **Normalise forms:** Unicode NFC; lower-case; typographic apostrophes to `'` (as
   `normaliseForm` in `backend/supabase/functions/_shared/lexicon.ts` does [V-doc, read today]).
   **Never fold *æ*, *ø*, *å*** for counting: they are letters, not accents [I]. Grading may accept
   *ae*, *oe*, *aa* in typed input [V-doc `docs/languages/da.md` §2.3]; counting does not.
3. **Spellings with *aa*, *ae*, *oe*.** The list has *paa* (rank 7,702), *ogsaa* (30,148),
   *vaere* (4,156), *faar* (35,135) against *på* (13), *også* (90), *være* (42), *får* (103) [V
   computed]: pre-1948 spelling or keyboards without the letters [I]. Rule: map an ASCII form to
   the letter form **only** when the ASCII form is not in COR1 and the letter form is; never a
   blanket *aa* → *å* (it would break *aaron*, *isaac* and real words) *(judgement)*.
4. **Spoken and apostrophe forms.** Only 10 lines of the file contain an apostrophe [V computed:
   `grep -c "['’]"`], so the clipped spoken forms appear bare: *ha* (rank 806), *gi* (2,892), *ik*
   (3,001), *ikk* (2,990), *sku* (5,139), *ka* (5,642) [V computed]. Map them to the lemmas
   *have*, *give*, *ikke*, *skulle*, *kunne* [I] and record each as a **spoken form** of that
   lemma (the feed for `high-frequency-spoken-forms`); add the counts to the lemma. Ambiguous bare
   forms (for example *ka*, *gi*) get their share split by the `spont` running-text readings
   *(judgement)*. Before the build, evaluate COR.TALE (Sources row 13, CC0 [V]) as the
   form-to-lemma table for spoken forms *(judgement)*.
5. **Filter artefacts and names.**
   - **Digits:** no form with a digit is in the top 5,000 [V computed]; drop any later ones,
     numbers come from the pinned list.
   - **Abbreviations:** *mr.* (381), *hr.* (416), *dr.* (566), *mrs.* (1,450), *st.* (2,378) are the
     only non-alphabetic forms in the top 3,000 [V computed]. Keep *hr.* as the Danish title
     abbreviation [I]; drop *mr.*, *mrs.* (translated-film artefacts) *(judgement)*.
   - **Proper nouns:** the list is lower-cased. Use COR1's proper-noun-free lemma set plus a names
     list, then a hand pass of the top 5,000. Examples found: *alex* (1,006), *aaron* (2,261),
     *ali* (3,004), *derek* (3,006), *isabella* (12,000) [V computed].
   - **English lines:** *the* (501), *and* (1,523), *you* (1,964), *what* (7,385), *white* (3,011),
     *school* (3,021) are English artefacts [V computed]. Drop forms found in an English lexicon
     and not in COR1. **Keep homographs that are Danish:** *i* (rank 7), *to* (108; the number
     two), *man* [V computed for *i* and *to*; I for their Danish status]. *okay* (58),
     *ok* (421), *hey* (378), *yeah* (1,245), *oh* (851), *fuck* (864) are English heard in Danish
     speech [I]: tag them `english-in-danish` (the map's register concept [V-doc
     `docs/curriculum/da.md` B2]), keep them out of the Danish ranking, and give *okay* a spoken
     note because `spont` ranks it 21st [V computed].
   - **Genre bias:** dubbed fantasy and period films inflate words such as *majestæt* (rank 1,900
     in source 1, absent from `spont`) [V computed]. Down-weight a hand list of genre words below
     rank 3,000 *(judgement)*.
   - **Norwegian and Swedish flag:** forms not in COR1 but in Norsk Ordbank or a Swedish lexicon
     are flagged for review, not ranked [V-doc `docs/languages/da.md` §2.3, the contamination
     check].
6. **Lemmatise** with COR1 full-form lookup, Stanza for forms COR1 lacks, then Okiri's rules:
   - **Enclitic definite article and plurals** to the base: *stationen* (rank 2,000) → *station*
     [V computed rank; I lemma]. Genitive *-s* without an apostrophe (*verdens*, rank 1,009 [V
     computed]) → the base noun [I].
   - **Homographs** cannot be split in a word list: *nå* (rank 199; interjection and the verb
     reach), *får* (get, and sheep), *så* (so, saw, sow), *ved* (at, and know), *vel*, *lige* [I for
     the readings; V computed for the ranks of *nå*, *vel* 176, *lige* 61]. Split each form's count
     by the part-of-speech shares Stanza gives in `spont` and pool-caption running text, stored as
     `FormReading` shares (the lexicon already sorts readings by share [V-doc `lexicon.ts`])
     *(judgement)*.
   - **Particle verbs.** A Danish particle follows the verb as a separate word (*stå op*) [I], so a
     word list cannot join them. Count them in **running text** (source 2, later source 3; source
     8 only as a check) with Stanza's parse, as their own lemmas, as the map rules [V-doc
     `docs/curriculum/da.md` §3]. The particles (*op*, *ud*, *ind*, *ned*, *af*, *over*, *til*) keep
     their own ranks as adverbs and prepositions. Prefixed verbs written as one word are separate
     lemmas in COR1 [I].
   - **s-verbs:** deponent and reciprocal s-verbs (*synes*, *findes*, *ses*) are their own lemmas;
     passive *-s* forms go to the base verb [I] (map concept `s-verbs` [V-doc]).
   - **Compounds** are written as one word. Split transparent compounds with a splitter driven by
     COR1 (okiri-own code), handling the linking *-s-* and *-e-* [I]; credit both parts; keep a
     compound as its own lemma when it is opaque or in the top 5,000 as a whole [V-doc
     `docs/curriculum/da.md` §3, the German rule].
   - **Capital *I*** (plural you) and *i* (in) merge in the lower-cased list [I]. Split by the
     share of capital *I* in source 8 or pool captions *(judgement)*; until then all of *i* stays
     with the preposition and the pronoun is pinned.
7. **Merge and re-weight.** Score = source-1 lemma frequency per million. For lemmas tagged
   interjection, discourse particle, pronoun or conjunction, the score is the larger of the
   source-1 and the `spont` per-million value *(judgement)*: `spont` ranks *øh* 24th (source 1:
   955), *altså* 36th (294), *jo* 31st (91), *sådan* 17th (110), *nå* 50th (199) [V computed]. Content
   words are **not** re-weighted from `spont` (task bias). Beyond lemma rank 3,000 (bands 5–8),
   blend in Dynaword `ft`, `danske-taler` and `naat` at weight 0.2 for formal and public-affairs words
   *(judgement)*. When pool captions pass 2M words, re-rank bands 1–5 from pool + source 1
   *(judgement)*.
8. **Hand-pinned lists** (ranked by hand, kept at the top of their bands whatever the counts)
   [V-doc `docs/languages/da.md` §2.2; forms I]:
   - **numbers:** *en*/*et* to *tyve*, the tens, *hundrede*, *tusind*, *million*, ordinals, with
     units before tens; **the score-based tens are rare in subtitles** (*halvtreds* rank 10,923,
     *tres* 14,772, *firs* 30,505, *halvfems* 35,322, *halvfjerds* 45,282 with 35 tokens [V
     computed; *halvfjerds* and *stationen* re-checked in the review resolution, 2026-12-09]) and are pinned into band 1 for
     `vigesimal-tens`; prices in kroner;
   - **pronouns:** *jeg*, *du*, *De*, *han*, *hun*, *den*, *det*, *vi*, *I*, *de*, *man*, the object
     forms, *sig*, and the possessives with *sin*;
   - **function words and particles:** *og*, *at*, *ikke*, *som*, *der*, *men*, *eller*, *fordi*, *hvis*,
     *i*, *på*, *til*, *af*, *med*, *for*, and *jo*, *da*, *nu*, *vel*, *nok*, *lige*, *bare*;
   - **greetings and courtesy:** *hej*, *farvel*, *tak*, *undskyld*, *velkommen*;
   - **days, months, seasons and colours** (closed sets for the A1 concepts).
9. **Version pin:** the commit and sha256 of the gate block, the Dynaword commit and Parquet
   sha256, COR1 1.5.1.0, the Stanza version (1.15.1 [V]) and its model version go into the build
   script and the TSV header.

---

## Targets and bands

**Cumulative lemma targets** (receptive, as curriculum-map D5 [V-doc `docs/curriculum/da.md` §3]):

| Level | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| Lemmas | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 |

These are the **default** values, kept *(judgement)*. Danish verbs have one present form for all
persons [V-doc map, `present-tense-one-form`], so there are fewer forms per lemma than in French
[I], but that changes the form count, not the lemma count a learner needs. Compounds are counted
by their parts when transparent, as the map rules, so the targets are not inflated by them. No
official per-level Danish word list is known [V-doc `docs/curriculum/da.md` §3, tagged I there].
**Planning numbers, not research findings.**

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.da.bandEdges`:

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

Seven ascending edges, band 8 beyond 12,000, the same shape as French [V-doc
`backend/supabase/functions/_shared/config.ts` line 67 and `ios/Okiri/Models/TargetLanguageConfig.swift`
line 250, read today]. **Reliability by band:** all eight bands rest on source 1; the form at rank
12,000 still has 270 occurrences and 153,133 forms occur 5 or more times [V computed], so even band
8 is ranked from real counts once lemmatised. Bands 1–3 carry the `spont` re-weighting of
particles and fillers; bands 5–8 carry the formal-speech blend.

---

## Lessons and feed

**Level to band** (from the edges above; the source of record for lessons and the feed)
*(judgement)*:

| Level | A1 | A2 | B1 | B2 | C1 | C2 | beyond C2 |
|---|---|---|---|---|---|---|---|
| Band(s) the level owns | 1–2 | 3 | 4 | 5 | 6 | 7 | 8 |
| Lemma ranks | 1–1,000 | 1,001–2,000 | 2,001–3,000 | 3,001–5,000 | 5,001–8,000 | 8,001–12,000 | > 12,000 |

**Learner band** = the highest band of the learner's current level (an A1 learner is in band 2,
an A2 learner in band 3, and so on) *(judgement)*.

**Vocabulary concepts and the bands they draw from** (all 44 vocabulary concepts of
`docs/curriculum/da.md` [V-doc]; "pinned" = the hand lists in Build step 8). **Core bands** never
go above the band of the concept's level; **allowed exceptions** are survival words the can-do
needs from a higher band, flagged in the data and capped at 30% of a lesson's new items
*(judgement)*:

| Level | Concept | Core bands | Allowed exceptions (flagged) | Notes |
|---|---|---|---|---|
| A1 | `everyday-vocab` | 1–2 | none | Order straight from the rank list; nouns with gender and plural |
| A1 | `common-verbs` | 1–2 | none | Past forms marked; spoken forms (*ha*, *gi*, *sku*) attached as notes |
| A1 | `common-adjectives` | 1–2 | a partner of an opposite pair from band 3 | |
| A1 | `numbers-time` | pinned + 1–2 | none | Numbers pinned whole |
| A1 | `vigesimal-tens` | pinned | — | Rare in source 1 (ranks 10,923–45,282); pinned regardless |
| A1 | `ordinals-and-dates` | pinned + 1–2 | none | Ordinals pinned; score-based ordinals recognition only |
| A1 | `family-vocab` | pinned + 1–2 | survival words from band 3 | |
| A1 | `days-months-seasons`, `colors-vocab` | pinned | — | Closed sets |
| A1 | `directions-vocab` | 1–2 | survival words from band 3 | |
| A1 | `food-drink-vocab`, `home-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab`, `jobs-vocab` | 1–2 | survival words of rank > 1,000 (bands 3–4) | Topic sets ordered by rank |
| A1 | `clothing-vocab` | 1–2 | survival words of rank > 1,000 (bands 3–5) | Subtitles under-represent clothing [I] |
| A2 | `confusable-verb-pairs` | 1–2 | none | The verbs named in the map [V-doc map] |
| A2 | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | 1–3 | survival words from bands 4–5 | Most new items from band 3; particle verbs ranked from running text |
| B1 | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | 1–4 | admin words from band 5 | Admin words in band 5 carry the formal-speech blend (rare in subtitles [I]); English loans in technology keep their Danish gender |
| B1 | `false-friends` | 1–4 | items from band 5 | Keyed by native language; selection by contrast, order by rank |
| B1 | `particle-verb-meanings` | 1–4 | particle verbs from band 5 | Particle verbs as lemmas from running-text counts (Build step 6) |
| B2 | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | 4–5 | band 6 | The `ft`, `danske-taler`, `naat` blend applies in band 5 and above (Build step 7) |
| B2 | `word-building` | 3–5 | band 6 | Affixes and compounds whose parts are known; compounds credited via the splitter |
| C1 | `academic-lexicon`, `synonym-precision` | 5–6 | band 7 | |
| C1 | `colloquial-lexicon` | 3–6 | band 7 | Source 1 is film speech, a good fit; `english-in-danish` items kept apart |
| C1 | `proverbs-and-references` | not ranked | — | Multi-word units; rank of the rarest content word used only as a difficulty hint |
| C2 | `connotation-and-nuance` | 5–7 | band 8 | |
| C2 | `rare-and-literary-lexicon` | 7 | band 8 | |

**Lessons.** New items are ordered by lemma rank inside each concept; a concept counts as covered
when its band's items are proven, as `vocabulary-frequency-plan.md` §3.3 and §3.7 describe [V-doc].
Rare survival words (rank > 1,000 at A1, the flagged exceptions above) stay where the can-do needs them, as French does
[V-doc `vocabulary-frequency-plan.md` §2.5]. The spoken-form flags of Build step 4 feed the
pronunciation concept `high-frequency-spoken-forms` (recognition first) [V-doc map A1].

**Feed.** As `vocabulary-frequency-plan.md` §3.4 [V-doc]:
- **Pre-teaching:** the most frequent unknown lemmas of a clip, up to the learner's band + 1
  (learner band as defined above: an A1 learner gets pre-teaching up to band 3, rank 2,000).
- **Clip ranking** by known-word coverage of the clip's lemmas; a clip's spoken forms count as
  their lemma, so *ha* in a caption is known when *have* is.
- **English spans** (`english-in-danish` items) are left out of both the numerator and the
  denominator, so code-switched clips are not marked hard for their English.
- **Fillers** (*øh*, *mm*) count as known from day one *(judgement)*.

---

## Checks

**Coverage of source 1 by its own top forms** [V computed: cumulative share of the count column of
`da_full.txt` at the pin above, all 688,551 forms, no filtering]. These are **forms, not lemmas**,
and measured on the corpus the list was built from, so they overstate real coverage:

| Top forms | 100 | 250 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 |
|---|---|---|---|---|---|---|---|---|---|
| Share of 88,649,523 tokens | 58.5% | 69.0% | 75.0% | 80.3% | 85.0% | 87.5% | 90.3% | 92.5% | 94.1% |

Lemma coverage will be higher at each rank once forms are merged [I]; it is to be recomputed after
the build and tagged [V computed] then.

**Cross-check against `spont`** (source 2) [V computed]: text of all 411 documents, the speaker
prefix (*Taler 6:*) removed, lower-cased, tokenised with the regex `[^\W\d_]+(?:['’][^\W\d_]*)?`
(639,835 tokens, 11,299 types), then top-N overlap of forms with source 1:

| Top N | 100 | 500 | 1,000 | 2,000 |
|---|---|---|---|---|
| Shared forms | 62.0% | 55.4% | 52.2% | 51.8% |

- Every one of source 1's top 100 forms is in `spont`'s top 1,000 [V computed].
- `spont`'s top 100 forms missing from source 1's top 1,000: *xxx*, *tap*, *toeren*, *etteren*,
  *mm*, *na*, *tappes*, *prikker*, *ond*, *pletter*, *kill*, *armene*, *haha* [V computed]: task
  vocabulary and transcription marks, which is why content words are not re-weighted from it.
- Discourse words rank much higher in conversation (Build step 7), and greetings much lower
  (*hej* 858th in `spont`, 95th in source 1; *tak* 745th against 67th) [V computed], because the
  experiments start mid-task [I].
- `spont` coverage of its own top forms: 100 → 73.0%, 500 → 90.7%, 1,000 → 94.6% [V computed], far
  steeper than source 1: conversation is more repetitive than film dialogue, or the corpus is
  narrow, or both [I].

**Planned cross-checks** *(judgement)*: top-1,000 lemma overlap with the DSL list (source 7) once
the owner accepts its terms (written-register check); UD Danish-DDT lemma frequencies for the top
500; Dynaword `opensubtitles` (source 8) to measure what the apostrophe and case losses hide.

**Known data problems** (all [V computed] from the pinned file unless tagged):
1. **Apostrophes stripped**: 10 lines in the whole file have one; spoken clipped forms appear bare
   (*ha*, *gi*, *ik*, *sku*, *ka*); repaired in Build step 4.
2. **Lower-casing** merges *I* (you, plural) with *i* (in) [I for the merge's size].
3. **Proper nouns and English lines** in the top 3,000 (Build step 5 lists the examples found).
4. **Abbreviations**: *mr.*, *hr.*, *dr.*, *mrs.*, *st.* in the top 3,000.
5. **ASCII spellings** with *aa*, *ae*, *oe* (*paa*, *ogsaa*, *vaere*, *faar*).
6. **Genre bias** of dubbed and translated films (*majestæt* at rank 1,900).
7. **Score-based tens under-counted** (*halvfems* rank 35,322, *halvfjerds* 45,282), hence pinned.
8. **Subtitles are scripted and often translated from English** [I]; `spont` and pool captions are
   the fix.
9. **Leipzig not checked**: bot wall today [V]; to be read in a browser before it is used.

**Tests for the build** *(judgement)*: the sha256 pins match; no output lemma contains a digit;
*jeg*, *ikke* and *det* are in band 1; every pinned word is present; *halvtreds*, *tres*, *halvfjerds*, *firs*
and *halvfems* are in band 1; *ha* maps to *have*; the English-artefact list above is absent from the
Danish ranking; *æ*, *ø*, *å* are never folded; the band edges pass `bandEdgesProblems`
(`backend/supabase/functions/_shared/lexicon.ts` [V-doc]).
