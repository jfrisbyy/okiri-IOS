// Long-form series: cut the rendered episode into its distribution files (skill: social-series).
//
//   node engine/series_cut.mjs <workdir> <episode.mp4> <outdir> <name>
//
// Reads <workdir>/cuts.json (engine/series_spec.py build) and writes, next to the episode:
//   <name>-tiktok-part<N>of<M>.mp4   2-3 parts, each ending on its cliffhanger card ("À suivre…",
//                                    "Part N+1: …"), with a PART N/M chip under the banner
//   <name>-trial.mp4                 the 60-90 s trial-Reel cut (cuts.trial ranges, crossfaded audio)
//                                    with a "Full episode" end card
// The overlays are transparent stills of the Remotion "SeriesCard" composition laid over the
// rendered episode with ffmpeg, so no second render is needed. Every output is 1080x1920, 30 fps,
// H.264 yuv420p (limited range) + AAC 48 kHz, loudness-normalised like engine/run.sh.
import fs from 'node:fs';
import path from 'node:path';
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {bundle} from '@remotion/bundler';
import {renderStill, selectComposition} from '@remotion/renderer';

const here = path.dirname(fileURLToPath(import.meta.url));
const [work, episode, outDir, name] = process.argv.slice(2);
if (!work || !episode || !outDir || !name) {
  console.error('usage: node engine/series_cut.mjs <workdir> <episode.mp4> <outdir> <name>');
  process.exit(1);
}
const cuts = JSON.parse(fs.readFileSync(path.join(work, 'cuts.json'), 'utf8'));
const spec = JSON.parse(fs.readFileSync(path.join(work, 'spec.json'), 'utf8'));
const browserExecutable = process.env.REMOTION_BROWSER ||
  ['/opt/pw-browsers/chromium_headless_shell-1243/chrome-headless-shell-linux64/chrome-headless-shell'].find((p) => fs.existsSync(p)) || null;
const serveUrl = await bundle({entryPoint: path.join(here, '..', 'src', 'index.jsx'), publicDir: path.resolve(work)});
const ovDir = path.join(work, 'overlays');
fs.mkdirSync(ovDir, {recursive: true});

async function still(file, props) {
  const composition = await selectComposition({serveUrl, id: 'SeriesCard', inputProps: props, browserExecutable});
  await renderStill({composition, serveUrl, inputProps: props, browserExecutable, frame: 0, output: file, imageFormat: 'png', chromiumOptions: {gl: 'swangle'}});
  return file;
}

function ff(args) {
  const r = spawnSync('ffmpeg', ['-v', 'error', '-y', ...args], {encoding: 'utf8', maxBuffer: 64 << 20});
  if (r.status !== 0) throw new Error(`ffmpeg failed: ${(r.stderr || '').slice(-600)}`);
}

const ENC = ['-c:v', 'libx264', '-crf', '20', '-preset', 'veryfast', '-pix_fmt', 'yuv420p', '-color_range', 'tv',
  '-c:a', 'aac', '-b:a', '192k', '-ar', '48000', '-movflags', '+faststart'];
const LOUD = 'loudnorm=I=-14:TP=-1.5:LRA=9';
const color = spec.banner?.color;
const outputs = [];

// TikTok parts (a video with a single part, e.g. a rhyme, is posted whole: no part files, no PART 1/1 chip)
const parts = cuts.parts.length > 1 ? cuts.parts : [];
for (const p of parts) {
  const chip = await still(path.join(ovDir, `part${p.n}-chip.png`), {kind: 'partchip', n: p.n, of: p.of, color});
  const dur = p.end - p.start;
  const file = path.join(outDir, `${name}-tiktok-part${p.n}of${p.of}.mp4`);
  if (p.cliff) {
    const next = await still(path.join(ovDir, `part${p.n}-next.png`), {kind: 'next', text: p.cliff, sub: `Follow for part ${p.n + 1}`});
    const cardAt = Math.max(0, dur - 2.6);
    ff(['-ss', String(p.start), '-t', String(dur + 2.0), '-i', episode, '-i', chip, '-i', next,
      '-filter_complex', `[0:v]tpad=stop_mode=clone:stop_duration=0[v0];[v0][1:v]overlay=0:0[v1];[v1][2:v]overlay=0:0:enable='gte(t,${cardAt.toFixed(2)})',trim=0:${(dur + 2.0).toFixed(2)},scale=out_range=tv,format=yuv420p[v];[0:a]apad=pad_dur=2.0,afade=t=out:st=${(dur + 1.2).toFixed(2)}:d=0.8,atrim=0:${(dur + 2.0).toFixed(2)},${LOUD}[a]`,
      '-map', '[v]', '-map', '[a]', ...ENC, file]);
  } else {
    ff(['-ss', String(p.start), '-t', String(dur), '-i', episode, '-i', chip,
      '-filter_complex', `[0:v][1:v]overlay=0:0,scale=out_range=tv,format=yuv420p[v];[0:a]afade=t=in:d=0.3,${LOUD}[a]`,
      '-map', '[v]', '-map', '[a]', ...ENC, file]);
  }
  outputs.push(file);
}

// trial-Reel cut: the ranges back to back, short audio fades at each join, end card
if (cuts.trial?.length) {
  const end = await still(path.join(ovDir, 'trial-end.png'), {kind: 'trial', text: spec.banner?.title || spec.id, sub: 'Full episode on our profile'});
  const inputs = [];
  const fc = [];
  cuts.trial.forEach(([a, b], i) => {
    inputs.push('-ss', String(a), '-t', String(b - a), '-i', episode);
    const d = b - a;
    fc.push(`[${i}:v]setpts=PTS-STARTPTS[v${i}]`, `[${i}:a]asetpts=PTS-STARTPTS,afade=t=in:d=0.12,afade=t=out:st=${(d - 0.2).toFixed(2)}:d=0.2[a${i}]`);
  });
  const n = cuts.trial.length;
  const total = cuts.trial.reduce((s, [a, b]) => s + (b - a), 0);
  inputs.push('-i', end);
  fc.push(`${cuts.trial.map((_, i) => `[v${i}][a${i}]`).join('')}concat=n=${n}:v=1:a=1[cv][ca]`);
  fc.push(`[cv]tpad=stop_mode=clone:stop_duration=2.2[cv2];[cv2][${n}:v]overlay=0:0:enable='gte(t,${(total - 0.2).toFixed(2)})',scale=out_range=tv,format=yuv420p[v]`);
  fc.push(`[ca]apad=pad_dur=2.2,${LOUD}[a]`);
  const file = path.join(outDir, `${name}-trial.mp4`);
  ff([...inputs, '-filter_complex', fc.join(';'), '-map', '[v]', '-map', '[a]', '-t', (total + 2.2).toFixed(2), ...ENC, file]);
  outputs.push(file);
}

for (const f of outputs) {
  const r = spawnSync('ffprobe', ['-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', f], {encoding: 'utf8'});
  console.log(`${f} ${Number(r.stdout).toFixed(1)}s`);
}
