# Malay (`ms`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ms.md` (199 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Malay launches at **full launch level**, with no beta label
and content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more launch
languages"). This brief takes that as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Malay is easy on vendors. The work is in the gaps between speech and writing, between
Malaysian and Indonesian Malay, and between Malay and English.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions, then ElevenLabs Scribe, which puts Malay (`msa`) in its
  "Excellent" bucket (≤ 5% WER) [V S1]; Deepgram Nova-3 `ms` [V S3].
- **Live ASR:** Deepgram Nova-3 lists Malay in both its monolingual set and its multilingual
  code-switching set [V S3]. That matters, because Malaysians mix English into Malay often [I].
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 [V S2], with more than 40
  professional library voices labelled `ms-malaysian` or `ms-standard` [V S9]; Azure
  `ms-MY-YasminNeural`, `ms-MY-OsmanNeural` and an Osman HD voice [V S5].
- **Agents:** Malay is **not** in Okiri's `agentLanguages` list [V S8]; it has not been tested.
- **Pronunciation assessment:** Azure's pronunciation-assessment list includes `ms-MY` [V S5],
  a useful benchmark, but the owner chose MMS-based scoring for every language.
- **Open ASR:** Omnilingual `zsm_Latn` (Standard Malay): 84.9 training hours, CER 1.4 [V S6];
  MMS adapter `zlm` and an MMS-TTS model `facebook/mms-tts-zlm` [V S7].

**The real work:**
1. **Spoken vs written Malay.** Everyday speech uses *tak*, *nak*, *dah*, *kat*, *je* where
   writing uses *tidak*, *hendak*, *sudah*, *di*, *sahaja* [I]. The map teaches the spoken forms
   from A1; the frequency list, the grader and Kiri must all handle both.
2. **Malaysian vs Indonesian.** LLMs and web corpora mix the two [I]. Every generated item needs
   an Indonesian-lexicon check.
3. **English mixing.** Real clips mix English in; captions, taps and the frequency list must tag
   English spans.
4. **Sensitive topics.** Race, religion and royalty (the "3R") are legally and socially sensitive
   in Malaysia [I]; they go on the never-auto list.

**Relation to Indonesian (`id`).** Indonesian is a Wave C language [V-doc: `launch-languages.md`]
but has no concept map in `docs/curriculum/` yet. Malay shares with it: the morphological
analyser (MALINDO Morph covers both), the affix stripper, the vendors, and, when `id.md` is
written, the ids of identical affix concepts (map header). It does not share: the frequency
list, the lexicon, few-shots, voices or content allowlists.

**What full launch still needs, in order** (§8):
1. Native reviewers (Malaysian standard; ideally one Malay-as-a-foreign-language teacher and
   reviewers from more than one Malaysian community).
2. A spoken frequency list with a spoken–written pair table and English and Indonesian tagging.
3. A `ms` entry in `speak.routing.recognisers` after a bake-off on real clips, and an Agents test.
4. Channel and news allowlists (§3) and the 3R never-auto rules.
5. Native-written few-shots and the Indonesian contamination check.
6. The pronunciation card on MMS or Omnilingual.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Malaysian Malay (*Bahasa Melayu*, officially also *Bahasa
  Malaysia*) [I], in its educated spoken form as heard in Kuala Lumpur and on national TV, with
  the spoken forms natives use from A1 (map, header).
- **Pronunciation norm:** the Johor-Riau based norm, to which Malaysia returned in 2000 when the
  spelling-based *sebutan baku* was dropped; Singapore kept *sebutan baku* in schools [V,
  secondary S10]. Final *-a* is schwa-like in Malaysia and full *a* in Singapore's school
  standard; both are accepted.
- **Orthography:** the 1972 Roman spelling shared with Indonesian, as codified by Dewan Bahasa
  dan Pustaka (DBP), with PRPM as the online reference (https://prpm.dbp.gov.my, reachable [V
  S11]). Hyphenated doubling; *di-* joined to verbs and *di* apart before places [I].
