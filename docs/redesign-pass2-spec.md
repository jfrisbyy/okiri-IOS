# Redesign pass 2: feed-first, no gates, micro and full lessons

These are the owner's decisions of 7 December 2026, made after the first redesign pass
(docs/redesign-spec.md). Where this document and the first spec disagree, **this one wins**.

## Decisions

**Languages**
- The learner's own language is English only. The language they learn is French only. Nail
  this pair before adding others.
- Onboarding still asks for both. The pickers show these two choices, with others marked
  "Coming soon" (not selectable).

**Feed-first app, no tab bar**
- The app opens on **For you**, and its first card is a daily **Today** card. Swipe past it
  and the content flows.
- The Today card holds: continue your lesson, a mixed session ("Mix it up"), reviews due,
  and a level ring. It changes daily, for example highlighting a newly mastered concept.
- Two small glass buttons stay at the top; the bottom stays free for subtitles.
  - **Left: a level ring** opens **Learn**: the path through units and concepts, full
    lessons, the practice modules (Speak, Talk, Read, Review, Listen, Watch, tools) and the
    "Mix it up" button.
  - **Right: an avatar** opens **Profile**: profile, settings, feed preferences and sign-out.

**Library replaces My words.** It holds words, phrases, concepts (grammar skills with their
mastery state) and saved clips. It's reached from Learn and from Profile.

**Onboarding without commitment**
1. Pick your language (English), then the language to learn (French).
2. Straight into the feed, as a guest on this device.
3. The first time the learner saves something (a word, a clip, a phrase), ask them to create
   an account. Nothing they did as a guest is lost: the app already migrates on-device
   progress at first sign-in.
4. After the account, offer a choice: "Take a placement test" (the existing assessment) or
   "Let Okiri figure it out" (the existing declared-beginner path; the level then adapts from
   feed and lesson answers).

**Removed**
- Hearts are removed entirely. Mistakes never block practice. Keep decoding old saves that
  carry hearts.
- Time-based unlocks are removed: no "read 15 minutes to open Listening". All modules are
  open. Content is matched by level, not gated by minutes.
- Daily goals are removed: no "3 lessons a day", no minute targets, no natural stopping
  points and no "done for today".

**Streaks stay.** A streak day is any day the learner did something that teaches French: a
quick check, a micro lesson, a lesson, a speaking prompt or a review.

**Micro lessons in the feed, full lessons to level up**
- A **micro lesson** is a feed card worth about a minute: one concept, one rule, and 3–4
  items drawn from the concept's existing authored content. It teaches and practises.
- **Full lessons** live in Learn: the existing lesson flow. **A learner levels up when they
  have passed the full lessons of their current level** (each authored concept of the band
  has a full lesson completed at or above `Tuning.fullLessonPassAccuracy`). There is no
  separate exam.
- The displayed level, and the level-up moment, follow this rule. The engine's internal
  ability estimate keeps driving selection.

**Other feed changes**
- **Progress cards** appear in the feed now and then: a concept mastered, words learned
  recently, a level-up. They replace goals.
- **Copy the subtitle:** on any video card, tap a subtitle line and choose "Say it". The
  learner records, then sees how their attempt compares with the line. The scoring is a pure
  function, tested.
- **Swipe reviews:** Review is a card stack. Swipe right means "knew it", left means "again".
  It uses the existing review scheduling.
- **Safe content:** YouTube search uses `safeSearch` (strict or moderate, set in Tuning).
  Age-restricted videos are skipped (`contentDetails.contentRating.ytRating`).
- **Speed is a top priority.** The first card shows within a second (cache the last feed
  page on device), and the next cards are preloaded.

**Beginners (zero French).** Still being designed with the owner, and not part of this pass
beyond keeping the existing declared-beginner path working. Don't build difficulty swipes
yet. One rule is already decided:
- **For you is always mostly media**, at every level, beginners included.
- Micro lessons, quick checks and progress cards are scattered in, never the majority.
- Beginners get *easier media*: simple phrases, learner-friendly sources and more support.
  They do not get more lessons. Dedicated learning lives in Learn.

## Unchanged from pass 1

The design system, the glass rules, the feed engine and cards, the screen restyles, and the
ground rules and verification steps in docs/redesign-spec.md.
