# Vietnamese (`vi`): launch readiness brief

**Status:** for owner review, 8 December 2026 (mapping round 3). Documents only; nothing here
changes code. The concept map is `docs/curriculum/vi.md` (200 concepts, A1–C2, passes
`validate.py`).

**Owner decision, 8 December 2026:** Vietnamese launches at **full launch level**:
- no beta label;
- content as immersive as French or Spanish;
- frequency first: the spoken forms natives actually use are taught, and forms natives rarely
  produce are recognition only;
- Northern (Hanoi) Vietnamese as the reference, Southern recognised in listening; tones taught from
  A1 with tone marks always shown (no fading aid).

This brief takes those decisions as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V computed]** computed today from a named open file (§9).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Vietnamese is easy on vendors and demanding on text handling.** Every speech capability has a
commercial vendor, Azure even has a pronunciation-assessment benchmark, and Vietnamese has a very
large media industry on YouTube. The work is the text: tones written as diacritics stacked on
vowel diacritics, two Unicode encodings of the same letters, two tone-mark placement styles, and
a script that spaces syllables, not words. Each of these breaks tap-to-learn, frequency counts,
search or grading if it is not handled once, centrally (§2.3).

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `launch-languages.md` §1.1] and ElevenLabs
  Scribe, which puts Vietnamese (`vie`) in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Vietnamese model (`vi`) and Nova-2 lists it too
  [V S3]. **Vietnamese is not in Nova-3's 10-language code-switching `multi` set** (English,
  Spanish, French, German, Hindi, Russian, Portuguese, Japanese, Italian, Dutch) [V S3], so
  `liveTagged` is not available. `launch-languages.md` §2.2 lists "DG multi [V]" for Vietnamese;
  today's page shows Vietnamese only in the broader Nova-3 multilingual list, not in the
  code-switching set. Azure has real-time, fast and batch `vi-VN` transcription [V S5].
- **TTS:** ElevenLabs v4, v4 Turbo, v3 and Flash v2.5 list Vietnamese; **Multilingual v2 does
  not** [V S2]. Azure has `vi-VN-HoaiMyNeural`, `vi-VN-NamMinhNeural` and the MAI-Voice-2 HD Flash
  voice Linh [V S5].
