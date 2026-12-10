# Dutch (`nl`): frequency vocabulary plan

**Status:** written 9 December 2026 under `docs/languages/STANDARD.md` §2.4. Documents only; no
code or data in the repository changes. It applies `docs/vocabulary-frequency-plan.md` (French)
to Dutch. For the choice of the **primary** list it supersedes the source table in the readiness
brief `docs/languages/nl.md` §2.1: the brief puts CGN and pool captions first, but CGN needs a
signed licence with a separate commercial product, and the pool captions do not exist yet, so
neither can be the licence-checked primary today. The concept map is `docs/curriculum/nl.md`.

**Evidence tags** (STANDARD ground rules). **[V]** read today, 9 December 2026, at the URL named;
**[V computed]** computed today from a file downloaded from the URL named, with the method
stated; **[V-doc]** from the Okiri document named; **[I]** my knowledge, unverified;
*(judgement)* a decision of mine. Licence reasoning is not legal advice (as
`vocabulary-frequency-plan.md` §1.5). Downloads were saved to a private scratch folder, treated
as untrusted data and read only with `python3 -I` scripts; nothing downloaded was executed.
Dutch forms in this file are single words, function words or morphemes, as the standard allows;
no Dutch sentence is written here.

```gate
language: nl
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), nl_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/nl/nl_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement "CC-by-sa-4.0 for content" read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md; legal code §3 and §4 read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Stanza 1.15.1 (code Apache-2.0 [V] https://pypi.org/pypi/stanza/json) with its Dutch model, trained on UD Dutch-Alpino [I] (treebank licence CC BY-SA 4.0 [V] https://universaldependencies.org/treebanks/nl_alpino/index.html); model-weights terms [I]; cross-check spaCy nl_core_news_sm 3.8.0 (CC BY-SA 4.0 [V] https://raw.githubusercontent.com/explosion/spacy-models/master/meta/nl_core_news_sm-3.8.0.json); plus Okiri's own rules for apostrophe clitics, compounds, diminutives and separable verbs (okiri-own)
version_pin: hermitdave/FrequencyWords commit 525f9b560de45753a5ea01069454e72e9aa541c6 (HEAD on 2026-12-09 by git ls-remote); content/2018/nl/nl_full.txt, 15,457,399 bytes, 1,107,145 lines, sha256 50c9691c82d2eb267f6db4ab042cab8fe366f32da958ebae0a220764db1e0cf3
```

**Summary.**
- **Primary: FrequencyWords 2018 `nl_full.txt`** (word-form counts from OpenSubtitles 2018),
  content **CC BY-SA 4.0** [V]. It is spoken-style (film and TV dialogue), matching the map's
  "real speech first" policy [V-doc `docs/curriculum/nl.md` header], large (263,017,508 running
  words, 1,107,145 forms [V computed]) and under a licence the suite allows. Ranks are stable far
  past the C2 target: the form at rank 12,000 still occurs 777 times [V computed].
- **It is not lemmatised** and its tokeniser dropped every apostrophe, so *m'n*, *z'n*, *'t* and
  plurals such as *auto's* arrive split (Build, step 3). Lemmatiser: Stanza with the Dutch model,
  plus Okiri rules.
- **Companions and checks:** wordfreq's Dutch data (CC BY-SA 4.0, includes SUBTLEX-NL by
  permission [V]) as the main rank cross-check; SUBTLEX-NL, CGN and NT2Lex as **internal
  cross-checks only** (licence unread, signed licence, or unreachable today).
- **Future re-rank:** Okiri's own pool-caption counts once they reach the brief's 2M-word target
  [V-doc `docs/languages/nl.md` §2.1], held server-side; spoken CGN counts only if the commercial
  licence is signed and allows derived counts.
- **Targets and bands:** the French defaults, 1k / 2k / 3k / 5k / 8k / 12k lemmas, and band edges
  `[500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]` *(judgement, justified below)*.

---

## Sources

| # | Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|---|
| 1 | **FrequencyWords 2018, `nl/nl_full.txt`** (Hermit Dave) | Word-form counts, lower-cased, no lemmas, apostrophes stripped | OpenSubtitles 2018 (film and TV subtitles) | 1,107,145 forms; 263,017,508 tokens; 599,645 forms occur once [V computed: sum and scan of the count column] | Content CC BY-SA 4.0, code MIT [V README https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md; MIT text read at https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE] | [V] file downloaded today (HTTP 200, pin in the gate block); `nl_50k.txt` also present, 50,000 lines, 650,762 bytes [V] | **Primary** |
| 2 | **wordfreq** (Robyn Speer), Dutch | Blended Zipf frequencies, forms only | Wikipedia, subtitles, news, web, Twitter (5 sources for Dutch, "Large" list) [V README table] | Not counted | Data CC BY-SA 4.0, code Apache [V https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md]; data "unlikely to be updated again" [V same]; the author asks that it not be converted to CSV because attribution gets stripped [V-doc `vocabulary-frequency-plan.md` §1.1] | [V] README read; package not installed | **Companion cross-check**: rank agreement (Checks) and a written-plus-spoken second opinion; never the ranking source (sunset, forms only) |
| 3 | **SUBTLEX-NL** (Keuleers, Brysbaert & New 2010) | Subtitle word frequencies with contextual diversity | Film and TV subtitles, ~44M words [V-doc `docs/languages/nl.md` §2.1, I] | — | **Unread:** the Center for Reading Research site "had to [be] remove[d]" and is "under reconstruction" [V http://crr.ugent.be/]; the old SUBTLEX-NL URL returns 404 [V]. wordfreq states Brysbaert gave permission by e-mail to distribute SUBTLEX lists **within wordfreq** "for any purpose" with credit [V wordfreq README] | Licence of the stand-alone list not verifiable today | **Cross-check internal** only (through wordfreq, which bundles it); never primary, never shipped on its own |
| 4 | **Corpus Gesproken Nederlands (CGN) 2.0.3** (Taalunie, via the Instituut voor de Nederlandse Taal) | Spontaneous and prepared speech NL and BE, transcripts, POS, lexica and frequency lists | ~900 hours spoken Dutch [V] | ~9M words [V-doc `docs/languages/nl.md` §2.1] | "This product is free, but signing a license agreement is required"; "For commercial use, see the commercial product page" [V https://taalmaterialen.ivdnt.org/download/tstc-corpus-gesproken-nederlands/]; commercial terms not read | [V] product page; licence text not read (it is inside the download) | **Cross-check internal**, and only once the licence is signed; a candidate future companion for spoken BE/NL balance if the commercial licence allows derived counts |
| 5 | **NT2Lex** (Tack et al. 2018) | Frequencies graded A1–C1 from Dutch-as-a-foreign-language textbooks | NT2 textbooks and readers | 17,743 words and expressions; 11,999 senses and 8,934 synsets linked to Open Dutch WordNet [V https://aclanthology.org/W18-0514/, abstract read 2026-12-09] | Licence not visible [V-doc same]; https://cental.uclouvain.be/cefrlex/nt2lex/ did not answer in the first pass (connection failed) but was read on the evidence pass: it lists levels A1, A2, B1, B2 and C1 and states no licence for NT2Lex [V cental.uclouvain.be/cefrlex/nt2lex/, read 2026-12-09] | Unverified | **Cross-check internal** for level placement only |
| 6 | **Leipzig Corpora Collection**, Dutch news and web | Word counts from news and web | Leipzig | Not checked | Wiktionary lists Leipzig as "CC BY-4.0" [V https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/Dutch]; Leipzig's own terms **not read**: https://wortschatz.uni-leipzig.de/en/download/Dutch served a "Making sure you're not a bot!" page to scripts and https://downloads.wortschatz-leipzig.de/corpora/ returned 403 [V]. I did not try to get round the check | Licence unverified at source | **Not used** until the terms are read in a browser; then a candidate companion for the written profile (B2+ reading) |
| 7 | **OPUS OpenSubtitles v2018, monolingual `nl`** | Running subtitle text (keeps apostrophes, context for separable verbs) | OpenSubtitles | `https://object.pouta.csc.fi/OPUS-OpenSubtitles/v2018/mono/nl.txt.gz` exists, 990,401,894 bytes, last-modified 17 Nov 2018 [V HTTP HEAD]; not downloaded | No formal licence stated [V-doc `vocabulary-frequency-plan.md` §1.1, inferred there]; the OPUS landing pages returned 404 today [V] | [V] file exists | **Cross-check internal** only (apostrophe-clitic and particle-verb ratios, Build); never ranks, never ships |
| 8 | **UD Dutch-Alpino** and **UD Dutch-LassySmall** | Lemmatised, tagged, parsed text | News (Alpino), Wikipedia (LassySmall) | 208,613 and 297,065 tokens [V UD pages] | "License: CC BY-SA 4.0" on both UD pages [V https://universaldependencies.org/treebanks/nl_alpino/index.html, …/nl_lassysmall/index.html]; Alpino's LICENSE.txt is the CC BY-SA 4.0 text [V]. LassySmall's LICENSE.txt says CC BY-SA 4.0 but links the **by-nc-sa** URLs [V https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-LassySmall/master/LICENSE.txt] | [V] | Lemmatiser training data (via Stanza or spaCy), lemma sanity check and POS shares for ambiguous forms; too small to rank |
| 9 | **Stanza** 1.15.1 | Tokeniser, tagger, lemmatiser with a Dutch model | — | — | Code "Apache License 2.0" [V PyPI; LICENSE https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE]; Dutch default model trained on UD Dutch-Alpino [I] | [V] code licence | **Lemmatiser** |
| 10 | **spaCy `nl_core_news_sm` 3.8.0** | Tagger and lemmatiser | UD Dutch LassySmall v2.8, its NER annotations and UD Dutch Alpino v2.8 [V meta] | — | "CC BY-SA 4.0" [V meta JSON, gate block URL] | [V] | **Lemmatiser cross-check** (disagreements reviewed) |
| 11 | **Okiri pool captions** (manual Dutch captions first, then corrected automatic ones), tagged NL or BE | What learners hear in the feed | Okiri's clip pool | Target ≥ 2M running words [V-doc `docs/languages/nl.md` §2.1] | Counts only, never redistributed [V-doc same]; counts are Okiri's own measurements (okiri-own) *(judgement)* | Not built | **Future re-rank** of bands 1–5, the NL/BE variety tag and particle-verb rejoining |
| 12 | **SoNaR / OpenSoNaR** | Written Dutch, tagged and lemmatised | Many written domains | > 500M words [V-doc `docs/languages/nl.md` §2.1] | Researchers; commercial terms to check [V-doc same] | Not checked today | **Cross-check internal** (difficulty profile) only if terms allow |

**Why this choice.**
- **Licence first.** The primary must allow commercial use and derivatives (STANDARD §2.4).
  Sources 1, 2, 8, 9 and 10 are verified today under licences the suite allows; 11 is Okiri's
  own counts. Sources 3–7 and 12 are unread, need a signed licence, or carry no licence, so they
  are at most internal cross-checks.
- **Spoken first.** The map asks for spoken sources first [V-doc `docs/curriculum/nl.md` header,
  "Frequency-first and real usage"]. FrequencyWords is subtitle dialogue, the same corpus family
  as Lexique 4 for French (OpenSubtitles 2018) [V-doc `vocabulary-frequency-plan.md` §1.1], so
  the French method transfers.
- **Size is not a problem for Dutch.** 263M tokens is close to Lexique 4's 316M [V computed;
  V-doc §1.1]; the form at rank 5,000 occurs 2,554 times and at rank 20,000, 357 times [V
  computed], so every band edge is far above the noise floor.
- **Why not wordfreq as primary.** Sunset, forms only and blended with written sources; useful
  as the independent check (it bundles SUBTLEX-NL), not as the spine.
- **Full file, not `nl_50k.txt`.** The 50k file is a cut of the same counts; the full file keeps
  the long tail needed for the form-to-lemma map (inflected forms of a lemma in the top 12,000
  often rank beyond 50,000) *(judgement)*.

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], whose reading of CC BY-SA 4.0 I re-checked
today against the legal code at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en:
"Share means to provide material to the public…", "Adapted Material means material … derived
from or based upon the Licensed Material…", the ShareAlike condition in Section 3(b) (the
"Adapter's License" and no "Effective Technological Measures") and Section 4 "Sui Generis
Database Rights" (a database that includes "all or a substantial portion" of the contents is
Adapted Material) read as quoted there [V].

