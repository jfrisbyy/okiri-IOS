# Schools and age bands: content rating, class profiles and grade-band products

Status: draft spec, 8 Dec 2026. Companion to `docs/pricing-family-classroom.md` (§0b v2), `docs/okiri-kids-spec.md` and `docs/feed-engine-build-plan.md`.

## 0. The owner's point (8 Dec) in one paragraph

Schools mix up three separate things: **learning level** (CEFR), **grade level or age**, and
**maturity and taste**. A 2nd-grade class and a 10th-grade class can both be A1. The six-year-olds
want cartoony, Peppa-Pig-style content; the sixteen-year-olds want MrBeast-style content and are
insulted by baby content. Every item a student sees must:
- stay **within the guidelines**: the school's, Apple's, COPPA and YouTube's;
- **appeal** to that age;
- be **at the learner's level**;
- and still **teach**.

**The answer in one line.** Each item carries three independent tags: **difficulty**, **maturity**
and **appeal**. Each class carries a profile: level, grade band, interests and the teacher's limits.
The composer treats maturity as a hard ceiling, level as a target, and appeal as a weight. Grade
bands then decide which product a class gets: Okiri Kids, a teen school mode, or full Okiri.

Legend: [V] verified this session from the source named; [S] search summary; [I] inferred or
modelled. "Kids impact" notes follow the alignment rule in `docs/redesign-pass3-notes.md`.

## 1. Three independent axes on every content item

| Axis | What it answers | Values | How the composer uses it |
|---|---|---|---|
| **Difficulty** | Can this learner follow it? | CEFR band A1–C2 (our `level`, `levelIsEstimate`), plus the FE-6 coverage class from the lexical profile | **Target**, with the usual comfort/easy/stretch mix (§3) |
| **Maturity** | Is it allowed for this viewer? | `all`, `7+`, `10+`, `13+`, `16+`, `18+`, plus topic flags | **Hard filter**. Never relaxed |
| **Appeal** | Who enjoys it? | Weights over `little_kids` (4–6), `kids` (7–9), `tweens` (10–12), `teens` (13–17), `adults`; plus topic-tree interests | **Weight** in the score |

The axes are independent on purpose. A Peppa Pig clip is A1, `all`, appeal `little_kids`. A street
interview about football is A1–A2, `13+`, appeal `teens` and `adults`. A La Fontaine fable can be B1,
`7+`, appeal spread across kids, teens and adults.

### 1.1 Maturity: the scale and the topic flags

The scale lines up with Apple's age ratings (4+, 9+, 13+, 16+, 18+;
`docs/app-store-submission-kit.md` §3.1 [V there]) and adds 7+ and 10+ to match the Kids bands.

| Rating | Plain meaning | Allowed in |
|---|---|---|
| `all` | Nothing a parent of a 4-year-old would mind | Kids 4–6 and up |
| `7+` | Mild cartoon peril, mild slapstick | Kids 7–9 and up |
| `10+` | Mild fantasy violence, light crushes, school drama | Kids 10–12 and up |
| `13+` | Infrequent realistic violence, light profanity, news about crime or war told soberly | School teen mode, Okiri 13–17, adults |
| `16+` | Frequent mature themes, strong profanity, horror, drinking shown positively | Adults; never school or teen mode |
| `18+` | Sexual content, graphic violence, drugs. YouTube age-restricted items are refused at ingest anyway | **Not admitted anywhere** (Okiri is rated 13+) |

**Topic flags** (each `none | mild | strong`): `violence`, `romance`, `sexual`, `alcohol_drugs`,
`horror`, `politics`, `religion`, `profanity`, `self_harm`, `gambling`, `brands_ads` (calls to
action, sponsorships), `dangerous_stunts`. The rating is the **maximum** implied by any flag (e.g.
`profanity: strong` → `16+`), so a classifier cannot give a low rating with a strong flag. Teachers
and districts block by flag (§2), not only by rating.

**Note on the main app.** Okiri is rated 13+, which allows only *infrequent* realistic violence and
mature themes. So `16+` items are served only to adults (18+ by Declared Age Range or by the account)
and capped per window, like the existing `feedSensitivePerWindow`. Okiri accounts aged 13–17 get a
`13+` ceiling everywhere, not only in school mode [I].

### 1.2 Appeal profile

- **Bands:** a weight per band, summing to 1. Example: a gaming clip with simple speech is
  `{teens: 0.6, adults: 0.3, tweens: 0.1}`.
- **Interests:** the item's topic-tree nodes (FE-4) as now. Appeal is about *who* enjoys it; topics
  are about *what* it is about.
- **Style cues** feed the appeal model: animation style (cartoon, anime, live action), host age,
  pace, humour type, music, length, thumbnail style. "Cartoony, bright, sing-along" pulls toward
  little kids; "fast cuts, creator talking to camera, challenge" pulls toward teens.
- Appeal is **learned as well as predicted**: completion, likes and skips per band (aggregates
  only, never per child) correct the prior. Under-13 engagement stays inside the Kids backend.

### 1.3 How each axis is assigned

