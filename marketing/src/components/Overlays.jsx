import React from 'react';
import {AbsoluteFill} from 'remotion';
import {theme, contentWidth} from '../theme.js';
import {clamp, easeOut, lerp, window01} from '../lib/anim.js';
import {Marked} from './Card.jsx';
import {outline} from './Captions.jsx';
import {Arrow, DoodleBox, HandText, Sparkles, popScale, writeDur} from './Doodle.jsx';

const C = theme.color;
const Z = theme.zone;
const L = theme.safe.left;
const HOOK_BIG = 2.8; // seconds the hook title stays big before it shrinks into the header chip

// ---------- header: tiny brand, then (stacked) title chip, source pill, media credit ----------
export const Header = ({spec, t}) => {
  const o = window01(t, 0, spec.duration, 0.3, 0.3);
  const end = (spec.overlays || []).find((x) => x.kind === 'endcard');
  const hideAt = end ? end.start : spec.duration;
  const vis = Math.min(o, clamp((hideAt - t) / 0.3));
  const hook = (spec.overlays || []).find((x) => x.kind === 'hook' && t >= x.start + Math.min(x.big ?? HOOK_BIG, x.end - x.start) && t < x.end);
  const source = (spec.overlays || []).find((x) => x.kind === 'source' && t >= x.start && t < x.end);
  const media = spec.media.filter((m) => m.credit && t >= m.start && t < m.end).pop();
  const chip = (child, key, a, extra = {}) => (
    <div
      key={key}
      style={{
        opacity: a,
        transform: `translateY(${lerp(-8, 0, a)}px)`,
        background: 'rgba(12,12,14,0.55)',
        backdropFilter: 'blur(10px)',
        WebkitBackdropFilter: 'blur(10px)',
        border: `1px solid ${C.glassEdge}`,
        borderRadius: 14,
        padding: '7px 14px',
        maxWidth: contentWidth - 20,
        whiteSpace: 'nowrap',
        overflow: 'hidden',
        textOverflow: 'ellipsis',
        ...extra,
      }}
    >
      {child}
    </div>
  );
  return (
    <div style={{position: 'absolute', left: L, top: Z.headerTop, display: 'flex', flexDirection: 'column', alignItems: 'flex-start', gap: 10, opacity: vis}}>
      <div style={{display: 'flex', alignItems: 'center', gap: 10}}>
        <div style={{fontSize: 30, fontWeight: 800, color: C.text, letterSpacing: -0.6, ...outline(6)}}>
          okiri<span style={{color: C.accent}}>.</span>
        </div>
        <div style={{fontSize: 17, fontWeight: 800, color: C.ink, background: C.accent, borderRadius: 6, padding: '3px 7px', letterSpacing: 1.4}}>{spec.langLabel}</div>
      </div>
      {hook
        ? chip(
            <span style={{fontSize: 27, fontWeight: 800, color: C.text}}>
              <Marked text={hook.text} />
            </span>,
            'hook',
            easeOut(clamp((t - hook.start - (hook.big ?? HOOK_BIG)) / 0.3)),
          )
        : null}
      {source
        ? chip(
            <span style={{display: 'flex', alignItems: 'center', gap: 10}}>
              <span style={{fontSize: 24, fontWeight: 800, color: C.text}}>{source.outlet}</span>
              <span style={{width: 2, height: 20, background: C.accent}} />
              <span style={{fontSize: 22, fontWeight: 600, color: C.muted}}>{source.text}</span>
            </span>,
            'src',
            window01(t, source.start, source.end, 0.3, 0.3),
          )
        : null}
      {media
        ? chip(<span style={{fontSize: 19, fontWeight: 500, color: 'rgba(255,255,255,0.85)'}}>{media.credit}</span>, 'cred', 0.92, {padding: '4px 10px', borderRadius: 9, background: 'rgba(0,0,0,0.42)'})
        : null}
    </div>
  );
};

