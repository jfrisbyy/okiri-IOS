# Okiri launch kit: domain, legal pages, App Store and YouTube

**French adult launch.** Use the [release input checks](release-inputs.md), [18+ submission sheet](okiri-18-submission.md) and [YouTube quota draft](../youtube-quota-application.md) alongside these setup steps. The addresses and costs below are planning examples. Verify current requirements and account status before acting.

> **Not legal advice.** The Privacy Policy and Terms were written from a code audit, in plain English, to be
> accurate about what Okiri does today. Have a lawyer skim both before the public launch (a fixed-fee review is
> enough; see step 9). The open questions for that review are at the end of this page.

**Total:** about 2–3 hours of your time spread over a few days, plus waiting. **Money:** about $15 a year for the
domain and $99 a year for Apple, plus an LLC if you choose one.

---

## Step 1. Prepare the public details {#answers}

Use the [release input checks](release-inputs.md) with a local copy of `web/company.json`. Keep all credentials, reviewer details and private rights documents separate. Only approved public values belong on the website.

```
Legal name:          (your full legal name, or the LLC's exact registered name, e.g. "Okiri LLC")
Individual or LLC:   (individual / LLC; if LLC, the state it is registered in)
Based in:            (state and country, e.g. "Texas, USA")
Mailing address:     (one line; see the note below)
Phone number:        (for the Okiri Kids privacy notice: COPPA asks for one. A business or virtual number is fine)
Support email:       support@okiri.app   (keep this unless you want another)
Privacy email:       privacy@okiri.app   (keep this unless you want another)
Governing law:       (usually your state, e.g. "the State of Texas, USA")
Effective date:      (the day the pages go live, e.g. "15 January 2027")
Newsletter provider: (the actual service, or flag the newsletter for removal if absent)
App Store link:      (leave empty for now; send it once the app is live)
TestFlight link:     (optional public beta link, e.g. https://testflight.apple.com/join/XXXX)
```

- **The mailing address is public.** It appears on the Privacy Policy and Terms, in the App Store's EU listing
  (step 6) and in newsletter footers. A PO box, a virtual mailbox or your LLC's registered-agent address is fine.
  Avoid your home address.
- **If you're not sure about individual vs LLC,** read step 2 first. You can start as an individual and switch
  later; the pages just need updating.

- [ ] **Done when** the production website builder accepts the public values and the owner has reviewed the rendered pages.

## Step 2. Decide: individual or company (10 minutes to decide; an LLC takes days to ~2 weeks) {#entity}

This decides the seller name on the App Store and the name on the legal pages.

