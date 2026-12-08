# Retention, notifications and lifecycle: launch-readiness spec

Status: spec, written 8 December 2026 for the beta this week and the 49-language public launch.
It becomes the RL engine-wave packages in §15. No code has been changed.

**Read with:**
- `docs/beta-plan.md`;
- `docs/redesign-pass2-spec.md` ("Daily goals are removed", "Streaks stay", "Progress cards");
- `docs/redesign-pass3-notes.md`: the shareable weekly recap, Kiri texting as real notifications, "no
  'you understood N%' claims", mastery that can slip without the level dropping, "free means not
  committed yet", no mascot;
- `docs/monetization-spec.md`: the open week, the StoreKit trial, grants, offer codes and win-back
  offers;
- `docs/costs-and-pricing.md` §4.1: Kiri's daily notifications run as a batch;
- `docs/growth-plan.md` §2.7 (referral) and §5 (metrics);
- `docs/marketing-automation-plan.md` §5 (analytics map; the north star is weekly active learners);
- `docs/app-store-submission-kit.md` (the Push capability, the private email relay, `user_consents`,
  account deletion);
- `docs/security-audit-2026-12-08.md` M5 (custom SMTP before launch);
- `docs/native-language-plan.md` (the app follows the phone language).

**Fact labels:**
- **[V]** means read today (8 December 2026) at the URL given.
- **[I]** means inferred or from memory. Check it before relying on it.
- **Repo facts** cite a file, and were true at the time of writing. Other agents are editing
  `ios/` and `backend/`, so re-grep before acting on a line.

---

## 0. Summary

- **Nothing exists today for notifications, reminders, email, referral or deep links** (§1).
  - There is no `UserNotifications` import and no APNs token or entitlement.
  - There is no notification setting, no `onOpenURL`, no associated domains and no email sender.
  - What does exist and drives retention:
    - the streak (`AppStore.currentStreak`, from `masteryDays`, synced in the snapshot);
    - the Today card;
    - four progress-card moments, including "Needs a refresh";
    - a URL-only share in the feed's sheet;
    - a D1/D7 retention view.
- **There are two delivery paths, split by who knows the truth:**
  - **Local notifications,** planned on the device, for the streak saver, reviews due and the weekly
    recap. The device holds the streak, the review queue and the week's proven items exactly,
    offline and for guests. Local notifications need no APNs key and no server.
    **This is what the beta can ship this week.**
  - **Remote push** (APNs from Supabase Edge Functions, scheduled by `pg_cron`) for what only the
    server knows: a new Okiri Stories episode, a friend joined, win-back, and later the paid
    Kiri-voiced messages.
- **One policy governs both.** It is a pure planner with the same rules on the device (Swift) and the
  server (TypeScript), sharing a JSON fixture:
  - at most 1 nudge and 1 content notification a day;
  - at most 5 a rolling week;
  - quiet hours in the learner's own time zone (default 21:00–08:30);
  - a fatigue back-off after notifications are ignored;
  - nothing when there is nothing true and useful to say.
- **No guilt, by construction.**
  - A copy lint fails the build on guilt words ("lose", "miss", "break", "don't let", …) in all six
    native languages.
  - The streak saver says what one card keeps, never what will be lost.
  - Slipping mastery never triggers a push.
  - A week with no activity gets no recap.
- **Permission is asked in context, never at first launch.** A soft pre-ask comes on the second day of
  use, after a learning win. The system prompt follows only after "Yes". An experiment arm tests
  provisional (quiet) authorization from the first session.
- **Email goes through Resend** (§8), sent by Okiri's own scheduler (`pg_cron` plus an outbox), so the
  lifecycle logic and data stay in Supabase.
  - Resend also serves the Auth emails as custom SMTP (security audit M5).
  - The emails are: welcome; day 3 (with consent); open week ending; StoreKit trial ending (honest
    price, date and how to cancel); billing problem; win-back (with consent).
  - **This is blocked on the domain,** which is not bought yet.
