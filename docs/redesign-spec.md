# Okiri redesign: the whole app in the feed's style

Owner-approved direction (December 2026), from the two prototypes:
- Feed: https://claude.ai/artifact/GkK45LAcjqMDo1SfQ2Rzah
- Whole app: https://claude.ai/artifact/Gyd87VdYsMEocrvt2erJxp

The goal is one modern, social-app feel across every screen. The app is dark and full-bleed,
content comes first, and controls sit in Liquid Glass. A real For You feed of YouTube Shorts,
clips from long YouTube videos and news sits at the centre.

**Owner feedback to honour:**
- Keep the bottom of every screen calm. Subtitles or the content are the focus; source
  details go into an expandable sheet.
- No like counts anywhere. A like is a private signal to the feed.
- No "follow creators" as a social feature (superseded 7 December 2026: learners can follow channels, outlets and topics as a taste control; see redesign-pass3-notes.md).
- Too much blank space in the prototype's lessons. Fill screens with purpose: larger type,
  context, examples, and the content anchored where the eye is, not floating in emptiness.

## Ground rules (unchanged from CLAUDE.md, restated because they bind every agent)

- `ios/FluentFrenchIOS/` is the only code to change. Never touch `expo/`.
- Every constant lives in `Services/Tuning.swift`, named, with a one-line comment. There are
  no magic numbers in logic. Layout sizes in views (paddings, corner radii, font sizes) are
  design tokens, not engine constants. They belong in `Theme`, `Space` or `Radius`, or the
  view's own `private enum Layout`, never in `Tuning`.
- The engine stays view-free. No new logic goes in SwiftUI views. Anything decidable (what
  to show, ranking, windows, copy choice) lives in a nonisolated or `@MainActor` model under
  `Models/` or `Services/` that the Linux harness compiles and tests.
- Do not invent French. Copy changes are English UI strings. French shown to learners comes
  from content, services or existing copy.
- The deployment target stays iOS 18. Liquid Glass APIs (`glassEffect`, `.buttonStyle(.glass)`)
  are iOS 26 only. Use them only through the wrappers in `Theme/Glass.swift`, which fall back
  to materials.
- Preserve behaviour you don't own. Every screen keeps its existing logic, store calls,
  gating, sync and accessibility work. This is a visual and structural overhaul, not a
  rewrite of the learning engine.

## Verification every agent runs before reporting

1. `ios/tools/linuxbuild/run.sh`: the full harness must pass with 0 warnings. If you add
   engine files, also add them to `ios/tools/linuxbuild/engine-files.txt`.
2. Parse-check every SwiftUI file you touched:
   `docker run --rm -v "$PWD/ios":/w -w /w mirror.gcr.io/library/swift:6.2-noble swiftc -parse <paths relative to ios/>`.
3. Run `python3 ios/tools/import_lint.py` and `python3 ios/tools/foundation_lint.py`.
4. Run a compile-risk self-review. Views cannot be type-checked on Linux. For every type,
   member and initializer you call in a view, open its declaration and confirm the name,
   labels, optionality and isolation. Prefer APIs already used elsewhere in this codebase.
   Never use an iOS 26 API outside `if #available(iOS 26.0, *)`.

## Design system (`Theme/Theme.swift`, `Theme/Glass.swift`, `Components/GlassComponents.swift`)

**Palette.** Dark, with Okiri orange and teal. `Theme`'s existing token names are kept; their
values are now the dark palette, so every screen flips at once. Restyle against these names.

| Token | Value | Use |
|---|---|---|
| `background` | #0C0A09 | screen ground |
| `backgroundSecondary` | #171311 | grouped areas |
| `backgroundTertiary` | #221B18 | wells, inputs |
| `card` | #1C1715 | opaque surfaces where glass is wrong (long lists) |
| `primary` | #F97316 | fills, active states |
| `primaryText` | #FDBA74 | orange text on dark |
| `secondary` | #0D9488 | teal fills |
| `text` / `textSecondary` / `textMuted` | white / 68% / 55% | text |
| `border` | white 12% | hairlines |
| `success` / `error` / `warning` text | #6EE7B7 / #FCA5A5 / #FCD34D | status text |

**Glass.**
- `.glassSurface(in: shape, tint:, interactive:)` gives real Liquid Glass on iOS 26 and
  `.ultraThinMaterial` plus a hairline on iOS 18–25.
- `GlassCircleButton`, `GlassCapsuleButtonStyle`, `PrimaryCapsuleButtonStyle`,
  `StorySegmentsBar`, `ProgressRing` and `AuraBackground` live in
  `Components/GlassComponents.swift`. Use them; don't re-roll them.

