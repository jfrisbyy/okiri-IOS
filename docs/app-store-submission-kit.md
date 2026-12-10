# App Store submission and legal kit

Prepared 8 December 2026 for the live beta this week and the public launch after it (49 target
languages, six interface languages). This is a spec: no code was changed. It becomes an
engine-wave package (wave 5, "beta readiness", in `docs/beta-plan.md`), and parts of it are
needed before the first external TestFlight build.

> **Revision, 9 Dec 2026 (24-hour push, store session). These override the rest of this kit where they differ:**
> - **Okiri is 18+.** Owner rule (`docs/launch-handoff.md` §3): under-18s use Okiri Kids. The 13+ recommendation in §0,
>   §3.2, §3.4 and §11 row 3 is withdrawn. Rate 18+ (questionnaire override), Terms and policy say 18+, and the app
>   states "Okiri is for adults 18 and over" on every way into an account (`LegalLinks.ageStatement`).
> - **The v1 build launches all-open** (no StoreKit products, `Tuning.paywallAllOpen`). The metadata, description and
>   review notes make no subscription, trial or price claims until a paywall ships.
> - **Demo path: guest mode plus Sign in with Apple** (no email login exists; D7 unanswered, so the default holds). The
>   "Continue with email" and `review@okiri.app` plan in §6 and §10.1 is parked unless the owner picks a review login.
> - **Metadata names only languages whose readiness flag is on** (today: French). The Lingala/Swahili titles in §2.2
>   are parked until those languages pass the gate.
> - **The v1 submission sheet** (final metadata, age answers, review notes, URLs, screenshots) is
>   `docs/launch-kit/okiri-18-submission.md`; the checklist is `docs/launch-kit/submission-checklist.md`.

**Companion files:**
- `docs/legal/privacy-policy-draft.md`;
- `docs/legal/terms-draft.md`.

Both are DRAFTS, not legal advice, with placeholders for the legal entity.

**Tags.**
- **[V]** means read today (8 December 2026) on the page whose URL is given.
- **[I]** means inferred, from memory, or not confirmed on a primary page today. Check it before
  relying on it.
- Code facts carry their file path and were read in the repo today.

---

## 0. Summary: what blocks what

| # | Item | State in the code today | Blocks |
|---|---|---|---|
| 1 | **Account deletion in the app** | **Missing.** No delete function, no UI (`docs/ux-review.md` UX-11). `events.user_id` is `on delete set null`, so deleting the auth user would leave the events behind, keyed by install id (`backend/migrations/0004_measurement_events.sql:25`) | App Review (5.1.1(v)) [V]. External TestFlight is safer with it in |
| 2 | **Consent before sending personal data to third-party AI** | **Missing.** Kiri, scenes, the journal and speech send text and audio to OpenRouter and ElevenLabs through the proxies. There is no disclosure or consent screen | App Review (5.1.2(i): "obtain explicit permission") [V] |
| 3 | **Privacy policy and terms links,** in the app and in App Store Connect | **Missing.** Profile has no legal, support or version links (`docs/ux-review.md` §Profile) | External TestFlight, App Review, YouTube III.A [V] |
| 4 | **The YouTube player** sends `origin=https://www.youtube.com` and a spoofed Safari user agent; Okiri overlays its controls on the player | `ios/Okiri/Views/YouTubeEmbedView.swift:89-111` | YouTube compliance audit (RMF: Referer must be the app's identifier; no overlays in front of the player) [V] |
| 5 | **Privacy manifest** (`PrivacyInfo.xcprivacy`) | **Missing.** The app uses UserDefaults (11 files) and file timestamps (`ElevenLabsTTS.swift:98-117`), both "required reason" APIs [I] | Upload validation for new apps [I] |
| 6 | **Microphone purpose string** names French only | `project.pbxproj:415,452`: "…practise speaking French…" | Review risk (2.3 accuracy), wrong for 49 languages |
| 7 | **Bundle ID** is Rork's generated `app.rork.apgxcsnbqfp5hbx27xamf` | `project.pbxproj:427` | The App Store record. It **cannot be changed after the first upload** [I]. Decide before creating the record |
| 8 | **A demo path for App Review** | Every AI feature needs a signed-in session (`_shared/proxy.ts:70-75`). Sign-in is Apple or Google only | App Review 2.1 [V] |
| 9 | **Made-for-kids videos** are not excluded from the pool | `_shared/youtube.ts:182,217` stores `made_for_kids` but `admit()` doesn't reject it | YouTube III.E.4.j [V]; age-rating consistency |
| 10 | **Sign in with Apple token revocation** at deletion | Missing | 5.1.1(v) support page [V] |

**Already in good shape:**
- Sign in with Apple is offered next to Google (`WelcomeView.swift:165`), so 4.8 is met.
- There are no ad or analytics SDKs: Supabase is the only package (`project.pbxproj:604`), and
  there is no ATT, IDFA or AdSupport. So "Data Used to Track You" is **none**.
- No third-party API key ships in the app (`Config.swift`); all calls go through the JWT proxies.
- Telemetry has a strict property allowlist: search text and known words never leave the device
  (`Telemetry.swift:237-240`).
- YouTube metadata is refreshed or deleted every 30 days (`functions/refresh`).
- SafeSearch is strict (`_shared/config.ts:115`), and age-restricted videos are rejected
  (`_shared/youtube.ts:130`).
- `ITSAppUsesNonExemptEncryption = NO` is set.

**Recommendations, in one line each:**
- **Age rating:** ~~13+~~ **18+ (revised 9 Dec, owner rule)**, Terms minimum age 18, no Kids category
  (Okiri Kids is a separate app), and the Declared Age Range signal used where the OS provides it.
- **Privacy label:** collected and linked: contact info, user content (audio, other), usage data,
  identifiers, purchases and (later) diagnostics. Not linked: search history. Tracking: none.
- **Account deletion:** a `delete-account` Edge Function plus a `delete_user_data()` SQL function
  that removes every user-linked row, including the events by user id and install id. It also
  revokes the Apple token, calls the speech worker and then hard-deletes `auth.users`.
- **Demo:** ~~add a visible "Continue with email" sign-in~~ **(revised 9 Dec)** guest mode plus the
  reviewer's own Sign in with Apple; see `docs/launch-kit/okiri-18-submission.md` §5.

---

## 1. TestFlight setup checklist

Builds come from Rork (`docs/beta-plan.md`, release flow). Steps marked **owner** need the
Apple account. The rest are drafted here or built in wave 5.

### 1.1 Account and agreements (owner, once)

1. **Apple Developer Program enrolment.**
   - Enrol as an **organisation**, so the seller name on the store is the company rather than
     a person. This needs a D-U-N-S number, which can take days [I].
   - As an **individual**, the owner's legal name is shown as the seller [I].
   - Decide now; see Owner decision 1.
2. **App Store Connect → Business:**
   - sign the **Paid Apps agreement** (needed for in-app purchases, including sandbox testing of
     the trial [I]);
   - fill in tax forms and banking.
3. **Small Business Program:** enrol before the first sale; 15% commission [V, per
   `docs/costs-and-pricing.md` §4.3].
4. **EU trader status** (Digital Services Act): App Store Connect asks whether you are a
   trader. A paid subscription app is a trader. The address, phone and email you give are
   **shown publicly on the EU product page** [I]. Use a business address and phone, not a home
   address.
5. **Users and Access:** add testers who are team members (the Developer or Marketing role is
   enough for internal TestFlight) [I].

### 1.2 Identifiers and capabilities (owner, once)

6. **App ID / bundle ID.** Decide whether to keep `app.rork.apgxcsnbqfp5hbx27xamf` or register
   e.g. `app.okiri.ios` (Owner decision 2). Check that Rork can sign and upload with a custom
   bundle ID before choosing [I].
7. **Capabilities on the App ID:**
   - **Sign in with Apple**. The entitlement `com.apple.developer.applesignin = Default` is
     already in `ios/Okiri/Okiri.entitlements`.
   - **In-App Purchase**, on by default [I].
   - **Push Notifications**, when the retention spec lands.
8. **Sign in with Apple key:**
   - Create a key with SIWA enabled and keep the `.p8` file.
   - Needed by Supabase's Apple provider config, and by the token revocation in §5 (secrets
     `APPLE_TEAM_ID`, `APPLE_KEY_ID`, `APPLE_PRIVATE_KEY`, `APPLE_CLIENT_ID`).
9. **SIWA server-to-server notification endpoint:**
   - Register `https://<project>.supabase.co/functions/v1/apple-notifications`.
   - Required for developers in the Republic of Korea, and recommended everywhere [V,
     developer.apple.com/support/offering-account-deletion-in-your-app].
10. **Private email relay:**
    - Register the sending domain (e.g. `okiri.app`) under "Sign in with Apple for Email
      Communication", or mail to `@privaterelay.appleid.com` addresses is dropped [I].
    - Needed by the lifecycle email in the retention spec.

### 1.3 The app record (owner, once; text drafted in §2)

11. **New App:**
    - platform iOS;
    - name "Okiri" plus the storefront name in §2 (the name must be unique on the store; reserve
      it now);
    - primary language English (U.S.);
    - the bundle ID;
    - SKU `OKIRI-IOS-001`.
12. **App Information:**
    - category **Education** (primary), **Reference** or **Entertainment** (secondary; see §2.4);
    - content rights: "Yes, it contains third-party content", with the rights described (YouTube
      embeds, news summaries; see §7);
    - the age rating (§3).
13. **App Privacy:** privacy policy URL (`https://okiri.app/privacy`) and the label answers in §4.
14. **Pricing and availability:**
    - Free with in-app purchases, per `docs/monetization-spec.md`.
    - **Remove China mainland**: generative-AI chat services there need a government filing and
      licence [I].
    - Keep every other storefront (Owner decision 7).
15. **iPad:** `TARGETED_DEVICE_FAMILY = "1,2"`, so iPad screenshots (13-inch) are required for
    review [I]. Either supply them, or set the family to iPhone only before the first upload
    (Owner decision 8).

### 1.4 Internal testing (no review)

16. **Upload:** the first build from Rork shows "Missing Compliance" unless
    `ITSAppUsesNonExemptEncryption` is set. It **is** set to NO, so the build is ready at once
    [I].
17. **Internal group "Okiri team":**
    - up to 100 App Store Connect users [I];
    - builds are available immediately, with no Beta App Review [I];
    - turn on automatic distribution.
18. **Builds expire after 90 days** [I]. Rork's cadence (several builds a week) keeps this moot.

### 1.5 External testing (Beta App Review)

