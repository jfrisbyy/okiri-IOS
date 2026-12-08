import React from 'react';
import {AbsoluteFill} from 'remotion';
import {theme, contentWidth} from '../theme.js';
import {clamp, easeOut, lerp, window01} from '../lib/anim.js';
import {Marked} from './Card.jsx';

const C = theme.color;

export const BrandBug = ({spec, t}) => {
  const o = window01(t, 0, spec.duration, 0.4, 0.4);
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        top: 236,
        display: 'flex',
        alignItems: 'center',
        gap: 12,
        opacity: o,
      }}
    >
      <div style={{fontSize: 34, fontWeight: 800, color: C.text, letterSpacing: -0.8}}>
        okiri<span style={{color: C.accent}}>.</span>
      </div>
      <div
        style={{
          fontSize: 20,
          fontWeight: 800,
          color: C.ink,
          background: C.accent,
          borderRadius: 8,
          padding: '4px 9px',
          letterSpacing: 1.5,
        }}
      >
        {spec.langLabel}
      </div>
    </div>
  );
};

const Hook = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.3, 0.3);
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        top: o.top ?? 290,
        width: contentWidth,
        opacity: a,
        transform: `translateY(${lerp(14, 0, easeOut(clamp((t - o.start) / 0.35)))}px)`,
        fontSize: o.size || 42,
        fontWeight: 800,
        lineHeight: 1.15,
        letterSpacing: -0.6,
        color: C.text,
        textShadow: '0 3px 16px rgba(0,0,0,0.7)',
      }}
    >
      <Marked text={o.text} under={false} />
      {o.sub ? <div style={{fontSize: 28, fontWeight: 600, color: C.muted, marginTop: 8}}>{o.sub}</div> : null}
    </div>
  );
};

const Source = ({o, t, spec}) => {
  const a = window01(t, o.start, o.end, 0.3, 0.3);
  const top = o.top ?? spec.layout.mediaTop + 22;
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        top,
        opacity: a,
        display: 'flex',
        alignItems: 'center',
        gap: 14,
        background: 'rgba(12,12,14,0.78)',
        borderRadius: 16,
        padding: '12px 18px',
        maxWidth: contentWidth,
        border: '1px solid rgba(255,255,255,0.12)',
      }}
    >
      {o.outlet ? (
        <div style={{fontSize: 28, fontWeight: 800, color: C.text}}>{o.outlet}</div>
      ) : null}
      {o.outlet && o.text ? <div style={{width: 2, height: 28, background: C.accent}} /> : null}
      <div style={{fontSize: 25, fontWeight: 600, color: C.muted}}>{o.text}</div>
    </div>
  );
};

const Replay = ({o, t, spec}) => {
  const a = window01(t, o.start, o.end, 0.2, 0.2);
  return (
    <div
      style={{
        position: 'absolute',
        right: 1080 - theme.safe.right,
        top: spec.layout.mediaTop + 22,
        opacity: a,
        background: C.accent,
        color: C.ink,
        fontSize: 26,
        fontWeight: 800,
        borderRadius: 14,
        padding: '10px 18px',
        letterSpacing: 1.2,
      }}
    >
      ↻ {o.text || 'REPLAY'}
    </div>
  );
};

const Prompt = ({o, t, spec}) => {
  const a = window01(t, o.start, o.end, 0.3, 0.25);
  const s = lerp(0.9, 1, easeOut(clamp((t - o.start) / 0.35)));
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        width: contentWidth,
        top: o.top ?? 560,
        opacity: a,
        transform: `scale(${s})`,
        textAlign: 'center',
      }}
    >
      <div style={{fontSize: 30, fontWeight: 800, letterSpacing: 3, color: C.accent, textTransform: 'uppercase'}}>
        {o.kicker || 'Can you understand this?'}
      </div>
      <div style={{fontSize: 64, fontWeight: 800, lineHeight: 1.12, color: C.text, marginTop: 18, letterSpacing: -1}}>
        <Marked text={o.text} color="#FF8A4A" under={false} />
      </div>
      {o.sub ? (
        <div
          style={{
            display: 'inline-block',
            marginTop: 30,
            fontSize: 32,
            fontWeight: 700,
            color: C.ink,
            background: C.paper,
            borderRadius: 18,
            padding: '14px 24px',
          }}
        >
          {o.sub}
        </div>
      ) : null}
    </div>
  );
};

