# Croatian (`hr`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/hr.md` (211 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Croatian launches at **full launch level**, with no beta label
and content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more launch
languages" and "The full launch list"). Standard Croatian is taught. This brief takes that as given
and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Croatian is well served by vendors, has strong open speech data, and has no Duolingo course.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions, then ElevenLabs Scribe, which puts Croatian (`hrv`) in its
  "Excellent" bucket (≤ 5% WER) [V S1]; Deepgram Nova-3 `hr` [V S3].
- **Live ASR:** Deepgram Nova-3 lists Croatian both as a monolingual model and in its multilingual
  set [V S3]; Scribe Live multilingual mode [V-doc: `launch-languages.md` §2.5].
- **TTS:** ElevenLabs Eleven v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Croatian [V S2],
  with many library voices labelled `hr-standard` and `hr-zagreb` [V S9]; Azure
  `hr-HR-GabrijelaNeural` and `hr-HR-SreckoNeural` [V S5]. **MMS-TTS has no Croatian voice** [V S7].
- **Agents:** `hr` is **not** in Okiri's tested `agentLanguages` list [V S8]; ElevenLabs Flash v2.5
  supports Croatian, so Agents probably accept it [I]. Test before relying on it.
- **Pronunciation assessment:** Azure's list does **not** include `hr-HR` [V S5]. The owner chose
  MMS-based scoring for every language anyway.
- **Open ASR:** Omnilingual `hrv_Latn`, 505.0 training hours, CER 2.4 [V S6]; MMS adapter `hrv` [V S7];
  CLASSLA's wav2vec2 and Whisper fine-tunes trained on Croatian parliamentary and dialect speech
  [V S10]; **ParlaSpeech-HR 2.0, 3,061 hours of aligned Croatian speech, CC BY-SA 4.0** [V S11].

**Demand.** Duolingo's course list has no Croatian course from any language [V S12]. The diaspora
(Germany, Austria, Australia, the Americas), partners of Croatians, people moving to Croatia and
regular visitors are the audience [I].

**The real work is grammar, the neighbour question and regional speech, not tooling.** Croatian has
seven cases with an everyday vocative, aspect pairs and clitics fixed in second place [I]. The map
front-loads cases as chunks and teaches the spoken forms natives use. Croatian, Bosnian, Montenegrin
and Serbian are mutually intelligible; Okiri teaches Croatian, recognises the others with respect and
must keep generated text from drifting into them (§5).

**What full launch still needs, in order** (§8):
1. Native reviewers: one from Zagreb or the north, one from Dalmatia, one with experience teaching
   Croatian as a foreign language.
2. A spoken frequency list from pool captions, OpenSubtitles and ParlaSpeech-HR, with a neighbour
   filter.
3. An `hr` entry in `speak.routing.recognisers` after a short bake-off on real clips.
4. Channel and news allowlists (§3), with voices checked for accent (§4).
5. Native-written few-shots and the neighbour-drift check in generation and grading.
6. The pronunciation card on MMS or Omnilingual, with reference audio from ElevenLabs or Azure.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Croatian (*hrvatski standardni jezik*), Štokavian-based and
  ijekavian, in its real spoken form. The Croatian Language Act (passed 26 January 2024) makes it the
  official language, names three equal dialect groups (Čakavian, Kajkavian, Štokavian, "ča-kaj-što")
  and states that the standard is built on Štokavian [V S13].
- **Script:** the Latin alphabet (*gajica*), the script of official use under the Act [V S13]; 30
  letters including *č, ć, dž, đ, lj, nj, š, ž* [I].
- **Orthography:** IHJJ's *Hrvatski pravopis* (2013, pravopis.hr) as the reference [I; site V S14].
  Where reference works differ (*neću* or *ne ću*, *pogreška* or *pogrješka*), both are accepted in
  grading and the form most current texts use is produced [I] (map judgement call 3).
- **Regional speech, recognised:** Zagreb speech with Kajkavian features, Dalmatian speech with
  ikavian forms, Istrian, Kvarner, island and Slavonian speech [I]; in the map from A1 (frequent spoken
  forms) to C1 (`dialect-pronunciation`, `dialect-awareness`).