19. **Test Information (required before the first external build):**
    - beta app description;
    - feedback email (`beta@okiri.app`);
    - marketing URL;
    - **privacy policy URL**;
    - contact first and last name, phone and email;
    - **sign-in information** (the demo account in §10);
    - "What to Test" per build.

    Text for each is in §10.3. [I] for the exact field list; it is shown on the External Testing
    page.
20. **Groups:**
    - "Diaspora beta: Lingala / Swahili / Haitian Creole";
    - "French and Spanish beta";
    - "Friends and family".

    Each group gets a **public link** with a tester cap, which `docs/beta-ops-spec.md` uses for
    recruitment per language.
21. **Beta App Review:**
    - The **first build of each version number** is reviewed, usually within a day [I].
    - Later builds of the same version are usually not reviewed again [I].
    - Beta review applies the App Review Guidelines in a lighter form [I]. Items 1–3 of §0 are
      the likely rejection reasons, and item 8 is needed for the reviewer to get in.
22. **Minimum for the external beta:**
    - privacy and terms links in the app and in ASC;
    - the AI disclosure and consent sheet (§4.6);
    - the demo account;
    - account deletion. Strictly it is needed for App Store review, but it is cheap, and it
      protects beta testers who ask for it.
23. **In-app purchases in TestFlight:** they run in the sandbox and **are not charged** [I]. The
    trial and paywall can be tested end to end. Say so in "What to Test".

### 1.6 Before App Store submission (public launch)

24. Screenshots per localisation: 6.9-inch iPhone, plus 13-inch iPad if iPad is kept [I]. The
    marketing pipeline produces them (`docs/marketing-automation-plan.md` §7 step 2).
25. Optional app preview video (15–30 s) [I].
26. The **subscription group** and products with localised display names and the review
    screenshot of the paywall. See `docs/monetization-spec.md`.
27. Fill in the age rating, privacy label, review notes (§10), support URL and copyright line.
28. Phased release on, for 7 days [I].

---

## 2. App Store Connect metadata per storefront

### 2.1 How this lines up with the ASO plan

Coordinated with `docs/growth-plan.md` §2.1 and `docs/marketing-automation-plan.md` §7 step 2:
- **Lingala is near-empty and Haitian Creole is lightly contested,** so the English listing names
  them in the title and subtitle. French and Spanish are too contested to win by ASO, so they
  sit in the subtitle or keywords and are not the title.
- **Limits:** name 30 characters, subtitle 30, keywords 100, promotional text 170, description
  4,000 [I; App Store Connect enforces them on entry].
- Apple indexes the name, subtitle and keywords, but **not the description** [I].
- Don't repeat in keywords any word that is already in the name or subtitle. Use commas with no
  spaces, and singular forms [I].
- **Cross-localisation:** the US storefront also indexes the **Spanish (Mexico)** localisation
  [I, a widely reported ASO rule; confirm with the keyword tool]. es-MX therefore carries extra
  US-relevant keywords as well as Spanish-speaking terms.
- **"Haitian Creole" in the listing only once it is live,** per the growth plan. Until then, the
  en-US subtitle uses the fallback below.
- Each storefront gets one custom product page per featured language, linked from the
  per-language social accounts (`okiri.app/go/<account>` → `ct=<account>`).

### 2.2 Draft metadata (character counts checked)

| Localisation | Name (≤30) | Subtitle (≤30) | Keywords (≤100) |
|---|---|---|---|
| **English (U.S.)** | `Okiri: Learn Lingala & Swahili` (30) | `Haitian Creole, French & more` (29). Until Haitian Creole is live: `Learn French & Spanish by video` | `kiswahili,kreyol,haiti,congo,africa,diaspora,heritage,spanish,speak,tutor,ai,video,vocabulary,yoruba` (100) |
| English (U.K.) | `Okiri: Language Learning Feed` (29) | `Learn Swahili, French, Spanish` (30) | `lingala,kiswahili,creole,kreyol,africa,congo,diaspora,heritage,speak,tutor,ai,video,vocab,german` (96) |
| Spanish (Mexico), also indexed in the US [I] | `Okiri: Aprende idiomas` (22) | `Suajili, lingala, francés y +` (29) | `swahili,criollo,haitiano,kreyol,africa,congo,ingles,frances,hablar,tutor,ia,videos,vocabulario` (94) |
| Spanish (Spain) | `Okiri: Aprende idiomas` (22) | `Inglés, francés, suajili y más` (30) | `swahili,lingala,criollo,haitiano,africa,hablar,tutor,ia,videos,vocabulario,aleman,italiano` (90) |
| French (France) | `Okiri : apprendre le lingala` (28) | `Swahili, créole haïtien & plus` (30) | `kiswahili,kreyol,congo,afrique,diaspora,anglais,espagnol,parler,tuteur,ia,vidéos,vocabulaire` (92) |
| French (Canada) | `Okiri : langues en vidéo` (24) | `Lingala, swahili et créole` (26) | `kreyol,haiti,congo,afrique,anglais,espagnol,parler,tuteur,ia,vocabulaire,diaspora,kiswahili` (91) |
| Portuguese (Brazil) | `Okiri: Aprenda idiomas` (22) | `Inglês, espanhol, francês e +` (29) | `suaili,swahili,lingala,crioulo,haitiano,africa,falar,tutor,ia,videos,vocabulario,alemao,italiano` (96) |
| Hindi | `Okiri: भाषाएँ सीखें` (19) | `अंग्रेज़ी, स्पेनिश, फ़्रेंच` (27) | `english,spoken,speaking,french,spanish,german,tutor,ai,video,vocabulary,बोलना,शब्द,अंग्रेजी` (91 characters) |
| Chinese (Simplified); storefronts other than mainland China | `Okiri：视频学外语` (11) | `英语、西班牙语、法语` (10) | `英语,西班牙语,法语,德语,口语,单词,外语,AI,外教,斯瓦希里语,视频` (37) |

**Notes:**
- **The native-speaker check.** Every non-English string needs a native-speaker check before
  submission (growth plan §2.1). The French "Okiri : …" uses the French spacing before the
  colon on purpose.
- **Names that differ by storefront** are allowed. The brand "Okiri" must lead each one [I].
- **Keyword discipline:**
  - Don't use competitor names (Duolingo, Babbel); that breaks guideline 2.3.7 [I].
  - Don't use "free".
  - Don't use "unlimited": that matches `docs/costs-and-pricing.md` §4.2.
- **The other 43 target languages.** Most of the 49 targets have no listing localisation of
  their own. Their names go into keywords and custom product pages in rotation, chosen by
  Apple Ads popularity scores:
  - **Week 1:** the owner pulls popularity for each language name from the Apple Ads keyword
    planner (growth plan §2.1).
  - **Monthly:** the ASO kit swaps in the top-scoring unused language names.
- **Rule:** a language appears in metadata **only when its readiness flag is on**
  (`LanguageReadiness`, FE-21). Advertising a language the app can't yet teach is a
  2.3.1-style accuracy risk.

### 2.3 Shared texts (English; localise per row above)

**Promotional text (≤170, editable without review):**
- "Learn a language from real videos, news and songs, with Kiri, your AI tutor. Now with
  Lingala and Swahili. Free to watch; 7-day trial of everything." (about 160 characters;
  recount after edits)

**Description (outline; about 1,800 characters):**
1. A hook: a feed of real videos in the language you're learning, at your level.
2. What it does:
   - the For you feed;
   - tap-to-learn;
   - Kiri (text and voice);
   - Talk and Text scenes;
   - pronunciation;
   - news rewritten at your level;
   - reviews.
3. Languages: the launch list with "beta" labels where the app labels them.
4. Free versus paid, stated honestly:
   - free: the feed, videos and YouTube's own captions;
   - the 7-day trial opens everything;
   - after it, Okiri Plus unlocks the learning layer.

   Subscription terms in Apple's required form: the price, the period, auto-renewal, how to
   cancel, and links to the Terms and Privacy Policy [I; required by 3.1.2 for auto-renewing
   subscriptions].
5. Privacy: no ads, no tracking.
6. A support link.

**Keyword research ownership:** Claude drafts, the owner approves (growth plan §2.1). A
`marketing/aso/` kit with one JSON per locale (name, subtitle, keywords, promo, description,
what's new) and a linter for character limits is package **AS-6** (§12).

### 2.4 Category

- **Primary: Education.**
- **Secondary: Reference** (dictionary-like tap-to-learn), or **Entertainment** for the feed.
  Recommend Reference: Entertainment invites "is this an education app?" questions and doesn't
  help ASO [I].

---

## 3. Age rating and age gate

### 3.1 What Apple's current system is

Apple's current ratings are **4+, 9+, 13+, 16+ and 18+** [V,
developer.apple.com/help/app-store-connect/reference/app-information/age-ratings-values-and-definitions].
The old 12+ and 17+ no longer exist, so the brief's "13+ or 17+" becomes **13+ or 16+/18+**.

The descriptors that matter for Okiri:

| Rating | Okiri-relevant descriptors |
|---|---|
| **13+** | Social media; **infrequent** realistic violence; infrequent alcohol, tobacco and drug use; infrequent medical information; infrequent sexual content or nudity; frequent profanity |
| **16+** | **Unrestricted web access** ("users can navigate to any webpage within the app or freely browse the web"); frequent medical information; frequent mature or suggestive themes |
| **18+** | Frequent sexual content or nudity; frequent realistic violence; frequent alcohol, tobacco and drug use; **dating and relationships**, including "a virtual companion that engages a user in sexual or romantic content" |

There is **no separate AI or chatbot question**. The nearest one is the 18+ "virtual companion"
descriptor. It does not apply, because Kiri's guardrails forbid romantic role-play and sexual
content (`_shared/config.ts:1164,1170`). [V, same page]

### 3.2 Questionnaire answers (recommended)