- **Accepted:** Singapore and Brunei standard forms; spoken and written forms in any answer.
  **Recognition only:** regional Malay, royal language, classical Malay and Jawi (map, C1–C2).
- **Name in the app** *(judgement)*: "Malay" in English UI and "Bahasa Melayu" in Malay UI,
  with "Bahasa Malaysia" mentioned in the store listing, since both names are in official use
  [I].
- **Typed answers:** no special letters. Chat spellings (*x* for *tak*, *2* for doubling) are
  accepted in informal-message tasks only, with the standard form shown.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks **root plus affix pattern** with spoken and written pairs merged
(map §3).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Malay captions first, then YouTube automatic captions through Supadata) | What learners actually hear in the feed | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | Primary ranking source once large enough |
| 2 | **BabelSpeech "50 hours Malay real-world colloquial conversation and monologue"** (Hugging Face) | Colloquial speech with transcripts | ~50 h by its title | Tagged Apache-2.0 [V S12]; confirm provenance and consent | **First spoken seed** if provenance checks out |
| 3 | **mesolitica `pseudolabel-malaysian-youtube-whisper-large-v3`** and **`malaysia-ai/Malaysian-STT`** | Machine transcripts of Malaysian YouTube speech, with English mixing | Large (not measured) | **No licence stated** on the cards [V S12] | Internal counting only after a licence answer from the authors; never shipped |
| 4 | **`malaysia-ai/malaysian-podcast-youtube`**, **`malaysian-dialects-youtube`** | Podcast and dialect speech | Not measured | **CC BY-NC 4.0** [V S12] | ASR evaluation and dialect tests only; not for the product list |
| 5 | **OpenSubtitles `ms`** (OPUS) | Film and TV dialogue | Not checked (OPUS unreachable today) | Subtitle rights unclear, as for other languages | Volume source, down-weighted [I] |
| 6 | **Leipzig Corpora Collection**, Malay news and web | Written register | Not checked (site behind a bot check today) | Largely CC BY [I] (verify) | Reading-difficulty profile; never the ranking source |
| 7 | **FLEURS `ms_my`** | Read speech | Small | CC BY 4.0 [V-doc: `lingala-frequency.md`, FLEURS card] | ASR test material [V S13 exists] |
| 8 | **Common Voice `ms`** | Read speech | 0.4 validated h, 87 speakers [V S14] | CC0 | Too small for anything but smoke tests |
| 9 | **MALINDO Morph** | Root and affix analysis for Malay and Indonesian | Dictionary | CC BY 4.0 on the SEACrowd mirror; CC BY-NC-SA 4.0 on another list [V, secondary S15] | Lemmatiser lexicon **once the licence is confirmed** |
| 10 | **DBP's corpus and PRPM** | Reference usage and dictionary | Query only [I] | DBP terms | Checking, not ranking |

### 2.2 What to build first

1. **Analyser:** MALINDO Morph (if the licence allows) plus Malaya's stemmer (MIT [V S16]),
   with the Indonesian stemmer Sastrawi (MIT [V S16]) only as a fallback and never as the
   lexicon. Clitics (*-nya*, *-lah*, *-kah*, *-ku*, *-mu*, *ku-*, *kau-*) split before counting;
   hyphenated doubles counted with the base. **Effort:** 4–5 days [I].
2. **Spoken–written pair table** for the top 300 lemmas (*tak/tidak*, *nak/hendak*, *dah/sudah*,
   *kat/di*, *je/sahaja*, *camni/begini* and the rest), reviewed by a native reviewer against the
   spoken sources. **Effort:** 2 days reviewer time [I].
3. **English-span tagger** (lexicon plus LLM span pass, as `lingala-frequency.md` §1.4 did for
   French loans) and an **Indonesian flag** (words in an Indonesian lexicon but not in the
   Malaysian one). **Effort:** 2–3 days [I].
4. **First list** from sources 1–2 (and 3 if cleared), then re-rank as pool captions grow.
   **Effort:** 2–3 days [I].
5. **Hand lists pinned:** numbers and classifiers, pronouns and address titles, particles (*lah*,
   *kan*, *pun*, *je*, *kot*, *ke*), greetings and religious formulas.