| Use | What Okiri must do |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`; clients receive "teach these next" or per-clip band shares) | Nothing is required: the list is used, not shared [V-doc §1.2, inferred there]. Credit anyway. Watch the "insubstantial portions add up" risk if per-clip payloads carry ranks for thousands of lemmas [V-doc §1.2] |
| **B. Bundled rank file** (`nl` lemma, rank, band, part of speech, de/het where the lemmatiser gives it, form-to-lemma map) | Release **that file only** under CC BY-SA 4.0: credit Hermit Dave's FrequencyWords and OpenSubtitles (www.opensubtitles.org) as the corpus; name the commit pin; link the licence; say it was modified (lemmatised, repaired, filtered, re-ranked). No technical measure on it; also publish the same TSV at a public URL, DRM-free [V-doc §1.2] |
| **C. One word's rank shown in the UI** | Nothing on its own; covered by B [V-doc §1.2] |
| **D. Okiri content** (lessons, glosses, examples, app, backend, user data) | Nothing is released. **Glosses and examples live in a separate file keyed by lemma** (for example `Resources/CoreVocabulary.nl.json`), never as columns of the CC BY-SA table [V-doc §1.2, §3.1] |

- **Lemmatiser outputs.** Lemmas produced by Stanza or spaCy models trained on CC BY-SA
  treebanks go into a file that is already CC BY-SA 4.0, so no licence conflict arises either
  way *(judgement)*. Whether model **weights** carry the treebank's licence is open [I]. The
  model is never shipped in the app; it runs in the build tool only.
- **Do not use the LassySmall-only model** for anything that ships until the NC link in its
  LICENSE.txt is resolved (the UD page says CC BY-SA 4.0 [V]; the file links by-nc-sa [V]).
  Stanza's Alpino model is preferred for that reason *(judgement)*; spaCy's model (trained on
  both) is a cross-check only.
- **wordfreq data** (source 2) is CC BY-SA 4.0: if any wordfreq-derived value ever enters the
  shipped file, credit wordfreq and the SUBTLEX-NL authors as its README requires [V]. Planned
  use is checking only, so nothing enters *(judgement)*.
- **Pool-caption counts** (source 11) are Okiri's own measurements; once merged into the shipped
  rank file the file as a whole stays CC BY-SA 4.0, because it is still adapted from source 1
  *(judgement)*.
- **CGN, SUBTLEX-NL (stand-alone), NT2Lex, OPUS v2018, SoNaR** never enter the shipped file or
  the server table; they are used only to find errors *(judgement)*. CGN derived counts need the
  signed commercial licence first.
- **Credits entry** (About → Credits, and the published TSV header): "Dutch word frequencies
  adapted from FrequencyWords by Hermit Dave (CC BY-SA 4.0), built from OpenSubtitles 2018
  (www.opensubtitles.org); lemmatised with Stanza (Apache-2.0). Modified by Okiri. Licence:
  https://creativecommons.org/licenses/by-sa/4.0/". English wording only.
- **For a lawyer before launch:** whether OpenSubtitles' own terms reach a third-party count list
  (FrequencyWords asserts CC BY-SA for its content [V], but the subtitles are not its work) [I];
  the same question is already open for French [V-doc §1.5].

---

## Build

**Order of steps** *(judgement)*:

1. **Fetch and pin** `nl_full.txt` at the commit in the gate block; check the sha256.
2. **Normalise forms.** Unicode NFC; lower-case (the file is already all lower-case: 0 forms
   with a capital [V computed]); typographic apostrophes to `'`; the ligature characters U+0133
   and U+0132 to the two letters *ij* [V-doc `docs/languages/nl.md` §2.3]. 684 forms contain the
   ligature character, for example *zĳn* at rank 19,076 and *hĳ* at 21,008 [V computed]: fold
   their counts into the two-letter forms. Fold the misspelling *eén* into *één* *(judgement)*.
   Stress accents (*één*, *vóór*) are kept as forms but lemmatised to the unaccented lemma except
   *één* (number) *(judgement)*; the diaeresis (*patiënt*, *ideeën*, *geïnteresseerd*) is part of
   the spelling and is kept [V computed: 33 forms with a diacritic in the top 5,000].
