# Finnish (`fi`): frequency vocabulary plan

**Status:** written 9 December 2026 under `docs/languages/STANDARD.md` §2.4. Documents only; no
code or data in the repository changes. It applies `docs/vocabulary-frequency-plan.md` (French)
to Finnish and refines the source table in the readiness brief `docs/languages/fi.md` §2, which
it supersedes for the choice of the primary list (see "Why this choice"). The concept map is
`docs/curriculum/fi.md`.

**Evidence tags** (STANDARD ground rules). **[V]** read today, 9 December 2026, at the URL named;
**[V computed]** computed today from a file downloaded from the URL named, with the method
stated; **[V-doc]** from the Okiri document named; **[I]** my knowledge, unverified;
*(judgement)* a decision of mine. Licence reasoning is not legal advice (as
`vocabulary-frequency-plan.md` §1.5). Downloads were saved to a private scratch folder, treated
as untrusted data and read only with `python3 -I` scripts; nothing downloaded was executed.

```gate
language: fi
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), fi_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/fi/fi_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement "CC-by-sa-4.0 for content" read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md; legal code read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Stanza 1.15.1 (code Apache-2.0 [V] PyPI) with its Finnish model trained on UD Finnish-TDT (CC BY-SA 4.0 [V]); model-weights terms [I]; Omorfi (GPL-3.0 [V]) server-side only for compound segmentation; plus Okiri's own colloquial-to-standard normaliser and clitic rules (okiri-own)
version_pin: hermitdave/FrequencyWords commit 525f9b560de45753a5ea01069454e72e9aa541c6 (HEAD on 2026-12-09 by git ls-remote); content/2018/fi/fi_full.txt, 38,799,181 bytes, 2,492,889 lines, sha256 d8c3cb8cef36a6c4c5a5059a04695725f95f7adb83ea6ab757a5414d3f2cf76c
```

**Summary.**
- **Primary: FrequencyWords 2018 `fi_full.txt`** (OpenSubtitles 2018 word-form counts), content
  **CC BY-SA 4.0** [V]. It is large: **131,792,369 running words, 2,492,889 word forms**, of which
  502,073 occur 5 times or more [V computed]. It is the only Finnish list I could verify today
  that is spoken-style, downloadable and under a licence the suite allows.
