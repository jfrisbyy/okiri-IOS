# DRAFT: Okiri Privacy Policy

> **DRAFT. NOT LEGAL ADVICE.**
> - Prepared 8 December 2026 from a code audit (`docs/app-store-submission-kit.md` §4).
> - A qualified lawyer must review it before the public launch.
> - Placeholders in [BRACKETS] must be filled in.
> - Keep it in step with the App Store privacy label and `PrivacyInfo.xcprivacy`.
> - Before publishing, delete this box and every line marked "Editor's note".

**Last updated:** [DATE]
**Version:** [VERSION]

## 1. Who we are

Okiri ("Okiri", "we", "us") is a language-learning app made by **[LEGAL ENTITY NAME]**,
[REGISTERED ADDRESS].

**Contact:**
- Privacy questions: **[CONTACT EMAIL]** (for example privacy@okiri.app).
- EU representative: [EU REPRESENTATIVE, if required].
- UK representative: [UK REPRESENTATIVE, if required].

We are the "controller" of the personal data described here.

## 2. The short version

- **No ads, no tracking.** We don't sell your data. We don't share it for advertising, and we
  don't track you across other apps or websites.
- **Voice and chat go to AI services.** To run Kiri (our AI tutor), the speaking practice and
  speech recognition, we send your messages and recordings to AI providers, and only after you
  allow it.
- **We keep your recordings only if you opt in,** to help us build speech recognition for
  languages big tech doesn't serve. You can turn this off at any time.
- **You can delete your account in the app:** Profile → Settings → Account → Delete account.
  That deletes your data from our servers.
- **Search stays on your phone.** Your search history and the list of words you know stay on
  your phone.

## 3. What we collect, and why

### 3.1 Your account (only if you create one)

You can use Okiri without an account. If you sign in with Apple, Google or email, we receive:
- your **name**;
- your **email address**. With Sign in with Apple you can hide it, and we then get a relay
  address;
- your **profile picture link**, if your Google account has one;
- an **account ID**.

**Why:** to create and secure your account, to back up your progress and restore it on your
devices, and to contact you about your account.

### 3.2 Your learning

**What:**
- your progress: levels, words and grammar you've practised, mistakes, reviews, saved clips and
  scenarios;
- your settings and goals;
- the channels, news outlets and topics you follow.

**Why:** to teach you at the right level, to personalise your feed, and to sync between devices
when you're signed in.

### 3.3 How you use the app (usage data)

**What we record:** events such as:
- "card shown", "video watched", "word tapped" (we record the word's frequency band, **not the
  word**);
- "answer correct", "followed a channel";
- the app version and the platform.

**Identifiers:** a random **install ID** made by the app (not an advertising ID), plus your
account ID if you're signed in.

**What we never put in usage data:** what you type into search, or the list of words you know.

**Why:**
- to rank and improve your feed (for example, not showing you something twice);
- to measure whether people actually learn;
- to fix problems.

This is "analytics" and "personalisation", done by us, on our own servers.

### 3.4 Conversations with Kiri, and your answers

**What:** the messages you type or say to Kiri, and your answers in lessons, scenes and the
journal.

**Why:** to reply to you, check your answers and explain your mistakes.

**Where it goes:** to our AI providers (§5). We don't store your conversations on our servers
unless a feature says so (for example, Kiri's memory of your goals, which you can view and
delete).

> Editor's note: update this when FE-17 Kiri memory ships.

### 3.5 Your voice

**What:** when you tap the microphone, we record what you say.

**Why:** to understand you, give you feedback on your pronunciation, and let you talk to Kiri.

**Where it goes:**
- To a speech-recognition provider (§5), or to Okiri's own speech service (for some languages,
  for example Lingala and Haitian Creole).
- **We do not keep your recordings unless you opt in.**

**If you opt in** ("Help improve Okiri's recognition", 18+ only, off by default):
- We keep your recordings and their transcripts to train and test our speech models.
- We keep them until you turn the setting off, tap "Delete my recordings", or delete your
  account.
- The models we train are used to recognise speech. They don't identify you.

### 3.6 Purchases

If you subscribe, Apple processes the payment. We receive:
- your **subscription status** (plan, renewal date, trial, cancellation);
- the transaction IDs that Apple provides.

**What we don't receive:** your card details.

**Why:** to unlock paid features and to support you.

### 3.7 Search

**What:** when you search, the search text goes to our server, which fetches results (for
example, from YouTube).

**How it's kept:** we keep a short-lived, shared cache of popular searches **without any link to
you**. Your search history stays on your phone, and you can clear it there.

### 3.8 Support and feedback

If you send feedback or contact us, we keep your message, your email and the technical details
you include.

**Why:** to answer you and fix problems.

### 3.9 Crash and performance reports

If you enable sharing, Apple may share crash reports with us. We may also collect anonymous
performance data to fix bugs.

> Editor's note: confirm when beta-ops crash reporting ships, and whether it's linked to the
> account.

### 3.10 What we don't collect

- your precise or coarse location;
- your contacts or photos;
- health data;
- your advertising identifier.

Any context features, for example "you're commuting", are worked out **on your phone**, and the
raw location never leaves it.

> Editor's note: confirm when the wave-4 context signals ship.

## 4. Legal bases (EEA, UK and similar laws)

