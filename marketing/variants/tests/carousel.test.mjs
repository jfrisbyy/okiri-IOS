// node --test variants/tests/carousel.test.mjs   (from marketing/)
// Renders each slide of real decks (built by variants/carousel.py from the reviewed FR
// scripts) to static HTML with the same Slide component Remotion uses, and checks that every
// element's text is there at the box the checks verify. RENDER_SMOKE=1 also renders JPEGs
// with Remotion (needs the headless Chromium; about 10 s).
import test from 'node:test';
import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import {fileURLToPath, pathToFileURL} from 'node:url';
import {build} from 'esbuild';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '..', '..');
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'okiri-slide-test-'));

function decks(script) {
  const out = path.join(tmp, path.basename(path.dirname(script)));
  execFileSync('python3', ['-I', path.join(root, 'variants', 'cli.py'), 'carousel', script, '--out', out]);
  return fs.readdirSync(out).map((f) => JSON.parse(fs.readFileSync(path.join(out, f), 'utf8')));
}

async function loadSlide() {
  // inside marketing/node_modules so the bundle resolves react from the package's own deps
  const outDir = path.join(root, 'node_modules', '.cache', 'okiri-slide-test');
  fs.mkdirSync(outDir, {recursive: true});
  const outfile = path.join(outDir, 'slide.mjs');
  await build({
    entryPoints: [path.join(root, 'variants', 'carousel', 'Slide.jsx')],
    bundle: true, platform: 'node', format: 'esm', outfile, logLevel: 'silent',
    external: ['react', 'react-dom', 'remotion'], loader: {'.js': 'jsx'},
  });
  const React = (await import('react')).default;
  const {renderToStaticMarkup} = await import('react-dom/server');
  const {Slide} = await import(pathToFileURL(outfile).href);
  return (deck, index) => renderToStaticMarkup(React.createElement(Slide, {deck, index}));
}

const strip = (s) => s.replace(/\*\*/g, '');
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/'/g, '&#x27;');

test('every slide renders its deck text at its box, for both sizes', async () => {
  const render = await loadSlide();
  for (const name of ['01-viral', '04-phrase', '05-song']) {
    for (const deck of decks(path.join(root, 'content', 'fr', name, 'script.json'))) {
      assert.ok(deck.slides.length >= 5 && deck.slides.length <= 7, `${deck.id} slide count`);
      deck.slides.forEach((sl, i) => {
        const html = render(deck, i);
        assert.match(html, new RegExp(`width:${deck.size[0]}px;height:${deck.size[1]}px`));
        for (const el of sl.elements) {
          for (const part of strip(el.text).split('\n')) {
            const words = part.split(/\s+/).map((w) => w.replace(/[^\p{L}\p{N}']/gu, '')).filter((w) => w.length > 2);
            for (const w of words) assert.ok(html.includes(esc(w)), `${deck.id} slide ${i + 1}: "${w}" missing`);
          }
          assert.ok(html.includes(`left:${el.box[0]}px;top:${el.box[1]}px`), `${deck.id} slide ${i + 1}: ${el.role} not at its box`);
        }
      });
    }
  }
});

test('real Remotion still render', {skip: !process.env.RENDER_SMOKE}, () => {
  const [deck] = decks(path.join(root, 'content', 'fr', '04-phrase', 'script.json'));
  const deckPath = path.join(tmp, 'smoke.json');
  fs.writeFileSync(deckPath, JSON.stringify(deck));
  execFileSync('node', [path.join(root, 'variants', 'carousel', 'render.mjs'), deckPath, path.join(tmp, 'smoke')], {cwd: root});
  const files = JSON.parse(fs.readFileSync(path.join(tmp, 'smoke', 'slides.json'), 'utf8')).slides;
  assert.equal(files.length, deck.slides.length);
  for (const f of files) assert.ok(fs.statSync(f).size > 10_000);
});