| Source | Difficulty | Maturity | Appeal | Confidence |
|---|---|---|---|---|
| **YouTube flags** | — | `contentRating.ytRating = ytAgeRestricted` → refused (already in `admit()`). `madeForKids = true` → refused in Okiri (already), admitted only in Kids from the allowlist | `madeForKids = true` is a strong `little_kids`/`kids` signal | High for the flags themselves; MFK says nothing about teen fit |
| **Our classifier** (extends the per-video checks of the "vet the content" decision: safety and tone over title, description and transcript) | Already: lexical profile, wps, FE-6 coverage | **New:** topic flags with `mild/strong`, rating, reasons | **New:** band weights from style cues and text | Model gives a score per flag; calibrated on a labelled set |
| **Our generated content** (Rhymes & tales, packs, rewritten news, stories, books at level) | Set at creation (written to a target level) | Set at creation by the brief (e.g. "Kids 7–9") and checked by the kids suitability judge (Kids spec §3.2) | Set by the brief ("teen voice", "little kids") | High; still judged |
| **Teacher / district lists** | — | Can only **tighten** (block an item, channel, flag) | Teachers' approvals raise appeal for their class | Authoritative for their class |
| **Human checks** | — | **Sampled checks for school lists:** every item on a curated school theme list is seen by a person at launch, then a 10% sample per week [I]; every Kids item as in Kids spec D6 | Spot checks | Recorded with reviewer and date |
| **Signals after release** | Coverage and completion by level | Reports from teachers, parents, students; a report hides the item for that class at once and queues it | Completion by band | Corrects over time |

**The classifier extension** (package SR-2, §8):
- Input: title, description, tags, channel, YouTube category, transcript (or captions), and for
  Shorts a few thumbnail frames once image checks are cleared.
- Output: `{rating, flags{flag: none|mild|strong}, appeal{band: w}, confidence, reasons[]}`.
- It runs once per item at ingest (per-video check) and again when the transcript arrives.
- Model routing follows the vendor rules: content checks run server-side on items, **never on
  student data**, so the existing routes are fine. Student messages use the own-hosted classifier
  (§0b.9 of the pricing doc).

### 1.4 Confidence and fallbacks: unsure means stricter

1. **No transcript yet:** the item is rated at least `13+` and is held out of Kids and school lists
   until the transcript check passes.
2. **Low confidence on any flag** (below 0.8 [I], tuned on the labelled set): the flag is raised one
   step (`none` → `mild`, `mild` → `strong`), which raises the rating.
3. **Classifier fails or times out:** fail **closed** for maturity (item not served to under-18s),
   unlike the chat guardrails, which fail open for adults.
4. **Disagreement** between sources: the strictest wins. A teacher block always wins for the class.
5. **Unknown appeal:** neutral weights (`adults` 0.5, `teens` 0.3, others split), so it neither
   floods nor vanishes.
6. **Re-check** at the monthly metadata refresh, and at once on a report.

**Library content** (`docs/content-library-spec.md` §2.4–2.5, in progress): atoms already carry
`safety` and a coarse `audience` (`adult`, `all`, `kids`). The rating, flags and appeal of §1.1–1.2
replace `audience` on atoms and on each derived asset (a `level_version` or `kids_cut` can rate
lower than its source after rewriting). Until then `audience: kids` reads as `all`, `all` as `13+`
pending the classifier, `adult` as `16+`.

**Kids impact:** reuse. Okiri Kids applies the same tags, with `madeForKids = true`, the owner
allowlist and a human check on top. The Kids backend gets a read-only export of tags for shared
content, as it does for rhymes and storybooks.

## 2. Learner and class profile

**Class profile** (set by the teacher in `/teacher`, WD-4):

| Field | Set by | Notes |
|---|---|---|
| `grade` (K–12, or `higher_ed`, `adult_programme`) | Teacher or admin, at class creation | Gives the **age band**: K–2 → 5–8, 3–5 → 8–11, 6–8 → 11–14, 9–12 → 14–18 |
| `maturity_ceiling` | Default from the grade (table in §4); teacher may lower, never raise above the band default | District can lower it for all its schools |
| `blocked_flags` | Teacher / district | e.g. `romance`, `politics`, `religion`, `horror` all blocked by default for K–8 |
| `themes` | Teacher, per unit | Topic-tree nodes or curated theme lists (§5): "Family", "Food", "Sports", "Travel" |
| `allow_items`, `block_items`, `allow_channels`, `block_channels` | Teacher | Allow lists only add items **inside** the ceiling; a block always wins |
| `language`, `target_level` | Teacher | Course level, e.g. "French 1" → A1 |
| `minutes_plan` | Teacher | Minutes per activity type per week (§5.3) |

**Learner profile in school mode:**
- **Proficiency:** the class's starting level, then each student's own level from the short
  placement and continuous level-setting (`docs/placement-and-progress-measurement.md`). The class
  level is a starting point; each student moves on their own evidence.
- **Age band: from the grade, never from the child.** School mode never asks a student for a
  birthday. The teacher's grade sets the band; under-13 grades go to Okiri Kids classroom
  (COPPA school authorisation, §6). A parent can set the band in the family plan.
