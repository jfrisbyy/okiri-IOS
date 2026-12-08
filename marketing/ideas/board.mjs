// The evening idea board: one static, phone-friendly swipe page per day (HTML + CSS + JS, no
// framework). Swipe right or tap ✅ to post, swipe up or tap ⭐ to star (backlog), swipe left or
// tap ✖ to skip. Picks are sent to a configurable JSON endpoint (the local server in server.mjs,
// or any URL taking contracts/picks.schema.json); if that fails, the page exports a picks file to
// import with `node ideas/run.mjs import-picks <file>`.
// The page holds only card data and English UI strings; card text is set with textContent.

import fs from "node:fs";
import path from "node:path";

function jsonForScript(obj) {
  return JSON.stringify(obj).replace(/</g, "\\u003c").replace(/>/g, "\\u003e").replace(/&/g, "\\u0026").replace(/\u2028/g, "\\u2028").replace(/\u2029/g, "\\u2029");
}

/** Only what the page needs from each card. */
export function boardCardView(c) {
  return {
    id: c.id, lang: c.lang, type: c.type, scout: c.scout, source_language: c.source_language,
    source: c.source, teaching_moment: c.teaching_moment, hook_line: c.hook_line, summary_en: c.summary_en,
    rights_tier: c.rights_tier, sensitivity: c.sensitivity, promotable: c.promotable, freshness: c.freshness,
    expires_at: c.expires_at, predicted_score: c.predicted_score, score_explain: c.score_explain, mock: !!c.mock,
  };
}