3. **Repair the apostrophe clitics.** The list has **no** form containing `'` or `’` in the top
   5,000 [V computed]; the tokeniser split them, leaving single letters ranked high: *n* 35,
   *m* 76, *t* 83, *s* 95, *z* 136, *r* 1,123, *d* 1,277 [V computed]. *m'n*, *z'n*, *'t* and
   *'s* are not in the list at all [V computed]. Rules *(judgement; ratios to be measured in OPUS
   v2018 text, source 7, internally)*:
   - *z* → *z'n* → lemma *zijn* (possessive). *m* → *m'n* (possessive *mijn*) and *'m* (reduced
     *hem*) [I], split by the OPUS ratio. *d* and *r* → *d'r*/*'r*, which stands both for *haar*
     (pronoun and possessive) and for *er* (presentative, locative and with prepositions) [I]:
     split between *haar* and *er* by the OPUS v2018 ratio measured on apostrophe-bearing running
     text (review A9).
   - *n* → the article *'n* (reduced *een*) plus the second half of *m'n* and *z'n*: subtract the
     *m'n* and *z'n* counts and give the rest to *een*.
   - *t* → *'t* → *het*. *k* → *'k* → *ik* [V-doc `docs/languages/nl.md` §2.3 for the forms].
   - *s* → four sources: *'s* as the usual written reduction of *eens* (the modal particle, as in
     the pinned particle list) [I], the *'s* of time adverbs (*'s ochtends*), the plural or genitive
     *-'s* after a vowel (*auto's*, *Anna's*) [V-doc same, I], and a rarer reduced *is* [I]. The
     plural half is already absorbed: *auto* (rank 247) includes the split plurals, which is
     harmless for lemma counting. Split *s* between *eens*, the time adverbs
     and *is* by the OPUS v2018 ratio measured on apostrophe-bearing running text, and drop
     the plural/genitive remainder *(judgement; review A9)*.
   - The reduced forms are also **pinned** (step 7), so their teaching order does not depend on
     the repair.
