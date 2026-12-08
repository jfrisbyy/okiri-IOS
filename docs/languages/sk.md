# Slovak (`sk`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/sk.md` (204 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Slovak launches at **full launch level**, with no beta label and
content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more launch languages" and
"The full launch list"). Standard Slovak is taught. This brief takes that as given and lists what full
launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Slovak is well served by vendors, has big broadcasters on YouTube, and has no Duolingo course.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions, then ElevenLabs Scribe, which puts Slovak (`slk`) in its "Excellent"
  bucket (≤ 5% WER) [V S1]; Deepgram Nova-3 `sk` and Nova-2 `sk` [V S3].
- **Live ASR:** Deepgram Nova-3 lists Slovak both as a monolingual model and in its multilingual set
  [V S3]; Scribe Live multilingual mode [V-doc: `launch-languages.md` §2.5].
- **TTS:** ElevenLabs Eleven v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Slovak [V S2],
  with library voices labelled `sk-standard`, `sk-central`, `sk-western` and `sk-eastern` [V S9];
  Azure `sk-SK-ViktoriaNeural` and `sk-SK-LukasNeural` [V S5]. **MMS-TTS has no Slovak voice** [V S7].
- **Agents:** `sk` is **not** in Okiri's tested `agentLanguages` list [V S8]; ElevenLabs Flash v2.5
  supports Slovak, so Agents probably accept it [I]. Test before relying on it.
- **Pronunciation assessment:** Azure's list does **not** include `sk-SK` [V S5]. The owner chose
  MMS-based scoring for every language anyway.
- **Open ASR:** Omnilingual `slk_Latn`, 219.6 training hours, CER 4.5 [V S6]; MMS adapter `slk`
  [V S7]; Common Voice `sk`, 57 validated hours from 274 speakers [V S15].

**Demand.** Duolingo's course list has no Slovak course from any language [V S12]. The diaspora (Czechia,
the UK, Ireland, Germany, Austria, the US), partners of Slovaks and people working in Slovakia are the
audience [I].

**The real work is grammar, vowel length and the Czech question, not tooling.** Slovak has six cases,
masculine animacy with a separate plural for men, aspect pairs, short words in second place, and vowel
length governed by the rhythmic law [I]. Czech is everywhere in Slovak media and speech; Okiri teaches
Slovak, recognises Czech from B1, and must keep generated text from drifting into Czech (§5).

**What full launch still needs, in order** (§8):
1. Native reviewers: one from Bratislava or the west, one from the east (Košice or Prešov), one with
   experience teaching Slovak as a foreign language.
2. A spoken frequency list from pool captions, OpenSubtitles and the Slovak National Corpus, with a
   Czech filter.
3. An `sk` entry in `speak.routing.recognisers` after a short bake-off on real clips.
4. Channel and news allowlists (§3), with voices checked for accent (§4).
5. Native-written few-shots and the Czech-drift check in generation and grading.
6. The pronunciation card on MMS or Omnilingual, with reference audio from ElevenLabs or Azure.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Slovak (*spisovná slovenčina*), built on central Slovak dialects [I], in
  its real spoken form. Slovak has one standard; the State Language Act makes it the state language
  [I].
- **Norm and orthography:** maintained by the Ľudovít Štúr Institute of Linguistics (JÚĽŠ SAV) [site
  V S14]: *Pravidlá slovenského pravopisu* (2013), the *Krátky slovník slovenského jazyka* and Kráľ's
  pronunciation rules [I for editions].
- **Alphabet:** 46 letters and digraphs, including *á, ä, č, ď, dz, dž, é, ch, í, ĺ, ľ, ň, ó, ô, ŕ, š,
  ť, ú, ý, ž* [I].
- **Regional speech, recognised:** western speech (Bratislava, Trnava, Záhorie), central speech and
  eastern speech, whose dialects put stress on the second-to-last syllable [I]; in the map from A1
  (accepted spoken forms) to C1 (`dialect-pronunciation`, `dialect-awareness`).
- **Accepted in speech:** *l* for *ľ* and *e* for *ä*, which many speakers use [I].
- **Czech.** The two languages are closely related and largely mutually intelligible; Slovaks and Czechs
  shared a state for most of the 20th century and still share media [I]. Okiri teaches Slovak forms,
  treats Czech as its own language, and recognises it from B1 (`czech-in-slovak-life`). Czech words in a
  learner's Slovak get "in Slovak we say ...", never "wrong" *(judgement)*.
