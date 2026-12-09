# Hungarian (`hu`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/hu.md`, `notes/hu.md`, `phonology/hu.md`, `frequency/hu.md` and `reviews/hu.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/hu.md` (217 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Hungarian launches at **full launch level**
(`redesign-pass3-notes.md`, "Nine more launch languages"):
- no beta label;
- content as immersive as French or Spanish;
- frequency first: the spoken forms natives actually use are taught, and forms natives rarely
  produce are recognition only.

This brief takes those decisions as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Hungarian is easy on vendors and the hardest Latin-script launch language on morphology.**
Every speech capability has a commercial vendor; the work is the morphology (vowel harmony,
two conjugations, about eighteen cases, possessive endings, movable verbal prefixes) all the
way through the pipeline: lemmatiser, tap-to-learn, grader and content.

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 31] and
  ElevenLabs Scribe, which puts Hungarian (`hun`) in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Hungarian model (`hu`) [V S3]; its models page
  also appears to list `hu` in the Nova-3 multilingual set [V S3, read through a summarising
  fetch; confirm]. Per-word language tagging for Hungarian is untested.
- **TTS:** ElevenLabs v4, v4 Turbo, v3 and Flash v2.5 list Hungarian; **Multilingual v2 does
  not** [V S2]. Azure has `hu-HU-NoemiNeural` and `hu-HU-TamasNeural` plus four MAI-Voice-2 HD
  voices (Bence, Levente, Lilla, Réka) [V S5].
