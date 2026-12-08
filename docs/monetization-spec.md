# Monetization and paywall: launch-readiness spec

Prepared 8 December 2026 for the beta this week and the public launch with 49 target languages.
This is a spec only. No code was changed. It becomes the MZ engine-wave packages in §14.

**Tags.**
- **[V]**: read today (8 December 2026) on the page given.
- **[S]**: seen in a search-result summary today, page not read in full.
- **[I]**: inferred, from memory, or an assumption.
- Repo facts cite the file.

**Read first:** `docs/redesign-pass3-notes.md` (owner decisions), `docs/costs-and-pricing.md` (unit
costs, tiers, allowances), `docs/growth-plan.md` §5 (funnel events), `docs/marketing-automation-plan.md`
§5 (analytics map), `docs/beta-plan.md`, `docs/placement-and-progress-measurement.md` §7 (level checks
and the paywall), and `docs/speaking-engine-design.md` §6 (speaking is paid).

---

## 0. Summary

- **The owner's model, as written** (§1):
  - a 7-day trial with everything open;
  - after it, the For you feed (YouTube videos included) stays free;
  - Okiri's learning layer is paid: lessons, translations, tap-to-learn, Kiri, Talk and Text,
    reviews, level checks, per-learner rewrites and speaking;
  - the paywall appears only when a learner taps a paid feature, never before or over a video;
  - "anyone using the app for more than about two weeks is on a paid plan."
- **Recommended plans** (§3):
  - **Plus: $11.99 a month or $79.99 a year.**
  - **Max: $24.99 a month or $149.99 a year.**
  - **Family (Plus for up to 6 people): $149.99 a year**, at the public launch.
  - Cheaper per-storefront prices with "Lite" allowances where incomes are low.
  - These are the `docs/costs-and-pricing.md` prices, checked against today's App Store listings:
    Duolingo Super is $12.99 a month and $83.99 a year, and Speak, Busuu, Pimsleur and Babbel all
    charge more.
- **The trial is two steps, about 14 days in total** (§4):
  1. An **open week**: 7 days from account creation, with no card and no Apple sheet. The server
     grants it once per Apple Account.
  2. A **StoreKit 7-day free trial** on the annual plans, offered on the first paywall after the
     open week.

  This matches the owner's "about two weeks".
- **Who writes `user_entitlements`** (the wave-2 open issue) (§7):
  - one SQL function, `recompute_user_entitlement(user)`, is the only writer;
  - it is called only by three new Edge Functions: `store-notifications` (App Store Server
    Notifications v2, JWS-verified against Apple Root CA G3), `entitlements` (device sync, restore
    and open-week start) and `store-reconcile` (a daily repair job);
  - the owner writes grant rows, never the derived row.
- **Server checks reuse what exists** (§9):
  - `effectiveTier` and `entitlement_tier()` stay. Open week, grace and trial all read as `paid`,
    so the feed v2 and lesson contracts don't change.
  - A new `entitlement_plan()` drives per-plan allowances in the key proxies, which today have
    one flat limit per service.
- **The beta this week runs all-open:** a `beta` grant for every tester. The StoreKit path is tested
  in the sandbox by a small cohort. Real charging starts at the public launch.
- **Effort:** about 20 engineering days in 11 packages (§14). The beta-critical part (MZ-1, MZ-4
  read-only, MZ-7) is about 5 days.

---

## 1. The owner's words (exact)

From `docs/redesign-pass3-notes.md`, "Monetization and YouTube (owner direction, 7 December 2026)":

> **Model:** a 7-day free trial with everything open. After it, a learner who doesn't pay can
> still watch the whole For you feed, YouTube videos included. Okiri's own learning layer is
> paid: lessons, translations, tap-to-learn, Kiri, Talk and Text scenes, reviews and level
> checks.

> The paywall appears only when a learner taps a paid feature. It never appears before or
> over a video, and it never blocks playback.

> YouTube's own captions stay free, because YouTube offers them free.

From "Decided (8 December 2026): free means 'not committed yet', and launch broad":

> **Free and guest learners get shared level versions, never per-learner rewrites.**
> …
> - Per-learner rewrites are a paid feature.
> - Free is the pre-commitment stage: no paywall at download, then pick a language, take
>   placement or let Okiri figure it out, and start. The goal is that anyone using the app for
>   more than about two weeks is on a paid plan. The trial and conversion design follow this.

Related decisions:
- **Guests** get no per-learner rewrites (same notes, 8 December).
- **Paid personal rewrites:** the 24-hour cache stays (wave 2 decisions).
- **Speaking is paid:** "the paywall shows on tapping the card after the trial, never over or
  before a video" (`docs/speaking-engine-design.md` §6).
- **Placement and level checks** (`docs/placement-and-progress-measurement.md` §7, decision 6):
  "the placement test is always free; one level check per band is free; repeats are paid."
- **YouTube rules** (Developer Policies III.F.3 and III.G, as recorded in the notes):
  - never charge for, gate or require any action to watch a video;
  - never charge for what YouTube offers free;
  - selling the app is allowed when it adds independent value.

**Free and paid, as built by this spec:**

| Free (after the open week) | Paid (Plus / Max / Family) |
|---|---|
| The whole For you feed: YouTube videos, YouTube's own captions, music videos | Tap-to-learn on any word (glosses beyond the free taste) |
| News and stories in the **shared level version** | **Per-learner rewrites** (personal versions) |
| Okiri's own subtitles and overlays as playback controls | Translations of lines and articles |
| Typed search (pool first, then live, within caps) | Lessons, micro lessons, packs beyond the free taste |
| Placement test; the first level check per band | Repeat level checks |
| Saved clips, follows, profile, progress | Kiri (chat, notifications, memory), Talk and Text scenes |
| A **learning taste**: 2 shared-library learning cards a day and 5 on-device glosses a day (owner decision D4) | Reviews, the speaking engine (journal, Talk, pronunciation) |

---

## 2. Market prices (checked 8 December 2026)

App Store listings show "In-App Purchases" without labelling the period. Where a period is
mapped from the price, that mapping is [I]. Prices are in US dollars, from the US storefront.

