# Brazilian Portuguese (pt-BR): frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (French) to Brazilian Portuguese, following
`docs/languages/STANDARD.md` §2.4. The map it serves is `docs/curriculum/pt-BR.md`. There is no
readiness brief `docs/languages/pt-BR.md` yet, so the first-pass candidate list is the map's §3
("Candidate frequency resources") [V-doc].

```gate
language: pt-BR
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/pt_br/pt_br_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/pt_br/pt_br_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md
licence_checked: 2026-12-09 [V] (README at the pinned commit "MIT License for code. CC-by-sa-4.0 for content.", re-read at licence_url in the 2026-12-09 review; LICENSE file = MIT for code, CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: MorphoBr full-form lexicon (LR-POR, Apache-2.0, [V] README) for candidate lemmas, with ambiguous forms split by shares from spaCy pt_core_news (CC BY-SA 4.0, [V] model card) tagging a subtitle sample; simplemma (MIT code, [V] README) as fallback, restricted to its non-ODbL data sources (the README states CC BY 4.0 only for Wikinflection and states no licence for UniMorph, Kaikki, FreeLing or spaCy lookups; corrected in the 2026-12-09 evidence pass) until the owner decides on ODbL (review 2026-12-09)
version_pin: hermitdave/FrequencyWords commit 525f9b560de45753a5ea01069454e72e9aa541c6 (HEAD on 2026-12-09); pt_br_full.txt 9,882,799 bytes, 848,043 lines, sha256 533b3abaab3b1ea9cec7a150fc8aaf8d428c6f241979cc2224b7ee82f8a369b2
```

**Evidence tags** as in STANDARD.md: **[V]** read today (9 December 2026) at the URL given;
**[V-doc]** from the named Okiri document; **[V computed]** computed today from the downloaded
file, method stated; **[I]** my knowledge, unverified. **Ranks** quoted in §Build and §Checks
are 0-based line offsets in `pt_br_full.txt` (*que* = 0), so add 1 to compare them with the
1-based band edges of §Targets and bands ("ranks 1–1,000") [review 2026-12-09]. Downloaded files were kept in session
scratch space as data only (never executed).