- **Typed answers** (§2.3): answers without diacritics get a gentle prompt and are accepted only where
  the missing diacritic does not change the word (length often does: *byt* and *byť* differ) [I].

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never shown to
learners, and ranks lemmas.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Slovak captions first, then YouTube automatic captions through Supadata, then Scribe) | What learners actually hear | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** once large enough; tag region per clip |
| 2 | **OpenSubtitles Slovak** (OPUS) | Scripted film and TV dialogue | Large [I] | No formal licence; counts only, server-side, as `vocabulary-frequency-plan.md` §1.1 | Main volume source at the start, after the Czech filter |
| 3 | **Slovak National Corpus (SNK):** the Slovak spoken corpus and the published frequency lists of lemmas and word forms | Real spoken Slovak; lemma frequencies | Spoken corpus size to confirm [I] | Free for research after registration [V S13]; commercial terms to ask [I] | Spoken check on the ranking; lemma reference |
| 4 | **Common Voice `sk`** | Read speech with transcripts | 57 validated hours, 274 speakers [V S15] | CC0 | ASR test material, not ranking |
| 5 | **SNK prim-11.0** (over 1.85 billion tokens, released 11 April 2025 [V S13]), **Slovak Wikipedia** (262,801 articles [V S16]), FineWeb-2 `slk_Latn` [I] | Written register | Large | SNK as above; Wikipedia CC BY-SA 4.0; FineWeb-2 ODC-By [I] | Reading-difficulty profile; never the ranking source |

**Czech filter** *(judgement)*: subtitle files labelled Slovak sometimes hold Czech text [I]. Score each
file with Czech-only letters (*ř*, *ě*, *ů*) and frequent Czech-only function words, and keep only clear
Slovak files. Inside Slovak speech, Czech words are counted and tagged so that frequent ones can be
taught for recognition.

### 2.2 What to build first

1. **Lemmatiser:** Stanza (Apache License 2.0 [V S17]) with its Slovak model trained on UD_Slovak-SNK
   (CC BY-SA 4.0 [V S18]); check lemmas against the SNK's morphological annotation [I]. **Effort:**
   2–3 days [I].
2. **First list** from OpenSubtitles after the Czech filter, then add pool captions and re-rank; SNK
   spoken data as a check. **Effort:** 2 days [I].
3. **Spoken-form table:** for the top 200 lemmas, the colloquial forms the A1 concept
   `high-frequency-spoken-forms` teaches (*hej*, *no*, *jj*, *čau*), checked by reviewers from west and
   east. **Effort:** 2 days of reviewer time [I].
4. **Hand lists pinned:** numbers with their noun forms and the forms for men, pronouns and short words,
   particles (*no*, *však*, *teda*, *fakt*, *proste*, *veď*), greetings and thanks.

### 2.3 Engine notes (Latin script; no script track)

- **Tokeniser and lemmatiser:** Stanza Slovak (above); *sa*, *si*, *som* and *by* are separate tokens
  and lemmas.
- **Normalisation for grading:** Unicode NFC (decomposed accents from some keyboards composed); the
  diacritic rule in §1; *dz*, *dž* and *ch* are two characters each but one letter for sorting and
  spelling aloud; accept spoken forms in speech transcripts, not in written answers.
- **Input:** a key row with *á ä č ď é í ĺ ľ ň ó ô ŕ š ť ú ý ž* in answer fields; tiles at A1 for
  short-word order and case endings.
- **Czech-drift check** on every generated text: flag *ř*, *ě*, *ů*, Czech-only words from a reviewed
  list (for example the Czech forms of "also", "still", "now", "which"), and Czech verb endings. Flagged
  text is regenerated, not shown [I].
