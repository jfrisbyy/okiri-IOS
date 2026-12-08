# Newsletter compliance checklist

`newsletter/lib/compliance.mjs` runs this on every issue; a required item that fails blocks the send.
The rules come from CAN-SPAM (US), the UK and EU e-privacy rules (PECR / ePrivacy with GDPR consent),
CASL (Canada), and Gmail and Yahoo's bulk-sender requirements (one-click unsubscribe, RFC 8058).

| Id | Required | Check | Why |
|---|---|---|---|
| `unsubscribe_html` | yes | The provider's unsubscribe merge tag is in the HTML footer | Every law above; Gmail/Yahoo bulk-sender rules |
| `unsubscribe_text` | yes | It is in the plain-text part too | Readers on text-only clients |
| `list_unsubscribe_header` | yes | The provider adds `List-Unsubscribe` and `List-Unsubscribe-Post: One-Click` | Gmail/Yahoo since 2024; Buttondown and Beehiiv add both |
| `postal_address` | yes | The sender's postal address (env `OKIRI_POSTAL_ADDRESS`) is in both parts | CAN-SPAM, CASL |
| `sender_identity` | yes | The sender name (`newsletter.sender_name`) is in both parts | CAN-SPAM, CASL: identify the sender |
| `why_you_get_this` | yes | "You get this because you signed up…" | Trust; fewer spam reports |
| `subject_honest` | yes | Subject present, ≤ `subject_max`, no fake `Re:`/`Fwd:` | CAN-SPAM: no deceptive subject lines |
| `preheader` | no | Preheader present and short | Deliverability, opens |
| `plain_text` | yes | A plain-text alternative of reasonable length | Deliverability; accessibility |
| `size` | yes | HTML ≤ `max_html_bytes` (100 kB) | Gmail clips larger messages and hides the footer with the unsubscribe link |
| `links_https` | yes | Every link is https or a provider merge tag | Security; link scanners |
| `tracked_cta` | yes | The app link goes through `/go/<lang>-newsletter/` | Attribution (plan §5.1), App Store campaign token |
| `images_alt` | yes | Every image has alt text | Accessibility; image-off clients |
| `gated_content` | yes | Every phrase and link comes from a published site page | Target-language text has passed two language reviews |
| `frequency` | yes | No issue already sent to this list today | Plan §9: at most 1 a day per language list |
| `double_opt_in` | yes | `newsletter.double_opt_in` is on (and the provider is set to confirm) | GDPR/PECR consent evidence; list quality |

Owner set-up before the first live send:
1. Pick the provider (`newsletter.provider`), create one list or tag per language, turn on double opt-in and the welcome email.
2. Add the API key through the secure form (env var `BUTTONDOWN_API_KEY` or `BEEHIIV_API_KEY` + `BEEHIIV_PUBLICATION_ID`).
3. Set `OKIRI_POSTAL_ADDRESS` (a business address or a registered PO box) and `OKIRI_NEWSLETTER_REPLY_TO`.
4. Authenticate the sending domain at the provider (SPF, DKIM, DMARC) once the domain is bought.
5. Add the privacy notice link to the site footer and the signup form once the privacy page exists.
