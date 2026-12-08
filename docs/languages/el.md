# Greek (`el`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/el.md` (220 concepts, A1–C2, a 14-concept script track
inside A1, passes `validate.py`).

**Owner decisions, 8 December 2026** (`redesign-pass3-notes.md`, "Non-Latin languages added"):
- Greek launches at **full launch level**, with no beta label, as immersive as French or
  Spanish;
- standard variety; Greek is in the second build pair, with Hindi, after Korean and Russian;
- the shared non-Latin layer applies: a script track as feed cards and practice (sound first,
  mnemonics, finger tracing), reading aids that fade with tap-to-read always available,
  segmentation and lemmatisation plug-ins, tile and romanised answer formats, per-script grading.

This brief has the ten sections of every brief (`docs/languages/README.md`) plus **section E,
Engine requirements**, which every non-Latin brief adds after §2. Where a component is the same
as for Russian, it points to `docs/languages/ru.md` §E.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V computed]** computed today from a named file.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Greek is Tier 1 on captions, TTS and LLMs, with three gaps: no route configured for live
speech, no commercial pronunciation benchmark, and no commercially licensed lemmatiser.**

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 12]; ElevenLabs
  Scribe puts Greek (`ell`) in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Greek model (`el`) [V S3]; Greek is **not** in
  Nova-3's 10-language code-switching set [V S3]. **`config.ts` has no `el` entry in
  `speak.routing.recognisers`** [V S8], so the journal and Say it are unavailable for Greek today.
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Greek [V S2];
  Azure has `el-GR-AthinaNeural` and `el-GR-NestorasNeural` [V S5].
- **Pronunciation benchmark:** **Azure pronunciation assessment does not list `el-GR`** among its
  33 locales [V S5]; the owner's MMS-based scorer is the only route.
- **Open ASR:** Omnilingual reports CER 2.5 on 349.3 training hours for `ell_Grek`, and has a
  separate **Cypriot Greek** entry (`ell_Grek_cypr1249`, CER 6.0 on 7.3 hours) [V S6]; MMS has an
  `ell` adapter [V S7]; MMS-TTS `ell` exists (CC BY-NC 4.0) [V S7b].
- **Open speech data:** Common Voice `el` is small: 36 recorded and 21 validated hours from 463
  speakers [V S12].
- **Agents:** `el` is **not** in `config.ts` `agentLanguages` [V S8]; test before calls go live.
- **NLP licensing gap:** the spaCy Greek models are **CC BY-NC-SA 3.0** [V S15], trained on UD
  Greek-GDT, which is also CC BY-NC-SA 3.0 [V S16]. The commercial route is in §E.1.

**What makes Greek different from Russian:** reading Greek aloud is regular and the stress is
already written, so the reading aids are lighter; **spelling** is the long-term difficulty (five
ways to write i). Greek also has a learned layer (forms kept from the older learned standard)
that dominates news and official text.

**What full launch still needs, in order** (§8):
1. Native reviewers (one teacher of Greek as a foreign language; one Cypriot speaker).
2. A commercially usable lemmatiser (§E.1).
3. A `el` entry in `speak.routing.recognisers` after a bake-off (recommendation: `liveTarget` on
   Deepgram Nova-3 `el`).
4. The script track: tracing data, fade rules, feed cards (§E.6).
5. A spoken frequency list from real speech.
6. An ElevenLabs Agents test for `el`; a native-rated pronunciation test set (no Azure benchmark).
7. The reviewed channel and news allowlist; content for 220 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Modern Greek (*Κοινή Νεοελληνική*) as spoken and written in Greece
  today, with Athenian standard pronunciation [I] (`curriculum/el.md`, header).
- **Frequency first:** everyday spoken forms (contractions, particles, address words among
  friends) are recognised from A1 and used in casual speech and chat from B1; learned forms are
  taught for reading at B2 and for writing at C1.