| Purpose | Legal basis |
|---|---|
| Account, sync, the features you use, AI replies, speech recognition | **Contract:** providing the service you asked for |
| Sending your messages and recordings to AI providers | **Contract**, plus the **permission** we ask for in the app before first use |
| Keeping recordings to train speech models | **Consent** (opt-in, 18+, withdrawable at any time) |
| Usage analytics, feed ranking, measuring learning, security, preventing abuse and cost misuse | **Legitimate interests** in running, improving and protecting Okiri. You can object (§8) |
| Subscription records | **Contract** and **legal obligation** (tax and accounting) |
| Service emails | **Contract** |
| Marketing emails | **Consent.** Unsubscribe with one tap |

## 5. Who we share data with

We share data only with service providers who process it for us, under contracts that limit
what they may do with it, and as the law requires.

| Provider | What they get | Why |
|---|---|---|
| **Supabase** (hosting, database, sign-in, server functions); region [REGION] | Everything we store | Runs Okiri's backend |
| **OpenRouter**, and the AI model providers it routes to (for example [LIST, e.g. Anthropic, OpenAI, Google]) | Your messages and answers, and the context needed to reply (your level and target language). Not your name or email | Kiri, scenes, corrections, lesson and article generation |
| **ElevenLabs** | Your voice recordings (for recognition) and the text we turn into speech | Speech recognition and voices |
| **[SPEECH HOST, e.g. Modal]** (our own speech service's servers) | Voice recordings for languages our own models handle | Speech recognition for under-served languages |
| **Google / YouTube** | When you play a video, YouTube's embedded player connects to YouTube directly and receives your device's IP address and the usual browser information. Our server also calls the YouTube API to find videos, without data about you | Showing videos |
| **Apple** | Sign in with Apple; payments | Sign-in, subscriptions |
| **Google** | Google sign-in (if you choose it) | Sign-in |
| [EMAIL PROVIDER] | Your email address, if you get emails from us | Service and (opt-in) marketing email |

**Our AI providers.** We ask them not to use your data to train their own models, and we route
requests to providers that commit to this where we can.

> Editor's note: state the truth after checking OpenRouter's `data_collection: deny` routing
> and the ElevenLabs plan terms.

A provider may keep data for a short time for security and abuse monitoring under its own
terms.

**YouTube.** Okiri uses YouTube API Services. By watching videos in Okiri, you also agree to
YouTube's Terms of Service (https://www.youtube.com/t/terms). See Google's Privacy Policy
(https://policies.google.com/privacy). You can revoke Okiri's access to YouTube data through
Google's security settings (https://security.google.com/settings/security/permissions), though
Okiri does not ask for access to your YouTube account.

**We also disclose data:**
- if the law requires it;
- to protect people's safety;
- to a successor if Okiri is sold or merged. That successor must honour this policy.

**We never sell personal data,** and we never share it for cross-context behavioural
advertising.

## 6. International transfers

Our providers may process data outside your country, including in the United States. Where the
law requires it, we use safeguards such as the European Commission's Standard Contractual
Clauses and the UK addendum.

## 7. How long we keep data

| Data | How long |
|---|---|
| Account and learning progress | Until you delete your account |
| Usage events | Up to 25 months, then only in aggregate form that doesn't identify you |
| Speech-session records (timings, no audio) | About 1 day |
| Recordings kept with your consent | Until you withdraw consent, delete them, or delete your account |
| Shared caches (search results, rewritten articles) | Days to weeks; not linked to you |
| Quality-check records for generated content (no user ID) | 6 months |
| Subscription records | As long as tax and accounting law requires |
| Support messages | 2 years after the conversation ends |
| Deletion records (a one-way hash, so we can prove we deleted your data) | 3 years |

## 8. Your rights and choices

**In the app:**
- **Delete your account:** Profile → Settings → Account → Delete account. We delete your account
  and the data linked to it from our servers straight away. Recordings held by our speech
  service are deleted within 7 days.
- **Guests:** Profile → Delete my data deletes your device's usage data from our servers.
- **Recordings:** Settings → Privacy → Help improve recognition (turn it off) and "Delete my
  recordings".
- **AI permission:** Settings → Privacy. Without it, AI features stay off. The feed and videos
  still work.

**By email** to [CONTACT EMAIL], depending on where you live, you can:
- get a copy of your data;
- correct it;
- delete it;
- restrict or object to processing;
- move it to another service.

We answer within one month. We won't treat you differently for using these rights.

**Complaints:**
- EEA: your local data protection authority.
- UK: the ICO.
- US states with privacy laws: you may appeal a refusal by replying to our answer.

**California and other US states.** We don't sell or "share" personal information for
cross-context behavioural advertising. We don't use sensitive personal information to infer
characteristics about you.

## 9. Children

Okiri is for people **13 and older** (or older where local law requires). It is not directed to
children under 13.

If your device tells us you are under 13, Okiri's account and AI features stay off. If we learn
that we've collected personal data from a child under 13 without a parent's consent, we delete
it.

Parents can contact [CONTACT EMAIL].

The training opt-in for recordings is only offered to people who confirm they are 18 or older.

## 10. Security

We protect your data:
- in transit (HTTPS);
- at rest (our providers' encryption);
- by access controls: each person can reach only their own data, and API keys are kept on our
  servers, not in the app.

No system is perfect. If a breach affects you, we'll tell you as the law requires.

## 11. Changes

If we change this policy in a way that matters, we'll tell you in the app before the change
takes effect. The date at the top shows the latest version.

## 12. Contact

[LEGAL ENTITY NAME], [REGISTERED ADDRESS], [CONTACT EMAIL].
