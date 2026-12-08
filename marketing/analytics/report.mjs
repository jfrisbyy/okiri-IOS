// The Monday report (plan section 3) and the monthly strategy one-pager (section 4), as Markdown and
// HTML from one document model: {title, subtitle, sections: [{title, text[], table: {head, rows}}]}.
// English only: the owner's report. Target-language text never appears here (posts are named by id,
// type and link).

import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, iso, isoWeek, weekStart, addDays } from "../publish/config.mjs";
import { loadAccounts, killState } from "../publish/accounts.mjs";
import { scoredRows, localDay, mean, sum } from "./metrics.mjs";
import { WINNERS } from "./winners.mjs";
import { TRIAL_CAPACITY } from "./tuning.mjs";
import { proposePromotions } from "./promotion.mjs";
import { capacity } from "../publish/caps.mjs";

const pct = (x) => (x == null ? "–" : `${(x * 100).toFixed(1)}%`);
const n0 = (x) => (x == null ? "–" : Math.round(x).toLocaleString("en-US"));
const f2 = (x) => (x == null ? "–" : x.toFixed(2));
const usd = (x) => (x == null ? "–" : `$${x.toFixed(2)}`);

function aggregate(rs) {
  const views = sum(rs, "views");
  const v = Math.max(views, 1);
  return {
    posts: rs.length, views, completion: mean(rs.map((r) => r.m.completion_rate)),
    shares: sum(rs, "shares"), saves: sum(rs, "saves"), follows: sum(rs, "follows"), profile_visits: sum(rs, "profile_visits"),
    share_save_rate: (sum(rs, "shares") + sum(rs, "saves")) / v, follow_rate: sum(rs, "follows") / v, score: mean(rs.map((r) => r.score)),
  };
}

function groupBy(rows, keyFn) {
  const m = new Map();
  for (const r of rows) for (const k of [].concat(keyFn(r))) {
    if (k == null) continue;
    if (!m.has(k)) m.set(k, []);
    m.get(k).push(r);
  }
  return [...m].sort(([a], [b]) => String(a).localeCompare(String(b)));
}

const AGG_HEAD = ["Posts", "Views", "Completion", "Shares", "Saves", "Follows", "Share+save rate", "Follow rate", "Score"];
const aggCells = (a) => [a.posts, n0(a.views), pct(a.completion), n0(a.shares), n0(a.saves), n0(a.follows), pct(a.share_save_rate), pct(a.follow_rate), f2(a.score)];

/** Funnel docs (written later by the app's analytics): analytics/funnel/<week> {languages: {code: {stage: n}}}. */
async function funnelFor(ctx, week) {
  return (await ctx.store.getDoc(`${ctx.acfg.funnel.doc_prefix}/${week}`)) ?? null;
}

export async function weeklyData(ctx, week) {
  const rows = await scoredRows(ctx);
  const inWeek = rows.filter((r) => isoWeek(localDay(r)) === week);
  const funnel = await funnelFor(ctx, week);
  const prevFunnel = await funnelFor(ctx, isoWeek(addDays(weekStart(week), -7)));
  const funnelInputs = prevFunnel ? Object.fromEntries(Object.entries(prevFunnel.languages ?? {}).map(([k, v]) => [k, { installs: v.installs, views: v.views }])) : null;
  const promotion = await proposePromotions(ctx, week, rows, funnelInputs);
  const accounts = (await loadAccounts(ctx)).accounts;
  const start = Date.parse(`${weekStart(week)}T00:00:00Z`) - 86_400_000;
  const alerts = (await ctx.store.readLog("guard/alerts")).filter((a) => Date.parse(a.at) >= start && Date.parse(a.at) < start + 9 * 86_400_000);
  const winners = (await ctx.store.getDoc(WINNERS)) ?? { ideas: {}, shorts: {} };
  const trialCap = (await ctx.store.getDoc(TRIAL_CAPACITY)) ?? { languages: {} };
  const formats = (await ctx.store.getDoc("checks/formats")) ?? null;
  const kill = await killState(ctx);
  const posts = await ctx.store.all("publisher/posts");
  return { week, rows: inWeek, funnel, promotion, accounts, alerts, winners, trialCap, formats, kill, posts };
}