### 2.3 Engine notes (Latin script; no script track)

Malay is written in the Latin alphabet with no diacritics, so it needs **no script track, no
reading aids and no finger tracing**. Jawi appears only as C1 recognition cards (map,
`jawi-script-recognition`); no Jawi input, no tracing *(judgement)*.
- **Tokeniser and analyser:** whitespace and punctuation tokens; clitic splitting; hyphen-aware
  doubling; MALINDO Morph or Malaya for roots [V S15, S16].
- **Normalisation for grading:** Unicode NFC and case folding; spoken and written pairs
  equivalent; *meN-* dropped on frequent verbs accepted in speaking tasks; *di-* spacing errors
  flagged as spelling notes; chat spellings accepted only in informal tasks; Indonesian words
  flagged and shown with the Malaysian word, not counted as grammar errors.
- **Input:** a standard keyboard; tiles at A1 for noun-first order and for word order around
  *yang*.
- **Fonts:** system fonts. If the C1 Jawi cards ship, they need a font that covers the extra
  Jawi letters (for example Noto Naskh Arabic) [I] (verify coverage).
- **Feed cards that apply:** the standard Latin set (word taps, phrase cards, pronunciation card,
  music, news, discover); no script cards.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S17]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S17] | Level | Notes |
|---|---|---|---|---|
| Learner | I Learn Malay (`@ILearnMalay`) | 23.3K | A1–A2 | Check variety (Malaysian vs Indonesian) |
| Learner | I Wanna Learn Malay (`@IWannaLearnMalay`), Learn Malay language (`@learnmalaymiuki`) | 7.4K, 4.33K | A1–A2 | Small; check activity |
| Children | Didi & Friends (`@didiandfriendsmalaysia`) | 7.64M | A1–A2 | Malaysian children's songs; an Indonesian channel exists separately, do not mix |
| Children | Lagu Kanak TV (`@LaguKanakKanakTV`), Kak Tisha (`@KakTisha`), Malaysian Fairy Tales (`@MalaysianFairyTales`) | 926K, 105K, 88.1K | A1–A2 | Songs, stories |
| Children (religious) | Omar & Hana (`@OmarHanaLaguKanakKanakIslam`) | 8.72M | A1–A2 | Islamic children's songs; tag as religious content |
| Children (dubbed) | Bing – Bahasa Melayu (`@BingMelayu`), Smurf – Bahasa Melayu (`@SmurfMalaysia`) | 426K, 55.9K | A1–A2 | Dubbed shows; clear speech |
| News | Astro AWANI (`@astroawani`) | 2.12M | B1–C1 | 24-hour news; the official channel among look-alikes |
| News | Buletin TV3 (`@BuletinTV3`), Buletin TV9 (`@BuletinTV9`) | 2.3M, 428K | B1–C1 | Media Prima news |
| News | Berita RTM (`@BeritaRTMBES`) | 916K | B1–C1 | Public broadcaster news; careful broadcast speech |
| News | Harian Metro (`@hmetromy`), Berita Harian Online (`@BHOnlineTV`), Sinar Harian (`@sinarharianofficial`) | 1.4M, 536K, 466K | B1–C1 | Newspapers' video |
| News | BERNAMA TV (`@bernamatv502`), KiniTV (`@kinitv`) | 249K, 2.46M | B1–C1 | State news agency; Malaysiakini's video (mixed languages, tag per clip) |
| News (Singapore) | Berita Harian Singapura (`@BeritaHarianSG1957`), BERITA Mediacorp (`@beritamediacorp503`) | 11.6K, 11.2K | B2–C1 | Singapore Malay (C1 recognition) |
| Broadcast | TV3MALAYSIA Official (`@tv3malaysia`), Astro Malaysia (`@astromalaysia`) | 5.73M, 210K | B1–C1 | Drama and entertainment clips |
| Creator, comedy | ML Studios (`@mlstudiosmy`), matluthfi90 (`@matluthfi90`) | 1.75M, 491K | B2–C1 | Sketches, heavy colloquial speech and English mixing |
| Cooking | Khairulaming (`@khairulaming2508`) | 247K | A2–B1 | Popular cook; confirm this is the official channel |
| Sport | FAMTV Malaysia (`@FAMTVMalaysia`), Harimau Malaya (`@HarimauMalayaOfficial`) | 163K, 155K | B1–B2 | Football association, national team |

