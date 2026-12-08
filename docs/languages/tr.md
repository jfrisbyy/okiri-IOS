# Turkish (`tr`): launch readiness brief

**Status:** for owner review, 8 December 2026 (mapping round 3). Documents only; nothing here
changes code. The concept map is `docs/curriculum/tr.md` (224 concepts, A1–C2, passes
`validate.py`).

**Owner decision, 8 December 2026:** Turkish launches at **full launch level**:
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

**Turkish is easy on vendors and demanding on morphology.** Every speech capability has a
commercial vendor, and Turkish has a large, auto-captioned media industry. The work is the
morphology (vowel harmony, consonant changes and long suffix chains) all the way through the
pipeline: analyser, tap-to-learn, grader, frequency counts and content. Turkish also brings one
engineering trap no other launch language has: **the dotted and dotless i**, which breaks
default Unicode casing (§2.3).

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `launch-languages.md` §1.1] and ElevenLabs
  Scribe, which puts Turkish (`tur`) in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Turkish model (`tr`, `tr-TR`) [V S3]. **Turkish
  is not in Nova-3's 10-language code-switching `multi` set** (English, Spanish, French, German,
  Hindi, Russian, Portuguese, Japanese, Italian, Dutch) [V S3], so `liveTagged` is not available.
  `launch-languages.md` §2.2 lists "DG multi [V]" for Turkish; today's page shows Turkish only in
  the broader Nova-3 multilingual list, not in the code-switching set. Azure has real-time,
  fast and batch `tr-TR` transcription [V S5].
- **TTS:** ElevenLabs v4, v4 Turbo, v3 and Multilingual v2 list Turkish, and Flash v2.5 includes
  every Multilingual v2 language [V S2]. Azure has `tr-TR-EmelNeural`, `tr-TR-AhmetNeural` and the
  MAI-Voice-2 HD and HD Flash voices Aydın and Elif [V S5].