export async function weeklyReport(ctx, week) {
  const d = await weeklyData(ctx, week);
  const top = ctx.acfg.reports.top_posts;
  const sections = [];
  const total = aggregate(d.rows);
  sections.push({
    title: "Summary",
    text: [
      `${d.rows.length} posts measured across ${new Set(d.rows.map((r) => `${r.lang}/${r.platform}`)).size} accounts: ${n0(total.views)} views, ${n0(total.follows)} follows, ${pct(total.completion)} average completion.`,
      d.kill.on ? `KILL SWITCH IS ON (${d.kill.reason}). Nothing is posting.` : "Kill switch off.",
    ],
  });
  sections.push({ title: "Per account", table: { head: ["Account", ...AGG_HEAD, "Profile visits"], rows: groupBy(d.rows, (r) => `${r.lang}/${r.platform}`).map(([k, rs]) => { const a = aggregate(rs); return [k, ...aggCells(a), n0(a.profile_visits)]; }) } });
  sections.push({ title: "Per type", table: { head: ["Language", "Type", ...AGG_HEAD], rows: groupBy(d.rows, (r) => `${r.lang}|${r.format === "carousel" ? "carousel" : r.type}`).map(([k, rs]) => [...k.split("|"), ...aggCells(aggregate(rs))]) } });
  const trial = d.rows.filter((r) => r.platform === "instagram_trial" && r.dims);
  sections.push({
    title: "Per hook and variant (trial Reels)",
    text: trial.length ? [] : ["No trial Reels measured this week."],
    table: trial.length ? { head: ["Language", "Dimension", ...AGG_HEAD], rows: groupBy(trial, (r) => Object.entries(r.dims).map(([k, v]) => `${r.lang}|${k}:${v}`)).map(([k, rs]) => [...k.split("|"), ...aggCells(aggregate(rs))]) } : null,
  });
  const best = [...d.rows].filter((r) => r.score != null).sort((a, b) => b.score - a.score).slice(0, top);
  sections.push({ title: `Top ${top} posts`, table: { head: ["Post", "Account", "Type", "Views", "Completion", "Score", "Link"], rows: best.map((r) => [r.post, `${r.lang}/${r.platform}`, r.type, n0(r.m.views), pct(r.m.completion_rate), f2(r.score), r.url ?? "–"]) } });
  const decided = Object.entries(d.winners.ideas).filter(([, e]) => isoWeek(e.decided_at.slice(0, 10)) === week);
  sections.push({
    title: "Trial winners",
    text: decided.length ? [] : ["No ideas decided this week."],
    table: decided.length ? { head: ["Idea", "Language", "Winner", "Margin", "Goes to"], rows: decided.map(([id, e]) => [id, e.lang, e.winner ? `${e.winner.variant_id} (${f2(e.winner.score)})` : "no clear winner", f2(e.margin), e.routes.join(", ") || "–"]) } : null,
  });
  const stages = ctx.acfg.funnel.stages;
  sections.push({
    title: "Funnel (App Store and app)",
    text: d.funnel ? [] : ["Not connected yet: App Store page views, installs, sign-ups, trials and paid users arrive from the app's analytics (store doc analytics/funnel/<week>, contracts/funnel-weekly.schema.json)."],
    table: { head: ["Language", ...stages], rows: Object.keys(ctx.langs).map((code) => [code, ...stages.map((s) => (d.funnel?.languages?.[code]?.[s] != null ? n0(d.funnel.languages[code][s]) : "–"))]) },
  });
  sections.push({
    title: "Promotion proposals (approve the spend)",
    text: [
      d.promotion.proposals.length ? `Suggested: ${usd(d.promotion.proposed_daily_usd)}/day of the ${usd(d.promotion.daily_budget_usd)}/day budget. Only promotable posts (original or cleared audio, organic-only types excluded).` : "Nothing promotable beat its account's median this week.",
      d.promotion.spark_note, d.promotion.pay_note,
    ].filter(Boolean),
    table: d.promotion.proposals.length ? { head: ["Post", "Account", "Type", "Method", "Per day", "Days", "Total", "Impressions/day", "Cost per install", "Link"], rows: d.promotion.proposals.map((p) => [p.post, `${p.lang}/${p.platform}`, p.type, p.method, usd(p.daily_usd), p.days, usd(p.total_usd), `${n0(p.expected.impressions_per_day[0])}–${n0(p.expected.impressions_per_day[1])}`, p.expected.cpi_usd != null ? usd(p.expected.cpi_usd) : "unknown", p.url ?? "–"]) } : null,
  });
  sections.push(await healthSection(ctx, d));
  if (d.formats) {
    const watch = Object.entries(d.formats.formats ?? {}).filter(([, s]) => s.status !== "active");
    sections.push({ title: "Formats on probation or retired", text: watch.length ? [] : ["All formats active."], table: watch.length ? { head: ["Format", "Status", "Since", "Last score"], rows: watch.map(([k, s]) => [k, s.status, s.since.slice(0, 10), f2(s.last_score)]) } : null });
  }
  return render(ctx, { kind: "weekly", id: week, title: `Okiri social: week ${week}`, subtitle: `Generated ${iso(ctx.now).slice(0, 16)}Z (${ctx.mode})`, sections });
}