// ---------- hook: big kinetic title for the first seconds, then it shrinks into the header ----------
const Hook = ({o, t}) => {
  const big = Math.min(o.big ?? HOOK_BIG, o.end - o.start);
  if (t > o.start + big) return null;
  const out = clamp((o.start + big - t) / 0.25);
  const words = String(o.text).split(' ');
  // keep ** marks balanced per word
  let inMark = false;
  const toks = words.map((w) => {
    const starts = w.startsWith('**');
    const ends = w.endsWith('**');
    const clean = w.replace(/\*\*/g, '');
    const marked = inMark || starts;
    if (starts && !ends) inMark = true;
    if (ends) inMark = false;
    return {w: clean, marked};
  });
  return (
    <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? Z.stageTop + 20, textAlign: 'center', opacity: out, transform: `scale(${lerp(0.85, 1, out)})`}}>
      <div style={{fontSize: o.size || 84, fontWeight: 900, lineHeight: 1.06, letterSpacing: -1.5, color: C.text, ...outline(12)}}>
        {toks.map((k, i) => {
          const at = o.start + 0.1 + i * 0.11;
          const s = popScale(t, at);
          return (
            <span key={i} style={{display: 'inline-block', transform: `scale(${s})`, opacity: s ? 1 : 0, marginRight: '0.24em', color: k.marked ? C.accentLight : C.text, position: 'relative'}}>
              {k.w}
              {k.marked ? <DoodleBox kind="underline" t={t} at={o.start + 0.25 + toks.length * 0.11} color={C.accent} width={8} dur={0.35} /> : null}
            </span>
          );
        })}
      </div>
      {o.sub ? <div style={{fontSize: 34, fontWeight: 700, color: C.muted, marginTop: 18, opacity: clamp((t - o.start - 0.6) / 0.3), ...outline(6)}}>{o.sub}</div> : null}
    </div>
  );
};

const Replay = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.2, 0.2);
  return (
    <div
      style={{
        position: 'absolute',
        right: theme.width - theme.safe.right,
        top: Z.headerTop,
        opacity: a,
        transform: `scale(${lerp(1.3, 1, easeOut(clamp((t - o.start) / 0.25)))})`,
        background: C.accent,
        color: C.ink,
        fontSize: 26,
        fontWeight: 900,
        borderRadius: 14,
        padding: '8px 16px',
        letterSpacing: 1.2,
      }}
    >
      ↻ {o.text || 'REPLAY'}
    </div>
  );
};

// ---------- prompt: the "can you understand this?" question, kinetic, with the phrase handwritten ----------
const Prompt = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.2, 0.25);
  const parts = String(o.text).split('**');
  let k = 0;
  return (
    <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? Z.stageTop + 10, opacity: a, textAlign: 'center'}}>
      <div style={{fontSize: 30, fontWeight: 900, letterSpacing: 3, color: C.accent, textTransform: 'uppercase', ...outline(6), transform: `scale(${popScale(t, o.start) || 0})`}}>
        {o.kicker || 'Can you understand this?'}
      </div>
      <div style={{fontSize: 70, fontWeight: 900, lineHeight: 1.12, color: C.text, marginTop: 22, letterSpacing: -1, ...outline(11)}}>
        {parts.map((p, i) => {
          if (i % 2) {
            const at = o.start + 0.35 + k * 0.1;
            return (
              <div key={i} style={{display: 'flex', justifyContent: 'center', margin: '10px 0 22px'}}>
                <div style={{position: 'relative', display: 'flex', letterSpacing: 0}}>
                  <HandText text={p} t={t} at={at} size={132} color={C.accentLight} style={{WebkitTextStroke: 0, padding: '0 8px'}} />
                  <DoodleBox kind="circle" t={t} at={at + writeDur(p)} color={C.chalk} width={7} pad={[12, 40]} />
                </div>
              </div>
            );
          }
          return p
            .split(' ')
            .filter(Boolean)
            .map((w, j) => {
              const at = o.start + 0.2 + (k++) * 0.1;
              const s = popScale(t, at);
              return (
                <span key={`${i}-${j}`} style={{display: 'inline-block', transform: `scale(${s})`, opacity: s ? 1 : 0, marginRight: '0.25em'}}>
                  {w}
                </span>
              );
            });
        })}
      </div>
      {o.sub ? (
        <div
          style={{
            display: 'inline-block',
            marginTop: 34,
            fontSize: 34,
            fontWeight: 800,
            color: C.ink,
            background: C.paper,
            borderRadius: 20,
            padding: '14px 26px',
            transform: `scale(${popScale(t, o.start + 1.0) || 0})`,
          }}
        >
          {o.sub}
        </div>
      ) : null}
    </div>
  );
};