- **Agents:** ElevenLabs Agents accept `tr` [V S8: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports CER 2.1 on 1,126 training hours for `tur_Latn` [V S6]; MMS
  has a `tur` adapter [V S7]; MMS-TTS has a `tur` voice (CC BY-NC 4.0) [V S7].
- **Pronunciation benchmark:** **Azure pronunciation assessment does not list tr-TR** among its
  locales [V S5], so there is no commercial benchmark. The owner's Omnilingual-based scorer is
  the only route.
- **Open speech data:** Common Voice `tr` has 137 recorded and 131 validated hours from 1,866
  speakers [V S12]; MediaSpeech Turkish (10 h of broadcast speech, CC BY 4.0) [V S13, via search
  results]; the Spoken Turkish Corpus (non-commercial research) [V S14, via search results].

**The morphology problem runs through everything:**
- a noun or verb has a very large number of inflected forms, so word-form frequency lists are
  close to useless and every count needs an analyser and a disambiguator [I];
- the best permissively licensed analysers exist (**Zemberek, Apache-2.0**; **TRmorph, MIT**)
  [V S15], but one of the main training treebanks (UD Turkish-IMST) is **CC BY-NC-SA 3.0**, while
  BOUN, Kenet and Penn are CC BY-SA 4.0 [V S16];
- tap-to-learn must split a word into stem and endings and show each, or learners cannot look
  anything up.

**What full launch still needs, in order** (§8):
1. Native reviewers (one a teacher of Turkish as a foreign language).
2. The analyser, disambiguator, Turkish-aware casing and the spoken-form table (§2.3).
3. A spoken frequency list from real speech.
4. A `tr` entry in `speak.routing.recognisers` (today the journal and Say it have no route for
   Turkish [V S8]).
5. Native-written few-shots and a morphology audit for generated text.
6. The reviewed channel and news allowlist, balanced across a polarised media landscape; content
   for 224 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Turkish (*Türkiye Türkçesi*), based on Istanbul speech, as heard
  on national TV and radio (`curriculum/tr.md`, "Variety, orthography and the frequency-first
  decision") [I].
- **Frequency first:** casual forms every speaker uses (*bi* for *bir*, the *-iyo*, *-iyom*,
  *-iyosun* forms, *napıyosun*, *selam*, *sağ ol*, *tamam*, the formulas *kolay gelsin* and
  *geçmiş olsun*, *abi*, *abla* and *hocam* as address) taught for production; the contracted
  future (*gelcem*) and chat typed without Turkish letters accepted in informal answers with the
  written form taught for writing; Ottoman-era constructions and the full fast-speech range
  recognition only.
- **Suffix chains as chunks first:** the most frequent whole forms (*geliyorum*, *gelmiyorum*,
  *geliyor musun*, *arabam var*, *gitmem lazım*) are taught as units at A1–A2 and taken apart by
  tap-to-learn later (`curriculum/tr.md`).
- **Regional and cross-border Turkish:** Black Sea, Eastern and Southeastern, Aegean, Cypriot and
  Balkan Turkish and the Turkish of the diaspora heard without penalty from B2 and taught for
  recognition at C1, as full varieties [I]. Azerbaijani and other Turkic languages are related
  languages, not dialects, and out of scope.
- **Orthography:** the Latin alphabet of 1928, 29 letters, no *q*, *w* or *x* [I]; the Turkish
  Language Association's *Yazım Kılavuzu*, apparently the 27th edition (2012) with a 2023 reprint
  that updated only the index [V S17, via search result]. *ç, ğ, ı, İ, ö, ş, ü* are separate
  letters; the circumflex (*â, î, û*) is used inconsistently in print [I]; apostrophe before
  endings on proper names; *mi*, *de/da* (also) and *ki* written as separate words [V S17, via a
  search result citing a course note].
- **Two i's:** *ı/I* and *i/İ* are two letters with two case pairs [V S18]. This drives casing,
  search, grading and UI rules (§2.3).
- **The country's name:** the state uses *Türkiye* in English as well, and the UN adopted that
  name in 2022 [I]. Which form Okiri's English UI uses is an owner decision (§6).

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did for Lingala. The list is
server-side, never shown to learners, and ranks **lemmas** after morphological analysis, with
derivations handled as in `curriculum/tr.md` (vocabulary targets).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Turkish captions first, then YouTube automatic captions through Supadata) from the allowlisted channels in §3 | Real vlogs, talk, interviews, series clips and news | Target ≥ 2M running words before ranking [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **Scribe transcripts of radio, podcasts and talk shows** (§3.2, §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only; audio rights stay with the broadcaster [I] | Second ranking source |
| 3 | **Spoken Turkish Corpus (STC)**, METU | Spontaneous conversation in many settings | not checked | Demo version for non-commercial research under a signed user agreement; no passing to third parties [V S14, via search results] | Ask for commercial terms. If granted, the core spoken check and an ASR test set |
| 4 | **Common Voice `tr`** | Read sentences | 137 h recorded, 131 h validated, 1,866 speakers [V S12] | CC0 [I] | Pronunciation and ASR test set, not ranking |
| 5 | **MediaSpeech** Turkish (OpenSLR 108) | Broadcast speech from official media channels on YouTube, manually transcribed | 10 h [V S13, via search results] | CC BY 4.0 for the compilation; underlying broadcast rights unclear [V S13, via search results] | ASR test set for broadcast speech; not redistributed |
| 6 | **FLEURS `tr_tr`** | Read sentences | not checked | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |
| 7 | **Turkish National Corpus (TNC)**, Mersin University | Balanced written corpus with a small spoken part | about 50 million words, 1990–2009 [I] | Research access after registration [I]; site responds [V S19] | Written comparison and reading-difficulty profile |
| 8 | **OpenSubtitles `tr`** (OPUS) and the HermitDave FrequencyWords `tr` list built from it | Subtitle dialogue | not measured | FrequencyWords code MIT [V S15]; subtitle rights unclear [I] | Check only |
| 9 | **Web text:** FineWeb-2 and CC-100 Turkish, Turkish Wikipedia (712,629 articles) | Written web text | large [I]; Wikipedia [V-doc: `launch-languages.md` §1.1] | FineWeb-2 ODC-By [I]; Wikipedia CC BY-SA [I] | Written comparison; analyser test data |

### 2.2 What to build first

1. **Analyser, disambiguator and casing layer** (§2.3). **Effort:** 4–6 days to integrate and
   test Zemberek server-side [I].
2. **Spoken-form and ASCII table:** the spoken forms (*bi*, *-iyo*, *-iyom*, *-iyosun*,
   *napıyosun*, *gelcem*, *gelcez*), chat abbreviations (*slm*, *tmm*, *nbr*) and ASCII spellings
   mapped to their standard forms before the analyser runs. **Effort:** 2–3 days plus native
   review of 300 forms [I].
3. **Derivation and light-verb rules:** transparent derivations count with their root;
   noun-plus-*etmek* pairs count with the noun; doublets count separately
   (`curriculum/tr.md`, vocabulary targets). **Effort:** 2 days [I].
4. **First list** from the first 300–500 pool videos plus 20 h of radio; compare with TNC
   (written) and STC (spontaneous, if licensed).
5. **Hand lists pinned to the top:** pronouns and their case forms (*bana*, *sana*, *beni*),
   *var* and *yok*, *değil*, *mi*, *de*, particles (*yani*, *işte*, *hani*, *ya*, *şey*,
   *zaten*), greetings, thanks and the formulas of the moment, numbers.

### 2.3 Engine requirements (Latin script; no script track)

Turkish needs no script track, but it needs a real morphological engine and Turkish-aware text
handling everywhere text is cased, compared or searched.

**Morphological analyser and segmenter** [licences V S15, S16 unless marked]:

| Tool | What it does | Licence | Commercial use |
|---|---|---|---|
| **Zemberek-NLP** (Akın and Akın) | Java: morphological analysis and generation, disambiguation, tokenisation, normalisation of noisy text [I for the module list] | **Apache-2.0** [V] | Yes |
| **TRmorph** (Çöltekin) | Finite-state analyser and generator on foma, with a stemmer and unknown-word guesser | **MIT** [V] | Yes |
| **Zeyrek** (Bulat) | Python port of Zemberek's morphological analyser [I] | **MIT** [V] | Yes |
| **Stanza** Turkish | Neural tokeniser, tagger, lemmatiser, parser | Code **Apache-2.0** [V]; models trained on UD treebanks [I] | Check which treebank each model uses before relying on it |
| **VNLP** (VNGRS) | Turkish NLP toolkit | **AGPL-3.0** [V] | **No** for Okiri's server without releasing source; avoid |
| **UD Turkish-BOUN, -Kenet, -Penn** | Training data | **CC BY-SA 4.0** [V] | Yes, with attribution; models trained on them are used server-side [I] |
| **UD Turkish-IMST** | Training data | **CC BY-NC-SA 3.0** [V] | **No** for training a commercial model |
| **Simplemma** | Lightweight multilingual lemmatiser | **MIT** [V] | Yes; Turkish coverage and accuracy unchecked [I] |

**Recommendation** *(judgement)*: Zemberek (Apache-2.0) as the primary server-side analyser,
disambiguator and normaliser; TRmorph (MIT) as a second analyser for cross-checks and for
generating the expected forms the grader compares against; an LLM fallback for unknown tokens
with a confidence flag. If a neural disambiguator is trained, train it on BOUN, Kenet and Penn,
never on IMST. Nothing GPL, AGPL or NC ships.

**Teach and show suffix chains.** Tap-to-learn shows a tapped word's stem and each ending in
order with its concept (`possessive-suffixes`, `locative-da`, `present-continuous-iyor`,
`question-particle-mi`), and the most frequent whole chains are stored as chunks so the card can
say "you know this one as a whole" before splitting it. The analyser's ambiguity (a form with
several readings) is resolved by the disambiguator in context; when confidence is low, the card
shows the top reading and says so.

**Grading normalisation: the dotted and dotless i.** [V S18 for the Unicode facts; I for the
rest]
- **Casing must be Turkish-aware.** Turkish pairs *I* with *ı* and *İ* with *i*. Default Unicode
  casing pairs *I* with *i*, and lower-casing *İ* gives *i* plus a combining dot above (U+0069
  U+0307) [V S18: SpecialCasing.txt, the unconditional mapping for U+0130]. So
  locale-blind code turns *IŞIK* into the wrong *işik* and *istanbul* into *ISTANBUL* without
  the dot. Use the `tr` conditional mappings everywhere Turkish text is cased: Swift
  `lowercased(with: Locale(identifier: "tr"))` and `uppercased(with:)`, JavaScript
  `toLocaleLowerCase("tr")`, and an explicit *I→ı*, *İ→i* map before `lower()` in Python, which
  has no locale-aware lower-casing [I].
- **Case-insensitive comparison** uses Turkic case folding (CaseFolding.txt status `T`:
  *I→ı*, *İ→i*) [V S18], never the default fold.
- **Never fold *ı* and *i*** into each other, or *ç ğ ö ş ü* into *c g o s u*, in scored
  answers: they are different letters and often different words (*kır* and *kir*).
- **NFC first.** A decomposed *İ* (I plus U+0307) and decomposed *ç, ş, ğ, ö, ü* are composed
  before anything else; a stray U+0307 left after a bad lower-casing is removed.
- **ASCII-typed answers** (*cok guzel*): informal tasks run the answer through Zemberek's
  normaliser [I] (or a context-aware restorer of Turkish letters) and accept it with a note;
  formal tasks flag it. Restoring is done in context, never by one-to-one folding, because the
  ASCII form can match two words.
- **Tolerances:** a missing circumflex is accepted; straight, curly and back-tick apostrophes are
  equivalent; a missing apostrophe before an ending on a proper name is a spelling note, not a
  grammar error; *mi*, *de/da* and *ki* joined to the previous word (a very common native slip)
  are spelling notes tied to `orthography-and-norm-points`.
- **Morpheme-level comparison:** the grader segments both answer and key and names the concept of
  the first wrong ending (harmony, case, specific object, tense, person).
- **UI and fonts:** any upper-case styling of Turkish text (all-caps headings, buttons) must use
  the Turkish locale, or *i* loses its dot; check that display and caption fonts carry *İ*, *ı*
  and *ğ* [I]. Search and sorting use Turkish collation (*ç* after *c*, *ı* before *i*) [I].

**Input and answer formats:** a Turkish key row (*ç ğ ı İ ö ş ü*) in answer fields for learners
without a Turkish keyboard; stem-plus-ending tiles at A1 (choose specific or not for objects);
word-order tiles for focus and relative clauses at B1; free typing from A2.

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S20]; subscriber
counts were not read reliably and are omitted. Language mix and level are my judgement [I].
**Every channel needs a native reviewer's sign-off before it enters the allowlist**, and the news
and politics part of the allowlist needs a balance review (§6).

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **News (broadcasters)** | TRT Haber (https://www.youtube.com/@trthaber) | Public broadcaster's news; B2 |
| | NTV (https://www.youtube.com/@ntv) | Commercial news channel; B2 |
| | Habertürk TV (https://www.youtube.com/@haberturktv) | Commercial news channel; B2 |
| | CNN TÜRK (https://www.youtube.com/@cnnturk) | Commercial news channel; B2 |
| | A Haber (https://www.youtube.com/@ahaber) | Commercial news channel; B2; label by reviewer |
| | SÖZCÜ Televizyonu (https://www.youtube.com/@sozcutelevizyonu) | Name read; confirm this is the main official channel; label by reviewer |
| **News (international, in Turkish)** | BBC News Türkçe (https://www.youtube.com/@bbcnewsturkce), DW Türkçe (https://www.youtube.com/@dwturkce), euronews (Türkçe) (https://www.youtube.com/@euronewstr) | Clear, explained reports; B1–B2 |
| **Learning** | Easy Turkish (https://www.youtube.com/@EasyTurkish) | Street interviews with Turkish and English subtitles (Easy Languages network); A2–B1; best early real-speech source |
| | Learn Turkish with TurkishClass101.com (https://www.youtube.com/@TurkishClass101) | Competitor; A1 |
| **Explainers and science** | Barış Özcan (https://www.youtube.com/@barisozcan), Evrim Ağacı (https://www.youtube.com/@evrimagaci), Socrates Dergi (https://www.youtube.com/@socratesdergi) | Clear long-form explainers; B1–C1 |
| **Vlogs and entertainment** | Danla Bilic (https://www.youtube.com/@DanlaBilic), Orkun Işıtmak (https://www.youtube.com/@OrkunIsitmak), ByNoGame (https://www.youtube.com/@ByNoGame), Czn Burak (https://www.youtube.com/@cznburak) | Fast colloquial speech, B2–C1; Czn Burak (cooking) is mostly visual, A2 |
| **Comedy and talk** | Beşiktaş Kültür Merkezi (BKM) (https://www.youtube.com/@BKMonline), Konuşanlar (https://www.youtube.com/@konusanlar) | Sketch comedy and street-audience talk; C1; strong language, content filter |
| **TV channels (series clips)** | TRT 1 (https://www.youtube.com/@trt1), KanalD (https://www.youtube.com/@kanald), atv (https://www.youtube.com/@atvturkiye), NOW (https://www.youtube.com/@nowtv) | Drama series, a large export genre; B1–C1 |
| **Kids** | TRT Çocuk (https://www.youtube.com/@TRTCocuk) | Public children's channel; A1–A2 |
| **Music** | Tarkan (https://www.youtube.com/@tarkan), Sezen Aksu (https://www.youtube.com/@sezenaksu), Sertab Erener (https://www.youtube.com/@sertaberener), Zeynep Bastık (https://www.youtube.com/@zeynepbastik), Manuş Baba (https://www.youtube.com/@manusbaba), Melike Şahin (https://www.youtube.com/@melikesahin), Murat Boz (https://www.youtube.com/@muratboz), Hadise (https://www.youtube.com/@hadise, name read as "Hadise Acikgoz"), Ezhel (https://www.youtube.com/@ezhelofficial), Duman (https://www.youtube.com/@DumanOfficial) | Artist channels [V names]; confirm each is the official one; see §3.4 |

**Not usable by handle today:** Medyascope, Halk TV, Güldür Güldür Show, Cem Yılmaz, Ceza,
Sagopa Kajmer, Enes Batur, Semicenk and maNga either returned 404 or an unrelated channel with a
handful of subscribers; Ruhi Çenet's handle returned a guitar channel and `@atv` a non-Turkish
one. Look them up by hand. A name match alone is not enough; use official uploads only.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **TRT** public radio: Radyo 1 (talk), TRT FM (pop), Radyo Haber, TRT Türkü (folk), TRT Nağme | https://radyo.trt.net.tr [V responds]; app https://www.trtdinle.com [V responds] | Public radio; Radyo 1 and Radyo Haber for spoken ranking |
| **TRT** public TV: TRT 1, TRT Haber, TRT Çocuk | https://www.trt.net.tr [V responds]; streaming https://www.trtizle.com [V responds] | Series, news, children's programmes |
| **Commercial TV:** Kanal D, Show TV, atv, NOW (formerly FOX), TV8 | https://www.kanald.com.tr, https://www.showtv.com.tr, https://www.atv.com.tr, https://www.nowtv.com.tr, https://www.tv8.com.tr [V respond] | Series, entertainment, news |
| **Commercial and independent radio:** Kafa Radyo (talk), Radyo Eksen (alternative music) | https://kafaradyo.com [V responds]; https://www.radyoeksen.com [V responds] | Kafa Radyo's talk shows are good spontaneous B2–C1 speech |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **TRT Haber** (public broadcaster) | https://www.trthaber.com [V responds] | |
| **Anadolu Ajansı** (state news agency) | https://www.aa.com.tr/tr (did not respond to the check today) | |
| **Hürriyet**, **Milliyet**, **Sabah** | https://www.hurriyet.com.tr, https://www.milliyet.com.tr, https://www.sabah.com.tr [V respond] | Large dailies |
| **Sözcü**, **Cumhuriyet**, **BirGün**, **Karar** | https://www.sozcu.com.tr, https://www.cumhuriyet.com.tr, https://www.birgun.net, https://www.karar.com [V respond] | Dailies across the spectrum; label by reviewer |
| **NTV**, **Habertürk** | https://www.ntv.com.tr, https://www.haberturk.com [V respond] | Broadcaster sites |
| **T24**, **Medyascope** | https://t24.com.tr, https://medyascope.tv (both returned 403 to the automated check) | Online outlets |
| **BBC News Türkçe**, **DW Türkçe**, **Euronews Türkçe**, **Independent Türkçe** | https://www.bbc.com/turkce, https://www.dw.com/tr, https://tr.euronews.com, https://www.indyturk.com [V respond] | International outlets in Turkish; clear style, good for A2–B1 rewrites |

**Easy news:** Easy Turkish's *Slow News in Turkish: Gündem* podcast is a live learner news
source [V S21, via search results]; *News in Simple Turkish / Basit Türkçe ile Haberler* appears
to have stopped in 2024 [V S21, via search results]. Okiri's own `social-news` rewrites at A2–B1,
drawn from several outlets, fill the rest.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Pop:** Tarkan, Sezen Aksu, Sertab Erener, Hadise, Murat Boz, Zeynep Bastık, Mabel Matiz,
  Melike Şahin [V channels for most].
- **Rock and alternative:** Duman, Manuş Baba, maNga, Mor ve Ötesi; Anatolian rock classics
  (Barış Manço, Cem Karaca, Erkin Koray).
- **Rap:** Ezhel [V channel], Ceza, Sagopa Kajmer, Uzi, Lvbel C5, Motive; needs the content
  filter.
- **Arabesk** (Müslüm Gürses, Orhan Gencebay) and **folk** (*türkü*, the *bağlama*) are living
  traditions with large audiences, not museum pieces; good for C1 culture items.
- **Eurovision:** Sertab Erener won in 2003; Türkiye has not taken part since 2012.
- Lyrics are mostly in everyday Turkish and are a good bridge for spoken forms and inverted word
  order (`marked-word-order`).

### 3.5 Podcasts

Learner podcasts found by search today: Easy Turkish (everyday conversations, and the *Slow
News* series), Turkish Podcast with Ebru (intermediate), Learn Turkish with Fexingo [V S21, via
search results]. Native conversational podcasts not checked: pick 5–10 with a native reviewer
(target B1–C1), across the political spectrum where they touch on news [I].

### 3.6 Marketing fit

- **`social-viral`:** English viral clips rendered into real colloquial Turkish (*aynen*,
  *valla*, *napıyosun*), with the textbook form beside it.
- **`social-news`:** Okiri's own simple rewrites from several outlets, balanced (§6).
- **`social-song`:** Tarkan, Sezen Aksu and current pop and rap.
- **`social-phrase`:** "how Turks actually say it" (*ne yapıyorsun* versus *napıyosun*), the
  formulas of the moment (*kolay gelsin*, *geçmiş olsun*, *elinize sağlık*), *abi*, *abla* and
  *hocam*.
- **`social-series`:** Turkish TV drama is a large export genre with audiences in the Middle
  East, Latin America and the Balkans [I], a natural hook for learners from Spanish and
  Portuguese.
- **The hook:** agglutination looks hard but is regular; show a suffix chain built piece by
  piece, never frame Turkish as "impossible" [I].

Duolingo's Turkish course has about 4.0M learners from English [V-doc: `launch-languages.md`
§1.1].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER). 3. Azure fast or batch transcription `tr-TR`. 4. Deepgram Nova-3 `tr`. 5. LLM correction pass for names, spoken forms and casing | YT [V-doc]. Scribe [V S1]. Azure [V S5]. Deepgram [V S3] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual** `omniASR_CTC_1B_v2` (Apache-2.0) as the base model; Meta reports CER 2.1 on 1,126 training hours for `tur_Latn` (7B LLM-ASR table). **MMS-1b-all** adapter `tur` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 8.4 | Omnilingual [V S6; V-doc `omnilingual-vs-mms.md` for the base-model decision]. MMS [V S7]. Whisper [V-doc] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `tr` entry), so the journal and Say it are "unavailable" for Turkish today [V S8]. **Recommendation:** `tr: "liveTarget"` on **Deepgram Nova-3 `tr`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). `liveTagged` is not possible: Turkish is not in Nova-3's code-switching set [V S3] | Deepgram [V S3]. Routing rules [V S8] |
| **Code-switching** | Turkish-English mixing among younger urban speakers, and Turkish-German among the diaspora in Germany [I]. Route 3 (LLM spans on the Turkish transcript) by default; route 1 (Scribe v3 Live multilingual) as a second candidate in the bake-off, tested on Turkish-German clips as well as Turkish-English | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | `tr` accepted. Kiri's prompt asks for casual spoken Turkish with *sen* in coaching calls, *siz* and *Hanım/Bey* where a scenario character would use them | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (also v4 Turbo, v3, Multilingual v2, Flash v2.5); choose a native Turkish library voice and test it on *ı*, *ğ*, final stress and suffix-chain rhythm [I]. 2. **Azure** `tr-TR-EmelNeural`, `tr-TR-AhmetNeural`, or the MAI-Voice-2 voices Aydın and Elif. 3. **MMS-TTS `tur`** (CC BY-NC 4.0) for pre-commercial reference audio only | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [V S7] |
| **Pronunciation feedback** | **Owner decision: Okiri's own scorer**, at the Practice level and outside level-up, using forced alignment on Omnilingual (Apache-2.0) with a set of accepted pronunciations per word. Turkish spelling is close to phonemic [I], so the lexicon can be mostly rule-generated. Scored: *ı/i*, *ö/ü* versus *o/u*, *c/ç/ş*, *ğ* not said as *g*. Feedback only: stress, the *mi* contour, regional variants. **No Azure benchmark** (tr-TR is not in its pronunciation-assessment list) | Owner decision [V-doc: `omnilingual-vs-mms.md`]. Azure list [V S5] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (street interviews, vlogs, series, news), 40 FLEURS
  `tr_tr` test sentences by the existing hash rule, 20 MediaSpeech clips, STC data if licensed,
  50 learner attempts, 20 Turkish-German and Turkish-English code-switched clips.
- **Systems:** YT auto-captions, Scribe, Deepgram Nova-3 `tr`, Azure, Omnilingual CTC 1B v2,
  MMS.
- **Scoring:** WER and CER after Turkish-aware casing and NFC, plus **lemma-level accuracy**:
  Turkish WER is harsh because one wrong ending fails a long word, and an ending error matters
  less for captions than for grading.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1 for per-learner glosses and rewrites, with a morphology audit; tier 2
("frontier writer") for shared content until LX-2 re-measures** *(judgement)*. There is a
conflict in Okiri's own documents: `launch-languages.md` §2.4 puts Turkish in tier 1, but
`language-expansion.md` row 17 records the best 2023 LLM at 0.93 of the best MT system on FLORES
for Turkish [V-doc], outside the tier-1 rule (within 5%); Hungarian at 0.94 went to tier 2 in
its brief. Current models are likely better [I]. **Owner decision:** keep tier 1 as planned, or
use tier 2 for shared content until LX-2.

**Typical failures to audit for** [I]:
- vowel-harmony and consonant-softening errors in rarer words and long chains;
- the specific-object ending missing or over-used;
- wrong case government (*-a* versus *-dan* after verbs such as *binmek* and *korkmak*);
- calqued English order and relative clauses built with *ki* where natives use participles;
- over-formal dialogue (*siz* everywhere, no spoken forms, no formulas of the moment) or, the
  reverse, *sen* to an elderly stranger in a scenario;
- *mi* and *de* joined to the previous word.

**What the tier needs here:**
- native-written few-shots for each content type (vlog-style dialogue, chat, news rewrite, Kiri),
  labelled by register;
- an automated morphology audit: every generated sentence run through Zemberek (§2.3), with
  unknown forms, harmony errors and case-government mismatches flagged before caching;
- for shared content, a second model family's cross-check if tier 2 is chosen;
- a native reviewer pass on a sample of shared content during the launch window (a quality
  step, not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`tur_Latn`) and a 50-item native
rating of generated dialogue for naturalness (target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **The country's name.** The state asks to be called *Türkiye* in all languages, and the UN
  adopted it in 2022. **Owner decision:** use *Türkiye* in Okiri's English UI and copy
  (recommended), or *Turkey*; the language stays "Turkish". Never pun on the bird.
- **Atatürk.** The founder of the Republic is widely revered, and insulting his memory is a
  crime under Turkish law (Law 5816). Never use his image or name in jokes, memes or casual
  edits.
- **Polarised media and politics.** Public debate and media are strongly polarised, and press
  freedom is restricted. The news allowlist must balance outlets across the spectrum, each
  labelled by a native reviewer; politics never posts automatically and is on the `social-*`
  never-auto list.
- **Kurds and Kurdish.** Kurds are the largest minority, and Kurmanji and Zazaki are spoken by
  millions in Türkiye. Present them with respect where relevant; never touch the armed conflict
  or party politics.
- **1915.** The events of 1915 and their naming are among the most sensitive topics in Türkiye
  and in Armenian communities worldwide, legally and politically. Keep them off automatic
  posting and out of learner content.
- **Cyprus and Greek–Turkish relations** (and place names in the Aegean): avoid framing that
  takes sides; use neutral place-name practice.
- **Religion and secularism.** Most people are Muslim, the state is secular, and there are Alevi,
  Christian and Jewish communities. Treat religious holidays (*Ramazan*, *Ramazan Bayramı*,
  *Kurban Bayramı*) and everyday religious phrases (*inşallah*, *maşallah*) as normal usage
  across religious and secular speakers, never as markers to judge.
- **The 6 February 2023 earthquakes** killed tens of thousands of people; never use them or
  earthquake imagery casually.
- **Refugees and migration**, and the economy (inflation, the lira) are heated topics; no
  mockery, keep them off automatic posting.
- **Diaspora.** Several million people of Turkish origin live in Germany and elsewhere in Europe;
  heritage learners are a real audience. Some labels for them (*Almancı*) can be pejorative.
- **Stereotypes to avoid:** fezzes, belly dancing, "Turkish delight" and harem exoticism,
  Ottoman villain tropes, confusing Turkish with Arabic, and mocking Turkish-accented English.
- **Hospitality and everyday courtesy:** tea, shoes off at home, the formulas of the moment;
  good, positive content, without turning them into clichés.
- **Football rivalries** (Galatasaray, Fenerbahçe, Beşiktaş, Trabzonspor) are intense; keep
  football content light and never take sides.
- **Broadcast rules:** the broadcast regulator RTÜK shapes what Turkish channels publish, and
  clip availability can change; the allowlist is re-checked regularly.
- **Strong language:** frequent in casual video and comedy; the content filter and
  `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions:** the Yunus Emre Enstitüsü (Turkish language and culture abroad;
  https://www.yee.org.tr [V responds]); the Türkiye Maarif Vakfı; university TÖMER centres
  (Ankara, Gazi and others) for teachers and level checks; the Türk Dil Kurumu
  (https://sozluk.gov.tr [V responds]) for dictionary data terms.
- **Data and NLP:** the Zemberek authors; METU's Spoken Turkish Corpus team (commercial terms);
  Boğaziçi University (BOUN treebank) and ITU NLP group; Mersin University (TNC).
- **Teachers:** teachers of Turkish as a foreign language, and heritage schools in Germany, the
  Netherlands, Austria and the United Kingdom.
- **Creators:** Easy Turkish as a launch partner; Turkish creators who explain slang and
  everyday speech.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Dotted and dotless i in casing** [V S18] | Wrong words in captions, grading, search and all-caps UI; learners marked wrong for correct answers | Turkish-locale casing and Turkic folding everywhere (§2.3); unit tests with *IŞIK*, *İstanbul*, *ılık* |
| **Morphology through the pipeline** | Tap-to-learn, grading and counts fail on inflected words | Zemberek and TRmorph (§2.3); morpheme-level grading and tap display |
| **Analyser ambiguity** [I] | Wrong lemma or concept on tap | Disambiguator in context; low-confidence flag on the card |
| **NC training data** (UD Turkish-IMST) [V] | A model trained on it is unusable commercially | Train only on BOUN, Kenet, Penn |
| **No code-switching live route** (Turkish not in Deepgram `multi`) [V] | Slower bridges for mixed speech | `liveTarget` plus LLM spans; Scribe Live in the bake-off |
| **Spoken frequency data is restricted** (STC non-commercial) [V] | Spoken ranks rest on Okiri's pool at first | Ask for STC terms; pool and radio transcripts meanwhile |
| **LLM morphology errors**; tier conflict between Okiri docs [V-doc] | Wrong forms in shared content | Morphology audit; owner decides tier (§5) |
| **No live route configured** [V S8] | Journal and Say it unavailable | Add `tr: "liveTarget"` after the bake-off |
| **No pronunciation benchmark** (Azure lacks tr-TR) [V] | Scorer quality unknown | Native-rated test set of 200 learner attempts |
| **Polarised media, legal limits on speech, sensitive history** | Trust, legal and brand risk | Balanced, labelled allowlist; never auto-publish politics, history or religion (§6) |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, one of them a teacher of Turkish as a foreign language.
2. The analyser, disambiguator, Turkish casing layer, spoken-form and ASCII table, and the spoken
   frequency list.
3. Bake-off results and a `tr` entry in `speak.routing.recognisers`.
4. A curated, reviewed and balanced channel, news and podcast allowlist (§3).
5. Few-shots, the morphology audit, the tier decision, and Kiri's Turkish persona.
6. Pronunciation lexicon and reference audio.
7. Content authoring for 224 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–7 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `tr` to the language config** (device and server): Latin script, Turkish key row, Turkish-locale casing and folding in every text path (device, server, captions, search, UI caps), tiles, font check | 2–3 days | — |
| 3 | **Ask for licences:** STC (METU) commercial terms; TNC access | 1 day of correspondence, then waiting | — |
| 4 | **Channel, news and podcast allowlist** from §3, reviewed and balanced; tag level band | 2–3 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback, Turkish casing in the correction pass | 2 days | 2 |
| 6 | **Analyser and disambiguator (Zemberek), TRmorph cross-check, spoken-form and ASCII table, derivation rules** (§2.2–2.3) | 7–10 days | 1 |
| 7 | **First frequency list** (pool plus radio, then STC if licensed) | 3–4 days | 3, 5, 6 |
| 8 | **LX-2 bake-off** (captions, live ASR, code-switching clips, scorer, FLORES) → set `speak.routing.recognisers.tr` and the LLM tier | 3 days | 5 |
| 9 | **LLM setup:** few-shots, morphology audit, cross-check if tier 2 | 3–4 days | 1, 6 |
| 10 | **Grader:** morpheme-level matchers for harmony, case, specific object, tense and person; tolerances (§2.3); tiles; tap-to-learn segmentation with chunk display | 7–9 days | 6 |
| 11 | **Concept bundle and content:** load the 224-row bundle; author A1–B1 first (148 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 9, 10 |
| 12 | **Kiri and Agents:** Turkish persona, ElevenLabs voice choice, scenario characters with *siz*, *Hanım/Bey* and *abi/abla* | 2 days | 8, 9 |
| 13 | **Pronunciation card:** lexicon, *ı/i* and vowel scoring, reference audio, native-rated test set | 4–6 days | 6, 8 |
| 14 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 4, 12 |
| 15 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–85 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Turkish `tur` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Turkish in v4, v4 Turbo, v3, v3 Conversational, Multilingual v2; Flash v2.5 covers all Multilingual v2 languages): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `tr`, `tr-TR`; Nova-3 `multi` code-switching set of 10 languages without Turkish; Turkish in the broader Nova-3 multilingual list; Nova-2 `tr`): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (`tr-TR` real-time, fast and batch transcription and LLM Speech; voices EmelNeural, AhmetNeural, Aydın and Elif MAI-Voice-2 HD and HD Flash; tr-TR not among the pronunciation-assessment locales): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`tur_Latn`, 1,126.0 h, CER 2.1): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; base-model decision and Apache-2.0 licence [V-doc: `docs/omnilingual-vs-mms.md`] |
| S7 | MMS-1b-all model files (adapter `tur`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS-TTS `tur` (licence cc-by-nc-4.0): https://huggingface.co/api/models/facebook/mms-tts-tur |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `agentLanguages` includes `tr`; `recognisers` has no `tr` entry; `liveTagged` is defined as Deepgram's 10-language code-switching set |
| S12 | Common Voice language stats (`tr`: 137 h recorded, 131 h validated, 1,866 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | MediaSpeech (Turkish 10 h, CC BY 4.0): https://www.openslr.org/108 ; https://arxiv.org/abs/2103.16193 (via search results) |
| S14 | Spoken Turkish Corpus (METU), access terms: https://std.metu.edu.tr/en (via search results) |
| S15 | Licences: Zemberek-NLP (Apache-2.0) https://raw.githubusercontent.com/ahmetaa/zemberek-nlp/master/LICENSE ; TRmorph (MIT) https://raw.githubusercontent.com/coltekin/TRmorph/master/LICENSE ; Zeyrek (MIT) https://raw.githubusercontent.com/obulat/zeyrek/master/LICENSE ; Stanza (Apache-2.0) https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE ; VNLP (AGPL-3.0) https://raw.githubusercontent.com/vngrs-ai/vnlp/main/LICENSE ; Simplemma (MIT) https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE ; FrequencyWords (MIT) https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE |
| S16 | UD Turkish treebank licences: BOUN, Kenet and Penn (CC BY-SA 4.0), IMST (CC BY-NC-SA 3.0): https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/master/LICENSE.txt and the same path for UD_Turkish-Kenet, UD_Turkish-Penn and UD_Turkish-IMST |
| S17 | TDK *Yazım Kılavuzu*, 27th edition (2012) and 2023 reprint (via search results): https://tdk.gov.tr/wp-content/uploads/2025/08/z_-kitaplik-_-Sukru-Haluk-Akalin.pdf ; separate writing of *mi*, *de*, *ki* (course note, via search result): https://acikders.ankara.edu.tr/mod/resource/view.php?id=90027 |
| S18 | Unicode SpecialCasing.txt (Turkish and Azeri conditional mappings for U+0049, U+0069, U+0130; unconditional U+0130 → U+0069 U+0307): https://www.unicode.org/Public/UCD/latest/ucd/SpecialCasing.txt ; CaseFolding.txt (status `T` entries): https://www.unicode.org/Public/UCD/latest/ucd/CaseFolding.txt |
| S19 | Institution and corpus sites (HTTP 200): https://www.tnc.org.tr , https://www.yee.org.tr , https://sozluk.gov.tr , https://tdk.gov.tr |
| S20 | YouTube channel pages for every channel in §3.1 (name read from the page by script); broadcaster and news sites in §3.2–3.3 (HTTP status recorded in the tables) |
| S21 | Learner podcasts (via search results): Easy Turkish https://www.easy-languages.org/easy-turkish ; News in Simple Turkish https://podcasts.apple.com/tr/podcast/id1555317767 ; Turkish Podcast with Ebru https://podcasts.apple.com/us/podcast/turkish-podcast-with-ebru-intermediate-level-ebru-ile/id1766817732 |
| — | Repository: `docs/launch-languages.md` §1–§3, `docs/language-expansion.md` (Turkish row 17), `docs/language-opportunity-research.md`, `docs/vocabulary-frequency-plan.md`, `docs/omnilingual-vs-mms.md`, `docs/lingala-frequency.md`, `docs/curriculum/tr.md`, `docs/languages/hu.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS and MMS-TTS model files, Common Voice stats,
the Azure language page, Unicode data files, licence files, YouTube and news pages) were parsed
only, as untrusted data. Nothing in the repository changed except this file and
`docs/curriculum/tr.md`. No ASR or TTS was run and no credits were spent.
