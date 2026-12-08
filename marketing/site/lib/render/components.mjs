// Shared building blocks for every page type: target sentences with tap-a-word and the
// bilingual line, audio slots, the video embed facade, quizzes, word lists, placeholders.
import { esc, marks, jsonAttr } from "../util.mjs";
import { tapHtml } from "../tokens.mjs";

let PH = "[PLACEHOLDER]";
export function setPlaceholderMarker(m) { PH = m; }
export const isPlaceholder = (s) => typeof s === "string" && s.startsWith(PH);

/** Any text: placeholder text renders visibly as a placeholder, never as real content. */
export function txt(s, { mark = false } = {}) {
  if (isPlaceholder(s)) return `<span class="ph" title="Placeholder: not written or reviewed yet">${esc(s.slice(PH.length).trim() || "Placeholder")}</span>`;
  return mark ? marks(s) : esc(s);
}

/** A target-language line with its English underneath (bilingual toggle shows/hides .tr). */
export function sentence(item, ctx, { tag = "span", tap = true } = {}) {
  if (!item) return "";
  const t = item.t ?? "";
  const inner = isPlaceholder(t) ? txt(t) : tap ? tapHtml(t, ctx.page.glossary, ctx.lang.lang) : marks(t);
  const en = item.en ? `<span class="tr" lang="en">${txt(item.en)}</span>` : "";
  return `<${tag} class="s"><span class="tl" lang="${esc(ctx.lang.lang)}">${inner}</span>${en}</${tag}>`;
}

export function target(s, ctx) {
  return `<span class="tl" lang="${esc(ctx.lang.lang)}">${isPlaceholder(s) ? txt(s) : marks(s)}</span>`;
}

const SPEAKER = '<svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18"><path fill="currentColor" d="M4 9v6h4l5 4V5L8 9H4zm12.5 3a4.5 4.5 0 0 0-2.5-4v8a4.5 4.5 0 0 0 2.5-4zM14 3.2v2.1a7 7 0 0 1 0 13.4v2.1a9 9 0 0 0 0-17.6z"/></svg>';

/** Audio narration slot: a player when the file exists, otherwise a labelled pending slot. */
export function audioSlot(audio, label = "Listen") {
  if (audio?.src) return `<audio class="audio" controls preload="none" src="${esc(audio.src)}" aria-label="${esc(label)}"></audio>`;
  return `<span class="audio-slot" role="note" title="Audio is recorded after review">${SPEAKER}<span>Audio coming soon</span></span>`;
}

export function embedSrc(video, start) {
  const s = Math.max(0, Math.floor(start ?? video.start ?? 0));
  switch (video.provider) {
    case "youtube": return `https://www.youtube-nocookie.com/embed/${encodeURIComponent(video.id)}?start=${s}&autoplay=1&rel=0`;
    case "dailymotion": return `https://www.dailymotion.com/embed/video/${encodeURIComponent(video.id)}?start=${s}&autoplay=1`;
    case "tiktok": return `https://www.tiktok.com/embed/v2/${encodeURIComponent(video.id)}`;
    default: return video.src ?? "";
  }
}

/** Click-to-load embed (no third-party requests until the reader taps play). */
export function videoEmbed(video, { title } = {}) {
  if (!video || !(video.id || video.src)) return "";
  const t = video.title ?? title ?? "Video";
  const credit = video.credit ? `<figcaption class="credit">${txt(video.credit)}${video.url ? ` · <a href="${esc(video.url)}" rel="noopener nofollow">source</a>` : ""}</figcaption>` : "";
  if (video.provider === "self") return `<figure class="video"><video controls preload="none" src="${esc(video.src)}" poster="${esc(video.poster ?? "")}"></video>${credit}</figure>`;
  return `<figure class="video"><div class="embed" data-src="${esc(embedSrc(video))}" data-provider="${esc(video.provider)}" data-id="${esc(video.id)}">
<button type="button" class="embed-play" aria-label="Play video: ${esc(t)}"><span class="embed-icon" aria-hidden="true">▶</span><span>${esc(t)}</span><small>Loads ${esc(video.provider)} when you tap</small></button></div>${credit}</figure>`;
}

export function figure(img) {
  if (!img?.src) return "";
  return `<figure class="photo"><img src="${esc(img.src)}" alt="${esc(img.alt ?? "")}" loading="lazy" decoding="async"${img.width ? ` width="${img.width}" height="${img.height}"` : ""}>
<figcaption class="credit">${txt(img.credit ?? "")}${img.license ? ` · ${esc(img.license)}` : ""}${img.url ? ` · <a href="${esc(img.url)}" rel="noopener nofollow">source</a>` : ""}</figcaption></figure>`;
}

export function wordList(words, ctx, title = "Word list") {
  if (!words?.length) return "";
  return `<section class="card words" aria-labelledby="wl"><h2 id="wl">${esc(title)}</h2><dl class="wl">${words.map((w) =>
    `<div><dt>${target(w.t, ctx)}</dt><dd>${txt(w.en)}${w.note_en ? `<small>${txt(w.note_en)}</small>` : ""}</dd></div>`).join("")}</dl></section>`;
}

/** Multiple-choice quiz. Scoring is client-side; without JS the answers are in a <details>. */
export function quiz(items, ctx, title = "Quick quiz") {
  if (!items?.length) return "";
  const qs = items.map((q, i) => {
    const choices = (q.choices ?? []).map((c, j) => `<li><label><input type="radio" name="q${i}" value="${j}"> ${c.t != null ? target(c.t, ctx) : txt(c.en)}</label></li>`).join("");
    const answer = q.choices?.[q.answer];
    return `<fieldset class="q" data-answer="${Number(q.answer)}"><legend>${i + 1}. ${q.t ? target(q.t, ctx) + " " : ""}${txt(q.q_en)}</legend><ul class="choices">${choices}</ul>
<p class="explain" hidden>${txt(q.explain_en ?? "")}</p><details class="nojs-answer"><summary>Answer</summary>${answer ? (answer.t != null ? target(answer.t, ctx) : txt(answer.en)) : ""}${q.explain_en ? ` — ${txt(q.explain_en)}` : ""}</details></fieldset>`;
  }).join("");
  return `<section class="card quiz" data-quiz><h2>${esc(title)}</h2><form>${qs}<div class="quiz-foot"><button type="submit" class="btn">Check answers</button><output class="score" aria-live="polite"></output></div></form></section>`;
}

export function tagList(items) {
  return items?.length ? `<ul class="tags">${items.map((x) => `<li>${esc(x)}</li>`).join("")}</ul>` : "";
}

export function glossaryScript(page) {
  const g = page.glossary ?? {};
  if (!Object.keys(g).length) return "";
  return `<script type="application/json" id="glossary">${JSON.stringify(g).replace(/</g, "\\u003c")}</script>`;
}

export function dataAttr(name, obj) {
  return `data-${name}="${jsonAttr(obj)}"`;
}

export function sources(list) {
  if (!list?.length) return "";
  return `<section class="sources"><h2>Sources</h2><ol>${list.map((s) => `<li>${s.url ? `<a href="${esc(s.url)}" rel="noopener nofollow">${txt(s.credit ?? s.url)}</a>` : txt(s.credit ?? "")}${s.what ? ` — ${txt(s.what)}` : ""}${s.license ? ` <small>(${esc(s.license)})</small>` : ""}</li>`).join("")}</ol></section>`;
}