- **Agents:** ElevenLabs Agents accept `hu` [V S8: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports CER 1.6 on 356.2 training hours for `hun_Latn` [V S6]; MMS
  has a `hun` adapter [V S7].
- **Pronunciation benchmark:** **Azure pronunciation assessment does not list hu-HU** among its
  33 locales [V S5], so there is no commercial benchmark. The owner's MMS-based scorer is the
  only route, as for every language.
- **Open speech data:** Common Voice `hu` has 185 recorded and 140 validated hours from 1,704
  speakers [V S12]; the BEA spontaneous-speech database and its BEA-Base and BEA-Large ASR
  subsets (registration) [V S11]; VoxPopuli Hungarian (63 h of parliamentary speech, CC0 per a
  third-party list) [V S14, secondary].

**The morphology problem runs through everything:**
- a noun has hundreds of possible inflected forms, so word-form frequency lists are close to
  useless and every count needs a lemmatiser [I];
- the best Hungarian analysers have **non-commercial data licences** (emMorph's database is
  CC BY-NC-SA 4.0 [V S15]; the UD Hungarian treebank is CC BY-NC-SA 3.0 [V S16]), so the
  commercial path needs care (§2.3);
- tap-to-learn must split a word into stem, prefix and endings and show each, or learners cannot
  look anything up.

**What full launch still needs, in order** (§8):
1. Native reviewers (one a teacher of Hungarian as a foreign language).
2. A commercially usable lemmatiser and morpheme segmenter (§2.3).
3. A spoken frequency list from real speech.
4. An `hu` entry in `speak.routing.recognisers` (today the journal and Say it have no route for
   Hungarian [V S8]).
5. Native-written few-shots and a morphology audit for generated text.
6. The reviewed channel and news allowlist, balanced across a polarised media landscape; content
   for 217 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Hungarian (*köznyelv*), as heard on national radio and TV and in
  Budapest (`curriculum/hu.md`, "Variety, orthography and the frequency-first decision").
- **Frequency first:** casual forms every speaker uses (*szia*, *köszi*, *meg* for *and*,
  *asszem*, *nemtom*, *szal*, *mer*, *tök*) taught for production; the spoken *-k* first person
  of *-ik* verbs (*eszek*) and *-ba* for *-ban* accepted in informal answers, with the written
  form taught for writing; stigmatised forms (*suksükölés*) recognition only, explained and
  never mocked.
- **Regional and cross-border Hungarian:** heard without penalty from B2 and taught for
  recognition at C1, as full varieties of Hungarian. About two million Hungarian speakers live
  in neighbouring countries (Romania, Slovakia, Serbia, Ukraine and others) [I].
- **Orthography:** *A magyar helyesírás szabályai*, 12th edition (AkH 12), in force since
  September 2015, online at helyesiras.mta.hu [V S17].
- **Alphabet:** 44 letters in the traditional count, including the digraphs and the trigraph
  *dzs* and the accented vowels [I]. *ő* and *ű* (double acute) are distinct letters.
- **Name order and dates:** family name first; dates year first (*2026. december 8.*) [I].

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did for Lingala. The list is
server-side, never shown to learners, and ranks **lemmas**, with verbal prefixes and
derivations handled as in `curriculum/hu.md` (vocabulary targets).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Hungarian captions first, then YouTube automatic captions through Supadata) from the allowlisted channels in §3 | Real vlogs, talk, interviews and news | Target ≥ 2M running words before ranking [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **Scribe transcripts of radio, podcasts and talk shows** (§3.2, §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only; audio rights stay with the broadcaster [I] | Second ranking source |
| 3 | **BEA** spoken Hungarian database (HUN-REN Hungarian Research Centre for Linguistics); **BEA-Base** and **BEA-Large** (255 h, 433 speakers) and **BEA-Dialogue** (85 h) | Spontaneous interviews and dialogue | as stated [V S11] | Available to researchers after registration [V S11]; commercial terms not stated | Ask for commercial terms. If granted, the core spoken ranking source and an ASR test set |
| 4 | **Common Voice `hu`** | Read sentences | 185 h recorded, 140 h validated, 1,704 speakers [V S12] | CC0 [I] | Pronunciation and ASR test set, not ranking |
| 5 | **VoxPopuli** Hungarian | European Parliament speech | 63 h transcribed [V S14, secondary] | CC0 per a third-party list [V S14, secondary] | Formal spoken register; ASR test set |
| 6 | **Hungarian Webcorpus 2.0** (BME HLT) | Web text from Common Crawl and Wikipedia | a little over 9 billion words [V S13] | Common Crawl terms for the CC part; CC BY-SA 4.0 for Wikipedia and analysis columns [V S13] | Written comparison and reading-difficulty profile |
| 7 | **Hungarian National Corpus (MNSZ2)**, HUN-REN NYTK | Written corpus with an informal subcorpus | not measured | Research access [I] | Internal check only |
| 8 | **OpenSubtitles hu** (OPUS) and the 2018 HermitDave frequency list built from it | Subtitle dialogue | not measured | OPUS terms; subtitle rights unclear [I] | Check only |
| 9 | **FLEURS `hu_hu`** | Read sentences | not checked (Hugging Face rate-limited today) | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |

### 2.2 What to build first

1. **Lemmatiser and segmenter** (§2.3). **Effort:** 4–6 days to integrate and test, more if a
   commercial model must be trained [I].
2. **Spoken-form table:** the short forms (*asszem*, *nemtom*, *szal*, *mer*, *oszt*), the *-k*
   first person of *-ik* verbs, *-ba* for *-ban*, mapped to their standard lemma and ending
   before the analyser runs. **Effort:** 2–3 days plus native review of 300 forms [I].
3. **Prefix and derivation rules:** separated prefixes rejoined to their verb for counting
   (*nem megyek be* counts as *bemegy*); transparent directional prefixes count with the root,
   figurative ones on their own (`curriculum/hu.md`, vocabulary targets). **Effort:** 2 days [I].
4. **First list** from the first 300–500 pool videos plus 20 h of radio; compare with
   Webcorpus 2.0 (written) and BEA (spontaneous, if licensed).
5. **Hand lists pinned to the top:** pronouns and their case forms (*nekem*, *velem*, *nálam*),
   *van* and *nincs*, *nem*, *is*, *sem*, particles (*hát*, *na*, *ugye*, *szóval*, *mondjuk*,
   *amúgy*), greetings and thanks, numbers with *két* and *kettő*.

### 2.3 Engine notes (Latin script; no script track)

Hungarian needs no script track, but it needs a real morphological engine.

**Lemmatiser and segmenter** [licences V S15, S16, S18 unless marked]:

| Tool | What it does | Licence | Commercial use |
|---|---|---|---|
| **HuSpaCy** (University of Szeged and others) | Tokeniser, tagger, lemmatiser, parser in spaCy | Code Apache-2.0 [V]; models CC BY-SA 4.0 [V, via PyPI search result] | Yes, with attribution and share-alike for the models; server-side use does not distribute them [I] |
| **emtsv** (e-magyar pipeline) | Full Hungarian pipeline | LGPL-3.0 [V] | Pipeline yes; but its **emMorph** analyser database is CC BY-NC-SA 4.0 [V] |
| **emMorph** (Humor-based HFST analyser) | Full morphological analysis | Scripts GPL-3.0, **database CC BY-NC-SA 4.0** [V] | **No** without a licence from the authors |
| **hunmorph-foma** | Analyser and generator on foma | BSD-style licence [V] | Yes |
| **Hunspell `hu_HU`** (Magyarispell) | Spelling and basic stemming | MPL/GPL/LGPL tri-licence [I] | Yes |
| **Simplemma** | Lightweight multilingual lemmatiser | MIT [V] | Yes; lower accuracy on rare forms [I] |
| **UD Hungarian-Szeged** treebank | Training data | **CC BY-NC-SA 3.0** [V] | **No** for training a commercial model |
| **Stanza** Hungarian | Neural pipeline | Code Apache-2.0 [I]; models trained on the NC treebank [I] | Check before use |

**Recommendation** *(judgement)*: HuSpaCy (Apache-2.0 code, CC BY-SA models) as the primary
server-side lemmatiser, with hunmorph-foma for full segmentation into prefix, stem and endings
(which tap-to-learn and the morpheme-level grader need), and an LLM fallback for unknown tokens
with a confidence flag. Ask the emMorph authors (HUN-REN NYTK) for commercial terms; if granted,
emMorph replaces hunmorph-foma for coverage. Nothing GPL or NC ships in the app.

**Tap-to-learn segmentation.** A tapped word shows its parts: prefix, stem, then each ending
with its concept (`inner-local-cases`, `possessive-suffixes-singular`, `definite-conjugation`).
Separated prefixes are linked to their verb across the sentence.

**Normalisation for grading** (the `AnswerGrader` plug-in) [I]:
- Unicode NFC. *ö*, *ő*, *ü*, *ű*, *ó*, *ú*, *á*, *é*, *í* are separate letters and are
  **never** folded to their plain or short forms; length errors are graded as errors of length,
  not spelling.
- The legacy substitutes *õ*, *û* (from Latin-1 keyboard layouts) and *ô* are normalised to *ő*
  and *ű* before grading [I].
- Informal answers: *eszek* for *eszem*, *-ba* for *-ban* and the short forms accepted with a
  note; formal answers expect the written forms.
- Morpheme-level comparison: the grader segments both answer and key and names the concept of
  the first wrong morpheme.

**Input and answer formats:** an accented-vowel key row (*á é í ó ö ő ú ü ű*) in answer fields;
stem-plus-ending tiles at A1 (choose definite or indefinite first for verbs); word-order tiles
for focus and prefix placement at A2; free typing from A2.

**Fonts:** any Latin font must include *ő* and *ű* (double acute); check the app's display and
caption fonts, since some decorative fonts lack them and fall back to a tilde or circumflex [I].

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S19]; subscriber
counts were not read reliably and are omitted. Language mix and level are my judgement [I].
**Every channel needs a native reviewer's sign-off before it enters the allowlist**, and the news
and politics part of the allowlist needs a balance review (§6).

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **News and talk** | Telex (https://www.youtube.com/@telex) | Online news outlet's video; B2–C1 |
| | Index.hu (https://www.youtube.com/@indexhu) | Online portal's video; B2 |
| | Partizán (https://www.youtube.com/@partizanmedia) | Long interviews and documentaries; C1; political, label by reviewer |
| **Commercial TV** | RTL (https://www.youtube.com/@RTL) | Name read as "RTL"; confirm it is RTL Hungary, not RTL Germany |
| **Learning** | Easy Hungarian (https://www.youtube.com/@EasyHungarian) | Street interviews with Hungarian and English subtitles (Easy Languages network); A2–B1; best early real-speech source |
| | Learn Hungarian with HungarianPod101.com (https://www.youtube.com/@HungarianPod101) | Competitor; A1 |
| **Vlogs and entertainment** | PamKutya (https://www.youtube.com/@pamkutya) | Comedy duo; fast colloquial speech; B2–C1 |
| **Music** | Azahriah (https://www.youtube.com/@AzahriahMusic), Majka (https://www.youtube.com/@majkaofficial), Wellhello (https://www.youtube.com/@wellhello), Halott Pénz (https://www.youtube.com/@HalottPenz), Carson Coma (https://www.youtube.com/@carsoncoma), Follow The Flow (https://www.youtube.com/@FollowTheFlow) | Artist channels [V names]; see §3.4 |

**Not found by handle today:** M1 and Híradó (public media), TV2, 444, HVG, 24.hu, Videómánia,
ByeAlex, Kis Grófo. Look them up by hand; several short handles returned unrelated channels with
a handful of subscribers, so a name match alone is not enough. Use official uploads only.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **MTVA** public media: M1 (news), Duna, Kossuth Rádió, Petőfi Rádió | https://mediaklikk.hu [V responds]; https://hirado.hu [V responds] | Public TV and radio, streaming on MédiaKlikk; Kossuth is talk and news, Petőfi youth and pop |
| **RTL** (formerly RTL Klub) | https://www.rtl.hu [V responds] | Largest commercial channel; news, reality, entertainment |
| **TV2** | https://tv2.hu [V responds] | Commercial channel; entertainment, news |
| **Commercial and independent radio** | — | Retro Rádió, Rádió 1, Klubrádió [I] |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **Telex** | https://telex.hu [V responds] | Online daily |
| **444** | https://444.hu [V responds] | Online daily; informal style |
| **Index** | https://index.hu [V responds] | Long-running portal |
| **HVG** | https://hvg.hu [V responds] | Weekly and online |
| **24.hu** | https://24.hu [V responds] | Online portal |
| **Híradó** (public media) | https://hirado.hu [V responds] | Public broadcaster's news |
| **Cross-border Hungarian media** | — | e.g. outlets in Romania, Slovakia and Serbia [I]; for C1 `dialect-awareness` |

**No easy-Hungarian news service** comparable to Finland's *selkouutiset* was found [I]. Okiri's
own `social-news` rewrites at A2–B1, drawn from several outlets, fill this gap.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Pop, rap and alternative in Hungarian:** Azahriah, Majka, Wellhello, Halott Pénz, Carson
  Coma, Follow The Flow [V channels]; ByeAlex, Kis Grófo, Manuel, Desh [I].
- **Classics and rock:** Omega, Illés, Republic, Quimby, Tankcsapda [I].
- **Folk** (*népzene*) and the dance-house (*táncház*) movement are a living tradition, not a
  museum piece [I]; good for C1 culture items.
- **A Dal**, the former Eurovision selection, is a source of Hungarian-language entries [I];
  Hungary has not taken part in Eurovision since 2020 [I].
- Lyrics are mostly in casual Hungarian, a good bridge for spoken forms; rap needs the content
  filter.

### 3.5 Podcasts

None checked today. Pick 5–10 conversational podcasts with a native reviewer (target B1–C1),
across the political spectrum where they touch on news, and one or two learner podcasts [I].

### 3.6 Marketing fit

- **`social-viral`:** English viral clips rendered into real colloquial Hungarian (*tök jó*,
  *asszem*, *na mindegy*), with the textbook form beside it.
- **`social-news`:** Okiri's own simple rewrites from several outlets, balanced (§6).
- **`social-song`:** Azahriah, Majka and other current pop and rap.
- **`social-phrase`:** "how Hungarians actually say it" (*nem tudom* versus *nemtom*), the
  *-lak/-lek* form (*szeretlek*), *tetszik* to elders, *egészségedre* when toasting.
- **The hook:** Hungarian's reputation as hard is real but often exaggerated; content should
  show that it is regular and learnable, never frame it as "impossible" [I].

Duolingo's Hungarian course has about 0.58M learners from English [V-doc:
`language-expansion.md`].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER). 3. Azure fast or batch transcription `hu-HU`. 4. LLM correction pass for names and casual spellings | YT [V-doc: `language-expansion.md`]. Scribe [V S1]. Azure STT [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual ASR** `hun_Latn` (356.2 training hours, CER 1.6; Apache-2.0). **MMS-1b-all** adapter `hun` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 17. BEA-Base gives a spontaneous-speech test set if licensed | Omnilingual [V S6]. MMS [V S7]. Whisper [V-doc]. BEA [V S11] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `hu` entry), so the journal and Say it are "unavailable" for Hungarian today [V S8]. **Recommendation:** `hu: "liveTarget"` on **Deepgram Nova-3 `hu`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). If the bake-off shows reliable per-word tags under Nova-3 `multi`, move `hu` to `liveTagged` | Deepgram [V S3]. Routing rules [V S8] |
| **Code-switching** | Hungarian-English mixing is common among younger speakers and learners [I]. Route 3 (LLM spans on the target transcript) by default; route 1 (Scribe v3 Live multilingual) as a second candidate in the bake-off | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | `hu` accepted. Kiri's prompt asks for casual spoken Hungarian with *te* in coaching calls, *ön* or *tetszik* where a scenario character would use them | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (also v3, Flash v2.5; **not** Multilingual v2); choose a native Hungarian library voice and test it on vowel length and *ő*/*ű* [I]. 2. **Azure** `hu-HU-NoemiNeural`, `hu-HU-TamasNeural`, or a MAI-Voice-2 HD voice. 3. **MMS-TTS `hun`** (CC BY-NC) for pre-commercial reference audio only, if the model exists (not checked today) | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [I] |
| **Pronunciation feedback** | **Owner decision: the free MMS-based scorer** at the Practice level, outside level-up; the commercial version runs the same forced alignment on Omnilingual (Apache-2.0). Hungarian spelling is close to phonemic and length is scorable by duration ratios [I]. Scored: vowel and consonant length, *s*/*sz*, *ö*/*ü* versus *o*/*u*, first-syllable stress. Feedback only: the question contour, regional variants. **No Azure benchmark** (hu-HU is not in its pronunciation-assessment list) | Owner decision [V-doc: `redesign-pass3-notes.md`]. Azure list [V S5] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (street interviews, vlogs, talk, news), 40 FLEURS
  `hu_hu` test sentences by the existing hash rule, BEA-Base dev data if licensed, 50 learner
  attempts.
- **Systems:** YT auto-captions, Scribe, Deepgram Nova-3 `hu` and `multi`, Azure, Omnilingual,
  MMS.
- **Scoring:** WER and CER, plus **lemma-level accuracy**: Hungarian WER is harsh because one
  wrong ending fails a long word, and an ending error matters less for captions than for
  grading.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", for shared content; tier 1 for per-learner glosses
and rewrites, with a morphology audit** *(judgement)*. The best 2023 LLM was at 0.94 of the
best MT system on FLORES for Hungarian [V-doc: `language-expansion.md` row 31], just outside the
tier-1 rule (within 5%, `launch-languages.md` §2.4). Current models are likely better [I], so
LX-2 re-measures; if the gap has closed, Hungarian moves to tier 1.

**Typical failures to audit for** [I]:
- wrong conjugation (definite versus indefinite) with possessed or demonstrative objects;
- vowel-harmony and linking-vowel errors in rarer words;
- prefix placement under negation and focus;
- calqued word order (English order instead of topic–focus);
- over-formal dialogue (*ön* everywhere, no short forms) or, the reverse, *te* to an elderly
  stranger in a scenario.

**What the tier needs here:**
- native-written few-shots for each content type (vlog-style dialogue, chat, news rewrite, Kiri),
  labelled by register;
- an automated morphology audit: every generated sentence run through the analyser (§2.3), with
  unknown forms and conjugation mismatches flagged before caching;
- a second model family's cross-check on shared items (tier 2);
- a native reviewer pass on a sample of shared content during the launch window (a quality
  step, not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`hun_Latn`) and a 50-item native
rating of generated dialogue for naturalness (target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Polarised media and politics.** Hungarian public debate and media are strongly polarised.
  The news allowlist must balance outlets across the spectrum, each labelled by a native
  reviewer; politics never posts automatically and is on the `social-*` never-auto list.
- **Trianon (1920).** The treaty that left about a third of Hungarian speakers outside the new
  borders is a painful national memory and a live political symbol. Never use it, or maps of
  pre-1920 Hungary, casually.
- **Hungarians in neighbouring countries** (Romania, Slovakia, Serbia, Ukraine, Austria, Croatia,
  Slovenia): present them as communities with their own varieties and media, and avoid framing
  that sides in national disputes. Use neutral place-name practice (both names where relevant).
- **Roma.** Roma are Hungary's largest minority and face discrimination; never use stereotypes,
  and present Roma culture and Romani and Boyash languages with respect.
- **History:** 1848, 1956, the Holocaust in Hungary, and the communist period are sensitive;
  keep them off automatic posting.
- **Stereotypes to avoid:** "the hardest language in the world" as clickbait, goulash and
  paprika clichés, "Hun" origin myths, comparisons that mock Hungarian-accented English.
- **Language-relationship claims.** Hungarian is a Uralic language, distantly related to Finnish
  and Estonian; avoid overstating the relationship or presenting fringe origin theories.
- **Toasting and beer.** A historical belief that Hungarians did not clink beer glasses is
  widely known [I]; treat it as a cultural curiosity, not a rule to enforce.
- **Strong language:** frequent in casual video; the content filter and
  `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions:** the HUN-REN Hungarian Research Centre for Linguistics (BEA, MNSZ2, emMorph,
  e-magyar); the Balassi Institute (Hungarian language and culture abroad); university
  Hungarian-as-a-foreign-language programmes (ELTE, Debrecen Summer School, Szeged).
- **Data and NLP:** BME HLT (Webcorpus 2.0), the University of Szeged (HuSpaCy, Szeged
  treebank), for commercial licences.
- **Teachers:** teachers of Hungarian as a foreign language and heritage schools in the
  diaspora (United States, Canada, the United Kingdom, Germany, Australia) [I].
- **Creators:** Easy Hungarian as a launch partner; Hungarian creators who explain slang and
  everyday speech.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Morphology through the pipeline** | Tap-to-learn, grading and counts fail on inflected words; learners cannot look anything up | Analyser and segmenter (§2.3); morpheme-level grading and tap display |
| **Non-commercial NLP licences** (emMorph data, UD Szeged) [V] | Best analyser unusable commercially | HuSpaCy plus hunmorph-foma; ask for commercial terms |
| **Morphology load at A1** for every native group [I] | Drop-off at A1–A2 | Tiles; definite/indefinite as an explicit first choice; extra spaced review |
| **Spoken frequency data is restricted** (BEA by registration) [V] | Spoken ranks rest on Okiri's pool at first | Ask for BEA terms; pool and radio transcripts meanwhile |
| **LLM morphology errors** [I] | Wrong forms in shared content | Tier 2 for shared content; analyser audit (§5) |
| **No live route configured** [V S8] | Journal and Say it unavailable | Add `hu: "liveTarget"` after the bake-off |
| **No pronunciation benchmark** (Azure lacks hu-HU) [V] | Scorer quality unknown | Native-rated test set of 200 learner attempts |
| **ElevenLabs Multilingual v2 lacks Hungarian** [V] | A voice chosen on v2 fails | Use v4, v3 or Flash v2.5 |
| **Polarised media and history** | Trust and brand risk | Balanced, labelled allowlist; never auto-publish politics |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, one of them a teacher of Hungarian as a foreign language.
2. The lemmatiser, segmenter, spoken-form table and prefix rules, and the spoken frequency list.
3. Bake-off results and an `hu` entry in `speak.routing.recognisers`.
4. A curated, reviewed and balanced channel, news and podcast allowlist (§3).
5. Few-shots, the morphology audit, the tier-2 cross-check, and Kiri's Hungarian persona.
6. Pronunciation lexicon and reference audio.
7. Content authoring for 217 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–6 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `hu` to the language config** (device and server): Latin script, accented-vowel key row, *õ*/*û* normalisation, tiles, font check for *ő*/*ű* | 1–2 days | — |
| 3 | **Ask for licences:** BEA (HUN-REN NYTK), emMorph commercial terms | 1 day of correspondence, then waiting | — |
| 4 | **Channel, news and podcast allowlist** from §3, reviewed and balanced; tag level band | 2–3 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback | 2 days | 2 |
| 6 | **Lemmatiser, segmenter, spoken-form table, prefix rules** (§2.2–2.3) | 8–11 days | 1 |
| 7 | **First frequency list** (pool plus radio, then BEA if licensed) | 3–4 days | 3, 5, 6 |
| 8 | **LX-2 bake-off** (captions, live ASR, scorer, FLORES) → set `speak.routing.recognisers.hu` and the LLM tier | 3 days | 5 |
| 9 | **LLM setup:** few-shots, morphology audit, second-model cross-check | 3–4 days | 1, 6 |
| 10 | **Grader:** morpheme-level matchers for case, conjugation, harmony and prefix placement; tiles; tap-to-learn segmentation | 7–9 days | 6 |
| 11 | **Concept bundle and content:** load the 217-row bundle; author A1–B1 first (142 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 9, 10 |
| 12 | **Kiri and Agents:** Hungarian persona, ElevenLabs voice choice (v4 or v3), scenario characters with *ön* and *tetszik* | 2 days | 8, 9 |
| 13 | **Pronunciation card:** lexicon, length scoring, reference audio, native-rated test set | 4–6 days | 6, 8 |
| 14 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 4, 12 |
| 15 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–85 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Hungarian `hun` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Hungarian in v4, v4 Turbo, v3, Flash v2.5, realtime v1; not in Multilingual v2): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `hu`; Nova-3 multilingual set appears to include `hu`, read through a summarising fetch): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (hu-HU real-time and batch transcription; voices Noemi, Tamas and four MAI-Voice-2 HD voices; the 33 pronunciation-assessment locales do not include hu-HU): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`hun_Latn`, 356.2 h, CER 1.6): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; licence Apache-2.0 [V-doc: `docs/languages/fi.md` S6] |
| S7 | MMS-1b-all model files (adapter `hun`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `agentLanguages` includes `hu`; `recognisers` has no `hu` entry |
| S11 | BEA-Base (LREC 2022): https://aclanthology.org/2022.lrec-1.211 ; BEA-Large and BEA-Dialogue: https://arxiv.org/abs/2511.13529 (via search results; access after registration) |
| S12 | Common Voice language stats (`hu`: 185 h recorded, 140 h validated, 1,704 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | Hungarian Webcorpus 2.0 (a little over 9 billion words; Common Crawl terms and CC BY-SA 4.0): https://hlt.bme.hu/en/resources/webcorpus2 |
| S14 | awesome-hungarian-nlp list (VoxPopuli Hungarian 63 h, CC0; other resources): https://github.com/oroszgy/awesome-hungarian-nlp (secondary) |
| S15 | emMorph licence (scripts GPL-3.0, database CC BY-NC-SA 4.0): https://github.com/nytud/emMorph (via search result); emtsv LICENSE (LGPL-3.0): https://raw.githubusercontent.com/nytud/emtsv/master/LICENSE |
| S16 | UD Hungarian-Szeged licence (CC BY-NC-SA 3.0): https://raw.githubusercontent.com/UniversalDependencies/UD_Hungarian-Szeged/master/LICENSE.txt |
| S17 | *A magyar helyesírás szabályai*, 12th edition (2015): https://helyesiras.mta.hu (site responds; edition and date via search results) |
| S18 | HuSpaCy LICENSE (Apache-2.0): https://raw.githubusercontent.com/huspacy/huspacy/master/LICENSE ; models CC BY-SA 4.0 per https://pypi.org/project/huspacy/0.4.1 (via search result); Simplemma LICENSE (MIT): https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE ; hunmorph-foma LICENSE (BSD-style): https://raw.githubusercontent.com/r0ller/hunmorph-foma/master/LICENSE |
| S19 | YouTube channel pages for every channel in §3.1 (name read from the page by script); news and broadcaster sites in §3.2–3.3 (HTTP 200) |
| — | Repository: `docs/language-expansion.md` (Hungarian row 31), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/hu.md`, `docs/languages/fi.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS file list, Common Voice stats, the Azure
language page, licence files, YouTube and news pages) were parsed only, as untrusted data.
Hugging Face rate-limited the FLEURS and MMS-TTS checks. Nothing in the repository changed
except this file and `docs/curriculum/hu.md`. No ASR or TTS was run and no credits were spent.