**Look.**
- Full-bleed screens on `AuraBackground()`: a dark ground with soft orange and teal glows.
- Large bold titles: 30–34 pt, tight tracking.
- Sections are headed by 20 pt semibold text, not tracked capitals.
- Cards are glass, or gradient "covers" (like Reels covers) for things you open.
- Corner radii: 22–30 for cards, capsules for buttons and chips.
- One primary action per screen, as an orange capsule. Secondary actions are glass capsules.

**Motion.** Use subtle spring transitions, and respect `Theme.motion(_:reduceMotion:)` as
today.

**Appearance.** `UIUserInterfaceStyle` is Dark (pbxproj). The forced-light work from the UX
pass is superseded.

## Navigation

`RootView` shows a `TabView` with four tabs. On iOS 26 this gets the system Liquid Glass tab
bar for free:
- **Learn**: `HomeView`, restyled.
- **For you**: `FeedView`, new.
- **My words**: `DeckView`.
- **Profile**: `ProfileView`.

Lessons, Speak, Talk, Read, Review and the tools open full-screen over the tabs, as they do
today. The placement and onboarding flow stays the root before the tabs, unchanged in logic.

## Screens

**Learn (`HomeView`).** Keep all plan, unlock, bridge, capstone, retention and toast logic.
Present it as:
- a "Bonjour" title row with streak and hearts glass pills;
- a stories row of rings: word of the day, words to review, streak, and Talk if unlocked;
- a hero gradient card for the next lesson (unit, title, one-line purpose, "Start lesson"
  capsule);
- a row of three progress rings for today's plan;
- "Practice" as a horizontal carousel of gradient cover cards, one per unlocked module.
  Locked modules show a lock and the existing unlock reason;
- "Tools" as glass capsules (Tenses, Accent, Idioms, Scenarios, Translator, Progress).

Remove the profile sheet button, since Profile is now a tab, and the deck entry, since My
words is now a tab.

**Lessons (`Views/Lesson/*`).**
- Story-style: `StorySegmentsBar` at the top, a close glass button, and a hearts pill.
- One card at a time. Teaching cards are big glass cards with the French at 28 pt, the
  English, and a tip chip. Question options are glass capsules or rounded glass rows; the
  arrange chips are glass.
- The verdict is a glass sheet tinted green or red at the bottom with "Continue".
- The completion screen has a score ring, XP and streak, with "Next lesson" first.
- **Fix the blank space.**
  - Anchor the prompt high.
  - Give the card the middle of the screen.
  - Use the space for the example sentence, the word in context, or the concept's one-line
    rule.
  - Keep the action at the bottom.
  - No screen should be mostly empty.

**For you (`FeedView`, new).** A vertical paging feed: one card per screen, snapping. Cards:
- **Short:** a vertical YouTube embed, full-bleed.
- **Clip from a long video:** a 16:9 embed over a blurred, dimmed backdrop, playing only the
  chosen window (seek to the start, loop at the end), with a "Full episode · N min" glass
  capsule that opens `WatchPlayerView` at the clip's end.
- **News snap:** image, outlet, headline, a two-line summary, and "Read the article" opening
  the existing reader.
- **Quick check:** a word the learner saved or met, with three glass options.
- **Speak prompt:** a prompt in French with English below and a mic glass button that opens
  Speak with that prompt.

Chrome:
- Subtitles are centred above the bottom, from `TranscriptService` and timed to the player's
  `currentTime`. The current words are white and the rest 65% white. Words are tappable to
  the existing word-capture sheet.
- A small source glass pill ("creator · YouTube ⌃") opens a details sheet: title, source,
  level, topic, "why you're seeing this", Watch full video or Open original, Share, Not
  interested.
- A right rail of three glass circles: like, save, more. No counts.
- Top: a feed-settings glass button (left), "For you", and a language pill (right).
- **Feed settings sheet:**
  - card-type toggles;
  - "At my level" or "Stretch me";
  - "What it learned about you" topic bars, with Reset.

Only the active card's player plays. The next card is preloaded, and players further away
are torn down.

**Speak (`SpeakView`).** A prompt-first full screen: the French prompt large, the English
below, helper chips, and a 30 s / 60 s toggle. The big glass mic leads to a countdown ring
and live waveform, then a feedback screen (what we heard, fixes, tip, words saved). Keep the
existing recording, scoring and saving logic.