// ---------- countdown: chalk numbers written one per second, circled in the accent colour ----------
const Countdown = ({o, t}) => {
  if (t < o.start || t > o.end) return null;
  const from = o.from || 3;
  const step = (o.end - o.start) / from;
  const idx = Math.min(from - 1, Math.floor((t - o.start) / step));
  const n = from - idx;
  const at = o.start + idx * step;
  const out = clamp((at + step - t) / 0.12);
  return (
    <div style={{position: 'absolute', left: 510 - 160, top: o.top ?? 1010, width: 320, height: 300, display: 'flex', justifyContent: 'center', opacity: out}}>
      <div style={{position: 'relative', transform: `rotate(${(idx % 2 ? 4 : -5)}deg)`}}>
        <HandText text={String(n)} t={t} at={at} size={280} dur={0.28} color={idx === from - 1 ? C.accentLight : C.chalk} />
        <DoodleBox kind="circle" t={t} at={at + 0.12} dur={0.45} color={C.accent} width={9} pad={[0, 40]} seed={idx + 7} />
      </div>
    </div>
  );
};

// ---------- scribble: a handwritten phrase, large, mid-screen ----------
const Scribble = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.01, 0.25);
  if (a <= 0) return null;
  const color = o.color === 'accent' ? C.accentLight : C.chalk;
  const lines = Array.isArray(o.text) ? o.text : [o.text];
  return (
    <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? 560, opacity: a, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6}}>
      {lines.map((ln, i) => {
        const at = o.start + i * (o.stagger ?? 0.45);
        return (
          <div key={i} style={{position: 'relative', transform: `rotate(${o.rotate ?? -3}deg)`}}>
            <HandText text={ln} t={t} at={at} size={o.size || 150} color={color} />
            {o.circle ? <DoodleBox kind="circle" t={t} at={at + writeDur(ln)} color={o.color === 'accent' ? C.chalk : C.accent} width={8} pad={[6, 34]} /> : null}
            {o.underline ? <DoodleBox kind="underline" t={t} at={at + writeDur(ln)} color={C.accent} width={8} /> : null}
          </div>
        );
      })}
      {o.sparkles !== false ? <Sparkles t={t} at={o.start + writeDur(lines[0]) * 0.8} cx={contentWidth / 2 + 260} cy={20} spread={70} n={3} size={44} /> : null}
    </div>
  );
};