---

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords, `pt_br_full.txt`** (hermitdave, GitHub) | Word **forms** with raw counts, lower-cased, one per line (`form count`) | OPUS OpenSubtitles 2018, Brazilian Portuguese subtitles | 848,043 forms; 426,260,247 tokens summed over the file [V computed]; 9,882,799 bytes [V] | Content **CC BY-SA 4.0**, code MIT | [V]: README licence statement, LICENSE file (MIT, the code licence) and the file itself, downloaded at a pinned commit | **Primary** |
| **FrequencyWords, `pt_full.txt`** (European Portuguese) | Same format, European Portuguese subtitles | OpenSubtitles 2018, `pt` | 770,227 forms; 216,981,711 tokens [V computed] | CC BY-SA 4.0 | [V], downloaded at the same commit (sha256 21ac5ba5…f2a7b91cc7cd0b25d24a8dcea3ecf997277662859b8f2f) | **Companion**: variety flag (§Build, step 6) and the `br-pt-lexical-differences` concept |
| **MorphoBr** (LR-POR: Alencar, Rademaker, Cuconato) | Full-form morphological lexicon: form → lemma + part of speech + features, including diminutives and verb+clitic forms | Lexicographic | 10,885,906 form–analysis pairs; 83,703 noun, 55,468 adjective and 28,095 verb lemmas [V, README table] | **Apache-2.0** [V, README "License" section and badge] | [V] README | **Lemmatiser** (candidate lemmas) |
| **spaCy `pt_core_news_sm` 3.7.0** (Explosion) | Contextual tagger and lemmatiser | Trained on UD Portuguese Bosque v2.8 and WikiNER | — | **CC BY-SA 4.0** [V, Hugging Face model card] | [V] model card | **Lemmatiser helper**: splits ambiguous forms by context on a sample (§Build, step 4). Only its output shares are kept |
| **simplemma** (Adrien Barbaresi) | Dictionary lemmatiser, Portuguese included | Lemmatisation lists (Měchura, ODbL), Wiktionary/Kaikki, FreeLing, spaCy lookups, UniMorph, Wikinflection (CC BY 4.0) | — | Code **MIT**; data per source: Měchura lists ODbL, Wikinflection CC BY 4.0, UD-mined correction lists CC BY or CC BY-SA (Latin and Ancient Greek splits CC BY-NC-SA); no licence stated in the README for Kaikki, FreeLing, spaCy lookups or UniMorph, whose terms sit in the repo's `licenses` folder (7 files listed, not read) [V simplemma README, github.com/adbar/simplemma, read 2026-12-09] | [V] README and LICENSE | **Fallback lemmatiser** for forms MorphoBr lacks, **restricted to its non-ODbL sources** pending an owner decision (§Licence obligations) |
| **UD Portuguese Bosque / PetroGold** | Gold lemmas in context | Bosque: news, from CETEMPúblico (European Portuguese) and CETENFolha (Brazilian Portuguese) [V UD_Portuguese-Bosque, github.com/UniversalDependencies/UD_Portuguese-Bosque, read 2026-12-09]; PetroGold: oil-and-gas texts [I] | — | **CC BY-SA 4.0** [V, both LICENSE.txt files] | [V] | **Cross-check**: lemmatiser accuracy test set (§Checks) |
| **SUBTLEX-PT-BR** (Tang 2012) | Word-form frequencies, Brazilian subtitles | OpenSubtitles.org | a 61-million-word corpus of conversational Brazilian film subtitles [V kevintang.org/code/, read 2026-12-09]; 61.6M tokens and 136,147 types [I: from a search summary of the OSF wiki, not read myself; the kevintang.org page gives no type count] | **CC BY-NC-ND 4.0** [V, kevintang.org/code/ "License: CC BY-NC-ND 4.0", read through a fetch tool]; the OSF page could not be read (it rendered empty) | [V] for the licence line | **Cross-check internal only.** NonCommercial and NoDerivatives: never primary, never shipped |
| **Linguateca AC/DC frequency lists** | Form **and lemma** frequency lists, lemmatised in context by the PALAVRAS parser; per corpus and "all corpora from Brazil" (9.3 MB forms, 16.5 MB lemmas) | Mostly written: news (NILC/São Carlos, CHAVE), Corpus Brasileiro, plus small spoken corpora (C-Oral-Brasil) | listed per corpus [V] | **No licence statement on the page** [V, read today]; treat as unknown | [V] page and list sizes; licence unknown | **Cross-check internal only** (lemma ranks for written Brazilian; the lemmatisation reference to compare ours against) |
| **Leipzig Corpora Collection** (Portuguese, Brazilian web/news) | Word-form lists, 10k to 1M sentences | Web and news | — | CC BY 4.0 **per Wiktionary** [V that Wiktionary says so, `Wiktionary:Frequency_lists/Portuguese` raw page]; not verified at source | The download page is behind an anti-bot (Anubis) challenge [V]; a guessed direct file URL returned 404 [V]. Not got around | **Rejected for now**; candidate written-register companion if the page becomes readable |
| **wordfreq** (Robyn Speer) | Zipf form frequencies, Portuguese included (no pt/BR split) [V, README language table lists `pt` only] | Mixed (subtitles, web, Twitter, books) | — | Code Apache-2.0, data CC BY-SA 4.0 [V, README] | [V]: README says the data "is unlikely to be updated again" and asks that it not be converted to CSV | **Rejected**: no Brazil/Portugal split, forms only, sunset |
| **Davies & Preto-Bay, *A Frequency Dictionary of Portuguese*** (Routledge 2008) | Top 5,000 lemmas, Brazil and Portugal mixed | 20M words, written and spoken | 5,000 lemmas [V-doc, map §7] | All rights reserved [V-doc] | [V-doc] | **Cross-check internal only**; never shipped |
| **Corpus do Português** (Mark Davies) | Brazil/Portugal web and genre corpora | Web, historical | — | Queries free with limits; data sold under licence [I] | [I] | **Cross-check internal only** (spot queries) |
| **Okiri's own clip pool** | Counts from the Brazilian transcripts the feed processes | YouTube captions | grows | Okiri's own counts (storage terms open, `backend-clip-pool.md` q.4) [V-doc, via the French plan §1.1] | [I] | **Long-term companion** |