4. **Filter artefacts, names and English.**
   - **OCR error:** *lk* (rank 421) is the capital I of *Ik* read as lower-case l in subtitle
     OCR [I]; fold it into *ik*. Search the top 12,000 for other l/I swaps *(judgement)*.
   - **Abbreviations and short forms:** *mr*, *ms*, *st*, *km*, *tv*, *wc* are in the top 2,300
     [V computed]; keep *tv*, *wc*, *km* as words, map titles to their full forms, review the rest.
     No form with a digit appears in the top 5,000 [V computed].
   - **Proper nouns:** the list is lower-cased, so capitals cannot find them. Use a names list
     (Wikipedia titles of people and places) plus a hand pass of the top 5,000. Found: *john*
     559, *jack* 579, *sam* 615, *charlie* 743, *michael* 751, *frank* 763, *mike* 854, *david*
     856, *peter* 858, *tom* 862, *james* 918, *harry* 1,009, *tucker* 5,000, *allie* 12,000; *new*
     627 and *york* 794 [V computed]. Flag `name`; keep country names learners need (*italië*,
     *californië* appear in the top 5,000 [V computed]) in a pinned geography list instead.
   - **English lines:** *the* 489, *i* 1,023, *you* 1,267, *it* 2,184, *my* 2,611 [V computed]
     are English artefacts; drop forms found in an English lexicon and not in the Dutch lexicon.
     Keep forms that are also Dutch (*is*, *in*, *of*, *me*, *op*) after review; *to* (1,849)
     is dropped *(judgement)*. *oké* (107), *ok* (622), *okay* (1,514), *sorry* (199), *yeah* (1,610) [V
     computed] are English insertions in Dutch speech [I]: *oké* and *sorry* are established
     with Dutch spelling or use and are kept [I]; *ok* and *okay* fold into *oké*; *yeah* is tagged
     English and kept out of the ranking, as the map says for English insertions [V-doc
     `docs/curriculum/nl.md` §3].
   - **Genre bias** (crime and action subtitles): *agent* 401, *kapitein* 633, *rechercheur*
     1,062, *sheriff* 1,120, *majesteit* 1,911 [V computed]. Teaching rank (not coverage rank)
     moves a reviewed genre list below rank 3,000 *(judgement)*, as French §3.6 does [V-doc].
   - **Strong language:** *verdomme* 316, *klootzak* 594, *shit* 921, *kanker* 1,971 (also the
     disease word), *godverdomme* 2,280, *fuck* 2,464 [V computed]. Flag `vulgar`: never taught
     proactively, register label on tap; they feed only `strong-language-awareness` (C1,
     recognition only) [V-doc map]. The flag is **sense-level** for dual-use forms (review B24):
     *kanker* stays teachable in its medical sense for `health-vocab` (A2) and
     `science-environment-vocab` (B2), and only the curse use carries the high-offence label;
     the review of the list adds any other dual-use form it finds *(judgement)*. The disease-based curses are a separate high-offence flag [V-doc
     map, `strong-language-awareness`].
   - **Interjections and hesitations** (*oh*, *uh*, *eh*, *ah*, *um*, *ha*) [V computed in the
     top 2,300]: flag `interjection`; coverage rank only.
5. **Lemmatise** each form out of context with Stanza (Dutch, Alpino model), cross-checked
   against spaCy `nl_core_news_sm`; disagreements on the top 12,000 lemmas go to a review list.
   Then Okiri's rules:
   - **Ambiguous forms** are split by part-of-speech shares measured in the UD Dutch treebanks
     (source 8), later in pool captions: *zijn* (verb and possessive), *was* (verb and noun),
     *haar* (pronoun and noun), *er*, *dat* and *die* (several functions) [I for the ambiguities].
     *je* (subject, object and possessive) and *ze* (singular and plural) are kept as single
     lemmas with a function note, since the map teaches them together [V-doc map,
     `personal-pronouns-full-and-reduced`].
   - **Reduced forms** to full lemmas: *ie* (rank 431) → *hij* [I]; *m'n*, *z'n*, *d'r* as in
     step 3.
   - **Diminutives** count with their base unless lexicalised or the usual form [V-doc map §3]:
     a reviewed exception list keeps its own lemma for words such as *meisje* (rank 301) and the
     drink and moment words *biertje* (2,074) and *kopje* (3,058) [V computed for ranks; I for
     which are lexicalised] (native check). *liefje* sits at rank 1,000 [V computed].
   - **Compounds** (written as one word): a rule-based splitter of Okiri's own (longest known
     head from the right, linking *-s-* and *-e(n)-*, both parts in the lexicon) *(judgement)*.
     A transparent compound adds its count to its head for the **coverage** of the parts, but
     keeps its own row; an opaque compound is its own lemma [V-doc map §3]. Only four hyphenated
     forms are in the top 5,000 (*e-mail*, *e-mails*, *make-up*, *ex-vrouw*) [V computed]: keep
     them as words.
   - **Separable verbs** cannot be rejoined from a form list: in main clauses the particle is
     counted under *op*, *aan*, *uit* and the verb under its base [I]. Joined forms (infinitives,
     participles with *-ge-*, verb-final clauses) do count under the particle verb. So particle
     verbs are **under-ranked** and their bases and particles over-ranked. Flag
     `split_underestimate`; correct with a rejoining ratio measured on running text (OPUS v2018
     internally, then pool captions) *(judgement)*. Until then the teaching order of particle
     verbs comes from the map concepts `separable-verbs` and `particle-verb-families` [V-doc map].