- **Cyprus:** Standard Modern Greek is an official language of Cyprus [I]; Cypriot Greek, the
  everyday variety there, is recognised at C1 (`cypriot-greek-awareness`) and never marked wrong.
  Omnilingual's separate Cypriot entry [V S6] makes a Cypriot listening option feasible later.
- **Regional speech** (northern, Cretan and others) is heard without penalty from B2.
- **Orthography:** the **monotonic** system, official since 1982 [I]: one accent on the stressed
  vowel of every word of two or more syllables, the diaeresis, and no accents on all-capital
  words. Polytonic spelling is recognition only at C2.
- **Grading policy** *(judgement)*: the accent is required in spelling tasks; a missing accent is
  accepted with a note in chat-style answers; the five i-spellings are graded in spelling tasks
  and linked to their concept.
- **Script:** Greek, left to right, 24 letters with a word-final sigma form [I].

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks **lemmas**, with text normalised (§E.3) and elided forms expanded
before lemmatising.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual first, then YouTube automatic captions) | What learners hear | Target ≥ 2M running words [I] | Counting only [I] | **Primary ranking source** |
| 2 | **Scribe verbatim transcripts** of vlogs, street interviews, podcasts and talk shows (§3) | Spontaneous speech with elisions and particles kept | Target 30 h [I] | Counting only [I] | **Primary source for spoken forms** |
| 3 | **SUBTLEX-GR** (Dimitropoulou et al., 2010) | Subtitle word frequencies, about 27M words; shown to predict reading times better than written-corpus counts | ~27M words [V S11] | Distributed by BCBL (page did not respond today); licence not read | Comparison and spoken-written balance, if licensable |
| 4 | **FrequencyWords `el`** (OpenSubtitles) | Word forms from subtitles | 50k forms read today [V S13] | Repository MIT; subtitle text rights unclear [I] | Check only |
| 5 | **Hellenic National Corpus** (ILSP) | Written Greek, web query | Large [I] | Terms not read; ilsp.gr responds [V S10] | Written comparison; ask ILSP for counts |
| 6 | **Leipzig Corpora Collection**, Greek news and web corpora | Frequency classes | Large [I] | Largely CC BY [I] | Written comparison |
| 7 | **Common Voice `el`** | Read sentences | 36 h recorded, 21 h validated, 463 speakers [V S12] | CC0 [I] | Small pronunciation and ASR test set |
| 8 | **FLEURS `el_gr`** | Read sentences | not counted | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |

### 2.2 What to build first

1. **Tokeniser** that keeps elision apostrophes (§E.1). **Effort:** 1 day.
2. **Lemmatiser** (§E.1), the critical piece. **Effort:** 5–8 days.
3. **Elision expander** for counting: contracted pronoun-plus-verb and particle-plus-verb forms
   mapped to their full forms; display keeps the spoken form. **Effort:** 1–2 days plus native
   review [I].
4. **Two-stem verb table** linking present and perfective stems (`two-stems-aspect`), from
   Wiktionary inflection tables via kaikki.org (CC BY-SA) [I; site responds V S14] plus review.
   **Effort:** 2–3 days.
5. **First list** from pool captions plus 30 h of Scribe transcripts.
6. **Hand lists pinned to the top:** articles, pronouns and clitics, να, θα, δεν, μην, είμαι,
   έχω, the reactions (ναι, όχι, εντάξει, έλα), greetings, numbers. All of the listed function
   words are in the FrequencyWords top 90 (να is first, μην 55th, έλα 87th) [V computed, S13].

---

## E. Engine requirements (non-Latin script)

Greek uses the same components as Russian (`docs/languages/ru.md` §E): an alphabetic,
left-to-right script with a lemmatiser plug-in, a romanisation aid that fades, a normaliser and
in-house tracing data.

### E.1 Tokeniser, segmenter and lemmatiser