async function healthSection(ctx, d) {
  const today = iso(ctx.now).slice(0, 10);
  const rows = [];
  for (const code of Object.keys(ctx.langs)) {
    const lang = ctx.langs[code];
    for (const platform of lang.publish?.platforms ?? Object.keys(ctx.pcfg.platforms)) {
      const st = d.accounts[`${code}/${platform}`] ?? { status: "active" };
      const cap = await capacity(ctx, d.posts, lang, platform, today);
      const al = d.alerts.filter((a) => a.lang === code && (a.platform === platform || a.platform == null));
      rows.push([`${code}/${platform}`, st.status + (st.reason ? ` (${st.reason})` : ""), Object.entries(cap).map(([k, v]) => `${k} ${v.cap}`).join(", "), al.length ? al.map((a) => a.kind).join(", ") : "–"]);
    }
  }
  const tc = Object.entries(d.trialCap.languages ?? {}).map(([k, v]) => `${k}: ${v.cap}/day (${v.reason})`);
  return {
    title: "Account health",
    text: [
      d.alerts.length ? `${d.alerts.length} alerts this week.` : "No alerts this week.",
      tc.length ? `Trial Reels per day: ${tc.join("; ")}.` : null,
      "Credits and spend against budget: not connected yet (Upload-Post plan usage and ad spend arrive with the funnel docs).",
    ].filter(Boolean),
    table: { head: ["Account", "Status", "Caps today", "Alerts"], rows },
  };
}