**Gaps:** no MalayPod101-style channel came up by search [V S17]; the official *Upin & Ipin*
channel (Les' Copaque) was not found among the results, only Indonesian, English and fan
channels. Check the producer's site before allowlisting.

### 3.2 Radio and TV

- **RTM** (public broadcaster): TV1, TV2, Berita RTM; https://www.rtm.gov.my and
  https://berita.rtm.gov.my reachable [V S18].
- **Media Prima:** TV3, TV9 and the Tonton streaming site (https://www.tonton.com.my reachable
  [V S18]).
- **Astro:** Astro AWANI and radio stations (Era, Sinar and others) through https://www.syok.my
  (reachable [V S18]; station line-up [I]).
- **IKIM.fm** (Islamic radio): site refused the script (403) [V S18]; religious content, tag.
- Dramas and films learners seek out [I]: P. Ramlee's classic films, *Upin & Ipin*, *Ejen Ali*,
  popular TV dramas. Official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S18]:
- **Astro Awani** https://www.astroawani.com and **Berita RTM** https://berita.rtm.gov.my: first
  choice for neutral broadcast news.
- **Bernama** https://www.bernama.com/bm/ : the national news agency.
- **Berita Harian** https://www.bharian.com.my, **Harian Metro** https://www.hmetro.com.my,
  **Utusan Malaysia** https://www.utusan.com.my, **Kosmo!** https://www.kosmo.com.my,
  **Sinar Harian** https://www.sinarharian.com.my: Malay-language press. Ownership and political
  leanings differ [I]; balance sources on political stories.
- **Malaysiakini (Malay edition)** https://www.malaysiakini.com/my: independent, partly
  paywalled [I].
- **Singapore:** **Berita Harian** https://www.beritaharian.sg (C1 recognition material).
- **Easy news:** none found [I]; Okiri's own graded rewrites fill the A2–B1 gap.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets;
this list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Malay-language pop is strong and mostly sung in Malay [I]. Channels found today [V S17]: Siti
Nurhaliza (`@sitinurhaliza`, 1.23M), Faizal Tahir (651K), Aina Abdul (547K), DOLLA
(`@DOLLAOfficialMY`, 408K, sings largely in English and Malay; check per song), 16 BARIS (226K,
hip hop), Joe Flizzow (155K), Ernie Zakri (145K), Hael Husaini (111K), SonaOne (50.3K), Ismail
Izzani (19K). Classics [I]: P. Ramlee, Sudirman, M. Nasir, Search, Wings; Yuna sings partly in
Malay. Embed official uploads only; two-line lyric limit (`social-song`). Rap and comedy carry
heavy colloquial speech and English: B2–C1, tagged.

### 3.5 Podcasts

- Safwan Nazri Podcast (`@Safwannazripod`, 896K), The Chic Code (`@TheChicCodePodcast`, 286K),
  Lets Get It Podcast (31.2K) [V S17]: conversational Malay with English mixing; B2–C1.
- Political podcasts exist and are popular [I]; never auto-published (§6).

### 3.6 Marketing fit

- **Duolingo teaches no Malay course** (Malay is a source language only) [V-doc:
  `language-opportunity-research.md`]. The gap is real.
- Demand 2, opportunity 3 in Okiri's scoring; "berita terkini malaysia" searches show a median
  of about 75K views [V-doc: same file].