- **Agents:** ElevenLabs Agents accept `vi` [V S8: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports CER 5.4 on 1,024.8 training hours for `vie_Latn` [V S6],
  higher than Turkish's 2.1 on similar hours, probably because each tone error is a character
  error [I]. VinAI's PhoWhisper is BSD-3-Clause [V S9]. MMS has a `vie` adapter and MMS-TTS a `vie`
  voice (CC BY-NC 4.0) [V S7].
- **Pronunciation benchmark:** **Azure pronunciation assessment lists `vi-VN`** among its 33
  locales [V S5], so the owner's Omnilingual-based scorer has a commercial benchmark to be
  measured against. Whether Azure scores tones separately was not checked [I].
- **Open speech data:** Common Voice `vi` is small: 24 h recorded, 7.7 h validated, 424 speakers
  [V S10]. FLEURS (CC BY 4.0), GigaSpeech 2 (card: Apache-2.0) and CC BY 4.0 re-uploads of
  VLSP 2020, FPT Open Speech and LSVSC exist; VIVOS, Bud500 and viVoice are CC BY-NC-SA [V S11].

**The text problem runs through everything** (§2.3):
- **Syllables, not words:** spaces separate syllables, so a word segmenter is needed for taps,
  counts and grading. Permissive segmenters exist (**pyvi, MIT**; **underthesea, Apache-2.0**);
  the best-known toolkit, **VnCoreNLP, is GPL-3.0** and must not ship [V S12].
- **Two encodings of one letter:** 2,645 of the 50,000 entries in the OpenSubtitles-based
  Vietnamese list are not in NFC (1.35% of tokens), each a duplicate of a composed word [V
  computed]. Without NFC first, the same word is two words.
- **Two tone-mark placements** (*hòa*/*hoà*) and *i*/*y* variants (*kĩ*/*kỹ*) are both in real
  use [V computed]; grading accepts both.
- **A wrong tone mark is a wrong word,** not a typo, and text typed without marks is a common chat
  register that must be read but never produced in graded writing.

**What full launch still needs, in order** (§8):
1. Native reviewers (one Hanoi and one Ho Chi Minh City teacher of Vietnamese as a foreign
   language).
2. The text layer: NFC, tone-placement and i/y normalisation, the syllable-to-word segmenter, the
   mark-restoration and Telex/VNI input path (§2.3).
3. A spoken frequency list from real speech, counted in words, not syllables.
4. A `vi` entry in `speak.routing.recognisers` (today the journal and Say it have no route for
   Vietnamese [V S8]).
5. Native-written few-shots and a tone-mark and pronoun audit for generated text.
6. The reviewed channel and news allowlist (with the sensitivity rules of §6); content for 200
   concepts.

---

## 1. Dialect and orthography

- **Variety taught: Northern Vietnamese as spoken in Hanoi,** the variety of national
  broadcasting, with six tones (`curriculum/vi.md`, header) [I].
- **Southern Vietnamese** (Ho Chi Minh City, the Mekong delta, much of the diaspora) is
  recognised in listening from A2, with five tones (*hỏi* and *ngã* merged) and its own everyday
  words; Southern forms in a learner's answer are accepted, never marked wrong [I]. **Central
  Vietnamese** (Huế, Nghệ An, Hà Tĩnh) is recognition only, from C1. All three are full varieties
  of one language; none is "incorrect" [I].
- **Frequency first:** kinship pronouns (*anh*, *chị*, *em* and others), the particles *nhé*,
  *à*, *ạ*, *nhỉ*, *đi*, *rồi* and *chưa*, *ơi* to call someone, and the optional use of *đã*,
  *đang* and *sẽ* are taught for production; literary particles, headline grammar, classical
  texts and Southern fused forms are recognition only (`curriculum/vi.md`).
- **Orthography:** *chữ Quốc ngữ*, the Latin alphabet of 29 letters with vowel marks (breve,
  circumflex, horn) and five tone marks [I]. Spelling in school textbooks is set by Decision
  1989/QĐ-BGDĐT of 25 May 2018 [V S13, via search results]; its full text was not read.
- **Tone marks always shown:** every Vietnamese string Okiri displays carries its marks, at every
  level; there is no unmarked display mode and no fading aid (owner decision).
- **Two placements, one house style.** Old-style placement (*hòa*, *thủy*, *khỏe*) and new-style
  placement on the main vowel (*hoà*, *thuỷ*, *khoẻ*) both occur. In the OpenSubtitles-based list
  the old style is six to eight times as frequent (*hòa* 3,402 against *hoà* 445; *khỏe* 5,775 against
  *khoẻ* 912) [V computed S14]. A secondary page on the 2018 textbook rule describes the mark as
  going on the main vowel [V S13, secondary, with an inconsistent example]. **Owner decision with
  native reviewers:** which style Okiri displays. Both are always accepted.
- **i and y:** *kĩ*/*kỹ*, *lí*/*lý*, *tỉ*/*tỷ* alternate; the textbook rule keeps *i* in words such
  as *bác sĩ* and *tỉ lệ* [V S13, secondary]. Both accepted; one displayed.
- **Names:** Vietnamese names are written family name first (*Nguyễn Văn An*) and people are
  addressed by the given name with a kinship word (*anh An*) [I]; names keep their marks
  everywhere in the UI.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did for Lingala. The list is
server-side, never shown to learners, and ranks **words after segmentation**, not space-separated
syllables, with the counting rules of `curriculum/vi.md` §3.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Vietnamese captions first, then YouTube automatic captions through Supadata) from the allowlisted channels in §3 | Real vlogs, talk, interviews, series clips and news, Northern and Southern | Target ≥ 2M running syllables before ranking [I] | Counting only, never redistributed [I] | **Primary ranking source**, split by variety tag |
| 2 | **Scribe transcripts of radio, podcasts and talk shows** (§3.2, §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only; audio rights stay with the broadcaster [I] | Second ranking source |
| 3 | **OpenSubtitles `vi`** (OPUS) and the FrequencyWords `vi_50k` list built from it | Subtitle dialogue (much of it translated) | 50,000 syllable types [V computed S14]; 37.0M English–Vietnamese pairs [V-doc: `launch-languages.md` §1.1] | FrequencyWords code MIT [V S12]; subtitle rights unclear [I] | Check only; it is syllable-level and translation-heavy |
| 4 | **GigaSpeech 2** (Vietnamese part) | Transcribed YouTube and podcast audio | not checked | Hugging Face card says Apache-2.0 [V S11]; underlying audio rights unclear [I] | Spoken-text cross-check and ASR test material, not redistributed |
| 5 | **VLSP 2020 (100 h), FPT Open Speech, LSVSC** (re-uploads on Hugging Face) | Read and spontaneous speech with transcripts | not checked | Re-upload cards say CC BY 4.0 [V S11]; confirm against the original releases [I] | ASR and scorer test sets |
| 6 | **FLEURS `vi_vn`** | Read sentences | not checked | CC BY 4.0 [V S11] | ASR bake-off set |
| 7 | **Common Voice `vi`** | Read sentences | 24 h recorded, 7.7 h validated, 424 speakers [V S10] | CC0 [I] | Small; pronunciation test material only |
| 8 | **VIVOS, Bud500, viVoice** | Read and audiobook speech | not checked | **CC BY-NC-SA 4.0** [V S11] | Research comparison only; never train a shipped model on them |
| 9 | **Web text:** FineWeb-2 and CC-100 Vietnamese, Vietnamese Wikipedia (1,306,749 articles) | Written web text | large [I]; Wikipedia [V-doc: `launch-languages.md` §1.1] | FineWeb-2 ODC-By [I]; Wikipedia CC BY-SA [I] | Written comparison; segmenter test data |
| 10 | **UD Vietnamese-VTB** | Segmented, tagged and parsed sentences (converted from the VLSP treebank) | small [I] | **CC BY-SA 4.0** [V S12] | Segmenter evaluation set |

### 2.2 What to build first

1. **Text layer** (§2.3): NFC, tone-placement and *i*/*y* normalisation, segmenter. **Effort:**
   4–6 days [I].
2. **Variety and register table:** Northern–Southern word pairs (bowl, spoon, pork, corn, fruit,
   pineapple, ill, car, yes), Southern colloquial forms, and chat spellings (*k*, *ko*, *đc*, *j*
   and the like) mapped to standard words before counting. **Effort:** 2–3 days plus native review
   of 300 entries [I].
3. **Compound rules:** transparent compounds count with their parts; doubled words count with the
   base; Northern–Southern pairs count once (`curriculum/vi.md` §3). **Effort:** 2 days [I].
4. **First list** from the first 300–500 pool videos plus 20 h of radio, counted separately for
   Northern and Southern clips and merged; compare with the subtitle list (FW) and Wikipedia.
5. **Hand lists pinned to the top:** kinship pronouns, *không*, *có*, *là*, *rồi*, *chưa*, *được*,
   the particles (*à*, *ạ*, *nhé*, *nhỉ*, *đi*, *mà*, *chứ*, *thôi*), classifiers, numbers,
   greetings and thanks.

### 2.3 Engine requirements (Latin script; no script track)

Vietnamese needs no script track: it is Latin script, and every launch font that covers Vietnamese
carries the letters. It needs a **syllable-to-word segmenter** and **Vietnamese-aware text
normalisation** everywhere text is compared, counted, searched or graded.

**Syllable-to-word segmenter** [licences V S12 unless marked]:

| Tool | What it does | Licence | Commercial use |
|---|---|---|---|
| **pyvi** (Trần Việt Trung) | Python word segmenter and POS tagger [I for the model] | **MIT** [V] | Yes; check what data its model was trained on [I] |
| **underthesea** | Python toolkit: word segmentation, POS, NER, normalisation [I for the module list] | **Apache-2.0** for the code [V] | Yes for the code; **check each model's training-data licence** (VLSP data has research terms [I]) |
| **Trankit** | Neural pipeline with a Vietnamese model on UD VTB [I] | **Apache-2.0** code [V]; model trained on CC BY-SA data [V for VTB] | Yes, with attribution [I] |
| **Stanza** Vietnamese | Neural tokeniser, tagger, parser on UD VTB [I] | **Apache-2.0** code [V] | Yes, with attribution [I] |
| **PhoNLP** (VinAI) | Joint POS, NER and parsing on PhoBERT [I] | **BSD-3-Clause** [V] | Yes, but it depends on PhoBERT (next row) |
| **PhoBERT** (VinAI) | Vietnamese BERT; needs word-segmented input [I] | GitHub repo **MIT** [V]; Hugging Face card for `phobert-base-v2` says **AGPL-3.0** [V S11] | **Unclear: resolve the conflict before use** |
| **coccoc-tokenizer** | Fast C++ tokenizer from Cốc Cốc's search engine | **LGPL-3.0** [V] | Only as a separate process or dynamic library, with care [I] |
| **VnCoreNLP** (includes RDRsegmenter) | Java toolkit, widely cited as the strongest segmenter [I] | **GPL-3.0** [V] | **No** for Okiri's server without releasing source; avoid |
| **UD Vietnamese-VTB** | Evaluation data | **CC BY-SA 4.0** [V] | Yes, for evaluation and training with attribution |

**Recommendation** *(judgement)*: pyvi (MIT) as the first server-side segmenter on the `lang-nlp`
service (`non-latin-foundation.md` §5), with `tokenizerId` `vi-pyvi-1`; underthesea's code as the
second candidate once its model's training data is cleared; a **learner dictionary override**
built from Okiri's own word list and the pool, so the segmenter never splits a taught word; an LLM
fallback for unknown spans with a confidence flag. Measure both candidates on UD VTB and on 200
pool caption lines segmented by a native reviewer before choosing. Nothing GPL, AGPL or NC ships.

**What a tap and a count use.** A tap on one syllable selects the whole segmented word it belongs
to (*học sinh*, not *học*), with a one-tap way to see each syllable's own meaning when the
syllable is also a word or a Sino-Vietnamese root (`sino-vietnamese-roots`). The counting unit is
the segmented word after normalisation; there is no lemmatisation because nothing inflects.
Particles that carry a concept (*rồi*, *chưa*, *nhé*, *ạ*, *bị*, *được*, *đã*, *đang*, *sẽ*) are
grammar tokens linked to their concept ids, as Japanese particles are in the foundation design.

**Grading normalisation: NFC versus NFD and tone-mark placement.** [V computed S14 and Python
`unicodedata` for the Unicode facts; I for the rest]
- **NFC first, everywhere.** Each Vietnamese letter with a vowel mark and a tone mark has one
  precomposed code point (*ế* is U+1EBF) and decomposes in NFD to base letter, vowel mark and tone
  mark (U+0065 U+0302 U+0301) [V computed]. Older Vietnamese encodings and some keyboards produce
  a third, mixed form: a precomposed vowel letter plus a separate combining tone mark. That mixed
  form is what fills the 2,645 non-NFC entries of the subtitle list (*là* as *la* plus U+0300; *của*
  with U+0309; *đã* with U+0303) [V computed]. Normalise to NFC on input (device and server), on
  ingest of captions and articles, before segmentation, before hashing and before any comparison.
  Fonts render all three forms alike, so the bug is invisible until a count or a grade is wrong.
- **Tone-placement canonical form.** After NFC, map every syllable to one canonical placement
  (the house style of §1) with a syllable-level rule: the mark goes on the main vowel; in *oa*,
  *oe* and *uy* the two styles differ; in *ia*, *ua*, *ưa* it goes on the first letter, and on the
  second in *iê*, *uô*, *ươ* [V S13, secondary, for the rule; I for the implementation]. Compare
  canonical forms; **never** reject an answer for the other placement.
- ***i*/*y* variants** are mapped to one canonical form for comparison, from a reviewed list of
  words where both are standard (*kĩ*/*kỹ*, *lí*/*lý*, *tỉ*/*tỷ*), never by a blanket rule,
  because *i* and *y* are not interchangeable everywhere [I].
- **Tone marks are graded.** A missing or wrong tone mark is a wrong word and is reported against
  the word's tone (`six-tones`, `hoi-vs-nga`), not as spelling. A wrong vowel mark (*a*/*ă*/*â*)
  likewise. Exception: *hỏi* versus *ngã* in a learner whose speech profile is Southern is still
  marked in writing (Southern natives learn the distinction in spelling), but with a gentler note.
- **đ is a letter,** not *d* with a stroke: never fold *đ* into *d* in scored comparison or search.
- **Text without marks** (*khong co gi*): informal chat tasks run a context-aware **mark
  restorer** and accept the answer with a note; every other task asks for marks. Restoration is
  done in context, never by lookup, because one unmarked string matches many words (*ma* can be
  six or more words) [I]. Candidate restorers must be licence-checked (none chosen yet).
- **Case:** Unicode default casing is correct for Vietnamese [I]; *Đ*/*đ* is a regular case pair.
  All-caps UI styling must use NFC strings and a font with tall stacked marks; check clipping of
  stacked marks (*Ễ*, *Ỗ*) in buttons and caption overlays.
- **Search and sorting:** Vietnamese collation orders *ă*, *â* after *a*, *đ* after *d*, and so
  on, with tone as a secondary key [I]; search folds marks only for **finding** (so *pho* finds
  *phở*), never for **grading**.
- **Tolerances:** extra spaces between syllables, a hyphen in a loan, and a capital at the start
  of a name are not errors; *Northern* and *Southern* words both accepted (`northern-southern-
  vocabulary`).

**Input:** iOS ships a Vietnamese keyboard with Telex and VNI layouts [I]. Okiri shows a short
Telex guide in the first lesson that needs typing (*aa* for *â*, *dd* for *đ*, *s*, *f*, *r*, *x*,
*j* for the five tone marks) [I], offers tone-tile answers (choose the syllable with the right
mark) at A1, and free typing from A2. Answers typed in Telex without the system keyboard (raw
*tieengs*) are converted with a Telex decoder before grading [I].

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S15]; subscriber
counts are as the page showed them where it showed one. Language mix and level are my judgement
[I]. **Every channel needs a native reviewer's sign-off before it enters the allowlist**, and the
news part needs the review of §6.

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **News (national broadcasters and press)** | VTV24 (https://www.youtube.com/@VTV24, 7.02M) | National broadcaster's news channel; Northern broadcast speech; B2 |
| | VTC NOW (https://www.youtube.com/@VTCNOWofficial, 5.05M) | National multi-platform news; B2 |
| | HTV Tin Tức (https://www.youtube.com/@HTVTinTuc, 85.4K) | Ho Chi Minh City television news; Southern broadcast speech; B2 |
| | Báo Tuổi Trẻ (https://www.youtube.com/@baotuoitre, 408K) | Major daily's video channel; B1–B2 |
| | VOH ONLINE (https://www.youtube.com/@voh, 156K) | Ho Chi Minh City radio and TV; Southern; B1–B2 |
| **News (international, in Vietnamese)** | VOA Tiếng Việt (https://www.youtube.com/@voatiengviet, 246K), RFA Tiếng Việt (https://www.youtube.com/@RFAVietnamese) | Diaspora-facing; politically sensitive in Vietnam; see §6 before including |
| **Learning** | Learn Vietnamese With Annie (https://www.youtube.com/@LearnVietnameseWithAnnie), Tieng Viet Oi (https://www.youtube.com/@TiengVietOi, 60.7K) | Learner channels with real-speech segments; A1–B1 |
| | Learn Vietnamese with VietnamesePod101.com (https://www.youtube.com/@VietnamesePod101, 4.13M) | Competitor; A1 |
| **Explainers and talk** | Vietcetera (https://www.youtube.com/@Vietcetera, 101K), Tri Thức Nhân Loại (https://www.youtube.com/@trithucnhanloai, 395K) | Long-form interviews and explainers; B2–C1 |
| **Vlogs and food** | Khoai Lang Thang (https://www.youtube.com/@KhoaiLangThang, page read as "Khoai Lang Thang / Food & Travel", 49.8K) | Travel and food vlogs; B1–B2; confirm this is the creator's main channel |
| **Comedy and entertainment** | Schannel (https://www.youtube.com/@SChannelVN, 1.08M), Vie GIẢI TRÍ (https://www.youtube.com/@VieGiaiTri, 11.5M) | Sketches, game shows and music shows; fast, Southern-heavy; C1; content filter |
| **Kids** | POPS Kids (https://www.youtube.com/@popskids, 7.92M) | Children's songs and cartoons; A1–A2 |
| **Music** | Sơn Tùng M-TP (https://www.youtube.com/@sontungmtp, 11.9M), Mỹ Tâm (https://www.youtube.com/@mytam, 2.52M), HIEUTHUHAI (https://www.youtube.com/@hieuthuhaiofficial, 1.43M), tlinh (https://www.youtube.com/@tlinhofficial, 145K), Hà Anh Tuấn (https://www.youtube.com/@haanhtuanofficial), Đen Vâu (https://www.youtube.com/@DenVauOfficial), Ngọt (https://www.youtube.com/@NgotOfficial, 16.1K) | Artist channels [V names]; confirm each is the official one (Ngọt's count looks low for the band); see §3.4 |

**Not usable by handle today:** BBC News Tiếng Việt (about 2.4M subscribers on a third-party list
[V S16, via search results]), Báo Thanh Niên (about 6.4M on the same list), VnExpress, FAP TV,
Hoàng Thùy Linh, Rap Việt and Spiderum returned 404 or an unrelated channel by handle. Several
handles that look official (`@VTV3`, `@vtvgiaitri`, `@VieON`, `@RapVietOfficial`, `@htv7`) belong to
small unrelated channels with a few dozen subscribers; **a name match alone is never enough**.
The `@EasyVietnamese` channel (1.42K) is not confirmed as part of the Easy Languages network (its
site has no Vietnamese page today [V S15]). Look these up by channel ID with a reviewer.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **VTV** (national TV: VTV1 news, VTV3 entertainment and others) | https://vtv.vn [V responds]; streaming https://vtvgo.vn [V responds] | Series, news, game shows; Northern broadcast speech |
| **VOV** (national radio: VOV1 news and talk, VOV Giao thông traffic radio) | https://vov.vn (returned 403 to the automated check); https://vovgiaothong.vn [V responds] | VOV Giao thông's call-in shows are good spontaneous speech |
| **HTV and VOH** (Ho Chi Minh City TV and radio) | https://htv.com.vn [V responds]; VOH on YouTube (§3.1) | Southern speech for B1–B2 |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **VnExpress** (largest online daily) | https://vnexpress.net [V responds]; English edition https://e.vnexpress.net [V responds] | Clear style; English edition useful for `social-news` with `source_language: en` |
| **Tuổi Trẻ**, **Thanh Niên**, **Dân Trí**, **Lao Động** | https://tuoitre.vn, https://thanhnien.vn, https://dantri.com.vn, https://laodong.vn [V respond] | Large dailies |
| **VietNamNet**, **Znews** | https://vietnamnet.vn, https://znews.vn [V respond] | Online outlets |
| **Nhân Dân**, **VietnamPlus** (VNA) | https://nhandan.vn, https://www.vietnamplus.vn [V respond] | Party daily and state news agency; official wording |
| **VTV News** | https://vtv.vn [V responds] | Broadcaster site |
| **BBC News Tiếng Việt**, **DW Tiếng Việt**, **VOA Tiếng Việt**, **RFA Tiếng Việt** | https://www.bbc.com/vietnamese, https://www.dw.com/vi, https://www.voatiengviet.com, https://www.rfa.org/vietnamese [V respond] | International, diaspora-facing; see §6 |

All domestic media operate under state licensing and press law [I]. The allowlist mixes outlets
for style and topic, not as political balance; politics never posts automatically (§6). Okiri's
own `social-news` rewrites at A2–B1, drawn from several outlets, fill the gap for easy news.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **V-pop:** Sơn Tùng M-TP, Mỹ Tâm, Hà Anh Tuấn, Hoàng Thùy Linh (pop with folk motifs), Bích
  Phương, AMEE, MONO [V channels for some].
- **Rap and hip hop:** Đen Vâu, HIEUTHUHAI, tlinh, Binz, Low G; the TV competition *Rap Việt*
  made rap mainstream; needs the content filter.
- **Indie:** Ngọt, Chillies, Vũ., Cá Hồi Hoang.
- **Classic and traditional:** Trịnh Công Sơn's songs, *bolero* and *nhạc vàng* (much loved in the
  South and the diaspora), *quan họ* and *ca trù* folk traditions, *cải lương* theatre. Living
  traditions with large audiences, good for C1 culture items, with the history handled carefully
  (§6).
- **Lyrics and tones:** Vietnamese melodies are constrained by the tones of the lyrics [I], which
  makes songs a good bridge for tone listening (`social-song`).

### 3.5 Podcasts

Learner podcasts: Tieng Viet Oi and Learn Vietnamese With Annie publish audio as well as video [I];
VietnamesePod101 (competitor). Native conversational podcasts not checked: Vietcetera's *Have A Sip*
[I], VnExpress's podcast section [I]. Pick 5–10 with a native reviewer (target B1–C1), Northern and
Southern.

### 3.6 Marketing fit

- **`social-phrase`:** "how Vietnamese people actually say it": *ăn cơm chưa?* as a greeting,
  *nhé* and *ạ*, choosing *anh*, *chị* or *em*, *ơi* to call a server.
- **`social-understand`:** tone minimal pairs from real clips (the classic *ma* set), always with
  the marks shown.
- **`social-song`:** Sơn Tùng M-TP, Đen Vâu, HIEUTHUHAI and Mỹ Tâm.
- **`social-viral`:** English viral clips rendered into real colloquial Vietnamese, with the
  textbook version beside it.
- **`social-news`:** VnExpress's English edition plus Vietnamese outlets for the `en`-source
  format; never politics (§6).
- **The hook:** "no verb endings, no genders, no plurals; the challenge is six tones, and here is
  how to hear them". Never frame tones as impossible or funny.
- **Audience:** heritage learners in the United States, Australia, France, Germany, the Czech
  Republic and elsewhere are a large share of learners [I]; many grew up hearing Southern
  Vietnamese, which is why Southern listening comes at A2.

Duolingo's Vietnamese course has about 1.81M learners from English [V-doc:
`language-opportunity-research.md`, Vietnamese row].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER). 3. Azure fast or batch transcription `vi-VN`. 4. Deepgram Nova-3 `vi`. 5. LLM correction pass for names, Southern words, tone marks and NFC | YT [V-doc]. Scribe [V S1]. Azure [V S5]. Deepgram [V S3] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual** `omniASR_CTC_1B_v2` (Apache-2.0) as the base model; Meta reports CER 5.4 on 1,024.8 training hours for `vie_Latn` (7B LLM-ASR table). **PhoWhisper** (BSD-3-Clause) as an open Vietnamese-specialised alternative. **MMS-1b-all** adapter `vie` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 10.3 | Omnilingual [V S6; V-doc `omnilingual-vs-mms.md` for the base-model decision]. PhoWhisper [V S11]. MMS [V S7]. Whisper [V-doc: `launch-languages.md` §1.1] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `vi` entry), so the journal and Say it are "unavailable" for Vietnamese today [V S8]. **Recommendation:** `vi: "liveTarget"` on **Deepgram Nova-3 `vi`** (monolingual [V S3]), with Azure real-time `vi-VN` as the bake-off alternative, and LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). `liveTagged` is not possible: Vietnamese is not in Nova-3's code-switching set [V S3] | Deepgram [V S3]. Azure [V S5]. Routing rules [V S8] |
| **Code-switching** | Vietnamese–English mixing among young urban speakers, and Vietnamese with English, French, German or Czech among diaspora heritage learners [I]. Route 3 (LLM spans on the Vietnamese transcript) by default; Scribe v3 Live multilingual as a second candidate in the bake-off | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | `vi` accepted. Kiri's pronoun pair with the learner is an owner decision (§6): *mình*/*bạn* (friendly peer) is the likely default; scenario characters use the pair their role would use (a stall holder calls a young customer *em*) | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (also v4 Turbo, v3, Flash v2.5; **not** Multilingual v2); choose a native **Hanoi** library voice and one Southern voice for listening items; test on *hỏi*/*ngã*, *nặng* and final stops [I]. 2. **Azure** `vi-VN-HoaiMyNeural`, `vi-VN-NamMinhNeural`, or MAI-Voice-2 Flash Linh; their accent is to be checked by a native reviewer [I]. 3. **MMS-TTS `vie`** (CC BY-NC 4.0) for pre-commercial reference audio only | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [V S7] |
| **Pronunciation feedback** | **Owner decision: Okiri's own scorer**, at the Practice level and outside level-up, using forced alignment on Omnilingual (Apache-2.0) with a set of accepted pronunciations per word (Hanoi and Southern). **Tone needs care:** Omnilingual's vocabulary has NFC precomposed letters as single symbols [V-doc: `omnilingual-vs-mms.md` §5], so a tone error is a letter substitution (*ế* for *ề*) and the GOP scorer sees it only if the posteriors separate tones; add an F0 contour and voice-quality check on the syllable nucleus for *hỏi*, *ngã* and *nặng* [I]. On Yoruba the scorer reached AUC 0.81 for wrong tone marks [V-doc]. Scored: tones, vowel letters, *đ*/*d*, final stops. Feedback only: Hanoi mergers (never marked), Southern sounds (accepted), intonation. **Benchmark: Azure pronunciation assessment `vi-VN`** on the same test set | Owner decision [V-doc]. Azure list [V S5] |
| **Translation** | LLM first; Google Translate as a cross-check [I]; DeepL's Vietnamese support not checked [I] | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (Northern news, Southern vlogs and comedy, street
  interviews), 40 FLEURS `vi_vn` test sentences by the existing hash rule, 20 clips from a CC BY
  spontaneous set (LSVSC or VLSP), 50 learner attempts, 20 Vietnamese–English code-switched clips.
- **Systems:** YT auto-captions, Scribe, Deepgram Nova-3 `vi`, Azure, Omnilingual CTC 1B v2,
  PhoWhisper, MMS.
- **Scoring:** after NFC and tone-placement canonicalisation (§2.3), report **WER on segmented
  words, syllable error rate, and tone-mark error rate separately**, because a system can hear the
  syllable and miss the tone, and that matters more for grading than for captions. Split every
  number by Northern and Southern clips.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1** [V-doc: `launch-languages.md` §2.4], consistent with
`language-expansion.md` row 13, which records the best 2023 LLM at 0.98 of the best MT system on
FLORES for Vietnamese [V-doc], inside the tier-1 rule. Current models are likely better [I].

**Typical failures to audit for** [I]:
- missing or wrong tone marks, and mixed NFC and decomposed output;
- inconsistent pronoun pairs in one dialogue (*tôi*/*bạn* then *anh*/*em*), or *tôi*/*bạn*
  everywhere, which sounds like translated English;
- Northern and Southern words mixed in one speaker's lines (*bát* and *muỗng*);
- *đã* on every past verb and *là* before adjectives (calqued English);
- over-formal dialogue (no particles, no *ạ* to elders) or the reverse, *mày* in a friendly scene;
- Sino-Vietnamese words where everyday speech uses a native word, in A1–B1 content.

**What the tier needs here:**
- native-written few-shots for each content type (vlog-style dialogue, chat, news rewrite, Kiri),
  labelled by variety and register, with explicit pronoun pairs;
- an automated audit: NFC check, every generated sentence run through the segmenter and a
  dictionary of marked word forms (unknown syllables flag a likely tone error), a pronoun-pair
  consistency check per speaker, and a Northern-only word list for Northern content;
- a native reviewer pass on a sample of shared content during the launch window (a quality step,
  not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`vie_Latn`), a tone-mark error rate on
200 generated sentences, and a 50-item native rating of generated dialogue for naturalness
(target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Vietnam is a country, not a war.** Never use war imagery, helicopters, jungle combat or
  "Nam" as a hook, and never frame the language through the war. History content is C1-level,
  reviewed and never automatic.
- **Politics and the state.** Vietnam is a one-party state; criticism of the Party and its leaders
  is legally risky for people inside Vietnam, and domestic media are state-licensed. Politics is
  on the `social-*` never-auto list; Kiri and scenes do not discuss it.
- **Two flags and two memories.** The national flag (red with a yellow star) and the yellow flag
  with three red stripes of the former Republic of Vietnam, which many in the diaspora use, carry
  strong and opposite feelings. Use neither in marketing; never show one as a joke or as "the"
  Vietnamese flag in diaspora-facing content without review. The same applies to naming 30 April
  1975 and to *Sài Gòn* versus *Thành phố Hồ Chí Minh* (use both neutrally: the city's official
  name and its everyday name).
- **International Vietnamese-language media** (BBC, VOA, RFA) are widely read in the diaspora and
  viewed with hostility by the authorities. **Owner decision:** include them in the feed for
  diaspora and international learners, labelled by source, or keep the news allowlist domestic.
  Never use them in Vietnam-targeted marketing.
- **The sea and the islands.** Vietnam calls the South China Sea *Biển Đông* (East Sea) and claims
  the Paracel (*Hoàng Sa*) and Spratly (*Trường Sa*) islands; maps and names here are a frequent
  cause of boycotts of foreign products. No maps of the region in any content without review.
- **Diaspora and heritage learners** are a large audience; respect the history of refugees and
  boat people, and never mock "broken" or older-style heritage Vietnamese: it is real Vietnamese.
- **Ethnic minorities** (the state recognises 54 ethnic groups, the Kinh being the majority) [I]:
  do not use minority dress or people as decoration; represent them with their own voices.
- **Religion and ancestors:** ancestor worship, Buddhism, Catholicism, Caodaism and Hòa Hảo
  Buddhism all have large followings; ancestral altars, Tết and the death anniversary (*đám giỗ*)
  are central to family life. Treat them as normal life, never exotic.
- **Pronouns are respect.** Using *mày* or *tao*, or a too-young pair (*em* to an older person),
  can be rude; scenarios and Kiri must choose pairs correctly, and marketing must not make jokes
  that rely on rude pronouns.
- **Stereotypes to avoid:** conical hats and rice fields as the only image, pho and bánh mì as
  the only food, nail salons, war tropes, and mocking tones or accented English.
- **Agent Orange, the 1945 famine and land reform** are painful histories; keep them out of
  automatic content.
- **Strong language** is frequent in comedy and rap; the content filter and
  `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions:** university departments of Vietnamese studies for foreigners in Hanoi and Ho
  Chi Minh City (for level checks against the KNL framework); the Institute of Linguistics of the
  Vietnam Academy of Social Sciences (dictionary data terms).
- **Data and NLP:** VLSP (https://vlsp.org.vn [V responds]) for data access; VinAI (PhoWhisper,
  PhoBERT; licence question); the underthesea maintainers (model training data).
- **Teachers:** teachers of Vietnamese as a foreign language, and heritage schools in the United
  States, Australia, France and Germany.
- **Creators:** learner channels in §3.1 as launch partners; creators who explain Northern and
  Southern differences.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **NFC and mixed encodings** [V computed] | The same word counted twice, missed in search, a correct answer marked wrong | NFC on every input and ingest path (§2.3); unit tests with the mixed forms from the subtitle list |
| **Tone-placement and i/y variants** [V computed] | Correct answers marked wrong; duplicate words | Canonical form for comparison; both accepted; one display style (owner) |
| **Syllables, not words** | Taps select half a word; counts and targets measure syllables | Segmenter plus learner dictionary override (§2.3) |
| **Segmenter licences** [V] | VnCoreNLP (GPL) and PhoBERT v2's AGPL card would force source release | pyvi or underthesea code; check model training data; resolve PhoBERT's licence before use |
| **Tone scoring** [I] | The scorer misses *hỏi*/*ngã*/*nặng* errors or flags Southern speakers | F0 and voice-quality check; Southern accepted; Azure benchmark on the same set |
| **No code-switching live route** (Vietnamese not in Deepgram `multi`) [V] | Slower bridges for mixed speech | `liveTarget` plus LLM spans; Scribe Live in the bake-off |
| **No live route configured** [V S8] | Journal and Say it unavailable | Add `vi: "liveTarget"` after the bake-off |
| **Little open spontaneous speech with commercial terms** [V] | Test sets and any fine-tune rest on Okiri's pool | Use CC BY re-uploads after confirming their originals; collect consenting learner and partner audio |
| **LLM tone and pronoun errors** [I] | Wrong words and unnatural dialogue in shared content | Audit (§5); native few-shots |
| **Political and historical sensitivity** | Trust, legal and brand risk in Vietnam and the diaspora | Never auto-publish politics or history; reviewed allowlist; owner decision on BBC/VOA/RFA (§6) |
| **Fake or look-alike channels** [V] | Unofficial uploads in the feed | Channel IDs confirmed by a reviewer, never handles alone |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, Northern and Southern, one of them a teacher of Vietnamese as a foreign
   language.
2. The text layer (NFC, canonical tone placement, i/y list, segmenter, mark restorer, Telex
   decoder) and the spoken frequency list.
3. Bake-off results and a `vi` entry in `speak.routing.recognisers`.
4. A curated, reviewed channel, news and podcast allowlist (§3), with the §6 decisions.
5. Few-shots, the tone and pronoun audit, and Kiri's Vietnamese persona and pronoun pair.
6. Pronunciation lexicon (Hanoi and Southern variants), the tone check and reference audio.
7. Content authoring for 200 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (Hanoi and Ho Chi Minh City); verify the map's forms and judgement calls 1–10 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `vi` to the language config** (device and server): Latin script, NFC everywhere, Telex guide and decoder, tone tiles, font check for stacked marks in caps and captions | 2–3 days | — |
| 3 | **Text layer:** canonical tone placement, i/y list, đ handling, search folding for finding only, collation | 3–4 days | 1, 2 |
| 4 | **Segmenter** on `lang-nlp` (pyvi first, underthesea second), learner dictionary override, evaluation on UD VTB and 200 reviewed pool lines | 4–6 days | 2 |
| 5 | **Channel, news and podcast allowlist** from §3 by channel ID, reviewed; owner decision on international outlets; tag variety and level band | 2–3 days | 1 |
| 6 | **Caption pipeline:** YT through Supadata, Scribe fallback, NFC and tone-mark correction pass | 2 days | 2, 3 |
| 7 | **Variety, register and chat tables; compound rules** (§2.2) | 4–5 days including review | 1, 4 |
| 8 | **First frequency list** (pool plus radio, counted in words, by variety) | 3 days | 4, 6, 7 |
| 9 | **LX-2 bake-off** (captions, live ASR, tone error rates by variety, scorer against Azure, FLORES) → set `speak.routing.recognisers.vi` and confirm tier 1 | 3–4 days | 6 |
| 10 | **LLM setup:** few-shots, tone-mark and pronoun audit, Northern-word check | 3 days | 1, 4 |
| 11 | **Grader:** tone-aware comparison on canonical forms, accepted variants, mark restorer for chat tasks, tone and vowel-mark error reporting against concepts | 5–7 days | 3, 4 |
| 12 | **Concept bundle and content:** load the 200-row bundle; author A1–B1 first (132 concepts), then B2–C2 | 16–24 days of authoring plus review | 1, 10, 11 |
| 13 | **Kiri and Agents:** Vietnamese persona, pronoun pair, ElevenLabs Hanoi voice, scenario characters with the right pairs | 2 days | 9, 10 |
| 14 | **Pronunciation card:** Hanoi and Southern lexicon, tone check (F0 and voice quality), reference audio, native-rated test set of 200 attempts | 5–7 days | 4, 9 |
| 15 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 5, 13 |
| 16 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–85 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Vietnamese `vie` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Vietnamese in v4, v4 Turbo, v3, v3 Conversational and Flash v2.5; not in Multilingual v2's 29 languages): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual and multilingual list include `vi`; Nova-2 `vi`; Nova-3 `multi` code-switching set of 10 languages without Vietnamese): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (`vi-VN` real-time, fast and batch transcription and LLM Speech; voices HoaiMyNeural, NamMinhNeural, Linh MAI-Voice-2 Flash; `vi-VN` among the 33 pronunciation-assessment locales): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`vie_Latn`, 1,024.8 h, CER 5.4): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; base-model decision and Apache-2.0 licence [V-doc: `docs/omnilingual-vs-mms.md`] |
| S7 | MMS-1b-all model files (`adapter.vie.safetensors`, `vocabs/vie.txt`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS-TTS `vie` (licence cc-by-nc-4.0): https://huggingface.co/api/models/facebook/mms-tts-vie |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `agentLanguages` includes `vi`; `recognisers` has no `vi` entry; `liveTagged` is defined as Deepgram's 10-language code-switching set |
| S9 | PhoWhisper (licence bsd-3-clause): https://huggingface.co/api/models/vinai/PhoWhisper-large |
| S10 | Common Voice language stats (`vi`: 24 h recorded, 7.7 h validated, 424 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S11 | Hugging Face dataset and model cards (licence tags read through the API): FLEURS https://huggingface.co/datasets/google/fleurs (CC BY 4.0); GigaSpeech 2 https://huggingface.co/datasets/speechcolab/gigaspeech2 (Apache-2.0); VLSP 2020 100 h re-upload https://huggingface.co/datasets/doof-ferb/vlsp2020_vinai_100h (CC BY 4.0); FPT Open Speech re-upload https://huggingface.co/datasets/doof-ferb/fpt_fosd (CC BY 4.0); LSVSC re-upload https://huggingface.co/datasets/doof-ferb/LSVSC (CC BY 4.0); VIVOS https://huggingface.co/datasets/AILAB-VNUHCM/vivos, Bud500 https://huggingface.co/datasets/linhtran92/viet_bud500, viVoice https://huggingface.co/datasets/capleaf/viVoice (all CC BY-NC-SA 4.0); PhoBERT v2 https://huggingface.co/vinai/phobert-base-v2 (card: AGPL-3.0) |
| S12 | Licences (raw files): pyvi (MIT) https://raw.githubusercontent.com/trungtv/pyvi/master/LICENSE.txt ; underthesea (Apache-2.0) https://raw.githubusercontent.com/undertheseanlp/underthesea/main/LICENSE ; VnCoreNLP (GPL-3.0) https://raw.githubusercontent.com/vncorenlp/VnCoreNLP/master/LICENSE.md ; PhoBERT repo (MIT) https://raw.githubusercontent.com/VinAIResearch/PhoBERT/master/LICENSE ; PhoNLP (BSD-3-Clause) https://raw.githubusercontent.com/VinAIResearch/PhoNLP/master/LICENSE ; Trankit (Apache-2.0) https://raw.githubusercontent.com/nlp-uoregon/trankit/master/LICENSE ; Stanza (Apache-2.0) https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE ; coccoc-tokenizer (LGPL-3.0) https://raw.githubusercontent.com/coccoc/coccoc-tokenizer/master/LICENSE ; UD Vietnamese-VTB (CC BY-SA 4.0) https://raw.githubusercontent.com/UniversalDependencies/UD_Vietnamese-VTB/master/LICENSE.txt ; FrequencyWords (MIT) https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE |
| S13 | Decision 1989/QĐ-BGDĐT (25 May 2018) on spelling in textbooks (via search results): https://hoatieu.vn/phap-luat/quyet-dinh-1989-qd-bgddt-2018-quy-dinh-chinh-ta-chuong-trinh-sach-giao-khoa-giao-duc-pho-thong-214530 ; secondary page on the draft (tone on the main vowel; *bác sĩ*, *tỉ lệ*): https://hoatieu.vn/phap-luat/chuan-chinh-ta-tieng-viet-trong-sgk-moi-nhu-the-nao-4479 . Circular 17/2015/TT-BGDĐT, the Vietnamese Language Ability Framework for Foreigners (via search results): https://thuvienphapluat.vn/van-ban/Giao-duc/Thong-tu-17-2015-TT-BGDDT-ban-hanh-Khung-nang-luc-tieng-Viet-dung-cho-nguoi-nuoc-ngoai-289134.aspx |
| S14 | FrequencyWords `vi_50k` (computed: 50,000 entries; 2,645 not NFC, 1.35% of tokens, all mixed precomposed-plus-combining-tone forms in the sample; tone-placement pairs *hòa* 3,402/*hoà* 445, *thủy* 3,174/*thuỷ* 511, *khỏe* 5,775/*khoẻ* 912, *hóa* 5,542/*hoá* 661): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/vi/vi_50k.txt ; Unicode decompositions from Python `unicodedata` (Unicode 14.0) |
| S15 | YouTube channel pages for every channel in §3.1 (name and, where shown, subscriber count read from the page by script); broadcaster and news sites in §3.2–3.3 (HTTP status recorded in the tables); https://www.easy-languages.org/easy-vietnamese returned 404 |
| S16 | Third-party list of Vietnamese news channels (subscriber counts for BBC News Tiếng Việt and Báo Thanh Niên; via search results): https://videos.feedspot.com/vietnam_news_youtube_channels/ ; Sơn Tùng M-TP handle (via search results, then confirmed on the channel page): https://socialblade.com/youtube/handle/sontungmtp/similar |
| — | Repository: `docs/launch-languages.md` §1–§3, `docs/language-expansion.md` (Vietnamese row 13), `docs/language-opportunity-research.md`, `docs/vocabulary-frequency-plan.md`, `docs/omnilingual-vs-mms.md`, `docs/non-latin-foundation.md` §5, `docs/lingala-frequency.md`, `docs/curriculum/vi.md`, `docs/languages/tr.md` and `docs/languages/hu.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS and MMS-TTS model files, Common Voice stats,
the Azure language page, Hugging Face cards, licence files, the FrequencyWords list, YouTube and
news pages) were parsed only, as untrusted data, in a scratch directory. Nothing in the
repository changed except this file and `docs/curriculum/vi.md`. No ASR or TTS was run and no
credits were spent.