- **Its two weaknesses are Finnish-specific.** (1) It counts **word forms**, and Finnish
  inflects heavily: the top 1,000 forms cover only 58.9% of the corpus's tokens [V computed], so
  every count must go through a lemmatiser. (2) Finnish subtitles are written in **kirjakieli**:
  *hän* is rank 5 while spoken *mä* is rank 532, and *mä* occurs about 4% as often as *minä* [V
  computed]. The list therefore ranks lemmas well but under-ranks the spoken forms the map
  teaches from A1 [V-doc `docs/curriculum/fi.md`, "Variety, orthography and the two-track
  decision"].
- **Companion: Finnish Wikipedia** (dump of 1 December 2026), CC BY-SA 4.0 and GFDL [V], for the
  written profile and B2+ topic vocabulary.
- **Spoken re-rank (the brief's primary, now the second stage):** Okiri's own pool-caption and
  Scribe-transcript counts once they reach the brief's 2M-word target [V-doc
  `docs/languages/fi.md` §2.1], held server-side. They decide the order of puhekieli forms and
  re-rank bands 1–5.
- **Internal cross-checks only:** Suomi24 (CLARIN ACA+NC per the brief [V-doc]), the newspaper
  frequency lexicon *taajuussanasto9996* (CC BY-ND-NC 1.0 [V]), the Kotus Parole form list
  (licence page blocked today), OPUS OpenSubtitles v2024 (no licence stated [I]).
- **Rejected:** wordfreq as primary (sunset, forms only, the author asks that it not be converted
  [V]); Leipzig (bot wall today, licence unread).

---

## Sources

| # | Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|---|
| 1 | **FrequencyWords 2018, `fi/fi_full.txt`** (Hermit Dave) | Word-form counts, lower-cased, no lemmas, apostrophes and hyphens stripped | OpenSubtitles 2018 (film and TV subtitles, mostly translated) | 2,492,889 forms, 131,792,369 tokens [V computed: sum of the count column]; OPUS lists 64,439 Finnish documents for v2018 [V https://opus.nlpl.eu/opusapi/?corpus=OpenSubtitles&source=fi&preprocessing=mono&version=v2018] | Content CC BY-SA 4.0, code MIT [V README; MIT text read at https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE] | [V] file downloaded today (HTTP 200, pin in the gate block) | **Primary** |
| 2 | **Finnish Wikipedia** dump `fiwiki-latest-pages-articles.xml.bz2` | Running encyclopedic text to count and lemmatise | Wikipedia | 995,405,825 bytes compressed, dated 01-Dec-2026 [V https://dumps.wikimedia.org/fiwiki/latest/]; token count not computed | "GNU Free Documentation License (GFDL) and the Creative Commons Attribution-Share-Alike 4.0 License" [V https://dumps.wikimedia.org/legal.html] | [V] listing and licence page read; dump not downloaded | **Companion**: written profile, B2–C2 topic words, tie-breaks beyond rank 8,000 |
| 3 | **Okiri pool captions** (manual Finnish captions first, then corrected automatic captions) and **Scribe transcripts** of radio and podcasts | What learners hear in the feed, in puhekieli | Okiri's clip pool and transcripts | Targets ≥ 2M running words and 20–50 h [V-doc `docs/languages/fi.md` §2.1] | Counts only, never redistributed [V-doc same]; counts are Okiri's own measurements (okiri-own) *(judgement)* | Not built | **Spoken re-rank**: order of puhekieli forms from the start, bands 1–5 once large enough |
| 4 | **UD Finnish-TDT** | Lemmatised, tagged, parsed text | Mixed genres [I] | 201,949 tokens, 15,136 sentences [V https://universaldependencies.org/treebanks/fi_tdt/index.html] | "License: CC BY-SA 4.0" [V same page] | [V] | Lemmatiser training data (via Stanza) and lemma sanity check; too small to rank |
| 5 | **Stanza** 1.15.1 | Tokeniser, tagger, lemmatiser with a Finnish model | — | — | Code Apache-2.0 [V https://pypi.org/pypi/stanza/json]; default Finnish model trained on source 4 [I] | [V] code licence | **Lemmatiser** (in context) |
| 6 | **Turku neural parser pipeline** | Finnish parser and lemmatiser | — | — | Apache-2.0 [V https://raw.githubusercontent.com/TurkuNLP/Turku-neural-parser-pipeline/master/LICENSE]; model terms [I] | [V] code licence | **Alternative lemmatiser**; pick by the bake-off in Checks |
| 7 | **Omorfi** | Morphological analyser: compound boundaries, derivations, all readings | — | — | GPL-3.0 [V https://raw.githubusercontent.com/flammie/omorfi/master/COPYING] | [V] | **Compound splitter and analyser, server-side build tool only**; never shipped in the app |
| 8 | **Voikko** (libvoikko 4.3) | Analyser and spell checker | — | — | GPLv2+ / LGPLv2+ / MPL 1.1 per PyPI classifiers [V https://pypi.org/pypi/libvoikko/json] | [V] classifiers | Fallback analyser, server-side only |
| 9 | **wordfreq** (rspeer) | Blended word-form frequencies (Wikipedia, subtitles, news, web, Twitter, Reddit) | Many, to about 2021 | — | Data CC BY-SA 4.0, code Apache [V https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md]; "the data is unlikely to be updated again" [V same]; the author says conversion to CSV "does not follow the CC-By-SA license" [V same] | [V]: Finnish `fi` is in its table with 6 sources, "Large" [V same] | **Cross-check internal** (written-profile sanity); not primary: sunset, forms only, its subtitle part overlaps source 1 |
| 10 | **Kotus, *Frequency List of Written Finnish Word Forms*** (Parole) | Written word forms | Finnish Parole corpus | 17M running words [V https://www.kielipankki.fi/?p=17145] | Licence on the metadata record http://urn.fi/urn:nbn:fi:lb-20140730146: **not read**, the record and kaino.kotus.fi returned a Cloudflare JavaScript check (403) today [V] | Licence unverified | **Cross-check internal** until the licence is read in a browser |
| 11 | **Frequency Lexicon of the Finnish Newspaper Language** (*taajuussanasto9996*) | Newspaper **lemma** frequencies (already lemmatised) | Newspapers | 9,996 lemmas from 43,999,826 words, compiled 2004 [V README, read 2026-12-09] | "License: CC BY-ND-NC 1.0" [V https://www.kielipankki.fi/download/taajuussanasto9996/README.txt] | [V] | **Cross-check internal** only (NC and ND): the only lemma-level cross-check, for the lemmatiser bake-off and the top-1,000 lemma overlap; never ranks, never ships |
| 12 | **Suomi24 corpus** (Kielipankki) | Written colloquial Finnish from forums | Suomi24 | about 123M tokens (2015 version) [V-doc `docs/languages/fi.md` S14] | Versions PUB or ACA per https://www.kielipankki.fi/corpora/suomi24 [V]; CLARIN ACA+NC for the versions the brief read [V-doc]; the brief's licence URL returned 404 today [V] | Partly verified | **Cross-check internal** for puhekieli spellings only; never ranks, never ships |
| 13 | **Lahjoita puhetta** (Donate Speech) | Colloquial spontaneous speech, transcribed | Kielipankki | about 1,600 h transcribed [V-doc `docs/languages/fi.md` S11] | Commercial use for a licence fee [V-doc same] | Not checked today | **Future spoken re-rank** only if a commercial licence is bought (owner decision) |
| 14 | **OPUS OpenSubtitles v2024, monolingual `fi`** | Running subtitle text | OpenSubtitles | 139,983 documents [V https://opus.nlpl.eu/opusapi/?corpus=OpenSubtitles&source=fi&preprocessing=mono&version=latest]; not downloaded | No licence stated for OpenSubtitles data [I] | [V] API read | **Cross-check internal** (running text for clitic and compound rules); never ranks, never ships |
| 15 | **Leipzig Corpora Collection**, Finnish | Word counts from news and web | Leipzig | Not checked | CC BY 4.0 per a search summary [V-doc `docs/languages/fi.md` S15b]; https://wortschatz.uni-leipzig.de/en/download/Finnish served an "Anubis" bot check today and https://downloads.wortschatz-leipzig.de/corpora/ returned 403 [V]. I did not try to get round either | Licence unverified | **Not used** until the terms are read in a browser |
| 16 | **SUBTLEX-style list for Finnish** | — | — | — | — | None known to me [I] | — |

**Why this choice.**
- **Licence first.** The primary must allow commercial use and derivatives (STANDARD §2.4).
  Sources 1, 2, 4 and 9 are verified today as CC BY-SA 4.0; 3 is Okiri's own counts; 10, 11, 12,
  13, 14 and 15 are NC, ND, fee-based or unverified, so they are at most internal cross-checks.
- **Why not the brief's order (pool captions first).** The brief made pool captions the primary
  ranking source [V-doc `docs/languages/fi.md` §2.1]. They do not exist yet, and the gate needs a
  verified licensed source today. Source 1 gives the lemma ranks now; sources 3 (and 13 if
  licensed) decide the **spoken** order later. This keeps the brief's principle, real speech
  first, as the re-rank stage *(judgement)*.
- **Spoken-style, not spoken.** Of the allowed sources only FrequencyWords is dialogue
  (subtitles); Wikipedia is written. But subtitles are kirjakieli (Checks, problem 2), so the
  list ranks *which lemmas* well and *which spoken forms* badly.
- **Size is not the problem.** 131.8M tokens is about 40% of Lexique 4's 316M-word subtitle
  corpus [V-doc `vocabulary-frequency-plan.md` §1.1] [V computed]; the form at rank 12,000 still
  occurs 830 times [V computed], so ranks to band 8 are stable. The Wikipedia companion is for
  register, not for size.
- **`fi_full.txt`, not `fi_50k.txt`.** Finnish needs the long tail: rank 50,000 still occurs 135
  times [V computed], and many inflected forms of a band-3 lemma sit below form rank 50,000 [I].

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], whose reading of CC BY-SA 4.0 I re-checked
today against the legal code at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en: the
page grants the right to "produce, reproduce, and Share Adapted Material" and has Section 3
"License Conditions", the "Adapter's License" definition and Section 4 "Sui Generis Database
Rights"; it has no NonCommercial term [V].

| Use | What Okiri must do |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`; clients receive "teach these next" or per-clip band shares) | Nothing is required: the list is used, not shared [V-doc §1.2, inferred there]. Credit anyway. Watch the "insubstantial portions add up" risk if per-clip payloads carry ranks for thousands of lemmas [V-doc §1.2] |
| **B. Bundled rank file** (`fi` lemma, rank, band, part of speech, form-to-lemma map, colloquial-variant map) | Release **that file only** under CC BY-SA 4.0: credit Hermit Dave's FrequencyWords and OpenSubtitles (www.opensubtitles.org) as the corpus, and Wikipedia contributors for the companion counts; name the commit pin; link the licence; say it was modified (lemmatised, normalised, filtered, merged, re-ranked). No technical measure on it; also publish the same TSV at a public URL, DRM-free [V-doc §1.2] |
| **C. One word's rank shown in the UI** | Nothing on its own; covered by B [V-doc §1.2] |
| **D. Okiri content** (lessons, glosses, examples, app, backend, user data) | Nothing is released. **Glosses live in a separate file keyed by lemma**, never as columns of the CC BY-SA table [V-doc §1.2] |

- **Form-to-lemma map in the bundle.** For Finnish this map is large (hundreds of thousands of
  inflected forms) [I]. It is derived from source 1's forms, so if it ships it is part of the CC
  BY-SA file (case B) *(judgement)*. The lighter option is to keep the map server-side and ship
  only lemma ranks; tap-to-learn already calls the server for Finnish analysis [I].
- **Merging two CC BY-SA 4.0 sources** gives a CC BY-SA 4.0 adapted database; the Wikipedia GFDL
  option is not used *(judgement)*. Wikipedia's dual licence lets Okiri choose CC BY-SA 4.0 [V
  https://dumps.wikimedia.org/legal.html].
- **Lemmatiser outputs.** Stanza and the Turku pipeline are Apache-2.0 [V]; their outputs carry
  no licence condition [I]. The Finnish model is trained on UD Finnish-TDT (CC BY-SA 4.0 [V]);
  whether lemma labels produced by a model trained on it are "Adapted Material" is unsettled
  [I]; the rank file is CC BY-SA 4.0 anyway, so nothing changes for case B *(judgement)*.
- **GPL tools stay on the server.** Omorfi (GPL-3.0 [V]) and Voikko (GPL/LGPL/MPL [V]) are build
  tools run server-side; running them is not distribution [V-doc `docs/languages/fi.md` §2.2,
  I]. They are **never linked into the iOS app**. Their outputs (segmentations) are data, not
  code, and are not GPL-covered [I].
- **Pool-caption counts** (source 3) are Okiri's own measurements of clips it links; once merged
  into the shipped rank file the file as a whole stays CC BY-SA 4.0 because it is still adapted
  from source 1 *(judgement)*.
- **Sources 10–15** never enter the shipped file or the server table; they are used only to find
  errors *(judgement)*.
- **Credits entry** (About → Credits, and the published TSV header): "Finnish word frequencies
  adapted from FrequencyWords by Hermit Dave (CC BY-SA 4.0), built from OpenSubtitles 2018, and
  from Finnish Wikipedia (CC BY-SA 4.0); lemmatised with Stanza (Apache-2.0), model trained on
  UD Finnish-TDT (CC BY-SA 4.0). Modified by Okiri. Licence:
  https://creativecommons.org/licenses/by-sa/4.0/". English wording only; no Finnish text is
  authored here.
- **For a lawyer before launch:** whether OpenSubtitles' own terms reach a third-party count list
  (FrequencyWords asserts CC BY-SA for its content [V], but the subtitles are not FrequencyWords'
  work) [I]; whether a shipped form-to-lemma map of this size is a "substantial portion" [I].

---

## Build

**Order of steps** *(judgement)*:
1. **Fetch and pin** `fi_full.txt` at the commit in the gate block; check the sha256.
2. **Normalise forms:** Unicode NFC; lower-case; typographic apostrophes to `'` (as
   `normaliseForm` in `backend/supabase/functions/_shared/lexicon.ts` does [V-doc, from the
   Afrikaans plan]).
   - **Never fold *ä* to *a* or *ö* to *o*:** they are separate letters and change the word [V-doc
     `docs/languages/fi.md` §2.2]; *å* is kept for Swedish names [I].
   - ***š* and *ž*** in loans: no form in the top 50,000 contains either [V computed], so the
     list writes them some other way (*sh*, *s*) [I]; map *sh* spellings of known loans to the
     *š* lemma from the lemmatiser lexicon *(judgement)*.
   - **Hyphens are stripped** in the list: no form in the top 5,000 has one [V computed]. Hyphen
     compounds (abbreviation plus word, vowel-meeting compounds) arrive as two forms or joined;
     treat both through the compound splitter (step 5) [I].
3. **Filter artefacts and names.**
   - **Site credits:** *subheaven.org* (2,624) and *subfinland.org* (2,850) are the only non-letter
     forms in the top 3,000; there are no forms with digits in the top 5,000 [V computed]. Drop
     forms with dots or digits; numbers come from the pinned list.
   - **English lines:** *sir* (365), *the* (973), *mr* (1,081), *a* (1,373), *i* (1,911), *of*
     (2,441) are English artefacts [V computed]. Drop forms found in an English lexicon and not in
     the Finnish lexicon. **Keep forms that are also Finnish:** *on* (rank 1, a form of *olla*),
     *me* (67, we), *no* (129, the discourse particle) [V computed ranks; I for their Finnish
     status]. *ok* (1,283) and *okei* (350) are loans used in Finnish speech [I]; keep them, tagged
     for `everyday-slang-and-loans` [V-doc map].
   - **Proper nouns:** the list is lower-cased, so capitals cannot find them. Names in the top
     1,000: *john*, *jack*, *michael*, *sam*, *frank*, *charlie*, *tom*, *david*, *george*,
     *mike*, *peter*, *new* [V computed]. Use a names list (Wikipedia titles of people and places,
     source 2) plus a hand pass of the top 5,000. **Do not drop *anna*** (rank 89): it is also the
     imperative of *antaa*, give, and a frequent first name in subtitles [I]; its source-1 count
     is split between the name and *antaa* by the running-text ratio, as for the other ambiguous
     forms in step 4 *(judgement)*.
   - **Genre bias** of translated film and TV: titles and roles such as *herra* (102), *tohtori*
     (309), *kapteeni* (483), *agentti* (864), *kuningas* (1,019), *sheriffi* (2,553), *prinssi*
     (2,659) rank high [V computed]. These get the **`teaching_hold`** flag
     (`vocabulary-frequency-plan.md` §3.6 [V-doc]): moved down `vocabTeachingHoldBands` bands in
     teaching order after a reviewed hand list, never by formula *(judgement)*.
   - **Vulgar words** sit high in the list: form ranks *paska* 469, *helvetti* 578, *vittu* 709,
     *jumalauta* 1,840, *saatana* 2,080, *perkele* 2,422 [V computed: line number in the pinned
     `fi_full.txt`, sha256 as in the gate block, recomputed 2026-12-09 by the review resolver].
     These lemmas and their inflected forms (a reviewed hand list, at least these six) get the
     **`vulgar`** flag (`vocabulary-frequency-plan.md` §3.1 and §3.6 [V-doc]): removed from
     proactive teaching, never used for pre-teaching, a register label instead of a tap badge.
     They are reached only through `strong-language-awareness` (C1, recognition only for the
     strong words) [V-doc map].
   - **Situational** flag: an item a vocabulary concept needs from beyond its level's owned bands
     (Lessons and feed) is kept and flagged `situational`, ordered after the concept's ranked
     items (`vocabulary-frequency-plan.md` §3.3 [V-doc]).
4. **Lemmatise** with Stanza's Finnish model (or the Turku pipeline, by the bake-off), then Okiri's
   rules:
   - **Case and number endings, possessive suffixes and clitics** all go to the lemma: the clitics
     *-ko/-kö*, *-han/-hän*, *-kin*, *-kaan/-kään*, *-pa/-pä*, *-s* are not separate words. In the
     top 1,000 forms, question forms such as *oletko* (68), *haluatko* (199), *tiedätkö* (253) and
     clitic forms such as *minäkin* (328), *sehän* (581), *onkin* (678) are frequent [V computed].
     The clitic itself is counted as a **morpheme** for the grammar concepts that teach it (e.g.
     the yes-no question concept), not as a vocabulary lemma *(judgement)*.
   - **Lexicalised clitic words** keep their own lemma: *kiitos* (47), *koskaan* (120), *kukaan*
     (149), *ainakin* (428), *tietenkin* (507), *kunhan* (693) are words in their own right, not
     forms of another lemma [V computed ranks; I for the analysis].
   - **The negative verb** (*en*, *et*, *ei*, *emme*, *ette*, *eivät*, and *eikö*) is one lemma,
     *ei* [I]; its forms *en* (6), *et* (30) and *ei* (2) [V computed] make it a band-1 pin.
     Note *et* is also spoken *että* (step 5).
   - **Ambiguous forms** (*on*, *anna* as give and as a first name, *voi* as can and as butter,
     *kuusi* as six and as spruce, *tuli* as came and as fire) [I] cannot be split from a form list. For source 1, split the
     count by the ratio the lemmatiser finds in running text (sources 2 and 3, or OPUS for an
     internal estimate) *(judgement)*.
5. **Colloquial-to-standard normaliser** (okiri-own, the brief's critical piece [V-doc
   `docs/languages/fi.md` §2.2]). Spoken forms map to the standard lemma **and** keep a register
   tag, so a lemma's rank counts both registers and the lesson knows which form to teach:
   - pronouns *mä*, *sä*, *mää*, *mun*, *sun*, *mua*, *sua* → *minä*, *sinä* (forms by case);
   - *oon*, *oot* → *olla*; *tää*, *nää* → *tämä*; *toi*, *noi* → *tuo*; *et* (when *että*) →
     *että*;
   - numbers *yks*, *kaks*, *viis*, *kuus*, *seittemän*, *kaheksan* → the standard numerals;
   - *kyl* → *kyllä*; *mut* (when *mutta*) → *mutta*; *ku* → *kun*; *sit* → *sitten*; *vaa* →
     *vaan* or *vain* by context;
   - the passive as the we-form (*mennään*) counts for the verb (*mennä*); the we-reading is a
     grammar fact, not a lemma [V-doc map, `passive-as-we`];
   - *-nu* participles (spoken *-nut*) → the verb [V-doc map].
   All forms above are present in source 1 at low ranks (*mä* 532, *sä* 767, *mun* 1,231, *oon*
   2,716, *kaks* 11,297, *kyl* 22,731) [V computed]: the normaliser makes them count, the spoken
   re-rank (step 7) makes them rank. Each rule gets an [I] tag until reviewed (the brief asks for
   500 forms to be checked [V-doc]).
6. **Compounds and derivations.**
   - **Compounds** are one orthographic word. Split with Omorfi's compound boundaries (server-side,
     source 7), credit both parts, and keep a compound as its own lemma when it is opaque or when
     it is in the top 5,000 as a whole *(judgement)*, as the map says for transparent compounds
     [V-doc `docs/curriculum/fi.md`, "Vocabulary targets per level"].
   - **Derivations** (causative *-tta-*, automative *-UtU-*, nominalisations *-minen*, *-us*,
     *-ja*) stay **separate lemmas** in the rank file, each with a `root` field; whether a
     transparent derivation counts as known with its root is a learner-model rule, measured
     before it is set [V-doc map, same section] *(judgement)*.
7. **Merge and re-rank.** Score = source-1 lemma frequency per million. Beyond lemma rank 8,000
   blend with source-2 frequency per million (weight 0.3 for source 2) *(judgement)*. When pool
   captions and transcripts pass 2M words, re-rank bands 1–5 from pool + source 1 (weight 0.5
   each), and take the **teaching form** of each lemma (spoken or written) from the pool counts
   *(judgement)*.
8. **Hand-pinned lists** (ranked by hand, kept at the top of their bands whatever the counts)
   [V-doc `docs/languages/fi.md` §2.2; forms I]:
   - **pronouns in both registers:** *minä*/*mä*, *sinä*/*sä*, *hän*/*se*, *me*, *te*, *he*/*ne*,
     and *tämä*/*tää*, *tuo*/*toi*;
   - ***olla*** forms in both registers and **the negative verb** *ei*;
   - **numbers:** *yksi* to *kymmenen*, *-toista*, *-kymmentä*, *sata*, *tuhat*, *miljoona*,
     ordinals, with the spoken forms; prices in euros and cents;
   - **particles and discourse words:** *no*, *niin*, *joo*, *kyllä*/*kyl*, *ihan*, *vaan*,
     *siis*, *okei*;
   - **function words:** *ja*, *että*, *mutta*, *kun*, *jos*, *koska*, *tai*, *vai*;
   - **greetings and courtesy:** *hei*, *moi*, *kiitos*, *anteeksi*, and the courtesy units of the map's phrasing concepts;
   - **days, months, seasons and colours** (closed sets for the A1 concepts).
9. **Version pin:** the commit and sha256 of the gate block, the Stanza version (1.15.1 [V]) and
   its model version, the Omorfi commit, the normaliser rule-table version and the fiwiki dump
   date (2026-12-01 [V]) go into the build script and the TSV header.

---

## Targets and bands

**Cumulative lemma targets** (receptive, as curriculum-map D5 [V-doc `docs/curriculum/fi.md`,
summary table and "Vocabulary targets per level"]):

| Level | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| Lemmas | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 |

These are the **default** values, kept for now *(judgement)*. The map names two reasons Finnish
may differ (derivations counted as separate lemmas; compounds) and says to measure on the
frequency list before changing [V-doc map]. **Rule:** after the build, compute lemma coverage of
source 1's running tokens at each target, with derivations counted both ways; if coverage at
3,000 lemmas is more than 5 points below French's at 3,000 [V-doc `vocabulary-frequency-plan.md`
§2.2], propose higher targets in a change to this file *(judgement)*. **Planning numbers, not
research findings.**

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.fi.bandEdges`:

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

Seven ascending edges, band 8 beyond 12,000, the same shape as French [V-doc
`backend/supabase/functions/_shared/config.ts` line 67 and
`ios/Okiri/Models/TargetLanguageConfig.swift` line 250, read today]. **Reliability by band:**
source 1 is large enough for all eight bands (the form at rank 12,000 occurs 830 times [V
computed]); lemma counts are larger still. The limit is register: bands 1–3 hold the spoken forms
whose order source 1 gets wrong, so those bands are the first to re-rank from source 3.

---

## Lessons and feed

**Vocabulary concepts and the bands they draw from** (all 42 vocabulary concepts of
`docs/curriculum/fi.md` [V-doc]; band numbers per the edges above; "pinned" = the hand lists in
Build step 8) *(judgement)*:

| Level | Concept | Bands | Notes |
|---|---|---|---|
| A1 | `everyday-vocab` | 1–2 | Order straight from the rank list; each word taught with its stem |
| A1 | `common-verbs` | 1–2 | Verb type and spoken forms marked; *olla* and *ei* pinned |
| A1 | `common-adjectives` | 1–2 | Pairs of opposites may pull a partner from band 3 |
| A1 | `numbers-time` | pinned + 1–3 | Numbers pinned whole, spoken forms included |
| A1 | `family-vocab` | pinned + 1–3 | Spoken family forms ranked from source 3 when available |
| A1 | `days-months-seasons` | pinned | Closed sets |
| A1 | `colors-vocab` | pinned + 2–4 | Closed set |
| A1 | `directions-vocab` | 1–3 | Position words (postpositions) are high-frequency function words [I] |
| A1 | `food-drink-vocab`, `home-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab`, `jobs-vocab` | 2–4 | Topic sets ordered by rank; survival words below band 4 allowed, flagged; *sauna* pinned in `home-vocab` for culture (form rank 39,046 [V computed]) |
| A1 | `clothing-vocab` | 3–5 | Subtitles under-represent clothing [I] |
| A2 | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | 2–5 | Most new items from bands 3–4; *mökki* is rare in subtitles (form rank 11,962 [V computed]) and is pinned in `leisure-sports-vocab` for culture; *sauna* is pinned at A1 (`home-vocab`) and reused here *(judgement)* |
| B1 | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | 3–5 | Admin words (*kela* form rank 66,599 [V computed]) weighted by source 2 and pinned from the map's list |
| B1 | `false-friends` | any band ≤ 5 | Keyed by native language; selection by contrast, order by rank |
| B1 | `everyday-slang-and-loans` | 1–5 | Ranked by source 3; source 1 under-counts them (*duuni* form rank 39,764, *fiilis* 22,377, *kiva* 427 [V computed]) |
| B1 | `confusable-verb-pairs` | 1–3 | The map's verb pairs are all high-frequency verbs [V-doc map; I for ranks] |
| B2 | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | 4–6 | Source 2 weight matters here |
| B2 | `word-building` | 3–6 | Derivational suffixes and compounds whose parts are known; credited via the `root` field and the splitter |
| C1 | `academic-lexicon`, `synonym-precision` | 5–7 | |
| C1 | `colloquial-lexicon` | not ranked by source 1 | Youth and regional words are thin in subtitles [I]; ranked from source 3, listed from the map's sources [V-doc map] |
| C1 | `proverbs-and-references` | not ranked | Multi-word units; rank of the rarest content word used only as a difficulty hint |
| C2 | `connotation-and-nuance` | 5–8 | |
| C2 | `rare-and-literary-lexicon` | 7–8 | Source 2 dominates beyond 12,000 |

**Bands each level owns** (as `vocabulary-frequency-plan.md` §3.7 [V-doc], with Finnish band
numbers) *(judgement)*:

| Level | A1 | A2 | B1 | B2 | C1 | C2 | beyond |
|---|---|---|---|---|---|---|---|
| Owned bands | 1–2 (ranks 1–1,000) | 3 (1,001–2,000) | 4 (2,001–3,000) | 5 (3,001–5,000) | 6 (5,001–8,000) | 7 (8,001–12,000) | 8 |

"Owned" means the level's new-word introduction draws from that band first. **The learner's
band** is the band their current level owns; "band + 1" in the feed is the next level's band.
The per-concept bands in the table above can reach beyond the owned bands (for example A1
`clothing-vocab`, bands 3–5): such items are taught at the concept's level as survival
vocabulary and flagged `situational` (Build step 3), as French does for A1/A2 situational words.

**Which lemmas belong to which topic concept.** A rank list has no topics. Each lemma in bands
1–6 is classified into at most one vocabulary concept (or none) in a lemma-to-concept table,
drafted by an LLM and reviewed like the French §2.4 authoring backlog
(`vocabulary-frequency-plan.md` §3.3 [V-doc]); classification is allowed, inventing words is
not. A topic concept carries about 15–40 items *(judgement)*; rank orders the items inside the
concept.

**Lessons.** New items are ordered by lemma rank inside each concept, situational items last
(`vocabulary-frequency-plan.md` §3.3 [V-doc]). Thematic concepts cannot carry 1,000–2,000 lemmas
per level, so the bulk of each level's lemmas comes through the **core-words track** of §3.3, in
rank order, outside the concept map. The level gate is the §3.3 **vocabulary gate**: a level is
passed only when its concept lessons are passed **and** the vocabulary estimate shows at least
`vocabLevelGateShare` (0.8) of the level's cumulative target known [V-doc §3.3, §3.9]. `vulgar`
lemmas are never lesson items, never pre-taught and carry no tap badge (Build step 3).
Each lemma carries both register forms where they differ, and the lesson shows the form its
register needs (`kirjakieli-and-puhekieli` in the map [V-doc]). Rare survival and culture words
stay where the can-do needs them, as French does [V-doc `vocabulary-frequency-plan.md` §2.5].

**Feed.** As `vocabulary-frequency-plan.md` §3.4 [V-doc]:
- **Pre-teaching:** the most frequent unknown lemmas of a clip, up to the learner's band + 1.
- **Clip ranking** by known-word coverage of the clip's **lemmas**, after the colloquial
  normaliser: a learner who knows *minä* is not marked as missing *mä* *(judgement)*.
- **Unknown-form rate:** tokens the normaliser and analyser cannot resolve are left out of both
  numerator and denominator and logged, so heavily dialectal clips are flagged for review instead
  of being scored as hard *(judgement)*.
- **Compounds** count as known when both parts are known (transparent compounds only) [V-doc map].

---

## Checks

**Coverage of source 1 by its own top forms** [V computed: cumulative share of the count column of
`fi_full.txt` at the pin above, all 2,492,889 forms, no filtering]. These are **forms, not
lemmas**, measured on the corpus the list was built from:

| Top forms | 100 | 250 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 | 50,000 | 100,000 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Share of 131,792,369 tokens | 33.9% | 44.0% | 51.5% | 58.9% | 65.8% | 69.6% | 74.1% | 78.0% | 81.2% | 90.4% | 93.5% |

The low form coverage is the inflection effect: compare the Afrikaans list, where the top 1,000
forms cover 83.7% [V-doc `docs/curriculum/frequency/af.md`, Checks]. **Lemma** coverage will be much
higher at each rank [I]; it is to be recomputed after the build and tagged [V computed] then, and
it decides whether the targets change (Targets and bands).

**Register check** [V computed: ratio of the spoken form's count to the standard form's count in
source 1]:

| Spoken / standard | *mä* / *minä* | *mun* / *minun* | *tää* / *tämä* | *kaks* / *kaksi* | *oon* / *olen* |
|---|---|---|---|---|---|
| Ratio | 4.2% | 2.9% | 1.0% | 0.7% | 0.6% |

In real conversation the spoken forms dominate [I; V-doc `docs/languages/fi.md` §0]. These ratios
are the baseline the pool counts (source 3) are compared against; until then, every puhekieli
form's rank is inherited from its standard lemma *(judgement)*.

**Cross-checks to run after the build** *(judgement)*:
- **Lemmatiser bake-off:** Stanza vs the Turku pipeline on the UD Finnish-TDT test split (lemma
  accuracy) and on 500 pool-caption tokens in puhekieli after the normaliser; pick the better one
  and record the scores here as [V computed].
- **Top-1,000 lemma overlap** with the newspaper lexicon *taajuussanasto9996* (source 11,
  internal only, ND and NC; it is already lemmatised, so it is the one lemma-level sanity check),
  with wordfreq `fi` (source 9, internal) and, if its licence is read, the Kotus Parole list
  (source 10, internal). Both share written or subtitle sources with ours,
  so the check is for extraction errors, not independent [I].
- **Spoken check:** top-500 lemma overlap with the first 2M words of pool captions (source 3).

**Known data problems** (all [V computed] from the pinned file unless tagged):
1. **Word forms, not lemmas:** top 1,000 forms cover 58.9% of tokens; lemmatisation is mandatory.
2. **Kirjakieli bias:** *hän* rank 5, *mä* rank 532; spoken forms are 0.6–4.2% of their standard
   forms (table above). Fixed by the normaliser (counting) and source 3 (ranking).
3. **Proper nouns and English lines** in the top 3,000 (Build step 3 lists the examples found).
4. **Subtitle-site credits:** *subheaven.org*, *subfinland.org* in the top 3,000.
5. **Hyphens stripped; no *š*/*ž*** in the top 50,000; compounds and loans need repair (Build
   step 2).
6. **Ambiguous forms** (*on*, *anna*, *voi*, *kuusi*, *tuli*) cannot be split in a form list
   [I for the readings]; split by running-text ratios (Build step 4).
7. **Genre bias** of translated film and TV (*herra*, *tohtori*, *kapteeni*, *agentti*,
   *kuningas* high); culture words (*sauna*, *mökki*, *kela*) low.
8. **Translated dialogue:** most subtitled films are translated from English [I], so calques and
   formal subtitle style colour the ranks; source 3 is the fix.
9. **Licences not read today:** Kotus Parole (Cloudflare check), Leipzig (Anubis check), the
   Suomi24 licence file (404) [V]; all stay internal or unused until read in a browser.

**Tests for the build** *(judgement)*: the sha256 pin matches; no `vulgar` lemma appears in the
item list of any A1–B2 concept or in the core-words track; no output lemma contains a digit or
a dot; *olla*, *ei*, *minä* and *se* are in band 1; *ä* and *ö* are never folded (*tämä* and a
folded form are not merged); every pinned word is present; *mä* resolves to *minä* and *kaks* to
*kaksi*; the English-artefact and site-credit lists above are absent; the band edges pass
`bandEdgesProblems` (`backend/supabase/functions/_shared/lexicon.ts` [V-doc]).