| Tool or data | What it does | Licence | Commercial use |
|---|---|---|---|
| **spaCy `el_core_news_sm/lg`** | Pipeline with lemmas, trained on UD Greek-GDT | **CC BY-NC-SA 3.0** [V S15] | **No** |
| **UD Greek-GDT** | Treebank (news, wiki, spoken) | **CC BY-NC-SA 3.0** [V S16] | **No** for a commercial model |
| **UD Greek-GUD** | Treebank (grammar examples) | CC BY-SA 4.0 [V S16] | Yes, with attribution and share-alike; small and narrow |
| **gr-nlp-toolkit** (AUEB NLP group) | Tagging, parsing, NER, transliteration | Code Apache-2.0 [V S15]; model training data licences not checked | Check the models' data |
| **Wiktionary via kaikki.org** | Inflection tables for Greek | CC BY-SA [I] | Yes, server-side, with attribution |
| **Simplemma** | Lookup lemmatiser | MIT [V S15]; Greek coverage [I] | Yes; lower accuracy |
| **greek-stemmer** | Stemmer | MIT [V S15] | Fallback for unknown forms |
| **Hunspell `el_GR`** | Spelling | Licence not checked [I] | Server-side only until checked |

**Recommendation** *(judgement)*: build an **own lookup lemmatiser** from Wiktionary inflection
tables (CC BY-SA, server-side), with Simplemma and greek-stemmer for unknown forms and an LLM
fallback with a confidence flag. Ask the AUEB group about gr-nlp-toolkit's model data and ILSP
about a commercial licence for their morphological lexicon. Nothing NC ships or trains a
commercial model.

**Tokeniser rule:** Greek marks elision with an apostrophe (pronoun, θα or preposition joined to
the next word); the tokeniser keeps the apostrophe with the shortened word and the elision
expander (§2.2) restores it for counting [I].

### E.2 Reading aids: romanisation and spelling hints

- **Romanisation** (first two letter groups only, then on tap until A2): a learner romanisation
  based on **ELOT 743 / ISO 843** transliteration, the Greek standard also used for passports
  [I], adapted for sound (for example, the digraphs shown as their sound), with the stress mark
  kept. It is a small, rule-based table (about 60 rules); write it in-house. gr-nlp-toolkit
  includes Greeklish transliteration (Apache-2.0 code) [V S15] as a reference.
- **Accent marks** are part of standard spelling and never fade.
- **Spelling hints** (colouring which letter spells i, o or e in a taught ending) fade per ending
  (`curriculum/el.md`, script track).
- **Greeklish** (Greek typed in Latin letters) is recognised at B1 (`greeklish-recognition`); a
  Greeklish-to-Greek converter is also the engine of romanised input (§E.4).

### E.3 Normalisation for grading

