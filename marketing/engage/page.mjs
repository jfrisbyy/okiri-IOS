// The engagement section of the owner's morning review page, plus a standalone page with the same
// section (out/engage/engage-<day>.html). Per account: each target post with its link, thumbnail
// (when there is one), why it was picked, and up to 3 checked comment options. One tap picks an
// option, the text can be edited inline, Copy puts it on the clipboard, "Open in TikTok/Instagram"
// opens the post, and Posted / Skip record what happened. Decisions go to the review server's
// POST /engage (contracts/engage-decisions.schema.json) or download as a file for
// `node engage/run.mjs import-decisions`. The owner posts every comment by hand; the page never does.
// All post and comment text is set with textContent; links must be http(s); the token comes from the
// URL fragment and is never written into the HTML.

import fs from "node:fs";
import path from "node:path";

function jsonForScript(obj) {
  return JSON.stringify(obj).replace(/</g, "\\u003c").replace(/>/g, "\\u003e").replace(/&/g, "\\u0026").replace(/\u2028/g, "\\u2028").replace(/\u2029/g, "\\u2029");
}

/** Only what the page needs. */
export function digestView(digest, { endpoint = "" } = {}) {
  return {
    digest: { id: digest.id, day: digest.day, mode: digest.mode },
    endpoint,
    accounts: Object.entries(digest.accounts).map(([code, a]) => ({
      code, name: a.name, handle: a.handle, voice_status: a.voice_status, short_by: a.short_by, skipped: a.skipped ?? {},
      targets: a.targets.map((t) => ({
        id: t.id, platform: t.platform, source: t.source, open_url: t.open_url, link_kind: t.link_kind ?? "post",
        thumbnail: t.thumbnail ?? null, title: t.title ?? null, text: t.text ? String(t.text).slice(0, 400) : null,
        category: t.category, why: t.why ?? [], score: t.score ?? null, recs: !!t.asks_for_app_recs, max_chars: t.max_chars ?? 150, mock: !!t.mock,
        dropped: (t.dropped_options ?? []).length,
        options: t.options.map((o) => ({ id: o.id, text: o.text, lang: o.lang, style: o.style ?? null, gloss_en: o.gloss_en ?? null, review: { status: o.language_review.status, live: !!o.language_review.live, mode: o.language_review.mode ?? null } })),
      })),
    })),
  };
}

export const ENGAGE_CSS = `
.engage{max-width:560px;margin:20px auto 0}
.engage h2{font-size:17px;margin:8px 0 2px}.engage .note{font-size:13px;color:var(--muted);margin:4px 0 10px}
.engage .rule{background:var(--chip);border-radius:12px;padding:8px 10px;font-size:13px;margin:8px 0}
.eg{background:var(--panel);border:1px solid var(--line);border-radius:18px;margin:12px 0;overflow:hidden}
.eg.posted{border-color:var(--ok)}.eg.skip{opacity:.55}.eg.pick{border-color:var(--accent)}
.eg .thumb{max-height:220px;overflow:hidden;background:var(--chip)}.eg .thumb img{width:100%;display:block;object-fit:cover;max-height:220px}
.eg .b{padding:12px 14px 14px}.eg .post{margin:8px 0;white-space:pre-wrap;word-break:break-word}
.eg .why{font-size:12px;color:var(--muted);margin:6px 0 0;padding-left:16px}
.eg .opt{display:block;width:100%;text-align:left;background:var(--bg);border:1px solid var(--line);border-radius:12px;padding:10px 12px;margin:8px 0 0;color:var(--ink);font:inherit;cursor:pointer}
.eg .opt[aria-pressed="true"]{border-color:var(--accent);box-shadow:0 0 0 2px color-mix(in srgb,var(--accent) 30%,transparent)}
.eg .opt .meta{display:flex;gap:6px;flex-wrap:wrap;margin-top:6px}
.eg textarea{width:100%;min-height:64px;margin-top:8px;font:inherit;border:1px solid var(--line);border-radius:10px;padding:8px;background:var(--bg);color:var(--ink)}
.eg .count{font-size:12px;color:var(--muted);text-align:right}.eg .count.over{color:var(--bad)}
.eg .acts{display:flex;gap:8px;flex-wrap:wrap;margin-top:10px}
.eg .acts a,.eg .acts button{flex:1 1 auto;min-height:42px;border-radius:12px;border:1px solid var(--line);background:var(--panel);color:var(--ink);font-size:15px;font-weight:600;display:inline-flex;align-items:center;justify-content:center;text-decoration:none;padding:0 10px}
.eg .acts .go{border-color:var(--ok);color:var(--ok)}.eg .acts .no{border-color:var(--bad);color:var(--bad)}.eg .acts button:disabled{opacity:.4}
.eg .state{font-size:13px;font-weight:600;margin-top:8px}.engage .foot{display:flex;gap:8px;align-items:center;margin:12px 0}
.engage .foot .status{flex:1;font-size:13px;color:var(--muted)}
.engage textarea.dump{width:100%;min-height:90px;font:12px ui-monospace,monospace;background:var(--chip);color:var(--ink);border:0;border-radius:10px;padding:8px}
`;