**Evidence pass 2026-12-09 (URLs fetched).** FrequencyWords README at the pinned commit, which
states "MIT License for code. CC-by-sa-4.0 for content." and the `{word}{space}{count}` format:
https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/README.md ;
the pinned `pt_br_full.txt` was re-downloaded and its size (9,882,799 bytes), line count
(848,043), sha256 and token sum (426,260,247) re-computed and match the gate block [V computed].
Also fetched: https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt ;
https://opus.nlpl.eu/legacy/OpenSubtitles2018.php ; https://github.com/adbar/simplemma ;
https://github.com/LR-POR/MorphoBr (Apache License 2.0; 83,703 / 55,468 / 28,095 lemmas;
10,885,906 pairs, all matching the table) ;
https://huggingface.co/spacy/pt_core_news_sm (CC BY-SA 4.0, 3.7.0, Bosque v2.8 and WikiNER) ;
https://github.com/UniversalDependencies/UD_Portuguese-Bosque ;
https://www.kevintang.org/code/ ; https://github.com/rspeer/wordfreq (single `pt` row, Apache
code, data CC BY-SA 4.0, "unlikely to be updated again", no CSV conversion). Unreachable:
https://www.linguateca.pt/ACDC/ and https://www.linguateca.pt/acesso/tokens/ (HTTP 503), so the
Linguateca row keeps its earlier [V] from the 2026-12-09 author pass, not re-read in this pass.

**Why FrequencyWords pt_br.** It is the only candidate found today that is (a) Brazilian rather
than mixed with European Portuguese, (b) spoken-like (subtitles), matching the feed, and (c) under
a licence the gate allows for commercial use with derivatives (CC BY-SA 4.0) [V]. Its size
(426M tokens) is ample for 12,000 lemmas [V computed]. Its two weaknesses are the ones the French
plan already named for this source [V-doc, `vocabulary-frequency-plan.md` §1.1]: **it is not
lemmatised** and **it is not cleaned**. The Build section supplies both. No openly licensed,
lemmatised Brazilian list was found: the national-corpus lemma lists available (Linguateca AC/DC)
carry no licence statement, and SUBTLEX-PT-BR is NC-ND [V].

**The OpenSubtitles layer.** FrequencyWords is derived from OPUS OpenSubtitles 2018, which offers
a `pt_br` collection. The OPUS page asks every user of the corpus to "add a link to
http://www.opensubtitles.org/ to your website and to your reports and publications produced with
the data" and to cite Lison & Tiedemann (2016) [V, https://opus.nlpl.eu/legacy/OpenSubtitles2018.php].
It states no formal licence [V: none on that page]. Okiri uses counts, not subtitle text.

---

## Licence obligations

The rules are those of `vocabulary-frequency-plan.md` §1.2 [V-doc]; the CC BY-SA 4.0 clauses
they rest on (§1(a) Adapted Material, §1(k) Share, §3(b) ShareAlike, §4 sui generis database
rights, "substantial portion") were re-read today in the legal code [V,
https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt]. Applied to pt-BR:

| Use | What Okiri must do |
|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`, hidden from clients by RLS; clients get "teach these next" and per-clip band shares) | Nothing is shared, so share-alike is not triggered [I, the French plan's inference]. Attribution still given (below) |
| **B. A bundled rank file** (`pt-BR` lemma, rank, band, part of speech, form-to-lemma map) | That file, and only that file, is released under **CC BY-SA 4.0**: credit FrequencyWords (Hermit Dave) and OpenSubtitles/OPUS, link the licence, state that it was modified (lemmatised, normalised to the 1990 spelling, filtered, re-ranked), and publish the same file at a public URL, DRM-free [V for the clauses; I for the application]. The MorphoBr analyses folded into the form-to-lemma map are Apache-2.0, which is compatible with redistribution inside a CC BY-SA file when its notice is kept [I] |
| **C. One rank shown in the UI** | Nothing on its own [I] |
| **D. Glosses, examples, lessons** | **Separate file** keyed by lemma (`pt-BR` glosses), never extra columns of the CC BY-SA table, so the share-alike boundary stays around the rank file [V-doc §1.2] |

**spaCy model output.** The model is CC BY-SA 4.0 [V]. Only aggregate disambiguation shares
(e.g. "this form is verb 70%, preposition 30%") enter the build; whether those shares are
Adapted Material of the model is doubtful but they end up inside the already CC BY-SA rank file
either way, so no new obligation arises [I].

**simplemma's ODbL data.** simplemma's data come from several sources, some under ODbL-1.0
(the Měchura lemmatisation lists) [V simplemma README, github.com/adbar/simplemma, read 2026-12-09]. ODbL is a share-alike
licence for derived databases and is not the same licence as CC BY-SA 4.0; whether lemma
assignments taken from ODbL lists can sit inside the CC BY-SA rank file (use B) without
putting it under two incompatible share-alike terms is unresolved [I]. Until the owner
decides (map judgement call 12): the fallback uses only simplemma's non-ODbL sources (CC BY
4.0 Wikinflection and UniMorph data); any form lemmatised from ODbL data is kept out of the
shipped file B (server-side ranking A only) or its lemma is assigned by hand.

**Excluded from anything shipped or used commercially:** SUBTLEX-PT-BR (NC-ND) [V], Linguateca
lists (licence unknown) [V for absence of a statement], Davies & Preto-Bay [V-doc]. They are used
only for internal comparison of ranks (facts), never copied.

**Credits entry (About → Credits, and the published TSV's header):**
"Portuguese (Brazil) word frequencies derived from FrequencyWords by Hermit Dave
(github.com/hermitdave/FrequencyWords), content licensed CC BY-SA 4.0, built from the OPUS
OpenSubtitles 2018 corpus (P. Lison and J. Tiedemann, 2016; www.opensubtitles.org).
Lemmatised with MorphoBr (Apache 2.0). Modified by Okiri. Licence:
creativecommons.org/licenses/by-sa/4.0/."

---

## Build

Input: the pinned `pt_br_full.txt` (gate block). Output: `lemma, rank, count, band, pos, flags`
plus a form-to-lemma map. Steps, in order:

1. **Parse and sanity-check.** `form count` per line; reject lines whose count is not an integer.
   The file is already lower-cased: of the top 5,000 forms only one is not letters (`nº`), and
   no form in the top 20,000 contains a hyphen [V computed: regex over the file]. **Consequence:**
   the upstream tokeniser split hyphenated words and **enclitic and mesoclitic pronouns** off their
   verbs, so the counts hold stubs such as *matá*, *fazê*, *ajudá* (from infinitive + *-lo*) and
   free *lo*, *la*, *los*, *las* (ranks 4,494; 1,199; 2,013; 4,210) [V computed]. Stubs ending
   in an accented *á/ê/ô/í* that are not words on their own map to the infinitive (*matá* →
   *matar*); free *lo/la/los/las* count to the pronoun lemma *o/a*, except the share of *la*
   that is stripped *lá* or Spanish (flagged, see 3 and 7).
2. **Spelling: the 1990 Agreement.** Merge pre-reform spellings into the AO90 form before
   counting: dropped accents on *-éia/-ói-* diphthongs in paroxytones (*idéia* → *ideia*:
   ranks 475 and 390, both in the list [V computed]), the circumflex on *-ôo/-êem* (*vôo* →
   *voo*, ranks 2,380 and 2,437 [V computed]), the trema (*ü* → *u*), and the differential
   accent of *pára* (rank 2,520 [V computed]), which goes to the verb *parar*, not to the
   preposition *para* [I for the rule set; the AO90 is in force in Brazil, map header].
3. **Missing diacritics.** Subtitles sometimes drop accents: *nao* (1,641), *voce* (838),
   *entao* (9,504) sit next to *não*, *você*, *então* [V computed: 131 of the top-1,000
   accented forms also occur stripped]. Merge a stripped form into its accented form **only
   when the stripped form is not itself a MorphoBr form**. Never merge real minimal pairs:
   *e/é*, *a/à*, *esta/está*, *nos/nós*, *que/quê*, *por/pôr*, *pode/pôde*, *para/pára*,
   *so/só*, *la/lá* [I for the list]. Accents are never stripped from lemmas.
4. **Lemmatisation.** Look every form up in MorphoBr (Apache-2.0). One analysis: count goes to
   that lemma. Several analyses: split the count by shares measured with spaCy
   `pt_core_news_sm` on a tagged sample of Brazilian subtitle text (OPUS `pt_br`), the same
   repair as French's FreqMot re-split [V-doc §1.3 for the idea; I for the shares]. Known heavy
   ambiguities to check by hand: *foi/fui/fosse* (*ser*/*ir*), *era*, *como* (*comer*/*como*),
   *consigo* (*conseguir*/pronoun, rank 391), *para* (*parar*/preposition), *casa*
   (*casar*/*casa*), *sede*, *vela*, *amo*, *canto*, *livre* [I]. Not in MorphoBr: try
   simplemma; still unknown, keep as its own lemma with flag `unknown` for review.
5. **Lemma conventions.** Nouns: masculine or base singular. Adjectives and participles used as
   adjectives: masculine singular (*obrigada* → *obrigado*). Verbs: infinitive. Articles and
   pronouns: masculine singular base, with *você*, *a gente* (pinned multiword), *o senhor/a
   senhora* kept as separate lemmas because they are taught separately (map: A1 address
   forms) [V-doc]. **Diminutives and augmentatives** (*-inho/-zinho*, *-ão*): counted to the
   base lemma with a `DIM`/`AUG` feature, except a hand list of lexicalised ones kept as their
   own lemmas (e.g. *cafezinho*, *calcinha*, *camisinha*, *salgadinho*, *cartão* [I for the
   list]) (map concept `diminutives-and-augmentatives`).
6. **Contractions.** Preposition + article/pronoun/demonstrative contractions (*do, da, no, na,
   pelo, pela, num, numa, dele, dela, nele, naquele, daqui, àquele*) credit **both** component
   lemmas (*no* → *em* + *o*), and the contraction is also kept as a display form, because
   learners must recognise it as a unit (*no* is rank 25, *dele* 129) [V computed for the
   ranks]. Colloquial reductions credit the full lemma and carry a `colloquial` flag: *pra*
   (100) and *pro* (701) → *para* (+ *o*); *tá* (362), *tô* (1,853), *tava* (3,660) → *estar*;
   *cê* (12,412) and *vc* (3,373) → *você*; *né* (980) stays its own lemma (discourse marker)
   [V computed for ranks; I for the mapping].
7. **Filters.**
   - **English and other foreign tokens**: *oh* (132), *ok* (198), *the* (486), *i* (516),
     *you* (737), *hey* (798), *and* (1,121), *yeah* (1,410) and similar appear in the top
     2,000 [V computed]. Drop any form that is not a MorphoBr/simplemma Portuguese form unless
     it is on the **loanword allowlist** (*ok/okay*, *hey* as interjections; *e-mail*, *show*,
     *site*, *game* … [I]), which keeps established Brazilian anglicisms (map concept
     `anglicisms-and-neologisms-br`).
   - **Proper nouns**: the file is lower-cased, so names cannot be caught by capitals. Drop
     forms MorphoBr does not know and that appear capitalised in >80% of their occurrences in
     the OPUS sample [I for the threshold]; review the remaining unknowns in the top 12,000 by
     hand.
   - **Single letters and artefacts**: *d* (1,352), *s* (695), *t* (1,263), *l*, *x*, *q*
     [V computed] are tokenisation debris (*d'*, *s'*, *-t*) or abbreviations; drop, except
     the words *o, a, e, é, à* [V computed: the only single letters in the top 400 are these
     five].
   - **Subtitle artefacts**: laughter and chat (*haha* 27,059, *kkk* 43,218, *rs* 19,129) and
     subtitle credits [V computed for the ranks]; drop from the ranked lemma list, keeping the chat
     tokens (*kkk*, *rs*, and *vc*, *tb*, *pq*, *blz* where present) on a list for
     `informal-messages` (A2); slang proper goes to `giria-and-youth-language` (C1).
   - **Variety flag**: a form ranked far higher in the European list (`pt_full.txt`) than in
     the Brazilian one is flagged `pt-PT?` for review. The Brazilian file already prefers the
     Brazilian word (*ônibus* 1,283 vs *autocarro* 20,140; *celular* 994 vs *telemóvel*
     19,831; *trem* 1,122 vs *comboio* 7,043; *equipe* 506 vs *equipa* 7,397; *fato* 672 vs
     *facto* 9,698) [V computed], but the European words are present, so some subtitle files
     are European [I]. Flagged lemmas feed `br-pt-lexical-differences`, not A1–B1 lessons.
8. **Hand-pinned lists** (forced into band 1 or 2 whatever their measured rank, because the
   map teaches them at A1; single words and labels only):
   - **numbers**: *um/uma, dois/duas*, 3–20, tens, *cem/cento*, hundreds with gender
     (*duzentos/duzentas* …), *mil*, *milhão*; ordinals 1st–10th (map `numbers-time`);
   - **pronouns and address**: *eu, você, ele, ela, a gente, nós, vocês, eles, elas, o senhor, a
     senhora*, clitics *me, te, se, o, a, lhe, nos*; *tu* pinned for recognition only (rank 971
     [V computed]) (map: `tu` recognition at A2) [V-doc];
   - **function words**: articles, the contractions of step 6, core prepositions and
     conjunctions;
   - **greetings and courtesy**: *oi, olá, tchau, bom dia, boa tarde, boa noite, obrigado,
     por favor, desculpa, com licença, tudo bem, valeu* (single words and fixed labels);
   - **days, months, colours, family** (thematic A1 sets whose members fall below rank 1,000);
   - **post-2018 everyday Brazil**: *Pix* is at rank 30,024 in a 2018 corpus [V computed] but
     is a daily word now (instant payments, map `everyday-transactions`) [I]; pin it, and
     revisit with clip-pool counts.
9. **Version pin.** The build script pins the commit and sha256 in the gate block and refuses
   another file. A rebuild from a new upstream commit is a reviewed change with a diff of the
   top 3,000.

**Tokeniser for the app and the feed.** Proposed id `pt-BR-contraction-v1` [I, name is a
proposal]: lower-case, keep diacritics, split on hyphens **but** re-attach *-lo/-la/-los/-las/-me/
-te/-se/-nos/-lhe* to the verb's lemma (so live tokenisation matches step 1), expand the
contractions of step 6, and map the reductions of step 6. Same rules on device and server.

---

## Targets and bands

**Cumulative lemma targets: the D5 defaults, unchanged.** A1 1,000 · A2 2,000 · B1 3,000 ·
B2 5,000 · C1 8,000 · C2 12,000. The map's §3 adopts these numbers and says they are planning
numbers, not research findings for Portuguese [V-doc]. I found no Portuguese per-level
vocabulary-size study that would justify different values [I]. They suit the data:

| Top N **forms** | Token coverage of the subtitle corpus |
|---|---|
| 100 | 51.6% |
| 500 | 70.2% |
| 1,000 | 76.8% |
| 2,000 | 82.6% |
| 3,000 | 85.6% |
| 5,000 | 89.2% |
| 8,000 | 92.0% |
| 12,000 | 94.0% |
| 20,000 | 96.1% |

[V computed: sum of counts of the first N lines of the pinned `pt_br_full.txt` divided by the
sum over all 848,043 lines; raw forms before any filtering or lemmatisation.] **Lemma** coverage
at each N will be higher, because Portuguese verbs have many forms per lemma; it was not computed
(no lemmatiser was run in this session). The French plan's experience is that lemma coverage at
3,000 reaches the comprehension zone of a spoken feed [V-doc, §2.2]; recompute for pt-BR after the
build.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages["pt-BR"].bandEdges`:

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