export async function monthlyReport(ctx, month) {
  const rows = await scoredRows(ctx);
  const prevMonth = (() => { const [y, m] = month.split("-").map(Number); return m === 1 ? `${y - 1}-12` : `${y}-${String(m - 1).padStart(2, "0")}`; })();
  const inM = (r, mm) => localDay(r).slice(0, 7) === mm;
  const cur = rows.filter((r) => inM(r, month));
  const prev = rows.filter((r) => inM(r, prevMonth));
  const sections = [];
  const growth = groupBy([...cur, ...prev], (r) => `${r.lang}/${r.platform}`).map(([k, rs]) => {
    const a = aggregate(rs.filter((r) => inM(r, month)));
    const b = aggregate(rs.filter((r) => inM(r, prevMonth)));
    const ch = (x, y) => (y > 0 ? (x - y) / y : null);
    return { k, a, b, views: ch(a.views, b.views), follows: ch(a.follows, b.follows) };
  });
  const sig = (x) => (x == null ? "new" : `${x >= 0 ? "+" : ""}${(x * 100).toFixed(0)}%`);
  sections.push({ title: "Accounts, month on month", table: { head: ["Account", "Posts", "Views", "Views change", "Follows", "Follows change", "Score"], rows: growth.map((g) => [g.k, g.a.posts, n0(g.a.views), sig(g.views), n0(g.a.follows), sig(g.follows), f2(g.a.score)]) } });
  const types = groupBy(cur, (r) => (r.format === "carousel" ? "carousel" : r.type)).map(([t, rs]) => [t, aggregate(rs)]).sort((a, b) => (b[1].score ?? 0) - (a[1].score ?? 0));
  const grew = growth.filter((g) => g.views != null && g.views > 0.1).map((g) => `${g.k} (views ${sig(g.views)})`);
  const shrank = growth.filter((g) => g.views != null && g.views < -0.1).map((g) => `${g.k} (views ${sig(g.views)})`);
  sections.push({
    title: "What grew, what didn't",
    text: [
      grew.length ? `Grew: ${grew.join(", ")}.` : "No account grew its views by more than 10%.",
      shrank.length ? `Shrank: ${shrank.join(", ")}.` : "No account lost more than 10% of its views.",
      types.length ? `Best type: ${types[0][0]} (score ${f2(types[0][1].score)}); weakest: ${types.at(-1)[0]} (score ${f2(types.at(-1)[1].score)}).` : null,
    ].filter(Boolean),
  });
  const funnels = [];
  for (const wk of weeksOfMonth(month)) {
    const f = await funnelFor(ctx, wk);
    if (f) funnels.push(f);
  }
  const channels = {};
  for (const f of funnels) for (const [ch, v] of Object.entries(f.channels ?? {})) {
    channels[ch] ??= { spend_usd: 0, installs: 0 };
    channels[ch].spend_usd += v.spend_usd ?? 0;
    channels[ch].installs += v.installs ?? 0;
  }
  sections.push({
    title: "Cost per install by channel",
    text: funnels.length ? [] : ["Not connected yet: installs and spend per channel arrive from the app's analytics and the ad accounts (analytics/funnel/<week>.channels)."],
    table: Object.keys(channels).length ? { head: ["Channel", "Spend", "Installs", "Cost per install"], rows: Object.entries(channels).map(([ch, v]) => [ch, usd(v.spend_usd), n0(v.installs), v.installs ? usd(v.spend_usd / v.installs) : "–"]) } : null,
  });
  sections.push({ title: "Recommendations", text: recommendations(ctx, { growth, types, trialCap: (await ctx.store.getDoc(TRIAL_CAPACITY)) ?? { languages: {} }, formats: (await ctx.store.getDoc("checks/formats")) ?? null, channels }) });
  return render(ctx, { kind: "monthly", id: month, title: `Okiri social: strategy ${month}`, subtitle: `One page. Generated ${iso(ctx.now).slice(0, 16)}Z (${ctx.mode})`, sections });
}

function weeksOfMonth(month) {
  const out = new Set();
  for (let d = `${month}-01`; d.slice(0, 7) === month; d = addDays(d, 1)) out.add(isoWeek(d));
  return [...out];
}

export function recommendations(ctx, { growth, types, trialCap, formats, channels }) {
  const out = [];
  if (types.length >= 2) {
    const [bestT, bestA] = types[0];
    const [worstT, worstA] = types.at(-1);
    if ((bestA.score ?? 0) > 1.15) out.push(`Make more ${bestT}: it scores ${f2(bestA.score)}× the account median.`);
    if ((worstA.score ?? 1) < 0.8) out.push(`Make less ${worstT} (score ${f2(worstA.score)}); the format review retires it if it stays low.`);
  }
  for (const [code, v] of Object.entries(trialCap.languages ?? {})) {
    if (v.cap >= ctx.acfg.trial_capacity.max) out.push(`${code}: trial Reels are at the ${v.cap}/day ceiling; winners keep coming, so keep it there.`);
    else if (v.reason?.startsWith("down")) out.push(`${code}: few trial ideas find a clear winner; test bolder hook variants.`);
  }
  const retired = Object.entries(formats?.formats ?? {}).filter(([, s]) => s.status === "retired").map(([k]) => k);
  if (retired.length) out.push(`Retired formats this month: ${retired.join(", ")}.`);
  const drops = growth.filter((g) => g.views != null && g.views < -0.25);
  for (const g of drops) out.push(`${g.k}: views fell ${(g.views * -100).toFixed(0)}%; check its health and posting times.`);
  const ch = Object.entries(channels).filter(([, v]) => v.installs > 0).sort((a, b) => a[1].spend_usd / a[1].installs - b[1].spend_usd / b[1].installs);
  if (ch.length >= 2) out.push(`Move promotion budget toward ${ch[0][0]} (cheapest cost per install); keep about 30% for tests.`);
  if (!out.length) out.push("Not enough data for firm changes yet; keep the current mix and caps.");
  return out;
}

