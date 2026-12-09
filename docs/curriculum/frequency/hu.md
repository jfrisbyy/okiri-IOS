# Hungarian (hu): the frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (French) to Hungarian, as `docs/languages/STANDARD.md`
§2.4 requires: the most-used words surface first, in lessons and in the feed (owner decision D4).
The concept map is `docs/curriculum/hu.md`; the readiness brief is `docs/languages/hu.md` (§2 is its
frequency plan; this file replaces it as the build reference and changes one of its calls, see
§Sources).

**Evidence tags.** [V] read today, 9 December 2026, at the URL given; [V-doc] from the named Okiri
document; [V computed] computed today from a downloaded file, with the method stated; [I] my
knowledge, unverified. Hungarian words below are single forms only (labels, morphemes, function
words, single-word examples), never example sentences.

```gate
language: hu
primary_source: FrequencyWords 2018 (hermitdave; OpenSubtitles 2018), content/2018/hu/hu_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hu/hu_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file read: MIT, code; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en, Section 4 Sui Generis Database Rights present)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Hunspell hu_HU 1.9 (Magyar Ispell, "szótárállományok morfológiai adatokkal", by Németh László and Godó Ferenc), MPL-2.0 or LGPL-3.0+ [V: https://raw.githubusercontent.com/LibreOffice/dictionaries/master/hu_HU/README_hu_HU.txt read 2026-12-09], run server-side through the Hunspell morphological analysis and stemming calls [I]; hunmorph-foma (BSD-style [V-doc docs/languages/hu.md S18]) for prefix, stem and ending segmentation
version_pin: master branch file fetched 2026-12-09; 3,151,356 lines; 46,693,881 bytes; sha256 d97b4e6017f16b1c0fc5c9bbb8a89e013adffd966c258951ed9067e0e0439689; 225,798,381 running tokens [V computed]
```

---

## Sources