Seven ascending edges, eight bands (band 8 is beyond 12,000), identical to French [V-doc:
`TargetLanguageConfig.swift` French block; `config.ts` default], so that the level targets fall
exactly on band edges (A1 = end of band 2, A2 = 3, B1 = 4, B2 = 5, C1 = 6, C2 = 7) and
`commonBandCeiling` behaves as for French. The 500 edge splits A1 into a survival core and the rest.

**Spanish speakers** (es) will recognise many band 3–6 written words through cognates; the
targets stay the same but level checks for es natives weight listening and the false-friends
list, as the map says [V-doc, map §3].

---

## Lessons and feed

**Lessons.** Each vocabulary concept of the map takes its words from the frequency-ranked lemma
list, filtered by its theme (Okiri's own tags, in the separate glosses file), highest rank first.
"Core" bands are what the concept teaches; "stretch" bands may supply a few thematic words that
the theme needs although they are rarer (e.g. *cotovelo* for `body-vocab`). Hand-pinned items of
§Build step 8 override bands.

| Level | Concepts (ids from `docs/curriculum/pt-BR.md`) | Core bands | Stretch |
|---|---|---|---|
| A1 | `everyday-vocab`, `common-verbs`, `common-adjectives` | 1–2 (ranks 1–1,000) | — |
| A1 | `numbers-time`, `days-months-seasons`, `family-vocab`, `colors-vocab` | pinned (step 8) | 3 |
| A1 | `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` | 1–2 | 3–4 |
| A2 | `ficar-uses`, `saber-vs-conhecer` (single high-frequency verbs) | 1 | — |
| A2 | `informal-messages` (register) | the chat-token list (step 7: *kkk*, *rs*, *vc*, *tb*, *pq*, *blz*), any band | — |
| A2 | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | 2–3 (ranks 501–2,000) | 4 |
| B1 | `levar-trazer-ir-vir` | 1–2 | — |
| B1 | `everyday-colloquial-br` | words flagged `colloquial` (step 6), any band ≤ 4 | 5 |
| B1 | `false-friends` | per native language list (es longest), drawn from bands 1–5 | — |
| B1 | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | 3–4 (ranks 1,001–3,000) | 5 |
| B2 | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | 4–5 (ranks 2,001–5,000) | 6 |
| B2 | `word-building` | derivational families of lemmas in bands 1–5 | 6 |
| B2 | `br-pt-lexical-differences` | lemmas flagged `pt-PT?` (step 7) and their Brazilian pairs | — |
| C1 | `academic-lexicon`, `synonym-precision`, `bureaucratic-and-legal-portuguese`, `proverbs-and-references` | 5–6 (ranks 3,001–8,000) | 7 |
| C1 | `anglicisms-and-neologisms-br` | the loanword allowlist (step 7) plus pins | any |
| C1 | `giria-and-youth-language`, `strong-language-awareness` | flagged recognition lists (step 7), any band | — |
| C2 | `connotation-and-nuance`, `rare-and-literary-lexicon` | 7–8 (ranks 8,001+) | — |

Phrasing concepts (`everyday-transactions`, `online-transactions`, `idioms`,
`idiomatic-fluency`, `reformulating`, `verb-noun-collocations`) are multiword: the single-word
list orders their component words, not the expressions themselves [I].

**Feed** (mechanics as `vocabulary-frequency-plan.md` §3.4 [V-doc]):
- **Clip ranking**: each clip's transcript is tokenised with `pt-BR-contraction-v1` and
  lemmatised server-side; its share of tokens above the learner's `commonBandCeiling` (the rare
  share) ranks clips, so a learner at A2 sees clips mostly within bands 1–3.