export function renderBoard(board, cardsById, { endpoint = "", langNames = {} } = {}) {
  const data = {
    board: { id: board.id, kind: board.kind, day: board.day, mode: board.mode, created_at: board.created_at },
    endpoint,
    languages: Object.entries(board.languages).map(([code, l]) => ({
      code, name: langNames[code] ?? code, mode: l.mode, slots: l.slots,
      cards: l.card_ids.map((id) => cardsById[id]).filter(Boolean).map(boardCardView),
    })),
  };
  const title = board.kind === "fast" ? `Fast lane ${board.day}` : `Idea board ${board.day}`;
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="robots" content="noindex">
<title>${title}</title>
<style>
:root{--bg:#f6f4f1;--panel:#fff;--ink:#1d1b19;--muted:#6b665f;--line:#e4dfd8;--accent:#FF6A1A;--ok:#1f8a4c;--star:#c78a00;--skip:#b23b3b;--chip:#efebe5}
@media (prefers-color-scheme: dark){:root:not([data-theme="light"]){--bg:#141312;--panel:#1f1d1b;--ink:#f2efea;--muted:#a39d94;--line:#34302c;--chip:#2a2724}}
:root[data-theme="dark"]{--bg:#141312;--panel:#1f1d1b;--ink:#f2efea;--muted:#a39d94;--line:#34302c;--chip:#2a2724}
*{box-sizing:border-box}html,body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.4 -apple-system,BlinkMacSystemFont,"Inter",system-ui,sans-serif}
body{min-height:100dvh;padding:0 16px calc(16px + env(safe-area-inset-bottom))}
header{position:sticky;top:0;background:var(--bg);padding:12px 0 8px;z-index:2}
h1{font-size:18px;margin:0}.sub{color:var(--muted);font-size:13px}
.tabs{display:flex;gap:6px;overflow-x:auto;margin-top:8px}.tab{border:1px solid var(--line);background:var(--panel);color:var(--ink);border-radius:999px;padding:6px 12px;font-size:14px;white-space:nowrap}
.tab[aria-selected="true"]{border-color:var(--accent);color:var(--accent)}
.stage{position:relative;max-width:520px;margin:8px auto 0;min-height:420px}
.card{background:var(--panel);border:1px solid var(--line);border-radius:18px;overflow:hidden;touch-action:pan-y;user-select:none;transition:transform .2s ease,opacity .2s ease;box-shadow:0 6px 24px rgba(0,0,0,.08)}
.thumb{aspect-ratio:16/9;background:var(--chip);display:flex;align-items:center;justify-content:center;color:var(--muted);font-weight:600;letter-spacing:.04em;text-transform:uppercase;overflow:hidden}
.thumb.none{aspect-ratio:4/1}.thumb img{width:100%;height:100%;object-fit:cover;display:block}
.body{padding:14px 16px 16px}.row{display:flex;flex-wrap:wrap;gap:6px;align-items:center}
.chip{background:var(--chip);border-radius:999px;padding:2px 9px;font-size:12px;color:var(--muted)}
.chip.warn{color:var(--skip)}.chip.good{color:var(--ok)}.chip.type{color:var(--accent);font-weight:600}
.score{margin-left:auto;font-weight:700;font-size:20px}.score small{font-weight:400;color:var(--muted);font-size:12px}
.hook{font-size:20px;font-weight:700;margin:10px 0 6px}.tm{margin:0 0 8px}.src{font-size:13px;color:var(--muted);word-break:break-word}
.src a{color:inherit}.why{font-size:12px;color:var(--muted);margin-top:8px}
.actions{display:flex;gap:12px;justify-content:center;max-width:520px;margin:14px auto 0}
.btn{flex:1;min-height:54px;border-radius:14px;border:1px solid var(--line);background:var(--panel);color:var(--ink);font-size:22px}
.btn:active{transform:scale(.97)}.btn.post{border-color:var(--ok)}.btn.star{border-color:var(--star)}.btn.skip{border-color:var(--skip)}
.minor{display:flex;gap:10px;justify-content:center;margin-top:10px;flex-wrap:wrap}.link{background:none;border:0;color:var(--muted);text-decoration:underline;font-size:14px;padding:6px}
.done{background:var(--panel);border:1px solid var(--line);border-radius:18px;padding:18px;max-width:520px;margin:8px auto}
.done textarea{width:100%;min-height:120px;font:12px ui-monospace,monospace;background:var(--chip);color:var(--ink);border:0;border-radius:10px;padding:8px}
.status{font-size:13px;color:var(--muted);text-align:center;margin-top:8px;min-height:18px}
.empty{color:var(--muted);text-align:center;padding:40px 0}
</style>
</head>
<body>
<header>
  <h1 id="title"></h1>
  <div class="sub" id="sub"></div>
  <div class="tabs" id="tabs" role="tablist"></div>
</header>
<main>
  <div class="stage" id="stage"></div>
  <div class="actions" id="actions">
    <button class="btn skip" data-act="skip" aria-label="Skip">✖</button>
    <button class="btn star" data-act="star" aria-label="Star to backlog">⭐</button>
    <button class="btn post" data-act="post" aria-label="Post">✅</button>
  </div>
  <div class="minor"><button class="link" id="undo">Undo</button><button class="link" id="finish">Review and send</button></div>
  <div class="status" id="status" role="status"></div>
  <section class="done" id="done" hidden>
    <strong id="doneTitle"></strong>
    <p class="sub" id="doneText"></p>
    <div class="row"><button class="btn post" id="send" style="font-size:16px">Send picks</button><button class="btn" id="download" style="font-size:16px">Download file</button></div>
    <p class="sub">Fallback: copy this and run <code>node ideas/run.mjs import-picks &lt;file&gt;</code>.</p>
    <textarea id="json" readonly></textarea>
  </section>
</main>
<script type="application/json" id="data">${jsonForScript(data)}</script>
<script>
(function(){
  var DATA = JSON.parse(document.getElementById("data").textContent);
  var params = new URLSearchParams(location.search);
  var hash = new URLSearchParams(location.hash.slice(1));
  var endpoint = params.get("endpoint") || DATA.endpoint || "";
  var token = hash.get("token") || "";
  var KEY = "okiri-picks-" + DATA.board.id;
  var picks = {};
  try { picks = JSON.parse(localStorage.getItem(KEY) || "{}") || {}; } catch (e) { picks = {}; }
  var history = [];
  var langIdx = 0;
  var $ = function(id){ return document.getElementById(id); };
  function el(tag, cls, text){ var n = document.createElement(tag); if (cls) n.className = cls; if (text != null) n.textContent = text; return n; }
  function save(){ try { localStorage.setItem(KEY, JSON.stringify(picks)); } catch (e) {} }
  function curated(){ return DATA.languages.filter(function(l){ return l.cards.length > 0; }); }
  function lang(){ return curated()[langIdx]; }
  function remaining(l){ return l.cards.filter(function(c){ return !picks[c.id]; }); }
  function count(l, act){ return l.cards.filter(function(c){ return picks[c.id] && picks[c.id].action === act; }).length; }
  function hoursLeft(iso){ if (!iso) return null; return Math.round((Date.parse(iso) - Date.now()) / 36e5); }

  $("title").textContent = (DATA.board.kind === "fast" ? "Fast lane · " : "Tomorrow · ") + DATA.board.day + (DATA.board.mode !== "live" ? " · dry run" : "");
  var auto = DATA.languages.filter(function(l){ return l.mode === "autopilot"; }).map(function(l){ return l.name; });
  function renderTabs(){
    var tabs = $("tabs"); tabs.textContent = "";
    curated().forEach(function(l, i){
      var b = el("button", "tab", l.name + " " + count(l, "post") + "/" + l.slots);
      b.setAttribute("role", "tab"); b.setAttribute("aria-selected", String(i === langIdx));
      b.onclick = function(){ langIdx = i; render(); };
      tabs.appendChild(b);
    });
    var l = lang();
    $("sub").textContent = l ? ("Pick about " + l.slots + " to post · " + remaining(l).length + " left" + (auto.length ? " · autopilot: " + auto.join(", ") : "")) : "Nothing to pick.";
  }
  function chip(text, cls){ return el("span", "chip" + (cls ? " " + cls : ""), text); }
  function cardNode(c){
    var card = el("article", "card");
    var thumb = el("div", "thumb");
    if (c.source && c.source.thumbnail && /^https:\\/\\//.test(c.source.thumbnail)) {
      var img = new Image(); img.alt = ""; img.loading = "lazy"; img.referrerPolicy = "no-referrer"; img.src = c.source.thumbnail;
      img.onerror = function(){ thumb.textContent = c.type; };
      thumb.appendChild(img);
    } else { thumb.textContent = c.type; thumb.className = "thumb none"; }
    card.appendChild(thumb);
    var b = el("div", "body");
    var r = el("div", "row");
    r.appendChild(chip(c.type, "type"));
    if (c.scout !== c.type) r.appendChild(chip(c.scout));
    if (c.source_language !== c.lang) r.appendChild(chip(c.source_language.toUpperCase() + " source"));
    if (c.freshness !== c.type) r.appendChild(chip(c.freshness));
    var h = hoursLeft(c.expires_at); if (h != null) r.appendChild(chip("expires " + (h <= 0 ? "now" : "in " + h + " h"), h < 24 ? "warn" : ""));
    if (c.mock) r.appendChild(chip("mock", "warn"));
    var s = el("span", "score", String(c.predicted_score)); s.appendChild(el("small", null, " /100")); r.appendChild(s);
    b.appendChild(r);
    b.appendChild(el("div", "hook", c.hook_line));
    b.appendChild(el("p", "tm", c.teaching_moment));
    var flags = el("div", "row");
    flags.appendChild(chip("rights: " + c.rights_tier.replace("_", " "), c.rights_tier === "original" || c.rights_tier === "licensed" ? "good" : "warn"));
    flags.appendChild(chip(c.promotable ? "promotable" : "not promotable", c.promotable ? "good" : "warn"));
    (c.sensitivity || []).forEach(function(f){ flags.appendChild(chip("sensitive: " + f, "warn")); });
    b.appendChild(flags);
    var src = el("p", "src");
    if (c.source && c.source.url && /^https?:\\/\\//.test(c.source.url)) { var a = el("a", null, c.source.title || c.source.url); a.href = c.source.url; a.target = "_blank"; a.rel = "noopener noreferrer"; src.appendChild(a); }
    else if (c.source && c.source.title) src.textContent = c.source.title;
    if (c.source && c.source.outlet) src.appendChild(document.createTextNode(" · " + c.source.outlet));
    if (c.summary_en) { src.appendChild(el("br")); src.appendChild(document.createTextNode(c.summary_en)); }
    b.appendChild(src);
    if (c.score_explain && c.score_explain.length) b.appendChild(el("div", "why", "Why: " + c.score_explain.map(function(e){ return e.feature + (e.weight > 0 ? " +" : " ") + e.weight; }).join(" · ")));
    card.appendChild(b);
    swipe(card, c);
    return card;
  }
  function swipe(node, c){
    var x0 = null, y0 = null, dx = 0, dy = 0;
    node.addEventListener("pointerdown", function(e){ if (e.target.closest("a")) return; x0 = e.clientX; y0 = e.clientY; node.setPointerCapture(e.pointerId); node.style.transition = "none"; });
    node.addEventListener("pointermove", function(e){ if (x0 == null) return; dx = e.clientX - x0; dy = e.clientY - y0; node.style.transform = "translate(" + dx + "px," + Math.min(0, dy) + "px) rotate(" + dx / 30 + "deg)"; });
    function end(){ if (x0 == null) return; node.style.transition = ""; var act = null;
      if (dx > 90) act = "post"; else if (dx < -90) act = "skip"; else if (dy < -90) act = "star";
      x0 = null; if (act) decide(c, act); else node.style.transform = ""; dx = dy = 0; }
    node.addEventListener("pointerup", end); node.addEventListener("pointercancel", end);
  }
  function decide(c, act){
    picks[c.id] = { idea_id: c.id, action: act, at: new Date().toISOString() };
    history.push(c.id); save(); queueSend(); render();
  }
  function payload(){
    return { schema: "okiri.picks/1", board_id: DATA.board.id, sent_at: new Date().toISOString(), client: "board-page",
      picks: Object.keys(picks).map(function(k){ return picks[k]; }) };
  }
  var timer = null;
  function queueSend(){ if (!endpoint) return; clearTimeout(timer); timer = setTimeout(function(){ send(false); }, 800); }
  function send(loud){
    if (!endpoint) { if (loud) $("status").textContent = "No endpoint set. Download the file instead."; return; }
    var headers = { "content-type": "application/json" }; if (token) headers.authorization = "Bearer " + token;
    fetch(endpoint, { method: "POST", headers: headers, body: JSON.stringify(payload()) })
      .then(function(r){ if (!r.ok) throw new Error(String(r.status)); return r.json(); })
      .then(function(j){ $("status").textContent = "Saved to server (" + (j.applied != null ? j.applied + " applied" : "ok") + ")."; })
      .catch(function(){ $("status").textContent = "Could not reach the server. Your picks are kept on this phone; download the file at the end."; });
  }
  function render(){
    renderTabs();
    var stage = $("stage"); stage.textContent = "";
    var l = lang();
    var left = l ? remaining(l) : [];
    $("actions").hidden = left.length === 0;
    if (!l) { stage.appendChild(el("div", "empty", "No cards on this board.")); return finish(); }
    if (left.length === 0) {
      var next = curated().findIndex(function(x){ return remaining(x).length > 0; });
      if (next >= 0) { langIdx = next; return render(); }
      return finish();
    }
    stage.appendChild(cardNode(left[0]));
  }
  function finish(){
    var p = payload();
    var posts = p.picks.filter(function(x){ return x.action === "post"; }).length;
    var stars = p.picks.filter(function(x){ return x.action === "star"; }).length;
    $("done").hidden = false;
    $("doneTitle").textContent = posts + " to post · " + stars + " starred · " + (p.picks.length - posts - stars) + " skipped";
    $("doneText").textContent = "Anything not picked by the cutoff is auto-filled from the backlog (never news or sensitive items).";
    $("json").value = JSON.stringify(p, null, 1);
  }
  document.querySelectorAll("[data-act]").forEach(function(b){ b.onclick = function(){ var l = lang(); var left = l ? remaining(l) : []; if (left[0]) decide(left[0], b.getAttribute("data-act")); }; });
  $("undo").onclick = function(){ var id = history.pop(); if (id) { delete picks[id]; save(); queueSend(); $("done").hidden = true; render(); } };
  $("finish").onclick = finish;
  $("send").onclick = function(){ send(true); };
  $("download").onclick = function(){
    var blob = new Blob([JSON.stringify(payload(), null, 1)], { type: "application/json" });
    var a = document.createElement("a"); a.href = URL.createObjectURL(blob); a.download = "picks-" + DATA.board.id + ".json"; document.body.appendChild(a); a.click(); a.remove();
  };
  render();
})();
</script>
</body>
</html>
`;
}

export function writeBoardFiles(outDir, board, cardsById, opts) {
  fs.mkdirSync(outDir, { recursive: true });
  const html = path.join(outDir, `board-${board.id}.html`);
  fs.writeFileSync(html, renderBoard(board, cardsById, opts));
  return html;
}
