import React, {useEffect, useState} from 'react';
import {AbsoluteFill, Audio, Img, Sequence, continueRender, delayRender, staticFile, useCurrentFrame} from 'remotion';
import '@fontsource/inter/400.css';
import '@fontsource/inter/600.css';
import '@fontsource/inter/700.css';
import '@fontsource/inter/800.css';
import '@fontsource/inter/900.css';
import '@fontsource/caveat/700.css';
import {theme, contentWidth} from './theme.js';
import {clamp, easeOut, lerp, window01} from './lib/anim.js';
import {CaptionTrack, outline} from './components/Captions.jsx';
import {CardTrack} from './components/Card.jsx';
import {OverlayTrack} from './components/Overlays.jsx';
import {ChalkDefs} from './components/Doodle.jsx';
import {MusicBed} from './SocialVideo.jsx';

// Long-form series (engine/series_spec.py): faceless 4-10 minute episodes, vertical 1080x1920.
// Layers, bottom to top: the visual panel (a full-bleed still every 2-4 s, Ken Burns, cut or quick
// crossfade; archival photos framed over a dark backdrop) -> dims -> chalk diagrams (scribble,
// number, kinetic) -> captions (narrator subtitles, character lines with a speaker tag, the tap)
// -> glass cards -> the persistent series banner -> chapter titles, recap, part cards, end card.
// Kept cheap to render: no blur filters on the panel (stills are pre-scaled by series_spec.py).

const fps = theme.fps;
const C = theme.color;
const S = theme.safe;
const BANNER_TOP = S.top;
const BANNER_H = 118;

const Panel = ({p, t}) => {
  const local = t - p.start;
  const dur = p.end - p.start;
  const k = clamp(local / Math.max(0.1, dur));
  const z = lerp(p.z[0], p.z[1], k);
  const fx = lerp(p.f[0], p.f[2] ?? p.f[0], k);
  const fy = lerp(p.f[1], p.f[3] ?? p.f[1], k);
  const fade = p.fadeIn ? clamp(local / p.fadeIn) : 1;
  const W = theme.width;
  const H = theme.height;
  if (p.fit === 'framed') {
    // archival photo shown whole, slight push, on a dark paper backdrop with a thin frame
    const box = p.box;
    const s = lerp(1.0, 1.04, k);
    return (
      <AbsoluteFill style={{opacity: fade, background: 'radial-gradient(ellipse at 50% 42%, #2a2622 0%, #0d0c0b 75%)'}}>
        <div style={{position: 'absolute', left: (W - box.w) / 2, top: box.top, width: box.w, height: box.h, transform: `scale(${s}) rotate(${p.tilt ?? 0}deg)`, boxShadow: '0 30px 80px rgba(0,0,0,0.7)', border: '10px solid #F4F1EA', background: '#111'}}>
          <Img src={staticFile(p.src)} style={{width: '100%', height: '100%', objectFit: 'cover'}} />
        </div>
      </AbsoluteFill>
    );
  }
  // cover: the pre-scaled still is at least W x H; move the focus point and zoom
  const iw = p.w;
  const ih = p.h;
  const base = Math.max(W / iw, H / ih);
  const sc = base * z;
  const dw = iw * sc;
  const dh = ih * sc;
  const left = clamp(W / 2 - fx * dw, W - dw, 0);
  const top = clamp(H / 2 - fy * dh, H - dh, 0);
  return (
    <AbsoluteFill style={{opacity: fade}}>
      <Img src={staticFile(p.src)} style={{position: 'absolute', left, top, width: dw, height: dh}} />
    </AbsoluteFill>
  );
};

const PanelTrack = ({spec, t}) => {
  const ps = spec.panels || [];
  // the current panel and the one before it (for a crossfade)
  let i = ps.findIndex((p) => t >= p.start && t < p.end);
  if (i < 0) i = t >= (ps[ps.length - 1]?.end ?? 0) ? ps.length - 1 : 0;
  const cur = ps[i];
  const prev = i > 0 && cur?.fadeIn && t - cur.start < cur.fadeIn ? ps[i - 1] : null;
  let dim = 0;
  for (const d of spec.dims || []) dim = Math.max(dim, d.amount * window01(t, d.start, d.end, 0.25, 0.3));
  return (
    <AbsoluteFill style={{background: '#000'}}>
      {prev ? <Panel p={{...prev, fadeIn: 0}} t={t} /> : null}
      {cur ? <Panel p={cur} t={t} /> : null}
      {/* moody grade: darker top (banner) and lower-middle (captions) */}
      <AbsoluteFill style={{background: 'linear-gradient(180deg, rgba(0,0,0,0.55) 0%, rgba(0,0,0,0.05) 26%, rgba(0,0,0,0.0) 45%, rgba(0,0,0,0.55) 70%, rgba(0,0,0,0.75) 100%)'}} />
      {dim > 0 ? <AbsoluteFill style={{background: `rgba(0,0,0,${dim})`}} /> : null}
      {cur?.credit ? (
        <div style={{position: 'absolute', left: S.left, top: BANNER_TOP + BANNER_H + 70, fontSize: 22, fontWeight: 600, color: 'rgba(255,255,255,0.78)', ...outline(5), maxWidth: contentWidth}}>{cur.credit}</div>
      ) : null}
    </AbsoluteFill>
  );
};