- **Pre-teaching**: the most frequent lemmas in a clip that the learner does not know yet are
  pre-taught or made tappable, highest rank first; `colloquial` reductions (*tá, pra, né*) are
  glossed to their full forms at A1–A2.
- **Variety**: clips are Brazilian by default; lemmas flagged `pt-PT?` are not pre-taught
  before B2.

---

## Checks

**Computed today** [V computed, scripts run on the pinned files in session scratch space]:
- File: 848,043 forms, 426,260,247 tokens; European companion 770,227 forms, 216,981,711 tokens.
- Brazil–Portugal overlap: 83.0% of the top 1,000 forms and 82.5% of the top 5,000 forms of
  the Brazilian list are also in the European list's top 1,000 / 5,000 (set intersection of
  the first N lines of each file). The rest is where the variety flag works.
- Variety pairs (ranks in the Brazilian list): *ônibus* 1,283 / *autocarro* 20,140;
  *celular* 994 / *telemóvel* 19,831; *geladeira* 3,803 / *frigorífico* 21,890; *trem* 1,122 /
  *comboio* 7,043; *equipe* 506 / *equipa* 7,397; *fato* 672 / *facto* 9,698; *registro* 2,206 /
  *registo* 16,327. The list is Brazilian-dominated, with European leakage.
