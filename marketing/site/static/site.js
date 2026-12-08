// Okiri site behaviours. Progressive enhancement: every page reads fine without JS.
// Level switch, bilingual toggle, tap-a-word (precomputed glossary, no live API), quizzes,
// video facade, clip seeking, daily game with streak and spoiler-free share grid, quiz result
// cards, the email form, the "How do you say…?" search with its query log, tracked /go/ links.
import { rank } from "./search-core.js";
import { fold, graphemes as graph, nextStreak, scoreGuess, shareText } from "./game-core.js";

const $ = (s, r = document) => r.querySelector(s);
const $$ = (s, r = document) => [...r.querySelectorAll(s)];
const store = {
  get(k, d) { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } },
  set(k, v) { try { localStorage.setItem(k, JSON.stringify(v)); } catch { /* private mode */ } },
};
const body = document.body;
const endpoints = JSON.parse(body.dataset.endpoints || "{}");
document.documentElement.classList.add("js");
body.classList.add("js");

function beacon(url, data) {
  if (!url) return;
  const blob = new Blob([JSON.stringify(data)], { type: "application/json" });
  if (!(navigator.sendBeacon && navigator.sendBeacon(url, blob))) fetch(url, { method: "POST", body: blob, keepalive: true }).catch(() => {});
}

// ---- bilingual toggle (remembered) and level switch
const bi = $$("[data-bilingual]");
if (bi.length) {
  const on = store.get("okiri.bilingual", bi[0].checked);
  const apply = (v) => { body.classList.toggle("show-en", v); bi.forEach((b) => (b.checked = v)); };
  apply(on);
  bi.forEach((b) => b.addEventListener("change", () => { apply(b.checked); store.set("okiri.bilingual", b.checked); }));
}
$$(".lvl").forEach((btn) => btn.addEventListener("click", () => {
  const l = btn.dataset.level;
  $$(".lvl").forEach((b) => b.setAttribute("aria-selected", String(b === btn)));
  $$(".level").forEach((s) => (s.hidden = s.dataset.level !== l));
  store.set("okiri.level", l);
}));
{
  const saved = store.get("okiri.level", null);
  const b = saved && $(`.lvl[data-level="${CSS.escape(saved)}"]:not(:disabled)`);
  if (b) b.click();
}

// ---- tap-a-word
const gl = $("#glossary") ? JSON.parse($("#glossary").textContent) : {};
const pop = $(".pop");
let openWord = null;
function closePop() { if (pop) pop.hidden = true; if (openWord) openWord.setAttribute("aria-expanded", "false"); openWord = null; }
document.addEventListener("click", (e) => {
  const w = e.target.closest(".w:not(.demo)");
  if (!w) { if (!e.target.closest(".pop")) closePop(); return; }
  const g = gl[w.dataset.k];
  if (!g || !pop) return;
  if (openWord === w) return closePop();
  closePop();
  pop.innerHTML = "";
  const b = document.createElement("b"); b.textContent = w.textContent; pop.append(b);
  const en = document.createElement("span"); en.textContent = g.en; pop.append(en);
  if (g.lemma && g.lemma !== w.textContent) { const s = document.createElement("small"); s.textContent = `from ${g.lemma}`; pop.append(s); }
  if (g.note_en) { const s = document.createElement("small"); s.textContent = g.note_en; pop.append(s); }
  const r = w.getBoundingClientRect();
  pop.hidden = false;
  const top = r.bottom + 8 + pop.offsetHeight > innerHeight ? r.top - pop.offsetHeight - 8 : r.bottom + 8;
  pop.style.top = `${Math.max(8, top)}px`;
  pop.style.left = `${Math.min(Math.max(8, r.left), innerWidth - pop.offsetWidth - 8)}px`;
  w.setAttribute("aria-expanded", "true");
  openWord = w;
});
document.addEventListener("keydown", (e) => e.key === "Escape" && closePop());
addEventListener("scroll", closePop, { passive: true });

// ---- quizzes
$$("[data-quiz] form").forEach((form) => form.addEventListener("submit", (e) => {
  e.preventDefault();
  let right = 0;
  const qs = $$(".q", form);
  qs.forEach((q) => {
    const ans = Number(q.dataset.answer);
    const picked = $("input:checked", q);
    $$("label", q).forEach((l, i) => { l.classList.toggle("picked", l.contains(picked)); l.classList.toggle("correct", i === ans); });
    const ok = picked && Number(picked.value) === ans;
    q.classList.toggle("right", !!ok); q.classList.toggle("wrong", !ok);
    $(".explain", q).hidden = false;
    if (ok) right++;
  });
  $(".score", form).textContent = `${right} / ${qs.length}`;
}));

