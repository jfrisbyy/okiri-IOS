# App Privacy answers ("nutrition label"), ready to copy

Where: App Store Connect → Apps → Okiri → **App Privacy** (left sidebar, under "Trust & Safety" or "General" depending
on the page version) → **Get Started** / **Edit**.

Derived from a code audit of the app and backend on 8 December 2026, re-checked on 9 December 2026, and matched to
the app's privacy manifest (`ios/Okiri/PrivacyInfo.xcprivacy`) and `docs/app-store-submission-kit.md` §4.3. Re-check
this page when you add an SDK, a new kind of data, crash reporting, paid plans, or the recordings opt-in.

Okiri is for adults **18 and over** (Okiri Kids is a separate app and needs its own answers). The launch build is
free: no StoreKit products, no subscriptions.

## Step 1: "Do you or your third-party partners collect data from this app?"

**Yes, we collect data from this app.**

## Step 2: tick these data types (and only these)

| Category → Data type | Tick? | Why (where in the app) |
|---|---|---|
| Contact Info → **Name** | ✅ | Sign in with Apple / Google may share it |
| Contact Info → **Email Address** | ✅ | Sign-in (may be an Apple relay address) |
| Contact Info → Phone Number, Physical Address, Other Contact Info | ❌ | |
| Health & Fitness | ❌ | |
| Financial Info (Payment Info, Credit Info, Other) | ❌ | Apple handles payment; we never see card details |
| Location → Precise Location, Coarse Location | ❌ | No location APIs. The news "country" is the phone's region *setting* or a choice the learner makes, counted without any identifier |
| Sensitive Info | ❌ | |
| Contacts | ❌ | |
| User Content → Emails or Text Messages | ❌ | |
| User Content → Photos or Videos | ❌ | |
| User Content → **Audio Data** | ✅ | Voice recordings sent for speech recognition (ElevenLabs, or Okiri's own speech service). The transcript is kept on Okiri's speech service only until it is delivered, and deleted within 24 hours |
| User Content → Gameplay Content | ❌ | |
| User Content → Customer Support | ❌ | Support is by email, outside the app |
| User Content → **Other User Content** | ✅ | Messages to Kiri and scenes, typed answers, translations requested, "Report this reply" (optional message text), Kiri's memory |
| Browsing History | ❌ | |
| **Search History** | ✅ | Video searches go to our server (and, without identifiers, to YouTube). Web searches go to our server, then to **Perplexity through OpenRouter**, without a user ID or install ID. Web search is not behind the AI consent prompt; the privacy policy §3.7 says so |
| Identifiers → **User ID** | ✅ | Account ID |
| Identifiers → **Device ID** | ✅ | The app's random install ID (not the advertising ID) |
| Purchases → **Purchase History** | ✅ (conservative) | No purchases in the launch build. Declared because the privacy manifest declares it and the app still has the (switched-off) entitlement code. You may untick it, but then remove it from the manifest in the same release |
| Usage Data → **Product Interaction** | ✅ | Usage events (cards shown, watch time, taps, answers, follows) |
| Usage Data → Advertising Data | ❌ | No ads |
| Usage Data → Other Usage Data | ❌ | Covered by Product Interaction |
| Diagnostics → Crash Data, Performance Data, Other Diagnostic Data | ❌ | No crash or performance SDK in the app. Apple's own opt-in crash reports are collected by Apple, not by Okiri |
| Surroundings, Body | ❌ | |
| **Other Data** → Other Data Types | ✅ | Learning progress, level, vocabulary model, settings and preferences (the cloud backup) |

## Step 3: for each ticked type, answer the three questions

"Used for tracking" is **No** for every type. Okiri has no ads, no ad SDKs, no data brokers, and no App Tracking
Transparency prompt.

| Data type | Purposes (tick these) | Linked to the user's identity? | Used for tracking? |
|---|---|---|---|
| Name | App Functionality | **Yes** | **No** |
| Email Address | App Functionality | **Yes** | **No** |
| Audio Data | App Functionality, Other Purposes ¹ | **Yes** | **No** |
| Other User Content | App Functionality, Product Personalization | **Yes** | **No** |
| Search History | App Functionality | **No** ² | **No** |
| User ID | App Functionality, Analytics | **Yes** | **No** |
| Device ID | App Functionality, Analytics | **Yes** | **No** |
| Purchase History | App Functionality | **Yes** | **No** |
| Product Interaction | App Functionality, Analytics, Product Personalization | **Yes** | **No** |
| Other Data Types | App Functionality, Product Personalization | **Yes** | **No** |

¹ The privacy manifest declares "Other Purposes" for audio, ahead of the planned recordings opt-in (model
improvement, adults only, off by default, opt-in). The app does not offer the opt-in yet, and Okiri does **not** keep
recordings today. The server enforces it: `speak-transcribe` keeps a chunk only for a signed-in learner with a live
training consent row in `user_consents`; a `consent=training` flag from the app alone is sent as `none`. Declaring
the extra purpose is the conservative choice and keeps the label and the manifest identical. Keep the three in step:
this label, the manifest, and the server check. If you prefer to declare only App Functionality, change the manifest
in the same release.
² Search text is stored only in a shared cache with no user ID (web search results for 72 hours). The per-install,
per-user and per-IP counters hold no text. Web search text is also sent to Perplexity through OpenRouter, with no
user ID or install ID.

"Linked" is answered **Yes** conservatively for Audio and Other User Content: Okiri sends them to providers without
a name or user ID, but the requests come from a signed-in session, and the speech service keeps session records
keyed to the account.

## Step 4: publish

Click **Publish** at the top right of the App Privacy page. The summary should read:

- **Data Used to Track You:** none.
- **Data Linked to You:** Contact Info, User Content, Identifiers, Purchases, Usage Data, Other Data.
- **Data Not Linked to You:** Search History.

## Also on the App Privacy page

- **Privacy Policy URL:** `https://okiri.app/privacy`
- **User Privacy Choices URL** (optional): `https://okiri.app/delete-account`

## When to update this

- Crash reporting or MetricKit upload ships → add Diagnostics (recommend not linked).
- The recordings opt-in ships → Audio stays as above; update the privacy policy section 3.6 first, and make sure the
  server's `user_consents` check is live.
- Paid plans ship → Purchase History stays ticked; update the privacy policy §3.9 and the terms §5 first.
- Lifecycle or marketing email from the app ships → add "Developer's Advertising or Marketing" to Email Address.
- Any third-party SDK is added → re-audit; most analytics or attribution SDKs change these answers.
