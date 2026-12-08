# Jamaican Patwa (jam): launch readiness brief

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes code
or config. It turns the owner's decision of 8 December 2026 (Patwa launches at **full launch
level**, no beta label, content as immersive as French or Spanish; live speaking and
pronunciation feedback may be routed differently or be less exact) into a build plan. The
concept map is `docs/curriculum/jam.md` (182 concepts, A1–C2, passes `validate.py`).

**It builds on, and does not redo:** `language-opportunity-research.md` §2 (demand, diaspora
numbers, YouTube medians, the first speech table), `launch-languages.md` §2 (routing model, LLM
tiers, code-switching), `lingala-frequency.md` (how a spoken frequency list is built) and
`backend/supabase/functions/_shared/config.ts` `speak.routing` (read only).

**Evidence tags.** **[V]** read or fetched today, 8 December 2026, at the URL given in §9; **[M]**
measured today by me (method stated); **[V-doc]** verified in an earlier Okiri study (file
named), not re-read; **[I]** inferred or from my own knowledge, not checked; *(judgement)* a
design choice of mine.

---

## 0. Summary

- **Demand and opportunity are not in doubt** [V-doc `language-opportunity-research.md` §2]: no
  serious competitor, a diaspora of about 1.2M (US), 0.25M (Canada) and 0.6–1.1M
  Caribbean-heritage people (England and Wales), learner videos at Spanish-like view levels.
- **What is new today:**
  - **Omnilingual ASR covers `jam_Latn`** (Apache-2.0; 50.8 training hours, published CER 0.7)
    [V S1]. The published figure almost certainly reflects read Bible speech [I], and Omnilingual's
    public training corpus does **not** include Jamaican (348 languages, `jam` absent) [V S2], so
    Okiri cannot fine-tune from it.
  - **MMS has both an ASR adapter and a TTS voice for `jam`** (`adapter.jam.safetensors`,
    `facebook/mms-tts-jam`), both CC-BY-NC [V S3, S4]. The ASR vocabulary is JLU-like [V S3].
  - **ElevenLabs:** no Patwa in the v3 or v4 language lists [V S5]; **22 Jamaican-accent English
    voices** in the library [V S6, re-read today through the connector].
  - **Google Translate** (consumer) supports Jamaican Patois since 27 June 2024 [V S7], but
    **the Cloud Translation API language page does not list it** (it lists Krio, Kituba and
    Papiamento from the same expansion) [V S8]. **NLLB-200 has no `jam` code** [V S9]. There is no
    machine-translation API to cross-check against.
  - **Text:** FineWeb-2 `jam_Latn` is small and Bible-heavy: 1,410 documents, 707,883 words, of
    which 275,329 words come from bible.is and 54,889 from Patwa Wikipedia [M S10]. Patwa
    Wikipedia has 1,721 articles [V S11]. Common Voice lists the language but it is **not open for
    contribution** [V S12].
  - **A strong grammar source exists:** APiCS language 8 (Farquharson 2013), with feature values,
    comments and 234 glossed examples across its two lects, read today through the CLDF export
    [V S13]. The concept map rests on it.
  - **A small open read-speech set exists:** Storybooks Jamaica, 40 stories with text and audio
    in Jamaican Creole, CC BY 4.0 [V S14].
- **Routing in one line:** captions by Omnilingual `jam` on Okiri's speech worker (MMS as a
  pre-commercial cross-check), with English spans recovered by an English recogniser; Kiri calls
  as Okiri's own chunked loop (or an English ElevenLabs agent with a Jamaican voice, to test);
  TTS from a native-rated ElevenLabs Jamaican voice with a pronunciation dictionary, own voice as
  the fallback; pronunciation feedback by forced alignment against a **set of accepted
  realisations**, not one target (§4).
- **What full launch needs that does not exist yet** (§7): a real-speech ASR test set and
  numbers; the everyday ↔ JLU spelling normalisation table; a spoken frequency list; a
  native-rated voice; a lyric content filter tuned for dancehall; a caricature guardrail for Kiri;
  native reviewers. None is large; the critical path is the ASR test set → bake-off → speech worker
  (about 3 weeks, §8).

---

## 1. Dialect and orthography

**Variety taught:** the everyday urban **mesolect** of Kingston-area speech, comedy, dancehall,
call-ins and diaspora family talk *(judgement)*. Patwa is a continuum from deep rural speech
(basilect) to Jamaican English (acrolect) [V S15]. APiCS documents a western basilect (anterior
*wehn*, progressive *de*) and a mesolect (anterior *did*, progressive *-in*, variable plural *-s*
with or without *dem*) [V S13]. The map teaches *did*, *a*, *a go*, *dem*; it accepts western,
deeper and English-like forms everywhere, and teaches deep forms for recognition
(`docs/curriculum/jam.md`, "Decisions stated up front").

