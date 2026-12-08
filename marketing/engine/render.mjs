// Engine step 7b: render a spec with the Remotion template.
//
//   node marketing/engine/render.mjs <workdir> <out.mp4> [--frames=0-90]
//
// <workdir> must contain spec.json and every file it references (prep_media.py and
// the voice step put them there); it is served as Remotion's public dir.
// Output: 1080x1920, 30 fps, H.264 (yuv420p, CRF 18) + AAC 48 kHz, faststart.
import path from 'node:path';
import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import {bundle} from '@remotion/bundler';
import {renderMedia, selectComposition} from '@remotion/renderer';

const here = path.dirname(fileURLToPath(import.meta.url));
const [work, out, ...rest] = process.argv.slice(2);
if (!work || !out) {
  console.error('usage: node engine/render.mjs <workdir> <out.mp4> [--frames=a-b]');
  process.exit(1);
}
const spec = JSON.parse(fs.readFileSync(path.join(work, 'spec.json'), 'utf8'));
const framesArg = rest.find((a) => a.startsWith('--frames='));
const frameRange = framesArg ? framesArg.slice(9).split('-').map(Number) : null;

const browserExecutable =
  process.env.REMOTION_BROWSER ||
  ['/opt/pw-browsers/chromium_headless_shell-1243/chrome-headless-shell-linux64/chrome-headless-shell']
    .find((p) => fs.existsSync(p)) ||
  null;

const serveUrl = await bundle({
  entryPoint: path.join(here, '..', 'src', 'index.jsx'),
  publicDir: path.resolve(work),
});
const inputProps = {spec};
const composition = await selectComposition({serveUrl, id: spec.composition || 'Social', inputProps, browserExecutable});
const t0 = Date.now();
let last = -1;
await renderMedia({
  composition,
  serveUrl,
  codec: 'h264',
  crf: 18,
  pixelFormat: 'yuv420p',
  audioCodec: 'aac',
  audioBitrate: '192k',
  outputLocation: out,
  inputProps,
  browserExecutable,
  frameRange,
  concurrency: Number(process.env.RENDER_CONCURRENCY || 4),
  chromiumOptions: {gl: 'swangle'},
  onProgress: ({progress}) => {
    const p = Math.floor(progress * 10);
    if (p !== last) {
      last = p;
      process.stdout.write(`${p * 10}% `);
    }
  },
});
console.log(`\nrendered ${out} (${spec.duration.toFixed(2)}s) in ${((Date.now() - t0) / 1000).toFixed(1)}s`);