- **Rhythmic-law check:** flag generated forms with two long syllables in a row outside the listed
  exceptions; a cheap test that catches invented endings [I].

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S19]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S19] | Level | Notes |
|---|---|---|---|---|
| Learner | Learn Slovak with Stories (`@LearnSlovakwithStories`) | 28.4K | A1–B1 | Graded stories |
| Learner | Slovak Girl (`@SlovakGirlTami`), Joyful Slovak (`@joyfulslovak`) | 8.38K, 6.9K | A1–B1 | |
| Learner | Talkie Slovak (`@Talkie-Slovak`), Slovak For Beginners (`@slovakforbeginners9812`), Learn Slovak with Filip (`@LearnSlovak`) | 1.63K, 1.51K, 1.2K | A1–A2 | Small; check activity |
| Children | Rozprávky pre malé Pastelky (`@RozpravkypremalePastelky`), Stories for my children (`@ROZPRÁVKYPREMOJEDETI-c8d`), Pavol Dobšinský (`@PavolDobsinskyRozpravky`), LUNA audio fairy tales (`@LUNAslovenskeaudiorozpravky`) | 12.8K, 13.2K, 6.32K, 2.89K | A2 | Slovak fairy tales and audio stories; check rights |
| Children | Prasiatko Peppa SK (`@prasiatkopeppask6184`) | 6.29K | A1–A2 | Not labelled official; check rights before use |
| Commercial TV | Televízia Markíza (`@TeleviziaMarkiza`), Televízia JOJ (`@TVJOJofficial`) | 1.84M, 1.42M | B1–C1 | News, entertainment, series clips |
| News TV | Televízia ta3 (`@televiziata3788`) | 101K | B1–C1 | 24-hour news channel |
| Public broadcaster | STVR – Diskusie a politika (`@STVR-Diskusieapolitika`) | 4.33K | B2–C1 | STVR's main YouTube channel was not found in today's search; check stvr.sk |
| News portals | Aktuality.sk (`@Aktuality_sk`), SME (`@SMEvideo`), Denník N (`@DenniknSk`) | 199K, 136K, 113K | B1–C1 | Explainers, interviews, podcasts |
| Creators | GoGoManTV (`@GoGoManTV`) | 1.77M | B1–B2 | Large creator with a young audience; filter topics [I] |
| Talk and comedy | Sajfa (`@Sajfa`), Silné reči stand-up (`@silnereci`) | 191K, 160K | B2–C1 | Talk show and stand-up; check language per episode (some guests are Czech) |
| Talk and comedy | Temné Kecy (`@temnekecy8368`), Fiki Unchained (`@fikiunchained`) | 69.9K, 57.2K | C1 | Dark humour; filter strictly |
| Podcasts | ODznova (`@ODznova`) | 107K | B2–C1 | Confirm format before allowlisting |
| Radio | Fun Rádio (`@FunRadioSlovakia`) | 72.7K | B1–B2 | Radio shows |
| Sport | Šport.sk (`@Sport_sk`), Slovenský futbalový zväz (`@sfzofficial`), JOJ Šport (`@JOJŠPORT`) | 15.3K, 10K, 2.36K | B1–B2 | Ice hockey and football news [I for hockey coverage] |

**Gaps:** STVR's main YouTube presence and a Slovak slow-news format for A2–B1 were not found today
[V S19]; Okiri's own `social-news` items fill the second. Czech channels rank high in Slovak searches;
tag them Czech, never Slovak.

### 3.2 Radio and TV

- **Public:** STVR (Slovenská televízia a rozhlas), the public broadcaster that replaced RTVS in 2024 [I
  for the date], at https://www.stvr.sk with news at https://spravy.stvr.sk [V S20]; TV channels
  Jednotka, Dvojka and :24, radio Rádio Slovensko, Rádio Regina and others [I].
- **Commercial TV:** Markíza, JOJ (news at https://www.noviny.sk [V S20]), TA3 https://www.ta3.com
  [V S20]; Markíza's news site tvnoviny.sk returned 403 behind a bot check [V S20].
- **Radio:** Rádio Expres https://www.expres.sk, Fun Rádio https://www.funradio.sk, Europa 2
  https://www.europa2.sk [V S20].
- Series and films learners seek out [I]: Markíza and JOJ series, Slovak films with official clips
  only, and fairy-tale films shown every Christmas (often Czech-Slovak co-productions; tag language).

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S20] unless noted:
- **Public and agency:** STVR Správy https://spravy.stvr.sk; TASR https://www.tasr.sk.
- **National portals and press:** Aktuality.sk https://www.aktuality.sk, Pravda https://www.pravda.sk,
  Hospodárske noviny https://hnonline.sk, Noviny.sk (JOJ) https://www.noviny.sk, TA3
  https://www.ta3.com, Postoj https://www.postoj.sk (conservative daily), Topky https://www.topky.sk.
  SME https://www.sme.sk and Denník N https://dennikn.sk returned 403 behind bot checks [V S20]; both
  are major outlets [I]; check by hand.
