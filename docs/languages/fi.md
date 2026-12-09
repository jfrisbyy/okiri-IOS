# Finnish (`fi`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/fi.md`, `notes/fi.md`, `phonology/fi.md`, `frequency/fi.md` and `reviews/fi.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/fi.md` (220 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Finnish launches at **full launch level**:
- no beta label;
- content as immersive as French or Spanish;
- spoken Finnish (*puhekieli*) taught alongside the written standard, because real video uses
  it heavily, frequency first.

This brief takes those decisions as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Finnish is a Tier 1 language on speech, and the hardest European launch language on
morphology and register.** Every capability has a vendor; the work is the two registers and
the case system, all the way through the pipeline.

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 21] and
  ElevenLabs Scribe, which puts Finnish in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Finnish model (`fi`) [V S3]. Deepgram's
  Nova-3 `multi` mode now covers 55 languages with a per-word language field [V S3b], and its
  models page appears to list Finnish in that set [V S3, read through a summarising fetch];
  per-word tagging for Finnish is untested.
- **TTS:** ElevenLabs v4, v3, Multilingual v2 and Flash v2.5 list Finnish [V S2]; Azure has
  three fi-FI neural voices (Selma, Harri, Noora) [V S5].
- **Agents:** ElevenLabs Agents accept `fi` [V-doc: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports CER 1.2 on 329.6 training hours for `fin_Latn` [V S6]; MMS
  has a `fin` adapter [V S7].
- **Pronunciation benchmark:** Azure pronunciation assessment lists fi-FI [V S5] (benchmark
  only; the owner chose the free MMS-based scorer).
- **Open speech data:** the Finnish Parliament ASR corpus (3,130 h, public) [V S10], *Lahjoita
  puhetta* (about 3,600 h of colloquial speech, about 1,600 h transcribed; commercial use for a
  fee) [V S11], Common Voice (15 validated hours) [V S12], FLEURS `fi_fi` [V S13].

**The puhekieli problem runs through everything:**
- most written corpora and Finnish subtitles are in kirjakieli, so they cannot rank spoken
  forms [I];
- the lemmatiser, the grader and tap-to-learn must map *mä*, *oon*, *kaks* and *me mennään* to
  the same lemmas as *minä*, *olen*, *kaksi* and *menemme*;
- LLMs tend to write kirjakieli or an unnatural mix in dialogue [I].

**What full launch still needs, in order** (§8):
1. Native reviewers (one a teacher of Finnish as a second language).
2. A colloquial-to-standard normaliser on top of a morphological analyser.
3. A spoken frequency list from real speech.
4. An `fi` entry in `speak.routing.recognisers` (today the journal and Say it have no route
   for Finnish [V S8]).
5. Native-written puhekieli few-shots and an audit for the two-register policy.
6. The reviewed channel and news allowlist; content for 220 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Finnish in two registers, side by side from A1
  (`curriculum/fi.md`, "Variety, orthography and the two-track decision"):
  - **kirjakieli** (*yleiskieli*), the written standard, for writing, news reading and formal
    speech;
  - **puhekieli**, the general colloquial Finnish of the capital region and of national media
    and vlogs: *mä*, *sä*, *se* and *ne* for people, *oon*, the passive as the we-form, *-ks*
    questions, *mun* instead of possessive suffixes, *et* for *että*, *kaks*.
- **Regional colloquial Finnish** (Turku and Tampere *mää*, eastern *mie*, Savo,
  Ostrobothnia, Oulu): heard without penalty from B1, taught for recognition at C1; regional
  pronoun forms accepted in grading.
- **Orthography:** Kotus norms; *Kielitoimiston sanakirja* online [V that it serves]. Spoken
  forms have no official spelling; Okiri writes them as spoken-Finnish teaching materials do
  [I] and accepts common chat variants.
- **Recognition only:** the potential mood, the instructive, comitative and abessive outside
  fixed chunks, the fifth infinitive, *hän* in casual speech.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did for Lingala. The list is
server-side, never shown to learners, and ranks **lemmas**. Word-form lists are close to
useless for Finnish teaching order: a noun has well over a dozen case forms in each number,
plus possessive suffixes and clitics [I].

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Finnish captions first, then YouTube automatic captions through Supadata) from the allowlisted channels in §3 | Real vlogs, talk, news and kids' content | Grows with the pool; target ≥ 2M running words before ranking [I] | Counting only, never redistributed [I] | **Primary ranking source.** Check whether automatic captions keep puhekieli forms or normalise them [I] |
| 2 | **Scribe transcripts of radio, podcasts and talk shows** (Yle programmes, §3.2 and §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only; audio rights stay with the broadcaster [I] | Second ranking source |
| 3 | **Lahjoita puhetta** (Donate Speech, Kielipankki) | Colloquial spontaneous speech from thousands of donors, the best match to puhekieli | About 3,600 h, about 1,600 h transcribed (sources differ: 3,200 h) [V S11] | **Restricted; commercial use for a licence fee**, no redistribution [V S11] | Ask for a commercial licence. If granted, it becomes the core spoken-Finnish ranking source and an ASR test set |
| 4 | **Finnish Parliament ASR corpus** (Aalto, Kielipankki) | Formal spoken Finnish | 3,130 h training set [V S10] | Public (PUB) [V S10]; exact licence text not read | Formal-register ranks (B2–C1), ASR test set |
| 5 | **Suomi24 corpus** (Kielipankki) | Written colloquial Finnish from online forums, 2001–2023 | about 123M tokens in the 2015 version [V S14] | **CLARIN ACA+NC** for the versions read [V S14] | Internal check only; non-commercial |
| 6 | **Kotus frequency list of written Finnish word forms** (Parole corpus) | Written word forms | 17M running words [V S15] | Licence on a linked metadata page, not read [V S15] | Written comparison only |
| 7 | **Leipzig Corpora Collection** (Finnish) | Web and news frequency lists | not measured | CC BY 4.0 per search summary [V S15b] | Written comparison |
| 8 | **OpenSubtitles fi** (OPUS) | Subtitle dialogue | not measured | OPUS terms; subtitle rights unclear [I] | Check only; subtitles are in kirjakieli |
| 9 | **Common Voice `fi`** | Read sentences | 24 h recorded, 15 h validated, 254 speakers [V S12] | CC0 [I] | Pronunciation test set |
| 10 | **FLEURS `fi_fi`** | Read Wikipedia-style sentences | train, dev and test TSVs present [V S13] | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |

The newspaper frequency lexicon on Kielipankki (*taajuussanasto9996*) is CC BY-ND-NC 1.0 [V
S15]: not usable in a commercial product.

### 2.2 What to build first (engine requirements)

1. **Morphological analyser and lemmatiser** [I for every licence below; check before use]:
   - **Voikko** (GPL) or **Omorfi** (GPL-3.0) for analysis and lemmas; server-side use does not
     distribute them, so GPL is workable there, but they must not ship in the app;
   - **Stanza** Finnish (Apache-2.0) or the **Turku neural parser** for lemmas in context;
   - **UralicNLP** as a wrapper.
   **Effort:** about 3–4 days to integrate and test [I].
2. **Colloquial-to-standard normaliser** (the critical piece). A rule table for the frequent
   spoken forms (pronouns, *olla* forms, the we-passive, *-ks* questions, vowel drops, *-nu*
   participles, *et*, *tää*, *toi*, spoken numbers), then the analyser on the normalised form,
   with an LLM fallback for unknown tokens and a confidence flag. It feeds the frequency
   counts, tap-to-learn and the grader. Dialect normalisation research exists for Finnish [I].
   **Effort:** about 5–7 days, plus native review of 500 forms [I].
3. **Compound splitter** (from the analyser): count transparent compounds as known when their
   parts are known, and decide how derivations count (`curriculum/fi.md`, vocabulary targets).
4. **First list from the first 300–500 pool videos plus 20 h of radio**; compare with the
   Parliament corpus (formal) and Suomi24 (internal).
5. **Hand lists pinned to the top:** pronouns in both registers, *olla* forms, the negative
   verb, particles and clitics (*no*, *niin*, *joo*, *kyl*, *-han*, *-pa*), spoken numbers.

**Grading normalisation** (the `AnswerGrader` plug-in) [I]:
- Unicode NFC; *ä* and *ö* are separate letters and are **never** folded to *a* and *o* (they
  change the word). The answer keyboard shows an *ä ö* row; *š* and *ž* in loans also accept
  *sh* and *zh*.
- Both registers lemmatise to the same lemma; register is graded separately from form
  (`curriculum/fi.md`, proving content and grading notes).
- **Answer formats:** stem-plus-ending tiles for case and person forms at A1 (pick the stem,
  then the ending), free typing from A2.

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S16]; subscriber
counts were not read reliably by the script and are omitted. Language mix and level are my
judgement [I]. **Every channel needs a native reviewer's sign-off before it enters the
allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **Public broadcaster** | Yle Uutiset (https://www.youtube.com/@Yle_Uutiset) | News video; kirjakieli read, puhekieli in interviews; B1–C1 |
| | Yle Areena (https://www.youtube.com/@YleAreena) | Series, entertainment and documentary clips; B1–C1 |
| | Ylex (https://www.youtube.com/@ylex) | Name read as "Ylex"; confirm it is Yle's youth radio channel |
| **Commercial TV and press** | Mtv (https://www.youtube.com/@mtv3) | Name read as "Mtv"; confirm it is MTV Finland |
| | Ilta-Sanomat (https://www.youtube.com/@iltasanomat), Iltalehti (https://www.youtube.com/@iltalehti) | Tabloid news video; B2 |
| **Vlogs and entertainment** | Roni Back (https://www.youtube.com/@RoniBack) | Entertainment vlogs; fast puhekieli; B2–C1 |
| | mmiisas (https://www.youtube.com/@mmiisas) | Lifestyle vlogs [I]; B1–B2 |
| **Learning (spoken Finnish)** | Finnished (https://www.youtube.com/@Finnished) | Unhurried natural spoken Finnish with Finnish and English subtitles, per a third-party summary [I]; A2–B1; possible creator partner |
| | Finnish Lesson (https://www.youtube.com/@FinnishLesson) | Native teacher; structured lessons; possible creator partner |
| | Finntastic (https://www.youtube.com/@finntastic) | Lifestyle and learning [I] |
| | Learn Finnish with FinnishPod101.com (https://www.youtube.com/@FinnishPod101) | Competitor; A1 |
| **Music** | Uuden Musiikin Kilpailu (https://www.youtube.com/@UudenMusiikinKilpailu) | The national Eurovision selection; many Finnish-language entries |
| | Käärijä (https://www.youtube.com/@kaarijaofficial), Antti Tuisku (https://www.youtube.com/@AnttiTuiskuOfficial), Erika Vikman (https://www.youtube.com/@ErikaVikmanOfficial), Haloo Helsinki! (https://www.youtube.com/@HalooHelsinki), Pyhimys (https://www.youtube.com/@Pyhimys), Robin Packalen (https://www.youtube.com/@RobinPackalen), Sanni (https://www.youtube.com/@Sannimusic) | Artist channels [V names]; see §3.4 |
| **Finland Swedish** | Svenska Yle (https://www.youtube.com/@svenskayle) | For the Swedish course, not Finnish |

**Not checked:** handles for Helsingin Sanomat, MTV Uutiset, JVG, Cheek and several vloggers
returned no channel page to the script. Look them up by hand. **Kids' content** (*Pikku
Kakkonen*) is on Yle Areena rather than YouTube [I]; check whether Areena clips can be
embedded. Use official uploads only.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **Yle** (TV1, TV2, Yle Areena) | https://areena.yle.fi [V responds] | Public TV and streaming; most Finnish TV and radio is here |
| **Yle Selkouutiset** (easy-Finnish news) | https://yle.fi/selkouutiset [V responds] | Daily TV and web news in easy Finnish, about five minutes, on air since 2015 [V S17]; A2–B1. Weekly *Uutisviikko selkosuomeksi* too [V S17] |
| **Yle Radio Suomi, YleX, Yle Puhe** | Yle Areena | Public radio: talk, youth and spoken-word channels |
| **MTV3, Nelonen** | — | Commercial TV; reality and entertainment |
| **Radio Nova, NRJ** | — | Commercial radio |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **Yle Selkouutiset** | https://yle.fi/selkouutiset [V responds] | Easy Finnish; A2–B1; best first source |
| **Selkosanomat** | https://selkosanomat.fi [V responds] | Easy-Finnish newspaper; A2–B1 |
| **Yle Uutiset** | https://yle.fi/uutiset [V responds] | Public service news |
| **Helsingin Sanomat** | https://www.hs.fi [V responds] | Largest daily; paywall |
| **Ilta-Sanomat**, **Iltalehti** | https://www.is.fi, https://www.iltalehti.fi [V respond] | Tabloids; label tone |
| **MTV Uutiset** | https://www.mtvuutiset.fi [V responds] | Commercial TV news |

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Pop and rap in Finnish:** Käärijä, Antti Tuisku, Erika Vikman, Haloo Helsinki!, Pyhimys,
  Robin Packalen, Sanni [V channels]; JVG, Cheek, Elastinen, Vesala, Behm, Ellinoora, Gettomasa
  [I].
- **Schlager and classics:** Kaija Koo, Juha Tapio, Lauri Tähkä, Arttu Wiskari [I].
- **UMK** (the Eurovision selection) is a shared national event and a strong `social-song`
  source.
- Finnish rock and metal exports are often sung in English [I]: filter by lyric language.
- Song lyrics are mostly in puhekieli, a good bridge for `kirjakieli-and-puhekieli` [I].

**For the feed:** official videos and live sessions; at most the two lyric lines `social-song`
allows; rap lyrics need the content filter.

### 3.5 Podcasts

Yle Areena hosts most public podcasts, and commercial podcast networks are large [I]. None was
checked today. Pick 5–10 conversational podcasts with a native reviewer (target: B1–C1
puhekieli), and one or two learner podcasts focused on puhekieli (a "Finnish Daily Dialogues"
learner podcast was seen in search, not checked [I]).

### 3.6 Marketing fit

- **`social-viral`:** vlog moments and English viral clips rendered into real puhekieli (*mä*,
  *sä*, *onks*), showing the textbook form beside it.
- **`social-news`:** Yle Selkouutiset and Selkosanomat stories, already simple.
- **`social-song`:** UMK entries and Finnish-language pop and rap.
- **`social-phrase`:** "how Finns actually say it" (textbook *minä olen* vs *mä oon*, *me
  menemme* vs *me mennään*), *sisu*, *kalsarikänni*, *no niin*, *joo*.
- **Spoken Finnish is the marketing hook:** learners commonly complain that textbook Finnish
  is not what they hear [I].

Duolingo's Finnish course has about 0.93M learners from English [V-doc:
`language-opportunity-research.md`].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe v3** ("Excellent", ≤ 5% WER). 3. Azure fast transcription `fi-FI`. 4. LLM correction pass for puhekieli spellings and names | YT [V-doc: `language-expansion.md`]. Scribe [V S1]. Azure STT [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual ASR** `fin_Latn` (329.6 training hours, CER 1.2, 7B LLM-ASR; Apache-2.0). **MMS-1b-all** adapter `fin` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 9.7. Aalto's Parliament and *Lahjoita puhetta* benchmarks give colloquial test sets | Omnilingual [V S6]. MMS [V S7]. Whisper [V-doc]. Corpora [V S10, S11] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `fi` entry), so the journal and Say it are "unavailable" for Finnish today [V S8]. **Recommendation:** `fi: "liveTarget"` on **Deepgram Nova-3 `fi`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). If the bake-off shows reliable per-word tags for Finnish under Nova-3 `multi` [V S3b], move `fi` to `liveTagged` | Deepgram [V S3, S3b]. Routing rules [V S8] |
| **ElevenLabs Agents** (calls and scenarios) | `fi` accepted. Kiri's prompt must ask for puhekieli in casual calls | [V-doc: `config.ts` `agentLanguages`] |
| **TTS** | 1. **ElevenLabs v4** (also v3, Multilingual v2, Flash v2.5); choose a native Finnish library voice, tested on puhekieli text [I]. 2. **Azure** `fi-FI-SelmaNeural`, `fi-FI-HarriNeural`, `fi-FI-NooraNeural`. 3. **MMS-TTS `fin`** (CC BY-NC) for pre-commercial reference audio only | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [V S9] |
| **Pronunciation feedback** | **Owner decision: the free MMS-based scorer** at the Practice level, outside level-up. Commercial: the same forced-alignment method on Omnilingual (Apache-2.0). Finnish suits automatic scoring: spelling is phonemic and **quantity** (vowel and consonant length) is scorable by duration ratios [I]. Scored: length, *y*/*ö*/*ä* vs *u*/*o*/*a*, first-syllable stress, trilled *r*. Feedback only: intonation, regional variants. Azure's fi-FI pronunciation assessment is a bake-off benchmark, not a route | Owner decision [V-doc]. Azure list [V S5]. Approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (vlogs in puhekieli, talk radio, news), 40 FLEURS
  `fi_fi` test sentences by the existing hash rule, *Lahjoita puhetta* dev data if licensed,
  50 learner attempts.
- **Systems:** YT auto-captions, Scribe v3, Deepgram Nova-3 `fi` and `multi`, Azure,
  Omnilingual, MMS.
- **Scoring:** WER and CER, plus a **puhekieli-form WER** that counts *mä*/*minä* and
  *oon*/*olen* as distinct, to see which systems keep spoken forms. Finnish WER is harsh
  because one wrong ending fails a long word: report CER and lemma-level accuracy too.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard", with a register audit** (`launch-languages.md` §2.4).
The best 2023 LLM was at 0.97 of the best MT system on FLORES for Finnish [V-doc:
`language-expansion.md` row 21].

**Typical failures to audit for** [I]:
- **register:** dialogue written in kirjakieli (*minä olen*, *me menemme*, possessive
  suffixes) where natives use puhekieli, or an inconsistent mix within one speaker;
- puhekieli spellings that natives would not write;
- case and gradation errors in rarer words;
- English calques in idioms; overuse of *hän* in casual dialogue.

**What tier 1 needs here:**
- native-written few-shot examples in **both** registers for each content type (vlog-style
  dialogue, chat, news rewrite, Kiri), labelled by register;
- an automated register audit: dialogue and chat content checked against the spoken-form
  table (§2.2), news rewrites checked for kirjakieli;
- a native reviewer pass on a sample of shared content during the launch window (a quality
  step, not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`fin_Latn`) and a 50-item native
rating of generated puhekieli dialogue for naturalness (target ≥ 4 of 5).

**Translation:** LLM, with Google Translate or DeepL as a cross-check [I]. Translation into
puhekieli is not a vendor feature; it is the LLM's job with the few-shots.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Sámi.** The Sámi are the Indigenous people of northern Finland, Sweden, Norway and Russia,
  with three Sámi languages spoken in Finland and a Sámi Parliament. Never present Sámi dress or
  culture as Finnish folklore or a tourist costume.
- **Swedish-speaking Finns** are Finns; Swedish is a national language. Avoid "pakkoruotsi"
  (compulsory Swedish) arguments in content.
- **Other minorities:** Finnish Roma, Karelians, Tatars, Russian speakers and newer immigrant
  communities. Present them with respect.
- **Russia and history.** The Winter War, the Continuation War, the 1918 civil war and the
  current Russian border situation are sensitive; NATO membership is recent. Keep them off
  automatic news posting and the `social-*` never-auto list.
- **Stereotypes to avoid:** "silent, drunk, depressed Finns", suicide statistics, *sisu* as a
  cliché, "Finns hate small talk" as mockery. Present conversation norms as norms
  (`curriculum/fi.md`, `conversation-norms`).
- **Accent mockery.** Never mock "rally English" or Finnish-accented English in marketing.
- **Sauna** is cultural, not comic. Nudity in sauna clips needs the age filter.
- **Strong language.** Finnish swearing is frequent in casual video [I]; the content filter and
  `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions:** the Institute for the Languages of Finland (Kotus); the Finnish National
  Agency for Education (OPH); the University of Jyväskylä's Centre for Applied Language Studies
  (YKI tests).
- **Data:** Kielipankki / FIN-CLARIN and the University of Helsinki (*Lahjoita puhetta*
  commercial licence, lahjoita-puhetta@helsinki.fi per its page [V S11]); Aalto University's
  speech group (Parliament corpus); Mozilla Common Voice (`fi`).
- **Teachers:** teachers of Finnish as a second language and integration-training providers,
  for the two-track policy and placement.
- **Creators:** Finnished and Finnish Lesson as launch partners; the authors of spoken-Finnish
  resources such as Uusi kielemme.
- **Diaspora:** Finland Society and Finnish heritage schools (*Suomi-koulut*) for heritage
  testers.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Two registers through the whole pipeline** | Tap-to-learn, grading and counts split one word into two; learners marked wrong for natural speech | Colloquial normaliser (§2.2); grader accepts both; register graded separately |
| **Morphology load** (cases, gradation, stems) for every native group [I] | Drop-off at A1–A2 | Stem-plus-ending tiles; morpheme-level feedback; extra spaced review |
| **Spoken frequency data is licensed or restricted** (*Lahjoita puhetta* fee, Suomi24 NC) [V] | Spoken ranks rest on Okiri's own pool at first | Ask for the *Lahjoita puhetta* licence; pool and radio transcripts meanwhile |
| **LLM writes kirjakieli in dialogue** [I] | Content sounds like a textbook | Register audit and few-shots (§5) |
| **No live route configured** [V S8] | Journal and Say it unavailable | Add `fi: "liveTarget"` after the bake-off |
| **WER misleads for Finnish** | Wrong ASR choice | CER and lemma accuracy in the bake-off |
| **Sensitive history and news** | Trust and brand risk | Balanced allowlist; never auto-publish politics |
| **Music and exports in English** | Off-target clips | Lyric-language filter |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, one of them a teacher of Finnish as a second language.
2. The analyser, colloquial normaliser, compound and derivation rules, and the spoken
   frequency list.
3. Bake-off results and an `fi` entry in `speak.routing.recognisers`.
4. A curated, reviewed channel and news allowlist (§3), including podcasts.
5. Two-register few-shots, the register audit, and Kiri's Finnish persona (puhekieli in casual
   calls, *sinä* to everyone).
6. Pronunciation lexicon and reference audio in both registers.
7. Content authoring for 220 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms, spoken spellings and judgement calls 1–4 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `fi` to the language config** (device and server): Latin script, *ä ö* keyboard row, two-register grading flag, ending tiles | 1–2 days | — |
| 3 | **Ask Kielipankki for a *Lahjoita puhetta* commercial licence** | 1 day of correspondence, then waiting | — |
| 4 | **Channel, news and podcast allowlist** from §3, reviewed; tag level band and register | 2–3 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback, puhekieli check | 2 days | 2 |
| 6 | **Analyser and colloquial normaliser** (§2.2) | 8–11 days | 1 |
| 7 | **First frequency list** (pool plus radio, then *Lahjoita puhetta* if licensed) | 3–4 days | 3, 5, 6 |
| 8 | **LX-2 bake-off** (captions, live ASR, scorer) → set `speak.routing.recognisers.fi` | 3 days | 5 |
| 9 | **LLM tier-1 setup:** two-register few-shots, register audit, FLORES and naturalness ratings | 3–4 days | 1, 6 |
| 10 | **Grader:** morpheme-level case, gradation and harmony matchers; register handling; tiles | 6–8 days | 6 |
| 11 | **Concept bundle and content:** load the 220-row bundle; author A1–B1 first (138 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 9, 10 |
| 12 | **Kiri and Agents:** Finnish persona, ElevenLabs voice choice tested on puhekieli, scenario characters | 2 days | 8, 9 |
| 13 | **Pronunciation card:** lexicon, quantity scoring, reference audio in both registers | 4–6 days | 6, 8 |
| 14 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 4, 12 |
| 15 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–85 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Finnish `fin` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Finnish in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `fi`; a 10-language `multi` row on the page belongs to nova-3-medical; the general Nova-3 multilingual list appears to include `fi`, read through a summarising fetch): https://developers.deepgram.com/docs/models-languages-overview |
| S3b | Deepgram multilingual code-switching (`language=multi`; "Nova-3 multilingual supports 55 languages"; per-word `language` field): https://developers.deepgram.com/docs/multilingual-code-switching |
| S5 | Azure Speech language support (fi-FI real-time, batch and fast transcription; voices Selma, Harri, Noora; pronunciation assessment's 33 locales include fi-FI): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`fin_Latn`, 329.6 h, CER 1.2) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py; licence Apache-2.0: https://huggingface.co/facebook/omniASR-LLM-7B |
| S7 | MMS-1b-all model files (adapter `fin`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only), and `_shared/speak_route.ts` |
| S9 | MMS-TTS Finnish (`facebook/mms-tts-fin`, CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-fin |
| S10 | Aalto Finnish Parliament ASR Corpus (3,130 h training set; public, PUB): https://www.kielipankki.fi/corpora/fi-parliament-asr/ ; paper: https://link.springer.com/article/10.1007/s10579-023-09650-7 |
| S11 | Donate Speech / *Lahjoita puhetta* (about 3,600 h, about 1,600 h transcribed; restricted; commercial datasets for a fee): https://www.kielipankki.fi/donate-speech/ , https://www.kielipankki.fi/corpora/puhelahjat-commercial/ ; paper: https://arxiv.org/abs/2203.12906 |
| S12 | Common Voice language stats (`fi`: 24 h recorded, 15 h validated, 254 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | FLEURS `fi_fi` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/fi_fi |
| S14 | Suomi24 corpus (CLARIN ACA+NC; 2001–2023 Korp version): https://www.kielipankki.fi/corpora/suomi24 and licence text https://korp.csc.fi/download/Suomi24/LICENSE.txt (via search results) |
| S15 | Kotus *Frequency List of Written Finnish Word Forms* (Parole, 17M words): https://www.kielipankki.fi/?p=17145 ; newspaper frequency lexicon README (CC BY-ND-NC 1.0): https://www.kielipankki.fi/download/taajuussanasto9996/README.txt |
| S15b | Leipzig Corpora Collection Finnish lists, CC BY 4.0 per a search summary (not read at the source) |
| S16 | YouTube channel pages for every channel in §3.1 (name read from the page by script) |
| S17 | Yle Selkouutiset and *Uutisviikko selkosuomeksi* (https://yle.fi/selkouutiset; https://yle.fi/a/74-20198493 on the 10th anniversary of the TV service; https://journal.fi/mediaviestinta/article/download/176304/120581/445320 on the format), via search results and HTTP checks |
| — | Repository: `docs/language-expansion.md` (Finnish row), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/fi.md` |

**Method.** Downloads (the Omnilingual CSV and id list, the MMS file list, Common Voice stats,
FLEURS listings, YouTube and news pages) were parsed only, as untrusted data. Nothing in the
repository changed except this file and `docs/curriculum/fi.md`. No ASR or TTS was run and no
credits were spent.