| Section | Question (paraphrased) | Answer | Why |
|---|---|---|---|
| In-app controls | Parental controls | No | None in the app |
| In-app controls | Age assurance | **No at beta; Yes once §3.4 ships** | Declared Age Range integration |
| Capabilities | Unrestricted web access | **No** | See §3.3 |
| Capabilities | User-generated content | **No** | Nothing one user writes or says is shown to another user. Kiri chats, recordings, journals and follows are private (`_shared/config.ts:1175-1177`: "Private: never shown to anyone") |
| Capabilities | Messaging and chat (user to user) | **No** | Kiri is an AI, not another user |
| Capabilities | Social media | No | |
| Capabilities | Advertising | No | No ads |
| Mature themes | Profanity or crude humour | **Infrequent** | Real YouTube clips, songs and film scenes |
| Mature themes | Horror or fear | None | |
| Mature themes | Alcohol, tobacco or drug use or references | **Infrequent** | News, songs, and "at the bar" scenario vocabulary |
| Medical | Medical or treatment information | **Infrequent** | "At the doctor's" scenario pack, news |
| Medical | Health and wellness topics | Infrequent | |
| Sexuality | Mature or suggestive themes | **Infrequent** | Song lyrics, film clips |
| Sexuality | Sexual content or nudity | None | Strict SafeSearch, age-restricted videos rejected, content filter on generated text |
| Sexuality | Graphic sexual content | None | |
| Violence | Cartoon or fantasy violence | Infrequent | Clips |
| Violence | Realistic violence | **Infrequent** | News coverage |
| Violence | Prolonged graphic violence | None | |
| Violence | Guns or other weapons | Infrequent | News |
| Chance | Gambling, simulated gambling, contests, loot boxes | None | |
| Dating | Dating and relationships, or a romantic companion | **No** | Guardrails: no romantic role-play |
| Age categories | Made for Kids | **No** | |
| Age categories | Override to higher rating | ~~13+~~ **18+ (revised 9 Dec: owner rule)** | See §3.4 and the revision note at the top |
| Age suitability URL | | `https://okiri.app/age` (optional) | |

**Calculated result:** infrequent realistic violence, alcohol and medical information each put
the app at **13+**. That is the intended rating.

### 3.3 "Unrestricted web access": why No, and the condition that keeps it No

- **"Read the full story"** (`ContentScreens.swift:359`) and saved links
  (`ProfileView.swift:410`) use `Link` / `openURL`, which leave the app for Safari. They are not
  in-app browsing.
- **Smart-search results open in the in-app reader as extracted text** (`ArticleText`), with no
  URL bar.
- **The YouTube `WKWebView`** loads one embed URL and nothing else.

**The condition:** the reader must not follow links inside pages. Any in-app `WKWebView` or
`SFSafariViewController` that lets the learner reach arbitrary pages makes the honest answer
Yes, and the rating **16+**.

**Test:** add a unit test that `ArticleText` output contains no tappable links. Add a lint that
fails the build if `SFSafariViewController` appears, or if a `WKWebView` other than the YouTube
player appears.

### 3.4 Age gate: COPPA, Apple's kids rules, and the recommendation

**Recommendation (revised 9 Dec, owner rule): rate 18+, set the Terms minimum age to 18, don't enter the Kids
category, state "Okiri is for adults 18 and over" at every account entry, and add the Declared Age Range signal
where the OS provides it.** The 13+ reasoning below is kept for the record; under-18 learners are served by
Okiri Kids, not by teen defaults in this app.

**Why not the Kids category, and not 4+ or 9+:**
- Kids-category apps "should not include third-party analytics" and must not show purchase
  offers outside a parental gate [V, App Review Guidelines 1.3].
- Okiri's paywall, its AI chat with third-party AI, and its unfiltered real-world media all
  conflict with that.

**Why not 16+ or 18+:**
- There is no unrestricted web, no frequent mature content and no romance, so the content does
  not justify it.
- Heritage learners include teenagers. Many diaspora families want the teenager to learn
  Lingala or Haitian Creole.
- 18+ also hides the app from teenage accounts with restrictions and cuts reach [I].

**COPPA (US):**
- Okiri is not directed to children under 13: the content, rating, marketing and Terms all say
  so.
- With no **actual knowledge** of an under-13 user, it collects no children's data under COPPA
  [I; FTC COPPA rule, 16 CFR 312]. The amended COPPA rule's compliance date in 2026 [I] does
  not change this, as long as the app stays general-audience.
- **What creates "actual knowledge":** a user telling Kiri "I'm 10". Kiri's guardrail
  `ageAppropriate` should respond safely. The memory interface (FE-17) must **not store a
  stated age under 13**, and must flag the account for the under-13 flow below.

**EU and UK:**
- The GDPR digital-consent age is 13–16 depending on the member state [I]. Okiri relies on
  consent for exactly one thing: **opt-in audio retention for model training**.