// ---------- swap: textbook form written in chalk, struck through, arrow, the real form in orange ----------
const Swap = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.01, 0.25);
  if (a <= 0) return null;
  const items = o.items || [];
  const stack = o.layout === 'stack' || items.some((it) => String(it.from).length > 10 || String(it.to).length > 10);
  if (stack) {
    return (
      <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? Z.stageTop + 40, opacity: a}}>
        {items.map((it, i) => (
          <div key={i} style={{display: 'flex', flexDirection: 'column', alignItems: 'center'}}>
            {o.label ? <div style={{fontSize: 26, fontWeight: 900, letterSpacing: 3, color: C.muted, textTransform: 'uppercase', marginBottom: 6, ...outline(5)}}>{o.label[0]}</div> : null}
            <div style={{position: 'relative', transform: 'rotate(-2deg)'}}>
              <HandText text={it.from} t={t} at={it.at} size={o.fromSize || 100} color={t >= it.toAt ? 'rgba(244,241,234,0.78)' : C.chalk} />
              {o.strike === false ? null : <DoodleBox kind="strike" t={t} at={it.toAt} color={C.accent} width={10} dur={0.3} box={{left: -10, right: -10, top: '34%', bottom: '24%'}} />}
            </div>
            <div style={{position: 'relative', width: 200, height: 130}}>
              <Arrow t={t} at={it.toAt + 0.2} x1={80} y1={10} x2={110} y2={118} w={200} h={130} bend={0.35} width={8} />
            </div>
            {o.label && t >= it.toAt + 0.35 ? <div style={{fontSize: 26, fontWeight: 900, letterSpacing: 3, color: C.accent, textTransform: 'uppercase', marginBottom: 4, ...outline(5)}}>{o.label[1]}</div> : null}
            <div style={{position: 'relative', transform: 'rotate(-3deg)'}}>
              <HandText text={it.to} t={t} at={it.toAt + 0.4} size={o.toSize || 138} color={C.accentLight} />
            </div>
            <Sparkles t={t} at={it.toAt + 0.4 + writeDur(it.to)} cx={contentWidth / 2 + 300} cy={-40} spread={60} n={3} size={44} />
          </div>
        ))}
      </div>
    );
  }
  const strikeBox = {left: -10, right: -10, top: '34%', bottom: '24%'};
  return (
    <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? Z.stageTop + 110, opacity: a, display: 'grid', gridTemplateColumns: '1fr 170px 1fr', rowGap: 34, alignItems: 'center'}}>
      {items.map((it, i) => (
        <React.Fragment key={i}>
          <div style={{display: 'flex', justifyContent: 'flex-end'}}>
            <div style={{position: 'relative', transform: 'rotate(-3deg)'}}>
              <HandText text={it.from} t={t} at={it.at} size={o.fromSize || 150} color={t >= it.toAt && o.strike !== false ? 'rgba(244,241,234,0.72)' : C.chalk} />
              {o.strike === false ? null : <DoodleBox kind="strike" t={t} at={it.toAt} color={C.accent} width={10} dur={0.25} box={strikeBox} />}
            </div>
          </div>
          <div style={{position: 'relative', height: 120}}>
            <Arrow t={t} at={it.toAt + 0.15} x1={34} y1={70} x2={146} y2={56} w={170} h={120} bend={-0.25} width={9} />
          </div>
          <div style={{display: 'flex', justifyContent: 'flex-start'}}>
            <div style={{position: 'relative', transform: `rotate(-4deg) scale(${t >= it.toAt + 0.3 ? lerp(1.25, 1, easeOut(clamp((t - it.toAt - 0.3) / 0.25))) : 1})`, transformOrigin: 'left center'}}>
              <HandText text={it.to} t={t} at={it.toAt + 0.3} size={o.toSize || 186} color={C.accentLight} />
            </div>
          </div>
        </React.Fragment>
      ))}
      <Sparkles t={t} at={(items[items.length - 1]?.toAt ?? o.start) + 0.7} cx={contentWidth - 40} cy={10} spread={70} n={4} size={46} />
    </div>
  );
};

// ---------- kinetic: words / short phrases that pop in on their narration word and stay ----------
const Kinetic = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.01, 0.25);
  if (a <= 0) return null;
  return (
    <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? Z.stageTop + 60, opacity: a, display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '18px 26px'}}>
      {(o.items || []).map((it, i) => {
        const s = popScale(t, it.at);
        if (!s) return null;
        return (
          <div
            key={i}
            style={{
              transform: `scale(${s}) rotate(${i % 2 ? 2 : -2}deg)`,
              fontSize: it.size || o.size || 88,
              fontWeight: 900,
              letterSpacing: -1.2,
              color: C.text,
              background: it.box ? 'rgba(12,12,14,0.55)' : 'none',
              borderRadius: 22,
              padding: it.box ? '6px 22px' : 0,
              ...outline(11),
            }}
          >
            <Marked text={it.text} />
          </div>
        );
      })}
    </div>
  );
};