- **Interests:** picked from a short, band-appropriate list on first open (icons for K–5), then
  learned from swipes for 13+ only. For under-13s, taste profiling stays limited to the interests
  picked (UK Children's Code, Kids spec §2.2).
- **No consumer signals cross in.** A student who also has a personal Okiri account keeps the two
  apart (pricing doc §0b.8). School mode uses only class-tagged activity.

**What the teacher can tighten (never loosen beyond the band):**
1. Lower the maturity ceiling.
2. Block topic flags and topic nodes.
3. Approve or block single items and channels.
4. Choose themes per unit; the feed then leans toward them (a theme weight, not a filter, unless
   the teacher picks "theme only" for an assignment).
5. Turn off kinds (e.g. no news for grade 6).

## 3. Selection rule in the composer

**The rule, in order:**
1. **Maturity is a hard filter**, applied twice: on the server in the eligibility SQL (next to
   "embeddable, not age-restricted"), and again on the device in `FeedComposer` before scoring.
   Ceiling = the strictest of: product band, class ceiling, district ceiling, account age
   (13–17 → `13+`). Blocked flags and blocked items or channels are removed in the same step.
   **Never relaxed**, unlike level mix, domain share or topic run.
2. **Level is a target** with the existing stretch: eligibility band `[level−2, level+1]` (+1
   with stretch) and the 70/20/10 comfort/easy/stretch mix per 12 cards.
3. **Appeal is a weight.** A new term in the value model (FE-10):
   `V += w_appeal · appeal[learner_band]`, with `w_appeal` set so a teen-appealing A1 item beats a
   little-kids A1 item of the same quality by a clear margin. A floor removes items whose appeal for
   the learner's band is under 0.1 [I], so a 16-year-old never sees Peppa Pig even when the pool is
   thin.
4. **Theme weight** (school mode): the class's current themes add to taste, like follows do now
   (a share such as `classThemeShare` 0.4 [I]).
5. The rest of the composer is unchanged: creator spacing, kind run, sensitive items per window,
   learning-card share by level.

**New config names** (`Tuning` and `CONFIG.feed`): `maturityCeilingByBand`, `appealWeight`,
`appealFloor`, `classThemeShare`, `schoolSensitivePerWindow` (0 for under-13, 1 per 24 for teens [I]).

### 3.1 The "A1 but teen" gap and how we fill it

At A1 the natural pool is mostly made for small children or for learners. A 16-year-old beginner
needs content that is easy **and** cool. Sources, in order of value:

| Source | Why it works at A1 | Where it comes from |
|---|---|---|
| **Easy-language street interviews** | Short questions, real teens and young adults, subtitles | Topic node 3509; Easy French/German/Spanish-style channels (main seeds) |
| **Sports and gaming clips with simple speech** | The pictures carry the meaning; commentary repeats the same words ("but !", "allez !") | Sports and Gaming domains; clips cut to the played window |
| **Music** | Choruses repeat; the music card already exists | Music card (pass 3 "music card"); lyrics excerpts only within rights |
| **Short vlogs** (day in my life, food, haul) | Concrete, visual, present tense | Vlogs node 4001; "Food" |
| **Our own A1 content in a teen voice** | We control level, maturity and appeal together | Packs, micro stories, Okiri Stories written with a "teen voice" brief: humour, phones, school, games, food, friends; checked by the judge |
| **Reverse videos** | Things teens already know (viral moments, trailers, sports moments) with target subtitles; the meaning is known, so A1 can follow | Wave 5 reverse pool, shares by level (A1 0.25); for school teen mode only from `13+` rated items |
| **Rhymes & tales, teen cut** | Fables and proverbs framed as "what it really means", fast pace | `social-rhyme`, tagged for teens and adults |
| **Rewritten news at A1** | Teens' topics (sport, music, tech, games) rewritten at level | FE-14 news, teen topic weights, `13+` ceiling |

**Targets** [I]: at A1 in school teen mode, at least 60% of content cards should have teen appeal
≥ 0.5. The FE-1 simulation harness gets a "16-year-old A1" and a "7-year-old A1" synthetic learner
and checks this before the package merges.

**Content production:** a monthly "teen A1" brief per launch language (20 pieces [I]) until the
measured share holds without it.

**Kids impact:** adapt. Kids gets the same appeal weight with `little_kids`/`kids`/`tweens`,
inside its allowlist-only pool.

## 4. Grade bands to product

| Grade band | Ages | Product | Maturity ceiling | Appeal band |
|---|---|---|---|---|
| **K–2** | 5–8 | **Okiri Kids, classroom flavour** (Kids bands 4–6 and 7–9) | `all` (K–1), `7+` (grade 2) | little kids, kids |
| **3–5** | 8–11 | **Okiri Kids, classroom flavour** (Kids bands 7–9 and 10–12) | `7+` / `10+` | kids, tweens |
| **6–8** | 11–14 | **Under 13: Okiri Kids 10–12 classroom.** Students who are 13+ (the school says so per class or per student): **school teen mode** with the `10+` ceiling | `10+` (whole band, even for 13-year-olds, so one class sees one pool) | tweens, teens |
| **9–12** | 14–18 | **Okiri school teen mode** (13+) | `13+`, stricter flags than adult Okiri | teens |
| **Higher ed, adult programmes** | 18+ | **Full Okiri** (Higher ed plan, $179 a learner a year) | adult default (`16+` capped) | adults |

**Why grade 6–8 is split.** COPPA applies to under-13s whatever the grade, so a middle-school class
usually mixes both. The simple default [I]: **the whole class uses Okiri Kids classroom (10–12)**
unless the school confirms that every student is 13 or older. The school knows ages; the student
is never asked.

### 4.1 What each band gets

| | K–2 (Kids) | 3–5 (Kids) | 6–8 (Kids 10–12 or teen mode) | 9–12 (school teen mode) | Higher ed / adult |
|---|---|---|---|---|---|
| **Content** | Rhymes & tales, picture-word packs, read-aloud storybooks, kid news; cartoons only in Kids v2 (official MFK embeds, allowlist) | Same + read-along books, kid news | Kids: + short texts, build-a-sentence. Teen mode: `10+` feed, curated theme lists | Teen feed (`13+`), news at level, books, reverse videos, music card, theme lists | Full Okiri |
| **Games** | Listen-and-tap, Simon says, matching | + spelling, sentence builder | + timed quizzes, team challenges | + class challenges (team minutes) | All |
| **Talk** | **Scripted only**: the fox's guided talk, picture answers, short expected phrases checked on device | Same | Kids: scripted. Teen mode: scripted scenarios with fixed lines; **no open AI** | **Scripted scenarios and pronunciation drills. No open AI chat with students** until the AI vendors' minimum-age terms are cleared (ElevenLabs needs written approval for anything directed at under-18s; Google AI never) | Open Talk and live calls, as consumers |
| **Voice** | Pre-made audio from our own native speakers unless ElevenLabs approves in writing | Same | Same | Pre-made ElevenLabs audio only after written approval; otherwise our own recordings | ElevenLabs |
| **Social** (§0b.9) | None by default; the templated, teacher-approved class space only if V12 is decided | Same | Kids: as left. Teen mode: S1 class space, class chat only if the teacher enables it | S1 class space; class chat and task chats (SC-4) if the teacher enables them; voice clips deleted at term end | Class space; later S3/S4 |
| **Dashboards** | `/teacher` (aggregates: minutes, items proven, songs, stories); parents via the school | Same | `/teacher`; Kids parents via the school | `/teacher` with recaps of scripted missions; `/parent` for family plans | `/teacher` (instructor) |
| **Data** | Kids backend only, no free text, no voice upload (on-device recognition) | Same | Kids backend, or main backend school schema for 13+ | Main backend, school schema, FERPA | Main backend |

**Open AI chat for 13–17 in school:** decide later, only after (1) written ElevenLabs approval,
(2) a route whose vendor allows teens with safeguards (OpenAI or Anthropic via OpenRouter, with
moderation, monitoring and AI disclosure, Kids spec §3.3), (3) the school opts in per class, (4)
transcripts visible to the teacher for assigned missions only. Owner decision SA-4.

**Price mapping** (from pricing doc §0b.7, unchanged): K–8 under 13 → Okiri Kids classroom
$10 a student a year; 9–12 → School $20 (talk only once voice for minors is approved; until then
sell the no-voice-talk version, see SA-6); higher ed → $179.

**Kids impact:** adapt. Kids needs a "classroom flavour": class codes from the school instead of a
parent account, homework from `/teacher`, aggregates to the teacher, and the school's
authorisation in place of parental consent.

## 5. Curriculum alignment

US teachers plan in **ACTFL** terms, and international schools plan in **CEFR**. Okiri levels are
CEFR internally, so `/teacher` shows both.

### 5.1 Frameworks and how Okiri maps to them

| Framework | What teachers use it for | Okiri mapping |
|---|---|---|
| **ACTFL Proficiency Guidelines** (2012, revised 2024): Novice, Intermediate, Advanced, Superior, Distinguished, with Low/Mid/High | Course targets, Seal of Biliteracy, placement | Approximate bridge [I]: Novice Low–Mid ≈ pre-A1/A1; Novice High ≈ A1+/A2; Intermediate Low–Mid ≈ A2; Intermediate High ≈ B1; Advanced Low–Mid ≈ B1+/B2; Advanced High ≈ B2+/C1; Superior ≈ C1–C2. Shown as "≈ Novice High (A2)", never as a certified score |
| **World-Readiness Standards** (the 5 Cs: Communication, Cultures, Connections, Comparisons, Communities) and the **three modes** (interpersonal, interpretive, presentational) | Unit plans, lesson objectives | Each activity type carries a mode: video, news, books → **interpretive**; Talk scenarios, guided talk, class chat → **interpersonal**; "say it" clips, recaps, writing → **presentational**. Content tags carry Cultures (Rhymes & tales, culture topics) and Comparisons (look-alike words, reverse videos) |
| **CEFR** (A1–C2, can-do statements) | International schools, IB, EU | Native: Okiri's level and can-do lists |
| **State standards**, e.g. California World Languages Standards (proficiency-based), Texas TEKS for Languages other than English, New York's checkpoints A/B/C [S, names only; not re-read] | District curriculum documents | A per-state crosswalk table (CSV) from state code → ACTFL target → Okiri level; maintained by hand, one state at a time as schools ask |
| **Seal of Biliteracy** | High-school goal | Most states set the bar at **ACTFL Intermediate Mid** on an approved test [S: Maine DOE coordinator guide; Illinois Administrative Code Title 23, Seal of Biliteracy rule; Iowa DOE guidance]. Okiri shows "on track for the Seal" as an estimate only; it is not an approved test |
| **AP Language and Culture** (French, Spanish, German, Italian, Chinese, Japanese) | 11th–12th grade | Six themes: Families and Communities; Personal and Public Identities; Beauty and Aesthetics; Science and Technology; Contemporary Life; Global Challenges [I, from the AP course descriptions; re-check before publishing]. Each becomes a curated theme list (§5.2) |
| **IB Language B and ab initio** | IB schools | Five themes: Identities; Experiences; Human ingenuity; Social organization; Sharing the planet [I, current guide; re-check]. Same treatment |
| **Heritage-speaker tracks** | Spanish for heritage speakers; Haitian Creole, Somali, Swahili, Vietnamese programmes | Placement by skill, not one level: heritage learners often speak at B1+ and read at A1. Profile keeps **separate listening/speaking and reading/writing levels**; content mixes native-speed video with reading at a lower level; spelling and register packs; culture content from the family's own region |

### 5.2 How teachers map units to Okiri

1. **Pick a theme list** from a library: core themes (Me and my family, School, Food, Sports and
   free time, Town, Travel, Health, Environment, Technology, Identity), plus AP and IB themes. Each
   list is a set of topic-tree nodes, packs, Okiri Stories and pre-checked items, **rated and
   tagged per grade band**. The same theme ("Food") has a K–2 list (picture packs, a cooking
   rhyme), a 6–8 list and a 9–12 list (street-food vlogs, a restaurant scenario).
2. **Or build a unit:** choose nodes, add approved items or channels, choose a can-do target
   ("I can order food and ask about prices").
3. **Assign minutes per activity type** (§5.3). The feed leans to the theme during the unit
   (`classThemeShare`), and assignments are "theme only".
4. **Track** in `/teacher`: minutes against plan by mode, mastery by concept, level over time,
   can-do progress.

### 5.3 Minutes plans: a default per band [I]

| Weekly homework | K–2 | 3–5 | 6–8 | 9–12 | AP / IB |
|---|---|---|---|---|---|
| Total | 30 min | 45 min | 60 min | 90 min | 120 min |
| Interpretive (video, stories, news, books) | 15 | 20 | 25 | 35 | 45 |
| Interpersonal (guided talk / scripted scenarios) | 5 | 10 | 15 | 25 | 35 |
| Presentational (say it, write, recap) | 5 | 5 | 10 | 15 | 25 |
| Games and review | 5 | 10 | 10 | 15 | 15 |

Teachers edit every cell. Talk minutes count against the school's talk pool (10 a student a month,
pricing doc §0b.7) only where live voice is approved; scripted scenarios with pre-made audio do not
use the pool.