export const ENGAGE_JS = `
(function(){
  var node = document.getElementById("engage-data");
  if (!node) return;
  var D = JSON.parse(node.textContent);
  var params = new URLSearchParams(location.search);
  var hash = new URLSearchParams(location.hash.slice(1));
  var endpoint = params.get("engage") || D.endpoint || "";
  var token = hash.get("token") || "";
  var KEY = "okiri-engage-" + D.digest.id;
  var st = {};
  try { st = JSON.parse(localStorage.getItem(KEY) || "{}") || {}; } catch (e) { st = {}; }
  var current = null;
  var root = document.getElementById("engage");
  function el(tag, cls, text){ var n = document.createElement(tag); if (cls) n.className = cls; if (text != null) n.textContent = text; return n; }
  function chip(text, cls){ return el("span", "chip" + (cls ? " " + cls : ""), text); }
  function save(){ try { localStorage.setItem(KEY, JSON.stringify(st)); } catch (e) {} }
  function safeUrl(u){ return typeof u === "string" && /^https?:\\/\\//.test(u) ? u : null; }
  function account(code){ for (var i = 0; i < D.accounts.length; i++) if (D.accounts[i].code === code) return D.accounts[i]; return null; }
  function counts(a){ var c = { posted: 0, pick: 0, skip: 0, open: 0 }; a.targets.forEach(function(t){ var s = st[t.id]; c[s ? s.action : "open"]++; }); return c; }
  function payload(){
    return { schema: "okiri.engage-decisions/1", digest_id: D.digest.id, sent_at: new Date().toISOString(), client: "review-page",
      decisions: Object.keys(st).map(function(k){ var s = st[k]; var d = { target_id: k, action: s.action, at: s.at }; if (s.option_id) { d.option_id = s.option_id; d.text = s.text; } return d; }) };
  }
  var timer = null;
  function status(t){ var s = document.getElementById("engageStatus"); if (s) s.textContent = t; }
  function queueSend(){ var j = document.getElementById("engageJson"); if (j) j.value = JSON.stringify(payload(), null, 1); if (!endpoint) return; clearTimeout(timer); timer = setTimeout(function(){ send(false); }, 800); }
  function send(loud){
    if (!endpoint) { if (loud) status("No endpoint set. Download the file instead."); return; }
    var headers = { "content-type": "application/json" }; if (token) headers.authorization = "Bearer " + token;
    fetch(endpoint, { method: "POST", headers: headers, body: JSON.stringify(payload()) })
      .then(function(r){ if (!r.ok) throw new Error(String(r.status)); return r.json(); })
      .then(function(j){ status("Saved · " + j.totals.posted + " posted, " + j.totals.skipped + " skipped" + (j.warnings && j.warnings.length ? " · " + j.warnings.length + " edit warning(s)" : "")); })
      .catch(function(){ status("Could not reach the server. Your marks are kept on this phone; download the file."); });
  }
  function set(t, action, opt, text){
    if (!action) delete st[t.id];
    else st[t.id] = { action: action, option_id: opt ? opt.id : (st[t.id] && st[t.id].option_id) || null, text: text != null ? text : (st[t.id] && st[t.id].text) || (opt ? opt.text : null), at: new Date().toISOString() };
    if (st[t.id] && action === "skip") { delete st[t.id].option_id; delete st[t.id].text; }
    save(); queueSend(); render(current);
  }
  function copy(text, btn){
    function done(){ var o = btn.textContent; btn.textContent = "Copied"; setTimeout(function(){ btn.textContent = o; }, 1200); }
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text).then(done, fallback); else fallback();
    function fallback(){ var ta = document.createElement("textarea"); ta.value = text; document.body.appendChild(ta); ta.select(); try { document.execCommand("copy"); done(); } catch (e) {} ta.remove(); }
  }
  function card(t){
    var s = st[t.id];
    var box = el("article", "eg" + (s ? " " + s.action : ""));
    if (safeUrl(t.thumbnail) && /^https:/.test(t.thumbnail)) { var th = el("div", "thumb"); var img = new Image(); img.alt = ""; img.loading = "lazy"; img.referrerPolicy = "no-referrer"; img.src = t.thumbnail; img.onerror = function(){ th.remove(); }; th.appendChild(img); box.appendChild(th); }
    var b = el("div", "b");
    var r = el("div", "row");
    var where = t.platform === "tiktok" ? "TikTok" : "Instagram";
    r.appendChild(chip(where, "type")); r.appendChild(chip(t.category.replace("_", " "))); r.appendChild(chip(t.source === "pasted" ? "you pasted" : t.source));
    if (t.link_kind === "search") r.appendChild(chip("find the post first", "warn"));
    if (t.recs) r.appendChild(chip("asks for app recs", "good"));
    if (t.mock) r.appendChild(chip("mock", "warn"));
    b.appendChild(r);
    if (t.title) b.appendChild(el("div", "ctitle", t.title));
    if (t.text) b.appendChild(el("p", "post", t.text));
    var why = el("ul", "why"); t.why.forEach(function(w){ why.appendChild(el("li", null, w)); }); b.appendChild(why);
    t.options.forEach(function(o){
      var btn = el("button", "opt"); btn.type = "button";
      btn.setAttribute("aria-pressed", String(!!(s && s.option_id === o.id)));
      btn.appendChild(el("div", null, o.text));
      var m = el("div", "meta");
      if (o.style) m.appendChild(chip(o.style));
      if (o.review.status === "skipped") m.appendChild(chip("English only"));
      else m.appendChild(chip((o.review.live ? "2 language reviews passed" : "mock reviews (dry run)"), o.review.live ? "good" : "warn"));
      if (o.gloss_en) m.appendChild(chip("= " + o.gloss_en));
      btn.appendChild(m);
      btn.onclick = function(){ set(t, s && s.action === "posted" ? "posted" : "pick", o, o.text); };
      b.appendChild(btn);
    });
    if (t.dropped) b.appendChild(el("div", "note", t.dropped + " option(s) dropped by the checker"));
    if (s && s.option_id) {
      var ta = el("textarea"); ta.value = s.text || ""; ta.setAttribute("aria-label", "Edit the comment");
      var cnt = el("div", "count");
      function upd(){ var n = Array.from(ta.value).length; cnt.textContent = n + " / " + t.max_chars + (/https?:|www\\./i.test(ta.value) ? " · no links" : ""); cnt.className = "count" + (n > t.max_chars || /https?:|www\\./i.test(ta.value) ? " over" : ""); }
      ta.oninput = function(){ st[t.id].text = ta.value; st[t.id].at = new Date().toISOString(); save(); queueSend(); upd(); };
      upd(); b.appendChild(ta); b.appendChild(cnt);
    }
    var acts = el("div", "acts");
    var cp = el("button", null, "Copy"); cp.type = "button"; cp.disabled = !(s && s.text);
    cp.onclick = function(){ if (st[t.id] && st[t.id].text) copy(st[t.id].text, cp); };
    acts.appendChild(cp);
    var url = safeUrl(t.open_url);
    if (url) { var a = el("a", null, (t.link_kind === "search" ? "Find on " : "Open in ") + where); a.href = url; a.target = "_blank"; a.rel = "noopener noreferrer"; acts.appendChild(a); }
    var ok = el("button", "go", s && s.action === "posted" ? "Posted ✓" : "Posted"); ok.type = "button"; ok.disabled = !(s && s.option_id);
    ok.onclick = function(){ set(t, s && s.action === "posted" ? "pick" : "posted"); };
    var no = el("button", "no", s && s.action === "skip" ? "Skipped" : "Skip"); no.type = "button";
    no.onclick = function(){ set(t, s && s.action === "skip" ? null : "skip"); };
    acts.appendChild(ok); acts.appendChild(no);
    b.appendChild(acts);
    if (s) b.appendChild(el("div", "state", s.action === "posted" ? "Posted by you" : s.action === "skip" ? "Skipped" : "Picked: copy it, post it in the app, then tap Posted"));
    box.appendChild(b);
    return box;
  }
  function render(code){
    current = code;
    root.textContent = "";
    var a = account(code);
    root.hidden = !a;
    if (!a) return;
    var c = counts(a);
    root.appendChild(el("h2", null, "Comments to post by hand · " + (a.handle || a.name)));
    root.appendChild(el("div", "note", a.targets.length + " posts · " + c.posted + " posted · " + c.skip + " skipped · " + c.open + " to go · voice " + a.voice_status.toUpperCase() + (a.short_by ? " · short by " + a.short_by : "") + (D.digest.mode !== "live" ? " · dry run" : "")));
    root.appendChild(el("div", "rule", "You post these yourself, from the account's app: nothing here posts. Skip a post if the poster looks under 18, the topic turned sensitive, or a comment would pile on someone."));
    if (!a.targets.length) root.appendChild(el("div", "empty", "No comment targets today."));
    a.targets.forEach(function(t){ root.appendChild(card(t)); });
    var f = el("div", "foot"); var s = el("span", "status"); s.id = "engageStatus"; s.setAttribute("role", "status"); f.appendChild(s);
    var dl = el("button", "btn small", "Download"); dl.type = "button";
    dl.onclick = function(){ var blob = new Blob([JSON.stringify(payload(), null, 1)], { type: "application/json" }); var x = document.createElement("a"); x.href = URL.createObjectURL(blob); x.download = "engage-decisions-" + D.digest.id + ".json"; document.body.appendChild(x); x.click(); x.remove(); };
    var sd = el("button", "btn small ok", "Send"); sd.type = "button"; sd.onclick = function(){ send(true); };
    f.appendChild(dl); f.appendChild(sd); root.appendChild(f);
    var det = el("details"); det.appendChild(el("summary", null, "Fallback: decisions JSON for node engage/run.mjs import-decisions"));
    var j = el("textarea", "dump"); j.id = "engageJson"; j.readOnly = true; j.value = JSON.stringify(payload(), null, 1); det.appendChild(j); root.appendChild(det);
  }
  window.OkiriEngage = { render: render, codes: D.accounts.map(function(a){ return a.code; }), counts: function(code){ var a = account(code); return a ? counts(a) : null; } };
})();
`;