**Talk (`ConverseView`).** A call screen: a gradient orb for the partner, live captions as
chat bubbles (tap words), and glass mute, captions and red hang-up buttons. Then a recap
sheet. Keep all existing call, transcription, correction and teardown logic.

**My words (`DeckView`) and review.**
- A title row with a count pill, and a "N to review" teal hero card with "Start review".
- Filter chips, then saved words as two-column gradient tiles: word, "from <source>",
  strength dashes.
- Review runs as story-style flip cards with Again and Got it. Reuse the existing review
  logic and screens (`RetentionView` / `GapsView`, whichever drives review today).

**Profile (`ProfileView`).**
- Avatar ring, name, "Learning French · level".
- Three glass stat tiles: streak, words, time.
- A level ring card, and an unlocks row (Reading, Listening, Speaking, Watching).
- A saved-clips grid, from feed saves.
- Settings rows, including Feed preferences, which opens the feed settings sheet.

**Read, Listen, Watch, tools, onboarding.** Restyle to the same system: glass headers and
back buttons, cover-card lists, a clean reader with Literata-style serif body if available
(otherwise system serif), tappable words, and glass controls. Welcome, Assessment and
Preferences go dark with glass, keeping their logic.

## Feed engine (view-free; compiled and tested on Linux)

**`Models/FeedItem.swift`**
- `FeedKind` cases: `short`, `clip`, `news`, `quickCheck`, `speakPrompt`.
- `FeedTopic` maps from the YouTube category id and from `NewsCategory`.
- `FeedItem` (Identifiable, Hashable, Sendable) has `kind`, `topic`, `level`, `title`, and
  `source` (creator, platform, url). It carries optional payloads: video (id, duration, clip
  window, vertical), `NewsArticle`, gap id, `SpeakingPrompt`, and a `why` line.

**`Models/FeedTaste.swift`** (Codable)
- Holds topic affinities, hidden kinds, the stretch flag, recently seen ids (capped), and
  not-interested topics and creators.
- `record(_ signal: FeedSignal, item:)` applies the deltas held in Tuning. The signals are
  watched fraction, fast skip, like, save, not interested, opened full video, and looked up
  a word.

**`Services/ClipFinder.swift`** (pure). Picks the most watchable window of a long video from
its transcript:
- a length between Tuning's clip min and max;
- starts at a sentence start and ends at sentence end punctuation;
- skips the intro;
- speech density stays within a readable words-per-second band;
- a bonus for question and exclamation marks, as a reaction proxy.

With no transcript it falls back to a fixed fraction window.

**`Services/FeedRanker.swift`** (pure, seeded). Scores each candidate on topic affinity,
level fit (or stretch), freshness, and an exploration share. It then composes the feed:
- hidden kinds are filtered out, and seen items are dropped;
- no creator repeats within N cards;
- a quick check is inserted every N cards (if the learner has words), and a speak prompt
  every M.

**`Services/FeedSourceService.swift`**
- YouTube, cheap first: `videos.list chart=mostPopular regionCode=FR` per mapped category
  costs 1 unit each. A small, session-capped number of
  `search.list type=video videoDuration=short relevanceLanguage=fr` calls (100 units each)
  fills Shorts.
- Shorts are videos up to Tuning's short max (180 s). Long sources must exceed the clip-source
  minimum.
- Prefer French audio (`defaultAudioLanguage` / `defaultLanguage` starting "fr"). Non-French
  videos are allowed only as clips when French subtitles are obtainable through
  `TranscriptService`.
- News comes from `NewsService`, with the curated fallback.
- Everything goes through the existing services' curated fallbacks when there's no key.
- Language comes from a `FeedLanguage` value (French today) so other languages plug in later.

**`Services/FeedModel.swift`** (`@MainActor @Observable`)
- Loads and pages candidates, ranks them, and prepares clips lazily: it fetches the
  transcript as a card nears, then computes the window.
- Records signals into `AppStore` (the feed taste persists with the local state; decode is
  optional, so old saves load).
- Credits watching time through the existing activity credit.
- Quick checks come from the learner's saved gaps; speak prompts from `SpeakingPrompts`.

**Unlock decision (flagged to the owner).**
- The feed is open from day one, because it is the hook.
- Before Watching unlocks, it leans on level-appropriate content.
- The dedicated modules keep their existing unlocks.
- `Tuning.feedOpenBeforeWatchingUnlock` holds this decision.

**Quota note.** The YouTube free tier is about 10,000 units a day across all users. A shared
backend clip pool is the scale-up path; the device-side approach here is for beta.