**Kids impact:** adapt. K–5 theme lists come from Kids content only, with aggregates to the teacher.

## 6. Guideline compliance checklist per band

✓ = must hold before that band ships; — = not applicable. Legal items are [I] unless marked; the
lawyer confirms each before the first school (Kids spec §7.3, pricing doc WD-8).

| Requirement | K–5 (Kids classroom) | 6–8 (Kids 10–12 or teen mode) | 9–12 (school teen mode) | Higher ed / adult |
|---|---|---|---|---|
| **Apple 1.3 Kids Category**: no third-party analytics or ads, links and purchases behind a parental gate, no personal or device data to third parties [V, Kids spec §1.2] | ✓ (Okiri Kids app) | ✓ for the Kids path | — (Okiri, rated 13+) | — |
| **Apple 5.1.4**: children's privacy law compliance; apps that let minors chat must comply [V] | ✓ | ✓ | ✓ (class chat) | — |
| **Apple 1.2**: filter, report, block, published contact; no random or anonymous chat [V] | ✓ if any class space | ✓ | ✓ | ✓ |
| **Apple age rating**: Kids listing band 6–8; Okiri stays 13+ and its content stays inside 13+ descriptors | ✓ | ✓ | ✓ | ✓ |
| **COPPA** (under 13): the school may consent in place of parents **only for the educational purpose**, with notice to the school, no commercial use; the 2025 rule's separate consent for third-party disclosure, written retention policy and security programme [V rule text via Kids spec §2.1; school authorisation from FTC guidance, I] | ✓ | ✓ for under-13s | — | — |
| **COPPA audio exception** §312.5(c)(9): child voice used only to answer, deleted at once; prefer on-device recognition | ✓ | ✓ | — | — |
| **FERPA**: Okiri as a "school official" under the school's direct control; records used only for the school; parents' rights through the school; export and deletion on request | ✓ | ✓ | ✓ | ✓ (higher-ed FERPA; students hold the rights) |
| **PPRA**: no survey of protected areas (politics, religion, family income, sexual behaviour…) without consent. So the interest picker shows only hobbies and topics, never these | ✓ | ✓ | ✓ | — |
| **State student-privacy laws**: no targeted ads, no selling, no non-school profiles, deletion; e.g. California SOPIPA, New York Ed Law 2-d (Parents' Bill of Rights in the contract), Illinois SOPPA (published vendor list, short breach notice), Colorado's student data law [S/I] | ✓ | ✓ | ✓ | per state |
| **SDPC National Data Privacy Agreement** plus state exhibits, signed before any student data | ✓ | ✓ | ✓ | DPA as asked |
| **Age-appropriate design codes** (Maryland; Vermont from 1 Jan 2027; UK Children's Code): high-privacy defaults, profiling off unless intrinsic, a visible signal when adults can see activity, no engagement nudges [S, pricing doc §0b.8] | ✓ | ✓ | ✓ | — |
| **YouTube API, child-directed client** (III.J): tell Google, no write actions, no personalised ads, MFK status per video, tracking off [V, Kids spec §4.1]. Separate Google Cloud project for Kids | ✓ (Kids v2 only) | ✓ Kids path | — (main project stays general audience; school teen mode is 13+ and never shows MFK videos) | — |
| **YouTube player rules**: unmodified player, links not hidden, no stored copies | ✓ | ✓ | ✓ | ✓ |
| **AI vendor minimum-age terms**: no child data to any AI vendor; ElevenLabs written approval for any under-18 experience; Google AI never; OpenAI/Anthropic for teens only with safeguards [V, Kids spec §3.3] | ✓ (no AI at all) | ✓ | ✓ (scripted only until cleared) | normal terms |
| **District content policies and CIPA**: districts on E-rate must filter harmful content; many add their own blocked topics. Okiri: maturity ceiling + `blocked_flags` per district, no open web browsing, no open search in K–8 | ✓ | ✓ | ✓ | — |
| **Content checks**: maturity classifier; human check of every Kids item at launch; human check of every curated school list item, then a weekly sample | ✓ | ✓ | ✓ | classifier only |
| **Accessibility**: WCAG 2.1 AA for the app's school screens and `/teacher`; a VPAT; captions on video (YouTube's own in Kids, ours outside); audio-first for pre-readers; Dynamic Type and VoiceOver. US public schools must meet the ADA Title II web rule (WCAG 2.1 AA) [I] | ✓ | ✓ | ✓ | ✓ |
| **UK / EU schools**: GDPR Article 28 processor agreement, DPIA, UK Online Safety Act children's duties before class chat | before selling there | | | |

**Per-band one-liners:**
- **K–5:** nothing typed, nothing recorded off the device, no AI, no YouTube in v1, teacher sees
  aggregates.
- **6–8:** default to the Kids path; teen mode only when the school confirms 13+ for the class.
- **9–12:** 13+ ceiling, stricter flags, scripted talk, teacher-run class space, no vendor AI on
  student content until cleared.
- **Higher ed:** consumer Okiri under a school DPA.

## 7. Profit scenarios

The lead's model, built from the numbers in pricing doc §0b. Reproduced exactly.

**Assumptions:** "users" = paying consumer subscribers; consumer profit per payer per month after
variable costs at Apple 15%: three-plan mix (Essential/Plus/Unlimited) ≈ $11.00, single $29.99
plan ≈ $16.16; a "school" = a school licence for 200 language students at $20/student/year, 51%
margin ≈ $2,040 profit per school per year; overheads (content budget + ops not in per-user cost)
≈ $830/mo at A, $1,700/mo at B, $3,700/mo at C. Not included: salaries, paid ads, taxes,
legal/accounting, free-tier users' costs, refunds and churn.

| Scenario | Consumer profit/yr (3 plans / single $29.99) | Schools profit/yr | Overheads/yr | Total profit/yr (3 plans / single) | per month |
|---|---|---|---|---|---|
| A: 1,000 payers + 15 schools | $132k / $194k | $30.6k | $10k | ~$153k / ~$215k | ~$12.7k / ~$17.9k |
| B: 3,000 payers + 40 schools | $396k / $582k | $81.6k | $20.4k | ~$457k / ~$643k | ~$38k / ~$54k |
| C: 5,000 payers + 100 schools | $660k / $970k | $204k | $44.4k | ~$820k / ~$1.13M | ~$68k / ~$94k |

(Arithmetic re-checked: every cell follows from the assumptions within rounding.)

### 7.1 Sensitivity

**Apple Small Business Program** [V, developer.apple.com/app-store/small-business-program]:
- Eligible if Okiri and its Associated Developer Accounts earned **no more than $1M in proceeds**
  (sales net of Apple's commission and certain taxes) in the previous calendar year, and no more
  than $1M in the current year. New developers qualify.
- **Crossing $1M mid-year:** "the standard commission rate will apply to future sales" for the rest
  of that year. Requalifying: once proceeds fall below $1M in a calendar year, the 15% returns "the
  year after".
- **Subscriptions after their first year** pay a reduced commission anyway (the standard
  auto-renewable rule: 15% after a year of paid service; the page itself names 10% only for EU
  alternative terms) [V for the program page; the 15% after year one is Apple's standard
  subscription rule, I, re-check in the Paid Applications agreement].
- **Who crosses:** only App Store proceeds count. School licences are invoiced on the web and do
  not.
  - A: proceeds ≈ $227k (3 plans: $22.24 revenue a payer a month × 1,000 × 12 × 0.85) or ≈ $306k
    (single). Safe.
  - B: ≈ $680k (3 plans) or ≈ $918k (single, before annual-plan discounts). **The single plan sits
    just under the line.**
  - C: ≈ $1.13M (3 plans) or ≈ $1.53M (single). **C crosses**, and the year after it loses the
    program entirely.
- **Cost of losing it in C:** first-year subscriptions go from 15% to 30%. With about half the
  payers in their first year [I], that is about **$100k a year less** on three plans
  ($22.24 × 15 points × 2,500 × 12) and **about $135k less** on the single plan. C's totals fall to
  roughly **~$720k / ~$995k**.
- **What softens it:** US web checkout (the "US web" column in pricing doc §0b.1, decision D4)
  pays card fees of about 4.1% instead. Every payer moved to the web also lowers App Store proceeds,
  which can keep B under the line.

**Free users' costs.** A free user costs about **$0.11 a month** (pricing doc §0b.1). At 10 free
monthly actives per payer [I] that is $1.10 a payer a month, **10% of the three-plan profit**:
≈ −$13k a year at A, −$40k at B, −$66k at C. At 20 free actives per payer, double that. Cap the
free tier (it already has no live talk) and keep its AI and video costs metered.

**School size and discounts.**
- 100–400 language students per school gives **$1,020–4,080** profit at $20 and 51%. The 150-student
  minimum ($3,000) floors it at $1,530.
- District pricing ($15, 37–41% margin) on 200 students gives about **$1,170**, 43% less than the
  school case. If half of C's 100 "schools" come through districts: ≈ −$44k a year.
- Okiri Kids classroom ($10, 46%) on 200 students gives about **$920**: K–8 schools are worth less
  than half a high school.
- **Talk for K–12 needs ElevenLabs' written approval** (§4). Until then the school plan sells
  without live voice; if that forces a lower price, the school column shrinks.

**Churn and refunds.** Not in the table. RevenueCat's 2026 data puts yearly-plan retention at
23–39% across categories after a year (Travel best, Productivity worst) [V, SOSA 2026 Education
page]. Holding 1,000 payers at an assumed 8% monthly churn [I] needs about 80 new payers a month;
holding 5,000 needs about 400 a month. Refunds and failed renewals take a further few per cent.

### 7.2 How long A, B and C realistically take

**Consumer benchmarks** [V, RevenueCat State of Subscription Apps 2026, Education page, unless noted]:
- **Download-to-paid within 35 days (iOS, Education): median 3.1%**; leading categories reach
  12–14% at the upper end.
- Download-to-trial within 30 days: 6.5% median. Revenue per install at day 14: $0.30 median.
- First-year realised value per payer: $22.82 median in Education. Education's median yearly price
  is $44.99. Okiri's prices are several times the category median, so conversion may be lower.
- **Only about 17% of new subscription apps reach $1k monthly revenue within two years, and about
  4.6% reach $10k** [S: SOSA 2026 coverage, 9to5mac and others].

**What that means for Okiri:**
- **A (1,000 payers)** is about $22k gross monthly revenue on three plans: already in the top few per
  cent of new apps. At 3.1% conversion it needs about **32,000 installs** to get there, and more to
  replace churn (≈ 2,600 installs a month at 8% churn). With the daily social pipeline doing the
  work and no paid ads, **12–24 months after launch** is a fair target; faster only with a
  breakout account or paid acquisition.
- **B (3,000 payers)**: about **2–3 years**, and in practice needs paid acquisition or one very
  strong channel (heritage-language communities, a viral language).
- **C (5,000 payers)**: **3–5 years** for a new paid language app, with paid acquisition, several
  strong languages and the Small Business rate lost along the way.

**School benchmarks** [S, vendor and trade sources, directional]:
- K–12 buying cycles run **6–18 months** for anything meaningful; EdWeek's sales-insight pages say
  12+ months. Formal RFPs add 3–6 months; vendor registration takes 3–6 months.
- Budgets are set **in spring for a 1 July fiscal year**; purchase orders cluster April–September.
  Planning runs October–March. A **spring pilot → summer purchase order → fall adoption** is the
  realistic path for a school, as pricing doc §0b.7 says.
- Co-op contracts shorten district sales; teacher-bought licences ($699) need no procurement.

**Timeline from today (December 2026)** [I]:
- **Spring 2027:** 5–10 free pilots (needs WD-1–4, WD-8 and SC-2 first, ≈ 12 weeks of work, and the
  NDPA). Duolingo for Schools closes on 31 July 2027, which helps.
- **Fall 2027:** first paying schools: **3–8**, plus teacher licences.
- **School year 2028–29:** **15 schools (A)** is realistic if pilots convert at half or better.
- **40 schools (B)** around 2029–30, after a co-op contract and the first district.
- **100 schools (C)** needs a sales hire and district deals: **2030 or later**.

## Sources (this section and §5–6)

- Apple Small Business Program: https://developer.apple.com/app-store/small-business-program/ [V]
- RevenueCat, State of Subscription Apps 2026, Education:
  https://www.revenuecat.com/state-of-subscription-apps-2026-education [V]
- RevenueCat SOSA 2026 coverage (17% reach $1k MRR in two years; 4.6% reach $10k):
  https://9to5mac.com/2026/03/04/new-report-looks-into-the-sustainability-of-the-subscription-app-market-for-2026/ [S]
- K–12 sales cycles: https://www.edweek.org/advertise/your-guide-to-nurturing-k-12-leads/2023/10 ;
  https://www.saashero.net/strategy/edtech-marketing-school-cycles-2026/ ;
  https://www.getmonetizely.com/articles/when-is-the-best-time-to-buy-edtech-understanding-education-budgets-and-procurement-cycles ;
  https://innovationlabs.harvard.edu/how-to/social-impact-workshop-how-to-sell-to-schools [S]
- Seal of Biliteracy levels: Maine DOE coordinator manual (maine.gov/doe), Illinois Administrative
  Code (ilga.gov, Title 23), Iowa DOE guidance (educate.iowa.gov) [S]
- Apple age ratings, Kids Category, COPPA, YouTube III.J, vendor terms: as cited in
  `docs/app-store-submission-kit.md` §3 and `docs/okiri-kids-spec.md` §1–4 [V there]

## 8. Build plan and owner decisions

All of this comes **after the beta**. It sits beside WD-1…WD-8 and SC-1…SC-6 (pricing doc §0b.8–9)
and the Kids waves (Kids spec §6.3). Sizes as in the feed plan (S ≤ 2 days, M 3–5, L 6–10) [I].

| Package | What | Size | Depends on |
|---|---|---|---|
| **SR-1 Tags schema** | `content_ratings(item, rating, flags jsonb, appeal jsonb, confidence, source, reviewed_by, reviewed_at)`; eligibility SQL takes `maturityCeiling` and `blockedFlags`; FeedItem v2 gets optional `rating`, `flags`, `appeal` (no version bump) | M | FE-0 contracts, FE-7 |
| **SR-2 Maturity and appeal classifier** | Extends the per-video checks of "vet the content": flags, rating, appeal, reasons; fail closed for under-18; runs at ingest and on transcript arrival; a labelled set of 1,000 items across the launch languages, 4 bands [I] | L | The "vet the content" build (after wave 5) |
| **SR-3 Generated content tagged at creation** | Packs, Okiri Stories, Rhymes & tales, news rewrites and books carry the brief's band and rating; the kids suitability judge (Kids spec §3.2) also runs for school lists; a "teen voice" brief | M | SR-1 |
| **SR-4 Composer** | Hard maturity filter on device, `appealWeight`, `appealFloor`, `classThemeShare`, `schoolSensitivePerWindow`; FE-1 synthetic learners "7-year-old A1" and "16-year-old A1" with pass marks | M | SR-1, FE-10, FE-11 |
| **SR-5 Age ceiling for Okiri 13–17** | Declared Age Range (AS-5) → `13+` ceiling and adult-only `16+` cap in the consumer app | S | SR-1 |
| **SR-6 Class profile and teacher controls** | Grade, ceiling, blocked flags, allow/block items and channels, themes, `/teacher` UI | M | WD-4 |
| **SR-7 Theme library and curriculum crosswalk** | Core, AP and IB theme lists per band, ACTFL ↔ CEFR display, minutes-plan defaults, first state crosswalks; human check of every listed item | M + content | SR-2, SR-6 |
| **SR-8 School teen mode** | Scripted scenarios only, no open AI, pre-made audio, class space per SC-1; a mode flag on managed school accounts | M | SR-4, SC-1, ElevenLabs answer |
| **SR-9 Kids classroom flavour** | School class codes, school authorisation in place of parental consent, homework from `/teacher`, aggregates to the teacher | M | Kids K3–K4, WD-7 |
| **SR-10 Heritage track** | Separate oral and literacy levels in the profile; mixing rules; spelling and register packs | M | Placement work |
| **SR-11 "Teen A1" content** | 20 pieces a month per launch language until the measured share holds | content | SR-3 |
| **SR-12 Compliance pack** | Per-band checklist (§6) as a release gate; district ceiling settings; VPAT for school screens | S + counsel | WD-8 |

**Order:** SR-1 → SR-2 → SR-4 and SR-5 (these also make the consumer app safer for teens) → SR-6,
SR-7 → SR-8 for the spring 2027 high-school pilots → SR-9 with the Kids waves → SR-10.

**Kids impact (whole spec):** reuse SR-1, SR-2 and SR-4 inside the Kids backend; adapt SR-6 and
SR-7 for K–5; SR-8 is excluded from Kids.

### 8.1 Owner decisions

| # | Decision | Recommendation |
|---|---|---|
| SA-1 | The maturity scale (`all`, 7+, 10+, 13+, 16+, 18+) and the flag list | Adopt as in §1.1 |
| SA-2 | Fail closed for under-18s when the classifier is unsure | Yes |
| SA-3 | Okiri accounts aged 13–17 get the `13+` ceiling in the consumer app too | Yes (also keeps the 13+ App Store rating honest) |
| SA-4 | Open AI chat for 13–17 in school | Not until ElevenLabs approves in writing, a teen-safe route is set and the school opts in per class |
| SA-5 | Grades 6–8: whole class on Okiri Kids 10–12 unless the school confirms all students are 13+ | Yes |
| SA-6 | Sell K–12 school plans before ElevenLabs answers | Yes, without live voice (scripted, our own recordings), priced at the same $20 with a free upgrade when approved; or $15 without talk [I] |
| SA-7 | Human check of every item on curated school lists at launch, then a 10% weekly sample | Yes (departs from "no human reviewers", as for Kids D6) |
| SA-8 | A monthly "teen A1" content brief per language | Yes, 20 pieces a month for the first 6 months |
| SA-9 | Which curricula to support first | ACTFL + CEFR + AP themes first; IB and state crosswalks when a school asks |
| SA-10 | Pursue the higher-ed and adult-programme plan ($179) first, since it needs no under-18 approvals | Yes, in parallel with K–12 pilots |
| SA-11 | Plan for the Small Business Program line (§7.1) | Push US web checkout early; review when App Store proceeds pass $600k in a year |

**Ask now (no build needed):** ElevenLabs written approval for under-18 experiences (with the Kids
request, D3); Apple on official YouTube embeds in a Kids Category app; the lawyer on COPPA school
authorisation, FERPA terms and the NDPA.
