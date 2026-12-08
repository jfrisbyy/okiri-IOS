# Indonesian (`id`): launch readiness brief

**Status:** for owner review, 8 December 2026 (mapping round 3). Documents only; nothing here
changes code. The concept map is `docs/curriculum/id.md` (202 concepts, A1–C2, passes
`validate.py`).

**Owner decision, 8 December 2026:** Indonesian launches at **full launch level**, with no beta
label, and content as immersive as French or Spanish. This brief takes that as given and lists
what full launch still needs. Indonesian was already a Wave C language in `launch-languages.md`
[V-doc].

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Indonesian is easy on vendors and rich in content. The work is in the gap between written
Indonesian and the Jakarta colloquial speech that fills real videos, and in keeping Malaysian
Malay out.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions (automatic captions exist for Indonesian [V-doc:
  `launch-languages.md`]). Then ElevenLabs Scribe, which puts Indonesian (`ind`) in its
  "Excellent" bucket (≤ 5% WER) [V S1], and Deepgram Nova-3 `id` [V S3].
- **Live ASR:** Deepgram Nova-3 has a monolingual `id` model and lists Indonesian among the
  languages of `language=multi` code-switching, which now covers 55 languages with optional
  `language_hint` [V S3]. Okiri's config defines `liveTagged` as Deepgram's 10-language set,
  which does not include Indonesian [V S4], so per-word tags must be tested first (§4).
- **TTS:** ElevenLabs v4, v4 Turbo, v3, v3 Conversational and Multilingual v2 list Indonesian
  [V S2]. The voice library returned 60 professional Indonesian voices on its first page, with
  more available, from news readers to casual social-media voices [V S8]. Azure has six `id-ID`
  voices [V S5].
- **Agents:** `id` **is** in Okiri's `agentLanguages` [V S4].
- **Pronunciation assessment:** Azure's pronunciation-assessment list does **not** include
  `id-ID` [V S5], so scoring is Okiri's own, on Omnilingual.