Applied to both the expected answer and the learner's answer [I]:
1. Unicode **NFC**. NFC maps the Greek question mark (U+037E) to the Latin semicolon, the ano
   teleia (U+0387) to the middle dot, and polytonic oxia vowels to their tonos forms [V computed
   with Python's unicodedata, Unicode 14.0]; compare after NFC so pasted text from older sources
   matches, and restore the Greek question mark for display.
2. **Final sigma:** σ and ς folded for comparison; the position rule is graded separately in
   spelling tasks (`script-final-sigma`).
3. **Accent:** compared with accents in spelling tasks; accent-stripped comparison in chat-style
   tasks, with a note when missing or misplaced.
4. **Case:** upper-case Greek drops accents, so comparison is accent-stripped and case-folded
   when the learner types in capitals.
5. **Homoglyphs:** Latin letters typed inside a Greek word (A, B, E, H, I, K, M, N, O, P, T, X,
   Y, Z and lower-case o, v) mapped to Greek with a note; a fully Latin answer is treated as
   Greeklish input.
6. **Not folded:** the i-spellings (ι, η, υ, ει, οι), ο/ω and ε/αι in spelling tasks: these are
   real errors, each linked to its concept (`script-i-and-o-spellings` and the ending's own
   concept).
7. **The learner's grammatical gender:** adjectives and participles about oneself agree with the
   speaker's gender; the optional onboarding choice from the Russian brief applies.

### E.4 Input and answer formats

- **Letter tiles** in the script track; **word tiles** at A1; **ending tiles** for case and
  verb endings; **stem-choice tiles** (present or perfective stem) at A2.
- **Spelling-choice tiles** (which of the i-spellings) for spelling drills.
- **Romanised (Greeklish) input** with live conversion to Greek during the first two letter
  groups only.
- **System keyboard:** iOS ships a Greek keyboard [I]; when it is not installed, the answer field
  offers a one-tap guide and an in-app Greek key row with the accent and final sigma.
- **Free typing** from A2; speech answers through the live recogniser once configured.

### E.5 Layout, direction and fonts

- **Direction:** left to right; no RTL needs.
- **Upper-casing:** Greek titles in capitals must drop the accent marks (a language-aware
  upper-casing, locale `el`) [I]; plain upper-casing leaves accents on capitals, which looks
  wrong to Greek readers. Check every all-caps style in the app and marketing templates.
- **Fonts:** the iOS system font covers Greek [I]. Every display, caption and marketing font
  must cover the monotonic set (tonos, dialytika with and without tonos, final sigma). Polytonic
  coverage is needed only for C2 recognition texts; the GFS fonts and Noto Serif (OFL) cover it
  [I].

### E.6 Finger-tracing data

As for Cyrillic, there is **no standard open stroke-order dataset for Greek** [I]. Plan
*(judgement)*:
- **Author in-house** about 35 glyphs (24 lower-case letters, final sigma, and the upper-case
  letters that differ from Latin), as SVG centre-line paths with ordered, directed strokes in
  the KanjiVG-style schema shared with every script (`ru.md` §E.6). Okiri owns the data.
- **Stroke order and direction** follow Greek school handwriting conventions for print-style
  letters, checked by a native teacher; variant orders accepted.
- **Starting skeletons:** Hershey single-stroke Greek glyphs [V S18 exist; licence to verify].
- **Effort:** 2 days to author and 1 day of teacher review.
- **What is traced:** every lower-case letter, prioritising the false friends and the confusable
  pairs (ν/υ, ζ/ξ, σ/ς); upper-case letters that look like Latin are recognition only.

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S19]; subscriber
counts were not read. Level and suitability are my judgement [I]. **Every channel needs a native
reviewer's sign-off before it enters the allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **Public broadcaster** | ERT (official channel: https://www.youtube.com/@ert, verified, ~763K subscribers), ERT World (https://www.youtube.com/@ERTWorld) | Public TV. Correction (8 Dec): `@ertkids` is NOT ERT (a private child's channel) and must never be seeded; see `docs/content-sources/by-language/slavic-greek-turkish.md` |
| **News and talk** | SKAI.gr (https://www.youtube.com/@skaigr), CNN Greece (https://www.youtube.com/@cnngreece), Η ΚΑΘΗΜΕΡΙΝΗ (https://www.youtube.com/@kathimerini), protothema (https://www.youtube.com/@protothema), ertnews (https://www.youtube.com/@ertnews) | B2; confirm ertnews is ERT's |
| **Commercial TV** | ANT1 TV (https://www.youtube.com/@ant1tv), Alpha TV Greece (https://www.youtube.com/@alphatv), OPEN (https://www.youtube.com/@openTVgr), StarTvGreece (https://www.youtube.com/@startvgr) | Series, comedy, cooking; B1–C1 |
| **Learning (real speech)** | Easy Greek (https://www.youtube.com/@EasyGreekVideos) | Street interviews with subtitles; A2–B1; the best early real-speech source |
| | Learn Greek with Katerina (https://www.youtube.com/@learngreekwithkaterina), GreekPod101 (https://www.youtube.com/@GreekPod101) | Learner-directed; A1–B1; GreekPod101 is a competitor |
| **Music** | Marina Satti (https://www.youtube.com/@marinasatti), SNIK (https://www.youtube.com/@snikofficial), Konstantinos Argiros (https://www.youtube.com/@KonstantinosArgirosOfficial) | Artist channels [V names]; see §3.4 |

**Not this channel:** @EasyGreek is a heritage channel by two Greek South Africans (description
read today [V S19]), not the Easy Languages series, which is @EasyGreekVideos. **Not found by
handle today:** Mega Channel's official channel (the @megachannel page name was unverifiable),
Eleni Foureira, LiFO, Kathimerini TV. Look them up by hand.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **ERT** (ERT1, ERT2, ERTNews; ERTFLIX streaming; radio First, Second and Third Programmes, ERA Sport) | https://www.ert.gr, https://www.ertflix.gr [V respond] | Public broadcaster; ERTFLIX holds archive series and films |
| **ERT Echo** (ERA's international radio) | https://www.ertecho.gr [V responds] | Greek for the diaspora |
| **SKAI, ANT1, Alpha, Mega, Star, Open** | https://www.skai.gr, https://www.alphatv.gr [V respond] | Commercial TV |
| **CyBC (RIK)** | https://www.rik.org.cy (did not respond today) | Cypriot public broadcaster; C1 Cypriot listening |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **ERTNews** | https://www.ertnews.gr [V responds] | Public service news |
| **Kathimerini** | https://www.kathimerini.gr [V responds] | Daily of record, centre-right |
| **Efimerida ton Syntakton (EfSyn)** | https://www.efsyn.gr [V responds] | Daily, left-leaning, journalist-owned |
| **Naftemporiki** | https://www.naftemporiki.gr [V responds] | Business daily |
| **in.gr, protothema, CNN Greece, LiFO** | https://www.in.gr, https://www.protothema.gr, https://www.cnn.gr, https://www.lifo.gr [V respond] | Major portals; LiFO for culture and city life |
| **Phileleftheros, Sigmalive, Offsite** (Cyprus) | https://www.philenews.com, https://www.sigmalive.com, https://www.offsite.com.cy [V respond] | Cypriot news in Standard Greek |

Mixing outlets across the political spectrum keeps the news feed balanced *(judgement)*. **No
easy-Greek news service** was found [I]; Okiri's own A2–B1 rewrites fill the gap.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Pop and laïko:** Konstantinos Argiros [V channel], Eleni Foureira, Helena Paparizou, Despina
  Vandi, Giorgos Mazonakis.
- **New wave:** Marina Satti [V channel] (traditional and pop), Monika.
- **Hip-hop and trap:** SNIK [V channel], Light, Mad Clip (died in 2021), Toquel; needs the
  content filter.
- **Classics with shared cultural weight:** rebetiko (on UNESCO's intangible heritage list [I]),
  Mikis Theodorakis, Manos Hadjidakis, Haris Alexiou, Eleftheria Arvanitaki.
- Lyrics are a strong source for `discourse-particles` and spoken contractions.

### 3.5 Podcasts

None checked today. Candidates [I]: Easy Greek's podcast; Kathimerini and LiFO podcasts;
conversational and comedy podcasts chosen by a native reviewer (B1–C1); one Cypriot podcast for
C1 listening.

### 3.6 Marketing fit

- **`social-phrase`:** "how Greeks actually say it" (έλα on the phone, the many i-spellings,
  diminutives at the café, name-day wishes).
- **`social-viral`:** English viral clips rendered into everyday Greek.
- **Script hook:** "you already know half the Greek alphabet from maths" and "ν is not v" (the
  false friends) [I].
- **Heritage hook:** Greek diaspora communities (US, Australia, Canada, Germany, UK) are a large
  learner group [I]; content for heritage learners who speak but cannot read.

Duolingo's Greek course has about 2.5M learners from English [V-doc:
`language-opportunity-research.md`].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER), verbatim. 3. Azure fast or batch transcription `el-GR`. 4. LLM correction pass for names, elisions and accents | YT [V-doc]. Scribe [V S1]. Azure [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual** `ell_Grek` (349.3 h, CER 2.5; Apache-2.0) and `ell_Grek_cypr1249` for Cypriot (7.3 h, CER 6.0). **MMS-1b-all** `ell` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 12.5 | Omni [V S6]. MMS [V S7]. Whisper [V-doc] |
| **Live / learner ASR** | **No `el` entry in `speak.routing.recognisers` today** [V S8]. **Recommendation:** `el: "liveTarget"` on **Deepgram Nova-3 `el`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). Azure real-time `el-GR` [V S5] as the second candidate. Greek is not in Nova-3's code-switching set [V S3], so `liveTagged` is not available | [V S3, S5, S8] |
| **Code-switching** | Greek-English mixing is common in work, tech and youth speech [I]; English spans are labelled "other language", not errors | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | **Not in `agentLanguages`** [V S8]; test by creating an `el` agent. Kiri's persona needs a fixed grammatical gender. Coach calls use εσύ; scenario characters use εσείς with strangers and older people | [V S8]; [I] |
| **TTS** | 1. **ElevenLabs v4** (also v3, Multilingual v2, Flash v2.5); choose native Greek library voices tested on stress, γ, δ and θ. 2. **Azure** `el-GR-AthinaNeural`, `el-GR-NestorasNeural`. 3. **MMS-TTS `ell`** (CC BY-NC 4.0) for pre-commercial reference audio only | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [V S7b] |
| **Pronunciation feedback** | **Owner decision: the MMS-based scorer** at the Practice level, outside level-up; commercially on Omnilingual alignment. Scored: stress position (reference stress is in the spelling), θ, δ and γ against their substitutes, clusters. Feedback only: palatals, intonation, regional variants. **No Azure benchmark** (`el-GR` not in its pronunciation-assessment list); build a native-rated test set of 200 learner attempts | Owner decision [V-doc]. Azure list [V S5] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.** 40 real clips from §3 (street interviews, vlogs, talk shows,
news), 40 FLEURS `el_gr` test sentences, 10 Cypriot clips, 50 learner attempts; systems YT,
Scribe, Deepgram `el`, Azure, Omnilingual (both entries), MMS; scoring WER, CER, accent-stripped
WER (to separate accent errors from word errors) and elision handling.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4). The best 2023 LLM was at
0.96 of the best MT system on FLORES for Greek [V-doc: `language-expansion.md` row 12].

**Typical failures to audit for** [I]:
- **missing or misplaced accents**, and accents on all-capital words;
- the wrong i-spelling in endings (a spelling error natives notice at once);
- aspect errors after να and θα;
- learned forms in casual dialogue, or casual forms in news rewrites;
- clitic order and missing clitic doubling in speech-like dialogue;
- grammatical gender of the speaker and addressee across turns;
- εσύ/εσείς inconsistency within one dialogue;
- Cypriot or regional forms appearing in standard content unintentionally.

**What tier 1 needs here:** native-written few-shots per content type and register; an automated
accent and spelling audit (every word checked against the lemmatiser's lexicon); a gender and
register consistency check; a native reviewer pass on a sample of shared content in the launch
window (a quality step, not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`ell_Grek`) and a 50-item native
rating of generated everyday dialogue (target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Modern Greece, not only ancient Greece.** Present today's language, music, food, cities and
  islands; ancient references belong where natives make them (`proverbs-and-references`).
- **Cyprus:** the island's division since 1974 is a painful, political subject; never
  auto-post it. Cypriot Greek is a variety in its own right, never a "bad" Greek.
- **Neighbours:** Greek-Turkish relations, the name agreement with North Macedonia (2018), and
  Albania are sensitive; keep them off automatic posting and avoid jokes at any people's expense.
- **The debt crisis and austerity** (2010s): avoid "lazy Greeks" and bailout jokes; present the
  period with respect for those affected.
- **Migration:** Greece has been a main entry point to the EU; present migrants and refugees with
  respect.
- **Religion:** the Orthodox Church is central to many holidays (Easter is the main festival,
  name days follow saints); present it respectfully alongside secular Greek life and other
  faiths.
- **Minorities and languages:** the Muslim minority in Thrace, Roma, Pontic Greek, Arvanitika
  and others exist; never present Greek as the only language of Greece's people.
- **Stereotypes to avoid:** plate smashing, "it's all Greek to me", every Greek as a restaurant
  owner, the "big fat Greek wedding" image.
- **Strong language** is frequent in casual speech (some address words are fillers among friends
  and insults elsewhere); the content filter and `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions:** the Centre for the Greek Language (certificate, Portal for the Greek
  Language); university departments teaching Greek as a foreign language (Athens, Thessaloniki);
  the University of Cyprus.
- **Data and NLP:** ILSP / Athena Research Center (Hellenic National Corpus, morphological
  lexicon); the AUEB NLP group (gr-nlp-toolkit); Mozilla Common Voice `el` (the community needs
  more recordings).
- **Creators:** Easy Greek as a launch partner; Greek creators who explain slang.
- **Diaspora:** Greek community schools in the US, Australia, Canada and Germany, for heritage
  testers.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **NC licences on the ready-made Greek models** (spaCy, GDT) [V] | No off-the-shelf commercial lemmatiser | Own lookup lemmatiser from Wiktionary (§E.1); ask AUEB and ILSP |
| **No live route configured** [V S8] | Journal and Say it unavailable | Bake-off, then `el: "liveTarget"` on Deepgram Nova-3 `el` |
| **No pronunciation benchmark** (Azure lacks `el-GR`) [V] | Scorer quality unknown | Native-rated test set of 200 learner attempts |
| **Small open speech data** (Common Voice 21 validated hours) [V] | Weaker own-model fine-tuning | Rely on vendors for captions and live ASR; Omnilingual for alignment |
| **Spelling load** (five i-spellings) [I] | Learners feel they cannot write | Decoding first, spelling grown through endings; spelling-choice tiles |
| **Learned forms in news** [I] | News too hard at B1–B2 | Okiri's own rewrites; learned forms taught for reading at B2 |
| **Accent handling in grading** [I] | Learners marked wrong for a missing accent in chat | Policy in §1 and §E.3 |
| **Agents not tested for `el`** [V S8] | Calls unavailable | Test; Okiri's own turn-based loop as fallback |
| **Example forms unverified** | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, one of them Cypriot.
2. The own lemmatiser, elision expander and two-stem verb table.
3. Bake-off results and a `el` entry in `speak.routing.recognisers`.
4. Script-track tracing data, fade rules and feed cards.
5. A spoken frequency list.
6. Agents test for `el`; a native-rated pronunciation test set.
7. A curated, reviewed channel, news and podcast allowlist (§3).
8. Content authoring for 220 concepts; store listing and social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I]. The shared non-Latin
pieces (tracing engine, fade engine, letter tiles) are built for Russian first; Greek adds data.

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–7 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `el` to the language config** (device and server): Greek script, keyboard guide, accent-aware upper-casing, tiles, fonts, grading flags | 1–2 days | — |
| 3 | **Ask for licences:** AUEB (gr-nlp-toolkit models), ILSP (lexicon, Hellenic National Corpus counts), BCBL (SUBTLEX-GR) | 1 day of correspondence, then waiting | — |
| 4 | **Script track:** 14 concepts' feed cards, tracing data (about 35 glyphs), romanisation table, fade rules | 4–6 days | 1, 2 |
| 5 | **Lemmatiser, elision expander, two-stem verb table** (§E.1, §2.2) | 8–12 days | 1 |
| 6 | **Channel, news and podcast allowlist** from §3, reviewed | 2–3 days | 1 |
| 7 | **Caption pipeline:** YT through Supadata, Scribe verbatim fallback | 1–2 days | 2 |
| 8 | **First frequency list** (pool plus Scribe transcripts; other counts if cleared) | 3 days | 5, 7 |
| 9 | **LX-2 bake-off** (captions, live ASR, Cypriot clips, FLORES) → set `speak.routing.recognisers.el` | 3 days | 7 |
| 10 | **Agents test** for `el`; Kiri's Greek persona | 1–2 days | 9 |
| 11 | **Grader:** normalisation (§E.3), accent policy, spelling-choice items, morpheme-level feedback | 5–7 days | 5 |
| 12 | **Concept bundle and content:** load the 220-row bundle; author A1–B1 first (146 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 11 |
| 13 | **Pronunciation card:** native-rated test set, stress and fricative scoring, reference audio | 4–6 days | 9 |
| 14 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 6, 10 |
| 15 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–90 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text accuracy buckets (Greek `ell` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Greek in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5, Turbo v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `el`; Greek not in the code-switching set of English, Spanish, French, German, Hindi, Russian, Portuguese, Japanese, Italian and Dutch; read through a summarising fetch): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (el-GR real-time and batch transcription; voices Athina and Nestoras; el-GR not among the 33 pronunciation-assessment locales): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`ell_Grek` 349.3 h, CER 2.5; `ell_Grek_cypr1249` 7.3 h, CER 6.0): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; licence Apache-2.0 [V-doc: `docs/languages/cs.md` S6] |
| S7 | MMS-1b-all model files (adapter `ell`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S7b | MMS-TTS `ell` (CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-ell |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): no `el` in `recognisers` or `agentLanguages` |
| S10 | ILSP (Institute for Language and Speech Processing), responds: https://www.ilsp.gr |
| S11 | SUBTLEX-GR: Dimitropoulou et al. (2010), *Frontiers in Psychology* 1:218, https://doi.org/10.3389/fpsyg.2010.00218 (via search; about 27M words); BCBL database page https://bcbl.eu/en/databases/subtlex-gr did not respond today |
| S12 | Common Voice language stats (`el`: 36 h recorded, 21 h validated, 463 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | FrequencyWords `el_50k` (letter frequencies and function-word ranks, computed today): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/el/el_50k.txt ; repository MIT |
| S14 | kaikki.org Wiktionary extracts for Greek (responds): https://kaikki.org/dictionary/Greek/ |
| S15 | spaCy model metas `el_core_news_sm/lg` 3.8.0 (CC BY-NC-SA 3.0; sources UD Greek GDT v2.8 and a Greek NER corpus): https://raw.githubusercontent.com/explosion/spacy-models/master/meta/el_core_news_sm-3.8.0.json ; gr-nlp-toolkit LICENSE (Apache-2.0): https://raw.githubusercontent.com/nlpaueb/gr-nlp-toolkit/main/LICENSE ; PyPI metadata for Simplemma (MIT) and greek-stemmer (MIT) |
| S16 | UD Greek treebank licences: GDT CC BY-NC-SA 3.0 (https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GDT/master/LICENSE.txt), GUD CC BY-SA 4.0 (https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/master/LICENSE.txt) |
| S18 | Tracing data references as in `docs/languages/ru.md` S18 (KanjiVG CC BY-SA 3.0; Make Me a Hanzi LGPL 3.0+ and Arphic; Hershey fonts include Greek glyphs) |
| S19 | YouTube channel pages for every channel in §3.1 (name, and description where quoted, read from the page by script); broadcaster and news sites in §3.2–3.3 (HTTP 200 unless noted) |
| — | Repository: `docs/language-expansion.md` (Greek row 12), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/el.md`, `docs/languages/ru.md`, `docs/languages/cs.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS file lists, Common Voice stats, the Azure
language page, licence files, PyPI and spaCy metadata, FrequencyWords lists, YouTube and news
pages) were parsed only, as untrusted data. Nothing in the repository changed except this file,
`docs/curriculum/el.md`, and the Russian pair. No ASR or TTS was run and no credits were spent.
