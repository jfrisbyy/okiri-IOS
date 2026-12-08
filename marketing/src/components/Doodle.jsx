import React from 'react';
import {theme} from '../theme.js';
import {clamp, drawP, easeOut, hashStr, lerp, rng} from '../lib/anim.js';

// Okiri's chalk doodle vocabulary (template v2). Every stroke is a hand-wobbled SVG
// path drawn on with stroke-dashoffset, then roughened by one shared chalk filter.
//   circle     loop around the key word (overshoots its start, like a pen would)
//   underline  slightly wavy line under a word
//   strike     line through the textbook form
//   arrow      curved arrow from the textbook form to the real one
//   sparkles   small four-point stars on a reveal
//   frame      hand-drawn rectangle or oval (ornate) around an inserted photo
//   HandText   handwritten words that write themselves on, left to right
// Doodles are chalk white; the key item is drawn in the accent colour.

const C = theme.color;

export const ChalkDefs = () => (
  <svg width="0" height="0" style={{position: 'absolute'}} aria-hidden>
    <defs>
      <filter id="okiri-chalk" x="-10%" y="-10%" width="120%" height="120%">
        <feTurbulence type="fractalNoise" baseFrequency="0.75" numOctaves="2" seed="4" result="n" />
        <feDisplacementMap in="SourceGraphic" in2="n" scale="3.5" xChannelSelector="R" yChannelSelector="G" result="d" />
        <feTurbulence type="fractalNoise" baseFrequency="1.7" numOctaves="1" seed="9" result="g" />
        <feColorMatrix in="g" type="matrix" values="0 0 0 0 0  0 0 0 0 0  0 0 0 0 0  -2.4 0 0 0 2.05" result="ga" />
        <feComposite in="d" in2="ga" operator="in" />
      </filter>
    </defs>
  </svg>
);

const pts2d = (pts) => pts.map((p, i) => `${i ? 'L' : 'M'}${p[0].toFixed(2)} ${p[1].toFixed(2)}`).join(' ');

// --- path generators (in a 0..100 box unless noted) ---
export const circlePath = (seed) => {
  const r = rng(seed);
  const a0 = (-160 + r() * 30) * (Math.PI / 180);
  const sweep = (380 + r() * 25) * (Math.PI / 180);
  const ph = r() * 6;
  const pts = [];
  const n = 48;
  for (let i = 0; i <= n; i++) {
    const k = i / n;
    const a = a0 + sweep * k;
    const wob = 1 + 0.035 * Math.sin(3 * a + ph) + 0.06 * k; // drifts outward: the loop does not close on itself
    pts.push([50 + 50 * wob * Math.cos(a), 50 + 50 * wob * Math.sin(a)]);
  }
  return pts2d(pts);
};
export const underlinePath = (seed) => {
  const r = rng(seed);
  const pts = [];
  for (let i = 0; i <= 20; i++) {
    const k = i / 20;
    pts.push([-2 + 104 * k, 55 + 18 * Math.sin(k * Math.PI * (1.2 + r() * 0.02)) * 0.4 - 10 * k + (r() - 0.5) * 3]);
  }
  return pts2d(pts);
};
export const strikePath = (seed) => {
  const r = rng(seed);
  const pts = [];
  for (let i = 0; i <= 12; i++) {
    const k = i / 12;
    pts.push([-3 + 106 * k, 58 - 14 * k + (r() - 0.5) * 4]);
  }
  return pts2d(pts);
};
// px coordinates
export const arrowPaths = (x1, y1, x2, y2, bend = 0.25, seed = 1) => {
  const r = rng(seed);
  const mx = (x1 + x2) / 2;
  const my = (y1 + y2) / 2;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const cx = mx - dy * bend + (r() - 0.5) * 6;
  const cy = my + dx * bend + (r() - 0.5) * 6;
  const line = `M${x1} ${y1} Q${cx.toFixed(1)} ${cy.toFixed(1)} ${x2} ${y2}`;
  const ang = Math.atan2(y2 - cy, x2 - cx);
  const L = Math.max(16, Math.hypot(dx, dy) * 0.16);
  const h1 = [x2 - L * Math.cos(ang - 0.5), y2 - L * Math.sin(ang - 0.5)];
  const h2 = [x2 - L * Math.cos(ang + 0.5), y2 - L * Math.sin(ang + 0.5)];
  const head = `M${h1[0].toFixed(1)} ${h1[1].toFixed(1)} L${x2} ${y2} L${h2[0].toFixed(1)} ${h2[1].toFixed(1)}`;
  return {line, head};
};
// rough rectangle in px (w x h), corners overshoot like a quick sketch
export const roughRect = (w, h, seed, inset = 0) => {
  const r = rng(seed);
  const j = () => (r() - 0.5) * 7;
  const o = 14;
  const a = inset;
  const segs = [
    [[a - o, a + j()], [w - a + o, a + j()]],
    [[w - a + j(), a - o], [w - a + j(), h - a + o]],
    [[w - a + o, h - a + j()], [a - o, h - a + j()]],
    [[a + j(), h - a + o], [a + j(), a - o]],
  ];
  return segs.map(([p, q]) => `M${p[0].toFixed(1)} ${p[1].toFixed(1)} Q${((p[0] + q[0]) / 2 + j()).toFixed(1)} ${((p[1] + q[1]) / 2 + j()).toFixed(1)} ${q[0].toFixed(1)} ${q[1].toFixed(1)}`).join(' ');
};
// ornate oval in px: an ellipse with small scallops, like a drawn cameo frame
export const ornateOval = (w, h, seed, scallop = 0) => {
  const r = rng(seed);
  const pts = [];
  const n = 160;
  const ph = r() * 6;
  for (let i = 0; i <= n; i++) {
    const a = -Math.PI / 2 + (2 * Math.PI * i) / n;
    const s = 1 + scallop * Math.abs(Math.sin(a * 9 + ph)) + 0.006 * Math.sin(a * 3 + ph);
    pts.push([w / 2 + (w / 2) * s * Math.cos(a), h / 2 + (h / 2) * s * Math.sin(a)]);
  }
  return pts2d(pts);
};