- **Open ASR:** Omnilingual `ind_Latn` has 1,799.5 training hours and CER 1.8 (Meta's 7B table)
  [V S6]. The MMS adapter `ind` and MMS-TTS `facebook/mms-tts-ind` exist [V S7]. Common Voice has
  35 validated hours [V S9]; FLEURS `id_id` exists [V S10].

**The real work:**
1. **Colloquial vs written Indonesian.** Videos, podcasts and comments use *nggak*, *udah*,
   *aja*, *gimana*, *bikin*, *gue*, *lo*, the nasal prefix and *-in*, where writing uses
   *tidak*, *sudah*, *saja*, *bagaimana*, *membuat*, *saya*, *kamu*, *meN-* and *-kan* [V KBBI
   labels; I]. The map teaches both layers from A1. The frequency list, the lemmatiser, the
   grader, the tap cards and Kiri must all handle both.
2. **Malaysian contamination.** LLMs and web corpora mix Indonesian and Malaysian Malay [I], and
   popular Malaysian cartoons circulate in Indonesia. Every generated item needs a
   Malaysian-lexicon check, and every clip a variety tag.
3. **English mixing** in urban youth speech and podcasts [I]: captions, taps and the frequency
   list must tag English spans.
4. **Sensitive topics.** Ethnicity, religion, race and inter-group relations (*SARA*) are legally
   and socially sensitive [I]. They go on the never-auto list.

**Relation to Malay (`ms`).** The two maps share 177 concept ids (map header). They should also
share:
- the morphological analyser and affix stripper;
- the speech harness and the vendors;
- the bake-off scripts.

They must not share:
- the frequency list;
- the lexicon;
- few-shots;
- voices;
- the content allowlists.

Building `id` and `ms` together saves roughly a third of the engine work (`ms` brief §8) [I].

**What full launch still needs, in order** (§8):
1. Native reviewers: at least one Jakarta-based and one from outside Java, ideally a BIPA
   teacher.
2. A spoken frequency list with a standard–colloquial pair table, and English and Malaysian
   tagging.
3. A colloquial normaliser for taps, counting and grading.
4. An `id` entry in `speak.routing.recognisers`, after a bake-off on real clips.
5. Channel and news allowlists (§3) and the SARA never-auto rules.
6. Native-written few-shots with a register rule per level, and the Malaysian contamination
   check.
7. The pronunciation card on Omnilingual.

---

## 1. Dialect and orthography

- **Varieties taught** (map, header):
  - **standard Indonesian** (*Bahasa Indonesia baku*) for reading, writing and formal speech;
  - **colloquial Indonesian** for listening and everyday speech. This is the Jakarta-centred
    urban speech of national media and online video, shaped by Betawi [I]. Its neutral forms
    (KBBI label *cak*) are produced from A1. Its Jakarta-only forms (*gue*/*lo*, *-in*,
    accidental *ke-*, prokem) are recognised from A1 and produced optionally from A2–B2.
- **Pronunciation norm:** a neutral Jakarta-standard accent with full final *a* (unlike
  Malaysian speech) [I]. Regional accents are accepted in all speaking tasks and taught for
  recognition at C1.
- **Orthography:** EYD V (*Ejaan Bahasa Indonesia yang Disempurnakan*, fifth edition), online at
  https://ejaan.kemendikdasmen.go.id [V S13]. It sets:
  - 26 letters with Indonesian names;
  - four diphthongs *ai*, *au*, *ei*, *oi*;
  - an optional *ê* for the schwa;
  - *di*/*ke*/*dari* written apart and *di-* joined;
  - *-lah*/*-kah* joined and *pun* apart;
  - a dot for thousands and a comma for decimals.

  KBBI VI Daring (https://kbbi.kemendikdasmen.go.id, updated October 2026) is the dictionary
  [V S14]. The ministry's sites moved from `kemdikbud.go.id` to `kemendikdasmen.go.id`; the old
  host names did not resolve today [V S13].
- **Accepted:**
  - standard and neutral colloquial forms in any answer;
  - Jakarta forms in casual tasks;
  - chat spellings (*gak*, *yg*, *bgt*) in informal-message tasks only, with the standard form
    shown;
  - *ê* equal to *e*.
- **Recognition only:**
  - regional accents and regional words inside Indonesian;
  - Malaysian and Singapore Malay;
  - literary markers, old spellings and classical texts (map, C1–C2).
- **Name in the app** *(judgement)*: "Indonesian" in English UI and "Bahasa Indonesia" in
  Indonesian UI. Never "Bahasa" alone, which only means "language" [I].
- **Typed answers:** no special letters; a standard keyboard.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side and
never shown to learners. It ranks **root plus affix pattern**, with standard and colloquial forms
merged (map §3).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Indonesian captions first, then YouTube automatic captions through Supadata) | What learners actually hear in the feed, colloquial included | Target ≥ 3M running words [I] | Counting only, never redistributed [I] | Primary ranking source once large enough |
| 2 | **BabelSpeech "40 hours Indonesian Colloquial ASR Speech Dataset"** (Hugging Face) | Colloquial speech with transcripts | ~40 h by its title | Tagged Apache-2.0; **gated**, card not readable without access [V S11]; confirm provenance and consent | **First spoken seed** if provenance checks out |
| 3 | **Common Voice `id`** | Read speech, many speakers | 69 h recorded, 35 h validated, 689 speakers [V S9] | CC0 [I] | ASR and pronunciation test sets; small counting input |
| 4 | **FLEURS `id_id`** | Read speech | Small [I] | CC BY 4.0 [V-doc: `lingala-frequency.md`, FLEURS card] | ASR test material [V S10 exists] |
| 5 | **OpenSubtitles `id`** (OPUS) | Film and TV dialogue | 73.8M English–Indonesian pairs [V-doc: `launch-languages.md`] | Subtitle rights unclear, as for other languages [I]; OPUS page not reachable today [V S18] | Volume source, down-weighted; good for colloquial dialogue |
| 6 | **`malaysia-ai/indonesian-youtube`** | Indonesian YouTube speech | Not measured | **CC BY-NC 4.0** [V S11] | ASR evaluation only; not for the product list |
| 7 | **`indonesian-nlp/librivox-indonesia`** | Audiobook speech (LibriVox) | Not measured | Tag says only "cc" [V S11]; LibriVox recordings are public domain [I] | Pronunciation reference tests if confirmed |
| 8 | **TITML-IDN** | Read speech, research corpus | Small [I] | "other" [V S11] | Research comparison only |
| 9 | **Leipzig Corpora Collection**, Indonesian news and web | Written register | Not checked (behind a bot check today [V S18]) | Largely CC BY [I] (verify) | Reading-difficulty profile; never the ranking source |
| 10 | **KBBI VI Daring** | Standard lemmas, *cak* and *Jk* labels, variant links | Query only | **Content copyrighted**: the site states so [V S14] | Look-ups to check the pair table; no bulk copying |
| 11 | **IndoCollex** | Colloquial-to-standard word transformations | Dataset | **MIT** [V S12] | Seed for the colloquial normaliser |
| 12 | **MALINDO Morph** | Root and affix analysis for Malay and Indonesian | Dictionary | CC BY 4.0 on the SEACrowd mirror; a conflicting listing exists [V, secondary: `ms` brief S15] | Lemmatiser lexicon **once the licence is confirmed** |

### 2.2 What to build first

1. **Analyser** (§2.3), shared with Malay. **Effort:** 4–5 days if built with `ms`, 6–7 days
   alone [I].
2. **Colloquial normaliser and pair table** for the top 500 lemmas:
   - spelling variants (*nggak*/*enggak*/*gak*/*ga*; *gue*/*gw*; *lo*/*lu*);
   - colloquial forms (*udah*, *aja*, *gimana*, *kayak*, *bikin*);
   - nasal-prefix forms, *-in* forms and accidental *ke-* forms.
   KBBI is used for checking, IndoCollex as the seed, and a native reviewer against the spoken
   sources. **Effort:** 3–4 days engineering plus 2 days reviewer time [I].
3. **English-span tagger** (lexicon plus LLM span pass, as `lingala-frequency.md` §1.4) and a
   **Malaysian flag** (words in the Malaysian lexicon but not the Indonesian one: *kereta* for
   car, *pejabat*, *percuma*, *awak* as "you"). **Effort:** 2–3 days, half shared with `ms` [I].
4. **First list** from sources 1–2, with 5 down-weighted, then re-rank as pool captions grow.
   **Effort:** 2–3 days [I].
5. **Hand lists pinned:**
   - numbers, classifiers and rupiah amounts;
   - pronouns and address titles;
   - particles (*ya*, *kan*, *sih*, *dong*, *kok*, *deh*, *lho*, *nih*, *tuh*);
   - greetings and religious formulas.

### 2.3 Engine notes (Latin script; no script track)

Indonesian is written in the Latin alphabet with no required diacritics, so it needs **no script
track, no reading aids and no finger tracing**.

**Tokeniser and analyser.**
- Whitespace and punctuation tokens.
- Clitic splitting: *-nya*, *-lah*, *-kah*, *-tah*, *-ku*, *-mu*, and *ku-*/*kau-* on verbs
  (EYD V writes them joined [V S13]).
- Hyphen-aware doubling.
- Particles tagged, not lemmatised.

**Analyser tools** (licences read today [V S12]):

| Tool | What it does | Licence | Fit |
|---|---|---|---|
| **MALINDO Morph** | Morphological dictionary for Malay and Indonesian | CC BY 4.0 vs CC BY-NC-SA conflict [V, secondary] | Best lexicon if cleared; shared with `ms` |
| **PySastrawi** 1.2.1 | Rule-based Indonesian stemmer | **MIT** | Fallback root finder; known to over-stem [I], so never the lexicon |
| **nlp-id** 0.1.24.0 (kumparan) | Tokeniser, lemmatiser, POS tagger | **MIT** | Candidate lemmatiser; test on colloquial text [I] |
| **Stanza** 1.15.1 | UD-based tokeniser, lemmatiser, tagger | **Apache-2.0** code; models trained on UD Indonesian treebanks (**CC BY-SA 4.0**) [V] | Good for standard text; check whether the model licence matters for server use [I] |
| **spaCy** 3.8.18 | Indonesian tokeniser rules | **MIT** | Tokenisation only |
| **Aksara** (Universitas Indonesia) | Morphological analyser, POS, dependency parser | **AGPL-3.0** | **Offline analysis only**; do not link into the server or app unless the owner accepts AGPL terms |
| **IndoNLU** | Benchmarks and models | **Apache-2.0** | Evaluation, not production |
| **IndoCollex** | Colloquial word-formation dataset | **MIT** | Seed for the colloquial normaliser |
| **kamus-alay** (colloquial lexicon, Salsabila et al. 2018) | Colloquial-to-standard lexicon | **No licence file** (README only) [V] | Do not use until the authors grant permission |

**Normalisation for grading** *(judgement)*:
- Unicode NFC and case folding; *ê* equals *e*.
- Standard and neutral colloquial forms are equivalent (pair table).
- Jakarta forms (*gue*, *lo*, *-in*) are accepted in casual tasks. In formal tasks they get a
  register note, not an error.
- Dropped *meN-* and nasal-prefix forms are accepted on frequent verbs in speaking tasks.
- *di-* and *di* spacing errors are flagged as spelling notes, not grammar errors.
- **Numbers:** *5.000*, *5000*, *5 ribu* and *lima ribu* are all equal. The EYD dot for
  thousands and comma for decimals is shown in model answers [V S13]. A learner's English-style
  *5,000* is accepted with a note, never read as five.
- **Times:** EYD V allows both *19.00* and *19:00* [V S13]; accept both.
- Chat spellings are accepted only in informal tasks.
- Malaysian words are flagged and shown with the Indonesian word; they are not counted as
  grammar errors.
- Personal names keep their old spellings and are never "corrected".

**Input:** a standard keyboard. Tiles at A1 for noun-first order and for word order around
*yang*.

**Fonts:** system fonts.

**Feed cards that apply:** the standard Latin set (word taps, phrase cards, pronunciation card,
music, news, discover), plus a **register badge** on tap cards: *baku*, *cakapan* (everyday) or
*Jakarta*. Without it, the colloquial layer reads as errors *(judgement)*.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S16]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S16] | Level | Notes |
|---|---|---|---|---|
| Learner | Learn Indonesian with IndonesianPod101 (`@IndonesianPod101`) | 101K | A1–A2 | Structured lessons; check spoken vs textbook forms |
| Learner | Learn Indonesian Online (`@Learnbahasa.indonesia`), Easy Indonesian (`@easyindonesian`), Smart Family: Learn Indonesian (`@SmartFamilyIndonesian`) | 42.4K, 4.81K, 5.98K | A1–B1 | Easy Indonesian has street interviews in the Easy Languages style [I] |
| Learner (official) | BIPA Kemdikbud (`@bipakemdikbud`) | 2.7K | A1–B1 | Badan Bahasa's BIPA channel; small |
| Children | Nussa (`@NussaOfficialSeries`) | 12.7M | A1–A2 | Animation with Islamic values [I]; tag as religious content |
| Children | Riko The Series (`@RikoTheSeries`), Diva The Series (`@divatheseries`) | 3.82M, 9.79M | A1–A2 | Riko also has Islamic themes [I]; tag |
| Children | Didi & Friends – Lagu Anak-Anak Indonesia (`@didiandfriendsindonesia`) | 2.64M | A1 | **Indonesian channel**; the Malaysian one (`@didiandfriendsmalaysia`, 7.64M) is `ms`, do not mix |
| Children | Pinkfong Indonesian (`@Pinkfong_Indonesian`), Kids Channel Indo (`@kidschannelindo-laguanakan2413`), Si Juki (`@siJukiHoki`) | 5.86M, 812K, 483K | A1–A2 | Songs, dubbed shows, a local comic hero |
| Children (Malaysian) | *Upin & Ipin* (only fan and re-upload channels came up, e.g. `@UI_Indo` 202K) | — | C1 | Popular in Indonesia but **Malaysian Malay**: tag `ms`; official channel to find |
| Explainers | Kok Bisa? (`@KokBisa`), MALAKA (`@MalakaProjectid`), Narasi Newsroom (`@NarasiNewsroom`) | 6.5M, 1.42M, 1.66M | B1–B2 | Clear explainers; Narasi is current affairs, so check politics |
| News | KOMPASTV (`@kompastv`), tvOneNews (`@tvOneNews`), CNN Indonesia (`@CNNIDOFFICIAL`), METRO TV (`@metrotvnews`) | 20.2M, 16.5M, 12M, 11.3M | B1–C1 | The big TV news channels |
| News | Kompas.com (`@kompascom`), Liputan6 (`@liputan6_news`), CNBC Indonesia (`@CNBC_ID`), detikcom (`@detikcom`), kumparan (`@kumparan`), Tempodotco (`@tempovideochannel`) | 6.32M, 2.87M, 2.92M, 2.31M, 2.28M, 2.04M | B1–C1 | Online newsrooms' video |
| News (public, international) | TVRI Nasional (`@TVRINasional`), BBC News Indonesia (`@BBCNewsIndonesia`) | 1.41M, 1.64M | B1–C1 | Public broadcaster; BBC's careful broadcast speech |
| Creator, vlog | Ricis Official (`@RicisOfficial1795`), Arief Muhammad (`@ariefmuhammaddd`), Raditya Dika (`@radityadika`) | 50.5M, 3.18M, 12M | B1–C1 | Heavy Jakarta colloquial; ideal B2 listening |
| Creator, mixed languages | Nihongo Mantappu / Jerome Polin (`@nihongomantappu`), Gita Savitri Devi (`@GitaSavitriDevi`) | 10.7M, 1.34M | B2–C1 | Mixes Japanese or English with Indonesian; tag per clip |
| Comedy | Majelis Lucu Indonesia (`@mli.creativemedia`), Tahilalats TV (`@TahilalatsTV`), Bintang Emon (`@BintangEmonn`), Pandji Pragiwaksono (`@pandji.pragiwaksono`) | 2.64M, 734K, 542K, 1.83M | B2–C1 | Stand-up and sketches; satire can be political |
| Cooking and food | Devina Hermawan (`@devinahermawan`), Arnold Poernomo (`@arnoldpoernomo`), Nex Carlos (`@NexCarlos`) | 4.36M, 3.13M, 5.27M | A2–B1 | Recipes and food vlogs; visual support |
| Culture | IndonesiaKaya (`@IndonesiaKaya`) | 492K | B1–B2 | Arts and regional culture |
| Sport | PSSI TV (`@PSSITV`) | 1.52M | B1–B2 | Football association; national team |

**Gaps:** learner channels are small apart from IndonesianPod101. Most real content is
colloquial, which is why the map teaches the colloquial layer from A1.

### 3.2 Radio and TV

- **TVRI** (public TV): https://www.tvrinews.com returned 200 [V S17].
- **RRI** (public radio): https://www.rri.co.id refused the script (403) [V S17]; regional
  stations [I].
- **Private TV news:** Kompas TV (https://www.kompas.tv, 200), Metro TV
  (https://www.metrotvnews.com, 200), tvOne [V S17 for the two sites].
- **Streaming:** Vidio (https://www.vidio.com, 200 [V S17]) carries sinetron, films and sport;
  official clips only.
- **Radio for younger listeners:** Prambors (https://www.prambors.com, 200; YouTube 199K) and Gen
  FM (https://www.genfm.com, 200) [V S17]: fast Jakarta speech, B2–C1.
- **Films and series learners seek out** [I]: popular sinetron, recent Indonesian films, and
  the *Agak Laen* comedy group (YouTube 1.32M [V S16]; Batak-Medan humour, tag the accent).

### 3.3 News outlets (for `social-news` and the News feed type)

HTTP status today [V S17]:
- **Antara** https://www.antaranews.com (200): the national news agency; first choice for
  neutral wire copy.
- **Kompas.com** https://www.kompas.com (200), **detikcom** https://www.detik.com (200),
  **CNN Indonesia** https://www.cnnindonesia.com (200), **Liputan6** https://www.liputan6.com
  (200), **CNBC Indonesia** https://www.cnbcindonesia.com (200), **Republika**
  https://www.republika.co.id (200): large Indonesian-language outlets. Ownership and leanings
  differ [I]; balance sources on political stories.
- **Tempo** https://www.tempo.co, **kumparan** https://kumparan.com, **Tirto** https://tirto.id:
  returned 403 to the script [V S17] but are major outlets [I]. Perplexity's citations will
  include them.
- **International Indonesian services:** **BBC News Indonesia** https://www.bbc.com/indonesia
  (200), **VOA Indonesia** https://www.voaindonesia.com (200), **DW Indonesia**
  https://www.dw.com/id (200): careful, clear writing; good B1–B2 material.
- **Narasi** https://narasi.tv (200): explainers and current affairs.
- **English-language:** The Jakarta Post https://www.thejakartapost.com (200): for marketing
  context only, not target-language content.
- **Easy news:** none found [I]; Okiri's own graded rewrites fill the A2–B1 gap.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets.
This list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Indonesian pop is large and mostly sung in Indonesian [I]. Channels found today [V S16]:

| Group | Artists (YouTube subscribers) | Notes |
|---|---|---|
| Pop | Tulus (`@musiktulus`, 2.4M), Lyodra (2.23M), Nadin Amizah (1.36M), Hindia (1.2M), Raisa (1.12M), Mahalini (1.05M), Bernadya (641K), Juicy Luicy (254K) | Clear lyrics; Bernadya and Hindia are recent favourites [I] |
| Bands | Sheila on 7 (853K), Dewa19 (679K) | Classics with sing-along lyrics |
| Dangdut | Rhoma Irama (3.08M) | Older dangdut, cultural weight |
| Javanese | Denny Caknan (7.14M) | Sings largely in **Javanese** [I]: tag `jv`, never as Indonesian lyrics |

Embed official uploads only; two-line lyric limit (`social-song`). Song lyrics use *-ku*/*-mu*
and literary words heavily (map, `pronoun-clitics-ku-mu`), which makes them good B1 material.

### 3.5 Podcasts

- **Deddy Corbuzier** (`@corbuzier`, 25.4M), Podkesmas (486K), Rintik Sedu (505K) [V S16]:
  conversational Indonesian with Jakarta forms and English mixing; B2–C1. Deddy Corbuzier's
  podcast often hosts politicians [I]: tag, and never auto-publish political episodes.
- **Najwa Shihab** (`@NajwaShihab`, 10.5M) [V S16]: interviews and current affairs; clear speech
  but political; never auto-published (§6).

### 3.6 Marketing fit

- **Demand:** Duolingo has an Indonesian course with 1,267,845 learners
  [V-doc: `language-opportunity-research.md`]. Indonesian has about 78M L1 and 177M L2 speakers
  [V-doc: same file]. "berita hari ini" searches show a median of about 105K views [V-doc: same
  file]. Scores: demand 3, opportunity 2.
- **Okiri's angle:** "the Indonesian you actually hear". Courses teach *baku* Indonesian [I];
  Okiri teaches it alongside the colloquial layer every video uses, with a register badge on
  every word.
- **Audiences** [I]:
  - Australians (Indonesian is taught in Australian schools);
  - expats and long-stay residents in Jakarta and Bali, and digital nomads;
  - partners and families in mixed marriages;
  - Indonesian heritage learners in the Netherlands, Australia and the US;
  - business travellers;
  - Malay speakers who want Indonesian usage (a C1 bridge).
- **`social-viral` hooks:** textbook vs real (*tidak* vs *nggak*), *gue* and *lo*, what *sih*,
  *dong* and *kok* do, Indonesian vs Malaysian words. Always affectionate, never mocking (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe v3** (Indonesian "Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `id`. 4. **Azure** fast or batch transcription `id-ID`. 5. **Own:** Omnilingual CTC 1B v2. Then an **LLM pass** for names, English spans and colloquial spellings. The transcript keeps the spoken form, and the normaliser (§2.2) maps it for taps and counting | YT [V-doc]; Scribe [V S1]; Deepgram [V S3]; Azure [V S5]; Omni [V S6] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `ind_Latn` (1,799.5 h, CER 1.8, Apache-2.0). **MMS-1b-all** adapter `ind` (CC BY-NC, pre-commercial benchmark only) | [V S6], [V S7] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S4]. **Recommendation:** start with `id: "liveTarget"` on **Deepgram Nova-3 `id`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). **Test Nova-3 `language=multi` with `language_hint=id` and `en`**: Indonesian is in its 55-language code-switching list [V S3]. If it returns reliable per-word language tags for Indonesian, `liveTagged` becomes possible, but only after the owner widens the `liveTagged` definition in `config.ts`, which today names Deepgram's 10-language set [V S4]. Scribe v3 Live as a third candidate | [V S3], [V S4]; per-word tags to test [I] |
| **Code-switching** | Indonesian–English mixing among urban younger speakers and in podcasts [I]; Indonesian–regional-language mixing (Javanese, Sundanese) in regional content [I]. Route 3 by default; the Nova-3 `multi` test above decides route 1 | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** | **`id` is in `agentLanguages`** [V S4]. Kiri calls and scenarios can run on Agents. Test the recogniser on colloquial learner speech in the bake-off | [V S4] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live; v3 and Multilingual v2 also list Indonesian). Library voices, labelled `id-standard` or "Indonesian" [V S8]: **teaching and scenes:** Jonathan Wiratama, Pratama, Cahaya (casual, young), Citra, Anjani, Janu (warm, neutral); **news and formal:** Arunika (national TV voice-over), Mahaputra, Pramoedya Chandra; **children:** Kak Ceria; **regional C1 scenes:** Putri Maharani, Andra, Garaudi (described as Javanese-accented). 2. **Azure** `id-ID-GadisNeural`, `id-ID-ArdiNeural`, the Ardi and Gadis HD voices, and the MAI-Voice-2 Flash voices Cahya and Sari. 3. **MMS-TTS `ind`** (CC BY-NC) for pre-commercial reference audio only. Test every chosen voice on colloquial text (*nggak*, *gue*, *wkwk*, particles) and on rupiah amounts and EYD numbers [I] | [V S2], [V S8, read-only search, no credits], [V S5], [V S7] |
| **Pronunciation feedback** | **Okiri's own GOP-SF scorer on Omnilingual** (`omnilingual-vs-mms.md`), at the Practice level, outside level-up. Azure pronunciation assessment **does not list `id-ID`** [V S5], so there is no vendor benchmark. Scored: final glottal stop, *ng*/*ny*, schwa vs *é*, full final *a*, inserted vowels in loans. Feedback only: intonation, particles, word stress, diphthong reduction | Owner decision [V-doc: `redesign-pass3-notes.md`]; Omni [V-doc: `omnilingual-vs-mms.md`]; Azure [V S5] |
| **Translation** | LLM first; Google Translate as a cross-check [I]; DeepL lists Indonesian [I] (verify) | [I] |

**Bake-off (LX-2), before launch** [I]:
- **Test material:** 40 real clips, 40 FLEURS `id_id` sentences, 40 Common Voice `id` sentences
  and 50 learner lines. The clips are news, vlogs, comedy with Jakarta forms, podcasts with
  English mixing, and two Javanese-accented speakers.
- **Systems:** YT captions, Scribe v3, Deepgram Nova-3 (`id` and `multi`), Azure, Omnilingual
  CTC 1B v2, MMS `ind`.
- **Scores:**
  - WER and CER, **raw and after colloquial normalisation**: an ASR that writes *tidak* for a
    spoken *nggak* is wrong for Okiri's captions;
  - WER on colloquial forms separately;
  - English-span tagging accuracy separately.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.2 lists Indonesian as tier 1
[V-doc]). Indonesian is well represented in LLM training data [I], but the failure modes are
specific.

**Known failure modes** [I], checked by the automated audits:
- **Malaysian words, spellings and pronouns in Indonesian text** (*kereta* for car, *pejabat*,
  *percuma* for free, *awak*): the Malaysian flag (§2.2), on every generated item;
- **textbook *baku* in casual dialogue** (*tidak*, *bagaimana*, *saya* between friends): a
  register rule in the generation prompt, per level and per scene;
- **the opposite at the wrong level:** Jakarta forms (*gue*, *-in*) in formal texts or before
  the learner reaches them;
- address errors: *kamu* to an older person, *Anda* in casual chat;
- translationese: English word order in noun phrases, over-use of *adalah* and of *-nya* [I];
- religious formulas used flippantly or by the wrong character.

**Kiri's Indonesian persona** *(judgement)*:
- addresses the learner by name, or with *kamu*, which is the friendly default;
- uses neutral colloquial forms, with the standard form shown at A1–B1;
- uses *gue*/*lo* and *-in* only when the learner picks a Jakarta casual style;
- mixes English only from B2, and only when the learner does.

A native reviewer samples generated content during the launch window, as a quality step, not a
beta label.

**Translation:** use Google Translate (and DeepL, if it is confirmed to support Indonesian) as a
cross-check, never as the source of shared content.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **SARA** (*suku, agama, ras, antargolongan*: ethnicity, religion, race and inter-group
  relations) is the standard Indonesian name for the most sensitive public topics. Laws on
  electronic information, defamation and blasphemy carry legal exposure [I]. Every news, story or
  viral item touching SARA, Papua, the events of 1965, 1998, or the head of state goes on the
  `social-checks` never-auto list and needs a native reviewer.
- **Religion.** Indonesia's state recognises six religions [I] and most Indonesians are Muslim
  [I]. Teach religious formulas with respect (`everyday-religious-formulas`). Show the country's
  religious diversity (Christian communities, Hindu Bali, Buddhist and Confucian Indonesians).
  No jokes about faith, prayer or religious dress. Scenario defaults are halal unless the learner
  sets a scene elsewhere *(judgement)*. Avoid food-headline marketing during Ramadan daylight
  hours *(judgement)*.
- **Indonesia is not Java, and not Jakarta.** Hundreds of ethnic groups and regional languages
  [I]. Present Jakarta speech as the media norm, not as better speech. Show speakers from Sumatra,
  Kalimantan, Sulawesi, Bali, Nusa Tenggara, Maluku and Papua. Treat Javanese, Sundanese,
  Balinese and the others as languages in their own right, never as dialects of Indonesian.
- **Regional accents** (*medok* Javanese, Batak, Makassar, Papuan): affectionate, never the butt
  of the joke. Comedy that plays on regional stereotypes is reviewed before use.
- **Chinese Indonesians:** respectful framing; avoid the history of the 1998 violence in
  automatic content [I].
- **Indonesia and Malaysia.** Present them as two standard forms of one language. Avoid the
  recurring quarrels over the ownership of songs, dances and dishes; never rank one variety above
  the other.
- **Jakarta slang and English mixing:** part of Indonesian life, never "broken" Indonesian. The
  "Jaksel" mixing style is discussed with affection, not ridicule.
- **Socially and legally sensitive topics** beyond SARA (some social and sexual topics are legally
  and socially restricted [I]): never auto-published.
- **Festivals:** Idulfitri (*Lebaran*) and *mudik*, Idul Adha, Christmas, Nyepi, Waisak, Imlek
  and Independence Day (17 August) are all Indonesian; *mudik* and the 17 August games are good
  themes.

**Community partners:**
- BIPA teachers at Indonesian universities and Indonesian cultural centres abroad, as reviewers
  [I];
- Badan Bahasa (EYD, KBBI, BIPA) as the reference: a source, not an endorser;
- Indonesian creators, for permission questions on clips.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Colloquial gap**: graders, taps and the list treat *nggak*, *udah* or *-in* as errors or unknown words | Learners marked wrong for real Indonesian; captions that do not match the audio | Two layers in the map from A1; colloquial normaliser; register badge; bake-off scores after normalisation |
| **Malaysian contamination** in generated text and clips [I] | Content Indonesians notice at once | Malaysian flag on every item; variety tag on clips; native few-shots; reviewer sample |
| **Jakarta-centrism** | Learners who sound brash outside Jakarta; regional viewers alienated | *aku*/*kamu* as the safe default; Jakarta forms optional; reviewers from outside Java |
| **English mixing** in captions and taps | Wrong taps, polluted frequency list | English-span tagger; bake-off scores tagging |
| **SARA and legal sensitivity** | Legal and trust risk | Never-auto list; balanced outlets; native review |
| **Licences:** Aksara is AGPL-3.0; kamus-alay has no licence; MALINDO Morph licence conflict; NC speech sets | Legal exposure | MIT/Apache tools in production (PySastrawi, nlp-id, Stanza code, IndoCollex); AGPL and unlicensed data offline or not at all; NC sets for evaluation only |
| **No vendor pronunciation scorer** (Azure lacks `id-ID`) | No external benchmark for the card | Omnilingual GOP scorer, checked against native ratings on 50 words |
| **`liveTagged` definition** excludes Indonesian | Slower live bridges for mixed speech | `liveTarget` now; Nova-3 `multi` test; owner decision on widening the definition |
| **Slang dates fast** | Dated or cringe-worthy content | Six-monthly refresh of B2 slang from pool captions |
| **Example forms unverified** (most forms in the map are [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:**
- native reviewers;
- the spoken frequency list, the pair table and the colloquial normaliser;
- bake-off results and the `id` recogniser entry;
- the allowlists and SARA rules;
- few-shots and the Malaysian check;
- the pronunciation card;
- authored content for 202 concepts;
- store listing, marketing copy and the Indonesian social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**: Jakarta-based plus at least one from outside Java, ideally BIPA teachers, and reviewers of more than one faith for the religious formulas. Verify the map's forms and judgement calls 1–8 | 3–5 days reviewer time | — |
| 2 | **Add `id` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no special keys, typed-answer and number rules | 1 day | — |
| 3 | **Channel and news allowlist** from §3, reviewed. Tag level band, variety (`id`, `ms`, `jv`), register (standard, colloquial, Jakarta) and mixing | 2 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction, English-span tagging, spoken form kept | 1–2 days (shared infrastructure) | 2 |
| 5 | **Analyser, colloquial normaliser and frequency list**: licence checks, nlp-id or MALINDO Morph with PySastrawi fallback, IndoCollex seed, pair table, Malaysian flag, spoken sources, pool | 9–12 days (about a third less if built with `ms`) | 3, 4 |
| 6 | **LX-2 bake-off** → set `speak.routing.recognisers.id`; test Nova-3 `multi` per-word tags; record the Agents recogniser result | 2–3 days | 4 |
| 7 | **LLM setup:** few-shots, register rules per level and scene, Malaysian check, address rules | 2–3 days | 1, 5 |
| 8 | **Grader rules:** standard–colloquial equivalence, Jakarta forms by task type, *di-* spelling notes, EYD numbers and times, chat spellings in informal tasks, Malaysian flag | 3–4 days | 5 |
| 9 | **Register badge** on tap cards (*baku*, *cakapan*, *Jakarta*) | 1–2 days | 5 |
| 10 | **Concept bundle and content:** load 202 rows; author A1–B1 first (132 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 7, 8 |
| 11 | **Kiri and Agents:** Indonesian persona, voice choice (an `id-standard` casual library voice plus a formal one), scenarios with halal defaults | 2 days | 6, 7 |
| 12 | **Pronunciation card:** Omnilingual GOP scorer, reference audio in a neutral accent, check against native ratings | 4–6 days | 5 |
| 13 | **Marketing:** Indonesian accounts; first `social-viral`, `social-news` and `social-song` items through `social-checks` with the SARA rules; store listing | 3–5 days | 3, 11 |
| 14 | **Launch audit:** native review of a sample from every content type | 2 days | all |

**Rough total:** about 50–70 working days across parallel tracks [I]. Steps 4, 5 (analyser), 6
and 12 overlap heavily with Malay; doing both together saves roughly a third of that work [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Indonesian `ind` in "Excellent (≤ 5% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Indonesian `id` in Eleven v4, v4 Turbo, v3, v3 Conversational; Multilingual v2's 29 languages include Indonesian): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `id`; Indonesian in the Nova-3 multilingual list; Nova-2 and base `id`): https://developers.deepgram.com/docs/models-languages-overview ; Multilingual Codeswitching (`language=multi` on Nova-3 "supports 55 languages", optional `language_hint`): https://developers.deepgram.com/docs/multilingual-code-switching |
| S4 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `id` in `agentLanguages`; no `id` entry in `recognisers`; `liveTagged` described as Deepgram Nova-3 `multi`'s 10-language set |
| S5 | Azure Speech language support (`id-ID` real-time and batch STT; voices `id-ID-GadisNeural`, `id-ID-ArdiNeural`, `id-ID-Ardi:DragonHDLatestNeural`, `id-ID-Gadis:DragonHDLatestNeural`, `id-ID-Cahya:MAI-Voice-2-Flash`, `id-ID-Sari:MAI-Voice-2-Flash`; `id-ID` **absent** from the pronunciation-assessment list, which has 33 locales including `ms-MY` and `vi-VN`): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results, 7B LLM-ASR (`ind_Latn` 1,799.5 h, CER 1.8; `jav_Latn` 363.9 h, 1.8; `sun_Latn` 98.6 h, 0.6; `bew_Latn` Betawi 13.9 h, 15.7; `zsm_Latn` 84.9 h, 1.4): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S7 | MMS-1b-all model files (adapters `ind`, `jav`, `sun`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (`ind`: ASR, TTS, LID; `bew`: LID only): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-ind` returned 200 |
| S8 | ElevenLabs voice library, searched through the ElevenLabs connector (language `id`, professional voices, sorted by use; read-only, no credits): 60 voices on the first page, `has_more` true |
| S9 | Common Voice language stats (`id`: 69 recorded hours, 35 validated, 689 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S10 | FLEURS data folders (`data/id_id` and `data/jv_id` present): https://huggingface.co/api/datasets/google/fleurs/tree/main/data |
| S11 | Hugging Face dataset API (licence tags): `BabelSpeech/40hours_Indonesian_Colloquial_ASR_Speech_Dataset` (apache-2.0, gated), `malaysia-ai/indonesian-youtube` (cc-by-nc-4.0), `indonesian-nlp/librivox-indonesia` ("cc"), `holylovenia/TITML-IDN` ("other"), `SEACrowd/indocollex` (none), `Speech-data/Indonesian-Speech-Dataset` (cc-by-nc-nd-4.0): https://huggingface.co/api/datasets?search=... |
| S12 | Licence files and package metadata: PySastrawi (MIT; PyPI 1.2.1), ir-nlp-csui/aksara (AGPL-3.0), haryoa/indo-collex (MIT), kumparan/nlp-id (MIT; PyPI 0.1.24.0), IndoNLP/indonlu (Apache-2.0), UD_Indonesian-GSD and UD_Indonesian-CSUI (CC BY-SA 4.0), nasalsabila/kamus-alay (no LICENSE file; README only), spaCy 3.8.18 (MIT), Stanza 1.15.1 (Apache-2.0): https://raw.githubusercontent.com/<repo>/<branch>/LICENSE and https://pypi.org/pypi/<name>/json |
| S13 | EYD V, https://ejaan.kemendikdasmen.go.id and its search index https://ejaan.kemendikdasmen.go.id/search/search_index.json (letters and names, vowels and *ê*, diphthongs *ai au ei oi*, *kh ng ny sy*, *di*/*ke*/*dari* apart, *-lah*/*-kah*/*-tah*, *pun*, *ku-*/*kau-*/*-ku*/*-mu*/*-nya*, dot for thousands, comma for decimals, *pukul 01.35.20* and *01:35:20*). The old `ejaan.kemdikbud.go.id`, `kbbi.kemdikbud.go.id`, `badanbahasa.kemdikbud.go.id` and `bipa.kemdikbud.go.id` did not resolve |
| S14 | KBBI VI Daring, https://kbbi.kemendikdasmen.go.id/entri/<word> (labels *cak* and *Jk*; entries listed in the map's §7; copyright notice on the home page) |
| S15 | BIPA Daring https://bipa.kemendikdasmen.go.id and UKBI https://ukbi.kemendikdasmen.go.id (both 200) |
| S16 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S17 | News and broadcaster sites fetched by script for HTTP status: kompas.com, detik.com, antaranews.com, cnnindonesia.com, liputan6.com, bbc.com/indonesia, voaindonesia.com, dw.com/id, tvrinews.com, metrotvnews.com, kompas.tv, narasi.tv, cnbcindonesia.com, republika.co.id, thejakartapost.com, vidio.com, prambors.com, genfm.com (all 200); tempo.co, kumparan.com, tirto.id, rri.co.id (403) |
| S18 | Leipzig download page https://wortschatz.uni-leipzig.de/en/download/Indonesian (bot-check page, content not read); OPUS OpenSubtitles page (404 today) |
| — | Repository: `docs/launch-languages.md` §1–2 and §3.4, `docs/language-opportunity-research.md` (Indonesian row), `docs/vocabulary-frequency-plan.md`, `docs/omnilingual-vs-mms.md`, `docs/lingala-frequency.md`, `docs/languages/ms.md`, `docs/curriculum/ms.md`, `docs/curriculum/id.md` |

**Method.**
- Web pages and API listings were downloaded into a private scratch folder, treated as untrusted
  data and parsed with `python3 -I`. KBBI entries were looked up one at a time, not bulk-copied.
- No ASR or TTS was run, and no credits were spent; the ElevenLabs voice search is read-only.
- GitHub's API was not available to this session, so licences were read from the raw licence
  files.
- Nothing in the repository changed except this file and `docs/curriculum/id.md`.