| | Individual | Organization (an LLC) |
|---|---|---|
| Seller name on the App Store | **Your personal legal name** | **"Okiri LLC"** (or your company's name) |
| What Apple needs | Your Apple Account and ID | A legal entity, a **D-U-N-S number**, a website on the company's domain, and authority to sign for it |
| How long | Usually a day or two | Forming the LLC: hours to days. D-U-N-S: days to about 2 weeks. Apple's review: a few days |
| Cost | $99/year (Apple) | $99/year + state filing fee (about $50–$500 one-time, plus yearly fees; some states charge much more) |
| Liability | Personal | Separated from you personally (ask an accountant or lawyer) |

**Recommendation:** if you want to ship the beta this month, enrol as an **individual** now. Form an LLC when
revenue or risk makes it worth it, then ask Apple to convert the account. If you already have, or quickly want, a
company, go **organization** from the start: it avoids a later change of seller name.

- [ ] Record the choice in `legal_name` and `entity_description`.
- [ ] *(LLC only)* **Form the LLC** on your state's Secretary of State website. Search "<your state> Secretary of
  State LLC filing", or start from the SBA's guide: https://www.sba.gov/business-guide/launch-your-business/register-your-business
  - Done when you have the filed Articles of Organization (or Certificate of Formation).
- [ ] *(LLC only)* **Get an EIN** (free, about 10 minutes online):
  https://www.irs.gov/businesses/small-businesses-self-employed/get-an-employer-identification-number
  - Done when you have the EIN confirmation letter (CP 575) on screen. Save it as a PDF.
- [ ] *(LLC only)* **Get a D-U-N-S number** through Apple's free lookup tool:
  https://developer.apple.com/enroll/duns-lookup/
  - Type the LLC's exact legal name and address. If it isn't found, submit the request; Dun & Bradstreet emails
    you. Done when you have a 9-digit D-U-N-S number.
- [ ] **Enrol in the Apple Developer Program** ($99/year): https://developer.apple.com/programs/enroll/
  - Sign in with the Apple Account you'll use for Okiri. Choose **Individual / Sole Proprietor** or
    **Organization**. For an organization, the website you give should be `https://okiri.app` (step 5 makes it
    live).
  - Done when https://developer.apple.com/account shows your membership as active.
- Switching later from individual to organization: contact Apple Developer Support at
  https://developer.apple.com/contact/ and ask to convert your membership.

## Step 3. Buy okiri.app on Cloudflare (10 minutes, about $15 a year) {#domain}

okiri.app was unregistered when checked on 8 December 2026. (okiri.com is taken.) `.app` domains only work over
HTTPS, which Cloudflare handles for you.

- [ ] Create a free Cloudflare account: https://dash.cloudflare.com/sign-up
  - Use an email you'll keep for years. Turn on two-factor login (profile icon → My Profile → Authentication).
- [ ] In the dashboard, open **Domain Registration → Register Domains**.
- [ ] Search **okiri.app**, click **Purchase**, choose **1 year** (or more), and fill in the registrant contact.
  - Cloudflare charges the registry's price with no markup: expect roughly $14–16 a year (check the price shown).
  - WHOIS privacy is automatic: your contact details are hidden from public lookups.
- [ ] Open **Domain Registration → Manage Domains → okiri.app** and make sure **Auto-renew** is on.
- [ ] **Done when** okiri.app shows as **Active** under Manage Domains, and also appears on your account's home page
  (Cloudflare adds the DNS zone for you).

Optional: also register `getokiri.com` or `getokiri.app` (unregistered on 8 December 2026) if you want them for
ads or redirects. Not needed for launch.

## Step 4. Email: support@ and privacy@ (15 minutes, free) {#email}

**Receive (free): Cloudflare Email Routing** forwards mail for your domain to your personal inbox.

- [ ] Dashboard → click **okiri.app** → **Email → Email Routing** → **Get started**.
- [ ] Add **support@okiri.app** → destination: your personal email. Repeat for **privacy@okiri.app** (same
  destination is fine).
- [ ] Click the verification link Cloudflare emails to your personal inbox.
- [ ] Click **Add records and enable** when Cloudflare offers to add the MX and SPF records.
- [ ] **Done when** an email you send to support@okiri.app from another account arrives in your inbox.

**Send as support@okiri.app (pick one, honestly compared):**

- **Simplest, free, receive-only:** reply from your personal address. Fine for a beta; it shows your personal email.
- **Free but fiddly:** Gmail → Settings → Accounts → **Send mail as** → add support@okiri.app. Gmail asks for an
  SMTP server, which Cloudflare doesn't provide. You need a separate SMTP relay with a free tier (for example Brevo
  or SMTP2GO), plus its DNS records (SPF/DKIM) in Cloudflare. About 30–45 minutes.
- **Paid, least hassle:** a real mailbox on your domain: Google Workspace (about $7–8 per user per month), Fastmail
  (about $5–6 per month) or Zoho Mail (has a free plan with web access only). These replace Email Routing: they
  give you their own MX records to add in Cloudflare (turn Email Routing off first). About 30 minutes.

Later, when you email learners who used Sign in with Apple's "Hide My Email": register okiri.app and your sending
address at Apple Developer → Certificates, Identifiers & Profiles → **Services** → **Sign in with Apple for Email
Communication**. Without it, Apple's relay drops your mail. It needs SPF (and ideally DKIM) for the service you send
from.

## Step 5. Put the site live on okiri.app (20 minutes, free) {#site}

The production builder requires the approved public values in `web/company.json` on the branch selected for deployment.

- [ ] Before publishing, check that the hosted backend matches the disclosures. Verify account and guest deletion, consent and reports, event cleanup, all active providers, caption retrieval, retention and withdrawal.

- [ ] Dashboard → **Workers & Pages** → **Create** → **Pages** tab → **Connect to Git**.
  - If you only see Workers options, look for **"Looking to deploy Pages? Get started"** at the bottom.