- So offer that opt-in **only to users who say they are 18 or older** (one checkbox: "I am 18
  or older"). This avoids per-country age tables.

**US state laws (Texas SB 2420, and Utah and Louisiana in 2026):**
- New Apple Accounts in Texas have been subject to SB 2420 since a June 2026 court ruling [I:
  from a search summary of Apple's developer news (developer.apple.com/news, "Update on age
  requirements for apps distributed in Texas", and related notices), not read in full today].
- Apple asks developers to implement the **Declared Age Range API**, the Significant Change API
  (PermissionKit), the new StoreKit age-rating property, and App Store Server Notifications
  [I, same source].
- **Package AS-5** (§12) adopts the Declared Age Range API where the OS provides it [I: iOS 26
  and later; deployment target today is iOS 18.0, so gate with `if #available`]:
  - **Under 13:** no account creation, and no AI, voice or speech features. The feed stays
    available, read-only. Show "Okiri's learning features are for ages 13 and up". No
    telemetry beyond an anonymous `age_gate_blocked` count.
  - **13–17:** teen defaults. No training opt-in. Kiri runs a stricter prompt profile (already
    `ageAppropriate`). No lifecycle marketing email.
  - **18+ or not shared:** normal.
  - A rating change is a "significant change" under Texas law. Keep the rating stable at 13+
    [I, same source].
- **No birth-date field.** It adds friction, and it creates data the app then has to protect
  [I: a neutral age screen is the FTC's preferred form if one is ever added].

---

## 4. App Privacy ("nutrition label"), from a code audit

### 4.1 Method

Every path by which data leaves the device was read:
- the Supabase client (`SupabaseManager.swift`);
- telemetry (`Telemetry.swift`, `TelemetryTransport.swift`, the `events` function, the v2
  catalogue `backend/supabase/functions/tests/fixtures/events_v2.json`: 34 events);
- the progress snapshot (`CloudSync.swift`, table `ios_progress_snapshots`);
- the proxies (`_shared/proxy.ts`: llm, tts, stt, youtube, transcript; `news-proxy` is being
  retired);
- `speak-transcribe` (`migrations/0017`), follows (`0018`), the feed and lessons functions;
- the YouTube embed (`YouTubeEmbedView.swift`);
- auth (`AuthManager.swift`).

Every table with a user column was read: migrations 0001–0018 and
`speech-worker/sql/speech_data.supabase.sql`.

### 4.2 What leaves the device, and where it lands

| Data | Sent by | Stored where | Linked to the user? | Retention today |
|---|---|---|---|---|
| Email, name, avatar URL (from Apple or Google) | Sign-in | `auth.users` (Supabase) | Yes (it is the account) | Until deletion |
| Supabase user id | Every signed-in call | Keys rows in many tables | Yes | Until deletion |
| **Install id** (random UUID, kept across sign-outs, `Telemetry.swift:694`) | Every event | `events.install_id` | **Yes, effectively:** the same row carries `user_id` when signed in | No retention job |
| **Events v2** (34 types: impressions, exits, taps with word frequency band, answers, follows, profile asks with enumerated answers, level-ups, first-session markers, app version, platform) | `events` function | `events`; `user_seen` (per-user item history); `item_stats` aggregates | Yes when signed in (`user_id`); install-linked when a guest | No retention job; `user_seen` cascades |
| Learning state snapshot (concepts, mastery, errors, preferences, vocabulary model, saved scenarios, minutes) | `CloudSync` | `ios_progress_snapshots` (one row per user) | Yes | Until deletion |
| Follows (YouTube channels, outlets, topics) | `follows` function | `user_follows` | Yes | Until deletion (cascade) |
| Feed profile (taste priors) | Feed function | `user_feed_profile` | Yes | Cascade |
| Kiri, scene, journal and lesson text; the learner's typed answers | `llm-proxy` → **OpenRouter** → model provider | **Not stored by Okiri** (the proxy returns only the content; `proxy.ts:145-170`). Kept by OpenRouter and the provider under their policies | Sent with no user id; the provider sees OpenRouter's account | Provider-dependent |
| Text for speech (Kiri's lines, articles) | `tts-proxy` → **ElevenLabs** | Not stored by Okiri; the device caches audio (`ElevenLabsTTS.swift`) | No user id sent | ElevenLabs policy |
| **Voice recordings** (short clips) | `stt-proxy` → **ElevenLabs Scribe** | Not stored by Okiri | No user id sent | ElevenLabs policy |
| **Voice chunks** (chunked tier: Lingala, Haitian Creole, Igbo) | `speak-transcribe` → Okiri's **speech worker** (GPU host, e.g. Modal) | Chunk metadata (digest, timings) for ≤ 1 day (`0017`). **Audio kept only with training consent** (`consent = 'training'`), in the `speech-audio` bucket and `speech.clips` with `user_id` | Yes, when kept | Until consent is withdrawn or the account deleted (`on delete set null` today: **must change**, §5) |
| Search text | Search function → YouTube Data API (server-side) and the LLM for intent | `search_cache` (normalised query, **no user id**); `search_usage` (counts per user, no text) | **Not linked** (the text); linked counts | Cache TTL |
| News interests, level | Feed request | `news_demand` (anonymous daily counts) | No | |
| Rewrite tailoring (level, weak concepts, target words) | Rewrite path | `rewrite_cache` keyed by hash; `judge_verdicts` (no user id; 6 months per owner decision) | No | 6 months |
| Usage counters | Proxies | `proxy_usage`, `rewrite_usage` (`u:<uuid>`) | Yes | Cascade (`proxy_usage`); **no FK** (`rewrite_usage`) |
| Purchases (planned) | App Store Server Notifications | `user_entitlements` (tier, source, expiry) | Yes | Cascade |
| Video playback | The YouTube iframe in `WKWebView` | **YouTube/Google** receives the IP address, user agent, cookies and playback directly | Google's own | Google policy |
| Crash and diagnostics (planned, `docs/beta-ops-spec.md`) | MetricKit payloads → a Supabase function [I] | TBD | Linked if sent with a user id | TBD |
| Install source ("where did you hear about us?", AdServices token) (planned, marketing §5.1) | Events | `events` | Yes | |
| Context labels (home, work, vehicle) (planned, wave 4) | **Recommend: never sent.** Use them on the device only | — | — | — |

**Not sent:**
- location, contacts, photos, health, financial data;
- the advertising identifier;
- search text in events (`Telemetry.swift:239`);
- the list of known words;
- lemma ids (gated, owner decision 6).

**Third-party recipients for the policy:**
- **Supabase**, the processor: hosting, auth, database, functions;
- **OpenRouter**, and through it the model providers it routes to (for example Anthropic,
  OpenAI, Google and others, depending on routing). The policy names the categories and keeps a
  sub-processor list;
- **ElevenLabs** (voice and speech recognition);
- **the speech-worker GPU host** (Modal or RunPod; `docs/speech-worker.md` §8);
- **Google/YouTube**: the embedded player (client-side) and the YouTube Data API (server-side,
  no user data sent);
- **Supadata** (YouTube caption retrieval, server-side, **no user data**: video ids only);
- **Apple** (Sign in with Apple, payments) and **Google** (Google sign-in);
- **Pexels, Unsplash, Wikimedia** (images, server-side, no user data);
- **Gemini Live**: the function `gemini-live-token` exists, but the app does not call it (no
  Swift reference). Remove it, or disclose Google as a voice provider before it is used.

### 4.3 Label answers

**"Do you or your third-party partners collect data from this app?"** Yes.

| Apple data type | Collected | Linked to the user | Tracking | Purposes |
|---|---|---|---|---|
| Contact Info → **Name** | Yes | Yes | No | App Functionality |
| Contact Info → **Email Address** | Yes | Yes | No | App Functionality (later also Developer's Marketing, if lifecycle email ships; declare it then) |
| User Content → **Audio Data** | Yes | Yes | No | App Functionality; **Other Purposes** (model improvement, only with opt-in) |
| User Content → **Other User Content** (Kiri chats, typed answers, journal text, saved items) | Yes | Yes | No | App Functionality, Product Personalization |
| User Content → Customer Support (in-app feedback, beta-ops spec) | Yes, when it ships | Yes | No | App Functionality |
| Usage Data → **Product Interaction** (events v2) | Yes | Yes | No | **Analytics, Product Personalization, App Functionality** |
| Identifiers → **User ID** | Yes | Yes | No | App Functionality, Analytics |
| Identifiers → **Device ID** (the install id) | Yes | Yes | No | Analytics, App Functionality |
| Purchases → **Purchase History** | Yes (with StoreKit) | Yes | No | App Functionality |
| Search History | Yes | **No** (the cache has no user id) | No | App Functionality |
| Diagnostics → Crash Data, Performance Data | Only when beta-ops crash reporting ships | Linked if sent with a user id; **recommend not linked** | No | App Functionality, Analytics |
| Other Data Types (learning progress, level, preferences) | Yes | Yes | No | App Functionality, Product Personalization |
| Location, Health, Financial, Contacts, Sensitive Info, Browsing History, Photos, Advertising Data | **No** | | | |

**Notes:**
- **Tracking: No** for every type. There is no ATT prompt and no `NSUserTrackingUsageDescription`.
- **AdServices attribution** for Apple Ads installs is not tracking under Apple's definition
  [I].
- **"Collected" is answered conservatively.** Audio and chat text sent to ElevenLabs and
  OpenRouter are declared even where Okiri itself keeps nothing. Apple counts data sent to
  third-party partners, and the providers may retain it [I: Apple's definition of "collect" is
  data transmitted off the device and retained longer than needed to serve the request in real
  time].
- **Data Used to Track You: none.** Data Not Linked to You: Search History, and Diagnostics if
  sent without a user id.

### 4.4 The privacy manifest (`ios/Okiri/PrivacyInfo.xcprivacy`, package AS-3)

- `NSPrivacyTracking` = false; `NSPrivacyTrackingDomains` = empty.
- `NSPrivacyCollectedDataTypes`: mirror §4.3, the same types, linkage and purposes.
- `NSPrivacyAccessedAPITypes`:
  - `NSPrivacyAccessedAPICategoryUserDefaults` with reason **CA92.1** (the app's own defaults)
    [I: reason code];
  - `NSPrivacyAccessedAPICategoryFileTimestamp` with reason **C617.1** (files inside the app
    container: the TTS cache's LRU, `ElevenLabsTTS.swift:98-117`) [I: reason code].
- `supabase-swift` must carry its own manifest. Check the resolved version's package for
  `PrivacyInfo.xcprivacy` [I].
- **Test:** a linter (`ios/tools/privacy_manifest_lint.py`) that:
  - fails when a required-reason symbol (`UserDefaults`, `contentModificationDateKey`,
    `systemUptime`, `volumeAvailableCapacity`, `activeInputModes`) appears in Swift without
    its category in the manifest;
  - fails when an `NS*UsageDescription` key is added without a matching label row in this doc.

### 4.5 Changes the audit calls for (inside AS-1 to AS-4)

1. **Events retention.**
   - Add `prune_events(p_older_than interval default '25 months')` and a monthly pg_cron job.
   - Recommend 25 months raw: it covers the year-over-year cohort analysis in the growth plan.
     Aggregate views can outlive it.
2. **`rewrite_usage` has no FK.** Delete it explicitly in `delete_user_data` (§5).
3. **`speech.clips.user_id` is `on delete set null`.**
   - The comment says the column is "used for deletion requests only", but `set null` would
     orphan the learner's audio when the account goes.
   - Change it to an explicit delete in `delete_user_data`: remove the clips, the bucket
     objects and the worker's local copies.
4. **Remove `origin=https://www.youtube.com` and the Safari UA spoof** (§7).
5. **Microphone string,** language-neutral and covering both uses: "Okiri uses the microphone
   when you tap to speak, so Kiri can hear you and give feedback on your pronunciation."
   Localise it for the six interface languages.

### 4.6 Third-party AI disclosure and consent (5.1.2(i)), package AS-2

Guideline 5.1.2(i): "You must clearly disclose where personal data will be shared with third
parties, including with third-party AI, and obtain explicit permission before doing so." [V,
developer.apple.com/app-store/review/guidelines]

**When it appears:**
- A one-time sheet **before the first AI feature**: Kiri, a Talk or Text scene, the journal,
  pronunciation, a per-learner rewrite or smart search.
- It never appears before or over a video (the YouTube rule).

**Copy (English draft):**
> **Kiri and speaking use AI services**
> To reply to you, check your answers and understand your voice, Okiri sends your messages and
> recordings to our AI providers: OpenRouter (which passes them to an AI model) and ElevenLabs
> (voice and speech recognition). They process it to give you an answer. We don't sell it, and
> we don't use it for advertising.
> [Allow and continue] [Not now]
> Learn more in our Privacy Policy.

**A separate opt-in, never pre-ticked and only for 18+:**
> **Help improve Okiri's recognition for [Lingala]**
> Keep my recordings so Okiri can train its speech models for languages big tech doesn't
> serve. You can turn this off or delete them any time in Settings.

**Data model:**
- On the device, `UserPreferences.aiConsent: ConsentRecord? { version: Int, grantedAt: Date }`
  and `trainingConsent: ConsentRecord?`, synced in the snapshot.
- On the server, `user_consents(user_id uuid FK cascade, kind text check in
  ('third_party_ai','audio_training','marketing_email'), version int, granted_at timestamptz,
  withdrawn_at timestamptz, primary key (user_id, kind, version))`.
- The proxies check `third_party_ai` for signed-in users. A missing row gets
  `403 consent_required`, and the app shows the sheet. `speak-transcribe` requires
  `audio_training` before accepting `consent = 'training'`.

**Settings:** Settings → Privacy shows both toggles, plus "Delete my recordings", which calls
`delete-account` with `scope: "recordings"`.

**OpenRouter:**
- Send `provider: { data_collection: "deny" }` so that requests go only to providers that don't
  retain or train on prompts [I: OpenRouter provider-routing option; verify the field name in
  OpenRouter's docs before shipping].
- This is a change in `_shared/proxy.ts` `validateLlm`, which today forwards only `model`,
  `messages`, `temperature` and `max_tokens`.

**ElevenLabs:** check the plan's data retention terms. Zero-retention mode may be
enterprise-only [I]. State the truth in the policy.

---

## 5. Account deletion (5.1.1(v)), packages AS-1a and AS-1b

### 5.1 Requirements (all [V], developer.apple.com/support/offering-account-deletion-in-your-app)

- Deletion must start **in the app** and delete "the entire account record, along with
  associated personal data". Deactivation alone does not count.
- If it takes time, tell people **how long** it will take and **confirm when it's done**.
- Subscribers must be told that billing continues through Apple, and asked to cancel first.
  Link with `showManageSubscriptions`. Scheduling deletion at the subscription's expiry is
  allowed **only alongside** an immediate option.
- Apps with Sign in with Apple "should use the Sign in with Apple REST API to revoke user
  tokens".
- No phone, email or support-chat flows. Extra verification is allowed; making it
  "unnecessarily difficult" is not.

### 5.2 Today

There is no deletion path. Sign-out exists (`AuthManager.signOut`, `ProfileView.swift:508-570`).

The rows that would survive `auth.admin.deleteUser`:
- `events` (`set null`, and the install id still groups them);
- `ios_progress_snapshots` (created outside these migrations; its FK is unknown, so assume none);
- `rewrite_usage` (text subject, no FK);
- `speech.clips` (`set null`), the bucket objects and the speech worker's local SQLite copies;
- the OpenRouter and ElevenLabs copies, which are outside Okiri's control and are disclosed.

### 5.3 Server: SQL function (migration `0019_account_deletion.sql`, or the next free number when built)

```sql
create table public.account_deletions (
  id            bigint generated always as identity primary key,
  user_hash     text not null,               -- sha256(user_id || pepper): proves completion, not reversible
  requested_at  timestamptz not null default now(),
  completed_at  timestamptz,
  status        text not null check (status in ('pending','worker_pending','done','failed')),
  detail        jsonb not null default '{}'  -- row counts per table, never content
);
-- service role only; RLS on, no policies.

create function public.delete_user_data(p_user uuid) returns jsonb
language plpgsql security definer set search_path = public as $$
declare v_installs uuid[]; v jsonb := '{}';
begin
  select coalesce(array_agg(distinct install_id), '{}') into v_installs
    from events where user_id = p_user;
  -- events: the user's rows, plus the anonymous pre-sign-in rows of the same installs
  with d as (delete from events where user_id = p_user
               or (user_id is null and install_id = any(v_installs)) returning 1)
    select v || jsonb_build_object('events', count(*)) into v from d;
  delete from ios_progress_snapshots where user_id = p_user;
  delete from rewrite_usage   where subject = 'u:' || p_user::text;
  delete from user_consents   where user_id = p_user;   -- AS-2
  delete from ai_reports      where user_id = p_user;   -- AS-2
  delete from internal_accounts where user_id = p_user; -- AS-4
  -- belt and braces for the cascading tables (in case a live FK differs from the migration):
  delete from user_seen where user_id = p_user;          delete from user_feed_profile where user_id = p_user;
  delete from user_follows where user_id = p_user;       delete from search_usage where user_id = p_user;
  delete from proxy_usage where user_id = p_user;        delete from speak_transcribe_sessions where user_id = p_user;
  delete from user_entitlements where user_id = p_user;
  -- speech clips: rows here, objects removed by the Edge Function from the returned list
  return v || jsonb_build_object('clip_objects',
    (select coalesce(jsonb_agg(audio_sha256 || '.' || audio_format), '[]')
       from speech.clips where user_id = p_user));
end $$;
revoke execute on function public.delete_user_data(uuid) from public, anon, authenticated;
grant execute on function public.delete_user_data(uuid) to service_role;
```

**Notes:**
- **Events of another account on the same phone keep their `user_id`.** Only anonymous rows of
  the deleting user's installs go. This is a deliberate trade: a guest who never signed in
  before this account's first sign-in is treated as the same person.
- **The `user_entitlements` row is deleted** (it is personal data). Apple holds the purchase
  record. If the person returns and restores purchases, the App Store server notification
  rebuilds the row (`docs/monetization-spec.md`).
- **The speech schema** is only in `speech-worker/sql` today. The `speech.clips` delete goes in
  the same migration once that schema is applied. Until then, the function checks
  `to_regclass('speech.clips')`.

**A registry test so new tables can't be missed:**
- `backend/tools/pg-check/user_tables_registry_check.sql` lists every column named `user_id`
  or `subject` in `public`, `speech` and `storage`, from `information_schema`.
- It fails if any table is not in the function's handled list (a constant array in the
  migration).
- It runs in the existing pg-check harness.

### 5.4 Server: Edge Function `delete-account`

`backend/supabase/functions/delete-account/index.ts`, with logic in
`_shared/account_deletion.ts`.

**Request:**
- `POST /functions/v1/delete-account`
- Body: `{ "scope": "account" | "recordings", "appleAuthorizationCode"?: string }`
- A valid user JWT is required (`callerUserId`). Anonymous callers get 401.

**Steps for `scope: "account"`:**
1. Insert an `account_deletions` row (pending).
2. **Apple revocation:**
   - If the user has an `apple` identity (`auth.identities`) and a code was sent, POST
     `https://appleid.apple.com/auth/token` with `grant_type=authorization_code`, then POST
     `https://appleid.apple.com/auth/revoke` with the refresh token.
   - `client_secret` is an ES256 JWT built from `APPLE_TEAM_ID`, `APPLE_KEY_ID`,
     `APPLE_PRIVATE_KEY` and `APPLE_CLIENT_ID`.
   - [I] for the endpoint details: the Apple doc page didn't render today; the doc is
     developer.apple.com/documentation/sign_in_with_apple/revoke_tokens.
   - A failed revocation is logged in `detail` and **does not block deletion**.
3. `rpc('delete_user_data', { p_user })`.
4. Remove the returned storage objects from `speech-audio`, in batches of 100.
5. **Speech worker:** POST `${OKIRI_SPEECH_URL}/v1/users/{uuid}/delete` with
   `OKIRI_SPEECH_TOKEN`. The worker deletes its SQLite rows and files.
   - **A new worker endpoint, in package AS-1c.**
   - If the worker is unreachable, set status `worker_pending`. The daily `deletion_retry`
     cron retries for up to 7 days, then alerts the owner.
6. `auth.admin.deleteUser(uuid)`, a hard delete, not soft. Identities and sessions go with it.
7. Mark the row `done` (or `worker_pending`). Answer
   `{ status: "deleted" | "finishing", completesWithinDays: 0 | 7 }`.

**`scope: "recordings"`** runs only the speech part: clips, objects and the worker. It writes
`withdrawn_at` on `audio_training`.

**Other properties:**
- **Idempotent:** a second call by the same JWT after step 6 is a 401 (the user is gone). A
  retry before step 6 repeats safely, because the deletes are idempotent.
- **Rate limit:** reuse `rateLimit(..., "delete", { perHour: 5 })`.
- **Apple notifications** (`apple-notifications` function): on `account-delete` or
  `consent-revoked` events from Apple, run the same deletion server-side, with no code needed
  [I: event names].

### 5.5 Client: package AS-1b

**Files:**
- `ios/Okiri/Views/ProfileView.swift`: in the account section, a "Delete account" row below
  "Sign out", styled as destructive text, not a big red button.
- New `ios/Okiri/Views/DeleteAccountSheet.swift`.
- New `ios/Okiri/Services/AccountDeletion.swift`: a pure state machine plus a transport, so it
  can be tested on Linux.
- `AuthManager.swift`: add `reauthorizeWithApple() async -> String?`, which returns the
  `authorizationCode`.
- `Telemetry.swift`: `resetInstall()` makes a new install id and purges the queue.
- `AppStore.clearForSignOut()`: reused.

**The flow:**
1. **The sheet says what goes:**
   - your account, progress, words, Kiri history on our servers, follows, recordings and usage
     data;
   - what stays: anonymous statistics with no link to you, and Apple's purchase records;
   - **the timing:** immediately, or within 7 days for recordings held by our speech service.
2. **An active subscription** (`user_entitlements.tier = 'paid' and source = 'store'`) shows:
   "Your subscription is billed by Apple and won't stop when you delete your account. Cancel it
   first." The [Manage subscription] button opens `showManageSubscriptions`. The learner may
   continue without cancelling.
3. **One confirmation:** "Delete account permanently?" with [Delete] and [Cancel]. No typing
   test: Apple warns against making deletion unnecessarily difficult.
4. **A Sign in with Apple user** sees the system Apple sheet once more, to get a fresh
   authorisation code for revocation. A cancel there still allows deletion without revocation.
5. Call `delete-account`. On success:
   - wipe locally: `clearForSignOut`, the feed cache, the TTS audio cache, the translation
     cache, scenario files and the telemetry queue;
   - `Telemetry.resetInstall()`;
   - `auth.signOut` locally;
   - show "Your account has been deleted" (or "…finishing within 7 days").
   - Land on Welcome.
6. **Offline or failure:** "Couldn't reach Okiri. Nothing was deleted. Try again." Never a
   partial local wipe before the server confirms.

**Guests: "Delete my data"** (Profile, guest state):
- It wipes the device and calls `delete-install-data` with the install id. That function is
  anonymous, rate-limited per IP, and deletes `events where user_id is null and install_id = $1`.
- The install id is a random secret UUID, so knowing it is the proof.
- Recommended, because guests have server-side events.

### 5.6 Tests and acceptance criteria

**Tests:**
- **Deno (`tests/account_deletion_test.ts`):**
  - the call order: audit row → revoke → rpc → storage → worker → auth delete;
  - revocation failure is non-blocking;
  - an unreachable worker gives `worker_pending`;
  - 401 without a JWT;
  - `scope: "recordings"` does not delete the auth user.
- **pg-check (`account_deletion_check.sql`):**
  - seed two users and one guest install across every table;
  - delete user A;
  - assert zero rows for A, B untouched, and A's anonymous install rows gone;
  - plus the registry check from §5.3.
- **Swift (`AccountDeletionTests.swift`):**
  - the state machine: subscription warning when entitled, no local wipe before server
    success, install id rotated after success, the SIWA cancel path still deletes.
- **UI test (`OkiriUITests`):** Profile → Delete account → the sheet → confirm (stub
  transport) → Welcome.

**Acceptance criteria:**
- A signed-in tester deletes their account in **3 taps or fewer** after opening Profile (plus
  the Apple sheet).
- Afterwards no row in any table references the user id, or an install id first seen with that
  user. The SQL check returns 0.
- The Apple ID's "Apps using Sign in with Apple" list no longer shows Okiri (manual check) [I].
- Deletion works offline-first: nothing is deleted locally until the server confirms.

**Effort:** server 1 day, client 1 day, worker endpoint 0.5 day, tests 0.5 day.

---

## 6. Sign in with Apple compliance

| Rule | State | Action |
|---|---|---|
| 4.8: with Google login, offer an equivalent login that limits data to name and email, allows email hiding, and does no ad tracking [V] | Met: SIWA is offered (`WelcomeView.swift:165`) and requests `[.email, .fullName]` only | None |
| SIWA button: Apple's standard button, equally prominent with the others, per the HIG [I] | `SignInWithAppleButton(.continue)`, white style | Check it sits **first or equal** in size to Google's button (`SignInButtons`) |
| Don't ask SIWA users for name or email again | The name is saved from the first authorisation (`AuthManager.swift:122-128`) | Never show a "complete your profile" email field to SIWA users |
| Private relay email | Supabase stores the relay address | Register the sending domain (§1.2 step 10) before lifecycle email |
| Token revocation on deletion [V] | Missing | §5.4 step 2 |
| Server-to-server notifications [V: required in Korea] | Missing | `apple-notifications` function: verify Apple's JWS, then handle `email-disabled`, `email-enabled`, `consent-revoked` and `account-delete` [I: event names] |
| Supabase Apple provider | Configured at deploy | The client IDs must include the **final bundle ID** (Owner decision 2) |
| Email sign-in for the review demo (§10) | Not present | Add "Continue with email" (Supabase magic link and password). It doesn't change 4.8 |

---

## 7. YouTube embed and API terms: points for review

Sources:
- [V] developers.google.com/youtube/terms/developer-policies;
- [V] developers.google.com/youtube/terms/required-minimum-functionality (RMF);
- the owner's decisions in `docs/redesign-pass3-notes.md` §"Monetization and YouTube".

| # | Rule | Okiri today | Action |
|---|---|---|---|
| Y1 | III.A.1: "must display a link to YouTube's Terms of Service" | No link | Add to Settings → Legal, the Terms (§ YouTube) and the onboarding footer |
| Y2 | III.A.2: "must require users to agree to a privacy policy before users can access"; notify that the client uses YouTube API Services; link the Google Privacy Policy | Guest-first flow with no agreement step | On Welcome, add a footer line: "By continuing you agree to the Terms and Privacy Policy. Okiri uses YouTube API Services; see YouTube's Terms and Google's Privacy Policy." The "Continue" tap is the agreement. Record `legalAcceptedVersion` in preferences |
| Y3 | RMF: identify the client with an HTTP Referer whose domain is the app's identifier; in a view that can't set Referer, use the `origin` parameter | `origin=https://www.youtube.com` and a spoofed Safari UA (`YouTubeEmbedView.swift:89-111`) | Load the embed with `URLRequest` carrying `Referer: https://<bundle-id>` (or a `loadHTMLString` page whose `baseURL` is that origin), and set `origin` to the same value. Drop `customUserAgent`, unless measurement shows the embed fails without it; if so, record why |
| Y4 | RMF: "must not display overlays, frames, or other visual elements in front of any part" of the player | **Owner decided to overlay** Okiri's controls and subtitles | **Owner decision 5.** Recommended: render Okiri's captions and controls **outside the player rectangle** (the letterbox or bands above and below), so nothing sits in front of the video. This keeps the feature and removes the clearest audit failure |
| Y5 | III.I: don't modify, block or remove player functionality or links; don't obscure attribution | `controls=0`, `fs=0`, `disablekb=1`, `modestbranding=1` | `controls=0` is a documented parameter, so allowed. `modestbranding` is deprecated [I]. Keep the YouTube logo and title visible (no overlay covering them) |
| Y6 | RMF: autoplay only when more than 50% of the player is visible; no two autoplaying players at once | The feed preloads the next card with `autoplay=0` and plays on screen | Add a test: at most one `YouTubePlayerController` with `isPlaying` at a time; play only after the impression rule (≥50% visible) |
| Y7 | RMF minimum viewport of 200×200 | Feed cards are full-width | A UI test asserts the player frame is ≥ 200×200 at the smallest supported size |
| Y8 | III.E.4: refresh or delete stored API data every 30 days; don't keep statistics past 30 days | The `refresh` function does this daily | Keep it. Add `search_cache` and `channels` to the check |
| Y9 | III.E.4.j: Made-for-Kids content must turn off tracking | MFK videos are admitted | **Exclude `madeForKids = true`** in `admit()` (`_shared/youtube.ts:122`) and in the live-search mapping. One-line rule plus a test in `youtube_rules_test.ts` |
| Y10 | III.F.3 and III.G: never gate or charge for a video; the paywall never sits over playback; YouTube's captions stay free | Designed in (pass-3 notes) | A UI test: the paywall sheet can't present while a player is visible. Say so in the audit form |
| Y11 | Captions not obtained through the API | **Supadata** fetches YouTube captions server-side (`enrich`, `lessons`) | **Owner decision 6.** Disclose it honestly in the compliance audit. The audit may require stopping it, with own-recogniser captions (the speech worker) as the fallback [I]. Never show Supadata-derived captions *as* YouTube's |
| Y12 | III.D.3: quota extension through the API Compliance Audit | Not applied | Apply before public launch, with screenshots of the player, the free feed and the paywall on non-video features |

---

## 8. Draft privacy policy and terms

Written as separate files:
- `docs/legal/privacy-policy-draft.md`;
- `docs/legal/terms-draft.md`.

Both are marked DRAFT and are not legal advice. Placeholders are `[LEGAL ENTITY NAME]`,
`[REGISTERED ADDRESS]`, `[CONTACT EMAIL]`, `[EU REPRESENTATIVE]`, `[UK REPRESENTATIVE]`,
`[GOVERNING LAW]` and `[DMCA AGENT]`. Both need a lawyer's review before the public launch. The
beta can run on them if they are accurate.

**Hosting:**
- Publish them at `https://okiri.app/privacy` and `https://okiri.app/terms`, generated by the
  site pipeline.
- Before the domain exists, use any public static page (for example a GitHub Pages site or a
  Notion public page) for the TestFlight URL fields.
- The app links them from Settings → Legal and from Welcome (§7 Y2).

**Subscriptions:**
- Use Apple's standard EULA, plus Okiri's Terms as a separate agreement.
- Put the Terms link in the description and in the "License Agreement" field only if custom
  terms must override the standard EULA [I].
- Recommend the standard EULA plus Okiri's Terms linked in the app.

---

## 9. DMCA and takedown process

### 9.1 What Okiri publishes that third parties may claim

| Content | Risk | Note |
|---|---|---|
| YouTube embeds | Low | YouTube hosts the video. A complaint goes to YouTube; Okiri can also drop the video from the pool |
| **News rewrites and level versions** (`originals`, `original_level_versions`) of real articles, plus the outlet's article photo on news cards | **Medium to high** | Rewriting an article into another language at a learner level is arguably an adaptation, a derivative work. The DMCA safe harbour (17 U.S.C. 512(c)) covers material stored *at a user's direction*, not material Okiri makes itself [I]. Mitigate: short, transformative summaries with attribution and a link out; licensed or stock images where the outlet's photo isn't licensed. **Owner decision 9** |
| Song lyrics in music cards and social videos | Medium | Show at most two lines (already the social-song rule). The same limit in the app |
| Discover pieces (images from Wikimedia, Pexels, Unsplash) | Low | Keep the credit and licence fields; already in `stock_cache` |
| Social posts (marketing) | Handled by `social-publish` guard (takedowns, claims) | Shares this log |

### 9.2 The process

1. **Intake:**
   - `copyright@okiri.app` and a web form at `okiri.app/copyright`;
   - in the Terms (§ Copyright) and the privacy policy.
   - Register a **DMCA designated agent** with the US Copyright Office (online, small fee,
     renew every 3 years) [I]. The agent details go in the Terms.
2. **Log:** table `takedown_requests`:
   - `id`, `received_at`, `channel` (email, form, YouTube, store), `claimant`;
   - `work_described`, `urls_or_item_ids text[]`;
   - `status` (received, actioned, rejected, countered, restored);
   - `actioned_at`, `notes`.

   Service role only. Kept 3 years.
3. **Acknowledge within 2 business days.** Check the notice for 512(c)(3) elements:
   signature, the work, the material, contact details, a good-faith statement, and accuracy
   under penalty of perjury [I].
4. **Act within 2 business days of a valid notice.** Remove or disable the item:
   - **News or discover:** set `originals.status = 'withdrawn'`. It cascades to level
     versions and is cleared from caches.
   - **Video:** insert into `rejected_videos` with reason `takedown`.
   - **Channel:** reject the channel.
   - **Image:** purge from `stock_cache` and re-pick.

   One admin RPC, `takedown_item(kind, id, request_id)`, does each and writes the log.
5. **Counter-notice:** only relevant to user-provided material, which Okiri doesn't publish
   today. Keep the template for when community features arrive (the native-signal ratings are
   not public, so not yet).
6. **Repeat infringers:** the policy text in the Terms. It is needed for safe harbour on any
   future user content.
7. **Outside the DMCA** (defamation, privacy, trademark, EU DSA notices): the same intake and
   log, with `channel = 'dsa'` for EU notices. Answer with a statement of reasons [I: DSA
   Art. 16–17 for hosting services].
8. **Kill switch:**
   - Remote config `newsOutletBlocklist` and `channelBlocklist` (FE-19), so an outlet or
     channel can go everywhere within minutes, before a release.
   - An outlet that objects is blocklisted and its items withdrawn.

**Effort:** 0.5 day (table, RPC, two tests), plus owner time for the agent registration.

---

## 10. Review notes for Apple and the demo account

### 10.1 The demo account plan

**The problem:**
- Every AI and learning feature needs a signed-in session (`proxy.ts:70-75`), and sign-in is
  Apple or Google only.
- Reviewers can use their own Apple ID with SIWA, but then they land in a fresh account: no
  history, the trial clock running, and no easy way to see the paid layer after the trial.

**The plan (package AS-4):**
1. **Add "Continue with email"** (Supabase email and password, plus a magic link), visible
   under the Apple and Google buttons.
   - It serves real users without Apple or Google accounts.
   - It gives Apple a demo login.
   - It is not hidden. Hidden review paths risk guideline 2.3.1 [I].
2. **Demo account `review@okiri.app`:**
   - a strong password, stored in the owner's password manager;
   - entered only in ASC "Sign-in required".
3. **Seed it with `backend/tools/seed_review_account.ts`** (idempotent; service role):
   - a progress snapshot at about A2 French, with some concepts proven, a few reviews due and
     saved clips;
   - follows (two channels, one outlet);
   - `user_entitlements(tier 'paid', source 'owner', expires_at null)`, so every feature is
     open with no purchase;
   - **no** AI consent recorded, so the reviewer sees the disclosure and permission sheet
     on first use of Kiri (that is what 5.1.2(i) review looks for).
4. **For the purchase flow,** the reviewer uses a fresh SIWA account (sandbox). The notes say
   so.
5. **Excluded from analytics:**
   - `review@okiri.app`, and any `@okiri.app` tester, are marked internal (an
     `internal_accounts(user_id)` table, service role only);
   - the dashboard views exclude them.
6. **Reset before each submission:** re-run the seed script to restore the state, clearing
   anything the last reviewer did.
7. **Keep the backend on** during review, and make sure the kill switches leave AI features
   enabled for the demo account. A "dailyBudgetUsd" cut-off during review would look like a
   broken app.

### 10.2 App Review Information: Notes (draft, under 4,000 characters)

> **Superseded 9 Dec:** the notes to paste are in `docs/launch-kit/okiri-18-submission.md` §5 (guest
> mode plus Sign in with Apple, all-open, 18+). The draft below is kept for the record.
>
> **Sign-in:** Use "Continue with email" with the demo account above. It has an active
> subscription granted by us (no purchase needed) and sample progress in French. To test the
> purchase and 7-day free trial, sign in with any new Apple ID (sandbox).
>
> **What the app is:** Okiri teaches languages through a feed of real videos, news and songs,
> with an AI tutor ("Kiri") for text and voice practice.
>
> **Where to find things:**
> - For you (home tab): swipe the feed; tap any subtitle word to learn it.
> - Kiri: Learn tab → "Talk to Kiri" (text), or the microphone (voice). The first use shows
>   our AI disclosure and asks permission before any message is sent to our AI providers.
> - Pronunciation: any "Say it" card → tap the microphone.
> - Subscription: tap any paid feature on a fresh account after the trial (or Profile →
>   Subscription). The paywall never appears over videos.
> - **Account deletion:** Profile → gear → Account → Delete account.
> - Privacy Policy and Terms: Profile → gear → Legal.
>
> **YouTube:** Videos are played with YouTube's embedded player under the YouTube API Services
> Terms. Watching videos and YouTube's own captions is always free; the subscription covers
> Okiri's own learning features (lessons, translations, tutor, reviews). We never charge for
> or gate a video.
>
> **AI:** Kiri and scenes use third-party AI models (via OpenRouter) and ElevenLabs for voice.
> Safety rules: no sexual or romantic content, self-harm messages are answered with support
> resources, and harmful requests are refused. Users can report a reply (long-press → Report).
>
> **Microphone:** used only when the user taps to speak.
>
> **No tracking, no ads.** Age rating 13+.
>
> Contact: [NAME], [PHONE], [EMAIL].

The "Report" action on Kiri replies is new and recommended:
- long-press on a Kiri message → "Report this reply";
- it sends an event `ai_reply_reported` (reason enum, the message hash; **no text unless the
  user ticks "include the message"**) to a `ai_reports` table;
- it is reviewed in the beta-ops triage.

Guideline 1.2 lists AI content creation apps among those needing a reporting mechanism [V].
Kiri isn't a content-sharing app, but a report path heads off the question.

### 10.3 TestFlight Test Information (draft)

- **Beta app description:**
  > Okiri helps you learn a language from real videos, news and songs, with Kiri, an AI tutor
  > you can text or talk to. This beta covers French, Spanish and Swahili, plus Lingala (early
  > beta).
- **Feedback email:** `beta@okiri.app`.
- **What to test (per build):** three to five bullet points from the wave's changelog, plus a
  standing line:
  > Purchases in TestFlight are free test purchases. Tell us if anything you said to Kiri got
  > a strange or unsafe answer.
- **Sign-in:** the demo account in §10.1.

---

## 11. Owner decisions

| # | Decision | Recommendation |
|---|---|---|
| 1 | **Developer account type:** an organisation (company as seller; needs D-U-N-S) or an individual (owner's legal name shown) | **Organisation,** if the company exists or can exist within about 2 weeks. Otherwise launch the beta as an individual and transfer the app later (an app transfer is possible but fiddly [I]). It also decides `[LEGAL ENTITY NAME]` in the drafts |
| 2 | **Bundle ID:** keep `app.rork.apgxcsnbqfp5hbx27xamf` or switch to `app.okiri.ios` before the first upload | **Switch now,** if Rork can build and upload with a custom ID. It can't be changed after the record exists, and it appears in the SIWA config, Referer (Y3), deep links and analytics. If Rork can't, keep it: users never see it |
| 3 | **Age rating** | **Decided (owner): 18+.** Terms minimum 18, no Kids category (Okiri Kids is its own app), the Declared Age Range API where available |
| 4 | **"Continue with email"** for users and the review demo | **Parked (9 Dec):** guest mode plus Sign in with Apple is the demo path unless the owner picks a hidden review login (plan D7) |
| 5 | **YouTube overlay** (RMF forbids overlays in front of the player) | Move Okiri's captions and controls **outside the player frame** before the compliance audit. Keep the overlay only for the closed beta if the redesign can't land in time |
| 6 | **Supadata captions** versus YouTube's terms | **Disclose in the audit, and plan the fallback** (own-recogniser captions from the speech worker) for languages where the audit objects. Don't hide it |
| 7 | **Storefronts:** all except China mainland | **Yes.** Revisit China only with a local partner and a filing. Keep Korea (needs the SIWA notifications endpoint, §6) |
| 8 | **iPad:** keep (needs iPad screenshots and iPad QA) or iPhone only | **iPhone only for v1.0** (`TARGETED_DEVICE_FAMILY = 1`). It removes a screenshot set and an untested layout. Add iPad in v1.1 [I: iPhone apps still run on iPad in compatibility mode] |
| 9 | **News rewrites and outlet photos** | Keep the rewrites short and transformative, with attribution and a link out. **Use licensed or stock images unless the outlet's terms allow reuse.** Get a lawyer's view on adaptations before the public launch. The beta can run as is, with the takedown kill switch (§9) |
| 10 | **Events retention** | 25 months raw, then aggregates only |
| 11 | **Training audio opt-in** for model improvement | Opt-in only, 18+, off by default, revocable, with "Delete my recordings". Required by the pass-3 note that consent must cover audio use |
| 12 | **OpenRouter data policy** | Route only to providers that don't retain or train (`data_collection: deny`) [I]. Accept the small model-choice cost |
| 13 | **Guest data deletion** (`delete-install-data`) | **Yes.** Guests have server-side events too |
| 14 | **Legal review budget** | One fixed-fee review of the privacy policy, the terms and the news-rewrite question before the public launch (not needed for the closed beta) |
| 15 | **EU and UK representatives** (GDPR Art. 27) if there is no EU or UK establishment | Use a representative service at the public launch [I: typically a small annual fee]; leave the placeholder for the beta |

---

## 12. Engine-wave packages

Each package is self-contained, with its files, tests and acceptance criteria. The order is the
beta-critical path first. "Beta" means before the first external TestFlight build. "Launch"
means before App Store submission.

| Package | Content | Files | Tests | Effort | When |
|---|---|---|---|---|---|
| **AS-0 (owner)** | Developer enrolment, agreements, Small Business Program, EU trader status, bundle-ID decision, SIWA key, App Store Connect record, internal group, DMCA agent | — | — | Owner, 2–4 h plus waiting | Now |
| **AS-1a: deletion server** | Migration `0019_account_deletion.sql` (`account_deletions`, `delete_user_data`, `user_consents`, `prune_events`); `delete-account`, `delete-install-data` and `apple-notifications` functions; `_shared/account_deletion.ts`; `_shared/apple_auth.ts` (client-secret JWT, token exchange, revoke); `deletion_retry` cron | `backend/migrations/0019_*.sql`, `backend/supabase/functions/{delete-account,delete-install-data,apple-notifications}/index.ts`, `_shared/*` | Deno `account_deletion_test.ts`, `apple_auth_test.ts`; pg-check `account_deletion_check.sql`, `user_tables_registry_check.sql` | 1.5 d | Beta |
| **AS-1b: deletion client** | `DeleteAccountSheet`, `AccountDeletion` state machine, `AuthManager.reauthorizeWithApple`, `Telemetry.resetInstall`, guest "Delete my data", Profile rows | `ios/Okiri/Views/{ProfileView,DeleteAccountSheet}.swift`, `Services/{AccountDeletion,AuthManager,Telemetry}.swift` | `AccountDeletionTests.swift`; a UI test | 1 d | Beta |
| **AS-1c: speech-worker deletion** | `DELETE /v1/users/{uuid}` in the worker; deletes SQLite rows and files; returns counts | `speech-worker/okiri_speech/*` | pytest | 0.5 d | Before training consent is offered |
| **AS-2: AI consent and privacy settings** | The consent sheet; `UserPreferences.aiConsent` and `trainingConsent`; the proxy check (`403 consent_required`); `speak-transcribe` training check; Settings → Privacy; the OpenRouter `data_collection` field; "Report this reply" plus the `ai_reports` table | `Views/{AIConsentSheet,PrivacySettingsView,ConverseView}.swift`, `Models/UserPreferences.swift`, `_shared/proxy.ts`, `_shared/speak_transcribe.ts`, migration | `proxy_test.ts` (consent gate), `speak_transcribe_test.ts`, Swift consent-gating tests | 1.5 d | Beta |
| **AS-3: manifest, strings, legal links** | `PrivacyInfo.xcprivacy`; the language-neutral microphone string, localised for 6 languages; Settings → Legal (Privacy, Terms, YouTube Terms, Google Privacy, support, version); the Welcome agreement footer with `legalAcceptedVersion`; the privacy-manifest lint | `ios/Okiri/PrivacyInfo.xcprivacy`, `project.pbxproj` (string keys), `Views/{WelcomeView,ProfileView}.swift`, `ios/tools/privacy_manifest_lint.py` | The lint in the harness; a copy test for the footer | 0.5 d | Beta |
| **AS-4: email sign-in and review account** | "Continue with email" (password plus magic link) in `SignInButtons`; `seed_review_account.ts`; internal-account exclusion in the dashboard views | `Services/AuthManager.swift`, `Views/WelcomeView.swift`, `backend/tools/seed_review_account.ts`, a measurement views migration | Swift auth-state tests; seed idempotency test | 1 d | Beta |
| **AS-5: age signal** | The Declared Age Range API behind `#available`; under-13 read-only mode; 13–17 teen defaults; an `age_gate_blocked` anonymous count | `Services/AgeSignal.swift`, `State/AppStore.swift`, `Services/Tuning.swift` | State tests with a stubbed provider | 1 d | Launch (beta if Texas testers) |
| **AS-6: ASO kit** | `marketing/aso/<locale>.json` for the 9 localisations in §2.2; a limits linter (name/subtitle 30, keywords 100, promo 170, description 4,000, no duplicate words between keywords and name/subtitle, no banned words); readiness-gated language names | `marketing/aso/*`, `marketing/aso/lint.ts` | The linter's own tests | 0.5 d plus owner review | Launch |
| **AS-7: YouTube compliance** | Referer/origin fix and UA removal (Y3); captions and controls moved outside the player frame (Y4, if the owner agrees); MFK exclusion (Y9); the one-autoplay and paywall-never-over-video tests (Y6, Y10); the compliance-audit application text | `Views/YouTubeEmbedView.swift`, feed card views, `_shared/youtube.ts`, `docs/youtube-audit-application.md` | `youtube_rules_test.ts` (MFK); Swift player-policy tests; a UI test for the frame size | 1.5 d (0.5 without Y4) | Y3 and Y9 beta; Y4 launch |
| **AS-8: takedown** | `takedown_requests` table, `takedown_item` RPC, outlet and channel blocklists in remote config (with FE-19) | Migration, `_shared/takedown.ts` | Deno and pg-check tests | 0.5 d | Launch |
| **AS-9: legal pages** | Publish the privacy policy and terms (from `docs/legal/*`) on `okiri.app` via the site generator, with versioned URLs (`/privacy/2026-12-08`) | The marketing site templates | A link check | 0.5 d | Beta (a temporary host is fine) |

**How to split the build across one engine wave:**
- **Agent A:** AS-1a + AS-1c (backend and worker).
- **Agent B:** AS-1b + AS-3 (iOS account and legal surfaces).
- **Agent C:** AS-2 (consent, both sides).
- **Agent D:** AS-4 + AS-7 (Y3, Y9).

AS-5, AS-6, AS-8, AS-9 and AS-7 Y4 follow in the next wave. They share no files with the first
four, except `ProfileView.swift` (B only) and `proxy.ts` (C only).

**Acceptance for the whole kit (beta gate):**
- A signed-in tester can delete their account and every server row goes.
- No AI call is made before consent.
- Privacy, terms and YouTube links are reachable in two taps.
- The manifest is present and linted.
- The demo account works on a fresh install.
- The player sends the app's own Referer.
- MFK videos are excluded.
- §4.3 is entered in ASC and matches the manifest.

---

## Appendix: as built in wave 4 (8 December 2026; packages AS-1a, AS-1b, AS-2, AS-3, AS-7 Y9, Y3 documented)

Everything below is code in the tree, tested on both sides. Nothing is deployed or applied by the package;
the lead deploys after review.

### Server (AS-1a, AS-2, Y9)

| Piece | Where | Notes |
|---|---|---|
| Migration (additive) | `backend/migrations/0021_app_store_blockers.sql` | `account_deletions`, `user_consents`, `ai_reports`; `delete_user_data`, `delete_install_data`, `delete_user_recordings`, `user_data_coverage()`; a daily `account-deletion-retry` pg_cron job (created only where pg_cron and pg_net exist). Service role only. Numbered 0021 (0019 and 0020 were taken when this was built). |
| Migration (destructive, **OWNER APPROVAL REQUIRED**) | `backend/migrations/0024_app_store_mfk_purge.OWNER_APPROVAL_REQUIRED.sql` | Purges made-for-kids videos already in the pool at once. Without it they leave as the daily refresh reaches them. |
| `delete_user_data` | 0021 | Explicit deletes (events by user and the anonymous rows of the user's installs; `rewrite_usage` by subject; `ios_progress_snapshots`, compared as text because its live type is unknown; `speech.clips` rows, returning the bucket object names), then a **sweep of every base table in `public` and `speech` with a uuid `user_id` column**, so a table added later is covered by construction. One transaction. |
| Registry check | `tests/user_data_registry_test.ts` (every run) and `backend/tools/pg-check/run_account_deletion_check.sh` (Docker) | The static test scans every migration and the speech schema: a learner column not named `user_id` (a foreign key to `auth.users`, an install id, an owner/account/device reference, an email) fails until it is handled explicitly. The pg-check seeds two users and a guest across every learner table, deletes one, and asserts zero rows left, the others untouched, and `user_data_coverage()` with nothing uncovered. |
| `delete-account` | `functions/delete-account`, `_shared/account_deletion.ts` | Order: audit row → Apple revocation (never blocking) → `delete_user_data` → storage objects → speech worker (off until AS-1c: `OKIRI_SPEECH_DELETE_ENABLED`) → `auth.admin.deleteUser` (hard) → audit row done. A data failure deletes nothing and answers 503. A later-step failure answers `finishing` (7 days) and the daily retry finishes it, then gives up after 7 days with a log line for the owner. The audit row keeps a peppered hash (`ACCOUNT_DELETION_PEPPER`, optional) and drops the user id once done. 5 calls an hour per user. |
| `delete-install-data` | `functions/delete-install-data` | Anonymous (a guest's "Delete my data"): events with no user and that install id. 10 calls per IP per day, 5,000 for the service; fails closed. |
| Sign in with Apple revocation | `_shared/apple_auth.ts` | ES256 client secret via WebCrypto; `/auth/token` then `/auth/revoke`. **Inert until the owner sets** `APPLE_TEAM_ID`, `APPLE_KEY_ID`, `APPLE_PRIVATE_KEY` (the .p8, newlines may be escaped), `APPLE_CLIENT_ID` (the bundle ID). |
| AI consent check | `_shared/ai_consent.ts`; hook in `_shared/proxy.ts` (one line in `handleLlm` after validation, one in `handleStt` after the session check); `llm-proxy` and `stt-proxy` wrap their deps with `withAiConsent` (`_shared/app_store_runtime.ts`) | A call carrying the learner's own words (a guarded Kiri/scene call, the `x-okiri-learner-content: 1` header, every STT upload) needs a live `third_party_ai` row, or gets `403 {"error":"consent_required"}`. A caption translation or clip tagging needs none. Kill switch: the secret `AI_CONSENT_ENFORCE=off`. |
| `consent` function | `functions/consent` | Grant, withdraw, status. `audio_training` needs `adult: true`. |
| `ai-report` function | `functions/ai-report`, `_shared/ai_reports.ts` | Reason and SHA-256 of the reply; the text only when the learner ticks "Include the message". 20 a day per user. |
| Y9 made-for-kids | `_shared/youtube.ts` `admit()` and `stillAllowed()`, reason `made_for_kids` | Ingest and live search both go through `admit()`; the refresh drops stored ones. Tests in `youtube_rules_test.ts` (fr and xx). |

Every new function has `verify_jwt = false` in `config.toml` and authorises in code, and is in `deno.json`'s check task.

### Device (AS-1b, AS-2, AS-3)

- **Profile → Settings → "Privacy and legal"** (`PrivacyLegalView`): the AI services toggle, then Privacy Policy, Terms,
  YouTube Terms of Service, Google Privacy Policy, Help and support, and the version. Each link opens in Safari, two taps
  from Profile. The URLs are in `Tuning` (placeholders on `okiri.app` until the domain exists).
- **Profile → Account → "Delete account"** (guests: "Delete my data"), `DeleteAccountSheet` over `AccountDeletionFlow`:
  what goes, what stays, the timing, the subscription note with "Manage subscription", one confirmation, Apple's sheet
  again for a SIWA account (cancel still deletes). Nothing is wiped before the server confirms. After it: the feed
  cache, the caches folder (voice audio), privacy choices and the telemetry queue go, the install id is replaced, and
  cloud sync is cut at once (`CloudSync.setUser(nil)`), and when the sheet closes the session ends locally **without
  the backup upload** (`AuthManager.endSessionAfterDeletion`). The record is cleared by `clearForSignOut` and the app
  carries on as a fresh guest (the app is guest-first; there is no sign-in wall to land on). A guest's record is
  reset in place.
- **The AI consent sheet** (`AIConsentSheet`, the kit's copy) is presented over the top-most screen
  (`AIConsentPresenter`; Kiri and the scenes are full-screen covers) when `AIConsentGate`, run
  inside `ProxyClient.authorized`, refuses a call that would carry the learner's words. So no such call is signed before
  consent, whichever surface makes it (Kiri, scenes, scene hints, recaps and judges via `TalkModelClient`, the
  translator and scenario requests, speech-to-text). After "Allow" the learner repeats the action. The grant is
  recorded on the server once per account, before the first call.
- **Where consent lives:** `PrivacyStore` (its own defaults key), not `UserPreferences`. `AppStore.preferences` is nil
  until the onboarding asks for practice preferences, and setting it early would skip that ask. Consent is per person:
  it is cleared on an explicit sign-out or when another account takes over the device, and the server's
  `user_consents` row is what follows an account across devices.
- **"Report this reply"**: a long-press on a character's line in `ConverseView` (Talk and Text scenes) and in the
  feed's scene cards (`FeedSceneCards`) opens `AIReportSheet`.
- **The first screen's agreement line** (`LegalAgreementFooter`, Y1/Y2) is on the language screen and on Welcome.
  Choosing the target language records `legalAcceptedVersion` (`Tuning.legalTermsVersion`).
- **`PrivacyInfo.xcprivacy`** mirrors §4.3. The Okiri target is a synchronized folder, so the file is bundled without
  a project-file change. `ios/tools/privacy_manifest_lint.py` runs at the start of every harness run: it checks
  required-reason APIs against the code, no tracking, the collected types against §4.3's rows, every
  `NS*UsageDescription` key, and that the microphone string names no language.
- **The microphone string** is now language-neutral (§4.5 item 5). Its translations into the six interface languages
  are left to the native-language package (no target-language text is invented here).

### Y3 (embed origin and user agent): documented, not changed

The kit's replacement (a `Referer: https://<bundle-id>` request or a `loadHTMLString` page with that `baseURL`, the same
`origin`, and no `customUserAgent`) is the compliant shape. It is not a **safe** change for this week's beta:
- it has not been measured on a device, and the kit itself makes dropping the user agent conditional on measurement;
- YouTube's embed rejects some WebView configurations with player errors (configuration error 152/153 class) when the
  referrer or origin does not match what it expects, and this would break every video in the feed;
- the Referer is the bundle ID, which is still Owner decision 2 (it changes if the app moves to `app.okiri.ios`).

**For the owner,** in one device session after the bundle ID is final:
1. In `YouTubeEmbedView.setupWebView`, load `URLRequest(url:)` with `Referer: https://<bundle-id>` and
   `origin=https://<bundle-id>` in `embedURL`.
2. Play a Short, a clip and a music video.
3. Then remove `customUserAgent` and play the same three again.
4. Keep whichever of steps 2 and 3 plays, and record the result here. The caption overlay (Y4) is Owner decision 5 and
   was not touched.

### Not done in this package (for the next wave or the owner)

- **AS-1c** (the speech worker's per-user delete endpoint). The worker step is behind `OKIRI_SPEECH_DELETE_ENABLED`,
  off by default. No recording is kept before the training opt-in is offered.
- **The training opt-in UI** (`Tuning.aiTrainingConsentOffered = false`), "Delete my recordings" in Settings, and the
  `speak-transcribe` check of `audio_training` before `consent = 'training'`. The server side of the recordings scope
  is in `delete-account`.
- **`apple-notifications`** (SIWA server-to-server events; needed for Korea). Not built.
- **`prune_events`** and the 25-month retention job (Owner decision 10). Not built: a destructive retention job waits
  for the owner.
- **OpenRouter `provider.data_collection: "deny"`** (Owner decision 12) is a change in `validateLlm`, which belongs to
  the security package's `proxy.ts`. Not made here.
- **Knowing a subscriber on the device:** the app cannot tell yet (the monetization package lands StoreKit), so the
  subscription note shows to every signed-in learner (`hasStoreSubscription: nil`).
- **Existing installs** that chose a language before this build have no `legalAcceptedVersion`. The footer shows on
  the screens a new install sees; a one-time re-acceptance prompt for existing installs was not added.
- **A UI test** (Profile → Delete account → confirm → Welcome) needs the Xcode UI test target. The flow's state
  machine is tested on Linux (`AccountDeletionTests`).

### Deploy notes for the lead

1. Apply `0021_app_store_blockers.sql`.
2. Deploy `delete-account`, `delete-install-data`, `consent`, `ai-report`, `llm-proxy` and `stt-proxy`. The last two
   gain the consent check.
3. The secrets: the four `APPLE_*` (when the owner has the key) and `ACCOUNT_DELETION_PEPPER` (any long random
   string; optional).
4. **Order matters for live testers:** an app build without the consent sheet gets 403 on Kiri and speech once the
   proxies are redeployed. Either ship the build first, or set `AI_CONSENT_ENFORCE=off` until it is out, then remove
   it.
5. The MFK purge only with the owner's go-ahead.
