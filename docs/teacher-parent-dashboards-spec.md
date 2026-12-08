# Teacher and parent dashboards, steering the feed, and the class and family feeds

Status: product spec for owner review, 8 Dec 2026. Nothing here is built. It answers the owner's
decision "teacher and parent dashboards" (`docs/redesign-pass3-notes.md`, "Decided (owner,
8 December 2026, night): launch, not another beta; kid-safe voices; teacher and parent
dashboards"). Companions:
- `docs/pricing-family-classroom.md` §0b.7–0b.9 (plans, WD-1…WD-8, SC-1…SC-6) and §3–4 (FM-*, CL-*);
- `docs/schools-and-age-bands-spec.md` (class profile, maturity, grade bands, SR-*);
- `docs/okiri-kids-spec.md` (Kids rules, parent area, COPPA);
- `docs/feed-engine-build-plan.md` (scorer §2.4, composer §2.5, slot planner §2.7, FE-17 profile);
- `docs/curriculum-map.md` (234 concepts in five categories), `docs/read-and-library-spec.md`,
  `docs/live-talk-pipeline-spec.md` (recaps, TALK-8), `docs/placement-and-progress-measurement.md` §5;
- `docs/kid-safe-voice-stack.md` (in progress in another wave: the voice and recogniser for under-18s).

Legend: [V] checked in the named repo doc this session; [I] proposed or inferred here. Where this
spec and §0b of the pricing doc differ, this spec refines it (it does not change prices or plans).
Package ids WD-*, SC-*, CL-*, FM-*, SR-* keep their meaning; new packages are **TD-***.

## 0. Summary

**The idea in one paragraph.** Every student keeps their own adaptive For you feed, at their own
pace; strong students keep moving ahead. The teacher sees rich analytics and **steers** that feed
with bounded inputs the engine already understands: assigned items (micro lessons, packs, stories,
book chapters, scenario missions), theme pushes, and **focus sliders** per student, group or class
("more verb conjugation"), each with a before/after chart of its effect. The student keeps scrolling
as usual; assigned work arrives as ordinary-looking cards with a small "Class" badge and a due chip,
and lives in a **Class** space with the **class feed**: posts by the teacher and students,
comments, reactions and visible "send to a classmate" shares. **No private messages.** Everything
social is switched on, scheduled and moderated by the teacher. Parents get the same idea, lighter:
progress, usage, time limits, a few assignments and presets, and a **family feed**.

**Principles.**
1. **Steering is a bounded input, never a takeover.** Sliders and assignments change *how often*
   the engine targets a concept and *what must appear*; maturity, level fit and the composer's
   variety rules still hold. A slider can at most roughly double a concept's share of learning cards.
2. **Honest, quiet steering.** No new screen or interruption for the student, but a steered card's
   "why" line says so ("Your teacher's focus: verb conjugation"). The age-appropriate design codes
   want a visible signal when adults shape or see a minor's activity [V schools spec §6].
3. **Analytics read rollups, not raw events,** and every view of a student record is logged.
4. **Under-13s follow Okiri Kids rules everywhere:** no free text, no voice off the device, no AI
   vendor sees their content, templated posts only, teacher approval before others see anything.
5. **Everything optional.** Challenges, homework, leaderboards, class feed, comments, sharing:
   each is a teacher switch, with safe defaults (leaderboards off, class feed on with pre-approval
   for under-13s, comments on for 13+).
6. **Web first for staff,** slim in-app views for quick tasks. Students never use the web dashboards.

**MVP for the first paying teachers** (spring 2027 pilots, high-school and higher-ed first because
under-13 needs the Kids classroom flavour and V12): classes and codes, roster, class overview,
mastery heatmap, at-risk alerts, time on task vs a minutes plan, level with ACTFL display,
assignment builder, focus sliders with the effect chart, theme push, content block/allow lists,
announcements, class feed v1 (teacher posts, discussion prompts, shared items, comments for 13+,
reactions, visible sends) with moderation queue, CSV export and weekly parent email. About
**16–18 engineer-weeks** on top of the feed engine (§6).

**Kids impact:** adapt. Okiri Kids classroom (K–8 under 13) reuses steering inside "Today's
adventure", the analytics as aggregates, and a templated, pre-approved class feed only if V12 is
decided; the Kids parent area gets the parent dashboard of §4 through the `kids-parent` API.

## 1. Teacher dashboard (okiri.app/teacher) and the in-app teacher view

### 1.1 Surfaces