const strokeStyle = (p) => ({strokeDasharray: 1, strokeDashoffset: 1 - p});

// An SVG doodle stretched over its parent (position the parent relative/inline).
export const DoodleBox = ({kind, t, at, dur = 0.38, color = C.chalk, width = 7, pad = [14, 22], seed, until, fade = 0.2, box: boxOverride}) => {
  if (t < at) return null;
  const p = drawP(t, at, dur);
  const o = until != null ? clamp((until - t) / fade) : 1;
  if (o <= 0) return null;
  const s = seed ?? hashStr(`${kind}${at}`);
  const d = kind === 'circle' ? circlePath(s) : kind === 'strike' ? strikePath(s) : underlinePath(s);
  const [py, px] = pad;
  const box =
    boxOverride ||
    (kind === 'underline'
      ? {left: -px * 0.3, right: -px * 0.3, bottom: -16, height: 24}
      : kind === 'strike'
      ? {left: -px * 0.5, right: -px * 0.5, top: '18%', bottom: '18%'}
      : {left: -px, right: -px, top: -py, bottom: -py});
  // The box stretches non-uniformly, so the draw-on is a mask (dash offsets go wrong with
  // non-scaling strokes): a clockwise sweep for the circle, a left-to-right wipe otherwise.
  // An SVG is a replaced element and would ignore left+right: stretch a div, fill it with the SVG.
  const deg = p * 372;
  const mask =
    p >= 1
      ? 'none'
      : kind === 'circle'
      ? `conic-gradient(from 300deg at 50% 50%, #000 ${deg}deg, transparent ${deg + 1}deg)`
      : `linear-gradient(90deg, #000 ${p * 104 - 2}%, transparent ${p * 104 + 2}%)`;
  return (
    <div style={{position: 'absolute', ...box, pointerEvents: 'none', opacity: o}}>
      {/* the mask layer is 16 px larger on each side, so strokes that overshoot the box are not clipped */}
      <div style={{position: 'absolute', inset: -16, WebkitMaskImage: mask, maskImage: mask}}>
        <svg viewBox="0 0 100 100" preserveAspectRatio="none" style={{position: 'absolute', left: 16, top: 16, width: 'calc(100% - 32px)', height: 'calc(100% - 32px)', overflow: 'visible', filter: 'url(#okiri-chalk)'}}>
          <path d={d} fill="none" stroke={color} strokeWidth={width} strokeLinecap="round" strokeLinejoin="round" vectorEffect="non-scaling-stroke" />
        </svg>
      </div>
    </div>
  );
};

// Arrow in px inside an absolutely positioned layer of size w x h.
export const Arrow = ({t, at, x1, y1, x2, y2, w, h, color = C.accent, width = 7, bend = 0.25, dur = 0.35, left = 0, top = 0, until}) => {
  if (t < at) return null;
  const p = drawP(t, at, dur);
  const ph = drawP(t, at + dur * 0.85, 0.16);
  const o = until != null ? clamp((until - t) / 0.2) : 1;
  const {line, head} = arrowPaths(x1, y1, x2, y2, bend, hashStr(`a${at}${x1}`));
  return (
    <svg width={w} height={h} style={{position: 'absolute', left, top, overflow: 'visible', opacity: o, filter: 'url(#okiri-chalk)', pointerEvents: 'none'}}>
      <path d={line} pathLength="1" fill="none" stroke={color} strokeWidth={width} strokeLinecap="round" style={strokeStyle(p)} />
      {ph > 0 ? <path d={head} pathLength="1" fill="none" stroke={color} strokeWidth={width} strokeLinecap="round" strokeLinejoin="round" style={strokeStyle(ph)} /> : null}
    </svg>
  );
};