6. **Rank** lemmas by summed counts; keep two ranks, as French §3.6 [V-doc]: the **coverage
   rank** (raw) and the **teaching rank** (genre and `vulgar` adjustments, pinned lists).
7. **Hand-pinned lists** (teaching rank fixed at the top of their band, whatever the counts). A
   pinned item's band is the band of the lowest-level concept that teaches it, not its count band
   (review B23): numbers, pronouns, possessives, function words, greetings, days, months, seasons
   and colours band 1 (A1); ordinals band 1 (A1, `numbers-time`); *even*, *maar*, *eens* band 3
   (A2, `softening-even-maar-eens`); the other modal particles band 4 (B1, `modal-particles`);
   *men* band 4 (B1, recognised) *(judgement)*:
   - **Numbers** 0–20, tens, *honderd*, *duizend*, ordinals, and the clock words *half*, *kwart*,
     *voor*, *over* [V-doc map `numbers-time`].
   - **Pronouns**, full and reduced: *ik*, *jij*/*je*, *u*, *hij*, *zij*/*ze*, *het*, *wij*/*we*,
     *jullie*, *zij*/*ze*; object forms; *men* (recognised B1) [V-doc map].
   - **Possessives**, full and reduced: *mijn*/*m'n*, *jouw*/*je*, *zijn*/*z'n*, *haar*/*d'r*,
     *ons*/*onze*, *jullie*, *hun*, *uw* [V-doc map `possessives-and-reduced-forms`].
   - **Function words:** *de*, *het*, *een*, *geen*, *niet*, *er*, the question words *wat*,
     *wie*, *waar*, *wanneer*, *hoe*, *hoeveel*, *waarom*, *welk*, *welke* [V-doc map].
   - **Modal particles:** *toch*, *wel*, *nou*, *hoor*, *even*, *maar*, *eens*, *gewoon* [V-doc
     `docs/languages/nl.md` §2.2]; their ranks are already high (*toch* 96, *wel* 47, *nou* 104,
     *hoor* 278, *even* 114, *gewoon* 116 [V computed]).
   - **Greetings and politeness:** *hoi*, *hallo*, *dag*, *doei*, *dank*, *bedankt*, *alsjeblieft*,
     *alstublieft* [I] (native check of the set).
   - **Days, months, seasons** and **colours** (map A1 concepts) [V-doc map].
8. **Variety tag.** Each lemma NL, BE or shared [V-doc brief §2.2 step 3]. FrequencyWords mixes
   both and is probably Netherlands-heavy [I]; Belgian lexis is under-ranked and is taken from a
   reviewed **NL–BE pair file**, not from these counts *(judgement; review B22)*. The map has no
   such list today (its `flemish-everyday-recognition` row is a description), so the file is
   authored and reviewed under `flemish-everyday-recognition` and `synonym-precision`, or built
   from Van Dale or Taalunie labels if a licence allows; owner decision, map §6 call 15. Location
   and format: `docs/curriculum/frequency/nl-variants.tsv`, columns `lemma_nl`, `lemma_be`,
   `concept_id`, `note`. Until it exists, step 8 tags only the lemmas the notes name and the
   variant-pair feed rule is off.
9. **Output** the CC BY-SA TSV (columns as French §3.1 [V-doc]: `lemma`, `rank`, `coverage_rank`,
   `pos`, `band`, `flags`, plus `article` (de/het) and `variety`), the form-to-lemma map, and the
   licence file. Glosses go to the separate Okiri file (Licence obligations, D).

**Version pin.** Commit `525f9b560de45753a5ea01069454e72e9aa541c6`, file size 15,457,399 bytes,
sha256 `50c9691c…1e0cf3` (gate block). The build script refuses a file whose checksum differs.

---

## Targets and bands

**Cumulative lemma targets** (receptive), the French defaults of curriculum-map D5 [V-doc
`docs/curriculum/nl.md` §3; `vocabulary-frequency-plan.md` §3.7]:

| Level | Cumulative lemma target | Band "owned" (teaching rank) | Form coverage of the raw list at that many **forms** |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | 81.3% |
| A2 | ~2,000 | 1,001–2,000 | 85.9% |
| B1 | ~3,000 | 2,001–3,000 | 88.3% |
| B2 | ~5,000 | 3,001–5,000 | 90.9% |
| C1 | ~8,000 | 5,001–8,000 | 93.1% |
| C2 | ~12,000 | 8,001–12,000 | 94.6% |

The coverage column is [V computed]: cumulative sum of the count column of the top *N* raw forms
divided by the total of 263,017,508 tokens, with no filtering, no lemmatisation and no repair.
These are **form** figures: lemma coverage at the same N is higher, because one lemma covers
several forms (the French lemma curve reaches 88.5% at 1,000 [V-doc §3.7]). They also include
names, English and interjections. Recompute on lemmas after the build (Checks).

**Why the French defaults for Dutch.** *(judgement)*
- Same corpus type and size class as French (subtitles, ~263M vs ~316M tokens), so the curves
  are comparable.
- Dutch compounds are written as one word, which spreads the tail over more forms than French;
  this argues for counting transparent compounds as known when their parts are known (map §3),
  not for raising the targets. The targets stay as planning numbers, not research findings
  [V-doc map §3].
- The map already states these targets [V-doc `docs/curriculum/nl.md` §3].

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.nl.bandEdges`:

```
[500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

- Seven edges, ascending, band 8 beyond 12,000, matching the format the backend tests expect
  (`languages_test.ts`: "edges of bands 1…7; band 8 is beyond") [V-doc, read today] and the
  device rule `(bandEdges.firstIndex { rank <= $0 } ?? bandEdges.count) + 1` [V-doc
  `ios/Okiri/Models/TargetLanguageConfig.swift`, read today].
- Identical to French's edges [V-doc `TargetLanguageConfig.swift` and `_shared/config.ts`], so
  `rareRankThreshold` (2,000) and the common-band ceiling behave the same *(judgement)*.
- Wiring them is runtime-gate work, not this file (STANDARD §4.2).

---

## Lessons and feed

**How ranks feed the map's vocabulary concepts.** Band numbers are those of the edges above
(band 1 = ranks 1–500, 2 = 501–1,000, 3 = 1,001–2,000, 4 = 2,001–3,000, 5 = 3,001–5,000,
6 = 5,001–8,000, 7 = 8,001–12,000, 8 = beyond). Within each concept, new items are seeded in
teaching-rank order, lowest first (`vocabulary-frequency-plan.md` §3.3 [V-doc]). **Situational
words** a concept needs are taught at the concept's level whatever their rank (French §3.7
exception [V-doc]). Concept ids and levels are from `docs/curriculum/nl.md` [V-doc].

| Concept(s) | Level | Draws first from | Notes |
|---|---|---|---|
| `everyday-vocab`, `common-verbs`, `common-adjectives` | A1 | bands 1–2 | The spine of A1 (ranks 1–1,000, matching the notes since 2026-12-09, review B25); `common-verbs` marks separable and irregular verbs (the `split_underestimate` flag, Build 5) |
| `numbers-time`, `days-months-seasons`, `colors-vocab` | A1 | pinned lists | Closed sets, taught whole |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` | A1 | bands 1–3, then situational | Theme sets; band-3 words only as situational exceptions (French §3.7 [V-doc]); each noun with *de* or *het* (`de-vs-het`); lexicalised diminutives from the exception list for drinks and snacks |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `confusable-verbs` | A2 | band 3, then bands 1–2 not yet taught, then situational | `daily-routine-vocab` depends on particle-verb rejoining; until then its verbs are chosen from the map, ordered by joined-form rank |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `particle-verb-families` | B1 | band 4, then gaps below | `technology-internet-vocab` uses the English-loan tag (loans with Dutch inflection count as Dutch lemmas [V-doc map §3]); `false-friends` is keyed by native language (en, es, zh-Hans, hi, pt-BR, fr) and is not rank-driven |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building` | B2 | band 5, then gaps below | Subtitle ranks under-rate news words; once a written companion is licensed (Leipzig, if verified) the written rank breaks ties *(judgement)*. `word-building` uses the compound splitter's head and affix counts |
| `academic-lexicon`, `synonym-precision`, `colloquial-lexicon`, `proverbs-and-references` | C1 | band 6 | `colloquial-lexicon` draws on subtitle-heavy informal words and the English-insertion tag; `proverbs-and-references` is not rank-driven |
| `connotation-and-nuance`, `rare-and-literary-lexicon` | C2 | bands 7–8 | `rare-and-literary-lexicon` needs a written source; until one is licensed it is authored from the map and DBNL public-domain texts [V-doc `docs/content-sources/by-language/germanic-nordic.md` §2] |
| `strong-language-awareness` | C1 | `vulgar` flag only | Recognition only, never in exercises [V-doc map] |

Grammar concepts that carry vocabulary (`de-vs-het`, `diminutive-je`, `plurals-en-and-s`,
`compound-nouns`, `quantifiers-and-measure-phrases`, the prepositional-verb concepts) take their
example words from bands 1–3 so that the grammar is practised on frequent words *(judgement)*.

**A core-words track** alongside the concepts, as French §3.3 [V-doc]: approved core-word cards
seeded in teaching-rank order, because 42 vocabulary concepts cannot carry 12,000 lemmas.

**The feed** (French §3.4 [V-doc], applied unchanged):
- **Pre-teaching:** for learners below the pre-teach level, up to `preTeachWordsPerClip` lemmas
  from the clip window that are unknown, unflagged, inside the learner's next-words window and
  most frequent; the example is the clip's own line.
- **Clip ranking:** clip comprehensibility from the token-weighted coverage of the clip's lemmas
  (`lemma_ids` and `freq_profile` per clip from `enrich`, which reads `lemma_rank`); the rare
  share uses `rareRankThreshold` 2,000 on lemma ranks.
- **Tap card:** rank badges for the top 100, 500, 1,000 and 2,000; a "rare word" note above
  `tapRareWordRank`; `vulgar` lemmas get a register label, never a badge; a *de*/*het* colour cue
  on tapped nouns as the brief proposes [V-doc `docs/languages/nl.md` §2.3].