- **Youth and business:** Refresher https://refresher.sk, Startitup https://www.startitup.sk.
- **Tabloids** (Nový Čas https://www.cas.sk returned 403 [V S20]) and partisan outlets: B2+ only, with
  careful topic filtering; the trust ranking is set by native reviewers.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets; this
list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Channels found today [V S19]: ELÁN (610K, plus ELÁNrock 84.7K), Majk Spirit (389K, rap), Horkýže Slíže
(153K, punk-rock), Desmod (71.4K), Separ (41.8K, topic channel, rap). Also to curate [I]: Kristína,
Peter Nagy, Richard Müller, Miroslav Žbirka (who also sang in Czech), Tublatanka, Mária Čírová, Rytmus,
and folk music, including the *fujara* and the music of Terchová, both on UNESCO's intangible heritage
lists [I]. Many Slovak listeners also stream Czech music; the music card needs Slovak lyrics and tags
Czech songs as Czech.

Rap lyrics are often explicit; filter like any lyrics, C1 for slang-heavy songs *(judgement)*.

Embed official uploads only; two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Denník N, SME and Aktuality.sk news and interview podcasts (channels above) [V S19 for the channels; I
  for the podcast titles].
- Talk formats such as Sajfa and ODznova on YouTube [V S19].
- STVR radio programmes as podcasts [I].

### 3.6 Marketing fit

- **No Duolingo course** for Slovak from any language [V S12]: a clear gap for the feed-first pitch.
- **Diaspora and heritage learners** in Czechia, the UK, Ireland, Germany, Austria and the US (with a
  long Slovak-American history), and partners and children of Slovaks [I].
- **People working in Slovakia** (car industry, shared-services centres in Bratislava and Košice) and
  students [I].
- Hooks: vowel length that changes meaning, the rhythmic law, "you understand Czech for free", ice
  hockey moments, the many uses of *prosím*. Keep them affectionate and accurate (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe** (Slovak "Excellent", ≤ 5% WER in the published Scribe v2 table). 3. **Deepgram Nova-3** `sk` (Nova-2 `sk` as a fallback). 4. **Own:** a fine-tune only if the bake-off justifies it | YT [I]. Scribe [V S1]. Deepgram [V S3] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `slk_Latn` (219.6 h, CER 4.5, Apache-2.0). **MMS-1b-all** adapter `slk` (CC BY-NC, pre-commercial) | [V S6], [V S7] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 multilingual**, which lists Slovak [V S3]; if it returns per-word language tags for `sk`, set `sk: "liveTagged"`; (b) **Deepgram Nova-3 `sk`** monolingual as `liveTarget`; (c) **Scribe Live** multilingual mode. Plus LLM span detection after the session, as every tier | [V S3]; per-word tags to test [I] |
| **ElevenLabs Agents** | `sk` not in the tested list; Flash v2.5 supports Slovak, so acceptance is likely. Create a test agent before relying on it | [V S8], [V S2]; acceptance [I] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live). Library voices labelled `sk-standard` (for example Simona, Juraj, Tomáš, Daniel, Mia, Suzie), `sk-central` (Dušan, Liam, Róbert Nemec), `sk-western` (Ivana, Tibor, Brian) and `sk-eastern` (Martin slovak): standard voices for teaching, regional ones for C1 listening. **Warning:** some `sk` voices describe themselves as multi-Slavic or English-accented (Jaro, George); a native reviewer hears every voice before use. 2. **Azure** Viktória and Lukáš. 3. **No MMS-TTS** for Slovak: pronunciation references come from ElevenLabs or Azure | [V S2], [V S9, read-only search, no credits], [V S5], [V S7] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual (Apache-2.0) as the commercial replacement. Scored: vowel length, *ď ť ň*, *ch*, syllabic *r* and *l*, first-syllable stress. Feedback only: *ľ* against *l*, *ä* against *e*, intonation, regional variants. Azure pronunciation assessment does not cover `sk-SK` | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; DeepL (lists Slovak [V S21]) and Google Translate [I] as cross-checks | |

**Bake-off (LX-2), before launch:** 40 real clips (west, centre, east; vlogs, news, talk, one stand-up),
40 Common Voice `sk` sentences, 50 learner lines; systems: YT captions, Scribe, Deepgram Nova-3 (`sk`
and multilingual), Omnilingual, MMS. Score WER and CER, the length-mark error rate separately (*á* typed
as *a* changes words) [I], and the share of Czech forms inserted into Slovak speech [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4), with a Slovak-specific audit.
Slovak is an EU official language with good machine translation (DeepL lists it [V S21]) [I]; it was not
scored in `language-expansion.md`. If the Czech-drift audit below fails on more than 2% of shared items
in the launch window, move Slovak to tier 2 (frontier writer with native few-shots) *(judgement)*.

**Known failure modes** [I], checked by the automated audits:
- **Czech drift:** Czech letters, words and endings in Slovak text. The check in §2.3;
- **length errors and rhythmic-law violations** in invented or rare forms;
- **missing diacritics**, especially *ä*, *ô* and *ľ*;
- **wrong case after prepositions and numbers**, and the plural for men used for mixed groups wrongly;
- **written-register Slovak in dialogue** where speech uses particles and simpler syntax: a register rule
  per level in the generation prompt;
- English calques; stiff *vy* where *ty* is natural.

Kiri's Slovak persona: *ty* with the learner (as most creators do [I]), friendly and lightly ironic, *vy*
for in-character scenes with officials, shops and older people. Scenes are set in Bratislava, Košice,
Žilina, Banská Bystrica and the Tatras. A native reviewer samples generated content during the launch
window as a quality step, not a beta label.

**Translation:** DeepL lists Slovak [V S21]; Google Translate supports it [I]; use both as cross-checks.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Czechs and Slovaks.** The relationship is close and mostly affectionate; the 1993 peaceful split is
  history, not a wound for most [I]. Okiri never presents Slovak as "Czech with a different accent" and
  labels each language correctly.
- **The Second World War.** The wartime Slovak State, its leaders and the deportation of Slovakia's Jews
  are painful and politically live [I]. Never auto-published (`social-checks` never-auto list).
- **Hungarians in Slovakia.** The Hungarian-speaking minority in the south, bilingual place names and
  Slovak–Hungarian history are sensitive [I]. Neutral treatment; never auto-published.
- **Roma communities.** Never use slurs or stereotypes, never present settlements as spectacle; items
  touching Roma communities are never auto-published.
- **Current politics** are polarised, including the change of the public broadcaster and the 2024
  attack on the prime minister [I]; the 2018 murder of the journalist Ján Kuciak and his fiancée
  Martina Kušnírová remains sensitive [I]. Balanced outlets; never auto-published.
- **Regional humour.** Jokes about eastern Slovaks and their dialects are common in comedy [I]; Okiri
  does not make them itself and tags such clips C1.
- **Positive hooks:** ice hockey, the Tatras, folk culture, food (*bryndzové halušky*), the many uses of
  *prosím*.

**Community partners:** JÚĽŠ SAV and the Slovak National Corpus as data sources [V S13, S14]; the
Comenius University Centre for Continuing Education, which runs courses of Slovak for foreigners [site V
S22; courses I]; Studia Academica Slovaca, the university's summer school of Slovak [I]; Slovake.eu, a
free online course [V S22]; Slovak diaspora associations [I].

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Czech drift** in generated text, TTS voices or captions | Slovaks notice at once | §2.3 check on every text; reviewer-approved voice list (§4); drift metric in the bake-off |
| **Grammar wall at A2** (full cases, animacy and aspect) [I] | Drop-off after the first month | Cases in chunks at A1; tiles; clips chosen for repeated patterns |
| **Length and diacritic errors** in captions, generation or input | Visible errors; some change meaning | Length-mark error rate in the bake-off; rhythmic-law check; gentle prompts in grading |
| **Czech content in the Slovak feed** | Learners confused about which language they hear | Language tag per clip; Czech only from C1 in the feed, labelled |
| **Sensitive topics** (WWII, minorities, Roma, current politics) | Trust risk | Never-auto list; respectful wording reviewed by natives |
| **Licences:** OpenSubtitles has no formal licence; the SNK is free for research only; MMS is CC BY-NC | Legal exposure | Counts only, server-side; ask JÚĽŠ for commercial terms; Omnilingual for commercial release |
| **No MMS-TTS voice** for reference audio | Pronunciation card needs a vendor voice | ElevenLabs or Azure references (§4) |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:** native reviewers from west and east; the spoken frequency
list and spoken-form table; bake-off results and the `sk` recogniser entry; an Agents test; the
allowlists and the reviewed voice list; few-shots and the Czech-drift and rhythmic-law checks; the
pronunciation card; authored content for 204 concepts; store listing, marketing copy and the Slovak
social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit three native reviewers** (west, east, one teacher of Slovak as a foreign language). Verify the map's forms and judgement calls 1–7 | 4–6 days reviewer time | — |
| 2 | **Add `sk` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, Slovak key row, NFC normalisation and typed-answer rules | 1 day | — |
| 3 | **Channel and news allowlist** from §3, reviewed; tag level band and region; tag Czech channels as Czech | 2 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction with diacritic restoration and the Czech-drift check | 1–2 days (shared infrastructure) | 2 |
| 5 | **Lemmatiser and frequency list** (Stanza Slovak, Czech filter, OpenSubtitles, pool, SNK check), spoken-form table; ask JÚĽŠ about commercial use | 5–7 days | 3, 4 |
| 6 | **LX-2 bake-off** → set `speak.routing.recognisers.sk`; test ElevenLabs Agents with `sk` | 2–3 days | 4 |
| 7 | **LLM setup:** few-shots, register rules per level, Czech-drift, diacritic and rhythmic-law checks | 2–3 days | 1, 5 |
| 8 | **Grader rules:** diacritics and length, *l*/*ľ* and *e*/*ä* leniency in speech, Czech forms answered with "in Slovak we say", short-word order matchers | 3–4 days | 5 |
| 9 | **Concept bundle and content:** load 204 rows; author A1–B1 first (135 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Slovak persona, a reviewed `sk-standard` voice, scenarios set across Slovakia | 2–3 days | 6, 7 |
| 11 | **Pronunciation card:** MMS scoring with Omnilingual fallback; reference audio from ElevenLabs v4 or Azure (no MMS-TTS) | 4–5 days | 5 |
| 12 | **Marketing:** Slovak accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 13 | **Launch audit:** native review of a sample from every content type, from west and east | 2 days | all |

**Rough total:** about 46–65 working days across parallel tracks [I]. Steps 4, 6 and 11 share most of
their infrastructure with the other Latin-script launch languages; the Czech-drift check and the Czech
filter are shared with the Czech course (`docs/languages/cs.md`, when present) in reverse.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Slovak `slk` in "Excellent (≤ 5% WER)" for Scribe v2): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Slovak in Eleven v4, v4 Turbo, v3, v3 Conversational, Multilingual v2 and Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Slovak `sk` in Nova-3 monolingual, in the Nova-3 multilingual set and in Nova-2): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: `sk-SK` speech to text; TTS `sk-SK-ViktoriaNeural`, `sk-SK-LukasNeural`; pronunciation-assessment list (33 locales) without `sk-SK` (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`slk_Latn` 219.6 h, CER 4.5): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; language ids: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `slk`; file list read today from a copy fetched in this session's scratch folder after a 429 on re-fetch): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (Slovak: ASR and LID, no TTS): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `sk` neither in `agentLanguages` nor in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `sk`, professional voices; read-only, no credits) |
| S12 | Duolingo course list API (313 courses; no Slovak course): https://www.duolingo.com/api/1/courses/list |
| S13 | Slovenský národný korpus, corpora page (prim-11.0, over 1.85 billion tokens, created 26 February 2025, released 11 April 2025, free for research after registration; frequency lists; the Slovak spoken corpus; ERRKORP): https://korpus.sk/korpusy-a-databazy/korpusy-snk/ |
| S14 | JÚĽŠ SAV https://www.juls.savba.sk and its dictionary portal https://slovnik.juls.savba.sk (reachable; contents not read) |
| S15 | Common Voice language stats (`sk`: 57 validated hours, 274 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S16 | Slovak Wikipedia site statistics (262,801 articles): https://sk.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics |
| S17 | PyPI metadata for `stanza` 1.15.1 (Apache License 2.0): https://pypi.org/pypi/stanza/json |
| S18 | UD_Slovak-SNK (CC BY-SA 4.0): https://universaldependencies.org/treebanks/sk_snk/index.html |
| S19 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S20 | News and broadcaster sites fetched by script for HTTP status and title: stvr.sk, spravy.stvr.sk, aktuality.sk, sme.sk (403), dennikn.sk (403), pravda.sk, hnonline.sk, tvnoviny.sk (403), noviny.sk, ta3.com, tasr.sk, startitup.sk, refresher.sk, postoj.sk, topky.sk, cas.sk (403), expres.sk, funradio.sk, europa2.sk; rtvs.sk redirects to stvr.sk |
| S21 | DeepL supported languages (Slovak `SK`, translation): https://developers.deepl.com/docs/getting-started/supported-languages |
| S22 | Comenius University Centre for Continuing Education https://cdv.uniba.sk and Slovake.eu https://slovake.eu (reachable) |
| — | Repository: `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md` §1, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/sk.md`, `docs/curriculum/cs.md` (sibling map), `docs/languages/ro.md` (format) |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent. Nothing in
the repository changed except this file and `docs/curriculum/sk.md`.