- **Referral (task #22):**
  - an invite link `okiri.app/i/<code>` per learner and language;
  - attribution with no fingerprinting: a Universal Link if the app is installed; otherwise a
    one-tap `PasteButton` for the code the landing page copied, or a typed code;
  - the reward is +7 days of everything for both, through the monetization grant table, once the
    invitee is activated;
  - it is capped against abuse.
- **Beta targets** (directional, because the cohort is small):
  - D1 ≥ 45%, D7 ≥ 25%, D30 ≥ 12%;
  - weekly active learners ≥ 35% of installs active that week;
  - push opt-in ≥ 50% of those asked;
  - notification disable rate < 5% a month.
- **Effort:** about 25 engineering days in 11 packages, plus the owner setup (RL-0). The beta slice is RL-1, the beta parts of
  RL-2, and RL-8: about 5.5 days, all buildable in waves 4–5 without the owner. Remote push needs the
  owner's APNs key. Email and referral need the domain.

---

## 1. What exists today (repo audit, 8 December 2026)

| Area | Found | Where |
|---|---|---|
| Push or local notifications | **None.** No `UserNotifications` import, no `UNUserNotificationCenter`, no `registerForRemoteNotifications`, no app delegate adaptor | `ios/Okiri/OkiriApp.swift` is a bare `WindowGroup` |
| Entitlements | Sign in with Apple only. No `aps-environment`, no associated domains | `ios/Okiri/Okiri.entitlements` |
| Notification settings | None. Pass 3 puts "notifications" behind the Settings gear, but nothing is built | `docs/redesign-pass3-notes.md` "Profile is your progress" |
| Streak | `masteryDays: Set<String>` ("yyyy-MM-dd" in the device calendar). `currentStreak(now:)` counts back from today, or from yesterday when today is still empty, so it is DST-safe. `recordLearningActivity` and graded answers credit the day. There is one streak across everything, not one per language | `State/AppStore.swift` ~1400–1460, `DayKey` ~51 |
| Streak in the cloud | `masteryDays` travels in the `ios_progress_snapshots` JSON | `Services/CloudSync.swift` `ProgressSnapshot.masteryDays` |
| Today card | Next lesson, Mix it up, reviews due, level ring, streak, and one highlight. The highlight `.streak` reads "N-day streak — keep it going". English only | `Views/TodayCard.swift`; `FeedToday` and `FeedTodayHighlight` in `Models/FeedItem.swift` ~335–440 |
| Progress cards | `FeedProgressMoment`: `conceptMastered`, `week(saved:learned:)`, `levelUp`, and `conceptSlipping` ("Needs a refresh"). Generated by `FeedPractice.progressItems`; the ranker drops seen ones | `Models/FeedItem.swift` ~462–520, `Services/FeedModel.swift` `progressCards`, `Views/FeedPracticeCards.swift` `FeedProgressCard` |
| Refreshers | Slipped concepts come back as refresher scenes and micro lessons (`FeedReason.refresher`) | `Services/FeedScenes.swift`, `Services/FeedModel.swift` |
| Sharing | A `ShareLink` of the original URL in the card's sheet. Telemetry counts `.shared`. No image card, no invite | `Views/FeedSheets.swift` ~136 |
| Deep links | **None.** No `onOpenURL`, no Universal Links. No domain is bought (`docs/marketing-automation-plan.md` §6) | — |
| Email | **None** beyond Supabase Auth's built-in sender, which is rate-limited (security audit M5). The privacy draft has an "[EMAIL PROVIDER]" placeholder, and says service email is "Contract" and marketing email is "Consent" | `docs/legal/privacy-policy-draft.md` |
| Scheduling precedent | `pg_cron` plus `pg_net` call Edge Functions with a cron secret from Vault, answered 202 | `backend/migrations/0005_clip_pool_schedules.sql` |
| Retention measurement | `events` (install_id, user_id, client_ts) and `measurement_retention`: **D1 and D7 only**, exact UTC day after the cohort day. No D30, no weekly active learners, no per-language or per-source split | `backend/migrations/0004_measurement_events.sql` |
| Event catalogue | 37 v2 names. None for notifications, shares or invites | `backend/supabase/functions/_shared/events_v2_catalog.ts`, `ios/Okiri/Services/Telemetry.swift` |
| Localisation | **No String Catalog.** Every string is English in code. The six native languages (en, es, zh-Hans, hi, pt-BR, fr) are a wave-5 foundation | `docs/beta-plan.md` wave 5, `docs/launch-languages.md` |
| Kiri | The mascot view is removed. The AI tutor stays. FE-17 (profile and Kiri memory interface) is wave 4 | `docs/redesign-pass3-notes.md` "No mascot" |
| Deployment target | iOS 18.0, so `ImageRenderer`, `PasteButton` and the interruption levels are all available | `ios/Okiri.xcodeproj/project.pbxproj` |

**Gaps this spec closes:**
- the notification stack (local and remote);
- the policy (caps, quiet hours, permission);
- localised copy;
- lifecycle email;
- referral and deep links;
- share cards;
- D30 and weekly active learners;
- the notification events and experiments.

---

## 2. Principles (owner philosophy, applied)

1. **No daily goals.** Notifications never mention targets, minutes or "done for today"
   (pass 2, "Daily goals are removed").
2. **Streaks stay; guilt doesn't.**
   - A streak notification says what a small action *keeps*, never what will be *lost*.
   - It never shames a lapse.
   - After a broken streak there is no "you lost your streak". The next streak simply starts.
3. **Only true, proven things.**
   - Recaps and share cards use proven words, mastered concepts, minutes of target-language video,
     finished Stories, speaking sessions and the streak.
   - They never use "you understood N%" (pass 3, owner decision).
4. **Mastery that slips is shown softly, in the app only.** "Needs a refresh" is an in-feed card and
   never a push. "You're getting worse" is never said (pass 3).
5. **Nothing to say, nothing sent.** Every type has a "nothing true and useful" exit:
   - no recap for an empty week;
   - no "review due" with fewer than 5 due;
   - no Stories push without a new episode in the learner's language.
6. **The learner controls frequency** (pass 3: "the learner controls how often Kiri sends
   notifications"), with per-type toggles and a Fewer / Normal setting.
7. **Notifications are never required, and promotions need opt-in.** Apple's guideline 4.5.4:
   > "Push Notifications must not be required for the app to function … should not be used for
   > promotions or direct marketing purposes unless customers have explicitly opted in to receive
   > them via consent language displayed in your app's UI, and you provide a method in your app for
   > a user to opt out"

   [V] https://developer.apple.com/app-store/review/guidelines/ (4.5.4). Win-back pushes and any
   offer-bearing push are therefore marketing, and need the `marketing_push` consent (§6.4).
8. **Never over or before a video.** No in-app prompt (permission ask, share, invite) interrupts a
   playing video. These moments live on the Today card, on progress cards, or after a learning card.

---

## 3. Notification types

### 3.1 Catalogue

| Type | Path | Class | Who | When it can fire | Tap opens |
|---|---|---|---|---|---|
| `streak_saver` | Local | Nudge | Streak ≥ 2, no learning moment today, toggle on | Habitual time (§3.2), at least 2 h before local midnight, outside quiet hours | A 1-minute learning card at the top of For you (a quick check or micro lesson), free-taste aware |
| `review_due` | Local | Nudge | Entitled to reviews (open week, trial or paid; reviews are paid after the trial per `docs/monetization-spec.md`), ≥ 5 due, no review in 2 days | Same window as the streak saver. **Merged** with it when both qualify | Swipe review (`SwipeReviewView`) |
| `weekly_recap` | Local | Content | ≥ 1 learning moment this ISO week | Sunday 18:00 local (arm: Monday 08:30) | The recap card with Share (§10.3) |
| `stories_episode` | Remote | Content | Follows Okiri Stories in that target language, or has the "New Stories" toggle on | A new episode published to the official Okiri Stories source (task #35) for that language. Sent in the next morning or evening window | The episode card at the top of For you |
| `friend_joined` | Remote | Content | An inviter whose invitee just activated (§11) | Within the next allowed window | The referral screen: "You both have 7 more days of everything" |
| `winback_push` | Remote | Content, **marketing** | Inactive for 3 or 10 days, `marketing_push` consent | Once at day 3 and once at day 10 of inactivity, then silence | Something new in their language (newest Story, news at their level) |
| `kiri_message` (after the beta) | Remote (batch-generated) | Nudge or content | Paid, Kiri on, Kiri frequency > 0 | Replaces the templated nudge for paid learners: Kiri's line in the target language at their level, with native-language help | The Kiri thread |
| `open_week_ending` | Local | Nudge | Open week day 5 (monetization §4.1) | Morning window on day 5 | Today card (truthful days left) |
| `billing_problem` | Remote | Service | Grace or billing retry (monetization §8) | Once at grace start, once 3 days before grace ends | `apps.apple.com/account/billing` |

**Classes and caps (§5):**
- A **nudge** asks for a small action. There is at most one a day.
- A **content** notification brings something new. There is at most one a day.
- A **service** notification (billing) bypasses the weekly cap, never quiet hours.

**Not notifications:**
- "Needs a refresh" (in the app only, principle 4);
- level-up and concept mastered (celebrated in the app as they happen);
- streak milestones (a Today highlight and a share card, §10).

### 3.2 Rules in detail

**`streak_saver`**
- **Conditions:**
  - the streak is ≥ `Tuning.notifyStreakMin` (2);
  - `practisedOn(today) == false` when it fires (re-planned at every background or foreground, so
    practising cancels it);
  - the app was not foregrounded in the last 2 h;
  - the toggle is on;
  - the policy allows it (§5).
- **Fire time:**
  - the learner's **habitual time**: the median local minute of their learning moments over the
    last 14 days, rounded to 15 min and minus 30 min;
  - clamped to [17:00, local midnight − 2 h] and outside quiet hours;
  - the default is 19:00 when there are fewer than 4 data points;
  - the arm `streak_time = fixed` uses 19:30.
- **Copy** (English source; §7 for the others):
  - title "{streak}-day streak";
  - body "One quick card keeps it going. About a minute."
  - At 7, 30 and 100 days, the body is "{streak} days in a row. One quick card keeps it going."
  - With an available target-language greeting: "Mbote! One quick card keeps your 12-day streak
    going."
- **Free learners after the trial** keep streaks through the free taste (2 learning cards a day,
  monetization D4). The tap target is a free card, so the push never leads to a paywall.

**`review_due`** (merged when both qualify):
- body "5 words are ready for a quick review. It keeps your 12-day streak going too."
- A due count is shown only when `AppStore.showsDueCount` is true (the existing rule).

**`weekly_recap`**
- **Built from proven things only:** words proven, concepts mastered, minutes of target-language
  video, Stories or articles finished, speaking sessions and the streak.
- **Body:** at most two figures, chosen by a fixed priority: concepts mastered, then words proven,
  then minutes, then streak. For example: "This week in Lingala: 18 words proven, 2 skills
  mastered."
- If every figure is 0, there is no notification.

**`stories_episode`**
- Body: "New from Okiri Stories: {episodeTitle}" (title in the target language, with a short native
  gloss when the learner is A1–A2).
- It **collapses** with `apns-collapse-id = stories:{lang}:{series}`, so two episodes in a day
  become one.
- Depends on task #35 (the official Okiri sources in the feed) and the long-form series
  (`docs/marketing-automation-plan.md` §12, task #34).

**`winback_push`**
- Content-led and never "we miss you". For example: "3 new Okiri Stories in Lingala this week. The
  newest: {title}."
- The day-10 message is the last push of a lapse. Email takes over at day 14 (§8.3).

---

## 4. Architecture

```
DEVICE                                              SUPABASE
┌───────────────────────────────┐                  ┌──────────────────────────────────────────┐
│ AppStore (streak, reviews,    │  heartbeat       │ push-register  (token, tz, locale,        │
│ week's proven items)          │ ───────────────► │   prefs, local plan, authorization)       │
│      │                        │  (foreground,    │        │                                  │
│ NotificationPlanner (pure)    │   ≤ 1 per 12 h   │ push_devices / notification_prefs /       │
│  + NotifyPolicy (pure,        │   or on change)  │ local_notification_plan                   │
│    shared fixture)            │                  │        ▲                                  │
│      │                        │                  │ lifecycle-tick (pg_cron */15)             │
│ NotificationScheduler         │                  │   candidates (SQL) → notify_policy.ts     │
│  (UNUserNotificationCenter,   │                  │   → notify_copy.ts → notification_outbox  │
│   replaces pending set)       │                  │        │                                  │
│      │                        │   APNs (HTTP/2)  │ push-send (pg_cron */5, and after a tick) │
│ OkiriNotificationDelegate     │ ◄─────────────── │   apns.ts (ES256 JWT, cached ~40 min)     │
│  (tap → route, event)         │                  │   410 / BadDeviceToken → disable token    │
└───────────────────────────────┘                  │ email-send / email-webhook / unsubscribe  │
                                                   │ referral (create, landing, attach)        │
                                                   └──────────────────────────────────────────┘
```

**Why split local and remote**:
- **Correctness.** Events are batched, so a server-side streak saver would fire on learners who
  practised offline. That is exactly the guilt bug principle 2 forbids. The device knows.
- **Guests.** Guests get the streak saver and the recap with no account and no server.
- **The beta.** Local notifications need neither APNs nor the Push capability [I], so they ship
  before the owner's APNs key exists.
- **Remote** is reserved for facts only the server has.

**One cap across both paths.**
- At every plan, the device reports its local plan (type and fire time; no content) in the
  heartbeat.
- The server stores it in `local_notification_plan`, and `notify_policy.ts` counts those entries
  as already spent when deciding a remote send.
- The device does the same in reverse. A remote send that arrives (`willPresent`/`didReceive`, or
  the delivered list) is recorded in the device ledger, and the next plan respects it.

---

## 5. Frequency caps, quiet hours and time zones

### 5.1 Policy (identical on both sides; Tuning plus remote config)

| Rule | Default | Fewer | Notes |
|---|---|---|---|
| Nudges a day | 1 | 1 every other day | Streak saver and review due merged; Kiri replaces them for paid |
| Content a day | 1 | 1 | Recap, Stories, friend joined, win-back |
| Total a day | 2 | 1 | Service notifications are exempt from caps, but never in quiet hours |
| Rolling 7 days | 5 | 3 | |
| Stories a week | 2 | 1 | Extra episodes collapse into the next allowed one |
| Win-back per lapse | 2 pushes (day 3, day 10) | 1 (day 3) | Then email only, then silence |
| Fatigue back-off | 3 delivered in a row, none opened → nudges every other day; 5 → nudges off, recap only, until the next open | same | "Opened" means a `notification_opened` event |
| Quiet hours | 21:00–08:30 local | same | Learner-editable. A send due inside quiet hours moves to the next window or expires (`not_after`) |
| Minimum gap | 3 h between any two | 3 h | |
| New-learner grace | No nudge on day 0 (install day) | | First impressions stay clean |

**Pure modules:**
- Swift: `NotifyPolicy.allows(candidate:, ledger:, prefs:, now:, tz:) -> Decision`;
- TypeScript: `_shared/notify_policy.ts` `allows(...)`.

Both read `backend/supabase/functions/tests/fixtures/notify_policy_cases.json`. A Swift test and a
Deno test run every case, so the two implementations cannot drift (the `cross_platform_constants`
precedent).

### 5.2 Time zones

- **On the device:** the planner uses `Calendar.current` with `TimeZone.current`. It re-plans on
  `NSSystemTimeZoneDidChange` and at every foreground and background. Local triggers are
  `UNCalendarNotificationTrigger` with date components in the current calendar, so they follow DST.
- **On the server:**
  - `push_devices.time_zone` holds the IANA identifier (`TimeZone.current.identifier`) from each
    heartbeat;
  - all windows are computed with `timezone(tz, now())` in SQL and `Intl.DateTimeFormat` in Deno;
  - an unknown or invalid zone falls back to UTC with conservative windows: content only between
    10:00 and 18:00 UTC.
- **Travellers:** the most recent heartbeat wins. A heartbeat older than 7 days means the server
  sends only in 10:00–18:00 of the last known zone.
- **The streak day stays the device's calendar day** (unchanged). The server never decides the
  streak.

---

## 6. Permission-prompt timing

### 6.1 Flow

1. **Never at first launch.** Apple's guidance:
   > "Make the request in a context that helps people understand why your app needs
   > authorization … provides a better experience than automatically requesting authorization on
   > first launch."

   [V] https://developer.apple.com/documentation/usernotifications/asking-permission-to-use-notifications
2. **The soft ask** (an Okiri sheet, not the system prompt).
   - **Shown at the first of these, after the first session is complete:**
     - (a) the learner returns on a **second distinct day** and answers a learning card correctly;
     - (b) they follow Okiri Stories;
     - (c) their streak reaches 3.
   - **Copy** (native language): "Want a heads-up when a new Okiri Story drops in {language}, and a
     nudge to keep your streak? One a day at most, never at night." Buttons: "Yes, notify me" and
     "Not now".
   - It never appears over a video. It is a card after a learning card, or a sheet from the Today
     card.
3. **The system prompt** (`requestAuthorization(options: [.alert, .sound, .badge])`) only after
   "Yes". The system asks only once: "Subsequent authorization requests don't prompt the person"
   [V, same page].
4. **"Not now"** allows a re-ask at most twice, each ≥ 7 days later and only at a new trigger
   ((b) or (c), or a 7-day streak). After that, only Settings → Notifications offers it.
5. **Denied at the system level:** Settings → Notifications shows "Notifications are off for Okiri"
   with "Open Settings" (`UIApplication.openNotificationSettingsURLString`) [I].
6. **Provisional arm** (`notify_permission = provisional`).
   - Request `.provisional` at first-session completion. Notifications then arrive quietly in
     Notification Center with Keep and Turn Off buttons [V, same page: "The system delivers
     provisional notifications quietly … These notifications also include buttons that prompt the
     person to keep or turn off the notification"].
   - The soft ask for full alerts comes at trigger (c).
   - Measure the opt-in rate and the D7 against the control arm.
7. Add `.providesAppNotificationSettings` so iOS Settings links to Okiri's in-app notification
   settings [V] https://developer.apple.com/documentation/usernotifications/unauthorizationoptions/provisional
   (listed among the options).

### 6.2 Interruption levels

| Type | Level |
|---|---|
| `weekly_recap`, `stories_episode` | `passive` |
| All other types | `active` |

- Never `timeSensitive` or `critical`: nothing Okiri sends is urgent.
- Options listed at [V] https://developer.apple.com/documentation/usernotifications/unnotificationinterruptionlevel.
- `relevanceScore` is higher for the streak saver than for the recap, for the Scheduled Summary
  [I: summary behaviour].

### 6.3 Settings → Notifications (behind the gear)

- **Toggles:**
  - Streak reminders;
  - Reviews;
  - New Okiri Stories (per target language the learner has);
  - Weekly recap;
  - Friends who join;
  - Kiri messages (paid; frequency Off / Weekly / Daily);
  - "News and offers" (the `marketing_push` consent, off by default).
- **How often:** Normal / Fewer.
- **Quiet hours:** a start and an end picker.
- **Email:** "Tips and news by email" (the `marketing_email` consent, off by default) and the
  address in use.

### 6.4 Consent records

- Reuse `user_consents` from `docs/app-store-submission-kit.md` (AS-2: kinds `third_party_ai`,
  `audio_training`, `marketing_email`) and **add the kind `marketing_push`**.
- Each grant stores the consent text version.
- Guests keep consent in `UserPreferences` until sign-in, then sync it.
- **Teen learners** (AS-5 age signal, 13–17): marketing consents are hidden and treated as false
  [I, a conservative reading of child-data rules].

---

## 7. Localisation (6 native languages)

**The rule.** The app follows the phone language (`docs/native-language-plan.md`). Notification text
is in the learner's native language: en, es, zh-Hans, hi, pt-BR or fr. Only the following are in the
target language:
- a short greeting or flourish ("Mbote!", "¡Hola!"), only where a reviewed greeting exists for that
  language in its `TargetLanguageConfig` or concept map;
- content titles (episode titles, phrases).

**Local notifications.**
- Strings live in the app's String Catalog (`Localizable.xcstrings`, created by the wave-5 native
  foundation) under `notify.*` keys, with ICU plurals.
- Chinese has no plural form. Hindi uses one/other [I].
- `String(localized:)` at plan time, so the text matches the UI language.

**Remote push.**
- Rendered on the server, so that copy experiments need no app release.
- The catalogue `backend/supabase/functions/_shared/copy/notify.<locale>.json` (6 files) uses the
  **same keys** as the String Catalog.
- The device reports `Bundle.main.preferredLocalizations.first` as `ui_locale` in the heartbeat.
- `alert.loc-key` is not used, because the server needs to vary copy by arm.

**Email** uses the same catalogue in `_shared/copy/email.<locale>.json`, plus HTML and plain-text
templates.

**Translation.**
- AI only, per the owner (`docs/native-language-plan.md` header), from a glossary (streak, review,
  Okiri Stories, open week, Plus).
- The six JSON files are generated from the English source with a script.
- Tests enforce, per locale:
  - every key exists;
  - placeholders match ({streak}, {language}, {title});
  - the length budget holds (title ≤ 40 characters, body ≤ 120 characters; `zh-Hans` ≤ 24 / 60);
  - **no guilt words** from the banned list `copy/notify_banned.<locale>.json`. In English:
    lose, lost, miss, missed, break, broken, don't let, sad, disappoint, last chance, hurry, before
    it's too late. Each locale's list is drafted by AI and owner-approved.

**Language names** come from `Locale(identifier:).localizedString(forLanguageCode:)` in the native
locale (for example "lingala" in fr), never hard-coded.

---

## 8. Email lifecycle

### 8.1 Provider: Resend (recommended)

| Option | Price | Fit |
|---|---|---|
| **Resend** | Free: 3,000 a month, 100 a day. Pro: $20 a month for 50,000, no daily limit. Batch API up to 100 per request. Signed webhooks [V] https://resend.com/pricing | A simple REST API from Edge Functions. Also usable as Supabase Auth custom SMTP (closes security audit M5). Okiri keeps the logic and the behaviour data; Resend only sends |
| Postmark | $15 a month for 10,000 (Basic); separate broadcast streams [V] https://postmarkapp.com/pricing | Best-in-class deliverability, but pricier per email at volume |
| Loops | Free up to 1,000 contacts and 4,000 sends; Growth $49 a month and up; workflows included [V] https://loops.so/pricing | A built-in lifecycle builder, but it holds contact and event data (a new vendor holding behaviour data, against the "no new vendor" measurement precedent) |

**Recommendation: Resend Pro ($20 a month) at launch; Free during the beta.**
- The daily phrase newsletter stays on Buttondown or Beehiiv (`.claude/skills/social-newsletter`).
  It is a separate, double-opt-in marketing list.
- Lifecycle email never adds anyone to it.

**Owner prerequisites:**
- **the domain** (not bought yet);
- SPF, DKIM and DMARC for a sending subdomain such as `mail.okiri.app`;
- registering that domain under Apple's "Sign in with Apple for Email Communication" (Email
  Sources). Unregistered domains bounce at the relay. Apple's help says organizations can register
  up to 100 sources, and SPF must pass [V]
  https://developer.apple.com/help/account/configure-app-capabilities/configure-private-email-relay-service/
  (via search summary; re-check in the portal).

### 8.2 Sequence

| Email | Trigger | Basis | Content | Stop if |
|---|---|---|---|---|
| **Welcome** | Account created (first sign-in), within 10 min | Service | What Okiri is. The open week: "Everything is open for 7 days. No card needed." How the streak works. One link back to the app | — |
| **Day 3** | Account day 3, 10:00 local | **Marketing** (`marketing_email` consent) | Three things to try in their language (a Talk scene, a Story, a word pack), picked from their unused features | Already used all three |
| **Open week ending** | Open week day 6, 10:00 local | Service | Truthful: "Your open week ends tomorrow." What they did (proven items only). What stays free (the whole feed, YouTube and captions, 2 learning cards a day). What Plus adds. No countdown tricks (monetization §4.2) | Already subscribed |
| **StoreKit trial ending** | 2 days before the intro offer converts (`store_subscriptions.expires_at` with offer type introductory, MZ-1/MZ-3) | Service | Price, date, and that it renews. How to cancel: `apps.apple.com/account/subscriptions`. What they did this week | Cancelled or already converted |
| **Billing problem** | Grace start (monetization §8) | Service | "Update your payment to keep Plus", with the billing link | Recovered |
| **Win-back 1** | 14 days with no activity (no events) | **Marketing** | Content-led: new Stories and news in their language at their level. For expired subscribers: the Apple win-back offer if `eligibleWinBackOfferIds` is set (MZ-11) | Any activity |
| **Win-back 2** | 30 days with no activity | **Marketing** | One last, short note: "Here when you want it", plus their streak record and words proven. Then silence | Any activity |

**Rules:**
- **Caps:** at most one lifecycle email a day and three a rolling 7 days; service emails are exempt.
- **Quiet hours:** sends go out 09:00–18:00 in the learner's local time.
- **Every email:**
  - a plain-text part;
  - `List-Unsubscribe` with a one-click `List-Unsubscribe-Post` (RFC 8058) on marketing mail
    [I: required by the Gmail and Yahoo bulk-sender rules since 2024];
  - sender identity and postal address in the footer (the same compliance checklist as the
    newsletter skill).
- **Opens are not a metric.** Apple Mail Privacy Protection preloads images [I]. Measure clicks
  (tracked `okiri.app/go/email-<template>` links) and returns to the app.
- **Relay addresses:**
  - `@privaterelay.appleid.com` is stored with `is_relay = true`.
  - The `apple-notifications` function (AS-1a) handles `email-disabled` by suppressing, and
    `email-enabled` by un-suppressing.

### 8.3 How push and email hand over

| Days inactive | Channel |
|---|---|
| 3 | push (with marketing consent) |
| 10 | push |
| 14 | email |
| 30 | email |
| After 30 | nothing until the learner returns |

On return, every win-back state resets.

---

## 9. Backend: data model, functions, scheduling

### 9.1 Migration `00NN_retention.sql` (the next free number at build time)

The numbers are taken in sequence:
- 0019 is reserved for account deletion (AS-1a);
- the monetization migration takes its own `00NN`.

The migration is additive, and is shown to the owner before it is applied.

```sql
-- Devices that can receive remote push. Guests register by install_id (no user yet).
create table public.push_devices (
  id               bigint generated always as identity primary key,
  install_id       uuid not null,
  user_id          uuid references auth.users (id) on delete cascade,
  apns_token       text not null check (apns_token ~ '^[0-9a-f]{64,200}$'),
  environment      text not null check (environment in ('sandbox','production')),
  bundle_id        text not null,
  app_version      text,
  ui_locale        text not null check (ui_locale in ('en','es','zh-Hans','hi','pt-BR','fr')),
  target_languages text[] not null default '{}',
  time_zone        text not null,
  authorization    text not null check (authorization in ('authorized','provisional','denied','not_determined')),
  last_seen_at     timestamptz not null default now(),
  disabled_at      timestamptz,
  disabled_reason  text check (disabled_reason in ('unregistered','bad_token','topic_mismatch','user_off','replaced')),
  created_at       timestamptz not null default now(),
  unique (apns_token, environment)
);
create index on public.push_devices (user_id) where disabled_at is null;
create index on public.push_devices (install_id) where disabled_at is null;

-- Preferences: one row per subject (a user, or an install for guests).
create table public.notification_prefs (
  subject       text primary key check (subject ~ '^(u|i):[0-9a-f-]{36}$'),
  user_id       uuid references auth.users (id) on delete cascade,
  toggles       jsonb not null default '{}'::jsonb,   -- {streak, reviews, stories:{ln:true}, recap, social, kiri, kiriFrequency}
  frequency     text not null default 'normal' check (frequency in ('normal','fewer')),
  quiet_start   smallint not null default 1260 check (quiet_start between 0 and 1439),  -- minutes, local
  quiet_end     smallint not null default 510  check (quiet_end between 0 and 1439),
  updated_at    timestamptz not null default now()
);

-- The device's own local schedule (type and time only), so remote sends respect the caps.
create table public.local_notification_plan (
  subject   text not null,
  fire_at   timestamptz not null,
  type      text not null,
  primary key (subject, fire_at, type)
);

-- Everything the server sends or decided not to send (the ledger for caps and metrics).
create table public.notification_outbox (
  id            bigint generated always as identity primary key,
  subject       text not null,
  device_id     bigint references public.push_devices (id) on delete cascade,
  type          text not null,
  dedupe_key    text not null unique,              -- e.g. 'stories:u:…:ep_123'
  not_before    timestamptz not null,
  not_after     timestamptz not null,
  payload       jsonb not null,                    -- rendered aps + okiri routing; <= 4 KB checked in code
  collapse_id   text check (collapse_id is null or octet_length(collapse_id) <= 64),
  arms          jsonb not null default '{}'::jsonb,
  status        text not null default 'queued' check (status in ('queued','sending','sent','skipped','failed','expired')),
  skip_reason   text,
  apns_id       uuid,
  attempts      smallint not null default 0,
  created_at    timestamptz not null default now(),
  sent_at       timestamptz
);
create index on public.notification_outbox (status, not_before) where status = 'queued';
create index on public.notification_outbox (subject, sent_at desc);

-- Email contacts and outbox (Resend).
create table public.email_contacts (
  user_id        uuid primary key references auth.users (id) on delete cascade,
  email          text not null,
  is_relay       boolean not null default false,
  ui_locale      text not null,
  time_zone      text,
  suppressed_at  timestamptz,
  suppress_reason text check (suppress_reason in ('bounce','complaint','unsubscribed','relay_disabled')),
  updated_at     timestamptz not null default now()
);
create table public.email_outbox (
  id          bigint generated always as identity primary key,
  user_id     uuid references auth.users (id) on delete cascade,
  template    text not null,
  dedupe_key  text not null unique,                -- 'welcome:<uid>', 'winback1:<uid>:<lapse_start>'
  basis       text not null check (basis in ('service','marketing')),
  not_before  timestamptz not null,
  not_after   timestamptz not null,
  status      text not null default 'queued' check (status in ('queued','sending','sent','skipped','failed','expired')),
  skip_reason text,
  provider_id text,
  created_at  timestamptz not null default now(),
  sent_at     timestamptz
);

-- Referral (§11).
create table public.referral_codes (
  code            text primary key check (code ~ '^[0-9A-HJKMNP-TV-Z]{8}$'),  -- Crockford base32
  user_id         uuid not null references auth.users (id) on delete cascade,
  target_language text not null,
  created_at      timestamptz not null default now(),
  disabled_at     timestamptz,
  unique (user_id, target_language)
);
create table public.referral_clicks (
  code        text not null references public.referral_codes (code) on delete cascade,
  day         date not null,
  clicks      int not null default 0,
  primary key (code, day)                           -- counts only; no IP, no user agent stored
);
create table public.referrals (
  id                  bigint generated always as identity primary key,
  code                text references public.referral_codes (code) on delete set null,
  inviter_user_id     uuid references auth.users (id) on delete set null,
  invitee_user_id     uuid unique references auth.users (id) on delete set null,
  invitee_install_id  uuid not null,
  app_transaction_id  text,                         -- from AppTransaction, as in open_week_claims
  method              text not null check (method in ('universal_link','paste','typed')),
  status              text not null default 'attached' check (status in ('attached','activated','rewarded','rejected')),
  reject_reason       text,
  attached_at         timestamptz not null default now(),
  activated_at        timestamptz,
  rewarded_at         timestamptz
);
```

- **RLS:**
  - every table has RLS enabled, with `revoke all` from anon and authenticated;
  - Edge Functions use the service role;
  - `notification_prefs` and `referral_codes` get an own-row select for authenticated users.
- **Deletion:**
  - add every table to `delete_user_data` and `delete-install-data` (AS-1a), and to
    `user_tables_registry_check.sql`;
  - guest rows (`i:` subjects, `install_id`) go with `delete-install-data`;
  - housekeeping deletes outbox rows older than 90 days.

### 9.2 Edge Functions

| Function | Auth | Does |
|---|---|---|
| `push-register` | anon (guest, by install id) or user JWT; rate limit 30 an hour per install | Upserts the device (token, env, bundle, locale, targets, tz, authorization), the prefs (when sent) and the local plan (replaced). Marks older tokens of the same install `replaced`. Answers the effective prefs. Body ≤ 8 KB |
| `lifecycle-tick` | cron secret | Every 15 min. Runs the candidate SQL per remote type and email template (`retention_candidates_*` functions). Applies `notify_policy.ts`, renders `notify_copy.ts` with arms, and inserts into the outboxes with dedupe keys. Detects referral activation (§11) |
| `push-send` | cron secret | Every 5 min, and invoked at the end of a tick. Claims up to N queued rows (`for update skip locked`). Signs the APNs JWT, POSTs, records `apns_id`. Handles errors (below). Kill switch `CONFIG.push.enabled` |
| `email-send` | cron secret | Every 10 min. Claims queued email rows, checks consent and suppression again, renders, and sends via the Resend batch API (≤ 100 per call [V]). Idempotency by `dedupe_key` |
| `email-webhook` | Resend signature | Bounce or complaint → suppress. Delivered and clicked → `email_outbox` status and metrics |
| `unsubscribe` | Signed token in the URL (HMAC of user id and kind) | One-click GET and POST. Withdraws `marketing_email` in `user_consents` and shows a native-language page |
| `referral` | User JWT (`create`); anon (`landing`, `attach`) | §11 |

**`_shared` modules (pure unless noted):**
- `apns.ts`: JWT signer and request builder (WebCrypto ES256);
- `notify_policy.ts`;
- `notify_copy.ts` and `copy/*.json`;
- `retention_candidates.ts` (row → candidate);
- `email_render.ts`;
- `referral_codes.ts` (generation and checksum);
- `resend.ts` (an adapter with an in-memory fake for tests).

### 9.3 APNs details

- **Token auth:**
  - ES256 JWT with header `kid` (the key ID) and claims `iss` (the team ID) and `iat`;
  - refreshed "no more than once every 20 minutes and no less than once every 60 minutes", since
    "APNs rejects any request whose token contains a timestamp that's more than one hour old" [V]
    https://developer.apple.com/documentation/usernotifications/establishing-a-token-based-connection-to-apns;
  - cache the token for 40 min per function instance.
- **Transport:**
  - "Use HTTP/2 and TLS 1.2 or later";
  - hosts `api.push.apple.com` (production) and `api.sandbox.push.apple.com` (development);
  - payload ≤ 4 KB, uncompressed;
  - `apns-collapse-id` ≤ 64 bytes [V]
    https://developer.apple.com/documentation/usernotifications/sending-notification-requests-to-apns
    (hosts [I] from memory; the page names development and production servers);
  - headers: `apns-push-type: alert`, `apns-topic: <bundle id>`, `apns-priority: 10` (nudges) or
    `5` (passive content), `apns-expiration` = `not_after`.
- **Spike first (2 h, RL-3 step 0).** Confirm that Supabase's Deno `fetch` negotiates HTTP/2 with
  APNs [I: Supabase's push guide covers only Expo and FCM,
  https://supabase.com/docs/guides/functions/examples/push-notifications].
  - **Fallback A:** `node:http2` under Deno [I: reports of trouble with client-certificate auth;
    token auth is reported fine].
  - **Fallback B:** FCM HTTP v1 as the relay to APNs (an upload of the `.p8` to Firebase; a new
    vendor; it needs owner approval).
- **Responses** [V]
  https://developer.apple.com/documentation/usernotifications/handling-notification-responses-from-apns:

| Response | Action |
|---|---|
| 200 | Store `apns-id` |
| 410 ("no longer active for the topic") | Disable the token, `unregistered` |
| 400 `BadDeviceToken` ("Verify … that the token matches the environment") | Disable the token, `bad_token`. Alert if > 5% of a batch (an environment mix-up) |
| 400 `DeviceTokenNotForTopic` | Disable the token, `topic_mismatch` (bundle-ID change) |
| 429 ("too many requests for the same device token") | Back off 1 h |
| 403 `ExpiredProviderToken` | Re-sign once and retry |
| 403 `TooManyProviderTokenUpdates` | Raise an alert. This is a bug: the token is being refreshed too often |
| 5xx | Retry with exponential back-off, up to 3 attempts, then `failed` |

- **Payload:**
  ```json
  {"aps":{"alert":{"title":"…","body":"…"},"sound":"default","interruption-level":"active",
   "relevance-score":0.8,"thread-id":"okiri.streak"},
   "okiri":{"type":"streak_saver","route":"today","nid":"o:123","lang":"ln","arms":{"notify_copy":"b"}}}
  ```
- **Secrets:** `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_PRIVATE_KEY` (the .p8), `APNS_TOPIC`,
  `RESEND_API_KEY`, `RESEND_WEBHOOK_SECRET`, `UNSUBSCRIBE_HMAC_KEY`, plus the existing cron secret
  in Vault.

### 9.4 Scheduling (pg_cron, same pattern as 0005)

```sql
select cron.schedule('retention-tick',  '*/15 * * * *', $$ select public.retention_invoke('lifecycle-tick'); $$);
select cron.schedule('push-send',       '*/5 * * * *',  $$ select public.retention_invoke('push-send'); $$);
select cron.schedule('email-send',      '3-59/10 * * * *', $$ select public.retention_invoke('email-send'); $$);
select cron.schedule('retention-housekeeping', '17 4 * * *', $$
  delete from public.notification_outbox where created_at < now() - interval '90 days';
  delete from public.email_outbox        where created_at < now() - interval '180 days';
  delete from public.local_notification_plan where fire_at < now() - interval '2 days';
  update public.push_devices set disabled_at = now(), disabled_reason = 'replaced'
   where disabled_at is null and last_seen_at < now() - interval '120 days';
$$);
```

- `retention_invoke` is a copy of `clip_pool_invoke` with its own allow-list.
- It is revoked from client roles (security audit L3).

---

## 10. In-app moments that drive retention

### 10.1 Today card (`Views/TodayCard.swift`, `FeedToday`)

- **Streak state line** (new `FeedToday.streakState: .safeToday | .open | .none`):
  - when practised today: "Streak safe today · {n} days";
  - when not: "One quick card keeps your {n}-day streak going", with a **"1-minute card"** button
    that inserts a free-taste learning card at the top;
  - the `.streak` highlight drops "— keep it going".
- **Open week line** (owned by the monetization spec; shown here): "{n} days left of your open week",
  truthful.
- **Next Okiri Story** (after #35): one row, "New in Okiri Stories: {title}".
- **Permission soft ask** (§6.1): appears here as a dismissible row, never as a modal over the feed.
- All copy moves to the String Catalog (wave 5).

### 10.2 Progress cards and "Needs a refresh"

- **Keep the four moments.** Add:
  - `streakMilestone(days:)` at 7, 30, 100 and 365 days;
  - `weekRecap(WeekRecap)` (replaces `.week(saved:learned:)`): proven words, mastered concepts,
    target-language minutes, Stories finished, speaking sessions and the streak.
    `wordsSaved` stops being celebrated: saving is not learning.
- **"Needs a refresh"** stays as it is, in the app only (principle 4).
  - Its card gets a "Refresh now (1 min)" button that opens the refresher micro lesson directly.
  - A refresher passed later produces `conceptMastered` again, so the loop ends on a win.
  - Never more than 1 "Needs a refresh" card a day (`Tuning.refreshCardsPerDay` = 1).
- Each progress card with a shareable moment (milestone, level up, concept mastered, week) gets a
  **Share** button (§10.3).

### 10.3 Shareable progress cards

- **Renderer:** `Services/ShareCardRenderer.swift`, using SwiftUI `ImageRenderer` at 1080×1920
  (Stories) and 1080×1080.
  - A pure model, `ShareCardModel`, lets the layout and copy be unit-tested.
  - Dark card art in both appearance modes, as for video cards.
- **Content:**
  - the target language's name, in that language;
  - a phrase of the week the learner proved, in the target language with its native gloss;
  - at most three proven figures;
  - the Okiri wordmark;
  - the invite link `okiri.app/i/<code>` as a short URL and a QR code (CoreImage
    `CIQRCodeGenerator`).
- **No percentages, no rank, no "better than X% of learners".**
- **Sharing:**
  - a `UIActivityViewController` wrapper (`ShareSheet`), to get a completion callback with the
    activity type, which `ShareLink` does not provide;
  - it shares the image plus the link text;
  - events: `share_tapped` and `share_completed`.
- **Weekly recap:** the recap card is reached from the Sunday notification or from Profile → This
  week. It is the growth plan's D3 "recap card first, before launch".

### 10.4 Referral surfaces

- **Profile → "Learn with someone".** "Invite a friend or family member to learn {language} with
  you. When they start, you both get 7 more days of everything."
- **The recap and milestone share cards** carry the invite link (§10.3).
- **"Send this phrase to a relative"** (growth plan §2.7, item 2): a share action on phrase and word
  cards. It produces a small phrase card image plus the invite link.

---

## 11. Referral program (task #22: rewards, links, attribution)

### 11.1 Links

- **Format:** `https://okiri.app/i/<CODE>`, with an 8-character Crockford base32 code. Codes are
  per inviter and target language, so the link opens the right language (growth plan §2.7,
  item 4).
- **The landing page** is served by the marketing site or by the `referral` function behind the
  domain. It:
  - counts the click in `referral_clicks` (code and day only; no IP and no user agent);
  - shows "{inviterFirstName?} invited you to learn {language} with Okiri". The name appears only
    if the inviter opted to show it; the default is no name;
  - has a button "Get Okiri". Tapping it **copies `okiri-invite:<CODE>` to the clipboard** (a user
    gesture, so allowed on the web [I]) and goes to the App Store with the campaign token
    `ct=invite` (aggregate attribution in App Store Connect,
    `docs/marketing-automation-plan.md` §5.1).
- **Universal Link:**
  - when the app is installed, `/i/<CODE>` opens the app directly. This needs the
    `applinks:okiri.app` associated-domains entitlement, and `apple-app-site-association` at
    `https://okiri.app/.well-known/` [I];
  - the app handles it in `.onOpenURL`, or `onContinueUserActivity(NSUserActivityTypeBrowsingWeb)`.

### 11.2 Attribution after a fresh install (no fingerprinting, no IDFA)

1. **Onboarding step "Did someone invite you?"**, shown only when
   `UIPasteboard.general.detectPatterns(for: [.probableWebURL])` or a string check fails quietly.
   Simpler and prompt-free: always show a small "Got an invite?" link. It reveals a SwiftUI
   **`PasteButton`** (iOS 16+, no paste alert [I]) and a text field for typing the code.
2. **Attach:** `POST referral/attach {code, installId, appTransactionJWS?}` stores a `referrals` row
   with `status = attached` and the method.
   - One attach per install, and one per Apple Account, by `appTransactionId` (as in
     `open_week_claims`).
   - Self-referral (inviter = invitee, or the same `appTransactionId`) is rejected.
3. The language in the code **pre-selects the target language** in onboarding.

### 11.3 Activation and reward

- **Activated:**
  - the invitee has an account (to receive the grant);
  - `first_session_complete` was received;
  - at least one learning moment on a second distinct day (this blocks instant farm accounts;
    security audit M5).
  - `lifecycle-tick` checks this every 15 min.
- **Reward:** **+7 days of everything for both** (growth plan §2.7), written as grant rows through
  the monetization spec's grant mechanism (`kind = 'referral'`, `source = 'promo'`) and
  `recompute_user_entitlement`.
  - If the inviter is already a paying subscriber, the grant extends nothing they lack. Offer them
    instead a one-month offer code (the monetization spec MZ-11's referral offer-code flow; offer
    codes are "up to 10 active offers … 1,000,000 codes per app, per quarter" per
    `docs/monetization-spec.md` §6.2 [V there]).
  - **Owner decision R2** decides whether this free grant outside IAP is acceptable under guideline
    3.1.1 [I: free time granted by the developer is common practice; the open week relies on the
    same reading].
- **Caps:**
  - at most 5 rewarded invites per inviter per calendar month, and 20 in total;
  - beyond that the invite still works but carries no reward (counted for metrics).
- **Notifications:** `friend_joined` push to the inviter (§3). The invitee sees a one-time Today
  line: "You and {inviter or 'your friend'} both have 7 more days of everything."
- **Guidelines:** manipulating "referrals to your app" is forbidden as discovery fraud (5.6.3), so
  there are no paid or fake referrals; incentives "within apps" are otherwise allowed (3.2.2(x)) [V]
  https://developer.apple.com/app-store/review/guidelines/.

### 11.4 Events (added to the v2 catalogue)

| Event | Properties | When |
|---|---|---|
| `invite_link_created` | `surface` | Code fetched or created |
| `invite_sent` | `surface`, `activityType` | Share sheet completed with an invite |
| `invite_attached` | `method` | The attach succeeded |

Server-side: `referrals` status changes feed `measurement_referrals`. Clicks come from
`referral_clicks`.

---

## 12. Device files (iOS)

| File | New or changed | Contents |
|---|---|---|
| `Models/NotificationPrefs.swift` | New | Toggles, frequency, quiet hours, consents mirror. Codable and tolerant; in `UserPreferences` and the snapshot |
| `Services/NotifyPolicy.swift` | New, **pure** | §5.1 rules: `allows(candidate:ledger:prefs:now:calendar:)`. Reads `Tuning` and remote config |
| `Services/NotificationPlanner.swift` | New, **pure** | `plan(state: PlannerState, prefs:, ledger:, now:, calendar:) -> [PlannedNotification]` for the next 7 days: streak saver and review due (merged), recap, open-week day 5. Computes the habitual time. At most 20 pending (iOS keeps a limited number of pending requests [I: 64]) |
| `Services/NotificationCopy.swift` | New, **pure** | Key → localised string with arguments; the target-language flourish lookup; length budget |
| `Services/NotificationScheduler.swift` | New | A `UNUserNotificationCenter` wrapper: authorization status, `removeAllPendingNotificationRequests` plus add (replace the set), the delivered list into the ledger. Called on scenePhase background and foreground, after a learning moment, on a tz change and on a prefs change |
| `Services/PushRegistration.swift` | New | `UIApplicationDelegateAdaptor` hooks: `registerForRemoteNotifications` once authorized; token hex → `push-register`; a heartbeat with the local plan (debounced to 12 h unless changed); environment from a build flag |
| `Services/OkiriNotificationDelegate.swift` | New | `willPresent` (suppress banners while a video plays; show others as `.banner` in the app only for `friend_joined`); `didReceive` → `NotificationRoute` → `RootView` navigation; `notification_opened` event |
| `OkiriApp.swift` | Changed | `@UIApplicationDelegateAdaptor(OkiriAppDelegate.self)`; sets the notification centre's delegate at launch |
| `Views/NotificationAskSheet.swift` | New | The soft ask (§6.1) |
| `Views/NotificationSettingsView.swift` | New | §6.3, behind the gear |
| `Views/TodayCard.swift`, `Models/FeedItem.swift` | Changed | `streakState`, the 1-minute card button, the Stories row; the new progress moments |
| `Services/ShareCardRenderer.swift`, `Views/ShareCardView.swift`, `Components/ShareSheet.swift` | New | §10.3 |
| `Services/ReferralClient.swift`, `Views/InviteView.swift`, `Views/InviteAttachView.swift` | New | §11 |
| `Services/Telemetry.swift`, `_shared/events_v2_catalog.ts`, `tests/fixtures/events_v2.json` | Changed | Events in §13.2; one fixture bump through the FE-0 manifest |
| `Okiri.entitlements` | Changed | `aps-environment` (RL-4); `com.apple.developer.associated-domains` `applinks:okiri.app` (RL-7) |
| `Services/Tuning.swift` | Changed | `notify*` defaults (§5.1), `refreshCardsPerDay` |
| `ios/tools/linuxbuild/engine-files.txt` | Changed | Adds the pure files: policy, planner, copy, share-card model |

**`PlannerState` is built from `AppStore`:**
- `masteryDays`;
- the learning-moment timestamps of the last 14 days (a new ring buffer, `learningMomentTimes`, at
  most 200 entries, in the snapshot);
- `dueNowCount`;
- the entitlement;
- the week's proven counts;
- the open-week end;
- the streak;
- the last foreground time.

---

## 13. Metrics and beta targets

### 13.1 Definitions

- **Learning moment:** any of `learning_card_answer`, `pack_answer`, `lesson_complete` with an
  answer, `say_it_attempt`, a Talk or Text scene turn, or a review answer. This is the same set that
  credits the streak (pass 2), kept as the SQL function `public.is_learning_moment(event_name,
  properties)`.
- **Active day:** any event (the existing views). **Learning-active day:** at least 1 learning
  moment.
- **Dn retention** (classic): active on exactly cohort day + n. Also report **learning-active Dn**.
  Cohorts are install-based (`install_id`), as in `measurement_retention`.
- **Weekly active learners** (north star, marketing §5.2): distinct installs (or users) with at least
  3 learning moments in an ISO week.

### 13.2 New events

| Event | Properties |
|---|---|
| `notification_permission_prompted` | `surface`, `soft` (bool), `attempt` (1–3), `trigger` |
| `notification_permission_result` | `status` (`authorized`, `provisional`, `denied`), `soft` |
| `notification_opened` | `type`, `path` (`local`, `remote`), `nid`, `minutesSinceFire` |
| `notification_settings_changed` | `type`, `enabled`, `frequency` |
| `share_tapped` | `surface` (`recap`, `milestone`, `levelUp`, `concept`, `phrase`) |
| `share_completed` | `surface`, `activityType` |
| `invite_link_created`, `invite_sent`, `invite_attached` | See §11.4 |
| `recap_viewed` | `week`, `fromNotification` |

All carry `targetLanguage` and `arms`, per the common contract. No token or email is ever sent in
events (`TelemetryCatalog.neverSent` gains `apnsToken` and `email`).

### 13.3 Views (migration `00NN_retention_measurement.sql`)

| View | Contents |
|---|---|
| `measurement_retention_v2` | Cohort day × target language × install source: installs; D1, D7 and D30; learning-active D1, D7 and D30. Keeps `measurement_retention` unchanged for the existing dashboard |
| `measurement_weekly_active_learners` | ISO week × language: WAL; WAL ÷ installs active that week; WAL ÷ cumulative installs |
| `measurement_streaks` | Distribution of streak lengths (from the daily learning-active days per install), and the share of learning-active days with a streak ≥ 2 |
| `measurement_notifications` | Type × path × arm × day: planned (heartbeat), sent (outbox), opened, open rate within 2 h, settings disables within 24 h of a send, tokens disabled (410) |
| `measurement_push_optin` | Prompted → authorized or provisional, by trigger and arm |
| `measurement_notification_lift` | D7 and WAL of the notification holdout against everyone else (§14) |
| `measurement_email` | Template × day: sent, delivered, bounced, complained, clicked, returned to the app within 48 h, unsubscribed |
| `measurement_referrals` | Codes, clicks, attaches by method, activations, rewards, rejections; k-factor = invites sent per WAL × attach rate × activation rate |
| `measurement_share` | `share_tapped` ÷ WAL, and `share_completed` ÷ `share_tapped`, by surface |

Internal and review accounts are excluded, as AS-4 does for the other views.

### 13.4 Beta targets (what to watch)

The beta cohort is small (tens to low hundreds of motivated testers), so these are **directional
thresholds for action, not significance tests**. They sit above the growth plan's base case (D1
30–40%, D7 12–20% [I]) because testers are self-selected.

| Metric | Watch | Act if below | First action |
|---|---|---|---|
| First-session completion | ≥ 70% | 60% | First-session design (FE-15) |
| D1 | ≥ 45% | 35% | Today card and first-session ending; soft-ask timing |
| D7 | ≥ 25% | 18% | Streak saver timing; recap; feed comfort share |
| D30 | ≥ 12% | 8% | Content freshness per language (Stories, news); win-back |
| Learning-active D7 ÷ D7 | ≥ 60% | 45% | Learning-card share and placement (learners watch but don't learn) |
| WAL ÷ installs active that week | ≥ 35% | 25% | Nudge copy; the 1-minute card |
| Push opt-in (of those asked) | ≥ 50% | 35% | Soft-ask copy and trigger; provisional arm |
| Notification open rate (2 h) | ≥ 8% | 4% | Copy, timing, fatigue back-off |
| Disables after a send (30 days) | < 5% | > 8% | Lower the caps; "Fewer" as the default |
| Notifications per WAL per week | 2–4 | > 5 | Caps |
| Share rate (`share_completed` ÷ WAL, weekly) | 3–8% [growth plan, I] | < 2% | Recap card design |

**Also review every Monday** (the marketing Monday report):
- Streak distribution.
- Days with a streak saver against D+1 learning-active.
- Per-language D7, once a language has at least 30 installs.

---

## 14. Experiments (FE-19 arms; `hash(install_id, experiment) mod 100`)

| Experiment | Arms | Primary metric | Guard | When |
|---|---|---|---|---|
| `notify_holdout` (**permanent**) | 10% receive no nudges or content notifications; service notifications still go | WAL and D30 lift | — | **Beta onward.** This is the only way to know notifications help |
| `notify_permission` | A: soft ask on day 2 / B: provisional at first session, soft ask at streak 3 | Opt-in, D7 | Disable rate | Beta, if ≥ 100 testers; otherwise launch |
| `streak_time` | Habitual time / fixed 19:30 | D+1 learning-active after a send | Disables | Launch |
| `notify_copy` | Plain native / with a target-language flourish | Open rate | Disables | Launch |
| `recap_day` | Sunday 18:00 / Monday 08:30 | Recap opens, share rate | — | Launch |
| `streak_rest_day` | None / 1 automatic rest day a week (if owner decision R1 says test) | D30, WAL | Learning-active days per week | Launch + 4 weeks |
| `referral_reward` | 7 days for both / 7 days for the inviter + 14 for the invitee | Activations per invite | Reward cost | Launch + 4 weeks |
| `email_day3` | Send / hold | D7 of consented accounts | Unsubscribes | Launch |

- **Arms** are applied on both sides from the same remote config section `notifications` (validated
  and clamped, as FE-19 does).
- **Arm values** go into every notification payload, the outbox and the events.
- **Rule:** at most two notification experiments live at once, besides the holdout.

---

## 15. Tests and acceptance criteria

### 15.1 Tests

**Device, pure, also in the Linux harness: `NotificationPlannerTests.swift`**
- no streak saver when today is already practised, when the streak is < 2, on the install day, or
  inside quiet hours;
- a fire time across DST in both directions (Europe/Paris, America/New_York) lands at the same
  local wall time;
- a time-zone change re-plans;
- the habitual-time median, clamp and default;
- streak saver and review due merge into one;
- caps: 1 nudge a day, 2 in total, 5 a week, Fewer, the 3 h gap;
- fatigue back-off after 3 and 5 unopened;
- no recap for an empty week;
- the recap uses only proven figures;
- a free learner's tap target is never a paid surface;
- at most 20 pending.

**Device, pure: other files**
- `NotifyPolicyTests.swift`: runs every case in `notify_policy_cases.json`.
- `NotificationCopyTests.swift`:
  - every `notify.*` key exists in all 6 locales;
  - placeholders match;
  - the length budgets hold;
  - **no banned guilt word in any locale**;
  - the flourish appears only for languages with a reviewed greeting.
- `ShareCardModelTests.swift`: no percentage characters or "%"-style claims; at most 3 figures;
  the language name is in the target language; the invite URL is present.

**Device, UI:** the soft ask never appears while a video card is current; denying in the system
prompt shows the Settings path.

**Backend (Deno)**
- `notify_policy_test.ts`: the shared fixture, plus local-plan entries counting against remote caps.
- `apns_test.ts`:
  - JWT header and claims;
  - signature verifies with the public key;
  - the token is reused under 20 min and refreshed after 40;
  - payload > 4096 bytes is rejected;
  - collapse id > 64 bytes is rejected;
  - the response mapping (200, 410, `BadDeviceToken`, `DeviceTokenNotForTopic`, 429,
    `ExpiredProviderToken`, `TooManyProviderTokenUpdates`, 5xx) against a fake APNs server.
- `push_register_test.ts`: guest and user paths; token replacement; size and rate limits; an
  invalid tz falls back.
- `lifecycle_tick_test.ts`:
  - candidates per type;
  - dedupe keys (re-running a tick enqueues nothing new);
  - quiet hours per zone;
  - consent required for `winback_push` and the marketing emails;
  - the holdout arm skips.
- `email_test.ts`:
  - rendering in 6 locales;
  - `List-Unsubscribe` headers on marketing mail only;
  - suppression and relay `email-disabled`;
  - the batch splits at 100;
  - the webhook signature.
- `referral_test.ts`:
  - code alphabet and uniqueness;
  - self-referral and duplicate `appTransactionId` rejected;
  - activation needs a second learning day;
  - the monthly reward cap;
  - the grant is written once.

**pg-check:** `retention_check.sql`:
- RLS on every table;
- client roles cannot select the outboxes;
- `delete_user_data` removes every new table's rows;
- the registry check passes.

### 15.2 Acceptance criteria

- **AC1 (beta).** On a phone with notifications allowed, a learner with a 3-day streak who has not
  practised gets exactly one streak notification at the planned local time. Practising before that
  time cancels it. Tapping it opens a 1-minute card. `notification_opened` arrives.
- **AC2.** No notification fires inside quiet hours, in any of the 6 test zones, including DST days.
- **AC3.** Over a simulated 28 days (planner fixture), no learner gets more than 2 a day or 5 a week,
  and a learner who opens nothing drops to recap-only by day 10.
- **AC4.** The copy lint passes for all 6 locales, and fails on an injected "Don't lose your streak".
- **AC5.** A remote `stories_episode` reaches a sandbox device through `push-send`. A 410 disables
  the token. A second tick does not resend it.
- **AC6.** The welcome email arrives at a `privaterelay.appleid.com` address. Unsubscribing from the
  day-3 email takes one click and is honoured within one tick.
- **AC7.** An invite link opens the installed app on the right language. On a fresh install, Paste
  attaches the code. After the invitee's second learning day, both accounts show +7 days, and the
  inviter gets `friend_joined`.
- **AC8.** `measurement_retention_v2`, `measurement_weekly_active_learners` and
  `measurement_notifications` return correct numbers on a seeded fixture.
- **AC9.** Deleting an account removes its devices, prefs, outbox rows, email contact and referral
  links (inviter and invitee set to null).

---

## 16. Owner decisions

| # | Decision | Recommendation |
|---|---|---|
| R1 | **Streak protection.** Today a missed day resets the streak, with no freezes | **Keep the plain streak for the beta.** Test one automatic "rest day" a week (`streak_rest_day`) after the launch. A gentle, non-purchasable rest day fits "no guilt" better than paid freezes. Never sell streak freezes |
| R2 | **Referral reward** | **+7 days of everything for both**, as a server grant after the invitee's second learning day; capped at 5 a month. One-month offer codes for subscribed inviters. Accept the 3.1.1 reading that free developer grants are allowed (the open week already relies on it) |
| R3 | **Email provider** | **Resend** (Free in the beta, Pro $20 a month at launch), also as Supabase Auth custom SMTP. Keep the daily-phrase newsletter on its own platform and list |
| R4 | **Buy the domain now** (`okiri.app` or similar) | **Yes, tonight.** Email, invite links, Universal Links, the private-relay registration and the `/go/` tracked links all wait on it |
| R5 | **Marketing consent defaults** | **Off by default, asked once** (an account-sheet toggle for email; the "News and offers" toggle for push). Service emails (welcome, open week ending, trial ending, billing) go without consent |
| R6 | **Permission timing** | **Soft ask on day 2 after a learning win.** Run the provisional arm only if the beta has ≥ 100 testers |
| R7 | **Default caps** | **1 nudge + 1 content a day, at most 5 a week, quiet 21:00–08:30.** "Fewer" is available; not the default |
| R8 | **Kiri-voiced notifications** | **Paid only, after the beta** (RL-11). Batch-generated the night before (−50% batch pricing, costs §4.1), passed through the AI guardrails. Templated copy for everyone else |
| R9 | **One streak or one per language** | **One streak across all languages** (as built). Recaps and share cards are per language |
| R10 | **Notification holdout** | **10% permanent holdout from the beta onward.** It is the only honest measure of whether notifications help, at the cost of slightly lower retention for 10% |
| R11 | **APNs key** | Create one APNs auth key (.p8) for the team. Add the Push Notifications capability to the final bundle ID (after monetization D11). Add the secrets in §9.3 |
| R12 | **Show the inviter's first name on the landing page** | **Off by default**; the inviter can opt in on the invite screen |

---

## 17. Engine-wave packages

**Order:**
- **Wave 4 (now):** what the beta can use without the owner.
- **Wave 5:** remote push foundations and the measurement, alongside FE-19 and the native-language
  foundation.
- **After the beta:** email and referral, which need the domain.

**Repo rules apply:**
- pure logic is tested on Linux;
- Deno tests for the backend;
- migrations shown before they are applied;
- nothing deployed without the owner.

| Package | Wave | Size | Contents | Depends on | Acceptance |
|---|---|---|---|---|---|
| **RL-0** Owner setup | now (owner) | 1–2 h plus waiting | Domain (R4); APNs key and the Push capability (R11); Resend account; SPF, DKIM and DMARC; Apple private-relay email sources; decisions R1–R12 | Monetization D11 (bundle ID) | Secrets present; relay source shows SPF pass |
| **RL-1** Local notifications and permission | **4 (beta)** | M, 3 d | `NotificationPrefs`, `NotifyPolicy`, `NotificationPlanner`, `NotificationCopy` (English keys, ready for the String Catalog), `NotificationScheduler`, `OkiriNotificationDelegate`, the `OkiriApp` adaptor, `NotificationAskSheet`, `NotificationSettingsView`; `learningMomentTimes` in the snapshot; the shared `notify_policy_cases.json`; tests | none | AC1–AC4 (AC4 in English until wave 5 adds the locales) |
| **RL-2** Today card, progress and share cards | 4 (streak state, 1-minute card, recap card) / 5 (share renderer, milestones) | M, 2.5 d | §10.1–10.3; `ShareCardModel` (pure), `ShareCardRenderer`, `ShareSheet`; the "Refresh now" button; the progress-moment changes | RL-1 (recap route) | Share-card tests; the recap reachable from Profile and from the notification |
| **RL-3** Push backend foundation | 5 | M, 3 d | **Step 0:** the 2 h Deno HTTP/2 APNs spike. Migration `00NN_retention.sql` (push and email tables; the referral tables can come later), `push-register`, `push-send`, `_shared/apns.ts`, `_shared/notify_policy.ts`, the `retention_invoke` and cron jobs, `CONFIG.push` kill switch; Deno and pg-check tests | RL-0 APNs key (for the live test only) | AC5 against a sandbox device |
| **RL-4** Device remote registration | 5 | S, 1 d | `PushRegistration`, `aps-environment`, the heartbeat with the local plan, the token lifecycle; remote taps routed through the delegate | RL-1, RL-3 | A token appears in `push_devices`; tz and locale update |
| **RL-5** Remote types | 5 (win-back push) / after #35 (Stories) | M, 2 d | `lifecycle-tick`; candidate SQL for `stories_episode`, `winback_push`, `billing_problem`; `notify_copy.ts` and `copy/notify.en.json` | RL-3, RL-4; task #35; monetization MZ-3 (billing) | Dedupe and quiet-hours tests; a sandbox Stories push |
| **RL-6** Localisation of notifications and email | 5 (with the native foundation) | S, 1.5 d | The `notify.*` keys in `Localizable.xcstrings` and `copy/*.json` for es, zh-Hans, hi, pt-BR and fr; the banned-word lists; the target-language greeting list from concept maps; the lint in the harness | Wave-5 String Catalog | AC4 for all 6 locales |
| **RL-7** Lifecycle email | after the beta (needs the domain) | M, 3.5 d | `email_contacts` and `email_outbox`, `resend.ts`, `email-send`, `email-webhook`, `unsubscribe`, templates (HTML and text × 6), the 7 emails of §8.2, relay handling in `apple-notifications`, Auth custom SMTP config notes | RL-0 domain; monetization MZ-1/MZ-3 (trial dates); AS-1a (`user_consents`) | AC6 |
| **RL-8** Retention measurement | **4 (beta)** | S–M, 1.5 d | Events of §13.2 (catalogue, fixture bump, Telemetry); `is_learning_moment`; the views of §13.3 (the notification and referral views can land empty); dashboard panels | FE-3 dashboard | AC8 |
| **RL-9** Experiments | 5 (after FE-19) | S, 1 d | The `notifications` remote-config section (validate and clamp on both sides); `notify_holdout` live; other arms defined but off | FE-19, RL-1 | Arms in payloads, outbox and events; holdout receives nothing |
| **RL-10** Referral | after the beta (needs the domain) | M, 3.5 d | The referral tables; the `referral` function (`create`, `landing`, `attach`); AASA file and the associated-domains entitlement; `.onOpenURL`; `InviteView`, `InviteAttachView` (`PasteButton`, typed code); activation in `lifecycle-tick`; rewards through monetization grants; `friend_joined`; the "send this phrase" share | RL-0 domain, RL-3, monetization MZ-1 (grants), MZ-11 (offer codes for subscribers) | AC7 |
| **RL-11** Kiri-voiced nudges (paid) | after the beta | M, 2.5 d | A nightly batch job generating tomorrow's Kiri line per paid learner (target language at level, native help), through the AI guardrails (task #21); the device fetches and schedules it locally in place of the templated nudge; the Kiri frequency setting | FE-17, guardrails, MZ-7 entitlement, RL-1 | A guardrail test set passes; cost logged per line |

**Totals:**
- about 25 engineering days, plus RL-0;
- **the beta slice: RL-1, the wave-4 part of RL-2, and RL-8, about 5.5 days**;
- remote push (RL-3, RL-4, RL-5): about 6 days, once the APNs key exists;
- email and referral: about 7 days after the domain.

**Conflicts to watch.** These files are being edited by other agents now:
- `AppStore.swift`, `Telemetry.swift`, `FeedItem.swift`, `FeedModel.swift`, `FeedView.swift`,
  `_shared/config.ts`, `config.toml`, `deno.json`, `events_v2.json`.
- Each RL package adds new files first and keeps its hunks in shared files small.
- Event-catalogue bumps go through the FE-0 manifest, one at a time with the monetization spec's
  MZ-9.

---

## 18. Sources read today

- Apple, App Review Guidelines (4.5.4, 3.2.2(x), 5.6.3):
  https://developer.apple.com/app-store/review/guidelines/ [V]
- Apple, Asking permission to use notifications (in context; provisional):
  https://developer.apple.com/documentation/usernotifications/asking-permission-to-use-notifications [V]
- Apple, UNAuthorizationOptions.provisional:
  https://developer.apple.com/documentation/usernotifications/unauthorizationoptions/provisional [V]
- Apple, UNNotificationInterruptionLevel:
  https://developer.apple.com/documentation/usernotifications/unnotificationinterruptionlevel [V]
- Apple, Establishing a token-based connection to APNs (refresh window):
  https://developer.apple.com/documentation/usernotifications/establishing-a-token-based-connection-to-apns [V]
- Apple, Sending notification requests to APNs (HTTP/2, TLS 1.2, 4 KB, collapse id 64 bytes):
  https://developer.apple.com/documentation/usernotifications/sending-notification-requests-to-apns [V]
- Apple, Handling notification responses from APNs (status codes and reasons):
  https://developer.apple.com/documentation/usernotifications/handling-notification-responses-from-apns [V]
- Apple, Configure private email relay service:
  https://developer.apple.com/help/account/configure-app-capabilities/configure-private-email-relay-service/
  [V via search summary]
- Supabase, Sending push notifications (Expo and FCM only):
  https://supabase.com/docs/guides/functions/examples/push-notifications [V via search summary]
- Resend pricing: https://resend.com/pricing [V]
- Postmark pricing: https://postmarkapp.com/pricing [V]
- Loops pricing: https://loops.so/pricing [V]
