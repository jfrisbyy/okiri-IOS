// The owner's morning review page: one static, phone-friendly page per day (HTML + CSS + JS, no
// framework), same hosting model as the idea board. Per account: each produced item with its video
// (or carousel slides), the caption from its check item, hashtags and check results; approve or
// reject per item, per account or for everything approvable. Decisions go to a JSON endpoint
// (review/server.mjs POST /approvals, or any URL taking contracts/approvals.schema.json); if that
// fails, the page exports the file for `node review/run.mjs import-approvals <file>`.
// Item text is set with textContent only; the token comes from the URL fragment (#token=...).
// With an engagement digest (marketing/engage), each account also shows "Comments to post by hand":
// the section comes from engage/page.mjs and sends its own decisions to POST /engage.

import fs from "node:fs";
import path from "node:path";
import { allEntries, entryMedia } from "./batch.mjs";
import { engageSection } from "../engage/page.mjs";

function jsonForScript(obj) {
  return JSON.stringify(obj).replace(/</g, "\\u003c").replace(/>/g, "\\u003e").replace(/&/g, "\\u0026").replace(/\u2028/g, "\\u2028").replace(/\u2029/g, "\\u2029");
}

/** Default preview URLs: the review server's /media/<batch>/<entry index>/<n> route. */
export function serverMediaUrls(batch, base = "/media") {
  const out = {};
  allEntries(batch).forEach((e, i) => { out[e.id] = entryMedia(e).map((_, n) => `${base}/${batch.id}/${i}/${n}`); });
  return out;
}

/** Only what the page needs from each entry. */
function entryView(e, urls) {
  return {
    id: e.id, kind: e.kind, type: e.type, title: e.title, platforms: e.platforms, duration_s: e.duration_s,
    caption: e.caption, approvable: e.approvable, why: e.not_approvable_because,
    report: { status: e.report.status, publishable: e.report.publishable, owner_review_required: e.report.owner_review_required, promotable: e.report.promotable, rights_tier: e.report.rights_tier, mode: e.report.mode, reasons: e.report.reasons, gates: e.report.gates },
    idea: e.idea, variant: e.variant ? { label: e.variant.label, dims: e.variant.dims } : null,
    music_bed: e.music_bed, stand_in: e.stand_in, previews: urls[e.id] ?? [],
  };
}