- **Web, `okiri.app/teacher`** (main surface, WD-4): laptop and projector, all features.
- **In-app teacher view** (the teacher's own Okiri, Profile → "My classes"): today's alerts,
  the moderation queue, quick announce, approve a held post, start projector mode from the phone,
  and a student's one-page summary. No builders and no bulk settings on the phone.
- **Admin views** (school and district admins, WD-5): licences, seats, teachers, usage, invoices,
  district ceilings and blocked flags; aggregate analytics only, no single-student drill-down unless
  the admin is also a teacher of that class or opens it with a logged reason.

### 1.2 Screens

| Screen | What it shows and does |
|---|---|
| **Classes** | Cards per class: language, grade band, students active this week, minutes vs plan, alerts count, held posts count; create a class (language, grade, target level, term dates) → class code, link and QR |
| **Class overview** (home) | This week: active students, minutes by mode vs plan, assignments done/late, top 3 slipping concepts, at-risk list, active sliders with their trend, latest class feed activity |
| **Students** | Roster table (sortable): level (CEFR and ≈ ACTFL), minutes this week, streak-free activity strip, mastery %, vocabulary proven, assignments, alerts; bulk select → group, assign, slider |
| **Student detail** | Level over time, skills bars (the Profile's five), concept list with states, vocabulary growth, minutes by activity, speaking summary, assignments, sliders and their effect, portfolio, notes visible to co-teachers only |
| **Mastery** | The **class mastery heatmap** (§1.4) and the concept drill-down |
| **Assign** | The assignment builder (§1.5) and the list of assignments with completion |
| **Steer** | Focus sliders per class, group and student; theme pushes; groups (manual and suggested) |
| **Class feed** | The feed itself, the moderation queue, posting windows and feed settings (§3) |
| **Challenges** | Class challenges, teams, optional leaderboard and badges |
| **Reports** | Weekly parent report settings, exports (CSV, gradebook), printables, conference sheets |
| **Settings** | Class profile (grade, ceiling, blocked flags, kinds on/off; SR-6), allow/block lists, talk pool allotment, transcripts switch, co-teachers, substitute access, archive class |

### 1.3 Features, MVP vs later

MVP = in the first paying-teacher release. "Later" items keep their order of value.

| # | Feature | What it does | MVP |
|---|---|---|---|
| T1 | **Class mastery heatmap** | Concepts (rows, grouped by unit or category) × students (columns); cell colour = mastery state (proven, near, learning, weak, lapsed, not started); click a cell for evidence (answers, dates, source: lesson, feed, talk) | MVP |
| T2 | **At-risk alerts** | Rules (§1.4): inactivity, below plan, slipping concepts, falling comprehension; each alert has a suggested action (nudge, slider, assignment) and can be dismissed | MVP |
| T3 | **Time on task by activity type** | Active minutes per mode (interpretive, interpersonal, presentational, games/review; §5.3 of the schools spec) and per kind (video, news, reading, talk, packs) vs the minutes plan | MVP |
| T4 | **Level and CEFR/ACTFL progress** | Working band and estimate per skill over time; ACTFL shown as "≈ Novice High (A2)", never certified; Seal of Biliteracy "on track" estimate for 9–12 | MVP (Seal later) |
| T5 | **Vocabulary growth** | Proven words over time, estimated receptive size (FE-6 model), core-track band; words list per student behind a click | MVP |
| T6 | **Speaking practice summaries** | Minutes, scenarios done and goals reached, error concepts, better phrases, pronunciation concepts to work on, "how do I say" moments; **no raw audio for minors**; transcripts only for assigned missions where the school turns it on and students are told; under-13: on-device results only (counts) | MVP (summaries); transcripts later |
| T7 | **Assignment builder** | §1.5 | MVP |
| T8 | **Automatic differentiation groups** | Suggested groups from the heatmap (k-means over concept states, capped at 4 groups, each named by its weakest shared concepts: "Needs: passé composé, agreement"); the teacher accepts, edits or ignores; groups never visible to students | Later (manual groups MVP) |
| T9 | **Focus sliders** | Per student, group or class, with bounds and an effect chart (§2) | MVP |
| T10 | **Theme push** | Pick a theme list or topic nodes for a unit; the feed leans to it (`classThemeShare`) | MVP |
| T11 | **Content approval and block lists** | Block items, channels, topic flags and nodes; approve items into the class's theme lists; class ceiling (SR-6) | MVP (block, ceiling); approvals later |
| T12 | **Announcements** | Pinned teacher posts at the top of the Class space; optional push to 13+ | MVP |
| T13 | **Class challenges (teams)** | Team goals counted in team minutes or concepts proven, never individual scores by default; 1–4 weeks; a shared finish card | Later |
| T14 | **Leaderboards and badges** | Off by default; when on: team boards, or individual boards showing only the top 5 and the viewer's own row, never a bottom rank; badges for effort and completion, not time; none for under-13 except stickers | Later |
| T15 | **LMS gradebook export and rostering** | CSV now; Google Classroom (roster, assignment and grade sync), Canvas (LTI 1.3 with grade passback), then Clever/ClassLink | CSV MVP; integrations later (CL-9, CL-10) |
| T16 | **Weekly parent reports** | An email per student to linked parents: minutes, assignments, two concepts proven, one to practise, the teacher's note; school can switch off | MVP (basic) |
| T17 | **Substitute and lesson-plan mode** | A time-boxed substitute login (view, run projector, post announcements; no student detail, no settings) plus a printable "today's plan": assignment, projector set, discussion prompt | Later |
| T18 | **Projector mode** | Show one feed card (a clip, story excerpt, word pack) full screen to the class, with captions and tap-to-gloss; a **live poll** or quick check that students answer on their phones (class code, no names on screen; results as a bar chart) | Later (first after MVP) |
| T19 | **Printable worksheets** | From any item or pack: transcript at level with gaps, vocabulary list, comprehension questions (from stored checked questions only), answer key; PDF | Later |
| T20 | **Student portfolios** | Per student: proven concepts, finished books and stories, recap highlights, the student's class posts, selected "say it" clips (13+ only, school switch); exportable at term end | Later |
| T21 | **Moderation queue** | Held posts and comments, reports, mutes, incident export (§3.5) | MVP |
| T22 | **Misconception radar** [I, proposed] | The class's top error concepts across quick checks, packs and talk recaps this week, with one-tap "make it a slider" or "assign a micro lesson" | Later |
| T23 | **Conference sheet** [I] | One page per student for parent-teacher meetings: level, minutes, strengths, next steps | Later |
| T24 | **Exit ticket** [I] | A 3-question check sent to the class at the end of a lesson; answers are graded evidence | Later (with T18) |
| T25 | **Class word wall** [I] | Words the class proved this unit, as a printable and a projector view | Later |
| T26 | **Engagement vs learning quadrant** [I] | Students placed by minutes and by mastery gain, to spot "busy but not learning" and "learning fast, little time" | Later |

### 1.4 Definitions behind the analytics

- **Mastery state** comes from the engine's mastery rule (proving cards, two days, recognition,
  recall and production for grammar) [V feed plan §2.7]; the dashboard never computes its own.
  "Mastery %" = proven concepts / concepts in the class's target bands.
- **Time on task** = active time per activity type (`ActivityCredit`, CL-3), not app-open time.
  Only class-tagged activity counts for a consumer learner who joined with a personal account.
- **At-risk rules** (defaults, each editable per class) [V pricing §4.3, extended]:
  no activity on 5 school days; below 50% of the minutes plan two weeks running; 2+ concepts
  lapsed in 14 days; comprehension θ down beyond reliable change; assignments late twice in a row.
  Alerts are for the teacher only; the student never sees "at risk".
- **Level** = working band and per-skill estimate from placement and continuous level-setting
  [V placement doc §3]; the chart marks placement, level checks and level-ups.
- **Vocabulary** = proven lemma counts and the receptive estimate; per-word lists sit in the school
  schema as education records (owner decision TD-D6 on lemma-level data, §6.4).
- **Speaking** uses the post-call analysis (TALK-8 recap fields). Minors' speech runs on the stack in
  `docs/kid-safe-voice-stack.md`; audio is deleted after the recap unless a school-approved,
  student-told portfolio switch keeps a chosen clip for 13+ until term end.
- **Small groups.** Teachers see their own students by name (legitimate educational interest).
  Admin and district views suppress cells under 10 students [I].

### 1.5 The assignment builder

1. **What:** pick from the library (micro lesson, full lesson, word/phrase/scenario pack, Okiri
   Story, Rhymes & tales, book chapter at level, news item, feed clip, scenario mission), from a
   theme list, or "any N items from this theme"; or a **minutes plan** by activity type.
2. **For whom:** class, group(s) or students; optional per-level variants (the same book chapter
   at A1/A2/B1 for each student's level; a pack per core band).
3. **When:** start and due date, "spread over the days" or "all at once", late allowed or not.
4. **How it counts:** done = item completed (video ≥ 80% watched, chapter read to the end, pack
   drill answered, mission goals reached); score shown only for graded items; optional "grade"
   for the gradebook export (completion %, or accuracy on graded items).
5. **Preview** as a student of each level sees it; save as a template; copy to another class.

Reading assignments use the Read spec's level versions (`book:<excerptId>:<level>` and chapters)
[V read spec §2]; the student reads at their own level and the teacher sees chapter completion,
taps per 100 words and chapter questions.

## 2. How steering works in the engine

Steering adds one input, a **`SteeringPlan`**, to what the device engine already reads. The server
stores and syncs it; the device's `LearningSlotPlanner` (§2.7 of the feed plan) and `FeedComposer`
(§2.5) apply it. Nothing in the scorer's taste model changes, so the feed still feels like the
learner's own.

### 2.1 The inputs

| Input | Set by | What it is | Where the engine uses it |
|---|---|---|---|
| **Focus slider** | Teacher (student, group, class) or parent (child) | A target (a **concept group**, one concept, or a **skill**) and a strength: Off, Light, Medium, Strong; start and end date (default 2 weeks, max 6) | Planner value of learning candidates; learning-card share; a small media bonus (§2.2) |
| **Assignment** | Teacher or parent | Required items with a due date, or a minutes plan | New candidate source `assigned`; placement rules (§2.3) |
| **Theme push** | Teacher | Topic nodes or a theme list for a unit | Profile layer `P(t)` at `classThemeShare` (0.4 [V schools spec §3]); "theme only" filter for an assignment's "any N items" |
| **Class profile** | Teacher, district | Ceiling, blocked flags, kinds off, allow/block lists | Hard filter before scoring (SR-4) [V schools spec §3] |

**Concept groups.** Teachers think "conjugation", not concept ids. A `concept_groups` table maps a
teacher-facing name to concept ids of one language's taxonomy, built from the curriculum map's five
categories (grammar, vocabulary, pronunciation, phrasing, register) [V curriculum map §7]:
- grammar groups such as *Verb conjugation* (present regular and irregular, near future, modals,
  then past and future tenses by band), *Articles and gender*, *Pronouns*, *Questions and negation*;
- vocabulary domains (*Food and drink*, *Town and directions*), which also boost matching packs;
- *Pronunciation*, *Register and politeness*, *Everyday phrases*;
- **skill sliders** (listening, reading, speaking, vocabulary) that shift the activity mix
  instead of concept weights.

Groups are curated per language with the curriculum work (TD-D3); a teacher can also pick single
concepts from the heatmap.

### 2.2 Focus slider maths (bounded)

For a learning candidate `k` that gives evidence on a focus concept, with strength `s` ∈ {0, 1, 2, 3}:

```
LV'(k) = m(s) · LV_concept(k) + 0.15·s · [k targets a focus concept that is not proven]
m(s)   = 1.0, 1.3, 1.6, 2.0            (Tuning: steerFocusMultiplier*)
```

`LV_concept` is the certNeed, repair, progress and teach terms of the planner; the core-word,
review, taste and context terms are untouched. Also:
- **Learning share:** the level's target share rises by `0.02·s` (A1 0.25 → 0.31 at Strong) and
  never passes the hard cap `feedMaxInsertShare` (≈ 29% of cards) [V feed plan §2.5].
- **Focus budget:** at most **half of learning slots** in any 12 cards go to focus concepts, so
  due reviews and core words keep their place.
- **Novelty:** the "concept already got a card this session" penalty halves at Strong (2 cards per
  concept per session, not 1); "same kind twice" stays.
- **Media:** a content candidate whose Say-it lines or lexical profile hit the focus (concept-tagged
  lines, or ≥ 3 unproven words of a focus vocabulary domain) gains `0.1·s` in `V`; the server adds
  a `focus` candidate source (≤ 15% of the pool) so such items exist to choose from.
- **Skill sliders** move the activity mix inside the same caps: speaking +`0.1·s` on Say-it and
  scene candidates, reading raises `feedReadShare*` by `0.02·s` within its 0.03–0.20 bounds [V read
  spec §8.3], listening raises comfort-class clip share.

**Bounds per learner:** at most 3 active sliders (teacher and parent together), at most one Strong;
sliders from different adults on the same concept do not stack (the higher one wins).

**Which concepts a slider actually spends on.** Only concepts in the learner's reach:
`weak`, `lapsed`, `learning`, `nearMastery` or `frontier` (prerequisites met, band ≤ learner band +
1). Consequences:
- **Advanced students keep moving ahead.** Proven concepts get normal spaced review only; the
  slider moves to the group's next unproven concept. If every reachable concept is proven, the
  slider shows "Nothing left at this level" for that student and does nothing; it never holds a
  student back.
- **Concepts too far ahead** (e.g. the subjunctive for an A2 learner) turn into their unproven
  prerequisites; the teacher sees "Working on prerequisites first".

### 2.3 Assignments in the student's feed

- **Candidate source `assigned`.** The server returns the student's open assigned items with
  `origin.source = assigned`, `assignmentId` and `dueAt`, outside the normal quotas. Maturity and
  blocks still apply (an assigned item that fails the student's ceiling is refused at assignment
  time, with the reason).
- **Placement rules** (`Tuning`, new block "Steering"):
  - at most `feedAssignedPerWindow` (2) assigned cards per 12 cards, never in the first 2 cards of
    a session, at least 4 cards apart;
  - pacing: each day's target = remaining items / school days left (or all at once if the teacher
    chose it); items due today go first;
  - assigned **learning** items fill learning slots and count toward the share; assigned **content**
    (a clip, chapter, story) fills a content slot and skips the taste score but not the level mix
    rule unless the teacher assigned it "as is";
  - after the due date an unfinished item appears at most once a session, marked late.
- **Look:** the normal card with a small "Class" badge and a due chip ("Due Fri"); the "why" line
  reads "Assigned by Ms Diallo". Finishing it shows a quiet tick, no confetti.
- **The Today card** gains a line: "Class: 2 due today".
- **The Class space.** The app has no tab bar [V pass 2], so class members get a **Class chip** at
  the top of For you, beside the level ring (TD-D1). It opens: **Due** (to do, done, late), the
  **class feed** (§3), **Challenges** and **Announcements**. Students can also do assigned work
  straight from the list.
- **Minutes plans** are not enforced by the composer; a ring in the Class space shows progress by
  mode, and a mode that is behind gets the skill-slider bonus at Light automatically.
- **Notifications:** 13+ get at most one a day (a due reminder or a teacher-flagged announcement),
  inside quiet hours rules; under-13s get none (Kids rule) [V kids spec §5.6].

### 2.4 Precedence

| Order | Rule | Can the learner override? |
|---|---|---|
| 1 | Safety: maturity ceiling, blocked flags, teacher and district blocks, sensitive window | No |
| 2 | Assigned items, paced to the due date, inside the per-window cap | No (can do them early from the list) |
| 3 | Level eligibility and the comfort/easy/stretch mix | "Stretch me" as today |
| 4 | Focus sliders (bounded by §2.2) | No; the why line names them |
| 5 | Theme push (a weight) | No |
| 6 | The learner's own taste, follows, news mix, exploration | Yes, as today |

Taste still decides **which** eligible item fills each content slot; steering mostly decides
**which concept** a learning slot serves. That split is why the feed keeps feeling personal.

**Contexts.** A managed school account is steered all the time. A consumer learner who joins a class
with a personal account is steered only in that class's language, with a banner in Settings ("Your
class can steer your French feed"), and leaving the class removes the plan at once. A Kids child's
"Today's adventure" (a bounded path) takes assignments and sliders as recipe inputs [V kids spec §5.4].

### 2.5 Measuring the effect, fairly

Each slider gets an **effect card**: a chart of mastery on the targeted concepts from 14 days before
the start to now, against a comparison line, plus the cost.

- **Outcome:** for the targeted concepts reachable by the student, (a) mastery points (states
  mapped 0, 0.25, 0.5, 0.75, 1), (b) accuracy on **first attempts** of graded cards, (c) proven count.
  Retention probes (7/30/90 days, chosen by schedule, not by need) give the unbiased check later
  [V placement doc §5.1].
- **Comparison (difference in differences):**
  1. **Within the student:** untargeted concepts of the same band and similar starting state, over
     the same weeks. This removes "the student just worked harder this fortnight".
  2. **Across students** (group and class sliders): classmates without the slider, matched on band
     and pre-period mastery, when there are at least 5 on each side.
  3. **Pre-trend:** the targeted concepts' own slope in the 14 days before, projected forward.
  The card shows "with focus" against "expected without focus" and a plain verdict: *helped*,
  *no clear change*, *too early*.
- **Too early** until ≥ 10 graded first attempts on targeted concepts and ≥ 7 days. Intervals are
  bootstrapped over students and days; the verdict needs the interval to exclude zero.
- **Cost:** share of learning cards spent on focus, change in daily minutes and skip rate. If
  minutes fall by more than 20% against the student's own baseline, the card warns "the focus may be
  too strong" and suggests Medium.
- **Honest wording:** "associated with", never "caused", except in the later **fair test** option
  (T-later): the teacher splits a group at random, one half starts the slider now and the other in
  2 weeks (a stepped start), and the card reports the causal comparison.
- At expiry the teacher gets a summary ("Conjugation, Strong, 2 weeks: +0.18 mastery vs +0.06
  expected; 9 of 12 students improved") with buttons: extend, lower, end.

### 2.6 Data flow and contracts

1. The teacher saves a slider or assignment → `steering_plans` / `assignments` rows (§5.2).
2. The student's device receives the compiled plan for its language: a small `steering` block
   (plan version, focus concept ids with strengths and end dates, skill boosts, theme node ids,
   assignment refs) in the profile sync and echoed in the feed response, so a stale device catches
   up within one page. Optional field, no contract version bump (as FE-8 did for FeedItem v2).
3. The feed request carries `focusConceptIds` and `themeNodeIds` so candidate generation can add
   `focus` and `assigned` sources (FE-7 extension).
4. The device writes events (§5.4) with `assignmentId` and `steered: true`; rollups feed the
   dashboard and the effect card.

**FE-1 harness gates** (new): a synthetic class of 30 learners across A1–B1 with a Strong
conjugation slider must (a) raise targeted learning cards by 1.4–2.2× for students with reachable
targets, (b) keep content share, domain and level-mix rules within their bounds, (c) not change
anything for a student whose targets are all proven, (d) never show an item above a ceiling.

## 3. The class feed and posts

The class feed is the S1 class space of pricing §0b.9 [V], shaped as a feed. It lives in the
Class space, not in For you. If the teacher allows it, For you shows at most one "From your class"
card per 24 cards (a new teacher post or a discussion prompt), never in the first 6 cards.

### 3.1 Post types

| Type | Who posts | 13–17 (Okiri classroom) | Under 13 (Kids classroom, only if V12) | MVP |
|---|---|---|---|---|
| **Announcement** | Teacher | Text, pinned, optional push | Text, read aloud for pre-readers | MVP |
| **Discussion prompt** | Teacher | A question in the target language; students reply as comments; optional "replies hidden until you post" | Replies from a templated sentence builder | MVP |
| **Share a feed item** | Anyone | A clip, story, book excerpt, pack or recap highlight, with an optional caption | Item only, or with a templated caption | MVP |
| **Text post** | Students | Free text, moderated (§3.4), 280 characters, target-language-only mode optional | **None**; a templated sentence builder ("Aujourd'hui j'ai appris ___", word blocks from proven words) | MVP (13+) |
| **Poll** | Teacher; students if allowed | 2–4 options, in the target language | Teacher polls only, picture options | MVP (teacher) |
| **Achievement** | System, with the student's consent per post | "Finished *Le Petit Prince* at A2", "Proved 50 words" | Stickers ("Bravo !") | Later |
| **Voice note / "say it" clip** | Students, teacher switch | ≤ 30 s, recorded on the kid-safe voice stack, transcribed and moderated before posting, deleted at term end | **None** (no voice off the device) | Later |
| **Image** | Teacher only | Teacher images from Okiri's illustration set or an uploaded file the classifier passes; **no student photos** | Teacher images from Okiri's set only | Later |
| **Challenge** | Teacher | A class or team challenge card (T13) | Team challenges, no individual scores | Later |

Not offered to anyone: links typed by students, files, location, live video, polls by under-13s.

### 3.2 Comments, reactions, sends

- **Comments:** one level of replies under a post. 13+: free text, moderated like posts. Under 13:
  templated phrases and stickers only. The teacher can turn comments off per post or class-wide.
- **Reactions:** target-language stickers ("Bravo !", "Trop fort !", "J'adore"), per language,
  learning in themselves. No counts shown on student posts unless the teacher allows it (no
  popularity contests) [I].
- **Send to a classmate** is a **visible share, not a message:** the item lands in the recipient's
  "Sent to you" shelf in the Class space and a line appears in the class feed ("Ana sent Leo a word
  pack"). A teacher setting makes sends "teacher-visible only" (shelf plus the teacher's log, no feed
  line). A send carries an item and, for 13+, an optional caption that goes through the same
  moderation; under-13 sends carry a templated phrase. A student can turn off receiving sends.
- **No private messages** between students, or between a teacher and one student. Teacher-opened
  **task chats** (pair or group, 13+, visible to the teacher, closing with the task) stay a later
  option (SC-4) [V pricing §0b.9].

### 3.3 Teacher controls

Class feed on/off; **who can post** (teacher only; teacher + students); **pre-approval** (every
student post and comment waits for the teacher: default for under-13s and for the first 2 weeks of
any class, then optional); **posting windows** (school hours by default, set per weekday); slow mode
(one post per student per N minutes); target-language-only mode; comments on/off; sends on/off or
teacher-visible only; mute a student (a day or the term); lock a post; pin; close the feed; display
names (first name + initial, or a nickname from a list) and avatars from Okiri's set, no photos.
A banner in the class feed always says "Your teacher can see everything here."

### 3.4 Moderation

Every student post, caption, comment and voice transcript passes, in order [V pricing §0b.9]:
1. **On device and server:** per-language word lists built with native reviewers; a personal-data
   detector (phone, email, address, handles, "meet me", URLs, other students' full names); link and
   image blocking; rate limits; repeat detection.
2. **An own-hosted open-weight classifier** for bullying, sexual content, self-harm, hate and
   grooming signals. Student content never goes to a third-party AI vendor. A confident "bad"
   blocks with a kind message ("This can't be posted. Try saying it another way."); an uncertain
   result is **held for the teacher**, not posted.
3. **Teacher queue** (web and in-app): approve, edit-and-approve is not allowed (the teacher may not
   rewrite a student's words), remove, mute, export an incident.
4. **Report and block** on every post, comment and send: two reports from different students hide
   the item until reviewed; blocking a classmate hides their posts and sends for the blocker; the
   teacher sees blocks.
5. **Escalation** to Okiri trust and safety: self-harm signals show help resources to the student
   and alert the teacher or the school's safeguarding lead per the DPA; credible threats go to the
   school; child sexual abuse material is reported to NCMEC and preserved as US law requires.
6. **Quality check:** a monthly sample of classifier decisions reviewed by Okiri staff, per language;
   false-hold rate target < 5% of posts [I].

### 3.5 Age rules in one place

| | 13–17 | Under 13 (only if V12) | Adults (higher ed) |
|---|---|---|---|
| Free text | Moderated posts and comments, teacher switch | None, templated only | Moderated |
| Voice | Teacher switch, ≤ 30 s, kid-safe stack, term-end deletion | None | Teacher switch |
| Images | Teacher only | Teacher only, Okiri set | Later |
| Sends | Visible shares | Visible shares, pre-approved | Visible shares |
| Pre-approval | First 2 weeks by default, then optional | Always | Optional |
| Notifications | ≤ 1 a day | None | ≤ 2 a day |

Without V12, under-13 classes get no class feed: only announcements from the teacher, read aloud.

### 3.6 Retention, deletion, accessibility

- Posts, comments, sends and reactions are deleted **30 days after the term ends** (a school can
  shorten it); voice clips at term end; moderation records and reports after 1 year or per the DPA;
  nothing is used for training; the school can export everything first (an education record) [V
  pricing §0b.9].
- A student can delete their own post or comment at any time (a moderation copy is kept 30 days if
  it was reported).
- **Accessibility:** WCAG 2.1 AA on the web and the in-app Class space; VoiceOver labels on every
  sticker and reaction; Dynamic Type; captions on shared clips; read-aloud of posts in the target
  language with the same audio route as glosses; templated builders usable by switch control;
  colour is never the only signal on the heatmap (patterns and labels too).

## 4. Parent dashboard (okiri.app/parent and in-app)

### 4.1 Where it lives

- **In-app:** the parent's Okiri, Profile → **Family** (FM-6) [V pricing §3.4]. Most parents never
  open a laptop, so the app view is the full parent dashboard, not a slim one.
- **Web:** `okiri.app/parent` (family, teens, billing on US web checkout) and `okiri.app/kids` (the
  Kids parent area) [V pricing §0b.8]. The Kids parent area reads the **Kids backend through the
  `kids-parent` API**, aggregates only; no child data is copied into the main backend.
- Children never see the parent dashboard; Okiri Kids keeps its own parent area behind the gate.

### 4.2 Features

| # | Feature | Kids child (4–12) | Teen (13–17) | Adult family member | MVP |
|---|---|---|---|---|---|
| P1 | **Child list** | Nickname, avatar, band, languages, today's minutes, a dot if something needs the parent | Same, teen-set name | Only if they share | MVP |
| P2 | **Progress** | Words and phrases proven, songs learned, stories finished, level band; only what was proven (no "understood N%") | Level, skills bars, concepts proven, books finished | Shared items only | MVP |
| P3 | **Usage** | Minutes a day, days active a week, time of day, sessions | Minutes and days, shown to the teen as "your parent can see your minutes and progress" | No | MVP |
| P4 | **Time limits** | Daily limit (15/20/25 min by band), quiet hours, bedtime, extra play | Optional daily reminder, no hard limit by default (teen autonomy; the parent can set one with the teen told) | No | MVP (Kids), teen later |
| P5 | **Assigning** | Rhymes, stories, word packs, a lesson, with a due date; done/not done | Same, plus book chapters | No | MVP |
| P6 | **Focus sliders, lighter** | Presets only: *Words*, *Listening*, *Speaking games*, *Reading*, plus vocabulary domains ("Food", "Animals"); Off/Light/Medium | Presets + concept groups, Off/Light/Medium (no Strong) | No | Later (after teacher sliders) |
| P7 | **Content settings** | News, guided talk, microphone, bedtime mode, shows (v2) | News on/off, ceiling stays 13+; kinds on/off | No | MVP |
| P8 | **Family feed** | §4.4 | §4.4 | §4.4 | Later |
| P9 | **Weekly digest** | Email to the parent (opt-in): minutes, two things proven, one to try together, a learn-together idea | Same, shorter, the teen gets the same summary | Optional self-digest | MVP |
| P10 | **School link** | If the school allows: the teacher's weekly report and due work, read-only | Same | No | Later |
| P11 | **Learn together** | Starts the Kids learn-together or bedtime mode from the parent's phone | — | — | Later |

**Lighter than the teacher view:** no heatmap, no groups, no effect statistics (a simple "since you
turned on *Words*: 14 more words proven, usual pace 9"), no class feed moderation beyond the family,
no exports beyond the deletion export, no at-risk rules (one gentle "no play for 5 days" note).

### 4.3 Linking a child with verifiable parental consent

1. Parent, in Okiri: Family → Add a child → nickname, avatar, age band, languages. The profile is
   created **in the Kids backend** (main backend keeps a pointer and the seat) [V pricing §3.5].
2. **Consent first.** The parent reads the direct notice (what is collected: progress aggregates,
   assignment results, device link; what is not: no free text, no audio off the device, no third
   parties) and gives **verifiable parental consent** by text-plus or email-plus confirmation to the
   parent account, recorded with the notice version (decision D9 stands; the lawyer decides whether
   the purchase itself counts) [V pricing §3.5, §6.2].
3. Okiri shows a 6-digit link code and QR (15 minutes). On the child's device: Okiri Kids → parental
   gate → "Link to a parent's Okiri" → scan. The device binds to the profile.
4. The parent sees aggregates only. Revoking consent deletes the child's server data and unlinks
   devices (on-device progress stays until the app is deleted).
5. **Classroom children** are linked by the school (school authorisation for the educational
   purpose); a parent of a classroom child can add a family link for home use with their own
   consent, and the two stay separate (school data is the school's record).

**Teens (13–17)** join a Family by invite; the teen accepts on their device and sees exactly what the
parent will see before accepting. No consent flow is needed for 13+ under COPPA; the visible-signal
rule of the age-appropriate design codes applies [V pricing §0b.8].

### 4.4 The family feed

A closed feed for one family's members (adults, teens, Kids profiles), inside Profile → Family and
the Kids app's parent-approved "Family" shelf.
- **Adults:** free text, share items, polls ("Which story tonight?"), photos later; filtered for
  personal-data leaks to minors only where a minor can see it.
- **Teens:** free text and item shares, moderated by the same pipeline as the class feed; visible
  only to family members.
- **Kids profiles:** templated phrases, stickers and item shares, approved by a parent before other
  members see them; posts are read aloud. This is a narrow exception to Kids spec §5.10 ("no
  social features"), like V12, so it is an owner decision (TD-D9) and needs Apple Kids Category and
  the lawyer first.
- **Family challenges:** "Learn 20 food words this week together", counted for the family as a
  whole.
- No one outside the family, no discovery, no direct messages between members inside Okiri (families
  already have their own messaging). Retention: 12 months rolling, deletable by the owner.

## 5. Data model, roles, permissions, APIs, events, privacy

### 5.1 Roles and what each can do

| Action | Student | Kids child | Teacher | Co-teacher | Substitute | School admin | District admin | Parent | Okiri support |
|---|---|---|---|---|---|---|---|---|---|
| See own progress, Class space | ✓ | ✓ (Kids app) | — | — | — | — | — | — | — |
| See a student's record | own | — | own classes, term only | same as teacher | no | aggregates; a record only with a logged reason | aggregates | own child (aggregates for Kids; teens per §4.2) | break-glass, logged, time-limited |
| Assign, sliders, themes | — | — | ✓ | ✓ | — | — | — | own child (§4.2) | — |
| Class settings, ceilings, blocks | — | — | ✓ | ✓ except delete class | — | school-wide lower ceiling | district-wide lower ceiling | own child's settings | — |
| Post to class feed | if allowed | templated, if V12 | ✓ | ✓ | announcements | read-only | — | — | — |
| Moderate | report, block | report | ✓ | ✓ | — | escalations | — | family feed | T&S escalations |
| Export | — | — | CSV of own classes (re-auth) | ✓ | — | school export, deletion | district export | own child's data | on school request |
| Licences, seats, invoices | — | — | own Teacher licence | — | — | ✓ | ✓ | family billing | — |

Staff (teacher, co-teacher, admin) need **MFA**; exports need re-authentication; substitutes get a
time-boxed role ending automatically (default 3 days).

### 5.2 Tables (main backend, school schema; Kids data stays in the Kids backend)

Existing or already specified [V pricing §0b.8, §3.6]: `orgs`, `org_memberships`,
`class_memberships`, `families`, `family_seats`, `assignments`, `assignment_progress`,
`class_daily_rollups`, `student_concept_mastery`, `data_access_log`, `content_ratings` (SR-1).

New:
- `classes(id, org_id?, owner_teacher_id, language, grade, target_level, term_start, term_end,
  profile jsonb, feed_settings jsonb, status)`; `class_codes(code, class_id, expires_at)`.
- `class_groups(id, class_id, name, kind: manual|suggested, member_ids, created_by)`.
- `concept_groups(id, language, name, concept_ids[], category, curated_by)`.
- `steering_plans(id, owner_kind: class|group|student|child, owner_id, set_by, role, target_kind:
  concept_group|concept|skill, target_id, strength 0–3, starts_at, ends_at, status, version)`.
- `steering_compiled(learner_ref, language, plan jsonb, version, updated_at)`: what the device reads.
- `steering_effects(plan_id, day, targeted_score, control_score, expected_score, n_attempts,
  minutes, skip_rate, verdict)`: written nightly by `steering-report`.
- `assignment_items(assignment_id, item_ref, kind, level_variant, order)` beside the shared
  `assignments` (FM-7 / CL-2); `assignments` gains `owner_kind: class|group|student|child`.
- `class_posts(id, class_id, author_ref, kind, body_ref, item_ref, status: live|held|removed,
  created_at, delete_after)`; `post_comments`, `post_reactions`, `class_sends(id, class_id,
  from_ref, to_ref, item_ref, caption_ref, visibility)`.
- `post_bodies(id, text, lang, moderation jsonb)`: free text kept apart so deletion jobs and access
  rules can treat it separately; voice clips in a bucket with a term-end lifecycle rule.
- `moderation_holds`, `reports`, `blocks`, `mutes`, `incidents` (export bundle refs).
- `announcements`, `challenges`, `challenge_teams`, `polls`, `poll_answers` (projector polls keep
  only counts after the session).
- `parent_digests(id, recipient, subject_ref, week, sent_at)`, `consents(subject_ref, kind: vpc|
  school_auth|teen_visibility|transcripts, version, method, at)`.
- `family_posts` and friends mirror the class tables under a `family_id` (Kids profiles' posts in
  the Kids backend).

**Row-level security:** a teacher reads rows of students in classes they teach, during the term
(plus 30 days), class-tagged only; every dashboard query goes through views that write to
`data_access_log(actor, subject, scope, at)`. Rollups only; no dashboard reads `events_v2` rows.

### 5.3 APIs (Edge Functions; names are placeholders)

| Function | Does |
|---|---|
| `teacher-classes` | Create/archive classes, codes, CSV roster, co-teachers, substitutes |
| `teacher-analytics` | Overview, heatmap, student detail, alerts, minutes, vocabulary, speaking summaries (from rollups) |
| `teacher-steer` | Sliders, themes, groups (manual, suggested), effect cards |
| `teacher-assign` | Builder, templates, per-level variants, completion, gradebook CSV |
| `class-feed` | Posts, comments, reactions, sends, polls; student and teacher sides |
| `moderation` | Pre-post checks, classifier call (own-hosted), holds, reports, blocks, incident export |
| `steering-sync` | Compiles plans to `steering_compiled`; served in profile sync and the feed response |
| `steering-report` | Nightly effect computation and expiry summaries |
| `parent-family` | Family dashboard reads, controls, assignments, presets, digest settings |
| `kids-parent` | Existing Kids parent API (aggregates, controls, assignments) [V pricing §3.6] |
| `digest` | Weekly parent and teacher emails (no third-party tracking pixels) |
| `school-export` / `school-delete` | FERPA export and deletion per school, class or student |
| `projector` | Realtime channel for projector mode and live polls (counts only) |

Later: Google Classroom and Canvas (LTI 1.3 Advantage: names and roles, assignment and grade
services), Clever/ClassLink rostering and SSO (CL-9, CL-10).

### 5.4 Events (added to `events_v2.json`; `targetLanguage` on every one; never text or audio)

`assigned_card_shown`, `assigned_item_complete` (`assignmentId`, `late`), `steering_applied`
(plan version, focus count, `steered` card share), `class_space_open`, `class_post_create` (kind
only), `class_post_held`, `class_comment_create`, `class_send` (item kind), `class_report`,
`class_block`, `projector_poll_answer` (option index), `parent_control_change` (control name).
Learning events (answers, mastery changes) gain optional `assignmentId` and `steered`.

### 5.5 Privacy and law

- **FERPA:** Okiri is a school official under the school's direct control; data used only for the
  school; parents' rights through the school; export and deletion on request and at contract end
  [V schools spec §6]. Class posts are part of the education record.
- **COPPA:** under-13 students only through Okiri Kids classroom on school authorisation for the
  educational purpose; family use on verifiable parental consent; no free text, no voice off the
  device, no AI vendor; written retention policy and security programme (2025 rule).
- **State laws:** no ads, no sale, no non-school profiles, deletion; NY Ed Law 2-d Parents' Bill of
  Rights; Illinois SOPPA vendor list and breach notice; the SDPC National DPA with state exhibits.
- **Age-appropriate design codes:** high-privacy defaults, visible signals ("Your teacher can see
  this space", "Your class can steer your feed"), no engagement nudges for minors: no streak
  pressure, notifications capped, leaderboards off by default.
- **Taste profiling for school accounts:** level adaptivity plus in-class taste from swipes for 13+;
  under-13 taste limited to picked interests [V schools spec §2]. Nothing crosses from a consumer
  account into school data, or back.
- **No training** on student or child data; **no third-party analytics** or scripts on any dashboard;
  strict CSP; encryption at rest and in transit; SOC 2 Type II plan at district scale.
- **Audit log** of every record view and export, available to the school admin on request.

### 5.6 Deletion coverage

| Event | What is deleted or kept |
|---|---|
| Student leaves a class | Class-tagged rollups and posts stay with the school's record until term end + 30 days; steering removed at once; the student keeps personal progress |
| Term ends | Posts, comments, sends after 30 days; voice at term end; moderation records 1 year; rollups per the DPA (default: 1 year after the term, then aggregated) |
| School or district asks / contract ends | `school-delete` removes all students' school schema rows, posts, clips, logs beyond legal holds; certificate of deletion |
| Managed student account deleted | Everything in the school schema for that student, after the school confirms |
| Consumer learner deletes their account | `delete_user_data` removes personal data and class memberships; the school keeps an export taken before, as its record |
| Parent deletes a Kids child or revokes consent | Kids backend profile, rollups, assignments, family posts by the child; pointer and seat in the main backend |
| Parent deletes the family | Family, seats, family feed, digests; each adult's own Okiri stays |
| Teacher leaves | Classes transfer to a co-teacher or admin; teacher notes go with the class |