// ---- video facade and clip seeking
function play(embed, start) {
  let src = embed.dataset.src;
  if (start != null) src = src.replace(/([?&])(start|startTime)=\d+/, `$1$2=${Math.floor(start)}`);
  const f = document.createElement("iframe");
  f.src = src; f.title = "Video"; f.allow = "autoplay; encrypted-media; picture-in-picture; fullscreen"; f.allowFullscreen = true; f.loading = "lazy";
  embed.replaceChildren(f);
}
$$(".embed-play").forEach((b) => b.addEventListener("click", () => play(b.closest(".embed"))));
$$("[data-seek]").forEach((b) => b.addEventListener("click", () => { const em = $(".embed"); if (em) { play(em, Number(b.dataset.seek)); em.scrollIntoView({ block: "nearest" }); } }));

// ---- share helpers
async function share(text, url) {
  try { if (navigator.share) { await navigator.share({ text, url }); return "Shared"; } } catch { return ""; }
  try { await navigator.clipboard.writeText(url ? `${text}\n${url}` : text); return "Copied to clipboard"; } catch { return text; }
}
function cardData() { const t = $("#card-data"); return t ? JSON.parse(t.innerHTML.replace(/&quot;/g, '"').replace(/&amp;/g, "&")) : {}; }
async function shareCard(lines) {
  const d = cardData();
  const c = document.createElement("canvas"); c.width = 1080; c.height = 1080;
  const x = c.getContext("2d");
  x.fillStyle = "#141416"; x.fillRect(0, 0, 1080, 1080);
  const g = x.createRadialGradient(1000, 80, 10, 1000, 80, 700); g.addColorStop(0, "rgba(255,106,26,.45)"); g.addColorStop(1, "rgba(255,106,26,0)");
  x.fillStyle = g; x.fillRect(0, 0, 1080, 1080);
  x.fillStyle = d.accent || "#FF6A1A"; x.beginPath(); x.arc(110, 110, 22, 0, 7); x.fill();
  x.fillStyle = "#fff"; x.font = "800 44px Inter, sans-serif"; x.fillText(d.brand || "Okiri", 150, 126);
  let y = 330;
  lines.forEach(([text, size, color]) => {
    x.fillStyle = color || "#fff"; x.font = `800 ${size}px Inter, sans-serif`;
    const words = String(text).split(" "); let line = "";
    for (const w of words) { if (x.measureText(`${line}${w} `).width > 900 && line) { x.fillText(line.trim(), 90, y); y += size * 1.15; line = ""; } line += `${w} `; }
    x.fillText(line.trim(), 90, y); y += size * 1.45;
  });
  x.fillStyle = "#C9C9D1"; x.font = "600 32px Inter, sans-serif"; x.fillText((d.url || location.href).replace(/^https?:\/\//, ""), 90, 1000);
  const blob = await new Promise((r) => c.toBlob(r, "image/png"));
  const file = new File([blob], "okiri-result.png", { type: "image/png" });
  try { if (navigator.canShare?.({ files: [file] })) return await navigator.share({ files: [file], text: lines.map((l) => l[0]).join(" — "), url: d.url }); } catch { return; }
  const a = document.createElement("a"); a.href = URL.createObjectURL(blob); a.download = file.name; a.click();
}

// ---- personality quiz
$$("[data-personality]").forEach((box) => {
  const form = $("form", box);
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    const votes = {};
    $$("input:checked", form).forEach((i) => (votes[i.value] = (votes[i.value] || 0) + 1));
    const top = Object.entries(votes).sort((a, b) => b[1] - a[1])[0]?.[0];
    $$(".result", box).forEach((r) => (r.hidden = r.dataset.result !== top));
    const res = $(`.result[data-result="${CSS.escape(top || "")}"]`, box);
    const btn = $("[data-share-card]", box); btn.hidden = !res;
    btn.onclick = () => shareCard([[`My ${box.dataset.langname} result:`, 40, "#C9C9D1"], [$("h2", res).textContent, 72], [$(".big", res)?.textContent || "", 64, "#FF6A1A"]]);
    res?.scrollIntoView({ behavior: "smooth", block: "center" });
  });
});

// ---- cognates: "you already know N words"
$$("[data-cognates]").forEach((box) => {
  $$(".cog", box).forEach((b) => b.addEventListener("click", () => b.setAttribute("aria-pressed", String(b.getAttribute("aria-pressed") !== "true"))));
  $("[data-reveal]", box).addEventListener("click", () => {
    const n = $$('.cog[aria-pressed="true"]', box).length;
    box.classList.add("revealed");
    $(".score", box).textContent = `You already know ${n} of ${box.dataset.total} ${box.dataset.langname} words.`;
    const btn = $("[data-share-card]", box); btn.hidden = false;
    btn.onclick = () => shareCard([["I already know", 48, "#C9C9D1"], [`${n} ${box.dataset.langname} words`, 96, "#FF6A1A"], ["without a single lesson. How many do you?", 40]]);
  });
});