- **Dutch-specific:** the device lemmatiser must rejoin separable verbs within a caption line
  (particle at the end of the clause) before looking up ranks, or the feed will over-rate clips
  full of particle verbs as easy *(judgement)*; and NL/BE variant pairs count as one known item
  before B1 [V-doc map §3], once the pair file of Build step 8 exists.

---

## Checks

**Computed today** (from `nl_full.txt`, pin above; scripts read the file with `python3 -I`):
- Size: 1,107,145 forms, 263,017,508 tokens, 599,645 forms with count 1 [V computed].
- Counts at the band edges: rank 1,000 → 19,057; 3,000 → 4,843; 5,000 → 2,554; 8,000 → 1,389;
  12,000 → 777; 20,000 → 357; 50,000 → 78 [V computed]. All edges are well-sampled.
- Raw form coverage: top 1,000 forms 81.3%, 2,000 85.9%, 3,000 88.3%, 5,000 90.9%, 8,000
  93.1%, 12,000 94.6%, 20,000 96.2%, 50,000 98.1% [V computed: cumulative counts over total].
- The top ten forms are *ik*, *je*, *het*, *de*, *dat*, *is*, *een*, *niet*, *en*, *van* [V
  computed]: first-and-second-person dialogue words lead, as expected of subtitles.