// A few four-point sparkles around (cx, cy) in the parent's px space.
export const Sparkles = ({t, at, cx, cy, spread = 120, n = 4, size = 34, color = C.chalk, accentFirst = true, until, seed}) => {
  if (t < at) return null;
  const o = until != null ? clamp((until - t) / 0.25) : 1;
  if (o <= 0) return null;
  const r = rng(seed ?? hashStr(`s${at}${cx}${cy}`));
  const items = [];
  for (let i = 0; i < n; i++) {
    const a = (i / n) * Math.PI * 2 + r() * 0.8;
    const d = spread * (0.6 + r() * 0.5);
    const delay = i * 0.07;
    const p = drawP(t, at + delay, 0.22);
    const tw = 0.85 + 0.15 * Math.sin((t - at) * 7 + i * 2); // twinkle
    const sz = size * (0.6 + r() * 0.6) * tw;
    const x = cx + d * Math.cos(a);
    const y = cy + d * Math.sin(a) * 0.7;
    const col = accentFirst && i === 0 ? C.accent : color;
    const arm = (dx, dy) => `M${x} ${y} L${x + dx} ${y + dy}`;
    const k = sz * 0.5;
    items.push(
      <g key={i} style={{opacity: p}}>
        {[arm(0, -k), arm(0, k), arm(-k, 0), arm(k, 0), arm(-k * 0.38, -k * 0.38), arm(k * 0.38, k * 0.38), arm(k * 0.38, -k * 0.38), arm(-k * 0.38, k * 0.38)].map((d, j) => (
          <path key={j} d={d} pathLength="1" stroke={col} strokeWidth={j < 4 ? 5 : 3.5} strokeLinecap="round" fill="none" style={strokeStyle(p)} />
        ))}
      </g>,
    );
  }
  return (
    <svg style={{position: 'absolute', left: 0, top: 0, width: 1, height: 1, overflow: 'visible', opacity: o, filter: 'url(#okiri-chalk)', pointerEvents: 'none'}}>
      {items}
    </svg>
  );
};

// Handwritten words that write themselves on (a soft-edged wipe), in the chalk filter.
export const writeDur = (text, rate = 0.055) => Math.max(0.35, Math.min(1.4, String(text).length * rate));
export const HandText = ({text, t, at, size = 110, color = C.chalk, dur, style = {}, weight = 700}) => {
  if (t < at) return null;
  const d = dur ?? writeDur(text);
  const p = clamp((t - at) / d);
  const x = lerp(-12, 112, p);
  const mask = `linear-gradient(90deg, #000 ${x - 6}%, transparent ${x + 6}%)`;
  return (
    <div
      style={{
        fontFamily: theme.font.hand,
        fontWeight: weight,
        fontSize: size,
        lineHeight: 1.0,
        color,
        whiteSpace: 'pre', // \n starts a new line
        textAlign: 'center',
        filter: 'url(#okiri-chalk) drop-shadow(0 4px 14px rgba(0,0,0,0.55))',
        WebkitMaskImage: p >= 1 ? 'none' : mask,
        maskImage: p >= 1 ? 'none' : mask,
        ...style,
      }}
    >
      {text}
    </div>
  );
};

// Hand-drawn frame around a box of w x h (px), drawn on at `at`.
export const Frame = ({w, h, t, at, shape = 'rect', color = C.chalk, accent = C.accent, seed = 3}) => {
  const p = drawP(t, at, 0.7);
  const p2 = drawP(t, at + 0.25, 0.7);
  const pad = 22;
  const W = w + pad * 2;
  const H = h + pad * 2;
  const outer = shape === 'oval' ? ornateOval(W, H, seed, 0.03) : roughRect(W, H, seed, 0);
  const inner = shape === 'oval' ? ornateOval(W - 26, H - 26, seed + 1, 0) : roughRect(W, H, seed + 1, 12);
  return (
    <svg width={W} height={H} style={{position: 'absolute', left: -pad, top: -pad, overflow: 'visible', filter: 'url(#okiri-chalk)', pointerEvents: 'none'}}>
      <path d={outer} pathLength="1" fill="none" stroke={color} strokeWidth={7} strokeLinecap="round" strokeLinejoin="round" style={strokeStyle(p)} />
      <g transform={shape === 'oval' ? 'translate(13 13)' : undefined}>
        <path d={inner} pathLength="1" fill="none" stroke={accent} strokeWidth={4} strokeLinecap="round" strokeLinejoin="round" style={strokeStyle(p2)} />
      </g>
    </svg>
  );
};

// pop-in scale helper for kinetic words
export const popScale = (t, at, d = 0.22) => {
  if (t < at) return 0;
  const k = clamp((t - at) / d);
  return lerp(1.35, 1, easeOut(k));
};