// ---- name pronouncer filter
$$("[data-names]").forEach((box) => $("[data-filter]", box).addEventListener("input", (e) => {
  const q = e.target.value.trim().toLowerCase();
  $$(".name", box).forEach((li) => (li.hidden = q && !li.dataset.name.includes(q)));
}));

// ---- daily game
function decode(a) { const s = new TextDecoder().decode(Uint8Array.from(atob(a), (c) => c.charCodeAt(0))); return [...s].reverse().join(""); }
$$("[data-game]").forEach((box) => {
  const answer = decode(box.dataset.a), n = Number(box.dataset.len), max = Number(box.dataset.max);
  const day = box.dataset.day, key = `okiri.game.${box.dataset.lang}`;
  const st = store.get(key, { days: {}, streak: 0, best: 0, last: null });
  const rows = $$(".g-row", box), msg = $(".g-msg", box), form = $(".g-form", box);
  const today = st.days[day] || { guesses: [], done: false, won: false };
  const paint = (i, guess) => scoreGuess(guess, answer).forEach((s, j) => { const c = rows[i].children[j]; c.textContent = graph(guess)[j]; c.className = `g-cell ${s}`; });
  const finish = () => {
    form.hidden = true;
    $(".g-end", box).hidden = false;
    $(".g-answer", box).textContent = today.won ? `Got it in ${today.guesses.length}!` : `Today's word: ${answer}`;
    $(".g-explain-slot", box).replaceChildren($(".g-explain", box).content.cloneNode(true));
    $(".g-stats", box).textContent = `Streak: ${st.streak} · Best: ${st.best}`;
  };
  today.guesses.forEach((g, i) => paint(i, g));
  if (today.done) finish();
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    const input = $("input", form), guess = input.value.trim().toLowerCase();
    if (graph(guess).length !== n) { msg.textContent = `Use exactly ${n} letters.`; return; }
    today.guesses.push(guess); paint(today.guesses.length - 1, guess); input.value = ""; msg.textContent = "";
    const won = fold(guess) === fold(answer);
    if (won || today.guesses.length >= max) {
      today.done = true; today.won = won;
      Object.assign(st, nextStreak(st, day, won));
      finish();
    }
    st.days[day] = today; store.set(key, st);
  });
  $("[data-share]", box).addEventListener("click", async (e) => {
    const text = shareText({ langName: box.dataset.langname, number: box.dataset.number, guesses: today.guesses, answer, max, won: today.won });
    e.target.textContent = (await share(text, location.href.split("?")[0])) || "Share result";
  });
});

// ---- email capture (provider-agnostic endpoint)
$$("[data-subscribe]").forEach((f) => f.addEventListener("submit", async (e) => {
  e.preventDefault();
  const out = $(".sub-msg", f), data = Object.fromEntries(new FormData(f));
  if (data.website) return;
  out.textContent = "Sending…";
  try {
    const r = await fetch(f.action, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(data) });
    out.textContent = r.ok ? "Check your inbox to confirm." : "That didn't work. Please try again.";
  } catch { out.textContent = "That didn't work. Please try again."; }
}));

// ---- tracked app links: log the click; the /go/ page then sends on to the App Store
$$("a[data-go]").forEach((a) => a.addEventListener("click", () => beacon(endpoints.click_log, { href: a.getAttribute("href"), page: body.dataset.page || null, at: "footer" })));

// ---- print
$$("[data-print]").forEach((b) => b.addEventListener("click", () => print()));

// ---- "How do you say…?" search page
const sp = $("[data-search-page]");
if (sp) {
  const q = new URLSearchParams(location.search).get("q")?.trim() || "";
  const input = $("#q"); if (input) input.value = q;
  if (q) {
    const idx = await fetch(sp.dataset.index).then((r) => r.json()).catch(() => ({ entries: [] }));
    const hits = rank(q, idx.entries, { stop: idx.stop || [] });
    const best = hits[0];
    const matched = best && best.score >= Number(sp.dataset.threshold);
    beacon(endpoints.search_log, { q: q.slice(0, 120), lang: body.dataset.lang, matched: matched ? best.entry.url : null, score: best?.score ?? 0 });
    if (matched) location.replace(best.entry.url);
    else {
      $(".search-none", sp).hidden = false;
      $(".search-q", sp).textContent = q;
      const list = $(".results-list", sp);
      hits.slice(0, 5).forEach((h) => { const li = document.createElement("li"); const a = document.createElement("a"); a.href = h.entry.url; a.textContent = h.entry.title; li.append(a); list.append(li); });
    }
  }
}
