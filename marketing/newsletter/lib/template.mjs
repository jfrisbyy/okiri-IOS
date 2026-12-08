// The daily phrase email: HTML (table layout, inline styles, 600 px, works in Gmail, Apple Mail
// and Outlook) and plain text, in the Okiri look. Footer compliance (unsubscribe, postal
// address, why you get this, view in browser) uses the provider's merge tags.
import { esc } from "../../site/lib/util.mjs";

const ACCENT = "#FF6A1A";

function button(href, label) {
  return `<table role="presentation" cellspacing="0" cellpadding="0" border="0" style="margin:8px 0"><tr><td style="border-radius:999px;background:${ACCENT}"><a href="${esc(href)}" style="display:inline-block;padding:13px 26px;font:600 16px/1 Helvetica,Arial,sans-serif;color:#ffffff;text-decoration:none;border-radius:999px">${esc(label)}</a></td></tr></table>`;
}

export function footerParts(issue, { cfg, provider, postalAddress }) {
  return {
    why: `You get this because you signed up for the ${issue.lang_name} phrase of the day on ${cfg.site.brand}.`,
    unsubscribe: provider.unsubscribe_tag,
    browser: provider.browser_tag,
    address: postalAddress || "[postal address missing: set the env var named in newsletter.postal_address_env]",
    sender: cfg.newsletter.sender_name,
  };
}

export function renderHtml(issue, { cfg, provider, postalAddress }) {
  const f = footerParts(issue, { cfg, provider, postalAddress });
  const sections = issue.sections.map((s) => `<tr><td style="padding:14px 0;border-top:1px solid #ECE6DF">
<p style="margin:0 0 4px;font:600 12px Helvetica,Arial,sans-serif;letter-spacing:.06em;text-transform:uppercase;color:#C24A06">${esc(s.kind === "story" ? "Today's story" : s.kind === "game" ? "Daily game" : "Also new")}</p>
<p style="margin:0 0 4px;font:700 18px/1.3 Helvetica,Arial,sans-serif;color:#141416"><a href="${esc(s.url)}" style="color:#141416;text-decoration:none">${esc(s.title)}</a></p>
<p style="margin:0;font:400 15px/1.5 Helvetica,Arial,sans-serif;color:#5E5E66">${esc(s.text_en)} <a href="${esc(s.url)}" style="color:#C24A06">Read</a></p></td></tr>`).join("");
  const ex = issue.phrase.example ? `<p style="margin:14px 0 0;font:400 16px/1.5 Helvetica,Arial,sans-serif;color:#141416"><span lang="${esc(issue.lang)}" style="font-weight:700">${esc(issue.phrase.example.t)}</span><br><span style="color:#5E5E66">${esc(issue.phrase.example.en)}</span></p>` : "";
  return `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="color-scheme" content="light only"><title>${esc(issue.subject)}</title></head>
<body style="margin:0;padding:0;background:#FFFBF7">
<div style="display:none;max-height:0;overflow:hidden;opacity:0">${esc(issue.preheader)}</div>
<table role="presentation" width="100%" cellspacing="0" cellpadding="0" border="0" style="background:#FFFBF7"><tr><td align="center" style="padding:24px 12px">
<table role="presentation" width="100%" cellspacing="0" cellpadding="0" border="0" style="max-width:600px">
<tr><td style="padding:0 4px 14px;font:800 20px Helvetica,Arial,sans-serif;color:#141416"><span style="display:inline-block;width:14px;height:14px;border-radius:7px;background:${ACCENT};vertical-align:middle"></span>&nbsp;${esc(cfg.site.brand)} <span style="font-weight:400;color:#5E5E66">· ${esc(issue.lang_name)} phrase of the day</span></td></tr>
<tr><td style="background:#141416;border-radius:20px;padding:28px 24px">
<p style="margin:0 0 6px;font:600 12px Helvetica,Arial,sans-serif;letter-spacing:.08em;text-transform:uppercase;color:${ACCENT}">${esc(issue.day)}${issue.phrase.register ? ` · ${esc(issue.phrase.register)}` : ""}</p>
<p lang="${esc(issue.lang)}" style="margin:0;font:800 32px/1.15 Helvetica,Arial,sans-serif;color:#ffffff">${esc(issue.phrase.t)}</p>
<p style="margin:10px 0 0;font:400 18px/1.4 Helvetica,Arial,sans-serif;color:#C9C9D1">${esc(issue.phrase.en)}</p>
</td></tr>
<tr><td style="background:#ffffff;border:1px solid #ECE6DF;border-radius:20px;padding:20px 24px;margin-top:12px">
<p style="margin:0;font:700 16px Helvetica,Arial,sans-serif;color:#141416">${esc(issue.phrase.title)}</p>${ex}
${button(issue.phrase.url, "See every way to say it")}
<table role="presentation" width="100%" cellspacing="0" cellpadding="0" border="0">${sections}</table>
</td></tr>
<tr><td align="center" style="padding:22px 8px">${button(issue.cta.url, issue.cta.text)}</td></tr>
<tr><td style="padding:8px 8px 0;font:400 12px/1.6 Helvetica,Arial,sans-serif;color:#8A8A93;text-align:center">
${esc(f.why)}<br>
<a href="${esc(f.unsubscribe)}" style="color:#8A8A93">Unsubscribe</a> · <a href="${esc(f.browser)}" style="color:#8A8A93">View in your browser</a> · <a href="${esc(issue.site)}" style="color:#8A8A93">More ${esc(issue.lang_name)} on the site</a><br>
${esc(f.sender)} · ${esc(f.address)}
</td></tr>
</table></td></tr></table>
</body></html>
`;
}

export function renderText(issue, { cfg, provider, postalAddress }) {
  const f = footerParts(issue, { cfg, provider, postalAddress });
  const lines = [
    `${cfg.site.brand} · ${issue.lang_name} phrase of the day · ${issue.day}`, "",
    issue.phrase.t, issue.phrase.en, "",
    ...(issue.phrase.example ? [`Example: ${issue.phrase.example.t}`, `         ${issue.phrase.example.en}`, ""] : []),
    `See every way to say it: ${issue.phrase.url}`, "",
    ...issue.sections.flatMap((s) => [`${s.kind === "story" ? "TODAY'S STORY" : s.kind === "game" ? "DAILY GAME" : "ALSO NEW"}: ${s.title}`, s.text_en, s.url, ""]),
    `${issue.cta.text}: ${issue.cta.url}`, "", "--",
    f.why, `Unsubscribe: ${f.unsubscribe}`, `View in your browser: ${f.browser}`, `${f.sender} · ${f.address}`,
  ];
  return lines.join("\n") + "\n";
}