// ---- rendering ----

const esc = (s) => String(s ?? "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
const mdCell = (s) => String(s ?? "").replace(/\|/g, "\\|").replace(/\n/g, " ");

export function toMarkdown(doc) {
  const out = [`# ${doc.title}`, "", `_${doc.subtitle}_`, ""];
  for (const s of doc.sections) {
    out.push(`## ${s.title}`, "");
    for (const t of s.text ?? []) out.push(t, "");
    if (s.table && !s.table.rows.length && !(s.text ?? []).length) out.push("_No data yet._", "");
    if (s.table?.rows?.length) {
      out.push(`| ${s.table.head.map(mdCell).join(" | ")} |`, `|${s.table.head.map(() => "---").join("|")}|`);
      for (const r of s.table.rows) out.push(`| ${r.map(mdCell).join(" | ")} |`);
      out.push("");
    }
  }
  return out.join("\n");
}

export function toHtml(doc) {
  const link = (v) => (typeof v === "string" && /^https:\/\//.test(v) ? `<a href="${esc(v)}">open</a>` : esc(v));
  const body = doc.sections.map((s) => [
    `<section><h2>${esc(s.title)}</h2>`,
    ...(s.text ?? []).map((t) => `<p>${esc(t)}</p>`),
    s.table && !s.table.rows.length && !(s.text ?? []).length ? `<p class="sub">No data yet.</p>` : "",
    s.table?.rows?.length ? `<div class="scroll"><table><thead><tr>${s.table.head.map((h) => `<th>${esc(h)}</th>`).join("")}</tr></thead><tbody>${s.table.rows.map((r) => `<tr>${r.map((c) => `<td>${link(c)}</td>`).join("")}</tr>`).join("")}</tbody></table></div>` : "",
    "</section>",
  ].join("\n")).join("\n");
  return `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(doc.title)}</title>
<style>
:root{--bg:#fbfaf8;--fg:#1d1b19;--muted:#6b6560;--line:#e4e0db;--accent:#ff6a1a;--card:#fff}
@media (prefers-color-scheme: dark){:root{--bg:#161514;--fg:#efebe6;--muted:#a39d96;--line:#34312e;--card:#1f1d1b}}
body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.5 system-ui,-apple-system,sans-serif}
main{max-width:1100px;margin:0 auto;padding:24px 16px}
h1{font-size:24px;margin:0 0 4px}h2{font-size:17px;margin:28px 0 8px;border-left:3px solid var(--accent);padding-left:8px}
.sub{color:var(--muted);margin:0 0 16px}.scroll{overflow-x:auto}
table{border-collapse:collapse;width:100%;background:var(--card);font-variant-numeric:tabular-nums}
th,td{border-bottom:1px solid var(--line);padding:6px 8px;text-align:left;white-space:nowrap}th{color:var(--muted);font-weight:600}
a{color:var(--accent)}
</style></head><body><main>
<h1>${esc(doc.title)}</h1><p class="sub">${esc(doc.subtitle)}</p>
${body}
</main></body></html>
`;
}

function render(ctx, doc) {
  const md = toMarkdown(doc);
  const html = toHtml(doc);
  const rel = ctx.mode === "live" ? ctx.acfg.reports.dir_live : ctx.acfg.reports.dir_dry;
  const dir = ctx.reportsDir ?? path.join(MARKETING_DIR, rel);
  fs.mkdirSync(dir, { recursive: true });
  const base = path.join(dir, `${doc.kind}-${doc.id}`);
  fs.writeFileSync(`${base}.md`, md);
  fs.writeFileSync(`${base}.html`, html);
  return { md, html, files: [`${base}.md`, `${base}.html`], doc };
}
