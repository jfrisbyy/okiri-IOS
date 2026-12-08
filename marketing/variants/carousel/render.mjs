// Render a carousel deck (variants/carousel.py) to one JPEG per slide with Remotion stills.
//
//   node marketing/variants/carousel/render.mjs <deck.json> <outdir> [bgdir]
//
// bgdir is served as the public dir (background stills named in slides[].bg.src, e.g. the
// render workdir's freeze frames). Writes <outdir>/slide_01.jpg ... and <outdir>/slides.json
// (the file list, for the technical gate: checks/cli.py check <deck.json> --slides ...).
import path from 'node:path';
import fs from 'node:fs';
import os from 'node:os';
import {fileURLToPath} from 'node:url';
import {bundle} from '@remotion/bundler';
import {renderStill, selectComposition} from '@remotion/renderer';

const here = path.dirname(fileURLToPath(import.meta.url));
const [deckPath, outDir, bgDir] = process.argv.slice(2);
if (!deckPath || !outDir) {
  console.error('usage: node variants/carousel/render.mjs <deck.json> <outdir> [bgdir]');
  process.exit(2);
}
const deck = JSON.parse(fs.readFileSync(deckPath, 'utf8'));
const quality = Number(process.env.JPEG_QUALITY || 90);
const browserExecutable =
  process.env.REMOTION_BROWSER ||
  ['/opt/pw-browsers/chromium_headless_shell-1243/chrome-headless-shell-linux64/chrome-headless-shell'].find((p) => fs.existsSync(p)) ||
  null;
const publicDir = bgDir ? path.resolve(bgDir) : fs.mkdtempSync(path.join(os.tmpdir(), 'okiri-carousel-'));
const serveUrl = await bundle({entryPoint: path.join(here, 'index.jsx'), publicDir});
fs.mkdirSync(outDir, {recursive: true});
const files = [];
for (let index = 0; index < deck.slides.length; index++) {
  const inputProps = {deck, index};
  const composition = await selectComposition({serveUrl, id: 'CarouselSlide', inputProps, browserExecutable});
  const output = path.join(outDir, `slide_${String(index + 1).padStart(2, '0')}.jpg`);
  await renderStill({composition, serveUrl, inputProps, browserExecutable, frame: 0, output, imageFormat: 'jpeg', jpegQuality: quality, chromiumOptions: {gl: 'swangle'}});
  files.push(path.resolve(output));
  console.log(output);
}
fs.writeFileSync(path.join(outDir, 'slides.json'), JSON.stringify({deck: path.resolve(deckPath), slides: files}, null, 1));