- **The neighbouring standards.** Croatian, Bosnian, Montenegrin and Serbian share a Neo-Štokavian base
  and are largely mutually intelligible [I]; each is the standard of its own community. Okiri names the
  language "Croatian" everywhere, uses "Serbo-Croatian" only when describing history or linguistics,
  teaches Croatian forms, and recognises the others from C1 (`neighbouring-standards`) without ranking
  them. A learner's Serbian or Bosnian form gets "in Croatian we say ...", never "wrong" *(judgement)*.
  The 2017 *Declaration on the Common Language*, which argued for one polycentric language, is
  contested in Croatia [I]; Okiri takes no position on it.
- **Typed answers** (§2.3): answers without diacritics get a gentle prompt and are accepted only where
  the missing diacritic does not change the word; *č* typed for *ć* (and *dž* for *đ*) is accepted with
  a spelling note, because many natives merge them in speech [I].

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never shown
to learners, and ranks lemmas.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Croatian captions first, then YouTube automatic captions through Supadata, then Scribe) | What learners actually hear | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** once large enough; tag region per clip |
| 2 | **OpenSubtitles Croatian** (OPUS) | Scripted film and TV dialogue | Large [I] | No formal licence; counts only, server-side, as `vocabulary-frequency-plan.md` §1.1 | Main volume source at the start, after the neighbour filter |
| 3 | **ParlaSpeech-HR 2.0** (CLARIN.SI) | Spontaneous and semi-prepared parliamentary speech, word-aligned | 3,061 h, 922,679 segments [V S11] | CC BY-SA 4.0 [V S11] | Spoken check on the ranking; also ASR test and fine-tune data |
| 4 | **Common Voice `hr`** | Read speech | 0 validated hours, 3 speakers, 1,781 sentences [V S15] | CC0 | Not usable yet; contribute prompts later |
| 5 | **hrWaC, CLASSLA web corpora, Croatian Wikipedia** (237,154 articles [V S16]) | Written register | Large | Per source (Wikipedia CC BY-SA 4.0) [I for corpora] | Reading-difficulty profile; never the ranking source |

