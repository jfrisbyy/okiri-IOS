// Dry-run Studio: instead of new renders (voice credits, minutes of Remotion per video), each
// idea in the production order is matched to an already-rendered example from the engine's review
// queue (OUT/review-queue.json, written by engine/queue.py), same type first. The example keeps its
// own reviewed script, type and id: the idea only lends its trial plan and its id for the analytics
// join, and the item says it is a stand-in. Languages without examples produce nothing.

import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";

/** Rendered examples per language from <examplesDir>/review-queue.json. Paths are resolved and checked. */
export function loadExamples({ examplesDir, workroot, marketingDir }) {
  if (!examplesDir) return { byLang: {}, why: "no examples folder (set OKIRI_EXAMPLES_DIR or --examples)" };
  const qf = path.join(examplesDir, "review-queue.json");
  if (!fs.existsSync(qf)) return { byLang: {}, why: `no review-queue.json in ${examplesDir}` };
  const queue = JSON.parse(fs.readFileSync(qf, "utf8"));
  const byLang = {};
  for (const it of queue.items ?? []) {
    const script = path.resolve(marketingDir, it.script);
    if (!fs.existsSync(script)) continue;
    const video = it.video && fs.existsSync(it.video) ? it.video : path.join(examplesDir, `${it.id.replace(/^[a-z]+-/, "")}.mp4`);
    const workdir = workroot ? path.join(workroot, it.id) : null;
    (byLang[it.lang] ??= []).push({
      id: it.id, lang: it.lang, type: it.type, title: it.title, script,
      video: fs.existsSync(video) ? video : null,
      workdir: workdir && fs.existsSync(path.join(workdir, "spec.json")) ? workdir : null,
      duration: it.duration ?? null,
    });
  }
  return { byLang, why: null };
}

/**
 * Matches order entries (rank order, picked and fast lanes before auto-fill before spares) to
 * examples: same type first, then any unused example. Each example is used once a day.
 * Returns {produced: [{entry, example, stand_in}], unproduced: [{idea_id, type, why}]}.
 */
export function matchOrder(orderLang, examples) {
  const lanePri = { fast: 0, picked: 1, starred: 2 };
  const entries = [...(orderLang?.ideas ?? [])].sort((a, b) => (lanePri[a.lane] ?? (a.lane === "spare" ? 9 : 5)) - (lanePri[b.lane] ?? (b.lane === "spare" ? 9 : 5)) || a.rank - b.rank);
  const free = [...(examples ?? [])];
  const chosen = new Map();
  // pass 1: same type; pass 2: any example left, in rank order
  for (const entry of entries) {
    const i = free.findIndex((x) => x.type === entry.card.type);
    if (i >= 0) chosen.set(entry, { example: free.splice(i, 1)[0], sameType: true });
  }
  for (const entry of entries) if (!chosen.has(entry) && free.length) chosen.set(entry, { example: free.shift(), sameType: false });
  const produced = [];
  const unproduced = [];
  for (const entry of entries) {
    const c = chosen.get(entry);
    if (!c) { unproduced.push({ idea_id: entry.idea_id, type: entry.card.type, why: examples?.length ? "no rendered example left today" : "no rendered examples for this language" }); continue; }
    produced.push({ entry, example: c.example, stand_in: !c.sameType || entry.card.mock === true });
  }
  return { produced, unproduced };
}

export function probe(file) {
  const r = spawnSync("ffprobe", ["-v", "error", "-select_streams", "v:0", "-show_entries", "stream=pix_fmt,color_range:format=duration", "-of", "json", file], { encoding: "utf8" });
  if (r.status !== 0) return null;
  const j = JSON.parse(r.stdout);
  return { pix_fmt: j.streams?.[0]?.pix_fmt ?? null, color_range: j.streams?.[0]?.color_range ?? null, duration: Number(j.format?.duration ?? 0) || null };
}

/**
 * Renders made before the engine's finishing fix are full-range yuvj420p, which the technical gate
 * rejects. This applies the same conversion the engine now does (engine/run.sh), once per file,
 * into a cache outside git. Audio is copied (already loudness-normalised).
 */
export function refinish(video, cacheDir, { preset = "ultrafast", crf = 20 } = {}) {
  const p = probe(video);
  if (!p) return { file: video, refinished: false, why: "ffprobe failed" };
  if (p.pix_fmt === "yuv420p" && p.color_range !== "pc") return { file: video, refinished: false, duration: p.duration };
  const st = fs.statSync(video);
  const out = path.join(cacheDir, `${path.basename(video, ".mp4")}-${st.size}-${Math.round(st.mtimeMs)}.mp4`);
  if (!fs.existsSync(out)) {
    fs.mkdirSync(cacheDir, { recursive: true });
    const tmp = `${out}.part.mp4`;
    const r = spawnSync("ffmpeg", ["-v", "error", "-y", "-i", video, "-vf", "scale=out_range=tv,format=yuv420p", "-c:v", "libx264", "-preset", preset, "-crf", String(crf),
      "-color_range", "tv", "-c:a", "copy", "-movflags", "+faststart", tmp], { encoding: "utf8" });
    if (r.status !== 0) return { file: video, refinished: false, why: `ffmpeg: ${(r.stderr || "").slice(-300)}` };
    fs.renameSync(tmp, out);
  }
  return { file: out, refinished: true, duration: p.duration };
}