- [ ] Connect **GitHub**, allow access to the repository **jfrisbyy/okiri-IOS**, and select it.
- [ ] Set up the build exactly like this:

  | Field | Value |
  |---|---|
  | Project name | `okiri-site` |
  | Production branch | `main` (or the branch you release from) |
  | Framework preset | **None** |
  | Build command | `node web/build.mjs` |
  | Build output directory | `web/dist` |
  | Root directory (advanced) | leave empty |
  | Environment variables (advanced) | `NODE_VERSION` = `20` |

- [ ] Click **Save and Deploy**. Wait about a minute.
  - Done when the build log ends with "production build: 6 pages" and you get a `https://okiri-site.pages.dev`
    link that shows the Okiri home page.
- [ ] Open the project → **Custom domains** → **Set up a custom domain** → type `okiri.app` → **Continue** →
  **Activate domain**. Repeat for `www.okiri.app`.
- [ ] Send www to the main domain: okiri.app (zone) → **Rules** → **Redirect Rules** → **Create rule** → choose the
  template **"Redirect from WWW to root"** → **Deploy**.
- [ ] **Done when** https://okiri.app/privacy loads the Privacy Policy with your name and address, and
  https://www.okiri.app redirects to https://okiri.app. Also check /terms, /support and /delete-account.

Check automatic deployment settings before pushing later changes to the production branch.

## Step 6. App Store Connect (30 minutes, after the Apple account is active) {#app-store}

Open https://appstoreconnect.apple.com → **Apps** → Okiri (create the app record first if needed;
`docs/app-store-submission-kit.md` §1.3 has the fields).

- [ ] **App Privacy** (sidebar) → **Privacy Policy URL**: `https://okiri.app/privacy`
  - Optional **User Privacy Choices URL**: `https://okiri.app/delete-account`
- [ ] Review the [privacy labels](app-privacy-labels.md) against the signed app, embedded player, caption services and AI providers before publishing the verified answers.
- [ ] **The version page** (iOS App → the version, e.g. 1.0) → **App Information** box:
  - **Support URL:** `https://okiri.app/support`
  - **Marketing URL:** `https://okiri.app`
- [ ] **Age rating.** Answer the current questionnaire against the actual app and use the 18+ override in the [submission sheet](okiri-18-submission.md).
- [ ] **Account deletion.** Verify Settings → Account → Delete account and the guest deletion route. Match the review notes and public instructions.
- [ ] **Business.** The French candidate is free and has no purchases or trial. Verify applicable agreements and any trader declarations for the chosen territories using actual business details. Check which contact fields will be public.
- [ ] **Done when** none of these sections show a yellow warning, and the version page accepts **Add for Review**
  (you don't have to submit yet).

## Step 7. Supabase sign-in settings (5 minutes; only one setting needs the domain) {#supabase}

The app's sign-in doesn't send anyone to a web page on okiri.app: Sign in with Apple uses Apple's native sheet, and
Google sign-in comes back to the app through `okiri://auth-callback`. So there is nothing on the website to
configure. Two settings to check:

- [ ] Open https://supabase.com/dashboard/project/_/auth/url-configuration (pick the Okiri project).
- [ ] **Site URL:** `https://okiri.app` (replaces the default `http://localhost:3000`, which Supabase uses as a
  fallback link in its emails).
- [ ] **Redirect URLs:** make sure `okiri://auth-callback` is in the list (needed for Google sign-in). Add nothing
  else.
- [ ] **Sign in with Apple disconnect on deletion:** the Privacy Policy says deleting an account also asks Apple to
  disconnect Okiri. That only works once the four secrets `APPLE_TEAM_ID`, `APPLE_KEY_ID`, `APPLE_PRIVATE_KEY` (the
  `.p8` key) and `APPLE_CLIENT_ID` (the bundle ID) are set: Supabase → **Edge Functions → Secrets**. Ask Claude to
  walk you through creating the key (`docs/app-store-submission-kit.md` §1.2, item 8).
- [ ] On the signed device, verify Apple sign-in, guest merge and deletion. Verify redirect handling for each additional sign-in method enabled in the release.
- Skip anything else here. If "Continue with email" (magic links) is added later, revisit this step: the email link
  will need a redirect URL.

## Step 8. YouTube API quota evidence {#youtube}

The owner confirmed prior permission for the existing integrated player and timed captions. Keep this same presentation in the public app, review build, recordings and quota application. The permission document and scope details were not supplied here.

- [ ] Compare the actual grant and per-item rights privately with [the permitted uses to verify](../youtube-quota-application.md#1-decision-and-evidence). Include caption providers, caching, translation and downstream processing.
- [ ] Verify the live homepage, privacy, terms, support and deletion links and the attribution actually displayed. Compare all provider and retention disclosures with deployed behaviour.
- [ ] Check a signed build with `store_mode=false`, `captions_overlay=true` and `player_identity=honest`. Check a clean install, an upgrade and stale settings. Keep reverse videos off for release pending G09 and verify the job and app separately.
- [ ] Rehearse a [video withdrawal](../../backend/tools/video-rights/README.md), including cached copies and derived material.
- [ ] Record the actual overlays, controls, source links, missing-caption state and signed-out access. Reconcile the Cloud Console figures, accounting and requested limits. Use the [current quota application draft](../youtube-quota-application.md) for evidence and form preparation.
- [ ] Only attest to verified behaviour. Record the reviewed version and decision privately.

## Step 9. Optional, later {#later}

- [ ] **Lawyer skim** of `/privacy` and `/terms` before the public launch. Ask for a fixed fee. Bring the open
  questions below.
- [ ] **Trademark search** for "Okiri" (free, 15 minutes): USPTO https://tmsearch.uspto.gov/ , and for other
  markets WIPO's Global Brand Database https://branddb.wipo.int/ . Filing is a separate decision (US filing fees
  start at a few hundred dollars per class).
- [ ] **DMCA designated agent** (US copyright safe harbour): register at https://dmca.copyright.gov/ ($6, renew
  every 3 years). Then the Terms' copyright section can name the agent.
