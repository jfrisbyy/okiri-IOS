# Okiri launch kit: domain, legal pages, App Store and YouTube

**What this is:** the clicks and answers that take Okiri from "code ready" to "okiri.app is live, the App Store
listing has every URL it needs, and the YouTube quota form can be filled in". Do the steps in order. Each one says
where to click, what to type, how long it takes, what it costs, and how you know it's done.

> **Not legal advice.** The Privacy Policy and Terms were written from a code audit, in plain English, to be
> accurate about what Okiri does today. Have a lawyer skim both before the public launch (a fixed-fee review is
> enough; see step 9). The open questions for that review are at the end of this page.

**Total:** about 2–3 hours of your time spread over a few days, plus waiting. **Money:** about $15 a year for the
domain and $99 a year for Apple, plus an LLC if you choose one.

---

## Step 1. Send Claude these answers (5 minutes) {#answers}

Copy this block, fill it in, and paste it back in chat. Claude puts the values in `web/company.json`, builds the
site and checks it. You don't need to edit any file yourself.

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
App Store link:      (leave empty for now; send it once the app is live)
TestFlight link:     (optional public beta link, e.g. https://testflight.apple.com/join/XXXX)
```

- **The mailing address is public.** It appears on the Privacy Policy and Terms, in the App Store's EU listing
  (step 6) and in newsletter footers. A PO box, a virtual mailbox or your LLC's registered-agent address is fine.
  Avoid your home address.
- **If you're not sure about individual vs LLC,** read step 2 first. You can start as an individual and switch
  later; the pages just need updating.

- [ ] **Done when** Claude replies that `node web/build.mjs` passes with your values.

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

- [ ] **Pick one** and tell Claude (it changes `legal_name` and `entity_description`).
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

The site is built from this repository (`web/`). Claude must have filled `web/company.json` (step 1) and the change
must be on the branch you deploy, or the build stops on purpose with "refusing to build".

- [ ] **Before the pages go public, ask Claude to confirm the backend matches them:** the account-deletion,
  guest-deletion, consent and report functions are deployed and their migration (0021) is applied, and the daily
  usage-event clean-up job is running. The policy describes these as working.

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

Every later push to the production branch redeploys the site automatically. To change any wording, ask Claude.

## Step 6. App Store Connect (30 minutes, after the Apple account is active) {#app-store}

Open https://appstoreconnect.apple.com → **Apps** → Okiri (create the app record first if needed;
`docs/app-store-submission-kit.md` §1.3 has the fields).

- [ ] **App Privacy** (sidebar) → **Privacy Policy URL**: `https://okiri.app/privacy`
  - Optional **User Privacy Choices URL**: `https://okiri.app/delete-account`
- [ ] **App Privacy → Data collection:** copy the answers from
  [`docs/launch-kit/app-privacy-labels.md`](app-privacy-labels.md), then **Publish**.
  - Done when the summary shows "Data Used to Track You: None".
- [ ] **The version page** (iOS App → the version, e.g. 1.0) → **App Information** box:
  - **Support URL:** `https://okiri.app/support`
  - **Marketing URL:** `https://okiri.app`
- [ ] **App Information** (sidebar) → **Age Rating** → **Edit**: answer as in
  `docs/app-store-submission-kit.md` §3.2 (the result should be **13+**). The site and Terms say 13+ too.
- [ ] **Account deletion** (Apple guideline 5.1.1(v)): already in the app at **Profile → Account → Delete account**.
  In **App Review Information → Notes**, say: "Account deletion: Profile → Account → Delete account. Web
  instructions: https://okiri.app/delete-account." (The full review notes draft is in the submission kit §10.2.)
- [ ] **Business** → sign the **Paid Apps agreement**, add tax and banking (needed before subscriptions work). Enrol
  in the **App Store Small Business Program** (15% commission): https://developer.apple.com/app-store/small-business-program/
- [ ] **Business → EU Digital Services Act:** declare yourself a **trader** (Okiri sells subscriptions). The
  address, phone and email you enter are **shown publicly** in the EU: use the same public address as step 1.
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
- [ ] **Done when** both URL settings are saved, the four Apple secrets are listed, and Google sign-in on a test
  device returns to the app.
- Skip anything else here. If "Continue with email" (magic links) is added later, revisit this step: the email link
  will need a redirect URL.

## Step 8. YouTube API quota application: later, in this order {#youtube}

**Don't submit yet.** The plan is in `docs/youtube-quota-application.md`; follow its pre-submission gate. The form
must describe the app as it is on the day you submit, so the order is:

- [ ] **1. Site live** (step 5): home page, `/privacy` and `/terms` reachable over HTTPS.
- [ ] **2. Store mode shipped in a TestFlight build** (the compliance changes in the quota doc's section 6.2).
- [ ] **3. Screencast and screenshots** from that build (the quota doc's sections 3.2 and 7).
- [ ] **4. Form**, with the answers in the quota doc's section 4.

**Homepage screenshot** (the form requires it): open https://okiri.app on a computer, make the window at least
1280×720, and capture a sharp PNG that shows, in one frame:

- the **Okiri** name at the top;
- the **Privacy Policy** link (in the footer, or "Questions? … · Privacy Policy");
- the **"Developed with YouTube"** line in the footer.

Name it `homepage-privacy-link-youtube-branding.png`. If the footer is below the fold, zoom the browser out until
the name and the footer fit. The site uses text attribution; if you want the official "Developed with YouTube"
artwork instead, ask Claude to add it from YouTube's Branding Guidelines (don't draw your own).

Also needed then: a screenshot of https://okiri.app/privacy/#youtube (the YouTube section) and the Terms printed
to PDF (browser → Print → Save as PDF).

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
- **Captions (Supadata):** disclosed as it works today. The YouTube quota doc's stance on whether to keep it is
  unchanged; update section 5 of the policy if store mode turns it off.
- **Age:** the app doesn't check age. The Terms say 13+ (and parent/guardian agreement under 18). Apple's Declared
  Age Range is planned (submission kit §3.4).
- **Liability cap** (USD 50 floor), **governing law and courts**, and whether to add an **arbitration** clause for
  US users (the draft recommends not to).
- **EU/UK representative** (Article 27) and whether the Terms need an EU-specific withdrawal-right paragraph for
  digital subscriptions bought through Apple.