- Colloquial Brazilian forms are well represented: *pra* 100, *gente* 274, *tá* 362, *né* 980,
  *legal* 290, *cara* 104.
- Spelling: both pre- and post-AO90 forms are present (*idéia* 475 / *ideia* 390; *vôo* 2,380 /
  *voo* 2,437), so step 2 is required.
- Artefacts: 15 English tokens in the top 2,000; stripped-accent duplicates for 131 of the top
  1,000 accented forms; zero hyphenated forms in the top 20,000 (clitics split).

**To run after the build** (not done in this session):
1. **Lemmatiser accuracy**: compare MorphoBr + share lemmatisation with the gold lemmas of UD
   Portuguese Bosque (CC BY-SA 4.0 [V]) on its Brazilian sentences; target ≥ 95% token accuracy
   [I for the target].
2. **Rank agreement (internal only)**: top-1,000 lemma overlap with Linguateca AC/DC "all
   corpora from Brazil" lemma list (written; expect lower agreement, as French book vs subtitle
   was 72% [V-doc]) and with SUBTLEX-PT-BR forms (spoken; expect high agreement). Only overlap
   percentages are recorded; neither list is copied.
3. **Lemma coverage** at 1k/2k/3k/5k/8k/12k on the subtitle corpus and on a sample of Okiri's
   Brazilian clip transcripts; tag [V computed].