export function renderReviewPage(batch, { endpoint = "", mediaUrls = null, engage = null, engageEndpoint = "" } = {}) {
  const urls = mediaUrls ?? serverMediaUrls(batch);
  const data = {
    batch: { id: batch.id, day: batch.day, mode: batch.mode, created_at: batch.created_at },
    endpoint,
    accounts: Object.entries(batch.accounts).map(([code, a]) => ({ code, name: a.name ?? code, handle: a.handle, entries: a.entries.map((e) => entryView(e, urls)) })),
  };
  // accounts with comment targets but nothing produced today still get a tab
  for (const [code, a] of Object.entries(engage?.accounts ?? {})) {
    if (!data.accounts.some((x) => x.code === code)) data.accounts.push({ code, name: a.name ?? code, handle: a.handle ?? null, entries: [] });
  }
  const eg = engage ? engageSection(engage, { endpoint: engageEndpoint }) : { css: "", html: "", data: "", js: "" };
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="robots" content="noindex">
<title>Morning review</title>
<style>
:root{--bg:#f6f4f1;--panel:#fff;--ink:#1d1b19;--muted:#6b665f;--line:#e4dfd8;--accent:#FF6A1A;--ok:#1f8a4c;--bad:#b23b3b;--warn:#a86a00;--chip:#efebe5}
@media (prefers-color-scheme: dark){:root:not([data-theme="light"]){--bg:#141312;--panel:#1f1d1b;--ink:#f2efea;--muted:#a39d94;--line:#34302c;--chip:#2a2724}}
:root[data-theme="dark"]{--bg:#141312;--panel:#1f1d1b;--ink:#f2efea;--muted:#a39d94;--line:#34302c;--chip:#2a2724}
*{box-sizing:border-box}html,body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.4 -apple-system,BlinkMacSystemFont,"Inter",system-ui,sans-serif}
body{min-height:100dvh;padding:0 16px calc(96px + env(safe-area-inset-bottom))}
header{position:sticky;top:0;background:var(--bg);padding:12px 0 8px;z-index:3}
h1{font-size:18px;margin:0}.sub{color:var(--muted);font-size:13px}
.tabs{display:flex;gap:6px;overflow-x:auto;margin-top:8px}.tab{border:1px solid var(--line);background:var(--panel);color:var(--ink);border-radius:999px;padding:6px 12px;font-size:14px;white-space:nowrap}
.tab[aria-selected="true"]{border-color:var(--accent);color:var(--accent)}
.bulk{display:flex;gap:8px;flex-wrap:wrap;margin:10px 0 4px}
.list{max-width:560px;margin:0 auto}
.item{background:var(--panel);border:1px solid var(--line);border-radius:18px;margin:12px 0;overflow:hidden}
.item.approve{border-color:var(--ok);box-shadow:0 0 0 2px color-mix(in srgb,var(--ok) 35%,transparent)}
.item.reject{opacity:.6;border-color:var(--bad)}
.media{background:#000;display:flex;overflow-x:auto;scroll-snap-type:x mandatory}
.media video{width:100%;max-height:70vh;aspect-ratio:9/16;object-fit:contain;display:block;background:#000}
.media img{height:52vh;max-width:90%;object-fit:contain;scroll-snap-align:start;flex:0 0 auto}
.nomedia{color:var(--muted);padding:24px;text-align:center;width:100%}
.body{padding:12px 14px 14px}.row{display:flex;flex-wrap:wrap;gap:6px;align-items:center}
.chip{background:var(--chip);border-radius:999px;padding:2px 9px;font-size:12px;color:var(--muted)}
.chip.good{color:var(--ok)}.chip.bad{color:var(--bad)}.chip.warn{color:var(--warn)}.chip.type{color:var(--accent);font-weight:600}
.ctitle{font-weight:700;font-size:17px;margin:10px 0 4px}.ctext{margin:0 0 6px;white-space:pre-wrap}.tags{color:var(--accent);font-size:14px}
details{margin-top:8px;font-size:13px}summary{cursor:pointer;color:var(--muted)}
.gates{list-style:none;margin:6px 0 0;padding:0}.gates li{padding:3px 0;border-top:1px solid var(--line)}
.why{color:var(--bad);font-size:13px;margin-top:8px}
.acts{display:flex;gap:10px;margin-top:12px}
.btn{flex:1;min-height:48px;border-radius:12px;border:1px solid var(--line);background:var(--panel);color:var(--ink);font-size:16px;font-weight:600}
.btn:disabled{opacity:.4}.btn.ok{border-color:var(--ok);color:var(--ok)}.btn.no{border-color:var(--bad);color:var(--bad)}
.btn.small{flex:0 0 auto;min-height:38px;padding:0 12px;font-size:14px}
.bar{position:fixed;left:0;right:0;bottom:0;background:var(--panel);border-top:1px solid var(--line);padding:10px 16px calc(10px + env(safe-area-inset-bottom));display:flex;gap:10px;align-items:center;z-index:4}
.bar .status{flex:1;font-size:13px;color:var(--muted)}
.done{background:var(--panel);border:1px solid var(--line);border-radius:18px;padding:14px;max-width:560px;margin:12px auto}
.done textarea{width:100%;min-height:110px;font:12px ui-monospace,monospace;background:var(--chip);color:var(--ink);border:0;border-radius:10px;padding:8px}
.empty{color:var(--muted);text-align:center;padding:40px 0}
${eg.css}
</style>
</head>
<body>
<header>
  <h1 id="title"></h1>
  <div class="sub" id="sub"></div>
  <div class="tabs" id="tabs" role="tablist"></div>
  <div class="bulk">
    <button class="btn small ok" id="approveAcc">Approve all ready here</button>
    <button class="btn small no" id="rejectAcc">Reject all here</button>
    <button class="btn small ok" id="approveAll">Approve all ready (every account)</button>
  </div>
</header>
<main class="list">
  <div id="list"></div>
  ${eg.html}
  <section class="done" id="done" hidden>
    <p class="sub">Fallback: download the file and run <code>node review/run.mjs import-approvals &lt;file&gt;</code>.</p>
    <textarea id="json" readonly></textarea>
  </section>
</main>
<div class="bar"><span class="status" id="status" role="status"></span><button class="btn small" id="download">Download</button><button class="btn small ok" id="send">Send</button></div>
<script type="application/json" id="data">${jsonForScript(data)}</script>
${eg.data}${eg.js}
<script>
(function(){
  var DATA = JSON.parse(document.getElementById("data").textContent);
  var params = new URLSearchParams(location.search);
  var hash = new URLSearchParams(location.hash.slice(1));
  var endpoint = params.get("endpoint") || DATA.endpoint || "";
  var token = hash.get("token") || "";
  var KEY = "okiri-review-" + DATA.batch.id;
  var dec = {};
  try { dec = JSON.parse(localStorage.getItem(KEY) || "{}") || {}; } catch (e) { dec = {}; }
  var acc = 0;
  var $ = function(id){ return document.getElementById(id); };
  function el(tag, cls, text){ var n = document.createElement(tag); if (cls) n.className = cls; if (text != null) n.textContent = text; return n; }
  function save(){ try { localStorage.setItem(KEY, JSON.stringify(dec)); } catch (e) {} }
  function chip(text, cls){ return el("span", "chip" + (cls ? " " + cls : ""), text); }
  function media(u){ return token ? u + (u.indexOf("?") < 0 ? "?" : "&") + "token=" + encodeURIComponent(token) : u; }
  function counts(a){ var ap = 0, rj = 0; a.entries.forEach(function(e){ var d = dec[e.id]; if (d && d.action === "approve") ap++; else if (d && d.action === "reject") rj++; }); return { ap: ap, rj: rj, n: a.entries.length }; }
  $("title").textContent = "Morning review · " + DATA.batch.day + (DATA.batch.mode !== "live" ? " · dry run" : "");
  function renderTabs(){
    var tabs = $("tabs"); tabs.textContent = "";
    DATA.accounts.forEach(function(a, i){
      var c = counts(a);
      var b = el("button", "tab", (a.handle || a.name) + " " + c.ap + "✓ " + c.rj + "✗ /" + c.n);
      b.setAttribute("role", "tab"); b.setAttribute("aria-selected", String(i === acc));
      b.onclick = function(){ acc = i; render(); };
      tabs.appendChild(b);
    });
    var a = DATA.accounts[acc];
    var ready = a ? a.entries.filter(function(e){ return e.approvable; }).length : 0;
    $("sub").textContent = a ? (a.entries.length + " items · " + ready + " ready to approve · news and sensitive items always need you") : "Nothing produced today.";
  }
  function item(e){
    var d = dec[e.id];
    var box = el("article", "item" + (d ? " " + d.action : ""));
    var m = el("div", "media");
    if (e.kind === "carousel") e.previews.forEach(function(u){ var img = new Image(); img.alt = ""; img.loading = "lazy"; img.src = media(u); m.appendChild(img); });
    else if (e.previews[0]) { var v = document.createElement("video"); v.controls = true; v.playsInline = true; v.preload = "metadata"; v.src = media(e.previews[0]); m.appendChild(v); }
    if (!m.firstChild) m.appendChild(el("div", "nomedia", "no preview"));
    box.appendChild(m);
    var b = el("div", "body");
    var r = el("div", "row");
    r.appendChild(chip(e.kind === "variant" ? "trial " + (e.variant && e.variant.label ? e.variant.label : "") : e.kind, "type"));
    r.appendChild(chip(e.type));
    e.platforms.forEach(function(p){ r.appendChild(chip(p.replace("_", " "))); });
    if (e.duration_s) r.appendChild(chip(Math.round(e.duration_s) + " s"));
    r.appendChild(chip(e.report.status === "pass" ? "checks pass" : "checks fail", e.report.status === "pass" ? "good" : "bad"));
    if (e.report.mode !== "live") r.appendChild(chip(e.report.mode + " judges", "warn"));
    if (e.report.owner_review_required) r.appendChild(chip("needs you: sensitive / news", "warn"));
    r.appendChild(chip(e.report.promotable ? "promotable" : "organic only", e.report.promotable ? "good" : ""));
    if (e.music_bed) r.appendChild(chip("music: " + e.music_bed));
    if (e.stand_in) r.appendChild(chip("stand-in", "warn"));
    b.appendChild(r);
    if (e.variant && e.variant.dims) b.appendChild(el("div", "sub", "Tests: " + Object.keys(e.variant.dims).map(function(k){ return k + " " + e.variant.dims[k]; }).join(" · ")));
    if (e.caption) {
      b.appendChild(el("div", "ctitle", e.caption.title || ""));
      if (e.caption.text && e.caption.text !== e.caption.title) b.appendChild(el("p", "ctext", e.caption.text));
      if (e.caption.hashtags && e.caption.hashtags.length) b.appendChild(el("div", "tags", e.caption.hashtags.join(" ")));
    } else b.appendChild(el("div", "ctitle", e.title || e.id));
    var det = el("details"); det.appendChild(el("summary", null, "Checks (" + e.report.gates.filter(function(g){ return g.status === "pass"; }).length + "/" + e.report.gates.length + " pass)"));
    var ul = el("ul", "gates");
    e.report.gates.forEach(function(g){ var li = el("li", null, (g.status === "pass" ? "✓ " : "✗ ") + g.gate + (g.reasons.length ? ": " + g.reasons.join(" · ") : "")); ul.appendChild(li); });
    det.appendChild(ul);
    if (e.idea) det.appendChild(el("div", "sub", "Idea " + (e.idea.idea_id || "") + " · rank " + e.idea.rank + (e.idea.lane ? " · " + e.idea.lane : "")));
    b.appendChild(det);
    if (!e.approvable) b.appendChild(el("div", "why", "Can't approve: " + e.why.join("; ")));
    var acts = el("div", "acts");
    var no = el("button", "btn no", d && d.action === "reject" ? "Rejected" : "Reject");
    var ok = el("button", "btn ok", d && d.action === "approve" ? "Approved" : "Approve");
    ok.disabled = !e.approvable;
    ok.onclick = function(){ decide(e, dec[e.id] && dec[e.id].action === "approve" ? null : "approve"); };
    no.onclick = function(){ if (dec[e.id] && dec[e.id].action === "reject") return decide(e, null); var note = window.prompt("Why? (optional)") || ""; decide(e, "reject", note); };
    acts.appendChild(no); acts.appendChild(ok);
    b.appendChild(acts);
    box.appendChild(b);
    return box;
  }
  function decide(e, action, note){
    if (action) dec[e.id] = { id: e.id, action: action, at: new Date().toISOString() }; else delete dec[e.id];
    if (note) dec[e.id].note = note;
    save(); queueSend(); render();
  }
  function bulk(entries, action){
    var at = new Date().toISOString();
    entries.forEach(function(e){ if (action === "approve" && !e.approvable) return; dec[e.id] = { id: e.id, action: action, at: at }; });
    save(); queueSend(); render();
  }
  function payload(){
    return { schema: "okiri.approvals/1", batch_id: DATA.batch.id, sent_at: new Date().toISOString(), client: "review-page",
      decisions: Object.keys(dec).map(function(k){ return dec[k]; }) };
  }
  var timer = null;
  function queueSend(){ $("json").value = JSON.stringify(payload(), null, 1); if (!endpoint) return; clearTimeout(timer); timer = setTimeout(function(){ send(false); }, 800); }
  function send(loud){
    $("done").hidden = false; $("json").value = JSON.stringify(payload(), null, 1);
    if (!endpoint) { $("status").textContent = "No endpoint set. Download the file instead."; return; }
    var headers = { "content-type": "application/json" }; if (token) headers.authorization = "Bearer " + token;
    fetch(endpoint, { method: "POST", headers: headers, body: JSON.stringify(payload()) })
      .then(function(r){ if (!r.ok) throw new Error(String(r.status)); return r.json(); })
      .then(function(j){ $("status").textContent = "Saved · " + j.approved + " approved, " + j.requests + " publish requests" + (j.ignored && j.ignored.length ? " · " + j.ignored.length + " ignored" : ""); })
      .catch(function(){ $("status").textContent = "Could not reach the server. Decisions are kept on this phone; download the file."; });
  }
  function render(){
    renderTabs();
    var list = $("list"); list.textContent = "";
    var a = DATA.accounts[acc];
    if (window.OkiriEngage) window.OkiriEngage.render(a ? a.code : null);
    if (!a || !a.entries.length) { list.appendChild(el("div", "empty", "Nothing to review.")); return; }
    a.entries.forEach(function(e){ list.appendChild(item(e)); });
    var c = counts(a);
    if (!$("status").textContent || !endpoint) $("status").textContent = c.ap + " approved · " + c.rj + " rejected · " + (c.n - c.ap - c.rj) + " to go";
  }
  $("approveAcc").onclick = function(){ var a = DATA.accounts[acc]; if (a) bulk(a.entries, "approve"); };
  $("rejectAcc").onclick = function(){ var a = DATA.accounts[acc]; if (a && window.confirm("Reject every item of " + (a.handle || a.name) + "?")) bulk(a.entries, "reject"); };
  $("approveAll").onclick = function(){ bulk([].concat.apply([], DATA.accounts.map(function(a){ return a.entries; })), "approve"); };
  $("send").onclick = function(){ send(true); };
  $("download").onclick = function(){
    var blob = new Blob([JSON.stringify(payload(), null, 1)], { type: "application/json" });
    var x = document.createElement("a"); x.href = URL.createObjectURL(blob); x.download = "approvals-" + DATA.batch.id + ".json"; document.body.appendChild(x); x.click(); x.remove();
  };
  render();
})();
</script>
</body>
</html>
`;
}

export function writeReviewPage(outDir, batch, opts) {
  fs.mkdirSync(outDir, { recursive: true });
  const f = path.join(outDir, `review-${batch.id}.html`);
  fs.writeFileSync(f, renderReviewPage(batch, opts));
  return f;
}
