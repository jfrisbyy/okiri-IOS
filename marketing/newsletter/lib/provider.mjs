// Newsletter provider adapters behind one interface:
//   subscribe(email, {lang, source}) → {ok, provider, dry_run}
//   send(issue, {html, text})        → {ok, provider, provider_id, dry_run}
// DryRunProvider is the default: it writes the email to an outbox folder and calls nothing.
// Buttondown and Beehiiv adapters call the provider's REST API only with live: true and the
// API key in the env var named in config (newsletter.providers.<name>.key_env). Check the
// provider's current API docs before the first live send: endpoints and fields move.
import fs from "node:fs";
import path from "node:path";

export class DryRunProvider {
  constructor({ name = "dry-run", outbox } = {}) { this.name = name; this.outbox = outbox; }
  async subscribe(email, meta) { return { ok: true, provider: this.name, dry_run: true, lang: meta?.lang }; }
  async send(issue, { html, text }) {
    if (this.outbox) {
      fs.mkdirSync(this.outbox, { recursive: true });
      fs.writeFileSync(path.join(this.outbox, `${issue.id}.html`), html);
      fs.writeFileSync(path.join(this.outbox, `${issue.id}.txt`), text);
    }
    return { ok: true, provider: this.name, provider_id: null, dry_run: true };
  }
}

class HttpProvider {
  constructor({ cfg, env = process.env, fetchImpl = globalThis.fetch }) {
    this.cfg = cfg;
    this.env = env;
    this.fetch = fetchImpl;
    this.key = env[cfg.key_env];
    if (!this.key) throw new Error(`env ${cfg.key_env} is not set`);
  }
  async call(method, url, body) {
    const r = await this.fetch(url, { method, headers: { ...this.headers(), "content-type": "application/json" }, body: JSON.stringify(body) });
    const json = await r.json().catch(() => ({}));
    return { ok: r.ok, status: r.status, json };
  }
}

export class ButtondownProvider extends HttpProvider {
  name = "buttondown";
  headers() { return { authorization: `Token ${this.key}` }; }
  async subscribe(email, { lang, source } = {}) {
    const r = await this.call("POST", `${this.cfg.base_url}/subscribers`, { email_address: email, tags: [lang].filter(Boolean), metadata: { source: source ?? "site" } });
    return { ok: r.ok || r.status === 409, provider: this.name, dry_run: false };
  }
  async send(issue, { html }) {
    const r = await this.call("POST", `${this.cfg.base_url}/emails`, { subject: issue.subject, description: issue.preheader, body: html, status: this.cfg.send_status ?? "about_to_send", filters: { filters: [{ field: "subscriber.tags", operator: "contains", value: issue.list }], groups: [], predicate: "and" } });
    return { ok: r.ok, provider: this.name, provider_id: r.json?.id ?? null, dry_run: false, status: r.status };
  }
}

export class BeehiivProvider extends HttpProvider {
  name = "beehiiv";
  constructor(opts) {
    super(opts);
    this.publication = opts.env?.[opts.cfg.publication_env] ?? process.env[opts.cfg.publication_env];
    if (!this.publication) throw new Error(`env ${opts.cfg.publication_env} is not set`);
  }
  headers() { return { authorization: `Bearer ${this.key}` }; }
  async subscribe(email, { lang, source } = {}) {
    const r = await this.call("POST", `${this.cfg.base_url}/publications/${this.publication}/subscriptions`, { email, reactivate_existing: false, send_welcome_email: true, utm_source: source ?? "site", custom_fields: [{ name: "language", value: lang ?? "" }] });
    return { ok: r.ok, provider: this.name, dry_run: false };
  }
  async send(issue, { html }) {
    const r = await this.call("POST", `${this.cfg.base_url}/publications/${this.publication}/posts`, { title: issue.subject, subtitle: issue.preheader, body_content: html, status: "confirmed", recipients: { email: { tier_ids: [] } }, content_tags: [issue.list] });
    return { ok: r.ok, provider: this.name, provider_id: r.json?.data?.id ?? null, dry_run: false, status: r.status };
  }
}

/** live=false (the default) always returns the dry-run adapter, whatever the config says. */
export function makeProvider(cfgNewsletter, { live = false, env = process.env, fetchImpl, outbox } = {}) {
  const name = cfgNewsletter.provider;
  if (!live) return new DryRunProvider({ name: `${name} (dry run)`, outbox });
  const cfg = cfgNewsletter.providers[name];
  if (!cfg) throw new Error(`unknown newsletter provider ${name}`);
  if (name === "buttondown") return new ButtondownProvider({ cfg, env, fetchImpl });
  if (name === "beehiiv") return new BeehiivProvider({ cfg, env, fetchImpl });
  throw new Error(`no adapter for ${name}`);
}