4. **Audit of the top 500 lemmas by hand** (two AI reviewer passes, `reviews/pt-BR.md`):
   wrong lemma, proper nouns, European-only words, artefacts.
5. **Pinned-list check**: every pinned item exists in the output and sits in band ≤ 2.

**Known data problems.**
- **Translationese** [I]: many OpenSubtitles files are translations of English films and series,
  so some English-driven words and phrasings are over-represented relative to native Brazilian
  speech. Mitigation: clip-pool counts (long term) and the rank-agreement check above.
- **Subtitle register** [I]: subtitles compress and normalise speech; very informal reductions
  (*cê*, rank 12,412) are under-counted relative to conversation.
- **Date** [V computed]: a 2018 corpus misses newer everyday words (*Pix* 30,024, *whatsapp*
  68,648), handled by pins and later by clip-pool counts.
- **European leakage** (above) and **clitic splitting** (Build step 1).
- **Leipzig** could not be read (anti-bot page) and **SUBTLEX-PT-BR** size figures were not read
  at source; both remain open items for a later session.

**Native-language pitfalls the plan feeds** (for the glosses file; contrast detail lives in the
map §5): Spanish (es) cognates and false friends make bands 3–6 look easier than they are;
English (en) and French (fr) speakers meet frequent cognates with different meanings in the same
bands; Mandarin (zh-Hans) and Hindi (hi) speakers get no cognate help, so for them the band
targets are the real workload [I].