/** The pieces the review page embeds: {css, html, data, js}. */
export function engageSection(digest, { endpoint = "" } = {}) {
  return {
    css: ENGAGE_CSS,
    html: `<section class="engage" id="engage" hidden></section>`,
    data: `<script type="application/json" id="engage-data">${jsonForScript(digestView(digest, { endpoint }))}</script>`,
    js: `<script>${ENGAGE_JS}</script>`,
  };
}

/** The same section on its own page, with account tabs (when the review page is not used). */
export function renderDigestPage(digest, { endpoint = "" } = {}) {
  const s = engageSection(digest, { endpoint });
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="robots" content="noindex">
<title>Comments to post</title>
<style>
:root{--bg:#f6f4f1;--panel:#fff;--ink:#1d1b19;--muted:#6b665f;--line:#e4dfd8;--accent:#FF6A1A;--ok:#1f8a4c;--bad:#b23b3b;--warn:#a86a00;--chip:#efebe5}
@media (prefers-color-scheme: dark){:root:not([data-theme="light"]){--bg:#141312;--panel:#1f1d1b;--ink:#f2efea;--muted:#a39d94;--line:#34302c;--chip:#2a2724}}
:root[data-theme="dark"]{--bg:#141312;--panel:#1f1d1b;--ink:#f2efea;--muted:#a39d94;--line:#34302c;--chip:#2a2724}
*{box-sizing:border-box}html,body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.4 -apple-system,BlinkMacSystemFont,"Inter",system-ui,sans-serif}
body{min-height:100dvh;padding:0 16px calc(24px + env(safe-area-inset-bottom))}
header{position:sticky;top:0;background:var(--bg);padding:12px 0 8px;z-index:3}
h1{font-size:18px;margin:0}.sub{color:var(--muted);font-size:13px}
.tabs{display:flex;gap:6px;overflow-x:auto;margin-top:8px}.tab{border:1px solid var(--line);background:var(--panel);color:var(--ink);border-radius:999px;padding:6px 12px;font-size:14px;white-space:nowrap}
.tab[aria-selected="true"]{border-color:var(--accent);color:var(--accent)}
.row{display:flex;flex-wrap:wrap;gap:6px;align-items:center}
.chip{background:var(--chip);border-radius:999px;padding:2px 9px;font-size:12px;color:var(--muted)}
.chip.good{color:var(--ok)}.chip.bad{color:var(--bad)}.chip.warn{color:var(--warn)}.chip.type{color:var(--accent);font-weight:600}
.ctitle{font-weight:700;font-size:16px;margin:8px 0 2px}.empty{color:var(--muted);text-align:center;padding:30px 0}
.btn{min-height:40px;border-radius:12px;border:1px solid var(--line);background:var(--panel);color:var(--ink);font-size:15px;font-weight:600;padding:0 12px}.btn.ok{border-color:var(--ok);color:var(--ok)}
${s.css}
</style>
</head>
<body>
<header><h1 id="title"></h1><div class="sub">Post the ones you like yourself, then mark them. About 10–15 minutes.</div><div class="tabs" id="tabs" role="tablist"></div></header>
<main>${s.html}</main>
${s.data}
${s.js}
<script>
(function(){
  var D = JSON.parse(document.getElementById("engage-data").textContent);
  document.getElementById("title").textContent = "Comments · " + D.digest.day + (D.digest.mode !== "live" ? " · dry run" : "");
  var i = 0;
  function tabs(){
    var box = document.getElementById("tabs"); box.textContent = "";
    D.accounts.forEach(function(a, k){ var b = document.createElement("button"); b.className = "tab"; b.textContent = (a.handle || a.name) + " · " + a.targets.length;
      b.setAttribute("role", "tab"); b.setAttribute("aria-selected", String(k === i)); b.onclick = function(){ i = k; tabs(); window.OkiriEngage.render(a.code); }; box.appendChild(b); });
  }
  tabs();
  if (D.accounts[0]) window.OkiriEngage.render(D.accounts[0].code);
})();
</script>
</body>
</html>
`;
}

export function writeDigestPage(outDir, digest, opts) {
  fs.mkdirSync(outDir, { recursive: true });
  const f = path.join(outDir, `engage-${digest.id}.html`);
  fs.writeFileSync(f, renderDigestPage(digest, opts));
  return f;
}
