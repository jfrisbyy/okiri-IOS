// QA helper: render single frames of a spec as PNGs, before committing to a full render.
//
//   node engine/stills.mjs <workdir> <outdir> t1 t2 ...      (times in seconds)
import path from 'node:path';
import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import {bundle} from '@remotion/bundler';
import {renderStill, selectComposition} from '@remotion/renderer';

const here = path.dirname(fileURLToPath(import.meta.url));
const [work, outDir, ...times] = process.argv.slice(2);
const spec = JSON.parse(fs.readFileSync(path.join(work, 'spec.json'), 'utf8'));
const browserExecutable =
  process.env.REMOTION_BROWSER ||
  ['/opt/pw-browsers/chromium_headless_shell-1243/chrome-headless-shell-linux64/chrome-headless-shell'].find((p) => fs.existsSync(p)) ||
  null;
const serveUrl = await bundle({entryPoint: path.join(here, '..', 'src', 'index.jsx'), publicDir: path.resolve(work)});
const inputProps = {spec};
const composition = await selectComposition({serveUrl, id: spec.composition || 'Social', inputProps, browserExecutable});
fs.mkdirSync(outDir, {recursive: true});
for (const t of times) {
  const frame = Math.min(composition.durationInFrames - 1, Math.round(Number(t) * 30));
  const output = path.join(outDir, `f_${String(t).padStart(6, '0')}.png`);
  await renderStill({composition, serveUrl, inputProps, browserExecutable, frame, output, chromiumOptions: {gl: 'swangle'}});
  console.log(output);
}