| App | Monthly | Annual | Family | Other | Trial | Source |
|---|---|---|---|---|---|---|
| **Duolingo Super** | $12.99 (also $9.99) | $83.99, $95.99, $79.99 | $119.99 [I: the family plan] | Gems $0.99–19.99 | "try Super Duolingo for 14 days free" | [V] [App Store](https://apps.apple.com/us/app/duolingo-language-lessons/id570060128) |
| **Duolingo Max** | about $29.99 | about $167.99 | about $239.99 a year, annual only | | | [S] [AI Wiki](https://artificial-intelligence-wiki.com/industry-ai/ai-in-education/duolingo-max-pricing/), [FamilyPro](https://familypro.io/en/blog/duolingo-max-vs-super); not in the listing's top-10 IAPs [V] |
| **Babbel** | $17.99 (one language) | $107.99 (all languages); $89.99 (one language, 1 year) | none found [I] | 3 months $45.99; lifetime about $299 on the web [S] | none in the listing | [V] [App Store](https://apps.apple.com/us/app/babbel-language-learning/id829587759) |
| **Busuu** | $23.49 (also $9.99 and $6.99 entries) | Premium $138.99; Premium Plus $139.99 (also $79.99 and $70.00 entries) | none found | | "14 Day Trial – Premium Plus $89.99" | [V] [App Store](https://apps.apple.com/us/app/busuu-language-learning/id379968583) |
| **Pimsleur** | All Access $20.99; one language $19.99 | All Access $164.99 (offer $131.99) | none found | | "FREE TRIAL AVAILABLE"; 7 days [S] | [V] [App Store](https://apps.apple.com/us/app/pimsleur-language-learning/id1405735469); [S] [StoryLearning](https://storylearning.com/blog/pimsleur-review) |
| **Speak** | Premium $17.99; Premium Plus $39.99 (also $29.99) | Premium $83.99 (also $109.99); Premium Plus $164.99 (also $119.99) | none found | | free trial mentioned, length not stated | [V] [App Store](https://apps.apple.com/us/app/speak-learn-english/id1286609883) |
| **Lingopie** | $13.99 (also $11.99) | $83.99, $71.99, $59.99 | none found | 3 months $34.99 | 7 days with a card on the web; the help centre says App Store payments don't include it | [V] [App Store](https://apps.apple.com/us/app/lingopie-learn-a-language/id1534737981), [V] [lingopie.com/app/pricing](https://lingopie.com/app/pricing) (trial text), [S] [help centre](https://help.lingopie.com/support/solutions/articles/150000076228-lingopie-free-trial) |
| **Memrise** | $24.99 | $61.99 (offers $58.99, $59.99, $79.99) | none found | 3 months $24.99; lifetime $329.99 (offer $131.99) | none mentioned; a free plan with ads | [V] [App Store](https://apps.apple.com/us/app/memrise-speak-a-new-language/id635966718) |
| **Drops** | $9.99, $11.99, $14.99 [I: monthly] | $69.99, $79.99, $89.99, $99.99 [I: annual] | "Teams" only [S] | "Holiday premium!" $39.99 | "Try Drops Premium with a 7 day free trial" (yearly plans) | [V] [App Store](https://apps.apple.com/us/app/drops-language-learning-games/id939540371) |

**What the market says.**
- **Mass-market apps:** about $80–108 a year (Duolingo Super, Drops, Babbel, Lingopie, Speak
  Premium).
- **AI conversation tiers:** $140–168 a year (Busuu Premium Plus, Speak Premium Plus,
  Duolingo Max, Pimsleur).
- **Monthly prices** run about 6–8 times below the annual price.
- **Trials:** 7 days is the norm (Drops, Pimsleur, Lingopie). Duolingo and Busuu use 14 days.
- **Family plans:** only Duolingo shows one.
- **Lifetime plans:** Babbel and Memrise sell them.

Okiri's feed plus speaking places Plus with the mass-market apps and Max with the AI tiers, which
is where `docs/costs-and-pricing.md` §4.4 put them. The listings agree with that.

**Apple's commission.**
- **15% under the Small Business Program**, for developers with up to $1M of proceeds in the prior
  calendar year, and for new developers.
- **"For subscriptions after their first year, Apple will offer a further reduced commission of
  10%."**
- Source: [V] [Small Business Program](https://developer.apple.com/app-store/small-business-program/).
- The margins in `docs/costs-and-pricing.md` §4.5 use 15% throughout, so year-two subscribers
  earn slightly more than shown.

---

## 3. Recommended prices and plans

### 3.1 Plans

| | **Plus** | **Max** | **Family** |
|---|---|---|---|
| US monthly | **$11.99** | **$24.99** | not offered |
| US annual | **$79.99** ($6.67 a month) | **$149.99** ($12.50 a month) | **$149.99** for up to 6 people |
| Contents | The whole paid layer within the Plus allowances (§3.3) | Plus with larger allowances, longer speaking sessions, a premium Kiri voice and priority on new languages | Plus for the purchaser and up to 5 family members (Apple Family Sharing) |
| Intro offer | 7-day free trial on the annual plan (§4) | 7-day free trial on the annual plan | none |
| Where | every storefront | storefront groups A and B only (§12) | every storefront |

**Why these prices.**
- Plus annual at $79.99 sits at Duolingo Super's lowest annual price point ($79.99 appears in its
  listing) and below Super's $83.99 and $95.99.
- Plus monthly at $11.99 sits under Super's $12.99.
- Max sits under Speak Premium Plus ($39.99 / $164.99) and Duolingo Max (about $29.99 / $167.99).
- The margins are in `docs/costs-and-pricing.md` §4.5:
  - a typical Plus user is at 53% (blended);
  - heavy annual Max is the risk at −10%, which the allowances and the premium-voice cap control.

**Family** (this changes the costs doc's "defer" advice, decision D3):
- Heritage and diaspora households are a core audience for Lingala, Haitian Creole, Swahili, Twi,
  Somali, Jamaican Patois and Cape Verdean Creole. A parent learning with children is exactly the
  diaspora use case in `docs/growth-plan.md` §2.2.
- At $149.99 the family plan is break-even to 20% margin at 2.5 active members
  (`docs/costs-and-pricing.md` §4.7).
- Each member is held to the Plus allowances.
- Family Sharing is enabled **only on the Family product**. "After you enable Family Sharing for
  an Apple In-App Purchase, you can't turn it off" [V] [Supporting Family Sharing](https://developer.apple.com/documentation/storekit/supporting-family-sharing-in-your-app).
- Up to 5 family members besides the purchaser [V, same page].

**No lifetime plan.** A lifetime plan cannot carry per-learner AI costs. Babbel and Memrise sell
lifetime plans because their marginal cost is near zero; Okiri's is not.

### 3.2 The subscription group (App Store Connect)

One group, **"Okiri"**, so that upgrades and downgrades work inside it. A customer is eligible for
an introductory offer only once per group [V] [Introductory offers](https://developer.apple.com/documentation/storekit/implementing-introductory-offers-in-your-app).

| Level | Product id | Period | Family Sharing |
|---|---|---|---|
| 1 | `<prefix>.max.annual` | 1 year | off |
| 1 | `<prefix>.max.monthly` | 1 month | off |
| 2 | `<prefix>.family.annual` | 1 year | **on** |
| 3 | `<prefix>.plus.annual` | 1 year | off |
| 3 | `<prefix>.plus.monthly` | 1 month | off |

- **`<prefix>` waits on the final bundle id** (owner decision D11). Today the bundle id is
  `app.rork.apgxcsnbqfp5hbx27xamf` (`ios/Okiri.xcodeproj/project.pbxproj`). Product ids cannot be
  reused once created [I], so create them only after the bundle id and the `app.okiri…` naming are
  final.
- **Price-test arms** are separate products at the same level (`<prefix>.plus.annual.p2`, …), shown
  by arm (§5.4).
- **Max and Family sit higher than Plus:** moving up is an upgrade and moving down is a downgrade [I].
- **Family sits below Max:** a Max subscriber who moves to Family is downgraded at renewal [I].

### 3.3 Allowances per plan (server-enforced)

Allowances are per learner per day, from `docs/costs-and-pricing.md` §4.2, with two additions.

| Allowance | Free | Open week | Plus / Family member / StoreKit trial | Max | Lite (Plus in group C) | At the cap |
|---|---|---|---|---|---|---|
| Per-learner rewrites | 0 | 6 | 10 | 20 | 4 | Shared level version |
| Voice minutes (Kiri, Talk) | 0 | 2 | 4 | 15 | 0 (text only) | Text chat |
| Premium voice minutes | 0 | 0 | 0 | 3 | 0 | Standard voice |
| Spoken journals | 0 | 0.3 | 0.6 | 2 | 0 (written journal) | Written journal |
| Pronunciation attempts | 0 | 10 | 20 | 40 | on-device only | On-device check |
| Web searches | 0 | 2 | 3 | 10 | 2 | YouTube and library only |
| Text-scene turns | 0 | 12 | 20 | 40 | 12 | Scene resumes tomorrow |
| Glosses (tap-to-learn) | 5 on-device | cached, no cap | cached, no cap | cached, no cap | cached, no cap | Apple Translation |
| Learning cards from the shared library | **2 a day** (D4) | no cap | no cap | no cap | no cap | A "keep going" learning card |
| Repeat level checks | 0 (first per band free) | 1 | 2 a week | 4 a week | 2 a week | Next week |

- **Lite is not a separate product.** It is Plus bought in a group C storefront (§12). The server
  reads the storefront from the signed transaction (`storefront`, [V] [JWSTransactionDecodedPayload](https://developer.apple.com/documentation/appstoreserverapi/jwstransactiondecodedpayload))
  and applies the Lite allowances.
- **The word "unlimited" is never used** for voice or speaking (`docs/costs-and-pricing.md` §5,
  risk 1).
- **The remaining allowance is shown quietly**, for example "3 of 4 voice minutes left today".

---

## 4. Trial design

### 4.1 Shape: open week, then a StoreKit trial

| Day | What the learner gets | What they see | Payment |
|---|---|---|---|
| 0 (download, guest) | The free experience; first session; placement | No paywall. A paid tap shows "Create your free account to open everything for 7 days", which is an account prompt, not a paywall | none |
| Account created | **Open week starts** (server grant `open_week`, plan `trial`, 7 days) | A one-time card: "Everything is open for 7 days. No card needed." | none |
| Day 5 | Open week continues | A quiet Today line and a Kiri message: "2 days left of your open week" | none |
| Day 7 | Open week ends; the learner is free | A recap learning card (D13): what they did this week, then a "Keep everything" button | none |
| Day 7+ | A paid tap opens the paywall | "Try Plus free for 7 more days, then $79.99/year" if eligible for the intro offer; otherwise the plain price | **StoreKit free trial**: Apple's sheet; renews unless cancelled |
| Day 14+ | Paying subscriber, or free | | |

**Why two steps (owner decision D1).**
1. **The owner said** "no paywall at download" and "a 7-day free trial with everything open". An
   open week with no card is the purest reading of both.
2. **"Anyone using the app for more than about two weeks is on a paid plan."** An opt-out StoreKit
   trial at day 7 gets there. It converts by default, so engaged learners are subscribers by about
   day 14.
3. **Cost.** The open week runs under the trial allowances, about $0.49 per start
   (`docs/costs-and-pricing.md` §3.4). The StoreKit trial week runs under Plus allowances, but those
   learners have a payment method on file.

**Alternatives, as FE-19 arms (§5.4):**
- (B) open week only, no StoreKit trial;
- (C) no open week, with the StoreKit 7-day trial offered at the first paid tap.

### 4.2 Rules

- **The open week needs an account.** Every paid feature already needs a signed-in session: the key
  proxies refuse the anon key and anonymous users (`backend/supabase/functions/_shared/proxy.ts`,
  `_shared/runtime.ts` `callerUserId`). So does the server-side grant. Guests stay on the free
  experience until they sign up. This is not a paywall: it is the existing account prompt
  (`Views/AccountPromptSheet.swift`).
- **One open week per Apple Account and per Okiri account.**
  - The device sends `AppTransaction.shared`'s signed JWS when it starts the open week.
  - The server stores its `appTransactionId` in `open_week_claims`. "The unique identifier of the app
    download transaction" [V] [JWSRenewalInfoDecodedPayload](https://developer.apple.com/documentation/appstoreservernotifications/jwsrenewalinfodecodedpayload).
  - A second Okiri account on the same Apple Account gets no second open week.
  - On iOS versions where the field is missing, fall back to one open week per user only [I].
- **Purchasing needs an account.**
  - The purchase carries `appAccountToken` = the Supabase user id. "A UUID you create at the time of
    purchase that associates the transaction with a customer on your own service" [V] [appAccountToken](https://developer.apple.com/documentation/appstoreserverapi/appaccounttoken).
  - This is justified under guideline 5.1.1(v): Okiri has "significant account-based features", namely
    synced progress, Kiri's memory and per-learner content [V] [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/).
  - Sign in with Apple is one tap and is already wired (`Services/AuthManager.swift`).
- **App Review risk** [I].
  - Guideline 3.1.2 expects subscription free trials to be set up as App Store Connect offers [V].
    The open week is not an IAP: it is free use of features for new accounts, which apps commonly
    grant.
  - Explain it in the review notes.
  - Fallback if Review objects: arm C (StoreKit trial at the first paid tap) becomes the default,
    and the open week is switched off in remote config. No code change is needed.
- **Disclosure before the StoreKit trial**, per 3.1.2(c) [V]:
  - what the learner gets;
  - the price after the trial and its period;
  - that it renews;
  - how to cancel;
  - links to the Terms (EULA) and the Privacy Policy.
- **The open-week end is shown truthfully:** no fake countdowns, and no "last chance" unless it is.

---

## 5. The paywall

### 5.1 Moments (all triggered by a tap on a paid feature, after the open week)

| # | Surface | Trigger | Presentation |
|---|---|---|---|
| P1 | **Video card** (feed, watch view) | Tapping a word beyond the 5 free glosses; tapping "translate line"; Say-it on a video | **No modal.** The free gloss still shows if any are left. Otherwise an inline one-line hint sits in the caption sheet ("Tap-to-learn is part of Okiri Plus"), and a **Plus card** is queued as the *next* feed card. The player is never covered, paused or blocked |
| P2 | Learning card (feed) | Opening a lesson, micro lesson or pack beyond the 2 free a day | Full-screen paywall, pushed from the learning card (not over a video) |
| P3 | Kiri | Opening Kiri, replying to a Kiri notification | Paywall in place of the chat screen |
| P4 | Talk and Text scene cards; Learn → Practice → Speak; journal | Tapping the card or tile | Paywall in place of the scene |
| P5 | Reviews | Opening the review queue | Paywall in place of the queue |
| P6 | Level check | A repeat level check in the same band | Paywall in place of the check |
| P7 | Article reader | "Make it yours" (personal rewrite) link under the shared level version | Paywall sheet over the reader (not a video) |
| P8 | Profile → Okiri Plus | Always available | Plans, current status, restore, offer code |
| P9 | Plus card (feed) | Queued by P1; the day-7 recap card | A feed card like any learning card; its button opens the paywall |

**Never:**
- at launch;
- on the first session;
- before or over a video;
- after an interruption.

The day-7 recap card is a learning card the learner scrolls to. Whether it counts as "tapping a
paid feature" is owner decision D13. It is off by default if the owner says no.

### 5.2 Copy principles

1. **Say what they get, in their native language.** The paywall copy is localized into the six
   native languages (`docs/native-language-plan.md`). Lead with the concrete: "Tap any word in any
   video", "Talk with Kiri for 4 minutes a day", "Lessons made from the words you keep tapping".
2. **Show the real price as StoreKit gives it** (`Product.displayPrice`, `Product.SubscriptionInfo`),
   never a hard-coded string. Annual shows the per-month equivalent second, never first.
3. **The trial line is complete:** "Free for 7 days, then $79.99 a year. Cancel anytime in Settings."
4. **No dark patterns:**
   - the close button is visible from frame one;
   - no fake urgency, timers or "people are buying now";
   - no pre-selected higher tier;
   - no confirm-shaming ("No, I don't want to learn").
5. **No "unlimited"** for voice or speaking. Allowances are stated as numbers.
6. **The free promise stays visible:** "The feed, videos and captions stay free forever." This is
   honest and follows the YouTube rule.
7. **Per-moment headline:** a paywall opened from Kiri leads with Kiri; one opened from a lesson
   leads with lessons (`PaywallPolicy.headline(for:)`).
8. **Restore, Redeem code, Terms and Privacy** are on every paywall.

### 5.3 Layout

The paywall is a custom SwiftUI view (`Views/PaywallView.swift`) built on `Product` data, not
`SubscriptionStoreView`. The reason is control over the per-moment headline and the A/B arms.
`SubscriptionStoreView` (iOS 17+, [I]) is the fallback if Review asks for the system UI.

Content:
- the moment's headline and three benefit lines;
- a plan picker: Annual (default, with the trial line if eligible) and Monthly;
- "More speaking time: Max" as a secondary link in storefront groups A and B;
- the Family line ("Learning with family? Family for up to 6");
- the main button;
- the disclosure block.

### 5.4 A/B hooks (FE-19)

FE-19 (`docs/feed-engine-build-plan.md`, "Experiments, remote config and holdout") provides:
- `experiments (id, arms jsonb, start, end)`;
- the config fetch;
- arm assignment by `hash(install_id, experiment) mod 100`.

`docs/placement-and-progress-measurement.md` adds stratified assignment at account creation.
**Paywall experiments assign by `user_id` at account creation**, because a purchase belongs to an
account. They are carried in the existing `arms` property that every v2 event may carry
(`Services/Telemetry.swift` `TelemetryCatalog.common`).

The remote config gets a `paywall` section, validated and clamped by the server like
`ranker_config`:

```json
{
  "paywall": {
    "version": 3,
    "enabled": true,
    "allOpen": false,
    "openWeekDays": 7,
    "storeKitTrialOnAnnual": true,
    "productSet": { "plus": ["<prefix>.plus.annual", "<prefix>.plus.monthly"],
                    "max": ["<prefix>.max.annual", "<prefix>.max.monthly"],
                    "family": ["<prefix>.family.annual"] },
    "defaultPeriod": "annual",
    "showMax": true,
    "showFamily": true,
    "freeLearningCardsPerDay": 2,
    "freeGlossesPerDay": 5,
    "recapCardOnDay7": false,
    "headlineVariant": "feature"
  }
}
```

| Experiment | Arms | Primary metric | Guard metric |
|---|---|---|---|
| `trial_shape` | A open week + StoreKit trial / B open week only / C StoreKit trial only | Paid at day 21 per account | D14 retention, refund rate |
| `plus_price` | $79.99 / $69.99 / $99.99 annual (separate products) | Revenue per account at day 45 | Trial-start rate |
| `free_taste` | 0 / 2 / 4 learning cards a day | Paid at day 21 | D7 and D30 retention of free users |
| `paywall_default` | annual first / monthly first | Revenue per paywall view | Refund rate |
| `headline` | feature / outcome ("Understand real videos") | Trial starts per paywall view | |

**Constraints:**
- `openWeekDays` is clamped to 5–10.
- `allOpen` and `enabled` are kill switches.
- Price arms run only after the launch, once there is enough traffic: about 1,000 paywall views per
  arm [I].

---

## 6. StoreKit 2 on the device

The deployment target is iOS 18.0 (`project.pbxproj`). Every StoreKit 2 API below is available on it.

### 6.1 Files

| File | What | Linux harness |
|---|---|---|
| `Models/Entitlement.swift` (new, pure) | `Plan` (free, openWeek, plus, max, family, lite, beta, owner), `EntitlementState` (plan, tier, status, expiresAt, willRenew, source, allowances), `PaidFeature` enum, `Allowances` | yes (`ios/tools/linuxbuild/engine-files.txt`) |
| `Services/EntitlementResolver.swift` (new, pure) | Merges the StoreKit-verified state, the server state and the local open-week clock into one `EntitlementState` | yes |
| `Services/FeatureGate.swift` (new, pure) | `decide(feature, state, context) → .allow / .allowWithin(remaining) / .hintOnVideo / .accountPrompt / .paywall(moment)`. The YouTube rule lives here: `context.isVideoSurface` never returns `.paywall` | yes |
| `Services/PaywallPolicy.swift` (new, pure) | Moments, headlines, open-week messages (day 5, day 7), remote-config clamps, arm reading | yes |
| `Services/StoreService.swift` (new, StoreKit) | Product loading, purchase, the `Transaction.updates` listener, `Transaction.currentEntitlements`, restore, the offer-code sheet, manage, refund | no (parse-check only) |
| `Services/EntitlementClient.swift` (new) | Calls the `entitlements` function (get, sync, startOpenWeek) through `ProxyClient` | yes, request building only |
| `Views/PaywallView.swift`, `Views/PlusCardView.swift`, `Views/SubscriptionSettingsView.swift` (new) | UI | no |
| `Okiri.storekit` (new) | StoreKit configuration file for Xcode testing | n/a |
| `OkiriApp.swift` | Start `StoreService.listen()` at launch | |
| `State/AppStore.swift` | Hold `entitlement: EntitlementState`; replace `feedEntitlement` (today `PoolFeedEntitlement.tier(isGuest: isGuest)`, `Services/PoolFeedService.swift` line ~486, "no purchase flow yet") with `entitlement.tier` | |
| `Services/PoolFeedService.swift`, `NewsRewriteClient.swift` | Pass the resolved tier (already parameterised) | |
| Paid entry points | `Views/FeedView.swift` `lookUp` (P1), the learning-card and lesson open paths (P2), `Services/TalkScreens.swift` and `ConverseService` callers (P3, P4), `Views/SpeakView.swift` and the speak engine entry (P4), `Views/RetentionView.swift` and `SwipeReviewView.swift` (P5), level check (P6), `readArticle` (P7) | each calls `FeatureGate.decide` |
| `Services/Tuning.swift` | Defaults for every `paywall` remote-config field and the allowance display | |
| `Services/Telemetry.swift` | New events (§10) | |

Other agents are editing `FeedView.swift`, `FeedCards.swift`, `AppStore.swift` and `Telemetry.swift`
now. MZ-8 lands after wave 4 merges, touching each with small, additive hunks.

### 6.2 Behaviour

- **Products.** `Product.products(for: productSet)` at launch and on paywall open, cached for 24
  hours. Intro eligibility comes from `product.subscription?.isEligibleForIntroOffer` [I: API name].
  Eligibility is per group: "Existing subscribers are not eligible for an introductory offer for any
  product within the same subscription group" [V] [Introductory offers](https://developer.apple.com/documentation/storekit/implementing-introductory-offers-in-your-app).
- **Purchase.**
  1. Call `product.purchase(options: [.appAccountToken(userUUID)])` [V: `appAccountToken(_:)` purchase option].
  2. On `.success(.verified(tx))`: unlock locally at once, post the JWS to `entitlements/sync`, then
     `await tx.finish()`.
  3. On `.pending` (Ask to Buy): show "Waiting for approval".
  4. On `.userCancelled`: do nothing.
- **The listener at launch.** `Task { for await update in Transaction.updates { … } }` starts in
  `OkiriApp.init`. It catches renewals, offer codes redeemed outside the app, Family Sharing grants
  and revocations. Apple: "set up a transaction observer at app launch so your app receives
  transactions that occur outside of your app, such as receiving a Family Sharing purchase" [V]
  [Family Sharing](https://developer.apple.com/documentation/storekit/supporting-family-sharing-in-your-app).
- **Device entitlement.**
  - Scan `Transaction.currentEntitlements` at launch and on foreground.
  - Only `.verified` results count.
  - The device decides UI unlocks from StoreKit plus the server row: the higher of the two wins for
    display, except that a server status of `revoked` wins (a refund).
  - Offline, the last server row and StoreKit's local verified state are used.
- **Restore.**
  - "Restore purchases" in Profile and on every paywall calls `AppStore.sync()`, then posts every
    current entitlement to `entitlements/sync` with `restore: true`.
  - Apple: "Calling sync() displays a system prompt that asks users to authenticate… Call this
    function only in response to an explicit user action" [V] [AppStore.sync()](https://developer.apple.com/documentation/storekit/appstore/sync()).
  - Reinstalls need no restore: "the app automatically has all transactions available to it upon
    initial launch" [V, same page].
- **Offer codes.**
  - The SwiftUI `.offerCodeRedemption(isPresented:)` modifier, from Profile and the paywall [V]
    [Supporting offer codes](https://developer.apple.com/documentation/storekit/supporting-offer-codes-in-your-app).
  - "Up to 10 active offers at a time, with a limit of 1,000,000 codes per app, per quarter" [V,
    same page].
  - Uses: the growth plan's referral ("a free extra week for both", `docs/growth-plan.md` §2.7),
    community and diaspora partners, creators, the launch waitlist.
- **Promotional and win-back offers** (after the launch, MZ-11).
  - Win-back offers for lapsed subscribers: Apple lists eligible ones in the renewal info's
    `eligibleWinBackOfferIds` [V].
  - Promotional offers for at-risk subscribers need a server signature from the In-App Purchase key.
  - Offer types are 1 introductory, 2 promotional, 3 offer code, 4 win-back, 5 retention [V]
    [offerType](https://developer.apple.com/documentation/appstoreserverapi/offertype).
- **Family Sharing.**
  - `product.isFamilyShareable` drives the Family line.
  - Family members receive their own transaction with `inAppOwnershipType = FAMILY_SHARED` [V].
  - The member's device posts it to `entitlements/sync` under the member's own account.
- **Manage and refund.** Profile → Okiri Plus has:
  - "Manage subscription" (`.manageSubscriptionsSheet`, [I] name);
  - "Request a refund" (`Transaction.beginRefundRequest(in:)`, [V] name on the consumption-information
    page);
  - "Update payment method", a link to `https://apps.apple.com/account/billing` [V] [Reducing
    involuntary churn](https://developer.apple.com/documentation/storekit/reducing-involuntary-subscriber-churn).
- **Billing issue.** When the server status is `grace` or `billing_retry`, a quiet Profile banner and
  one Today line say "There's a problem with your payment. Update it to keep Plus." The banner links
  to the billing URL. StoreKit's own billing-issue message (`Message.Reason.billingIssue`, [I]) is
  allowed to show.
- **The beta.** TestFlight purchases are sandbox and free [I]. With `paywall.allOpen = true`
  everyone is on the `beta` plan.

---

## 7. App Store Server Notifications v2 → Supabase

### 7.1 Who writes `user_entitlements` (the wave-2 open issue)

Today:
- `user_entitlements` (migration 0014 §7) is "written by the purchase flow (service role), never by
  the app".
- `entitlement_tier()` reads it.
- `SupabaseEntitlements.tierOf` (`_shared/originals_store.ts`) returns `free` on any error.
- `docs/backend-news-discover.md` open issue 4 says the purchase flow is "not built yet".

**Answer.**
- `user_entitlements` becomes a **derived** row with **one writer**: the SQL function
  `recompute_user_entitlement(p_user uuid)` (security definer, service role only).
- That function reads the three sources of truth and writes the row under a per-user advisory lock:
  - `store_subscriptions`: Apple's state per original transaction;
  - `entitlement_grants`: owner, promo, beta and open week;
  - the storefront group.
- Only three Edge Functions call it:

| Caller | When |
|---|---|
| `store-notifications` | Each verified notification that changes a subscription |
| `entitlements` | Device sync, restore and open-week start |
| `store-reconcile` | The daily job and on demand |

The owner stops editing `user_entitlements` by hand. They insert an `entitlement_grants` row
(`kind = 'owner'`) and call `recompute_user_entitlement`. The migration copies any existing
`source in ('owner','promo')` rows into grants first.

### 7.2 Data model (migration `00NN_store_entitlements.sql`)

`NN` is the next free number at build time. The repo ends at `0018_follows.sql`, which is not yet
committed. The migration is additive and not destructive.

```sql
-- Derived row: widen, keep tier/expires_at semantics so entitlement_tier() is unchanged.
alter table public.user_entitlements
  drop constraint if exists user_entitlements_source_check,
  add constraint user_entitlements_source_check
    check (source in ('store','owner','promo','beta','open_week')),
  add column if not exists plan text not null default 'free'
    check (plan in ('free','open_week','plus','max','family','lite','beta','owner')),
  add column if not exists status text not null default 'none'
    check (status in ('none','active','trial','grace','billing_retry','expired','revoked')),
  add column if not exists will_renew boolean,
  add column if not exists product_id text,
  add column if not exists original_transaction_id text,
  add column if not exists storefront text check (storefront is null or storefront ~ '^[A-Z]{3}$'),
  add column if not exists in_intro_offer boolean not null default false;

create table public.entitlement_grants (
  id          bigint generated always as identity primary key,
  user_id     uuid not null references auth.users(id) on delete cascade,
  kind        text not null check (kind in ('owner','promo','beta','open_week')),
  plan        text not null check (plan in ('open_week','plus','max','family','beta','owner')),
  starts_at   timestamptz not null default now(),
  ends_at     timestamptz,                       -- null = open-ended (owner, beta until switched off)
  note        text check (note is null or length(note) <= 200),
  created_at  timestamptz not null default now()
);
create index on public.entitlement_grants (user_id);

create table public.open_week_claims (
  app_transaction_id text primary key,           -- one open week per Apple Account
  user_id            uuid not null references auth.users(id) on delete cascade,
  claimed_at         timestamptz not null default now()
);
create unique index open_week_claims_user on public.open_week_claims (user_id);

create table public.store_subscriptions (
  original_transaction_id text primary key,
  user_id              uuid references auth.users(id) on delete set null,  -- null until bound
  app_account_token    uuid,
  product_id           text not null,
  group_id             text,
  environment          text not null check (environment in ('Sandbox','Production')),
  storefront           text,
  ownership            text check (ownership in ('PURCHASED','FAMILY_SHARED','ASSIGNED')),
  status               smallint,               -- Apple subscription status at last signedDate
  expires_at           timestamptz,
  grace_expires_at     timestamptz,
  auto_renew           boolean,
  auto_renew_product   text,
  in_billing_retry     boolean not null default false,
  expiration_intent    smallint,
  offer_type           smallint,
  offer_id             text,
  revoked_at           timestamptz,
  revocation_reason    smallint,
  price_milli          bigint,
  currency             text,
  last_signed_at       timestamptz not null,   -- newest Apple signedDate applied (ordering guard)
  updated_at           timestamptz not null default now()
);
create index on public.store_subscriptions (user_id);

create table public.store_notifications (
  notification_uuid        uuid primary key,   -- idempotency
  notification_type        text not null,
  subtype                  text,
  environment              text,
  original_transaction_id  text,
  signed_at                timestamptz not null,
  received_at              timestamptz not null default now(),
  outcome                  text not null check (outcome in ('applied','stale','ignored','unbound','error')),
  detail                   jsonb not null default '{}'::jsonb check (pg_column_size(detail) <= 8192)
);

create table public.revenue_events (
  id                       bigint generated always as identity primary key,
  occurred_at              timestamptz not null,
  user_id                  uuid references auth.users(id) on delete set null,
  original_transaction_id  text not null,
  transaction_id           text,
  kind                     text not null check (kind in (
    'trial_started','converted','renewed','resubscribed','upgraded','downgraded','crossgraded',
    'auto_renew_off','auto_renew_on','grace_started','billing_retry','recovered','expired',
    'refunded','refund_reversed','refund_declined','revoked','offer_redeemed','price_increase')),
  product_id               text,
  plan                     text,
  period                   text check (period in ('P1M','P1Y')),
  offer_type               smallint,
  storefront               text,
  currency                 text,
  price_milli              bigint,
  proceeds_usd_milli       bigint,     -- estimate: price × fx × (1 − commission), commission by year
  environment              text not null,
  unique (original_transaction_id, transaction_id, kind)
);
create index on public.revenue_events (occurred_at desc);

-- All new tables: RLS on, no anon/authenticated grants (service role only).
-- A learner may read their own user_entitlements row (existing policy).

create or replace function public.entitlement_plan(p_user_id uuid) returns text …  -- plan for allowances
create or replace function public.recompute_user_entitlement(p_user_id uuid) returns void …
```

**The derivation rule** in `recompute_user_entitlement`, mirrored by the pure TS
`deriveEntitlement()` and a shared fixture:
1. Candidates:
   - active grants (`starts_at <= now() < coalesce(ends_at, 'infinity')`);
   - bound `store_subscriptions` that are not revoked and have
     `expires_at > now() or (grace_expires_at > now())`.
2. **Ranking:** owner > beta > max > family > plus > lite > open_week. Ties go to the later expiry.
3. **Plan:**
   - `plus` with a storefront in the configured group C list → `lite`;
   - an owner grant can carry any plan.
4. **Status:**
   - `trial` while the transaction's offer is an introductory free trial;
   - `grace` while `grace_expires_at > now()`;
   - `billing_retry` once grace is over and `in_billing_retry` (no access);
   - otherwise `active`.
5. **Writes:** `tier = 'paid'` when any candidate grants access, else `free`. `expires_at` = the
   chosen candidate's access end (grace included).
6. **No candidate:** `tier = 'free'` and `plan = 'free'`. `status` is the most recent store state
   (`expired`, `revoked`, `billing_retry`) so the app can explain it.

### 7.3 `store-notifications` (new Edge Function)

`verify_jwt = false` in `config.toml`, like every function here. It authenticates by Apple's
signature.

1. **Body.** `{ "signedPayload": "<JWS>" }` [V] [responseBodyV2](https://developer.apple.com/documentation/appstoreservernotifications/responsebodyv2).
   Reject a body over 64 KB.
2. **Verify the outer JWS** (§7.5). On failure, return **401** and log. Apple retries 40x and 50x
   responses [V], which is harmless for forgeries.
3. **Decode** `notificationType`, `subtype`, `notificationUUID`, `signedDate`, and `data`
   (`bundleId`, `appAppleId`, `environment`, `signedTransactionInfo`, `signedRenewalInfo`, `status`)
   [V] [responseBodyV2DecodedPayload](https://developer.apple.com/documentation/appstoreservernotifications/responsebodyv2decodedpayload),
   [V] [data](https://developer.apple.com/documentation/appstoreservernotifications/data).
4. **Check the app:**
   - `bundleId` equals the `APPSTORE_BUNDLE_ID` secret;
   - in production, `appAppleId` equals `APPSTORE_APP_APPLE_ID`;
   - the environment is allowed by `CONFIG.store.environments`.

   A sandbox notification is applied only when `CONFIG.store.acceptSandbox` is set (beta), and is
   always tagged with its environment.
5. **Verify the nested JWS** `signedTransactionInfo` and `signedRenewalInfo` the same way.
6. **Idempotency.** `insert into store_notifications … on conflict (notification_uuid) do nothing`.
   If the row already existed, return 200. "Use this value to identify a duplicate notification" [V].
7. **Order guard.** Apply to `store_subscriptions` only if `signedDate > last_signed_at`. Otherwise
   mark the notification `stale` and return 200.
8. **Bind:**
   - `user_id` from `appAccountToken`, if it is a known `auth.users` id;
   - else keep the existing binding;
   - else leave it null and mark `unbound`. The device's next sync binds it (§8).
9. **Map the type to a state change and a revenue event** (table below), then call
   `recompute_user_entitlement(user_id)` if the row is bound.
10. **Respond 200.** Return 500 only for transient failures (DB down) so Apple retries: "it retries
    five times, at 1, 12, 24, 48, and 72 hours after the previous attempt", in production only [V]
    [Responding](https://developer.apple.com/documentation/appstoreservernotifications/responding-to-app-store-server-notifications).
    Sandbox is sent once [V].

**Mapping**, from Apple's tables [V] [notificationType](https://developer.apple.com/documentation/appstoreservernotifications/notificationtype):

| notificationType / subtype | Meaning (Apple) | Store row | Revenue event |
|---|---|---|---|
| `SUBSCRIBED` / `INITIAL_BUY` | First subscription in the group (also a family member gaining access) | active; offer fields | `trial_started` if `offerType = 1` and the discount type is free trial, else `converted` |
| `SUBSCRIBED` / `RESUBSCRIBE` | Resubscribes after expiry (also win-back or an offer) | active | `resubscribed` |
| `DID_RENEW` | Auto-renewed | active, new `expires_at` | `converted` if the previous transaction was an intro free trial, else `renewed` |
| `DID_RENEW` / `BILLING_RECOVERY` | "The billing retry successfully recovers the subscription" | active, retry off | `recovered` |
| `DID_CHANGE_RENEWAL_PREF` / `UPGRADE`, `DOWNGRADE`, none | Up/downgrade; none = reverting a downgrade | `auto_renew_product` | `upgraded` / `downgraded` |
| `DID_CHANGE_RENEWAL_STATUS` / `AUTO_RENEW_DISABLED`, `AUTO_RENEW_ENABLED` | Cancelled or re-enabled in Settings, or after an in-app refund request | `auto_renew` | `auto_renew_off` / `auto_renew_on` |
| `OFFER_REDEEMED` (± `UPGRADE`, `DOWNGRADE`) | Promotional offer or offer code on an active subscription | offer fields | `offer_redeemed` |
| `DID_FAIL_TO_RENEW` / `GRACE_PERIOD` | Enters billing retry with Billing Grace Period | grace, `grace_expires_at` from renewal info | `grace_started` |
| `DID_FAIL_TO_RENEW` (no subtype) | Enters billing retry without grace | `in_billing_retry` | `billing_retry` |
| `GRACE_PERIOD_EXPIRED` | Leaves grace, continues in billing retry | retry | `billing_retry` |
| `EXPIRED` / `VOLUNTARY`, `BILLING_RETRY`, `PRICE_INCREASE`, `PRODUCT_NOT_FOR_SALE` | Expired, with the reason | expired | `expired` |
| `REFUND` | Apple refunded the transaction | `revoked_at`, `revocation_reason` | `refunded` |
| `REFUND_REVERSED` | Refund reversed after a dispute | clear revocation | `refund_reversed` |
| `REFUND_DECLINED` | An in-app refund request was declined | none | `refund_declined` |
| `CONSUMPTION_REQUEST` | Apple asks for consumption info on a refund request | none | none (§11) |
| `REVOKE` | A family member loses access through Family Sharing | revoked for that member's original transaction | `revoked` |
| `PRICE_INCREASE` / `PENDING`, `ACCEPTED` | Price-increase consent | none | `price_increase` |
| `RENEWAL_EXTENDED`, `RENEWAL_EXTENSION` / `SUMMARY`, `FAILURE` | Developer-requested extension | new `expires_at` | none |
| `TEST` | Test notification | none | none (outcome `ignored`, logged) |
| Anything else (`ONE_TIME_CHARGE`, `UNCLAIM_SEATS`, `EXTERNAL_PURCHASE_TOKEN`, `RESCIND_CONSENT`, `METADATA_UPDATE`, …) | Not used by Okiri | none | none (`ignored`) |

### 7.4 `entitlements` (new Edge Function, user JWT)

| Op | Body | Does | Returns |
|---|---|---|---|
| `get` | none | Reads the caller's derived row | The entitlement (below) |
| `sync` | `{ transactions: [JWS…] (≤ 10), restore?: bool }` | Verifies each transaction (§7.5) and upserts `store_subscriptions` (order guard). Binding: if unbound, or bound to the caller, bind to the caller. If bound to another user, rebind **only** when `restore = true` **and** the transaction's `appAccountToken` is absent or equals the caller (D14: a restore moves the subscription to the account that restored it, and the old account is recomputed to free). Then recomputes | The entitlement |
| `startOpenWeek` | `{ appTransaction: JWS }` | Verifies the AppTransaction JWS (bundle, environment). Inserts `open_week_claims` (`on conflict do nothing`). If the claim belongs to another user or this user already had one: `409 already_used`. Otherwise inserts a grant (`open_week`, now → now + `openWeekDays`) and recomputes | The entitlement |

Response:

```json
{ "v": 1, "tier": "paid", "plan": "plus", "status": "trial", "expiresAt": "2026-12-22T10:00:00Z",
  "willRenew": true, "inIntroOffer": true, "storefront": "USA",
  "allowances": { "rewrites": 10, "voiceMinutes": 4, "premiumVoiceMinutes": 0, "journals": 0.6,
                  "pronunciation": 20, "webSearches": 3, "sceneTurns": 20 } }
```

Each op has a per-user rate limit (the existing `rateLimit`): `sync` 20 a minute and 200 a day;
`startOpenWeek` 3 a day.

### 7.5 Signature verification (`_shared/apple_jws.ts`, pure apart from WebCrypto)

**Steps:**
1. Split the compact JWS. The header `alg` must be `ES256`. Read `x5c` (3 DER certificates: leaf,
   intermediate, root).
2. **Pin the root.** The `x5c` root must byte-equal Apple Root CA – G3. Its DER is committed as a
   base64 constant in `_shared/apple_root_ca_g3.ts`, downloaded by the owner from the Apple PKI
   page (apple.com/certificateauthority, as the Apple library README instructs [V] [README](https://github.com/apple/app-store-server-library-node)).
3. Verify chain signatures (leaf by intermediate, intermediate by root) and validity windows at the
   payload's `signedDate`, which is what Apple's library does [I].
4. Check the Apple marker OIDs: leaf `1.2.840.113635.100.6.11.1`, intermediate
   `1.2.840.113635.100.6.2.1` [I, from Apple's server libraries].
5. Verify the ES256 signature over `header.payload` with the leaf's public key (WebCrypto
   `ECDSA P-256 SHA-256`, raw r‖s).
6. **Optional online check** (`CONFIG.store.onlineChecks`): OCSP for the leaf, as Apple's verifier
   does with `enableOnlineChecks` [V, README]. Off by default; failure never grants.

**Implementation choice (MZ-2):**
- First, spike `npm:@apple/app-store-server-library` in Deno for 2 hours. It "requires Node 22+" [V,
  README] and uses Node crypto [I]. If `SignedDataVerifier.verifyAndDecodeNotification` runs under
  Supabase's Deno, wrap it.
- Otherwise, implement the steps above with `npm:@peculiar/x509` for certificate parsing [I] plus
  WebCrypto.
- Either way, `apple_jws.ts` exposes `verifyAppleJws(jws, { roots, now, bundleId, environment }) →
  { ok, payload } | { ok: false, reason }` behind a port, so the unit tests inject a **test CA** that
  the fixtures are signed with.

**Secrets** (set by the owner):
- `APPSTORE_BUNDLE_ID`, `APPSTORE_APP_APPLE_ID`;
- for the App Store Server API: `APPSTORE_IAP_KEY_ID`, `APPSTORE_IAP_ISSUER_ID`,
  `APPSTORE_IAP_PRIVATE_KEY` (.p8). The key needs the Admin role in App Store Connect → Users and
  Access → Integrations → In-App Purchase [V, README].

### 7.6 `store-reconcile` (cron, daily, and on demand)

- **Missed notifications.** Call Get Notification History for the last 48 hours and feed each item
  through the same handler. "If you use version 2 notifications, you can recover missed
  notifications by calling Get Notification History" [V] [Responding](https://developer.apple.com/documentation/appstoreservernotifications/responding-to-app-store-server-notifications).
- **Drift.** For rows whose `expires_at` falls within ±24 hours, or which are in grace or retry,
  call Get All Subscription Statuses and apply.
- **Grant expiry.** Recompute every user whose grant ended since the last run (open weeks ending).
- **Auth.** The App Store Server API uses an ES256 JWT signed with the In-App Purchase key [I: the
  claims are `iss`, `iat`, `exp`, `aud = appstoreconnect-v1`, `bid`]. The function runs under the
  existing scheduler secret (`isScheduler`, `_shared/runtime.ts`) via pg_cron, like `ingest`.

### 7.7 App Store Connect setup (owner; MZ-0)

1. Paid Apps agreement, tax and banking. **Enrol in the Small Business Program before the first sale.**
2. Create the subscription group and products (§3.2) after the bundle id is final. Set the US
   base prices and the storefront groups (§12).
3. Introductory offers: a 1-week free trial on `plus.annual` and `max.annual`.
4. **Billing Grace Period on, 16 days** (D7). Options are "3, 16, or 28 days for monthly and longer
   subscriptions" [V] [Reducing involuntary churn](https://developer.apple.com/documentation/storekit/reducing-involuntary-subscriber-churn).
5. Family Sharing **on for `family.annual` only** (irreversible [V]).
6. App Store Server Notifications v2:
   - production URL `https://<project>.supabase.co/functions/v1/store-notifications`;
   - the same URL for sandbox;
   - TLS 1.2+ is required. If an allow-list is ever used, it is `17.0.0.0/8` [V] [Enabling](https://developer.apple.com/documentation/appstoreservernotifications/enabling-app-store-server-notifications).
7. Create the In-App Purchase key and add the secrets.
8. Send a test notification with Request a Test Notification [V, same page] and check that
   `store_notifications` logs a `TEST`.
9. Create sandbox testers.
10. The review notes describe the open week and the free feed.

---

## 8. Grace periods and billing retry

| State | Apple | Okiri access | What the learner sees |
|---|---|---|---|
| Grace (16 days) | `DID_FAIL_TO_RENEW` / `GRACE_PERIOD`; `gracePeriodExpiresDate` in the renewal info [V] | **Full paid access.** Apple: "ensure that you provide full service for the subscription throughout the grace period" [V] | Profile banner and one Today line: "Update your payment to keep Plus", linking to `apps.apple.com/account/billing` |
| Billing retry (after grace, up to 60 days in total) | `GRACE_PERIOD_EXPIRED`, `isInBillingRetryPeriod = true`. "The App Store attempts to collect payment for up to 60 days" [V] | **Free** (`status = billing_retry`). Progress, saved items and Kiri memory are kept | The same banner; paid taps show a "Payment problem" paywall variant whose main button is "Update payment", not "Subscribe" |
| Recovered | `DID_RENEW` / `BILLING_RECOVERY` | Paid again at once | Banner gone; a one-line "Welcome back" |
| Expired | `EXPIRED` / `BILLING_RETRY` | Free | Nothing pushy. A win-back offer after 7 days, if eligible (MZ-11) |

- A recovery within grace keeps the billing date. A recovery after grace "renew[s] on the recovery
  date, starting a new billing cycle" [V].
- The device never trusts local time for grace: `expiresAt` comes from the server row (grace
  included) or from StoreKit's renewal info.
- 10 minutes of clock-skew tolerance on the device only (`Tuning.entitlementClockSkewSeconds`).

---

## 9. Entitlement checks

### 9.1 On the device (UX only; the server enforces)

- **One gate:** `FeatureGate.decide(.tapToLearn, state, context)`, called at every paid entry
  point (§6.1).
- **Free-taste counters** (2 learning cards a day, 5 on-device glosses a day) live on the device,
  keyed by the learner's local day. They are cosmetic: nothing they unlock costs money on the
  server. Shared-library items and on-device Apple Translation cost nothing.
- **The feed request's `entitlement` claim** becomes `state.tier`. The server still serves only what
  it verifies: `effectiveTier` lets a claim lower the tier, never raise it
  (`_shared/entitlements.ts`).

### 9.2 On the server (authoritative)

- **Unchanged.**
  - `effectiveTier(claimed, verified)`, `personalRewriteAllowed`.
  - `CONFIG.entitlements.personalRewriteTiers = ["paid"]` (`_shared/config.ts`).
  - The `rewrite` and `lessons` functions' use of `SupabaseEntitlements.tierOf`.
  - `entitlement_tier()` returns `paid` for open week, StoreKit trial, grace, beta and owner, so
    the feed v2, rewrite and lesson contracts are unchanged.
- **New `EntitlementSource.planOf(userId)`.**
  - Calls `entitlement_plan()`.
  - Memory and Supabase implementations sit next to `MemoryEntitlements` and `SupabaseEntitlements`
    in `_shared/originals_memory.ts` and `_shared/originals_store.ts`.
  - Returns `free` on error, like `tierOf`. Never grant on an error.
- **Tier-aware allowances in the key proxies** (`_shared/proxy.ts`).
  - Today each service has one flat `limits` array (`CONFIG.proxy.llm.limits` and so on).
  - Add `CONFIG.allowances[plan][service]` and choose the limits by `planOf(userId)`.
  - The existing per-minute burst limits stay as abuse caps for every plan.
  - Free gets zero for `llm`, `tts`, `stt`, `gemini_live` and `speak-transcribe`. That is the
    server half of "Kiri, scenes, translations and speaking are paid".
- **A `purpose` field on llm-proxy.**
  - Values: `kiri`, `scene`, `gloss`, `translation`, `judge`, `lesson`, `tagging`.
  - Validated against an allow-list, so allowances can be counted per purpose (gloss versus Kiri)
    and costs can be attributed (`docs/costs-and-pricing.md` §4.1's cost log).
  - Callers that must send it: `ConverseService`, `TranslationService`, `LessonService`,
    `ScenariosService`, `ConceptTagger` and `TranscriptService`, which today call llm-proxy without a
    purpose.
- **Fail closed** stays (`rateLimit` returns 503 when the limiter fails).
- **Not gated:**
  - `youtube-proxy` and `transcript-proxy`: the free feed and typed search need them, under their
    existing caps;
  - the `feed` function;
  - placement.

---

## 10. Revenue analytics

### 10.1 Device events (events v2; added to `TelemetryEventName`, `TelemetryCatalog.properties` and `_shared/events_v2_catalog.ts`; fixture bump in `tests/fixtures/events_v2.json`)

Names follow `docs/growth-plan.md` §5 where it already named them.

| Event | Properties | When |
|---|---|---|
| `paid_feature_blocked` | `feature`, `moment`, `plan`, `surface` (`video`, `card`, `screen`) | `FeatureGate` returned a hint or a paywall |
| `paywall_viewed` | `moment`, `plan`, `introEligible`, `productSetVersion`, `storefront` | The paywall appeared (the growth plan's name) |
| `paywall_closed` | `moment`, `dwellMs` | Closed without buying |
| `purchase_started` | `productId`, `moment`, `introOffer` | The main button was tapped |
| `purchase_result` | `productId`, `result` (`success`, `pending`, `cancelled`, `failed`), `errorCode` | StoreKit result |
| `trial_started` | `kind` (`open_week`, `storekit`), `productId` | The growth plan's name; open week from `startOpenWeek`, StoreKit from `purchase_result` with an intro offer |
| `subscription_started` | `productId`, `period` | A device-side mirror for the dashboard only; truth is `revenue_events` |
| `restore_result` | `found`, `transferred` | After restore |
| `offer_code_opened` | `surface` | Redeem sheet opened |
| `billing_banner_shown` | `status` | Grace or retry banner |
| `open_week_message_shown` | `day` (5, 7) | Day-5 line, day-7 recap |

- `subscription_cancelled` is server-side only (`auto_renew_off`), because the device cannot see
  it reliably.
- Every event carries the existing `arms` and `targetLanguage`.
- No transaction ids, prices or receipts are sent from the device: `TelemetryCatalog.neverSent`
  gains `transactionId`, `originalTransactionId`, `receipt` and `jws`.

### 10.2 Server tables and views

- **`revenue_events`** (§7.2): one row per money event, written only by `store-notifications` and
  `store-reconcile`. It is idempotent on `(original_transaction_id, transaction_id, kind)`.
- **Proceeds estimate:** `price_milli` × a daily FX table (`fx_rates_usd`, refreshed by
  `store-reconcile` from a free FX source [I]) × (1 − commission). Commission is 15% in year one
  and 10% after, per the Small Business Program [V]. Taxes are included in many storefront prices
  [I], so the estimate is labelled an estimate. App Store Connect's financial reports stay the
  truth for accounting.
- **Views:**

| View | Purpose |
|---|---|
| `revenue_daily` | Gross, estimated proceeds and counts by kind, plan, storefront and environment |
| `trial_funnel_by_cohort` | Accounts by sign-up week: open-week start, StoreKit trial start, converted at day 21 and day 45, refunded; split by `language_selected`, install source and arm |
| `mrr_estimate` | Active paid subscriptions × monthly-equivalent price |
| `churn_monthly` | `auto_renew_off`, voluntary `expired` and billing `expired` |
| `refund_rate` | Refunds ÷ conversions, by storefront and plan |
| `paywall_conversion` | `paywall_viewed` → `purchase_result success`, by moment and arm |

These feed the marketing dashboard (`docs/marketing-automation-plan.md` §5.1 "Revenue" row and
§5.2 "trial-to-paid rate and revenue per install, by channel") through `user_id` joins to install
source and language. Account deletion deletes the user's events. `revenue_events` keeps the row
with `user_id` set null (`on delete set null`), because it is financial data.

---

## 11. Refund handling

- **Who refunds.** Apple decides refunds. Okiri offers "Request a refund" in Profile
  (`beginRefundRequest`) [V name] and never promises refunds itself.
- **On `REFUND`:**
  - mark the transaction revoked (`revoked_at`, `revocation_reason`);
  - recompute: access ends **at once** (the derived row goes free with `status = revoked`).
    Apple's Family Sharing guidance: "If the purchaser leaves the group, gets a refund, or stops
    sharing, the expectation is that the family's access to the product stops immediately" [V];
  - learner data is never deleted;
  - `revocationReason` 1 ("an actual or perceived issue within your app") versus 0 ("other
    reasons") is logged and charted [V] [revocationReason](https://developer.apple.com/documentation/appstoreserverapi/revocationreason).
  - A rise in reason 1 is a product alert in the Monday report.
- **On `REFUND_REVERSED`:** clear the revocation and recompute.
- **On `REVOKE`** (Family Sharing): revoke that member's original transaction only.
- **`CONSUMPTION_REQUEST`** (D8):
  - Apple: "If the customer provided consent, respond by calling this API… If not, don't respond…
    Respond within 12 hours" [V] [Send Consumption Information](https://developer.apple.com/documentation/appstoreserverapi/send-consumption-information).
  - The request has `customerConsented`, `deliveryStatus` and `sampleContentProvided` among its
    fields [V].
  - **Recommendation for launch:** do not collect consent and do not respond. This is the privacy
    default, and it is simple. Revisit if `refund_rate` passes 5%. If adopted later, consent is an
    explicit opt-in in Settings, and the answer sends `sampleContentProvided = true` (the open week)
    and the delivery status.
- **Abuse.**
  - Refunded Apple Accounts (`appTransactionId`) never get a second open week. The claim already
    exists.
  - Repeated refunds (≥ 2) on one account turn off the StoreKit trial arm for that account
    (`paywall.storeKitTrialOnAnnual = false` per user).

---

## 12. Regional pricing

### 12.1 Facts

- **Apple:** "175 storefronts", a base-storefront price with "comparable prices in the other 174
  storefronts", 800 price points by default (900 on request), and automatic equalisation unless
  custom prices are set [S] [Apple pricing news](https://developer.apple.com/news/?id=qzex35ch),
  [S] [Set a price](https://developer.apple.com/help/app-store-connect/manage-in-app-purchases/set-a-price-for-an-in-app-purchase/).
- **Currencies.** From Apple's "Financial report regions and currencies" [V] [page](https://developer.apple.com/help/app-store-connect/reference/financial-report-regions-and-currencies):
  - Nigeria (NGN), Tanzania (TZS), the Philippines (PHP), Egypt (EGP), South Africa (ZAR), India
    (INR), Indonesia (IDR), Brazil (BRL) and Vietnam (VND) have their own currency rows;
  - Kenya, Ghana, the DR Congo, the Republic of the Congo, Cameroon, Cape Verde, Senegal, Uganda and
    others are in **"Rest of World" (USD)**;
  - Jamaica, Trinidad and Tobago, the Dominican Republic and most of the Caribbean are in **"Latin
    America and the Caribbean" (USD)**;
  - **Haiti and Somalia do not appear** on that list. Their absence is [V]; that they therefore
    have no App Store storefront is [I]. Haitian Creole and Somali learners on iOS are therefore
    almost entirely diaspora (US, Canada, France, UK, Nordics).
- **A storefront follows the Apple Account's country.** A diaspora learner in the US pays the US
  price whatever language they learn. Changing a storefront needs a local payment method, so
  arbitrage is low [I].

### 12.2 Storefront groups (recommended)

| Group | Storefronts (examples) | Plus monthly / annual | Max | Family | Server plan | Rationale |
|---|---|---|---|---|---|---|
| **A: standard** | US, Canada, UK, Ireland, France, Belgium, Switzerland, Netherlands, Germany, Nordics, Australia, NZ, Japan, Korea, Gulf | $11.99 / $79.99 (Apple-equalised) | yes | $149.99 | plus | The diaspora hubs: Congolese in Belgium and France, Haitian in the US, Canada and France, Somali in the US, UK and Nordics, Jamaican in the UK, US and Canada, Cape Verdean in Portugal, the Netherlands and the US |
| **B: mid** | Brazil, Mexico, Colombia, Argentina, Chile, Poland, Portugal, Turkey, South Africa, Malaysia | about 62%: $7.99 / $49.99 | yes, about 70% | about 60% | plus | `docs/costs-and-pricing.md` §4.6 |
| **C: low (Lite)** | India, Indonesia, the Philippines, Vietnam, Egypt, Pakistan, Nigeria, Kenya, Ghana, the DR Congo, Cameroon, Senegal, Cape Verde, Uganda, Tanzania, and Jamaica and Trinidad [I: see below] | $2.99–3.99 / $19.99–24.99 | **no** | $39.99 | **lite** (from the transaction's storefront) | Lite allowances keep the typical cost about $1.13 a month (`docs/costs-and-pricing.md` §4.6) |

### 12.3 Affordability: diaspora versus home countries

The annual Plus price as a share of one month's gross national income per person. GNI figures are
[I] rough 2024–2025 World Bank orders of magnitude, to be checked before publishing.

| Where | Assumed GNI per person a year [I] | Annual price | Share of a month's income |
|---|---|---|---|
| US (diaspora) | about $80,000 | $79.99 | about 1.2% |
| France or Belgium (diaspora) | about $45,000–55,000 | €79.99-equivalent | about 2% |
| UK (Jamaican, Somali diaspora) | about $50,000 | £-equivalent | about 2% |
| Jamaica | about $6,500 | $79.99 standard → **$29.99** recommended | 15% → 5.5% |
| Nigeria | about $1,500–2,000 | $19.99-equivalent in NGN | about 12–16% |
| Kenya | about $2,100 | $19.99 | about 11% |
| DR Congo | about $650 | $19.99 | about 37% |

**Reading it:**
- The diaspora pays a normal app price comfortably. They are the target for Lingala, Haitian
  Creole, Twi, Somali, Patois and Cape Verdean Creole, per the owner's 8 December decision ("Most
  learners … will be English (and French) speakers learning them: diaspora, heritage and interested
  learners").
- In home countries, even $19.99 a year is a real cost. There the likely learners are people
  learning English, French, Spanish or Portuguese (all on the 49-language list).
- Android and a low-data mode are deferred by the owner, so group C is a reach and fairness choice
  more than a revenue line.

**Recommendations:**
1. **Jamaica, Trinidad and the Caribbean USD storefronts:** a dedicated price of $4.99 a month and
   $29.99 a year, with full Plus allowances (not Lite). Their incomes sit between groups B and C,
   and many learners there study Spanish or French. Owner decision D9.
2. **Group C prices sit at the cost floor of Lite** ($1.13 a month typical). Below $19.99 a year
   the typical user loses money.
3. **Diaspora affordability levers** (better than lowering group A prices):
   - **Family** ($149.99 for up to 6), for heritage households.
   - **Offer codes** for community partners: churches, cultural associations, Saturday heritage
     schools, student unions (§6.2). For example, "3 months free" codes in batches of 200 per
     partner, tracked by offer reference.
   - **Annual by default** ($6.67 a month).
   - **Monthly billing with a 12-month commitment**, if Apple offers it in Okiri's storefronts.
     Apple's transaction payload now has `billingPlanType` values `BILLED_UPFRONT` and `MONTHLY`,
     and `commitmentInfo` "for a monthly subscription with a 12-month commitment" [V]
     [JWSTransactionDecodedPayload](https://developer.apple.com/documentation/appstoreserverapi/jwstransactiondecodedpayload).
     That it is available to Okiri and in which storefronts is [I]: check in App Store Connect. It
     would let a diaspora family pay the annual price in monthly instalments. The server must store
     `billingPlanType` when present.
4. **Never price by target language.** Apple prices by storefront. Charging Lingala learners less
   would also be unfair to French learners in Kinshasa, and the reverse.

---

## 13. Tests

### 13.1 Backend (Deno, `backend/supabase/functions/tests/`, run by `deno task test`)

| File | Covers |
|---|---|
| `apple_jws_test.ts` | Valid chain from a test CA passes. Failures for: wrong root; missing or extra `x5c`; wrong leaf OID; wrong `alg`; tampered payload; tampered signature; expired leaf at `signedDate`; malformed base64; header `x5c` with 2 certificates; payload > 64 KB |
| `store_notifications_test.ts` | Every row of the §7.3 mapping table from signed fixtures, in order and out of order (the stale guard). Plus: duplicate `notificationUUID` → one apply; wrong `bundleId` → 401; sandbox notification with `acceptSandbox = false` → `ignored`; unbound transaction → `unbound`, then a later sync binds it; DB failure → 500 |
| `entitlement_derive_test.ts` | The shared fixture `fixtures/entitlements/cases.json`: owner beats store; grace keeps access; billing retry loses it; open week plus StoreKit trial; `plus` in a group C storefront → `lite`; refund → `revoked`; family member; expired grant; two subscriptions → highest rank; ties to the later expiry |
| `entitlements_api_test.ts` | `sync` binding and the restore-transfer rule (D14); `startOpenWeek` once per Apple Account and once per user (409); a claim can never raise the tier (`effectiveTier` still holds); rate limits |
| `allowances_test.ts` | `rateLimit` chooses limits by plan; free → 403 `not_entitled` on llm, tts, stt and gemini-live; open week, Plus, Max and Lite numbers; `purpose` allow-list; plan lookup error → free |
| `revenue_events_test.ts` | Each mapping writes exactly one revenue event; idempotent; proceeds estimate at 15% in year one and 10% after |
| `level_versions_test.ts`, `lesson_library_test.ts` (existing) | Still pass with tiers derived from grants |
| SQL parity (`supabase test db`, pgTAP, when a local stack is available) | `recompute_user_entitlement` matches `fixtures/entitlements/cases.json` |

### 13.2 Device (`ios/OkiriTests/`; the pure files also run in the Linux harness)

| File | Covers |
|---|---|
| `EntitlementResolverTests.swift` | Merge rules; a revoked server row beats StoreKit; offline uses the last row; clock skew; the same `cases.json` copied to `OkiriTests/Fixtures/` with a `MANIFEST.json` hash check (the existing FE-0 mechanism) |
| `FeatureGateTests.swift` | **The YouTube rule:** no `.paywall` on any video surface for any feature or plan (property test over all combinations). Guest → `.accountPrompt`; free → hint or paywall per §5.1; free-taste counters; open week → allow; `billing_retry` → the payment variant |
| `PaywallPolicyTests.swift` | Headline per moment; day-5 and day-7 messages exactly once; remote-config clamps (`openWeekDays` 5–10, unknown fields ignored); arm reading from `arms` |
| `TelemetryTests.swift` (existing) | New events in the catalog; `neverSent` includes transaction ids |
| `StoreServiceTests.swift` (Xcode only, `SKTestSession` with `Okiri.storekit`) | Purchase with `appAccountToken`; intro eligibility; Ask to Buy pending; renewal through `Transaction.updates`; refund revocation; restore |

### 13.3 End-to-end (sandbox, before the public launch)

1. A new sandbox Apple Account starts the open week, then the StoreKit trial on Plus annual. Check
   `revenue_events.trial_started` and the `user_entitlements` plan `plus`, status `trial`.
2. Accelerated sandbox renewals convert the trial: `converted`.
3. Cancel in Settings: `auto_renew_off`; access holds until expiry, then `expired` and free.
4. Billing failure: grace for 16 days with full access, then retry and free, then recovery.
5. Refund from the in-app sheet (sandbox refund approval): access ends; `refunded`.
6. Restore on a second device signed into another Okiri account transfers the subscription.
7. Offer code redeemed in the App Store app with Okiri closed: the next launch unlocks.
8. Family: a member device unlocks; the purchaser stops sharing → `REVOKE` → the member is free.
9. Kill `store-notifications` for 2 hours: `store-reconcile` recovers through Notification History.

### 13.4 Acceptance criteria

- **AC1.** No code path presents a paywall over or before a video, and none pauses playback.
  Proven by the `FeatureGateTests` property test and a manual check of P1.
- **AC2.** `user_entitlements` has exactly one writer. A grep shows `recompute_user_entitlement` as
  the only SQL that writes it; RLS and grants still forbid the app.
- **AC3.** Every Apple notification type in §7.3 has a fixture and a test. Unknown types return 200
  with `ignored`.
- **AC4.** A forged `signedPayload` (valid JSON, self-signed chain) is rejected with 401 and changes
  nothing.
- **AC5.** A free learner calling llm-proxy, tts-proxy or stt-proxy directly with a valid JWT gets
  403 `not_entitled`. A Plus learner over an allowance gets 429 with `retry-after`.
- **AC6.** Sandbox end-to-end steps 1–9 pass, and `trial_funnel_by_cohort` shows the test accounts
  correctly.
- **AC7.** `paywall.allOpen = true` makes every signed-in learner `beta` within one config refresh,
  and `false` restores real state with no data loss.
- **AC8.** Paywall copy exists in all six native languages. It shows StoreKit's `displayPrice` and
  the complete trial line.

---

## 14. Owner decisions

| # | Decision | Recommendation |
|---|---|---|
| D1 | **Trial shape** | **The open week (7 days, no card, from account creation), then a StoreKit 7-day free trial on annual plans at the first paywall.** About 14 days, matching "about two weeks". Arms B and C run as an experiment after the launch |
| D2 | **US prices** | Keep `docs/costs-and-pricing.md`: Plus $11.99 / $79.99; Max $24.99 / $149.99. Test $69.99 and $99.99 annual after the launch |
| D3 | **Family plan** | **Launch it** at $149.99 a year (Plus level, up to 6), for heritage and diaspora households. This changes the costs doc's "defer". Family Sharing is on only for this product, and that is irreversible |
| D4 | **The free learning taste** | **2 shared-library learning cards a day and 5 on-device glosses a day**, with no AI cost. The alternative is zero (strict reading of the owner's list). Tested as `free_taste` |
| D5 | **Account required** for the open week and purchases | **Yes** (Sign in with Apple, one tap). Every paid feature is server-side and already needs a session |
| D6 | **The beta this week** | **All open** (`paywall.allOpen = true`, a `beta` grant). StoreKit is tested in the sandbox by about 10 testers in a `paywallEnabled` cohort. Real charging starts at the public launch |
| D7 | **Billing Grace Period** | **On, 16 days** |
| D8 | **Refund consumption information** | **Don't collect consent; don't respond** at launch. Revisit if refunds pass 5% |
| D9 | **Regional groups** | Approve groups A, B and C (§12.2), Lite allowances by storefront, Caribbean at $4.99 / $29.99 with full Plus, and no Max in group C |
| D10 | **Build or buy** (native StoreKit 2 + ASSN versus RevenueCat) | **Native.** It is iOS-only, `user_entitlements` already exists, there is "no new vendor" precedent (measurement on Supabase), and no revenue share. RevenueCat would save about 5 days but adds a vendor holding purchase data |
| D11 | **Bundle id and product prefix** | Fix the final bundle id (today `app.rork.apgxcsnbqfp5hbx27xamf`) and the `app.okiri.*` product ids **before** creating any product |
| D12 | **Paywall language** | The learner's native language (the six native languages). Target-language flourishes only in headlines |
| D13 | **The day-7 recap card** with "Keep everything" | **Yes**, as a learning card the learner scrolls to, never over a video. If the owner reads "paywall only on tapping a paid feature" strictly, turn it off (`recapCardOnDay7 = false`) |
| D14 | **Restore across Okiri accounts** | **The subscription moves to the account that restores it**, and the other account goes free. It never covers two accounts at once |
| D15 | **Level checks** | As `docs/placement-and-progress-measurement.md` decided: placement and the first check per band are free, repeats are paid |
| D16 | **Promotional and win-back offers** | After the launch (MZ-11). Offer codes for partners and referrals at the launch |

---

## 15. Engine-wave packages

The order respects `docs/beta-plan.md`:
- wave 4 (now) takes what the beta needs;
- wave 5 (beta readiness, with FE-19 remote config) takes the rest of the server and the paywall
  UI;
- after the beta, the launch-only parts.

Every package follows the repo rules:
- pure logic is tested on Linux;
- backend tests are Deno;
- nothing is deployed without the owner;
- the migration is shown before it is applied.

| Package | Wave | Size | Contents | Depends on | Acceptance |
|---|---|---|---|---|---|
| **MZ-0** App Store Connect setup (owner checklist, §7.7) | now (owner) | S, owner hours | Agreements, Small Business Program, group and products after D11, intro offers, grace on, Family Sharing on Family, ASSN v2 URL, IAP key and secrets, sandbox testers | D11 | A `TEST` notification is logged |
| **MZ-1** Data model and derivation | 4 | M, 2 d | Migration `00NN_store_entitlements.sql` (§7.2) with `recompute_user_entitlement`, `entitlement_plan`, a beta-grant helper and the copy of owner/promo rows; `_shared/entitlement_derive.ts` (pure); `store_ports.ts`, `store_memory.ts`, `store_supabase.ts`; `fixtures/entitlements/cases.json`; `entitlement_derive_test.ts` | none | AC2; derive tests green; `level_versions` and `lesson_library` tests unchanged |
| **MZ-2** Apple JWS verifier | 4 | M, 1.5–2 d | 2-hour spike on `npm:@apple/app-store-server-library` in Deno; `_shared/apple_jws.ts`, `_shared/apple_root_ca_g3.ts`, a test-CA fixture generator script (`tests/support/sign_store_fixture.ts`); `apple_jws_test.ts` | none | AC4 |
| **MZ-3** `store-notifications` | 5 | M, 2 d | The function, `_shared/store_events.ts` (pure mapping), `CONFIG.store`, `config.toml` entry, `deno.json` check list, signed fixtures for every §7.3 row, `store_notifications_test.ts`, `revenue_events_test.ts` | MZ-1, MZ-2 | AC3; idempotency and order tests |
| **MZ-4** `entitlements` function | 4 (`get` and the beta grant), 5 (`sync`, `startOpenWeek`) | M, 1.5 d | The function with `get`, `sync` and `startOpenWeek`; the restore-transfer rule; rate limits; `entitlements_api_test.ts` | MZ-1 (`get`), MZ-2 (`sync`) | D14 and open-week tests; `get` live for the beta |
| **MZ-5** `store-reconcile` and the App Store Server API client | 5 | S–M, 1.5 d | `_shared/appstore_api.ts` (ES256 JWT), Notification History, All Subscription Statuses, grant-expiry recompute, the FX table, a pg_cron schedule (with the migration or the next one) | MZ-3 | End-to-end step 9 |
| **MZ-6** Tier-aware allowances | 5 | M, 2 d | `CONFIG.allowances`, `planOf()` on `EntitlementSource`, `rateLimit` by plan, the llm-proxy `purpose` field and allow-list, device callers sending `purpose`, `allowances_test.ts` | MZ-1 | AC5. Coordinate with whoever owns `proxy.ts`; the security-audit findings (`docs/security-audit-2026-12-08.md`) land first |
| **MZ-7** Device pure layer | 4 | M, 2 d | `Models/Entitlement.swift`, `EntitlementResolver.swift`, `FeatureGate.swift`, `PaywallPolicy.swift`, `EntitlementClient.swift` (`get` only in wave 4), the `Tuning` defaults, `AppStore.entitlement` replacing `feedEntitlement`, the Linux `engine-files.txt` entries, and the three test files | MZ-4 `get` | AC1 property test; the beta build shows `beta` |
| **MZ-8** StoreKit, paywall UI and gates | 5 | L, 4–5 d | `StoreService.swift`, `PaywallView`, `PlusCardView`, `SubscriptionSettingsView`, `Okiri.storekit`, the listener in `OkiriApp`, gates at every entry point (§6.1), billing banner, offer-code, manage and refund sheets, the copy in six native languages | MZ-7, MZ-4 `sync`, MZ-0 products | AC6 (with MZ-3, MZ-5), AC8; a Rork build on a phone |
| **MZ-9** Revenue analytics | 5 | M, 2 d | Events (§10.1) on both sides plus the fixture bump; views (§10.2) in a migration; the dashboard panels in the growth dashboard | MZ-3, FE-3 dashboard | The views return the sandbox cohort correctly |
| **MZ-10** Remote config and experiments | 5 (after FE-19) | S, 1 d | The `paywall` config section (validate and clamp on both sides), user-level assignment at account creation, the five experiments of §5.4 defined but off | FE-19, MZ-8 | AC7; arms in events |
| **MZ-11** Offers after the launch | after the launch | S–M, 1.5 d | Win-back (from `eligibleWinBackOfferIds`), promotional offers with server signing (`offer-sign` function), the referral offer-code flow with the growth plan's invite links | MZ-8, MZ-5 | Sandbox redemptions logged as `offer_redeemed` |

**Total:** about 20 engineering days plus the owner's MZ-0.

**Critical path to charging:** MZ-0 → MZ-1 → MZ-2 → MZ-3 → MZ-8 → end-to-end tests, about 11 days.
The **beta this week** needs only:
- MZ-1;
- MZ-4 `get`;
- MZ-7, with all-open grants;

about 5 days, which can run in parallel in wave 4.

**Conflicts to watch.** These files are being edited by other agents now:
- `_shared/config.ts`, `_shared/proxy.ts`, `Telemetry.swift`, `AppStore.swift`, `FeedView.swift`,
  `FeedCards.swift`. Each MZ package adds new files first and keeps its hunks in shared files small.
- `events_v2.json`: fixture version bumps are serialised through the FE-0 manifest.
