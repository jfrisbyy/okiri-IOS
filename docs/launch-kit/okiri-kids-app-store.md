# Okiri Kids: App Store listing, Kids Category answers and review notes

**What this is:** everything to paste into App Store Connect for the **Okiri Kids** app (target `OkiriKids`,
`ios/OkiriKids/`), checked against the code on `claude/p24-kids` on 9 December 2026. The grown-up app's kit is
`docs/app-store-submission-kit.md` and `docs/launch-kit/app-privacy-labels.md`; nothing here changes them.

**Tags.** **[code]** = checked in this repository (file named). **[A]** = an assumption or a recommendation, not a
fact; confirm it. **[I]** = from our earlier research docs (`docs/okiri-kids-spec.md` §1.2 tags its Apple quotes
[V]); re-check Apple's current pages before submitting. Not legal advice.

**Two states of the app.** Without a parent account (the default) the app sends nothing anywhere: everything stays
on the device. The optional parent account (built 10 Dec, `docs/plan-24h-status.md`: sign-in with a one-time
email code in the grown-ups area, device pairing with a short code, daily-count sync and weekly content packs from
Okiri's own backend) is the second state. The privacy label below has an answer for each state. **Submit the one that matches the build you
upload.** The privacy policy at https://okiri.app/kids/privacy already describes both ("if you don't connect an
account" / "if you choose to connect an account").

---

## 1. Listing text (English, U.S.)

Character limits: name and subtitle 30, promotional text 170, keywords 100, description 4,000. Counts below are
measured. French is the only language with checked content, so the listing names French only
(`KidsAppModel.availableLanguages` returns `["fr"]` [code]). Add a language to the listing only when its pack ships.

| Field | Text | Count |
|---|---|---|
| **Name** | `Okiri Kids: Learn French` | 24 |
| **Subtitle** | `First words, songs and games` | 28 |
| **Promotional text** | `Sing, play and teach the fox new French words. Short daily adventures that end when the fox goes to sleep. No ads, no chat and no links for kids.` | 145 |
| **Keywords** | `language,preschool,kindergarten,nursery rhymes,vocabulary,bilingual,listening,speaking,fox,games` | 96 |

- "Kids" in the name is allowed only in the Kids Category (guideline 2.3.8 [I]). If the app is ever taken out of
  the category, the name must change.
- No competitor names and no "free" in keywords (same rule as the grown-up app's kit §2.2). Words already in the
  name and subtitle (okiri, kids, learn, french, words, songs) are left out of keywords because Apple indexes the
  name and subtitle already [A].
- No claim of results ("fluent", "in 10 minutes a day") anywhere: the app makes none and the description must not.

**Description:**

```
Okiri Kids helps children aged about 4 to 12 learn their first words in French, with a friendly fox.

TODAY'S ADVENTURE
Every day there is a short path of games. When it's done, the fox goes to sleep. No streaks, no countdowns and no "one more go".

GAMES MADE FOR LITTLE LEARNERS
• Listen and tap: hear a word, tap the right picture.
• Memory match: find the pairs.
• Sing along: traditional French songs such as "Frère Jacques", with words that drop out for your child to sing.
• Teach the fox: the fox forgets a word and your child teaches it back.
• Build a sentence and listen and repeat, for older children.
• Home hunt: "Find something red!" No camera; your child just looks around and taps.
• A sticker book to fill.

FITS EVERY AGE FROM 4 TO 12
Pick an age group for each child. Pre-readers hear every instruction and never need to read. Older children see words and build short sentences.

FOR GROWN-UPS
Behind a grown-ups' question you can:
• add up to five children, each with a nickname and a picture;
• set daily play time, quiet hours and bedtime mode;
• turn speaking games on or off;
• see the words your child has proven, the songs they've learned and the minutes they played.

PRIVATE BY DESIGN
• Works fully without an account.
• Speech is recognised on the device only. Nothing is recorded or uploaded.
• No ads, no chat, no tracking, no third-party analytics.
• No links or purchases for children.
• We never ask for a child's full name, birthday, photo or location.
• Delete everything at any time from the grown-ups area.

Every French word and sentence comes from checked teaching material, and the songs are traditional public-domain texts with their sources credited in the app.

Privacy policy: https://okiri.app/kids/privacy
```

About 1,750 characters. Before upload, re-read it against the build: if the parent account ships, add one line
under FOR GROWN-UPS: "• sign in with your email, if you choose, to use the same profiles on all your family's devices."

**Owner choices that change this text [A]:** the fox's name (K2: the app says "the fox" until you pick one), any
price or subscription wording (the parent area shows "Coming soon" [code `ParentAreaView.swift`]; add Apple's
required subscription terms when a subscription ships), and more languages.

## 2. Category, age band and age rating

### 2.1 Category

- **Kids**, with one age band (2.2). In App Store Connect the Kids category is picked as the primary or the
  secondary category and then asks for the age band [I, developer.apple.com/app-store/kids-apps]. Recommended
  [A]: **Primary: Kids (6–8)**, **Secondary: Education**. Swap them if Apple's current form only offers the age
  band on one of the two; check the form.
- `LSApplicationCategoryType` in the build is already `public.app-category.education` [code
  `project.pbxproj`, OkiriKids target]. That key does not set the App Store category; App Store Connect does.

### 2.2 The age band: recommend **6–8**

Apple takes **one** band: 5 and under, 6–8, or 9–11 [I, spec §1.2]. Okiri Kids has three bands of its own,
chosen by the parent per child: **4–6, 7–9, 10–12** (`KidsAgeBand` [code `Engine/KidsModels.swift`]).

| Apple band | Fit with the app | For | Against |
|---|---|---|---|
| 5 and under | Our 4–6 band only | The pre-reader design (everything spoken, pictures, big targets) and the two songs suit it | Leaves out 7–12, two of our three bands; the sentence games and parent summary aimed at 7+ would look out of place to reviewers and parents in that shelf |
| **6–8** | Covers our 7–9 band and the top of 4–6 | The centre of 4–12 (the spec's choice, §5.3); first words in a second language is what parents of early readers look for; every game type in v1 works at these ages | 4–5 and 10–12 families find it outside their shelf (they can still search and download it) |
| 9–11 | Our 10–12 band and the top of 7–9 | Sentence blocks suit it | v1 content is first words and nursery songs; 9–11 children are likely to find it too young, which hurts ratings |

**Recommendation: 6–8.** The band is where the app appears in the Kids section; it does not stop anyone
downloading it [A]. Revisit when the content grows (for example 9–11 once kid news and longer stories exist).
Whether the band can be changed in a later version is not confirmed here [A]; check before choosing.

### 2.3 Age rating questionnaire [A, confirm on the live form]

Answer **None / No** to every content question (violence, profanity, mature themes, gambling, horror, medical,
alcohol, sexual content). Capabilities: **unrestricted web access: No** (no web views; the only links open
okiri.app in Safari from the grown-ups area [code]); **user-generated content: No**; **messaging or chat: No**;
**advertising: No**; **parental controls: Yes** (daily time, quiet hours, extra play, speaking games, bedtime
[code `Engine/KidsTimeLimits.swift`, `Views/Parent/ParentAreaView.swift`]); **age assurance: No**. This should give
the lowest rating (4+). Apple's rating system changed in 2025; use the current form's wording.

## 3. App Privacy label ("nutrition label")

### 3.1 Build without the parent account (v1 as built today)

**"Data Not Collected."** The app has no networking code; profiles, progress, the PIN hash and settings are saved
to a JSON file in Application Support on the device [code `Platform/KidsAppModel.swift`,
`Engine/KidsProgressStore.swift`]. Speech is recognised on the device and never stored [code
`Platform/KidsSpeech.swift`: `requiresOnDeviceRecognition = true`, buffers in memory only]. Apple's definition of
"collect" is transmitting data off the device in a way that you or partners can access it [I]; nothing is.

This matches the privacy manifest as it is: `NSPrivacyTracking` false, no tracking domains, no collected data
types, one required-reason API (UserDefaults, CA92.1) [code `Resources/PrivacyInfo.xcprivacy`].

### 3.2 Build with the optional parent account (sign-in, pairing, sync, weekly packs)

"Do you or your third-party partners collect data from this app?" **Yes.** Tick only these. For every one:
**Used for tracking: No. Linked to the user: Yes. Purpose: App Functionality** (no analytics, no product
personalisation for marketing, no advertising, no developer advertising).

| Category → type | Why | Source of truth |
|---|---|---|
| Contact Info → **Email Address** | The parent's email address (one-time code sign-in) | Supabase Auth (`KidsBackendClient`) |
| Contact Info → **Name** | The child's nickname. Apple's "Name" is "first or last name"; a nickname is often a first name, so tick it to be safe [A, lawyer to confirm] | `kids.child_profiles.nickname` [code 0044] |
| Identifiers → **User ID** | The parent's account ID and each child's random profile ID | `kids.families.user_id`, `kids.child_profiles.id` [code 0044] |
| Identifiers → **Device ID** | The random token a paired device gets (stored hashed on the server) [A: it is not a hardware ID, but it is a per-device ID, so tick it] | `kids.devices.token_hash` [code 0044] |
| Usage Data → **Product Interaction** | Minutes played per day | `kids.daily_progress.minutes` [code 0044] |
| Other Data → **Other Data Types** | Daily learning counts (words proven, songs learned, stories finished), age band, language, avatar, parent controls, family time zone, the notice-acceptance record | `kids.daily_progress`, `kids.parent_controls`, `kids.consent_records`, `kids.families.time_zone` [code 0044] |

**Do not tick:** Audio Data (never leaves the device), Location (no location APIs; the IP address is not used to
locate anyone), Contacts, Photos or Videos, Search or Browsing History, Purchases (until a subscription ships; then
re-check), Diagnostics (no crash SDK; Apple's own crash reports are Apple's), Advertising Data, Health, Financial,
Sensitive Info, Gameplay Content, Customer Support, Other User Content.

**The privacy manifest must change in the same build** (the file's own header says so). Add to
`NSPrivacyCollectedDataTypes`, each with `NSPrivacyCollectedDataTypeLinked` true,
`NSPrivacyCollectedDataTypeTracking` false and purpose `NSPrivacyCollectedDataTypePurposeAppFunctionality`:
`NSPrivacyCollectedDataTypeEmailAddress`, `NSPrivacyCollectedDataTypeName`, `NSPrivacyCollectedDataTypeUserID`,
`NSPrivacyCollectedDataTypeDeviceID`, `NSPrivacyCollectedDataTypeProductInteraction`,
`NSPrivacyCollectedDataTypeOtherDataTypes`. Keep `NSPrivacyTracking` false and the tracking-domains array empty.
This doc does not edit the manifest, because today's build collects nothing.

**Consistency check (all three must say the same):** this label, the manifest, and
`docs/legal/kids-privacy-policy.md` §5.1. If the sync package sends anything else (for example per-word results,
the child's name in full, or a push token), stop and update all three first.

## 4. The parental gate (for the review notes and for parents)

- **Where:** a lock button labelled "For grown-ups". It is big and centred on first run (no children yet), and a
  small lock icon on the profile picker and on the fox's sleep screen [code `Views/KidsRootView.swift`,
  `Views/ProfilePickerView.swift`, `Views/SleepView.swift`, `Views/Parent/ParentEntryButton.swift`].
- **What:** an adult-level task, one of two kinds, answered on the app's own digit keypad (no system keyboard):
  **arithmetic**, "Enter 7 × 8 + 4", or **number words to digits**, "Type sixty-three in digits". Every answer has
  two digits. A wrong answer gets a fresh question; **three wrong answers pause the gate for 60 seconds** ("Let's
  take a short break") [code `Engine/ParentalGate.swift`, `KidsTuning.gateMaxFailures = 3`,
  `gateLockoutSeconds = 60`].
- **For pre-readers:** when the gate opens the fox says "This part is for grown-ups. Please ask a grown-up to
  help!" (on-device voice), never the answer [code `ParentalGateChallenge.spokenPrompt`].
- **Optional parent PIN:** offered once after the first pass ("Set a PIN" / "Not now"); if set, asked after the
  question. Stored only as a salted, iterated SHA-256 hash on the device [code `ParentalGate.swift`].
- **The gate guards:** the whole grown-ups area: children's profiles, controls, the microphone permission, the
  links (privacy policy, help), "Open Settings", the subscription row and "delete all data". The gate opens in a
  full-screen cover and the parent area replaces it in the same cover, so the area is never shown without the gate
  [code `ParentEntryButton.swift`, `ParentFlowView`].
- The gate is not parental consent (guideline 5.1.4 [I]); the privacy policy says so in §3.

## 5. Guideline 1.3 and 5.1.4 checklist, mapped to the code

All paths are under `ios/OkiriKids/` unless shown. The safety lint `ios/tools/kids_safety_lint.py` runs first in
every Kids harness run (`bash ios/tools/kidsbuild/run.sh`) and in the Kids build workflow.

| Rule | How the app meets it | Where |
|---|---|---|
| 1.3: no links out of the app except behind a parental gate | `Link`, `openURL` and `UIApplication.shared.open` are allowed only in `Views/Parent/` (lint `FREE_TEXT_OR_LINK`); the parent area is reachable only through the gate. Links go only to okiri.app; "Open Settings" is the iOS Settings app | `Views/Parent/ParentAreaView.swift` (`aboutSection`, `speakingSection`), `ios/tools/kids_safety_lint.py` |
| 1.3: no purchasing opportunities for children | No StoreKit in the target today; the only subscription mention is a "Coming soon" row inside the parent area. A future subscription must live there too | `ParentAreaView.swift`; lint import allowlist `ALLOWED_IMPORTS` |
| 1.3: no other distractions (ads, notifications, chat) | No ads, no `UserNotifications`, no chat, no free text from the child (text fields only in `Views/Parent/`), no web views, no YouTube, no search | lint vendor list and import allowlist; `docs/okiri-kids-v1-build.md` §1 |
| 1.3: no third-party analytics or advertising | The Kids target has **no package dependencies** (lint checks the project file); the lint rejects analytics/ad/AI vendor names (Firebase, Sentry, Mixpanel, AdMob, ElevenLabs, OpenRouter and others) and `ASIdentifierManager`, `ATTrackingManager`, `identifierForVendor` | `ios/tools/kids_safety_lint.py` (`VENDOR_TOKENS`), `ios/Okiri.xcodeproj/project.pbxproj` |
| 1.3 / 5.1.4: no personal or device information to third parties | Today: no network code. With sync: the only hosts allowed are okiri.app and Okiri's own Supabase project (`ALLOWED_HOSTS`); the backend function never calls a third-party API and accepts **counts only** from devices (`device_progress` rejects any other field) | lint `ALLOWED_HOSTS`; `backend/supabase/functions/kids/handler.ts` (`deviceAction`) |
| 5.1.4: speech/audio | On-device recognition only, buffers in memory, no `AVAudioRecorder` (lint), nothing written to disk; mic and speech permission requested only from the parent area, off by default | `Platform/KidsSpeech.swift`; `KidsControls.defaults` (`microphoneAllowed: false`) in `Engine/KidsTimeLimits.swift`; `ParentAreaView.swift` (`microphoneAllowed`) |
| 5.1.4: ask for birthdate and parental contact only to comply with law | No birthday is ever asked; the parent picks an age group. A child profile is nickname, avatar, band, language | `Views/Parent/ChildEditorView.swift` ("We never ask for a birthday"), `Engine/KidsModels.swift`; server checks in `backend/migrations/0044_kids_family.sql` (`kids.child_profiles`) |
| 5.1.4: comply with COPPA / GDPR | Children's privacy policy and parent notice at https://okiri.app/kids/privacy; consent receipt recorded when a signed-in parent creates a profile (`parent_account`, notice version 1); 90-day retention for per-day rows (daily `pg_cron` job); deletion through `delete_family` and the account's `delete_user_data` | `docs/legal/kids-privacy-policy.md`; 0044 (`kids.consent_records`, `kids_prune_progress`, `kids_delete_user_family`); `handler.ts` |
| No camera, location, contacts, photos, tracking prompt | Lint rejects those Info.plist keys; the target has only the microphone and speech-recognition usage strings | lint `FORBIDDEN_PLIST_KEYS`; `project.pbxproj` (OkiriKids build settings) |
| Privacy manifest | No tracking, no tracking domains; collected types per §3 | `Resources/PrivacyInfo.xcprivacy` |
| 5.1.1(v): account deletion in the app | **Required once the parent account ships**: the parent area must offer deleting the account's Kids data from the server (the backend has `delete_family`). Today there is no account, and "Delete all Okiri Kids data on this device" exists | `ParentAreaView.swift`; `handler.ts` (`delete_family`) |
| 4.8: Sign in with Apple | The parent account signs in with a first-party one-time email code (no third-party or social login), so 4.8 does not apply [A: confirm with Apple's current text]. Adding Sign in with Apple later needs the entitlement on the Kids target and the capability on the App ID | `KidsBackendClient`, `FamilyAccountViews` |
| 2.3.8: "Kids" in the name | Needs the Kids Category (§2) | — |

## 6. Review notes (App Review Information → Notes)

Paste this, after filling the brackets. About 2,500 characters with the bracketed parts (limit 4,000).

```
Okiri Kids is a French vocabulary app for children aged about 4 to 12, submitted to the Kids Category.

NO ACCOUNT NEEDED. The app works fully without signing in. There is no child account and no demo account is needed. A parent can optionally sign in with their email (a one-time code) in the grown-ups area to sync profiles between the family's devices; every feature works without it.

REACHING THE GROWN-UPS AREA (parental gate)
1. On first launch the fox says "Hi! Ask a grown-up to set me up." Tap "For grown-ups".
2. Answer the question on the keypad and tap OK. It is either a sum ("Enter 7 × 8 + 4" → 60) or a number in words ("Type sixty-three in digits" → 63). Three wrong answers pause the gate for one minute.
3. You'll be offered an optional PIN once. Tap "Not now".
Later, the grown-ups area is the small lock icon on the profile screen and on the sleep screen.

DEMO
1. In the grown-ups area tap "Add a child", type any nickname (e.g. "Sam"), pick a picture, an age group (try 4–6 and 7–9) and French. Save, then tap Done.
2. Tap the child's picture to start Today's adventure (6–10 short games). At the end the fox goes to sleep. To play again the same day: grown-ups area → the child → "Allow extra play" → "Give … more minutes now".
3. Speaking games are off by default. To try them: grown-ups area → the child → "Speaking games". This is the only place the app asks for microphone and speech recognition permission. Recognition runs on the device only (requiresOnDeviceRecognition); nothing is recorded or sent. If the device has no on-device French recogniser, the games use taps.
4. Grown-ups area → "Your family's data" explains the privacy model; "Delete all Okiri Kids data on this device" removes everything.
5. Grown-ups area → "Family account" → "Sign in with your email" (a code is emailed; this device is linked) → "Pair another device" shows a code to enter on a second device. "Delete the family account" also deletes the family's data on our server.

KIDS CATEGORY
No ads, no third-party analytics or SDKs, no web views, no chat, no user content, no purchases. Links (privacy policy, help) open okiri.app and exist only in the grown-ups area. Voices are bundled audio or the device's own text-to-speech. [If the parent account is in this build: The only server is our own backend; it receives a nickname, avatar, age group, language and daily counts, nothing else.]

Privacy policy: https://okiri.app/kids/privacy
Contact: [NAME], [PHONE], [EMAIL]
```

Before pasting, re-check every label against the build ("For grown-ups", "Add a child", "Not now", "Allow extra
play", "Speaking games", "Your family's data" are the labels on this branch [code]); the bracketed labels come from
the parent-account package.

## 7. Screenshots plan

- **Sizes [I, check App Store Connect's current list]:** the target runs on iPhone and iPad
  (`TARGETED_DEVICE_FAMILY = "1,2"` [code]), so both sets are needed: iPhone 6.9" (1320 × 2868, portrait; the app
  is portrait-only on iPhone [code]) and iPad 13" (2064 × 2752). Up to 10 per set; aim for 6.
- **No real children, anywhere.** Capture from the Simulator with made-up nicknames ("Sam", "Lou", "Zoé"), emoji
  avatars from the app's set, and no photos of people, hands or faces. No real family names. Fox art only from
  the approved pose sheet (decision K2).
- **Order and screens** (each with one short caption in the top band):
  1. Today's adventure path with the fox: "A short adventure every day".
  2. Listen and tap (a picture grid): "Hear it, tap it".
  3. Sing-along on "Frère Jacques" with a dropped-out word: "Sing traditional French songs".
  4. Teach the fox: "Teach the fox a word".
  5. Sticker book: "Stickers, never streaks".
  6. The fox asleep (end of session): "Then the fox goes to sleep".
  7. Grown-ups: the parental gate keypad: "Settings stay behind a grown-ups' question".
  8. Grown-ups: a child's progress (words proven, minutes per day bars): "See what your child has learned".
- Captions are our own text, not French content; any French on screen comes from the bundled pack.
- No App Preview video in v1 [A]. If one is made later, same rules (no children, no voices but the app's own).

## 8. URLs for App Store Connect

| Field | Value | Status |
|---|---|---|
| Privacy Policy URL | `https://okiri.app/kids/privacy` | Built by `web/build.mjs` from `docs/legal/kids-privacy-policy.md` (test: `node web/test.mjs`). **Not live yet:** okiri.app currently serves the landing-only build, and the full build needs the owner's values (including the new phone number) in `web/company.json` |
| Support URL | `https://okiri.app/kids` [A] | Built (`web/content/kids.md`: contact emails and the policy link). The app's own "Help and contact" link points at `https://okiri.app/support`, the grown-up app's help page; consider changing it to `https://okiri.app/kids` |
| Marketing URL | optional; `https://okiri.app/kids` | Built |

## 9. Owner TODOs

1. **Bundle ID:** replace the placeholder `app.rork.apgxcsnbqfp5hbx27xamf.kids` with the real one, and register it
   in the Apple Developer account.
2. **Apple team:** set `DEVELOPMENT_TEAM` for the OkiriKids target (empty today [code `project.pbxproj`]).
3. **App Store Connect record:** new app, name and SKU, Kids category and age band (§2), primary language English
   (U.S.), copyright line, App Review contact (name, phone, email).
4. **Fill `web/company.json`,** including the new **`contact_phone`** (COPPA asks for the operator's phone number
   in the notice [I]), then deploy the full site build so `https://okiri.app/kids/privacy` is live **before**
   submitting.
5. **ElevenLabs:** no ElevenLabs audio in Okiri Kids unless ElevenLabs gives **written approval** for a
   child-directed app first (its terms prohibit apps directed at under-18s without it; `docs/kid-safe-voice-stack.md`
   recommends recorded voice actors instead). Today Kids uses none, and the safety lint rejects the name.
6. **Lawyer review** of `docs/legal/kids-privacy-policy.md` and this page before launch (questions in §10).
7. **Parent-account package:** before it ships, (a) show the notice and record acceptance before the first sync,
   (b) update the "Your family's data" screen, which says "Nothing… there's no account to make" today
   [code `ParentPrivacyView`], (c) make "Delete all" also call `delete_family` when signed in, (d) update the
   privacy manifest and the label (§3.2), (e) the sign-in is a one-time email code (email and account id only; the policy says so). If Sign in with Apple
   is added later, add what it provides to the policy, manifest and label.
8. **Fox name and art (K2)**, the app icon, and the age band (§2.2).
9. **Subscription:** if Okiri Kids gets one, it lives in the grown-ups area only, with Apple's subscription terms
   in the description, and the label gains Purchases.
10. **Written information security programme** for children's data (the 2025 COPPA amendments require one [I,
    spec §2.1]) and a **DPIA** (UK Children's Code standard 2 [I]). Neither exists yet.
11. **Deploy:** apply migration 0044 and the `kids` function only when you say so (HANDOVER: set `KIDS_PAIRING_KEY`
    first).

## 10. Open questions for the lawyer

1. **Verifiable parental consent (owner decision K3).** v1 records a signed-in adult's acceptance of the notice
   (`parent_account` method) and uses no other VPC method. With sync, we hold a child's nickname, a random profile
   ID, a device token and daily counts. Is that enough under COPPA as amended (internal-operations exception for
   persistent identifiers; is a nickname "personal information")? If not, which method (the backend has
   `email_plus` and `text_plus` slots in `kids.consent_records`)?
2. **Service providers.** Is Supabase (hosting) a "service provider" under COPPA and not a "third party" under
   Apple 1.3/5.1.4 ("may not send personally identifiable information or device information to third parties")?
   The policy says we share with no one except hosting processors.
3. **Hosting logs.** Supabase's platform logs may hold request IP addresses for its own retention period. The
   policy says "a short period set by the provider". Confirm the period on our plan and whether to name it.
4. **Lifetime totals.** Per-day rows go after 90 days but are folded into per-profile totals kept until deletion.
   Is that consistent with "no longer than reasonably necessary"?
5. **GDPR / UK.** The legal basis for the child's data when a parent connects (contract with the parent?
   legitimate interests? consent under Art. 8?), and whether we need an EU/UK representative. The policy's §13
   avoids naming a basis; add one after advice.
6. **UK Children's Code standard 11 (parental controls).** Parents see a progress summary. Must the child get an
   obvious sign that a parent can see their activity? The app shows none today.
7. **Phone number.** Confirm the notice must list a phone number (we added `contact_phone`), and whether a
   voicemail-only number is acceptable.
8. **One account for both apps.** The parent account lives in the same Supabase project as the grown-up app, so
   the same Apple ID may be one account in both. The policy says deleting the Okiri account also deletes the Kids
   family data (true in `delete_user_data` [code 0044]). Is anything else needed to keep the two separate?
9. **US state laws and app-store age laws** (for example the Texas and Utah app store accountability acts [I]) that may
   apply to a Kids Category app in 2026–2027.
10. **Policy change promise.** The policy promises to ask permission before collecting or sharing more about a
    child, and to tell parents before a sale moves their data under a different policy. Confirm the wording.