**Orthography (owner's direction, implemented in the map):**
- **Everyday spelling is the display default.** Most Jamaicans write in "an English etymological
  style"; the official Cassidy-JLU system "is mostly used by linguists and a few other language
  enthusiasts" [V S13, APiCS language description].
- **JLU spelling is the pronunciation layer.** Short *i e a o u*, long *ii aa uu*, glides *ie uo ai
  ou*, nasal vowels with *-hn*, digraphs *ch sh ng zh* [V S16]; set up by the Jamaican Language Unit
  at UWI Mona from 2002 [V S15]; used in *Di Jamiekan Nyuu Testiment* (2012) [V S15].
- **The grader accepts both** and all common everyday variants, through one normalisation table
  (everyday ↔ JLU ↔ English cognate) *(judgement)*.
- **ASR output needs conversion.** Omnilingual and MMS were trained on JLU-spelled text [I; the
  MMS `jam` vocabulary has no *q* or *x* [V S3]], so captions pass a JLU → everyday converter
  before display, with JLU kept for the toggle.

**Name and framing.** Use **Patwa** (the speakers' own name; APiCS autoglossonym "Patwa, Jamaican
Patwa") alongside "Jamaican Patois" in store copy for search [V S13]. Frame it as a language,
never slang or an accent (§6).

---

## 2. Frequency list plan

**Principle:** real speech first, as for Lingala (`lingala-frequency.md`). Written Patwa online is
either JLU Bible/encyclopedia text or free everyday spelling in comments, so web text alone would
rank the wrong register.

| # | Source | What it gives | Size today | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri clip pool, corrected captions** | Real conversational Patwa in everyday spelling | 0 (to build) | Okiri's own transcripts; clips stay on YouTube | **Primary ranking source** |
| 2 | **Okiri spoken corpus**: 20–50 h from comedy, vlogs, call-ins, podcasts, interviews (§3), transcribed by the chosen ASR and corrected | Balanced spoken genres | 0 (to build) | Transcripts are Okiri's; audio not redistributed; counting only [I] | Ranking, with genre weights as Lingala §8.5 |
| 3 | **Storybooks Jamaica** (Global Storybooks) | 40 read children's stories, text and audio [V S14] | small | **CC BY 4.0** [V S14] | Read-speech ASR test, TTS reference, A1 reading; low ranking weight |
| 4 | **FineWeb-2 `jam_Latn`** | Web text | 1,410 docs, 707,883 words; 39% of words from bible.is [M S10] | ODC-By 1.0 + Common Crawl terms [V-doc `lingala-frequency.md`] | Comparison only; **exclude bible.is**, as Okiri excludes the Bible for ht and ln |
| 5 | **Patwa Wikipedia** | Encyclopedia text in JLU | 1,721 articles [V S11] | CC BY-SA | Low weight; JLU spelling lexicon for the converter |
| 6 | **YouTube creator-uploaded captions** | Human transcripts in everyday spelling | unknown (to count) | Counting only; never ship text | Test-set references (as `launch-languages.md` §4.3), ranking cross-check |
| 7 | **Lyrics** (from songs in the feed) | Music register | — | Copyrighted: count only, never ship | Song-card vocabulary, kept as a separate genre column |
| — | **FLEURS** | — | **No Jamaican** [I; not in the 102-language set listed in `launch-languages.md` §2.3 V-doc] | — | — |
| — | **Common Voice** | — | Listed, not contributable [V S12] | CC0 | Could be opened later with the community (§6) |
| — | **JNT audio / bible.is** | Read Bible | — | Copyrighted (Hosanna and the Bible Society of the West Indies) [V S17, listing] | Excluded, as the Bible is excluded for ht and ln |

**Normalisation before counting** *(judgement)*: lowercase; map every everyday variant and JLU form
to one key through the normalisation table (§7, item 2); fold pronoun subject forms and marker
fusions; tag English-only tokens as `en` (like Lingala's French-loan tagging,
`lingala-frequency.md` §1.4) but keep them in the list, since English insertions are real usage.

**First head of the list, measured today** [M S10, FineWeb-2, not normalised, Bible included]:
*a, di, dem, an, fi, im, mi, we, se, no, unu, wi, did, wan, …, mek, pan, ina, kom, gi, tek, nyam*-class
words. The function words line up with the A1–A2 grammar concepts. The content-word head is
Bible-skewed (*gad*, *jiizas*, *piipl*) and must not be used.

**What to build first** *(judgement)*:
1. **The spelling normalisation table** (needed by the grader, the converter and the counter):
   seed it from the JLU Wikipedia lexicon and the everyday spellings in 200 captioned clips,
   then native review. About 3–5 days.
2. **The spoken corpus pass**: 20 h first (enough for a stable top 1,000 in an uninflected
   language, by analogy with Lingala's 543k-word corpus [V-doc]), transcribed through the §4
   caption route and corrected. About 1–2 weeks after the ASR route exists.
3. **The list itself**, server-side only, with genre columns (comedy, vlog, call-in, song,
   web) and `en` tags. 2 days.

---

## 3. Content sources for the feed and marketing

All channels below were confirmed to exist today (YouTube returns 404 for unknown handles; each
handle below returned 200 and its page title was read) [V S18]. View counts were not re-measured;
the first-page medians in `language-opportunity-research.md` §2.4 stand [V-doc]. Whether a
channel is the artist's official one is [I] unless stated. **Feed use** is YouTube embedding under
Okiri's existing feed rules; **marketing use** of any clip needs the rights tier the
`social-checks` skill applies.

### 3.1 YouTube by category

| Category | Channels | Notes |
|---|---|---|
| **Learning** | Chat Patwah https://www.youtube.com/@ChatPatwah ; Shan's Patwa Academy https://www.youtube.com/@ShansPatwaAcademy ; Jamaican Patwah https://www.youtube.com/@jamaicanpatwah5170 ; RomonWrites https://www.youtube.com/@RomonWrites ; Jamaican Sinting https://www.youtube.com/@JamaicanSinting ; Joseph T. Farquharson (linguist, APiCS contributor) https://www.youtube.com/@JosephTFarquharson | A1–A2 feed; partner candidates (§6). Chat Patwah (Andre Cuffe) and Shan's Patwa Academy (Shanae Grant) named as leading Patwa teachers [V S19, secondary] |
| **Comedy and skits** | Andrew Trabass https://www.youtube.com/@trabass ; Famoussosick https://www.youtube.com/@famous-sosick ; The Dutty Berry Show https://www.youtube.com/@TheDuttyBerryShow ; J nel Comedy https://www.youtube.com/@JnelComedy | The best viral-clip material (`social-understand`, `social-viral`). Trabass first-page 4.5M [V-doc]. Screen each clip for caricature and slackness |
| **Vlogs and daily life** | Quite Perry https://www.youtube.com/@QuitePerry ; Yaad Life's Good https://www.youtube.com/@YaadLifesGood ; Countryside JA https://www.youtube.com/@countrysideja | A2–B1; cooking and country life; Quite Perry also comedy |
| **News and talk (TV/radio channels)** | TVJ https://www.youtube.com/@TelevisionJamaica ; CVM TV News https://www.youtube.com/@cvmtvnews ; Nationwide News Network https://www.youtube.com/@nationwidenewsnetwork ; The Gleaner https://www.youtube.com/@JamaicaGleaner ; Jamaica Observer https://www.youtube.com/@JamaicaObserverJa ; The Star https://www.youtube.com/@JamaicaStarOnline ; OnStage TV https://www.youtube.com/@OnstageTVJamaica | Bulletins are in Jamaican English [V-doc]; use **vox pops, interviews, call-ins and entertainment interviews**, where Patwa is spoken [I]. OnStage interviews are mostly Patwa-leaning [I] |
| **Music** | Masicka https://www.youtube.com/@masickamusic ; Shenseea https://www.youtube.com/@shenseea ; Skillibeng https://www.youtube.com/@officialskillibeng ; Koffee https://www.youtube.com/@KoffeeMusic ; Protoje https://www.youtube.com/@ProtojeOfficial ; Chronixx https://www.youtube.com/@ChronixxMusic ; Lila Iké https://www.youtube.com/@LilaIke ; Buju Banton https://www.youtube.com/@BujuBanton ; Damian Marley https://www.youtube.com/@DamianMarley ; Bob Marley https://www.youtube.com/@BobMarley ; Najeeriii https://www.youtube.com/@Najeeriii ; Teejay https://www.youtube.com/@TeejayMusic ; Kraff https://www.youtube.com/@Kraff ; producer Rvssian https://www.youtube.com/@RvssianOfficial | Song cards (`social-song`). Breadth matters: roots reggae, conscious, gospel, dancehall, crossover. 2026 dancehall first page 12–23M views [V-doc] |
| **Kids** | Ackee Walk https://www.youtube.com/@ackeewalk8252 ; Little Pickney TV https://www.youtube.com/@littlepickneytv ; Jamaican Stories Our Roots https://www.youtube.com/@JamaicanStoriesOurRoots ; Storybooks Jamaica (web, CC BY, audio) https://global-asp.github.io/storybooks-jamaica/ | A1 listening; Anansi stories are the folk-tale tradition Miss Lou told in Patwa [V S20, secondary] |
| **Culture and diaspora** | Jamaicans.com https://www.youtube.com/@Jamaicans ; Xiaomanyc (the "foreigner speaks Patwa" format, 9.4M top video) https://www.youtube.com/@xiaomanyc | Marketing reference format; works only when Jamaicans are delighted, not mocked [V-doc] |

### 3.2 Radio and TV

| Outlet | URL | Language | Tag |
|---|---|---|---|
| Irie FM (reggae; YouTube @iriefmjam) | https://www.iriefm.net | Patwa-heavy presentation and music [I] | [V reachable S18] |
| Zip FM | https://www.zipfm.net | Dancehall, hip hop, reggae [I] | [V reachable] |
| RJR 94 FM and Fame 95 FM (RJR Communications Group) | https://radiojamaicanewsonline.com | News in English; call-in programmes with Patwa [I] | [V reachable; group membership V S21, secondary] |
| Nationwide 90 FM / Nationwide News Network | https://nationwideradiojm.com | News talk; call-ins [I] | [V reachable] |
| Others in station directories: Hitz 92, Love 101, Mello FM, Power 106, Newstalk 93, Roots 96.1 | https://streema.com/radios/country/Jamaica | — | [V listed S21] |
| TVJ | https://www.televisionjamaica.com | English bulletins; Patwa in interviews [I] | [I: site timed out today; YouTube channel V] |
| CVM TV | https://www.cvmtv.com | As TVJ [I] | [V reachable] |

Radio is the closest thing to Patwa "news". A radio transcription pass like Lingala's
(`lingala-frequency.md` §8) needs permission or a licence for the audio; ask the stations (§6).

### 3.3 News outlets (for `social-news` with `source_language: en`)

The Gleaner https://jamaica-gleaner.com [V reachable]; Jamaica Observer https://www.jamaicaobserver.com
[V reachable]; The Star https://jamaica-star.com [I: timed out today]; Radio Jamaica News
https://radiojamaicanewsonline.com [V reachable]; Nationwide https://nationwideradiojm.com
[V reachable]. All publish in **Jamaican English** [V-doc]. Patwa news cards are **Okiri's own simple
Patwa retellings** of these stories, credited to the outlet, which is what the `social-news` skill's
English-source mode does. The Gleaner already appears in FineWeb-2 `jam_Latn` (59 documents),
presumably Patwa columns or quotes [M S10; content I].

### 3.4 Music scene

Reggae's back catalogue (Bob Marley, Buju Banton, Damian Marley), the reggae revival (Chronixx,
Protoje, Koffee, Lila Iké) and current dancehall (Masicka, Shenseea, Skillibeng, Valiant, Najeeriii,
Teejay, Kraff, Vybz Kartel) [I for the scene description; channels V §3.1]. Dancehall carries the
most current everyday Patwa and the most slackness and violence; song cards need the content
filter (§6) and a balance rule (no more than half of song cards from one genre) *(judgement)*.

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| **Talk to mi nice** (linguist Hubert Devonish and filmmaker Cecile Emeke, 2025) | https://www.audible.co.uk/podcast/talk-to-mi-nice/B0FRCHP2FC | Language, identity and politics in Jamaica, language planning, Jamaican in education [V S22, listing]. B2–C2 material and a partner lead |
| **The Yaadman Podcast** | https://www.youtube.com/@TheYAADMANPodcast ; https://www.buzzsprout.com/2279684/episodes | Jamaican culture in Patwa [V S22, listing; self-described "number one Jamaican podcast in Europe" is the show's claim] |
| Jamaican Dilemma; Pickney Dem (children 5–10) | search results only | [I: named in search snippets, not opened] |

"Patwa reasoning podcast" returned only 5 YouTube results [V-doc], so podcasts are thin; video
podcasts and call-in shows carry more.

---

## 4. Speech routing

Current config: `speak.routing.recognisers` has no `jam` entry, and `agentLanguages` does not list
it [V S23, read only]. The proposals below are for the lead; this brief edits no config.

| Capability | Proposed route | Status | Tag |
|---|---|---|---|
| **Caption ASR** (clip pool) | 1. Creator-uploaded human captions when present (Supadata, manual only: YouTube has no Patwa automatic captions [I]). 2. **Omnilingual `jam_Latn`** on the speech worker (`omniASR_LLM_7B_v2` or the Unlimited variant for long clips; 40 s limit on the standard models [V S1]). 3. **English spans:** Scribe or Deepgram `en` on the same audio, merged by LLM span detection (`launch-languages.md` §2.5 route 2). 4. JLU → everyday converter. 5. LLM correction and per-clip confidence flags, as Lingala. MMS `jam` as a pre-commercial cross-check (agreement = confidence, `launch-languages.md` §4.3) | Omnilingual covers `jam` [V S1]; real-speech accuracy **unmeasured** | [V coverage; I quality] |
| **Live / learner ASR** (Talk, Kiri calls, scenes) | `recognisers.jam = "chunked"`, like ht and ln: Omnilingual CTC (300M or 1B for latency) on 10–20 s chunks, plus an English recogniser in parallel for English spans, plus LLM span detection. Learner Patwa from non-natives will be English-accented; measure on 50 learner attempts (`language-expansion.md` §1.1) | Not built for jam | [I] |
| **ElevenLabs Agents** (Kiri live calls) | `jam` is not an accepted Agents language [V S23, S5]. Option A *(judgement, preferred)*: Okiri's own chunked loop (above) + LLM + TTS, as ht and ln will need anyway. Option B, to test: an **English** agent with a Patwa system prompt and a Jamaican voice; its English recogniser will capture mesolect Patwa partly as English words and fail on deep forms [I]. Ship A if B's transcript quality fails the 50-attempt check | Untested | [V not listed; I behaviour] |
| **TTS** | 1. **ElevenLabs Jamaican-accent voice** with the English model (v3 or v4), fed **everyday spelling plus a pronunciation dictionary** (alias rules for *nuh*, *cyaan*, *deh*, *pickney*, *unu*…); pick 2–3 of the 22 voices [V S6] by native rating (candidates by description: Andre, Annakay, Paulette, Tameika with Island Roots, donovan wilson, Melissa) [V S6]; **never** "Denzel Authentic Jamaican Gangster" or similar trope voices, and "Mark" is tagged Jamaican but described as Barbadian [V S6]. 2. **MMS-TTS `jam`** (CC-BY-NC, pre-commercial; trained for JLU input [I]) for pronunciation references. 3. **Own voice** from 2–3 h of a consenting, paid Jamaican voice actor (VITS or an ElevenLabs professional clone) if 1 fails | EL lists no Patwa [V S5]; MMS-TTS exists [V S4] | mixed |
| **Omnilingual / MMS ids** | Omnilingual `jam_Latn` [V S1]; MMS-1b-all adapter `jam` (`adapter.jam.safetensors`, `vocabs/jam.txt`) [V S3]; MMS-TTS `facebook/mms-tts-jam` [V S4]; ISO 639-3 `jam`, Glottolog `jama1262` [V S13] | — | [V] |
| **Pronunciation feedback** | Forced alignment with Omnilingual CTC (or MMS `jam` pre-commercially) on the **JLU** form of the target. Score what alignment can see: vowel length, nasal vowels (*kyaahn*), the *kyan*/*kyaahn* pair, palatal *ky*/*gy*, gross vowel identity. Score against a **set of accepted realisations** (deep, middle, English-like); show which one the learner used; never mark English *th* or *h* as an error (`docs/curriculum/jam.md`, pronunciation notes). Less exact than French, which the owner accepted | Not built | *(judgement)* |
| **Other vendors** | ElevenLabs Scribe: not listed [V-doc S18 of the research]. Whisper: no Jamaican token [I]. Google STT/Chirp, Azure, AWS: not checked today; no evidence of support [I] | — | [I] |

**The decisive test (build step 3–4):** 40–60 real clips (comedy, vlog, call-in, interview; about
30 minutes) transcribed by Jamaican transcribers in everyday spelling, plus the Storybooks Jamaica
read audio [V S14] as a read-speech control. Score Omnilingual 300M/1B/7B, MMS `jam`, Scribe `en` and
Deepgram `en` after normalising both sides through the spelling table. Expectation [I]: Omnilingual
well ahead of English ASR on deep speech, English ASR competitive on English-leaning mesolect, and the
merged route best overall.

**Licences.** Omnilingual is Apache-2.0 [V S1]: commercially usable, so Patwa does not have to wait for
an own model the way MMS-based routes do. MMS is CC-BY-NC [V S3] and only for pre-commercial checks.

---

## 5. LLM quality tier and translation

**Quick assessment (reasoning, not measured)** [I]:
- **In favour:** Patwa is English-lexified, so a frontier model's English competence carries the
  vocabulary; large amounts of informal Patwa exist on the web (lyrics, comments, social media),
  plus the JLU New Testament and Patwa Wikipedia. Mesolect conversation is likely to read as
  plausible.
- **Against:**
  - **Caricature drift**: overuse of tourist markers ("mon", "irie", "no problem") and stock
    tropes, the main failure to guard against;
  - **lect mixing**: deep and English-like forms in one sentence where a native would not mix
    them, and Trinidadian or other Caribbean forms;
  - **spelling inconsistency** (several everyday spellings in one text);
  - **slackness and violence** imported from lyric training data;
  - **no benchmark**: no FLORES or NLLB coverage [V S9], no Belebele [I], and no machine-translation
    API for round-trip checks [V S8].
- **Tier:** **2 (frontier writer)**, with additions in place of tier 3's beta label (the owner
  removed the label):
  - native-written few-shot examples per register;
  - a **Patwa style sheet** in every prompt: mesolect target, spelling key, banned tropes;
  - a **caricature and trope filter** (a list check plus a second-model judge);
  - cross-check by a second model family;
  - shared items (news retellings, packs, scenes) sampled into the native review queue (§6) at a
    higher rate in the first months *(judgement)*.
- **Translation:**
  - Google Translate (consumer) supports Jamaican Patois [V S7], usable by staff for spot checks
    only.
  - The Cloud Translation API does not list it [V S8] and NLLB-200 lacks it [V S9]: glosses and
    round trips use the LLM (round trip through a second model family, `launch-languages.md` §4.3).
  - English glosses are easy because the learner's own language is usually English; the risk is
    in Patwa production, not in glossing.

---

## 6. Cultural sensitivity and community partners

**Framing rules** (building on `language-opportunity-research.md` §2.5 [V-doc]):
- **A language, not slang.** Patwa has its own grammar (APiCS documents 130 features [V S13]). It has
  no official status; the JLU has argued for language-based non-discrimination protection and the
  recognition debate is live [V S15]. Copy never says "broken English", "dialect" (as a put-down),
  "slang" or "accent" for the language.
- **No caricature.** No ganja, gun, "badman", "Rasta" or "no problem mon" tropes in Okiri's own
  content, voices or Kiri persona. The ElevenLabs library sells trope voices [V S6]; they are
  blocked by id.
- **Rastafari speech** is a faith community's language: recognition only, explained with respect,
  checked with community members, never play-acted (`rastafari-iyaric`).
- **Lyrics.** Dancehall includes violent and sexually explicit lyrics, and older catalogue includes
  homophobic lyrics [V-doc]. Song cards pass Okiri's content filter with a dancehall-specific word list
  and a human check for the first 100 songs *(judgement)*.
- **Heritage learners** are the core audience. Kiri treats them as family, not as foreigners; no "wrong"
  for deeper or English-like forms; a level check, not A1, as the entry.
- **Jamaican voices and credit.** Narration, reviewers and featured creators are Jamaican and credited.
- **Miss Lou and the literary tradition** (Louise Bennett-Coverley's Patwa poetry and Anansi stories)
  are presented as heritage, with sources [V S20, secondary].

**Partners worth approaching** [I unless stated]:
1. **Jamaican Language Unit, UWI Mona** (Department of Language, Linguistics and Philosophy;
   unit page https://www.mona.uwi.edu/dllp/node/177 [V reachable S18]): spelling table review, JLU layer,
   academic Patwa, and possibly co-branding. Highest value.
2. **Hubert Devonish and Cecile Emeke** (*Talk to mi nice*) [V S22]: public-facing language advocacy.
3. **Joseph T. Farquharson** (UWI linguist, APiCS Jamaican contributor [V S13]; YouTube channel [V S18]):
   grammar review of the concept map.
4. **Patwa teachers on YouTube** (Chat Patwah, Shan's Patwa Academy, Jamaican Patwah, RomonWrites)
   [V S18]: native review, creator partnerships for marketing, possibly a revenue share.
5. **Comedy creators** (Trabass, Dutty Berry, J nel) [V S18]: licensed clips for marketing.
6. **Global Storybooks / African Storybook** (Storybooks Jamaica, CC BY) [V S14]: more stories and audio.
7. **Radio stations** (RJR Communications Group, Nationwide, Irie FM): permission to transcribe
   call-in audio for the frequency list.
8. **Bible Society of the West Indies**: permission to use JNT audio as an evaluation-only test set
   [rights holder V S17, listing].
9. **Mozilla Common Voice**: opening `jam` for contribution with the JLU [V S12 status].
10. **Diaspora organisations** in London, Toronto and New York, for heritage-learner testing [I].

---

## 7. Risks, and what "full launch level" needs that does not exist yet

| # | Gap or risk | Why it matters | Mitigation | Tag |
|---|---|---|---|---|
| 1 | **No real-speech ASR numbers** | CER 0.7 is almost surely read Bible speech; real clips are fast, code-switched and informally spelled | Test set and bake-off (§4) before routing is fixed | [I] |
| 2 | **No spelling normalisation table** | Grader, captions, converter and frequency list all depend on it | Build first (§2), JLU review | *(judgement)* |
| 3 | **No spoken frequency list** | FineWeb-2 is 39% Bible by words [M S10] | Spoken corpus pass (§2) | [M] |
| 4 | **No native-rated voice** | No vendor lists Patwa [V S5]; English-model voices may misread everyday spelling | Native rating of 3 EL voices + pronunciation dictionary; own voice fallback | [V/I] |
| 5 | **Kiri live calls** | Agents reject non-listed languages [V S23]; English agents mis-hear Patwa [I] | Own chunked loop | [I] |
| 6 | **LLM caricature and lect mixing** | Damages trust with the core audience | Style sheet, trope filter, second-model judge, review sampling (§5) | [I] |
| 7 | **No MT API cross-check** | Cloud Translation and NLLB lack `jam` [V S8, S9] | Second LLM family for round trips | [V] |
| 8 | **Lyric content** | Slackness, violence, older homophobic lyrics | Dancehall word list + human check | [V-doc] |
| 9 | **Patwa "news" is thin** | Outlets publish in English [V-doc] | Okiri retellings, vox pops, call-ins | [V-doc] |
| 10 | **Heritage tone and placement** | Core audience, sensitive history | Level check, confidence track, family-tone Kiri | *(judgement)* |
| 11 | **Native reviewers** | `ln.md` ran without them by owner decision; for Patwa the cultural risk is higher | Volunteer heritage reviewers + JLU + paid creator review for launch content | *(judgement)* |
| 12 | **Rights for marketing clips** | Comedy and music are the best viral material and the most protected | Licensed creator partnerships; `social-checks` rights tier | [I] |
| 13 | **Pronunciation feedback is less exact** | No target norm; the continuum is real | Set-of-realisations scoring; accepted by the owner | *(judgement)* |
| 14 | **Voice mislabelling** | One "en-jamaican" voice is Barbadian [V S6] | Native rating before use | [V] |

---

## 8. Build checklist, in order

Effort is engineering days for one person unless stated; all [I] estimates.

| # | Step | Depends on | Effort |
|---|---|---|---|
| 1 | Register `jam` in the language configs (device and server), `recognisers.jam = "chunked"`, display name "Jamaican Patwa (Patois)" | — | 0.5 d (lead / backend owner) |
| 2 | **Spelling normalisation table** and the JLU ↔ everyday converter (rules + lexicon) | — | 3–5 d + native review |
| 3 | **Real-speech test set**: 40–60 clips, about 30 min, transcribed in everyday spelling by Jamaican transcribers; Storybooks Jamaica as read control | 2 | 3 d + transcription (volunteer or paid) |
| 4 | **ASR bake-off**: Omnilingual 300M/1B/7B, MMS `jam`, Scribe `en`, Deepgram `en`, merged route | 3 | 2 d |
| 5 | **Speech worker**: Omnilingual `jam` in the chunked and caption pipelines, English-span merge, converter, confidence flags | 4 | 3–5 d |
| 6 | **TTS bake-off**: 3 EL voices × v3/v4 with a pronunciation dictionary, MMS-TTS as reference; native ratings | 2 | 2 d + ratings; own voice 2–3 weeks if needed |
| 7 | **Feed sourcing**: channel allowlist (§3), query bank, dancehall content filter, caption route on | 5 | 5 d |
| 8 | **Spoken frequency list**: 20 h first, normalised, genre columns, server-side | 5, 7 | 1–2 weeks |
| 9 | **Concept content**: A1–A2 through the generation pipeline with the Patwa style sheet; then B1–B2 | 2, 8 (ordering) | 1–2 weeks per two levels |
| 10 | **Kiri and scenes**: Patwa prompt and style sheet, trope filter, chunked call loop with the chosen voice; heritage tone | 5, 6 | 5 d |
| 11 | **Pronunciation card**: alignment on JLU forms, set-of-realisations scoring | 5 | 1–2 weeks |
| 12 | **Heritage placement check** | 9 | 3–5 d |
| 13 | **Community**: JLU and creator outreach, volunteer reviewers, review queue sampling | — (start week 1) | ongoing |
| 14 | **Marketing**: per-language account, voice, first ideas (comedy "can you understand this?", song cards, Okiri news retellings), licensed creator clips | 6, 13 | ongoing |

**Critical path** *(judgement)*: 2 → 3 → 4 → 5 (about 3 weeks with transcription), then feed and content
in parallel. Listening (feed, song and viral cards with both spellings) can start as soon as step 5 lands;
Kiri text chat earlier still; voice features follow the step 6 ratings.

---

## 9. Sources

All read or fetched on 8 December 2026 unless tagged otherwise.

| Key | Source |
|---|---|
| S1 | Omnilingual ASR README (Apache-2.0; model list; 40 s limit) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/README.md ; language ids (contains `jam_Latn`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py ; per-language CER (`jam_Latn,50.8,0.7`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S2 | Omnilingual ASR corpus card tags (CC-BY-4.0; 348 languages; no `jam`) https://huggingface.co/api/datasets/facebook/omnilingual-asr-corpus |
| S3 | MMS-1b-all file list (`adapter.jam.bin`, `adapter.jam.safetensors`, `vocabs/jam.txt`; cc-by-nc-4.0) https://huggingface.co/api/models/facebook/mms-1b-all ; vocabulary https://huggingface.co/facebook/mms-1b-all/resolve/main/vocabs/jam.txt |
| S4 | MMS-TTS Jamaican (VITS; cc-by-nc-4.0) https://huggingface.co/api/models/facebook/mms-tts-jam |
| S5 | ElevenLabs models and languages (v4, v3 lists; no Jamaican) https://elevenlabs.io/docs/models |
| S6 | ElevenLabs voice library through the ElevenLabs connector, `languages: en`, `accent: jamaican`: 22 voices (read only, no credits) |
| S7 | Google Translate, "More than 100 new languages" (27 June 2024; lists Jamaican Patois) https://support.google.com/translate/answer/15139004?hl=en |
| S8 | Google Cloud Translation supported languages (no Jamaican Patois; lists Krio, Kituba, Papiamento) https://docs.cloud.google.com/translate/docs/languages |
| S9 | NLLB-200 language codes (202 codes; no `jam_Latn`) https://huggingface.co/facebook/nllb-200-distilled-600M/resolve/main/special_tokens_map.json |
| S10 | FineWeb-2 `jam_Latn` train parquet (ODC-By 1.0), downloaded and counted [M] https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/tree/main/data/jam_Latn |
| S11 | Patwa Wikipedia site statistics (1,721 articles) https://jam.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics&format=json |
| S12 | Common Voice languages API (`jam`, `is_contributable: 0`) https://commonvoice.mozilla.org/api/v1/languages |
| S13 | APiCS Online, Jamaican (language 8), Farquharson 2013, via CLDF https://github.com/cldf-datasets/apics (languages, values, examples); https://apics-online.info/contributions/8 |
| S14 | Storybooks Jamaica (Global Storybooks; 40 stories, text and audio; CC BY 4.0) https://global-asp.github.io/storybooks-jamaica/ |
| S15 | Wikipedia, "Jamaican Patois" https://en.wikipedia.org/wiki/Jamaican_Patois [secondary] |
| S16 | Wikipedia, "Cassidy/JLU orthography" https://en.wikipedia.org/wiki/Cassidy/JLU_orthography [secondary] |
| S17 | YouVersion listing, *Di Jamiekan Nyuu Testiment* audio (℗ 2012 Hosanna and the Bible Society of the West Indies) https://www.bible.com/versions/476 [listing seen in search results; page returned 403 to a direct fetch] |
| S18 | YouTube channel pages (each handle returned HTTP 200 with its title; a nonexistent handle returns 404) and outlet home pages fetched today, URLs as given in §3 and §6 |
| S19 | Jamaica Observer and jamaicans.com search results on Patwa YouTubers (Chat Patwah, Jamaican Sinting, Shan's Patwa Academy) https://jamaicans.com/?p=201543 [secondary, search snippet] |
| S20 | Search results on Miss Lou, Anansi and *Ring Ding* (e.g. https://amp.cbc.ca/lite/story/1.5627974) [secondary] |
| S21 | Station directories: https://streema.com/radios/country/Jamaica ; https://en.wikipedia.org/wiki/List_of_radio_stations_in_Jamaica [secondary] |
| S22 | *Talk to mi nice* listing https://www.audible.co.uk/podcast/talk-to-mi-nice/B0FRCHP2FC ; The Yaadman Podcast https://www.buzzsprout.com/2279684/episodes [listings] |
| S23 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only) |
| V-doc | `docs/language-opportunity-research.md` §2 (its S1–S29); `docs/launch-languages.md` §2–§4; `docs/lingala-frequency.md` |