const Label = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.2, 0.25);
  return (
    <div style={{position: 'absolute', left: o.left ?? L, top: o.top ?? 600, width: o.width ?? contentWidth, textAlign: o.align || 'center', opacity: a, fontSize: o.size || 56, fontWeight: 900, color: C.text, lineHeight: 1.15, ...outline(10)}}>
      <Marked text={o.text} />
    </div>
  );
};

const BigNumber = ({o, t}) => {
  const a = window01(t, o.start, o.end, 0.05, 0.3);
  return (
    <div style={{position: 'absolute', left: L, width: contentWidth, top: o.top ?? Z.stageTop + 20, textAlign: 'center', opacity: a}}>
      <div style={{display: 'inline-block', position: 'relative', transform: 'rotate(-4deg)'}}>
        <HandText text={o.text} t={t} at={o.start} size={o.size || 340} color={C.accentLight} dur={0.45} />
        <DoodleBox kind="underline" t={t} at={o.start + 0.45} color={C.chalk} width={10} dur={0.3} />
      </div>
      {o.sub ? <div style={{fontSize: 50, fontWeight: 900, color: C.text, marginTop: 10, opacity: clamp((t - o.start - 0.4) / 0.25), ...outline(10)}}>{o.sub}</div> : null}
      <Sparkles t={t} at={o.start + 0.5} cx={contentWidth / 2 + 230} cy={60} spread={80} n={4} size={48} />
    </div>
  );
};

const EndCard = ({o, t, spec}) => {
  const a = window01(t, o.start, o.end + 1, 0.35, 0);
  return (
    <AbsoluteFill style={{background: `rgba(10,10,12,${0.72 * a})`, opacity: a, backdropFilter: `blur(${(14 * a).toFixed(1)}px)`, WebkitBackdropFilter: `blur(${(14 * a).toFixed(1)}px)`}}>
      <div style={{position: 'absolute', left: L, width: contentWidth, top: 560, textAlign: 'center'}}>
        <div style={{fontSize: 140, fontWeight: 900, color: C.text, letterSpacing: -5, transform: `scale(${popScale(t, o.start) || 0})`}}>
          okiri<span style={{color: C.accent}}>.</span>
        </div>
        <div style={{fontSize: 46, fontWeight: 800, color: C.text, marginTop: 24, lineHeight: 1.22, opacity: clamp((t - o.start - 0.25) / 0.3)}}>
          <Marked text={o.text || 'Learn from what’s **actually** happening.'} t={t} drawAt={o.start + 0.55} underline />
        </div>
        <div style={{fontSize: 36, fontWeight: 800, color: C.accent, marginTop: 30, opacity: clamp((t - o.start - 0.45) / 0.3)}}>{spec.handle}</div>
        {o.credits?.length ? (
          <div style={{marginTop: 60, fontSize: 22, fontWeight: 500, color: C.muted, lineHeight: 1.5}}>
            {o.credits.map((c, i) => (
              <div key={i}>{c}</div>
            ))}
          </div>
        ) : null}
      </div>
      <Sparkles t={t} at={o.start + 0.3} cx={L + contentWidth / 2 + 300} cy={600} spread={90} n={4} size={52} />
    </AbsoluteFill>
  );
};

const KINDS = {hook: Hook, replay: Replay, prompt: Prompt, countdown: Countdown, scribble: Scribble, swap: Swap, kinetic: Kinetic, label: Label, number: BigNumber, endcard: EndCard};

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