const Banner = ({spec, t}) => {
  const b = spec.banner || {};
  const ch = (spec.chapters || []).filter((c) => t >= c.start).pop();
  const part = (spec.partLabels || []).find((x) => t >= x.start && t < x.end);
  return (
    <div style={{position: 'absolute', left: 0, right: 0, top: BANNER_TOP, height: BANNER_H}}>
      <div style={{position: 'absolute', left: 0, right: 0, top: 0, height: BANNER_H, background: b.color || '#E2401C', boxShadow: '0 8px 30px rgba(0,0,0,0.35)'}} />
      <div style={{position: 'absolute', left: S.left, width: S.right - S.left, top: 14, color: '#fff', fontWeight: 900, fontSize: 50, letterSpacing: 1, textTransform: 'uppercase', whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis'}}>{b.series}</div>
      <div style={{position: 'absolute', left: S.left, width: S.right - S.left, top: 72, color: 'rgba(255,255,255,0.92)', fontWeight: 700, fontSize: 30, whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis'}}>
        {b.title}{part ? ` · ${part.text}` : ''}
      </div>
      {ch ? (
        <div style={{position: 'absolute', left: S.left, top: BANNER_H + 14, background: 'rgba(0,0,0,0.55)', color: '#fff', borderRadius: 999, padding: '6px 18px', fontSize: 26, fontWeight: 700}}>
          {ch.n}. {ch.title}
        </div>
      ) : null}
    </div>
  );
};

const ChapterTitle = ({spec, t}) => {
  const ch = (spec.chapters || []).find((c) => c.card && t >= c.start && t < c.start + 2.2);
  if (!ch) return null;
  const a = window01(t, ch.start, ch.start + 2.2, 0.2, 0.35);
  const k = easeOut(clamp((t - ch.start) / 0.4));
  return (
    <AbsoluteFill style={{background: `rgba(0,0,0,${0.55 * a})`, justifyContent: 'center', alignItems: 'center'}}>
      <div style={{opacity: a, transform: `translateY(${lerp(30, 0, k)}px)`, textAlign: 'center', width: contentWidth, marginLeft: S.left - (theme.width - contentWidth) / 2}}>
        <div style={{fontSize: 34, fontWeight: 800, color: C.accentLight, letterSpacing: 6, textTransform: 'uppercase'}}>Chapter {ch.n}</div>
        <div style={{fontSize: 84, fontWeight: 900, color: '#fff', lineHeight: 1.05, marginTop: 12, ...outline(10)}}>{ch.title}</div>
      </div>
    </AbsoluteFill>
  );
};

// The speaker tag over a character's line: the name chip in the character's colour.
const SpeakerTags = ({spec, t}) => (
  <>
    {(spec.speakers || []).map((s, i) => {
      const a = window01(t, s.start, s.end, 0.12, 0.15);
      if (a <= 0) return null;
      return (
        <div key={i} style={{position: 'absolute', left: S.left, width: contentWidth, bottom: theme.height - s.y, textAlign: 'center', opacity: a}}>
          <span style={{display: 'inline-block', background: s.color, color: '#fff', fontWeight: 900, fontSize: 34, letterSpacing: 2, padding: '8px 22px', borderRadius: 14, textTransform: 'uppercase', boxShadow: '0 6px 20px rgba(0,0,0,0.4)'}}>
            {s.name}{s.langTag ? <span style={{fontWeight: 700, fontSize: 24, marginLeft: 12, opacity: 0.85}}>{s.langTag}</span> : null}
          </span>
        </div>
      );
    })}
  </>
);

// "5 phrases from this story": a list that fills in as the narrator reads it.
const Recap = ({spec, t}) => {
  const r = spec.recap;
  if (!r || t < r.start || t > r.end) return null;
  const a = window01(t, r.start, r.end, 0.3, 0.4);
  return (
    <AbsoluteFill style={{background: `rgba(8,8,10,${0.72 * a})`}}>
      <div style={{position: 'absolute', left: S.left, width: contentWidth, top: theme.zone.stageTop + 10, opacity: a}}>
        <div style={{fontSize: 30, fontWeight: 800, color: C.accentLight, letterSpacing: 4, textTransform: 'uppercase'}}>{r.kicker}</div>
        <div style={{fontSize: 64, fontWeight: 900, color: '#fff', marginTop: 6, ...outline(8)}}>{r.title}</div>
        <div style={{marginTop: 26}}>
          {r.items.map((it, i) => {
            const on = clamp((t - it.at) / 0.3);
            return (
              <div key={i} style={{display: 'flex', alignItems: 'baseline', gap: 22, padding: '14px 0', borderTop: '2px solid rgba(255,255,255,0.14)', opacity: lerp(0.18, 1, on), transform: `translateX(${lerp(-20, 0, easeOut(on))}px)`}}>
                <div style={{fontSize: 40, fontWeight: 900, color: C.accent, width: 44}}>{i + 1}</div>
                <div>
                  <div style={{fontSize: 52, fontWeight: 800, color: '#fff'}}>{it.text}</div>
                  <div style={{fontSize: 32, fontWeight: 600, color: C.muted, marginTop: 2}}>{it.en}</div>
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </AbsoluteFill>
  );
};

export const Series = ({spec}) => {
  const frame = useCurrentFrame();
  const t = frame / fps;
  const [handle] = useState(() => delayRender('fonts'));
  useEffect(() => {
    const faces = ['700 40px Caveat', '900 40px Inter', '800 40px Inter', '700 40px Inter', '600 40px Inter'];
    Promise.all(faces.map((f) => document.fonts.load(f)))
      .then(() => document.fonts.ready)
      .then(() => continueRender(handle));
  }, [handle]);
  return (
    <AbsoluteFill style={{background: C.bg, fontFamily: theme.font.family, overflow: 'hidden'}}>
      <ChalkDefs />
      <PanelTrack spec={spec} t={t} />
      <OverlayTrack spec={spec} t={t} layer="mid" />
      <SpeakerTags spec={spec} t={t} />
      <CaptionTrack spec={spec} t={t} />
      <CardTrack spec={spec} t={t} />
      <Recap spec={spec} t={t} />
      <ChapterTitle spec={spec} t={t} />
      <Banner spec={spec} t={t} />
      <OverlayTrack spec={spec} t={t} layer="top" />
      <MusicBed music={spec.music} />
      {(spec.audio || []).map((a, i) => (
        <Sequence key={`a${i}`} from={Math.round(a.start * fps)} durationInFrames={Math.max(1, Math.round((a.to - a.from) * fps))} layout="none">
          <Audio src={staticFile(a.src)} startFrom={Math.round(a.from * fps)} endAt={Math.round(a.to * fps)} volume={a.volume ?? 1} />
        </Sequence>
      ))}
    </AbsoluteFill>
  );
};

// Transparent overlay stills for the cut files (engine/series_cut.mjs): the TikTok part chip,
// the end-of-part cliffhanger card and the trial-Reel end card. Rendered once as PNG and laid
// over the already-rendered episode with ffmpeg, so a part costs no second render.
export const SeriesCard = ({kind, text, sub, n, of, color}) => {
  if (kind === 'partchip') {
    return (
      <AbsoluteFill>
        <div style={{position: 'absolute', right: theme.width - S.right, top: BANNER_TOP + BANNER_H + 14, background: color || C.accent, color: '#fff', borderRadius: 999, padding: '8px 22px', fontSize: 30, fontWeight: 900, letterSpacing: 2, fontFamily: theme.font.family, boxShadow: '0 6px 20px rgba(0,0,0,0.4)'}}>
          PART {n}/{of}
        </div>
      </AbsoluteFill>
    );
  }
  return (
    <AbsoluteFill style={{background: 'rgba(8,8,10,0.72)', justifyContent: 'center', alignItems: 'center', fontFamily: theme.font.family}}>
      <div style={{width: contentWidth, marginLeft: S.left - (theme.width - contentWidth) / 2, textAlign: 'center'}}>
        <div style={{fontSize: 34, fontWeight: 800, color: C.accentLight, letterSpacing: 6, textTransform: 'uppercase'}}>{kind === 'next' ? 'À suivre…' : 'Full episode'}</div>
        <div style={{fontSize: 76, fontWeight: 900, color: '#fff', lineHeight: 1.08, marginTop: 18, ...outline(10)}}>{text}</div>
        {sub ? <div style={{fontSize: 40, fontWeight: 700, color: C.muted, marginTop: 26}}>{sub}</div> : null}
      </div>
    </AbsoluteFill>
  );
};