- **Audiences** [I]: expats and long-stay residents in Malaysia; partners and families in mixed
  marriages; Singaporeans (Malay is Singapore's national language); heritage learners abroad;
  Indonesian speakers who want Malaysian usage (a C1 bridge); English speakers working with
  Malaysian teams.
- `social-viral` hooks: spoken vs textbook Malay (*tak* vs *tidak*), Malaysian vs Indonesian
  words, *lah* and the particles. Affectionate, never mocking (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe v3** (Malay "Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `ms`. 4. **Own:** a Malaysian Whisper fine-tune (mesolitica publishes Malaysian STT datasets [V S12]; models and licences to check) or Omnilingual | Scribe [V S1]; Deepgram [V S3]; YT automatic captions for Malay [I] (verify) |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `zsm_Latn` (84.9 h, CER 1.4, Apache-2.0). **MMS-1b-all** adapter `zlm` (CC BY-NC, pre-commercial) | [V S6], [V S7] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 `multi`**, which lists Malay [V S3]; if it returns per-word language tags for `ms`, set `ms: "liveTagged"` (the best fit, since learners and natives mix Malay and English); (b) **Nova-3 `ms`** monolingual as `liveTarget`; (c) **Scribe v3 Live** multilingual mode. LLM span detection after every session, as every tier | [V S3]; per-word tags to test [I] |
| **ElevenLabs Agents** | **Not in `agentLanguages`** [V S8]. Test by creating a test agent, as was done on 8 December for the others; until then, calls use the chunked journal path | [V S8]; test [I] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live; Flash v2.5 also supports Malay). Library voices with accent labels `ms-malaysian` (Ijam, Luqman, Firdaus, Haziq, Adli Halim and others) and `ms-standard` (Farisan and others), some described as code-switching naturally with English: standard voices for teaching, code-switching voices for B2+ scenes. 2. **Azure** Yasmin, Osman, Osman HD. 3. **MMS-TTS** `zlm` (CC BY-NC; benchmark only) | [V S2], [V S9, read-only search, no credits], [V S5], [V S7] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual (Apache-2.0) as the commercial replacement for MMS. Scored: final glottal stop, *ng* and *ny*, schwa vs *é*, inserted vowels in loans. Feedback only: intonation, particles, final *-a* (both norms accepted). Azure pronunciation assessment lists `ms-MY` and can serve as a benchmark | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate as a cross-check (Malay supported [I]); DeepL coverage of Malay to check [I] | [I] |

**Bake-off (LX-2), before launch:** 40 real clips (news, vlogs, comedy with English mixing, one
Singapore clip), 40 FLEURS `ms_my` sentences and 50 learner lines; systems: YT captions, Scribe
v3, Deepgram Nova-3 (`ms` and `multi`), Omnilingual, MMS. Score WER and CER, the WER on spoken
forms (*tak*, *nak*, *dah*, *je*), and the accuracy of English-span tagging separately [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4), as for Indonesian
[V-doc]. Malay is well represented in LLM training data [I], but the main failure mode is
specific.

**Known failure modes** [I], checked by the automated audits:
- **Indonesian words, spellings and pronouns in Malay text** (*mobil*, *kantor*, *gratis*, *kamu*
  used as in Indonesia): the Indonesian flag in §2.2, on every generated item;
- **written-register Malay where speech would use spoken forms** (*tidak*, *hendak*, *adalah*
  in a casual dialogue): a register rule in the generation prompt, per level;
- address errors: *kamu* or *awak* to an older person where a title is expected;
- religious formulas used flippantly or by the wrong character.

**Kiri's Malay persona** *(judgement)*: addresses the learner by name, with *awak* sparingly; uses
spoken forms with the written form shown at A1–B1; mixes English only from B2 and only when the
learner does; never uses *aku/kau* unless the learner chooses a casual style. A native reviewer
samples generated content during the launch window as a quality step, not a beta label.

**Translation:** Google Translate supports Malay [I]; use it as a cross-check, never as the
source of shared content.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Race, religion and royalty (the "3R").** These are the most sensitive topics in Malaysian
  public life, with legal exposure under the Sedition Act and the Communications and Multimedia
  Act [I]. Every news, story or viral item touching them goes on the `social-checks` never-auto
  list and needs a native reviewer.
- **Islam.** Most Malay speakers in Malaysia are Muslim, and religious formulas are part of
  daily speech. Teach them with respect (`everyday-religious-formulas`); no jokes about faith,
  prayer or religious dress; scenario defaults are halal (no pork or alcohol in Malay scenes
  unless the learner sets them up) *(judgement)*; avoid scheduling food-focused marketing as the
  headline during Ramadan daylight hours *(judgement)*.
- **Malay belongs to all Malaysians.** It is the national language of Chinese, Indian, Sabahan,
  Sarawakian and Orang Asli Malaysians too. Show speakers from every community, and never frame
  Malay as one ethnic group's language only.
- **Festivals:** Hari Raya Aidilfitri, Chinese New Year, Deepavali, Christmas, Gawai and
  Kaamatan are all Malaysian; the open-house culture is a good theme.
- **Malaysia and Indonesia.** Present them as two standard forms of one language. Avoid the
  recurring cultural-ownership quarrels over songs, dances and dishes; never rank one variety
  above the other.
- **Manglish and mixing:** describe it as part of Malaysian life, never as broken language.
- **Royal institutions:** neutral, respectful treatment; no satire.
- **Socially and legally sensitive topics** beyond the 3R (some social and sexual topics are
  legally restricted in Malaysia [I]): never auto-published.
- **Regional Malay** (Kelantan, Terengganu, Sabah, Sarawak): affectionate, never the butt of
  the joke.

**Community partners:** Malay-as-a-foreign-language teachers at Malaysian universities as
reviewers [I]; DBP as the reference for spelling (a source, not an endorser); Malaysian creators
for permission questions on clips.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Indonesian contamination** in generated text [I] | Content Malaysians notice at once | Indonesian flag on every item; native few-shots; reviewer sample |
| **Spoken–written gap** | Learners who sound like a textbook; graders that mark spoken forms wrong | Spoken forms from A1; pair table; grader equivalence |
| **English mixing** in captions and taps | Wrong taps, polluted frequency list | English-span tagger; bake-off scores tagging |
| **3R sensitivity** | Legal and trust risk | Never-auto list; balanced outlets; native review |
| **Dataset licences:** Malaysian speech sets with no licence or NC; MALINDO Morph licence conflict | Legal exposure | Use cleared sources only for the product list; ask authors; NC sets for evaluation only |
| **Agents untested** for Malay | Calls and scenarios may not run on Agents | Test now; chunked path as fallback |
| **Thin open read-speech data** (Common Voice 0.4 h) | Fewer free test sets | FLEURS and real-clip test sets instead |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:** native reviewers; the spoken frequency list and
pair table; bake-off results, the `ms` recogniser entry and the Agents test; the allowlists and
3R rules; few-shots and the Indonesian check; the pronunciation card; authored content for 199
concepts; store listing, marketing copy and the Malay social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (Malaysian standard; one teacher of Malay as a foreign language; reviewers from more than one community). Verify the map's forms and judgement calls 1–7 | 3–5 days reviewer time | — |
| 2 | **Add `ms` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no special keys, typed-answer rules | 1 day | — |
| 3 | **Agents test** for `ms`; record the result next to `agentLanguages` | 0.5 day | 2 |
| 4 | **Channel and news allowlist** from §3, reviewed; tag level band, variety (MY, SG, ID) and mixing | 2 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction, English-span tagging | 1–2 days (shared infrastructure) | 2 |
| 6 | **Analyser and frequency list** (licence checks, MALINDO Morph or Malaya, spoken sources, pool), pair table, Indonesian flag | 8–10 days | 4, 5 |
| 7 | **LX-2 bake-off** → set `speak.routing.recognisers.ms` | 2–3 days | 5 |
| 8 | **LLM setup:** few-shots, register rules per level, Indonesian check, address rules | 2–3 days | 1, 6 |
| 9 | **Grader rules:** spoken–written equivalence, dropped *meN-*, *di-* spelling notes, chat spellings in informal tasks, Indonesian flag | 3–4 days | 6 |
| 10 | **Concept bundle and content:** load 199 rows; author A1–B1 first (129 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 8, 9 |
| 11 | **Kiri and Agents:** Malay persona, voice choice (an `ms-malaysian` library voice), scenarios with halal defaults | 2 days | 3, 7, 8 |
| 12 | **Pronunciation card:** MMS scoring with Omnilingual fallback; reference audio in both final-*a* norms | 4–6 days | 6 |
| 13 | **Marketing:** Malay accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks` with the 3R rules, store listing | 3–5 days | 4, 11 |
| 14 | **Launch audit:** native review of a sample from every content type | 2 days | all |

**Rough total:** about 50–70 working days across parallel tracks [I]. Steps 5, 6 (analyser),
7 and 12 overlap heavily with Indonesian; doing both together saves roughly a third of that work
[I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Malay `msa` in "Excellent (≤ 5% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Malay `ms` in v4, v4 Turbo, v3; Multilingual v2 list includes Malay; Flash v2.5 = v2 languages plus three): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Malay `ms` in Nova-3 monolingual and in the Nova-3 multilingual list; also Nova-2): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: `ms-MY` STT; TTS `ms-MY-YasminNeural`, `ms-MY-OsmanNeural`, `ms-MY-Osman:DragonHDLatestNeural`; `ms-MY` in the pronunciation-assessment tab (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`zsm_Latn` 84.9 h, CER 1.4): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S7 | MMS-1b-all model files (adapter `zlm`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (`zlm` Malay: ASR, TTS, LID; `zsm` LID only): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-zlm` returned 200 |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `ms` in neither `agentLanguages` nor `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `ms`, professional voices; read-only, no credits): 40 voices on the first page, more available |
| S10 | *Sebutan baku* history (secondary): NIE Singapore repository https://repository.nie.edu.sg ; NTU/NIE news item "Singapore Malay pronunciation" https://www.ntu.edu.sg/nie/news-events/news/detail/singapore-malay-pronunciation--when-the-standard-is-no-longer-fully-standard ; January 2000 statement https://www.limkitsiang.com/archive/2000/jan00/lks0137.htm (all via search) |
| S11 | Dewan Bahasa dan Pustaka https://www.dbp.gov.my and PRPM https://prpm.dbp.gov.my (HTTP 200) |
| S12 | Hugging Face dataset API (licence tags): `BabelSpeech/50hours_Malay_Real-world_Colloquial_Conversation_and_Monologue_Speech_Dataset` (apache-2.0), `mesolitica/pseudolabel-malaysian-youtube-whisper-large-v3` (none), `malaysia-ai/Malaysian-STT` (none), `malaysia-ai/malay-conversational-speech-corpus` (none; 3,241 rows), `malaysia-ai/malaysian-podcast-youtube` and `malaysia-ai/malaysian-dialects-youtube` (cc-by-nc-4.0): https://huggingface.co/api/datasets?search=... |
| S13 | FLEURS data folders (`data/ms_my` present): https://huggingface.co/api/datasets/google/fleurs/tree/main/data |
| S14 | Common Voice language stats (`ms`: 0.4 validated hours, 87 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | MALINDO Morph dataset card (CC BY 4.0) https://huggingface.co/datasets/SEACrowd/malindo_morph ; conflicting CC BY-NC-SA 4.0 listing https://github.com/keyreply/Malay-NLP-Dataset (via search) |
| S16 | PyPI metadata: `malaya` 5.1.1 (MIT), `PySastrawi` 1.2.1 (MIT), `stanza` 1.15.1 (Apache-2.0): https://pypi.org/pypi/<name>/json |
| S17 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S18 | News and broadcaster sites fetched by script for HTTP status: astroawani.com, bharian.com.my, hmetro.com.my, utusan.com.my, sinarharian.com.my, kosmo.com.my, bernama.com/bm, malaysiakini.com/my, berita.rtm.gov.my, rtm.gov.my, tonton.com.my, syok.my, beritaharian.sg (all 200); ikim.gov.my (403); era.je (502) |
| — | Repository: `docs/language-opportunity-research.md` (Malay row), `docs/launch-languages.md` §2–3, `docs/vocabulary-frequency-plan.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/ms.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Leipzig and OPUS could not be reached today. Nothing in the repository changed except this file
and `docs/curriculum/ms.md`.