**Known data problems** (all [V computed] unless tagged):
1. Apostrophes stripped: clitics split into single letters and *-'s* plurals split (Build 3).
2. All lower-case: names cannot be found by capitals; at least 11 English first names in the top 1,000
   (Build 4).
3. English lines from untranslated subtitle parts (*the*, *i*, *you*).
4. OCR error *lk* for *ik* at rank 421 [I for the cause].
5. 684 forms with the *ij* ligature character.
6. Genre skew towards crime and action, and strong language high in the list.
7. Not lemmatised; separable verbs cannot be rejoined from a form list.
8. NL and BE not separated; probably Netherlands-heavy [I].
9. OpenSubtitles 2018 is eight years old: recent loans and slang are under-ranked [I]; pool
   captions fix this later.

**Cross-checks to run after the build** *(judgement; none run today)*:
- **wordfreq Dutch** (source 2): rank overlap of the top 1,000 and top 5,000 lemmas after
  lemmatising both (target: French saw ~92% top-1,000 agreement between two subtitle lists
  [V-doc §1.1]; expect lower against a blended list). Large disagreements go to review.
- **SUBTLEX-NL** (through wordfreq or the archived CRR site, internal only) and **CGN**
  spontaneous components (once licensed): same overlap test; CGN also gives the spoken NL/BE
  balance.
- **NT2Lex** (internal, if reachable): does each map level's band hold mostly words NT2Lex puts
  at or below that level? Flags placement outliers, not ranks.
- **Lemmatiser agreement:** Stanza vs spaCy on the top 12,000 forms; report the disagreement
  rate and review the top 2,000 by hand.
- **Repair ratios:** the apostrophe-clitic ratios (*s* → *eens* / time adverbs / *is*; *d*, *r* →
  *haar* / *er*; *m* → *mijn* / *hem*) and particle-verb ratios measured on OPUS v2018 running
  text (internal) and logged with the build.
- **Lemma coverage curve:** recompute the table in Targets and bands on lemmas, after filters,
  and replace the form figures.
- **Map audit:** every map vocabulary concept gets at least its band's share of top-ranked
  lemmas; top-1,000 lemmas with no concept go to the core-words track (French §2.4 method
  [V-doc]).