- [ ] **EU and UK representatives** (GDPR Article 27) if you have no office there, before marketing in Europe. Ask
  the lawyer; representative services charge a yearly fee.
- [ ] **Google Play** (if Okiri ever ships on Android): Play Console's Data safety form and its account-deletion
  URL field both reuse `https://okiri.app/privacy` and `https://okiri.app/delete-account`.

## If someone emails privacy@ asking to delete their account {#manual-deletion}

The app does this by itself. If a learner can't use the app:

1. Reply to confirm the request came from the account's email address (with Sign in with Apple, the relay address).
2. Supabase dashboard → **Authentication → Users** → search the email → copy the user's **UID**.
3. **SQL Editor** → run `select public.delete_user_data('<UID>');`
4. Back in **Authentication → Users** → the user → **Delete user**.
5. Reply "Done". The site promises 7 days and at most 30.

(Or ask Claude to do it for you through the Supabase connection.)

---

## Open questions for the lawyer and for Claude

These are places where the policy is written conservatively because the code can't settle them, or where a
decision is still yours:

- **Supabase region:** answered. The project is in us-east-1 (Northern Virginia, USA), and the policy now says so.
- **AI provider retention:** OpenRouter's "don't route to providers that store prompts" option is not switched on
  in the code yet (submission kit, Owner decision 12). ElevenLabs' retention depends on your plan. The policy only
  says providers handle data under their own terms. Tighten it once these are set.
- **Events retention:** the database deletes raw usage events after 180 days (the policy says "about 6 months").
  The submission kit's Owner decision 10 suggested 25 months. Keep 6 months, or change the code and the policy
  together.
- **Speaking-session records:** the clean-up function exists but no daily job runs it yet, so the policy says
  "until we clear them out, and at the latest when you delete your account".
- **Deletion record:** a one-way hash is kept with no end date. A lawyer may want a fixed period (for example
  3 years).
- **Subscription records after deletion:** the policy says they're kept for tax and accounting, unlinked from the
  account. Confirm the deletion sweep keeps them (the store tables use "set null" on the user), once StoreKit ships.
- **Captions.** Verify shared Supadata tracks, signed-in transcript cache, any Rork fallback, processing for lessons and translations, and actual retention. The shared cache prune in 0025 runs against expiry plus 30 days. Resolve any disagreement with the privacy text before publication.
- **Age.** The adult release is 18+. Confirm the age statement, store override and any additional requirements in the intended countries.
- **Liability cap** (USD 50 floor), **governing law and courts**, and whether to add an **arbitration** clause for
  US users (the draft recommends not to).
- **EU/UK representative** (Article 27) and whether the Terms need an EU-specific withdrawal-right paragraph for
  digital subscriptions bought through Apple.