const Countdown = ({o, t}) => {
  if (t < o.start || t > o.end) return null;
  const total = o.end - o.start;
  const el = t - o.start;
  const n = Math.max(1, Math.ceil((o.from || 3) * (1 - el / total)));
  const frac = 1 - (el % (total / (o.from || 3))) / (total / (o.from || 3));
  const r = 70;
  const circ = 2 * Math.PI * r;
  return (
    <div style={{position: 'absolute', left: 510 - 90, top: o.top ?? 1000, width: 180, height: 180}}>
      <svg width="180" height="180">
        <circle cx="90" cy="90" r={r} stroke="rgba(255,255,255,0.15)" strokeWidth="12" fill="rgba(12,12,14,0.6)" />
        <circle
          cx="90"
          cy="90"
          r={r}
          stroke={C.accent}
          strokeWidth="12"
          fill="none"
          strokeLinecap="round"
          strokeDasharray={circ}
          strokeDashoffset={circ * (1 - frac)}
          transform="rotate(-90 90 90)"
        />
      </svg>
      <div
        style={{
          position: 'absolute',
          inset: 0,
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          fontSize: 78,
          fontWeight: 800,
          color: C.text,
        }}
      >
        {n}
      </div>
    </div>
  );
};

const Label = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.25, 0.25);
  return (
    <div
      style={{
        position: 'absolute',
        left: o.left ?? theme.safe.left,
        top: o.top ?? 300,
        width: o.width ?? contentWidth,
        textAlign: o.align || 'left',
        opacity: a,
        fontSize: o.size || 40,
        fontWeight: o.weight || 800,
        color: o.color || C.text,
        textShadow: '0 3px 14px rgba(0,0,0,0.7)',
        lineHeight: 1.2,
      }}
    >
      <Marked text={o.text} under={false} />
    </div>
  );
};

const BigNumber = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.2, 0.3);
  const s = lerp(1.25, 1, easeOut(clamp((t - o.start) / 0.4)));
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        width: contentWidth,
        top: o.top ?? 560,
        textAlign: 'center',
        opacity: a,
        transform: `scale(${s})`,
      }}
    >
      <div style={{fontSize: o.size || 300, fontWeight: 800, color: C.accent, lineHeight: 1, letterSpacing: -10, textShadow: '0 10px 40px rgba(0,0,0,0.6)'}}>
        {o.text}
      </div>
      {o.sub ? <div style={{fontSize: 44, fontWeight: 800, color: C.text, marginTop: 6, textShadow: '0 3px 14px rgba(0,0,0,0.8)'}}>{o.sub}</div> : null}
    </div>
  );
};

const EndCard = ({o, t, spec}) => {
  const a = window01(t, o.start, o.end + 1, 0.4, 0);
  return (
    <AbsoluteFill style={{background: `rgba(13,13,15,${0.94 * a})`, opacity: a}}>
      <div style={{position: 'absolute', left: theme.safe.left, width: contentWidth, top: 640, textAlign: 'center'}}>
        <div style={{fontSize: 120, fontWeight: 800, color: C.text, letterSpacing: -4}}>
          okiri<span style={{color: C.accent}}>.</span>
        </div>
        <div style={{fontSize: 40, fontWeight: 700, color: C.text, marginTop: 20, lineHeight: 1.25}}>
          <Marked text={o.text || 'Learn French from what’s **actually** happening.'} under={false} />
        </div>
        <div style={{fontSize: 32, fontWeight: 700, color: C.accent, marginTop: 26}}>{spec.handle}</div>
        {o.credits?.length ? (
          <div style={{marginTop: 60, fontSize: 21, fontWeight: 500, color: C.muted, lineHeight: 1.5}}>
            {o.credits.map((c, i) => (
              <div key={i}>{c}</div>
            ))}
          </div>
        ) : null}
      </div>
    </AbsoluteFill>
  );
};

const KINDS = {hook: Hook, source: Source, replay: Replay, prompt: Prompt, countdown: Countdown, label: Label, number: BigNumber, endcard: EndCard};

export const OverlayTrack = ({spec, t, layer}) => (
  <>
    {(spec.overlays || [])
      .filter((o) => (layer === 'top' ? o.kind === 'endcard' : o.kind !== 'endcard'))
      .map((o, i) => {
        const K = KINDS[o.kind];
        if (!K || t < o.start - 0.01 || t > o.end + (o.kind === 'endcard' ? 1 : 0.01)) return null;
        return <K key={i} o={o} t={t} spec={spec} />;
      })}
  </>
);