The readiness brief (§2.1) ranks *real speech first*: Okiri's pool captions, then Scribe transcripts
of radio and podcasts, then BEA [V-doc `docs/languages/hu.md` §2.1]. None of those can be the gated
primary today: the pool counts do not exist yet, and BEA is available to researchers after
registration with no commercial terms stated [V-doc S11]. The brief listed the OpenSubtitles list as
"check only" because subtitle rights are unclear [V-doc]; this file promotes it to the gated primary
for the same reason the Galician and French plans accept subtitle-derived counts: the list's own
licence was read today, it allows commercial use and derivatives, and Okiri uses counts (facts), not
subtitle text. The upstream-chain question stays open for the lawyer (§Licence obligations). Pool
captions remain the long-term re-ranking source and may become the primary in a later revision.

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `hu_full.txt`** (hermitdave, GitHub) | Word **forms** with counts, lower-cased, no lemmas | OPUS OpenSubtitles 2018, Hungarian subtitles | 3,151,356 forms, 225,798,381 tokens [V computed: line count and sum of the count column]; a 2016 `hu_full.txt` has 2,339,232 forms and 181,098,582 tokens [V computed: downloaded] | **CC BY-SA 4.0** for content, MIT for code | [V] README and LICENSE read, both files downloaded and hashed | **Primary**, after lemmatisation (§Build) |
| **Hungarian Webcorpus 2.0** (BME HLT, Nemeskey 2020) | Running text in CoNLL-U-style TSV; the "clean" version has form, lemma and POS assigned by emtsv | Common Crawl plus Wikipedia | "a little over 9 billion words"; clean version 83 GB [V: https://hlt.bme.hu/en/resources/webcorpus2] | Common Crawl subcorpus under Common Crawl's terms; Wikipedia subcorpus and "any columns in the CC subcorpus after the first" (so the lemma and POS columns) CC BY-SA 4.0 [V: same page, "License" section] | [V] page read; not downloaded (the download host answered 403 to a header request today) | **Companion** for the written profile (news, institutional and academic words, B2–C2), counting the lemma column only. Risk: the lemmas come from emtsv, whose emMorph database is CC BY-NC-SA 4.0 [V-doc `docs/languages/hu.md` S15]; BME releases the columns as CC BY-SA, but the chain goes on the lawyer list before any blend ships |
| **Hungarian Webcorpus 1** (MOKK, Halácsy et al. 2004), `web2.2-freq-sorted` frequency dictionary | Form frequencies, full list and top 100k | .hu web crawl, winter 2003 | 1,486M tokens unfiltered, 589M at the 4% stratum [V: http://mokk.bme.hu/resources/webcorpus/] | "available in its entirety under a permissive Open Content license", **licence not named** on the page [V: same page] | [V] page read; the FTP download did not connect from here | **Cross-check internal** only (licence unnamed counts as unknown under STANDARD §2.4); 20 years old |
| **Leipzig Corpora Collection**, Hungarian | Form lists from 10k up to 1M sentences | Web, news, Wikipedia | Not measured | CC BY 4.0 according to Wiktionary [V: `Wiktionary:Frequency_lists/Hungarian`, raw page read]; the Leipzig pages are behind an anti-bot challenge, which I did not get around | Not verified at source | **Cross-check internal**; could become a companion once the licence is read at the source |
| **Hungarian National Corpus (MNSZ2)**, HUN-REN NYTK; searchable frequency list | Written corpus with an informal subcorpus | Written | 185 million words for the searchable list according to Wiktionary [V: same Wiktionary page]; [I] otherwise | Research access [V-doc `docs/languages/hu.md` §2.1, itself I] | [I] | **Cross-check internal** (manual spot checks), never shipped |
| **BEA** spoken Hungarian database (HUN-REN NYTK); BEA-Base, BEA-Large (255 h), BEA-Dialogue (85 h) | Spontaneous interviews and dialogue | Speech | as stated [V-doc S11] | Registration; commercial terms not stated [V-doc S11] | [V-doc] | **Candidate spoken companion** after the owner asks NYTK for commercial terms; until then not used |
| **Okiri pool captions** and Scribe transcripts (§3 channels, radio, podcasts of the brief) | What learners actually hear | Okiri's own counts | Target ≥ 2M running words before ranking [V-doc `docs/languages/hu.md` §2.1] | Okiri's own counts (`okiri-own`); storing transcripts needs a terms review [V-doc `vocabulary-frequency-plan.md` §1.1] | [I] not built | **Long-term re-ranking source** |
| **wordfreq** (Robyn Speer), `hu` | Zipf form frequencies | Wikipedia, subtitles, web (OSCAR), Twitter for Hungarian [V: README language table] | — | Code Apache-2.0, data CC BY-SA 4.0; the README says the data is "unlikely to be updated again" and asks that it not be converted to CSV [V: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md] | [V] README read | **Cross-check internal** only (sunset, forms only) |
| **Wiktionary Hungarian lists** (ÉKsz.² groups, webcorpus list, a lemmatised 50k webcorpus list, an OpenSubtitles top 5,000) | Directories and derived lists | Various | — | Wiktionary text CC BY-SA; derived lists inherit their source's terms [I] | [V] page read; sub-pages not opened | **Rejected** as a source (derived from the lists above); useful pointers only |
| **Common Voice `hu`**, VoxPopuli Hungarian | Read and parliamentary speech | Speech | 140 h validated [V-doc S12]; 63 h [V-doc S14, secondary] | CC0 [I; V-doc secondary] | [V-doc] | **Rejected** for ranking (read prompts, formal register); ASR test sets |
| **SUBTLEX-style Hungarian list** | — | — | — | — | None known to me [I] | n/a |

**Why FrequencyWords is the primary.** (1) Its licence was read today and is on the allowed list.
(2) It is subtitle text, the register closest to the feed; the casual forms the map teaches for
production are present (*szia* rank 114, *köszi* 417, *asszem* 2,712, *tök* 1,295) [V computed: rank
lookup in `hu_full.txt`]. (3) It is large: 226M tokens, against 1.7M for Galician [V-doc
`docs/curriculum/frequency/gl.md`], so a form at rank 12,000 still has 1,286 occurrences
[V computed] and the C2 target can be ranked from the primary alone. Its weaknesses are that it is
forms only (fatal without a lemmatiser for Hungarian) and that it is mostly translated film and TV
(§Checks: *dollár* at rank 859, *forint* at 98,306).

**Lemmatisers evaluated** (the source is not lemmatised, so this choice is part of the gate):

| Tool | Licence | Status | Decision |
|---|---|---|---|
| **Hunspell `hu_HU` 1.9 with morphological data** (Magyar Ispell, in LibreOffice `dictionaries`) | MPL-2.0 or LGPL-3.0+, at the user's choice | [V] README_hu_HU.txt read; `hu_HU.dic` exists (97,663 entries on its first line [V computed]) | **Chosen** for the form list: a dictionary analyser fits a context-free form list, and its licences allow commercial server-side use |
| **hunmorph-foma** | BSD-style | [V-doc `docs/languages/hu.md` S18]; LICENSE re-read today [V: https://raw.githubusercontent.com/r0ller/hunmorph-foma/master/LICENSE] | **Chosen** for segmentation into prefix, stem and endings (tap-to-learn, coverage by morpheme) |
| **HuSpaCy** `hu_core_news_lg` 3.8.1 | Code Apache-2.0 [V: GitHub LICENSE]; model card says `cc-by-sa-4.0` [V: https://huggingface.co/huspacy/hu_core_news_lg, README read] | Model card lists **UD Hungarian Szeged** as a training source [V], and that treebank's LICENSE says "Creative Commons BY-NC-SA 3.0" [V: https://raw.githubusercontent.com/UniversalDependencies/UD_Hungarian-Szeged/master/LICENSE.txt] | **Not chosen for the gate.** Contextual lemmatisation of pool captions is better with it [I], but a model trained on NC data and labelled CC BY-SA is a chain question for the lawyer. This revises the brief's §2.3 recommendation |
| **Simplemma** `hu` | MIT [V] | README says its Hungarian data is evaluated "on UD HU-Szeged", accuracy 0.88 [V: README table] | Fallback only, same chain question as HuSpaCy for its data [I] |
| **emMorph / emtsv** | emMorph database CC BY-NC-SA 4.0 [V-doc S15] | — | **Rejected** for commercial use unless NYTK grants terms |

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], which analysed the same CC BY-SA 4.0 text.
The legal code was read again today [V: the legal code URL in the gate block, Section 4, Sui Generis
Database Rights].

- **Server-side ranking (case A).** The lemma rank lives in Supabase `word_frequency`, hidden from
  clients by RLS. Clients receive "teach these words next" and per-clip band shares. Nothing is
  shared, so share-alike is not triggered [I, inferred from §1(a), §1(k), §3(b) as in the French
  plan]. Attribution is still given.
- **Bundled rank file (case B).** If a lemma-rank table (lemma, rank, band, part of speech, the
  form-to-lemma map, segmentation hints) ships in the app, that file, and only that file, is released
  under CC BY-SA 4.0: credit Hermit Dave's FrequencyWords and OPUS OpenSubtitles 2018 (Lison and
  Tiedemann), state the version pin above, link the licence, say it was modified (lemmatised,
  prefix-rejoined, hyphen-split, filtered, re-ranked), and publish the same TSV at a public URL,
  DRM-free [I, application of the verified clauses]. If Webcorpus 2.0 lemma counts are blended in,
  the file also credits BME HLT (Nemeskey 2020) and the blend uses only the CC BY-SA columns [V: the
  Webcorpus 2.0 licence section].
- **The form-to-lemma map is the sensitive part.** For Hungarian it is large (hundreds of forms per
  lemma [V-doc map, itself I]). If the app needs a form-to-lemma map for tap-to-learn, build it from
  Hunspell (MPL/LGPL) on Okiri's own text, not by exporting the FrequencyWords form list, so the
  share-alike file stays a lemma table [I].
- **Glosses stay separate.** Okiri's glosses, example sentences and lesson JSON live in a separate
  file keyed by lemma, never as extra columns in the CC BY-SA table, so the share-alike boundary
  stays around the rank file [V-doc `vocabulary-frequency-plan.md` §1.2, case D].
- **Credits entry.** About → Credits: "Hungarian word frequencies: FrequencyWords by Hermit Dave
  (CC BY-SA 4.0), from OpenSubtitles 2018 via OPUS; lemmas by Magyar Ispell (Hunspell hu_HU, MPL 2.0);
  Hungarian Webcorpus 2.0 by BME HLT (CC BY-SA 4.0)" (the last part only if used).
- **The lemmatiser.** Hunspell `hu_HU` runs on the build machine only. MPL-2.0 is file-level copyleft
  and LGPL-3.0+ covers the library; neither reaches lemma output or the app when nothing is shipped
  [I]. If a Hunspell dictionary is ever bundled for on-device segmentation, ship its files unchanged
  with the licence text (MPL-2.0 chosen) [I].
- **Upstream chain risks for the lawyer** (added to `vocabulary-frequency-plan.md` §1.5):
  1. OpenSubtitles carries no formal licence and OPUS asks for a citation [V-doc §1.1, itself
     inferred]; counts are facts, as for French and Galician.
  2. HuSpaCy and Simplemma Hungarian models are labelled permissively but trained on UD Hungarian
     Szeged (CC BY-NC-SA 3.0) [V]. Until answered, they are not in the gated build.
  3. Webcorpus 2.0 lemma columns are CC BY-SA but were produced with emMorph (CC BY-NC-SA database)
     [V; V-doc]. Until answered, the companion blend is not shipped.
- **NC, unnamed and gated sources** (MNSZ2, BEA before terms, Webcorpus 1, Leipzig before its terms
  are read, emMorph) are never shipped and never enter a released rank file.

## Build

Script: the shared builder (`ios/tools/build_frequency_resource.py` pattern) with a Hungarian
plug-in. Input pinned by the sha256 in the gate block; the build fails if the hash differs.

1. **Read** `hu_full.txt` as `form count`. Forms are lower-cased (4 lines with upper case), already
   NFC (0 non-NFC lines), with no apostrophes; 35,577 forms start with a digit (0.11% of tokens) and
   472,684 forms contain a hyphen (0.74% of tokens) [V computed: line scan]. The 2016 file has no
   digit or hyphen forms [V computed], so the two years were tokenised differently.
2. **Normalise characters.** Unicode NFC. Map the Latin-1 substitutes *õ* → *ő*, *û* → *ű* and *ô*
   → *ő* before analysis: they occur in 25,494, 6,038 and 9,447 tokens, against 7,155,803 for *ő* and
   1,559,158 for *ű* [V computed: summed counts of forms containing each character]. Never fold
   *á é í ó ö ő ú ü ű* to plain or short vowels: they are distinct letters and distinguish lemmas
   [V-doc `docs/languages/hu.md` §2.3].
3. **Hyphens.** Hungarian writes a case or derivational ending after a hyphen on numbers,
   abbreviations and some foreign names (*tv-ben*, *sms-t*, *911-et*, *york-i* are in the list)
   [V-att: FrequencyWords hu 2018]. Split at the last hyphen when the part after it is a known ending
   [I for the rule]; count the base (abbreviation or name) and the ending's concept separately; drop
   digit bases. Keep hyphenated lemmas that Hunspell lists (*e-mail*) as one lemma. Reduplicated
   forms (*nagyon-nagyon*) count as their base [I].
4. **The question clitic *-e*.** Forms like *van-e* (rank 1,649) and *volt-e* carry the yes-no
   clitic after a hyphen; forms ending in *-e* after a hyphen total 109,564 tokens [V computed]. Strip
   it, count the verb toward its lemma and the clitic toward a pinned `-e` particle entry
   (`yes-no-questions`).
5. **Separated verbal prefixes.** Prefixes written apart from the verb appear as their own forms:
   *meg* rank 11, *el* 21, *ki* 27, *be* 50, *le* 54, *fel* 55, *vissza* 92, *át* 161, *össze* 292,
   *haza* 300 [V computed]. The eleven most clearly prefix-like forms (*meg, el, be, le, fel, föl,
   vissza, össze, haza, szét, elő*) make up 1.9% of all tokens [V computed: 4,342,755 of 225,798,381].
   On a bare form list they cannot be rejoined to their verb, so: (a) prefixed verbs are counted from
   their joined forms only; (b) the separated prefix tokens go to pinned prefix entries
   (`verbal-prefixes-basics`), never to a verb; (c) *ki* (also "who"), *meg* (also casual "and"
   [V-doc map]) and *be* are ambiguous and are not used for any verb's rank. When text is counted
   (pool captions, Webcorpus 2.0), the parser rejoins separated prefixes to their verb before
   counting [V-doc `docs/languages/hu.md` §2.2, step 3].
6. **Prefixed verbs as lemmas.** Every prefixed verb is its own lemma in the table (as in a
   dictionary); for **targets** a transparent directional prefixed verb counts as known with its root,
   and a figurative one counts on its own (`prefix-figurative-meanings`) [V-doc map, "Vocabulary
   targets per level"]. The table carries a `transparent_of` column for this.
7. **Compounds and derivation.** Hunspell's analysis splits compounds [I]. A compound keeps its own
   lemma rank; compounds below count 50 add their count to their head for coverage and are flagged
   `transparent_compound` [I for the threshold]. Productive derivations (`verb-derivation`,
   `noun-adjective-derivation`) keep their own lemma and a `derived_from` link, so the targets rule of
   the map can be applied either way and measured.
8. **Lemmatise.** Run each form through the Hunspell `hu_HU` morphological analysis; take the most
   frequent analysis class and flag forms with several lemmas (*maga* pronoun against reflexive,
   *eszem* "I eat" against "my mind" [I]) for review; sum counts by lemma. Forms Hunspell cannot
   analyse go to hunmorph-foma, then to an LLM fallback with a confidence flag, never silently into
   the table.
9. **Spoken-form table first** [V-doc `docs/languages/hu.md` §2.2, step 2]: before analysis, map the
   short forms *asszem* (2,712), *nemtom* (17,286), *szal* (22,833) and *mer* (3,716, also "dare")
   [V computed: ranks] to their standard lemma and ending, keeping a `spoken_form` listening rank;
   the *-k* first person of *-ik* verbs counts toward the same lemma. The *eszem* count includes
   'my mind' (*ész* + *-em*, step 8), so the unambiguous pairs are the better evidence: *iszom*
   3,258 against *iszok* 10,330, *alszom* 3,524 against *alszok* 15,871 (*eszem* 2,440 against
   *eszek* 7,446, confounded) [V computed: ranks in the pinned `hu_full.txt`, 2026-12-09]. Subtitles
   normalise speech toward the written *-m*, so these ratios say little about speech [I].
10. **Filters.** Drop proper nouns: the list is lower-cased and translated film names rank high
    (*jack* 509, *john* 516, *sam* 622, *michael* 692, *james* 994, *new* 531 [V computed]); a form
    that Hunspell does not list as a common word and that a name list matches is dropped, and a form
    listed as both (a common noun that is also a name) is kept [I]. Drop forms with count < 5
    (696,495 forms keep count ≥ 5 [V computed]). Drop interjection and filler artefacts (*hmm*, *mm*,
    *uh*) from teaching ranks but keep *hé*, *jaj*, *na*, *hát* (ranks 75, 490, 129, 66 [V computed])
    as particles. Drop English tokens not in Hunspell (*new*, *oh* at 236).
11. **Hand-pinned lists** (forced into band 1 or 2 whatever their count) [V-doc `docs/languages/hu.md`
    §2.2, step 5]:
    - numbers with *két* (rank 111) and *kettő* (644) [V computed], the tens and hundreds;
    - personal pronouns *én, te, ő, mi, ti, ők*, the polite *ön, önök, maga* (*ön* 182, *önök* 1,403,
      *maga* 63 [V computed]) and the case forms *nekem* (53), *velem* (122), *nálam* (666)
      [V computed];
    - *van*, *nincs*, *nem*, *is*, *sem*, the articles *a, az, egy*, the clitic *-e*;
    - particles *hát, na, ugye, szóval, mondjuk, amúgy* (ranks 66, 129, 126, 71, 699, 903
      [V computed]);
    - greetings and thanks *szia, sziasztok, helló, köszönöm, köszi*;
    - weekdays and months (*hétfő* ranks 7,544, *kedd* 7,439, *január* 9,849 [V computed], so the
      pin matters);
    - **the spoken short forms and the short forms named in the map** (*asszem*, *nemtom*, *szal*,
      *mer*, *köszi*, *csoki*, *fagyi*), pinned to band 1–2 for recognition, because subtitles
      normalise speech and under-count them (*nemtom* 17,286, *szal* 22,833, *fagyi* 15,563
      [V computed]);
    - **Hungary-specific words the subtitles under-count**: *forint* (98,306), *Budapest* (39,956),
      *Magyarország* (53,764) [V computed]; these are pinned to the band the map's concepts need
      (`numbers-time`, `shopping-money-vocab`, `places-town-vocab`).
12. **Blend** (later). Ranks for news, institutional and academic words (B2–C2 concepts) take the
    Webcorpus 2.0 written lemma rank as a second column, once the chain question is answered; when
    pool captions reach 2M words, re-rank with them and record the change here.

**Version pin.** The gate block's file hash, plus the Hunspell `hu_HU` version (1.9) and the
`dictionaries` commit used, recorded in the build output header.

## Targets and bands

**Cumulative lemma targets** (default, curriculum-map D5, and the map's "Vocabulary targets per
level" [V-doc]): A1 1,000; A2 2,000; B1 3,000; B2 5,000; C1 8,000; C2 12,000. Hungarian keeps the
default for now, with the counting rule of §Build steps 6 and 7: a transparent directional prefixed
verb, a transparent compound and a transparent derivation count as known with their root when the
learner knows the root. The map says to measure on the list before changing [V-doc map]; the first
build reports two curves (every lemma counted, and transparent ones folded), and the targets change
only if the folded curve differs from the French curve by more than one band [judgement, I].

**What the primary can rank.** The form at rank 8,000 has 2,058 occurrences and the form at rank
12,000 has 1,286 [V computed]. After lemmatisation the list should give well over 12,000 reliable
lemmas [I], so unlike Galician no companion is needed for size; the Webcorpus companion is for
register (written words), not for depth.

**Band edges** (default, the same as French):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.hu.bandEdges`. Band 1 is ranks 1–500,
band 2 501–1,000, band 3 1,001–2,000, band 4 2,001–3,000, band 5 3,001–5,000, band 6 5,001–8,000,
band 7 8,001–12,000, band 8 beyond. No language-specific change. Ranks are **lemma** ranks; a clip's
band share is computed after the same lemmatisation, so an inflected form never looks rarer than
its lemma.

## Lessons and feed

**Lessons.** Each vocabulary concept of the map draws its words from these bands, topic-filtered by
the generator and ordered by rank inside the band (map ids unchanged; the 43 vocabulary concepts of
`docs/curriculum/hu.md`):

| Concept (level) | Bands |
|---|---|
| `everyday-vocab`, `common-verbs`, `common-adjectives` (A1) | 1–2 (the top 1,000 lemmas), pinned lists first; `common-verbs` marks *-ik* verbs and irregular stems |
| `numbers-time`, `days-months-seasons` (A1) | hand-pinned lists, whatever the rank (*forint*, weekdays, months) |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` (A1) | 1–3; a topic word above 2,000 is allowed only when the topic needs it (both *piros* and *vörös*, ranks 1,856 and 1,120 [V computed], for `colors-vocab`) |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` (A2) | 2–3, up to 4 for topic words; `daily-routine-vocab` prefixed verbs by their joined-form rank (§Build step 5) |
| `confusable-verb-pairs` (A2) | picked by contrast (*tud* and *ismer*, *kér* and *kérdez*), then ordered by lemma rank after the build; as forms *tud* 222, *kér* 1,166 and *ismer* 1,830 are inside band 3, and *kérdez* (7,256) is band 6 as a form and is expected to move up after lemmatisation [V computed: form ranks; I: the lemma rank]; no band is claimed until the lemma build reports it |
| `diminutives-and-short-forms` (A2) | the spoken-form table and the *-i* short forms (*csoki* 6,779, *fagyi* 15,563 as forms [V computed]), taught for recognition first, ordered by rank |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` (B1) | 3–4; admin compounds with the Webcorpus written rank when available |
| `false-friends` (B1) | by contrast per native language (contrast notes), then ordered by rank |
| `everyday-slang-and-loans` (B1) | spoken rank, with pool captions overriding the subtitles: subtitles lag on new loans (*posztol* 48 tokens, *lájkol* 3 [V computed]) while *király* (441), *szuper* (974), *durva* (1,761) and *cuki* (2,773) rank well [V computed] |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building` (B2) | 4–5, with the Webcorpus 2.0 written rank for news and institutional words; `word-building` by `derived_from` family |
| `academic-lexicon`, `proverbs-and-references`, `synonym-precision` (C1) | 5–6, written rank first for `academic-lexicon` |
| `colloquial-lexicon` (C1) | 5–7 by spoken rank (subtitles, then pool captions) |
| `connotation-and-nuance`, `rare-and-literary-lexicon` (C2) | 7–8 |

Spoken forms (`spoken-hungarian-reductions`, `spoken-form` entries of §Build step 9) are pinned to
band 1–2 for recognition (§Build step 11); the standard form is taught for production at the band
of its lemma [V-doc map, "frequency first"]. **A word named in a concept description takes the
concept's level, whatever its rank**: the computed rank orders words inside a concept and scores
feed difficulty, and never moves a named word to a later level *(judgement)*.

**Band ceiling by level.** The learner's band ceiling, used by pre-teaching below, follows the
cumulative targets *(judgement, consistent with §Targets and bands)*:

| Level | Ceiling band | Cumulative lemmas |
|---|---|---|
| A1 | 2 | 1,000 |
| A2 | 3 | 2,000 |
| B1 | 4 | 3,000 |
| B2 | 5 | 5,000 |
| C1 | 6 | 8,000 |
| C2 | 7 | 12,000 |

**Feed.** Clip transcripts are lemmatised with the same Hunspell pipeline (prefixes rejoined, since
captions are running text); each clip gets band shares (Okiri's own measurement, not a copy of the
list). Pre-teaching picks the clip's lemmas above the learner's band ceiling, up to the usual limit;
clip ranking prefers clips whose rare-band share fits the learner (`lexicalProfile` and
`rareShareOf` in the server code) [V-doc `backend/supabase/functions/tests/lemmatise_test.ts`, as
cited by the Galician plan]. Tap-to-learn shows prefix, stem and endings from hunmorph-foma, each
ending linked to its grammar concept.

## Checks

**Coverage of the primary (forms, not lemmas)** [V computed: cumulative share of the count column of
`hu_full.txt` 2018 taken by the top N forms, total 225,798,381 tokens]:

| Top N forms | 100 | 500 | 1,000 | 2,000 | 3,000 | 5,000 | 8,000 | 12,000 | 20,000 | 50,000 |
|---|---|---|---|---|---|---|---|---|---|---|
| Token coverage | 41.6% | 56.5% | 62.6% | 68.6% | 71.9% | 75.9% | 79.5% | 82.3% | 85.6% | 90.7% |

Form coverage is 8 to 9 points lower than Galician at every N from 1,000 to 20,000 (71.0% at 1,000 for
Galician [V-doc `docs/curriculum/frequency/gl.md`]): the agglutinative morphology spreads a lemma
over many forms. Lemma coverage will be much higher at each N [I]; the first build reports it.
Hapax forms: 1,705,762 of 3,151,356 [V computed].

**Rank stability.** 990 of the top 1,000 forms of 2018 are also in the top 1,000 of the 2016 list
[V computed: set overlap].

**Known data problems.**
- **Translated-media skew.** Most subtitles are translations of English-language films and series
  [I]; the evidence is strong: *dollár* ranks 859 and *forint* 98,306; *budapest* ranks 39,956 and
  *magyar* 2,989, while translated names rank in the top 1,000 [V computed]. The proper-noun filter
  and the Hungary-specific pins are mandatory, and pool re-ranking is the real fix.
- **Lag on new words.** Loans of online life (*posztol*, *lájkol*) are rare in the list [V computed];
  `technology-internet-vocab` and `everyday-slang-and-loans` take pool-caption ranks first.
- **Separated prefixes** cannot be rejoined on a form list (§Build step 5); prefixed verbs are
  under-counted by the share of their separated uses [I]. The text-based companions correct this.
- **Ambiguous forms** (*ki* "who" and prefix; *meg* prefix and casual "and"; *maga*; *mer*; *tök*
  intensifier and "pumpkin"; *király* "king" and slang) are flagged, not split; the slang senses come
  from pool captions.
- **Tokenisation change between 2016 and 2018** (digits and hyphens appear only in 2018) [V computed];
  the build pins 2018 and handles both.

**Cross-checks (internal, never shipped).**
- Webcorpus 2.0 lemma ranks against the subtitle lemma ranks: expect high agreement for the top
  1,000 and lower for written words, as French (92% against 72%) [V-doc `vocabulary-frequency-plan.md`
  §1.1].
- MNSZ2 searchable frequency list: spot checks of 200 random lemmas from bands 3–6.
- Webcorpus 1 frequency dictionary and wordfreq `hu` for rank sanity; Leipzig once its terms are read.
- BEA transcripts, after terms, as the spontaneous-speech check of the spoken-form table.

**Verified today (9 December 2026).** FrequencyWords README licence statement and LICENSE file;
the Hungarian 2018 and 2016 files (downloaded, counted, hashed for 2018); CC BY-SA 4.0 legal code;
the Webcorpus 2.0 page (size, formats, licence section); the Webcorpus 1 page (size, unnamed "Open
Content" licence); the Wiktionary Hungarian frequency lists page; wordfreq README (Hungarian sources,
licence, not updated); Hunspell `hu_HU` 1.9 README (MPL-2.0 or LGPL-3.0+) and `hu_HU.dic` present;
HuSpaCy LICENSE (Apache-2.0) and the `hu_core_news_lg` model card (CC BY-SA 4.0, trained on UD
Hungarian Szeged); UD Hungarian-Szeged LICENSE (CC BY-NC-SA 3.0); Simplemma LICENSE (MIT) and its
Hungarian row; hunmorph-foma LICENSE (BSD-style). **Not verified:** Leipzig terms (anti-bot page,
not bypassed), MNSZ2 terms, BEA commercial terms, the Webcorpus 1 licence name, the Webcorpus 2.0
download (host refused a header request), the GitHub commit of the pinned file (pinned by hash
instead).
