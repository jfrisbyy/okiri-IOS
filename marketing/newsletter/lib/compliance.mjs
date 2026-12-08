// The unsubscribe and footer compliance checklist, run on every issue before it can be sent
// (newsletter/COMPLIANCE.md explains each item). Required items block sending.
const HREF = /href="([^"]+)"/g;

export function checklist(issue, { html, text, cfg, provider, postalAddress, pages = [], sentToday = false }) {
  const n = cfg.newsletter;
  const items = [];
  const add = (id, label, ok, detail = "", required = true) => items.push({ id, label, ok: Boolean(ok), required, detail });
  add("unsubscribe_html", "One-click unsubscribe link in the HTML", html.includes(provider.unsubscribe_tag));
  add("unsubscribe_text", "Unsubscribe link in the plain text", text.includes(provider.unsubscribe_tag));
  add("list_unsubscribe_header", "List-Unsubscribe / one-click header (RFC 8058)", provider.list_unsubscribe !== false, "added by the provider on every send");
  add("postal_address", "Sender's postal address in the footer (CAN-SPAM)", postalAddress && html.includes(postalAddress.replace(/&/g, "&amp;")) && text.includes(postalAddress), postalAddress ? "" : `set ${n.postal_address_env}`);
  add("sender_identity", "Sender name identifies the brand", html.includes(n.sender_name) && text.includes(n.sender_name));
  add("why_you_get_this", "Says why the reader gets this email", /because you signed up/.test(html) && /because you signed up/.test(text));
  add("subject_honest", "Subject is present, honest and not a fake reply or forward", issue.subject && !/^\s*(re|fwd?)\s*:/i.test(issue.subject) && issue.subject.length <= n.subject_max, `${issue.subject?.length ?? 0}/${n.subject_max} chars`);
  add("preheader", "Preheader present", issue.preheader && issue.preheader.length <= n.preheader_max, "", false);
  add("plain_text", "Plain-text part present", text && text.length >= 200);
  add("size", "HTML under the clipping limit", Buffer.byteLength(html) <= n.max_html_bytes, `${Buffer.byteLength(html)} bytes`);
  const links = [...html.matchAll(HREF)].map((m) => m[1]);
  const bad = links.filter((u) => !u.startsWith("https://") && !u.includes("{{"));
  add("links_https", "Every link is https (or a provider merge tag)", bad.length === 0, bad.slice(0, 3).join(", "));
  add("tracked_cta", "App link goes through the tracked /go/ redirect", issue.cta.url.includes(`/go/${issue.lang}-newsletter/`));
  add("images_alt", "Every image has alt text", ![...html.matchAll(/<img\b[^>]*>/g)].some((m) => !/\balt="[^"]*"/.test(m[0])));
  const unpublished = issue.pages.filter((id) => pages.find((p) => p.id === id)?.status !== "published");
  add("gated_content", "Every phrase and link comes from a published (gated) page", unpublished.length === 0, unpublished.join(", "));
  add("frequency", `At most ${n.max_per_day_per_list} issue a day per list`, !sentToday, sentToday ? `already sent ${issue.id}` : "");
  add("double_opt_in", "Subscribers confirmed their address (double opt-in)", n.double_opt_in === true);
  const ok = items.every((i) => i.ok || !i.required);
  return { ok, items };
}