**Neighbour filter** *(judgement)*: OpenSubtitles files labelled Croatian sometimes hold Serbian or
Bosnian text, and the reverse [I]. Score each file with marker forms (*tko*/*ko*, *kruh*/*hleb*,
*tisuća*/*hiljada*, ijekavian against ekavian forms, Croatian month names, *da li* ratio) and keep only
files with a clear Croatian score. Pool clips from Bosnia and Herzegovina and Serbia are tagged with
their own language and never counted for the Croatian list.

### 2.2 What to build first

1. **Lemmatiser:** CLASSLA-Stanza, built for South Slavic, with standard and non-standard Croatian
   models (licence to confirm; the package does not state one on PyPI [V S17]); UD_Croatian-SET
   (CC BY-SA 4.0 [V S18]) as its treebank. **Effort:** 2–3 days [I].
2. **First list** from OpenSubtitles after the neighbour filter, then add pool captions and re-rank;
   ParlaSpeech-HR as a spoken check. **Effort:** 2 days [I].
3. **Spoken-form table:** for the top 200 lemmas, the colloquial forms the A1 concept
   `high-frequency-spoken-forms` teaches (*jel*, *oćeš*, *di*, *fala*), checked by native reviewers from
   north and south. **Effort:** 2 days of reviewer time [I].
4. **Hand lists pinned:** numbers with their noun forms, pronouns and clitics, particles (*evo*, *eto*,
   *ajde*, *daj*, *ma*, *baš*, *pa*), greetings and thanks.

### 2.3 Engine notes (Latin script; no script track)

- **Tokeniser and lemmatiser:** CLASSLA-Stanza (above); clitics are separate tokens and lemmas.
- **Normalisation for grading:** Unicode NFKC, which also turns the rare single-character *ǉ*, *ǌ* and
  *ǆ* (U+01C9, U+01CC, U+01C6) into two letters; accept the older ASCII *dj* for *đ*; the diacritic rule
  in §1; accept *neću* and *ne ću*; accept spoken forms in speech transcripts, not in written answers.
- **Input:** a *č ć dž đ š ž* key row in answer fields; tiles at A1 for clitic order and case endings.
- **Neighbour-drift check** on every generated text: flag ekavian forms, Serbian- or Bosnian-marked
  words from a reviewed list, *da* plus present after modal verbs, Cyrillic, and future forms written as
  one word (*radiću*). Flagged text is regenerated, not shown [I].

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S19]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S19] | Level | Notes |
|---|---|---|---|---|
| Learner | Croatian Experience with Sanda (`@CroatianExperiencewithSanda`) | 27.3K | A1–B1 | |
| Learner | Croatian101Lesson (`@Croatian101Lesson`), Let's Learn Croatian (`@LetsLearnCroatian`), Learn Croatian (`@learncroatian9135`) | 20.9K, 16.8K, 13.3K | A1–A2 | Explanations mostly in English; check activity |
| Learner | Croatian with Anamaria (`@CroatianwithAnamaria`), Learn Croatian with Jež (`@LearnCroatianwithJež`) | 4.59K, 3.2K | A1–B1 | Smaller |
| Children | Peppa Pig Hrvatska, official channel (`@PeppaPigHrvatskiSluzbeni`) | 524K | A1–A2 | Dubbed; clear speech |
| Children | Crtani Filmovi Hrvatska (`@Crtani_Filmovi_Hrvatska`) | 17.5K | A2 | Check rights before allowlisting |
| Public broadcaster | Hrvatska radiotelevizija (`@Hrvatskaradiotelevizija_HRT`), HRT vijesti (`@HRT_vijesti`) | 330K, 35.7K | B1–C1 | Many other HRT channels share the name; use these |
| Public, education | Explora HRT (`@ExploraHRT`), Psihologija HRT (`@PsihologijaHRT`), Radio#matura HRT (`@RadiomaturaHRT`) | 18.7K, 10.4K, 5.3K | B1–B2 | Science, psychology, school-exam explainers |
| Commercial TV | NOVA TV (`@NOVATVHRV`), RTL (`@hrRTL`) | 688K, 344K | B1–C1 | Entertainment, news, series clips |
| News portals | 24sata (`@24sata`), Večernji TV (`@vecernji`), Index Video (`@index_hr`), Jutarnji list (`@jutarnjilist434`), Telegram.hr (`@TelegramhrVideo`), N1 Hrvatska (`@N1_Hrvatska`) | 393K, 119K, 94.3K, 83.8K, 18.5K, 15.4K | B1–C1 | The regional N1 channel (`@N1infoTV`, 682K) is mainly Serbian; do not tag it Croatian [I] |
| Talk and podcasts | Podcast Inkubator (`@PodcastInkubator`) | 437K | B2–C1 | Long conversations; check topics per episode |
| Talk | Tribina (`@Tribina_HR`), Mic Drop (`@MicDropPod`) | 49.5K, 16.5K | B2–C1 | Confirm language and content before allowlisting |
| Eurovision and music shows | Dora, HRT (`@HRTDora`) | 67K | B1–B2 | National song contest |
| Stand-up | Saša Turković (`@sasaturkovic`), Ivica Lazaneo (`@IvicaLazaneo`) | 6.58K, 5.8K | C1 | Small; Croatian stand-up on YouTube is thin |
| Sport | Hrvatski nogometni savez (`@hns.family`) | 42.8K | B1–B2 | National football federation |

**Gaps:** no Croatian slow-news format for A2–B1 was found [I], and large creator channels in Croatian
are fewer than in Serbian [I]; Okiri's own `social-news` items and HRT's education channels fill the
gap. Several channels share names with unofficial copies; confirm handles on the broadcasters' sites.

### 3.2 Radio and TV

- **Public:** HRT (TV channels HRT 1–4) and Hrvatski radio (HR1, HR2, HR3 and regional stations), at
  https://www.hrt.hr and https://radio.hrt.hr [V S20].
- **Commercial TV:** Nova TV (news site dnevnik.hr returned 403 behind a bot check today [V S20]), RTL
  Hrvatska https://www.rtl.hr [V S20], N1 Hrvatska https://n1info.hr [V S20].
- **Radio:** Otvoreni radio https://www.otvoreni.hr [V S20]; Antena Zagreb and regional stations [I].
  narodni.hr redirected today to a regional streaming aggregator [V S20]; check before listing.
- Series and films learners seek out [I]: HRT and Nova TV dramas, the comedy *Bitange i princeze*
  (Interfilm, `@InterfilmZagrebHR`, 32.6K [V S19]), and Croatian films with official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S20] unless noted:
- **Public:** HRT Vijesti https://vijesti.hrt.hr.
- **National portals and press:** Index.hr https://www.index.hr, Jutarnji list https://www.jutarnji.hr,
  Večernji list https://www.vecernji.hr, 24sata https://www.24sata.hr, tportal https://www.tportal.hr,
  Net.hr https://net.hr, Telegram https://www.telegram.hr, N1 https://n1info.hr, RTL https://www.rtl.hr.
- **Regional press:** Novi list (Rijeka) https://www.novilist.hr, Glas Slavonije (Osijek)
  https://www.glas-slavonije.hr; Slobodna Dalmacija (Split) returned 403 behind a bot check [V S20].
- **Agency:** HINA https://www.hina.hr returned 403 behind a bot check [V S20]; check by hand.
- **Fact-checking:** Faktograf https://faktograf.hr.
- **International:** Radio Slobodna Evropa https://www.slobodnaevropa.org serves Bosnia and
  Herzegovina, Serbia and Montenegro in their own standards [V S20 for the site; I for scope]; use for
  C1 neighbour-standard listening only, labelled with the language of each item.
- **Tabloid and partisan outlets:** B2+ only, with careful topic filtering; the trust ranking is set by
  native reviewers.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets; this
list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Croatian pop, rock and Dalmatian music are strong [I]. Channels found today [V S19]: Severina (815K),
Jelena Rozga (332K), Oliver Dragojević official (125K), Vojko V (92K, rap from Split), Klapa (68K),
Prljavo kazalište (58.8K), Parni Valjak (48.3K), Mia Dimšić (45.4K), Grše (43K, topic channel),
Gibonni (25.9K, topic channel). Also to curate [I]: Doris Dragović, Massimo, Tony Cetinski, Detour,
Let 3 (Eurovision 2023), and **klapa** singing, the Dalmatian a cappella tradition on UNESCO's
intangible heritage list [I]. Baby Lasagna (Eurovision 2024) sang mainly in English [I]; the music card
needs Croatian lyrics.

Dialect matters in songs: klapa and much Dalmatian pop use ikavian and Čakavian forms, Zagreb songs may
use Kajkavian [I]. The music card tags dialect and level (C1 for dialect lyrics) *(judgement)*.

**Sensitive:** some popular performers and songs are tied to wartime nationalism or slogans that are
illegal or contested [I]. These are never auto-published and never used in marketing (§6).

Embed official uploads only; two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Podcast Inkubator and other talk formats on YouTube [V S19].
- HRT radio programmes as podcasts (radio.hrt.hr) [V S20 for the site; I for the podcast feeds].
- Learner podcasts (Croatian101Lesson and similar) for A1–A2 [V S19 for the channels].

### 3.6 Marketing fit

- **No Duolingo course** for Croatian from any language [V S12]: a clear gap for the feed-first pitch.
- **Diaspora and heritage learners** in Germany, Austria, Switzerland, Australia, Canada, the US, Chile
  and Argentina, and partners and children of Croatians [I]. Heritage learners want real speech,
  Dalmatian and Zagreb voices and music.
- **People moving to Croatia** (work, study, remote workers) and regular visitors to the coast [I].
- Hooks: the vocative ("why did my name change?"), seven cases explained with café orders, Dalmatian
  versus Zagreb words, football and water polo moments, klapa. Keep them affectionate and accurate (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe** (Croatian "Excellent", ≤ 5% WER in the published Scribe v2 table). 3. **Deepgram Nova-3** `hr`. 4. **Own:** CLASSLA `wav2vec2-xls-r-parlaspeech-hr` (licence not stated on the model; confirm) or a Whisper fine-tune on ParlaSpeech-HR (CC BY-SA data) only if the bake-off justifies it | YT [I]. Scribe [V S1]. Deepgram [V S3]. CLASSLA [V S10] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `hrv_Latn` (505.0 h, CER 2.4, Apache-2.0). **MMS-1b-all** adapter `hrv` (CC BY-NC, pre-commercial). CLASSLA `whisper-large-v3-mici-princ` (CC BY-SA 4.0), trained on a Čakavian reading, for dialect tests | [V S6], [V S7], [V S10] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 multilingual**, which lists Croatian [V S3]; if it returns per-word language tags for `hr`, set `hr: "liveTagged"`; (b) **Deepgram Nova-3 `hr`** monolingual as `liveTarget`; (c) **Scribe Live** multilingual mode. Plus LLM span detection after the session, as every tier | [V S3]; per-word tags to test [I] |
| **ElevenLabs Agents** | `hr` not in the tested list; Flash v2.5 supports Croatian, so acceptance is likely. Create a test agent before relying on it | [V S8], [V S2]; acceptance [I] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live). Library voices labelled `hr-standard` (for example Dominik, Ivan, Sara, Mila, Branimir, Luka, Nina, Martin) and `hr-zagreb` (Karlo, Fran). **Warning:** some voices labelled `hr` describe themselves as Serbian (Ana SRB, Ida) or as pan-regional; a native reviewer must hear every voice before use. 2. **Azure** Gabrijela and Srećko. 3. **No MMS-TTS** for Croatian: pronunciation references come from ElevenLabs or Azure | [V S2], [V S9, read-only search, no credits], [V S5], [V S7] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual (Apache-2.0) as the commercial replacement. Scored: syllabic *r*, *lj* and *nj*, *š* and *ž*, stress on known words. Feedback only: *č*/*ć* and *dž*/*đ*, pitch accent, intonation, regional variants. Azure pronunciation assessment does not cover `hr-HR` | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; DeepL (lists Croatian [V S21]) and Google Translate [I] as cross-checks | |

**Bake-off (LX-2), before launch:** 40 real clips (Zagreb, Dalmatia, Slavonia, Istria; vlogs, news, talk,
one comedy), 40 ParlaSpeech-HR segments, 50 learner lines; systems: YT captions, Scribe, Deepgram
Nova-3 (`hr` and multilingual), Omnilingual, MMS, a CLASSLA model. Score WER and CER, diacritic error
rate separately (a system that drops *č*, *ć* and *đ* looks fine after normalisation but produces
unusable captions) [I], and the share of ekavian or Serbian forms inserted into Croatian speech
(neighbour drift in ASR) [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4), with a Croatian-specific audit.
Croatian is an EU official language with good machine translation (DeepL lists it [V S21]) [I]; it was
not scored in `language-expansion.md`. If the neighbour-drift audit below fails on more than 2% of
shared items in the launch window, move Croatian to tier 2 (frontier writer with native few-shots)
*(judgement)*.

**Known failure modes** [I], checked by the automated audits:
- **neighbour drift:** Serbian or Bosnian words (*hleb*, *hiljada*, *voz*, *nedelja* for week), ekavian
  forms, *da* plus present after modal verbs, Latin month names, future forms written as one word. The
  check in §2.3;
- **missing diacritics** in generated text;
- **wrong case after prepositions and numbers**, and clitics out of second place;
- **written-register Croatian in dialogue** where speech uses the perfect, *jel* and particles: a
  register rule per level in the generation prompt;
- English calques in idioms; stiff *Vi* where *ti* is natural.

Kiri's Croatian persona: *ti* with the learner (as most creators do [I]), warm and dry-humoured, *Vi*
for in-character scenes with officials, shops and older people. Scenes are set in Zagreb, Split,
Rijeka, Osijek and on the islands. A native reviewer samples generated content during the launch window
as a quality step, not a beta label.

**Translation:** DeepL lists Croatian [V S21]; Google Translate supports it [I]; use both as
cross-checks.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **The neighbours and the 1990s.** The Homeland War (*Domovinski rat*, 1991–1995), the break-up of
  Yugoslavia, and relations with Serbia and with Bosnia and Herzegovina are painful and politically
  live. Okiri never auto-publishes items on the war, war crimes, borders, refugees or minority politics
  (`social-checks` never-auto list), and never jokes about them.
- **The Second World War.** The NDH regime, Jasenovac and the partisans are sensitive; so are wartime
  slogans and symbols that are contested or illegal in public use. Never auto-published; never in
  marketing; songs and performers associated with them are not used.
- **The language question** (§1): Okiri names the language Croatian, treats the neighbouring standards
  respectfully, and does not take sides on "one language or four".
- **Minorities.** The Serb minority, Bosniaks, Roma, Italians in Istria and Hungarians in Slavonia are
  part of Croatia [I]; no stereotypes, never auto-published.
- **Regional humour and football.** Zagreb–Split rivalry and Dinamo–Hajduk fan culture are common in
  comedy [I]; Okiri does not make such jokes itself and avoids fan chants. National-team success
  (football, water polo, handball) is a positive hook.
- **Religion, the Catholic Church, LGBTQ politics and current party politics:** balanced outlets, never
  auto-published.
- **Tourism stereotypes** (only beaches and *Game of Thrones* locations): Okiri shows the continent,
  the cities and everyday life too.

**Community partners:** Croaticum at the University of Zagreb [V S22]; the Zagreb School of Slavic
Studies (*Zagrebačka slavistička škola*) [V S22]; diaspora schools and the Croatian Heritage Foundation
(*Hrvatska matica iseljenika*) [I]; CLARIN.SI and the CLASSLA team as data sources, not endorsers; IHJJ
for norm questions.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Neighbour drift** in generated text, TTS voices or captions | Croatians notice at once; trust risk on a sensitive topic | §2.3 check on every text; reviewer-approved voice list (§4); drift metric in the bake-off |
| **Grammar wall at A2** (full cases plus aspect) [I] | Drop-off after the first month | Cases in chunks at A1; tiles; clips chosen for repeated patterns |
| **Diacritic errors** (*č*/*ć*, *đ*) in captions, generation or input | Visible errors | Diacritic error rate in the bake-off; normalisation and lenient *č*/*ć* grading (§1) |
| **Thin Croatian creator content** on YouTube compared with broadcasters [I] | Feed feels like TV | Podcasts, HRT education channels, music, Okiri's own social items |
| **Sensitive topics** (war, WWII, minorities, the language question) | Trust and legal risk | Never-auto list; respectful wording reviewed by natives |
| **Licences:** OpenSubtitles has no formal licence; CLASSLA-Stanza and the CLASSLA wav2vec2 model do not state one where read today; ParlaSpeech-HR is share-alike; MMS is CC BY-NC | Legal exposure | Counts only, server-side; confirm CLASSLA terms; attribution for CC BY-SA; Omnilingual for commercial release |
| **No MMS-TTS voice** for reference audio | Pronunciation card needs a vendor voice | ElevenLabs or Azure references (§4) |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:** native reviewers from north and south; the spoken
frequency list and spoken-form table; bake-off results and the `hr` recogniser entry; an Agents test;
the allowlists and the reviewed voice list; few-shots and the neighbour-drift check; the pronunciation
card; authored content for 211 concepts; store listing, marketing copy and the Croatian social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit three native reviewers** (Zagreb or north, Dalmatia, one teacher of Croatian as a foreign language). Verify the map's forms and judgement calls 1–7 | 4–6 days reviewer time | — |
| 2 | **Add `hr` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, *č ć dž đ š ž* key row, NFKC normalisation and typed-answer rules | 1 day | — |
| 3 | **Channel and news allowlist** from §3, reviewed; tag level band and region; tag neighbour-language channels as their own language | 2 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction with diacritic restoration and the neighbour-drift check | 1–2 days (shared infrastructure) | 2 |
| 5 | **Lemmatiser and frequency list** (CLASSLA-Stanza, neighbour filter, OpenSubtitles, pool, ParlaSpeech-HR check), spoken-form table | 5–7 days | 3, 4 |
| 6 | **LX-2 bake-off** → set `speak.routing.recognisers.hr`; test ElevenLabs Agents with `hr` | 2–3 days | 4 |
| 7 | **LLM setup:** few-shots, register rules per level, neighbour-drift and diacritic checks | 2–3 days | 1, 5 |
| 8 | **Grader rules:** diacritics, *č*/*ć* leniency, *neću*/*ne ću*, neighbour forms answered with "in Croatian we say", clitic-order matchers | 3–4 days | 5 |
| 9 | **Concept bundle and content:** load 211 rows; author A1–B1 first (139 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Croatian persona, a reviewed `hr-standard` voice, scenarios set across Croatia | 2–3 days | 6, 7 |
| 11 | **Pronunciation card:** MMS scoring with Omnilingual fallback; reference audio from ElevenLabs v4 or Azure (no MMS-TTS) | 4–5 days | 5 |
| 12 | **Marketing:** Croatian accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 13 | **Launch audit:** native review of a sample from every content type, from north and south | 2 days | all |

**Rough total:** about 46–65 working days across parallel tracks [I]. Steps 4, 6 and 11 share most of
their infrastructure with the other Latin-script launch languages; the neighbour-drift check can be
reused for any Bosnian, Montenegrin or Serbian course later.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Croatian `hrv` in "Excellent (≤ 5% WER)" for Scribe v2): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Croatian in Eleven v4, v4 Turbo, v3, v3 Conversational, Multilingual v2 and Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Croatian `hr` in Nova-3 monolingual and in the Nova-3 multilingual set; not in Nova-2): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: `hr-HR` speech to text; TTS `hr-HR-GabrijelaNeural`, `hr-HR-SreckoNeural`; pronunciation-assessment list (33 locales) without `hr-HR` (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`hrv_Latn` 505.0 h, CER 2.4): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; language ids: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `hrv`; file list read today from a copy fetched in this session's scratch folder after a 429 on re-fetch): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (Croatian: ASR and LID, no TTS): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `hr` neither in `agentLanguages` nor in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `hr`, professional voices; read-only, no credits) |
| S10 | CLASSLA models on Hugging Face: https://huggingface.co/classla ; `classla/whisper-large-v3-mici-princ` (CC BY-SA 4.0), `classla/wav2vec2-xls-r-parlaspeech-hr` (no licence tag), `classla/bcms-bertic` (Apache-2.0), via https://huggingface.co/api/models?author=classla |
| S11 | ParlaSpeech-HR 2.0 (3,061 h, 922,679 segments, CC BY-SA 4.0): http://hdl.handle.net/11356/1914 ; v1.0 (1,816 h): http://hdl.handle.net/11356/1494 |
| S12 | Duolingo course list API (313 courses; no Croatian course): https://www.duolingo.com/api/1/courses/list |
| S13 | Zakon o hrvatskom jeziku, Narodne novine 14/2024: https://narodne-novine.nn.hr/clanci/sluzbeni/2024_02_14_252.html |
| S14 | IHJJ https://ihjj.hr, *Hrvatski pravopis* https://pravopis.hr, Hrvatski jezični portal https://hjp.znanje.hr (reachable; contents not read) |
| S15 | Common Voice language stats (`hr`: 0 validated hours, 3 speakers, 1,781 sentences): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S16 | Croatian Wikipedia site statistics (237,154 articles): https://hr.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics |
| S17 | PyPI metadata for `classla` 2.2.3 (no licence field) and `stanza` 1.15.1 (Apache License 2.0): https://pypi.org/pypi/classla/json , https://pypi.org/pypi/stanza/json |
| S18 | UD_Croatian-SET (CC BY-SA 4.0): https://universaldependencies.org/treebanks/hr_set/index.html |
| S19 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S20 | News and broadcaster sites fetched by script for HTTP status and title: hrt.hr, vijesti.hrt.hr, radio.hrt.hr, index.hr, jutarnji.hr, vecernji.hr, 24sata.hr, tportal.hr, net.hr, rtl.hr, dnevnik.hr (403), n1info.hr, telegram.hr, hina.hr (403), slobodnadalmacija.hr (403), novilist.hr, glas-slavonije.hr, faktograf.hr, slobodnaevropa.org, otvoreni.hr, narodni.hr (redirects to a streaming aggregator) |
| S21 | DeepL supported languages (Croatian `HR`, translation): https://developers.deepl.com/docs/getting-started/supported-languages |
| S22 | Croaticum https://croaticum.ffzg.unizg.hr and Zagrebačka slavistička škola https://zagrebacka-slavisticka-skola.com (reachable) |
| — | Repository: `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md` §1, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/hr.md`, `docs/languages/ro.md` (format) |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent. Nothing
in the repository changed except this file and `docs/curriculum/hr.md`.
