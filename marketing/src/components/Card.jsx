import React from 'react';
import {theme, contentWidth} from '../theme.js';
import {clamp, easeBack, easeOut, lerp} from '../lib/anim.js';
import {Arrow, DoodleBox, Sparkles} from './Doodle.jsx';

const C = theme.color;

// "**word**" -> accent span. With `t` and `drawAt`, the accent words also get a chalk underline.
export const Marked = ({text, color = C.accentLight, t, drawAt, underline = false}) => {
  const parts = String(text).split('**');
  return (
    <>
      {parts.map((p, i) =>
        i % 2 ? (
          <span key={i} style={{color, position: 'relative'}}>
            {p}
            {underline && t != null && drawAt != null ? (
              <DoodleBox kind="underline" t={t} at={drawAt + i * 0.08} color={C.accent} width={6} dur={0.3} />
            ) : null}
          </span>
        ) : (
          <React.Fragment key={i}>{p}</React.Fragment>
        ),
      )}
    </>
  );
};

const appear = (t, at, d = 0.3) => easeOut(clamp((t - at) / d));
const grow = (a, max = 300) => ({maxHeight: a * max, overflow: 'visible'});
const rise = (a) => ({opacity: a, transform: `translateY(${lerp(18, 0, a)}px)`});

// Template v2 card: a floating dark-glass panel over the (dimmed, blurred, still moving)
// footage. It expands from the tapped word and grows as its rows arrive.
export const Card = ({card, t}) => {
  if (t < card.start || t > card.end) return null;
  const left = theme.safe.left;
  const top = card.top ?? theme.zone.stageTop;
  const openP = clamp((t - card.start) / 0.45);
  const closeP = clamp((card.end - t) / 0.25);
  const s = lerp(0.08, 1, easeBack(openP)) * lerp(0.9, 1, easeOut(closeP));
  const op = Math.min(clamp(openP * 3), closeP);
  const ox = (card.originX ?? 510) - left;
  const oy = (card.originY ?? 1330) - top;
  const c0 = card.start + 0.35; // content draw-on starts once the panel is open
  return (
    <div
      style={{
        position: 'absolute',
        left,
        top,
        width: contentWidth,
        transformOrigin: `${ox}px ${oy}px`,
        transform: `scale(${s})`,
        opacity: op,
        background: C.glass,
        backdropFilter: 'blur(22px) saturate(1.2)',
        WebkitBackdropFilter: 'blur(22px) saturate(1.2)',
        color: C.text,
        borderRadius: 44,
        padding: '42px 50px 44px',
        boxSizing: 'border-box',
        border: `2px solid ${C.glassEdge}`,
        boxShadow: '0 40px 120px rgba(0,0,0,0.55), inset 0 1px 0 rgba(255,255,255,0.12)',
      }}
    >
      {card.kicker ? (
        <div style={{display: 'flex', alignItems: 'center', gap: 14, marginBottom: 20}}>
          <div style={{width: 14, height: 14, borderRadius: 7, background: C.accent}} />
          <div style={{fontSize: 26, fontWeight: 800, letterSpacing: 2.6, textTransform: 'uppercase', color: C.accent}}>{card.kicker}</div>
        </div>
      ) : null}
      {card.phrase ? (
        <div style={{fontSize: card.phraseSize || 66, fontWeight: 800, lineHeight: 1.14, letterSpacing: -1}}>
          <Marked text={card.phrase} t={t} drawAt={c0} underline />
        </div>
      ) : null}
      {card.en ? (
        <div style={{fontSize: 36, fontWeight: 500, color: C.muted, marginTop: 16, lineHeight: 1.28, opacity: card.enAt ? appear(t, card.enAt) : 1}}>
          {card.en}
        </div>
      ) : null}
      {card.rows?.length || card.notes?.length ? <div style={{height: 2, background: 'rgba(255,255,255,0.14)', margin: '28px 0 24px'}} /> : null}
      {(card.rows || []).map((r, i) => {
        const a = appear(t, r.at);
        if (t < r.at - 0.01) return null;
        if (r.stack) {
          const b = r.toAt != null ? appear(t, r.toAt + 0.25) : 1;
          return (
            <div key={`r${i}`} style={{margin: '0 0 22px', ...rise(a)}}>
              <div style={{fontSize: 22, fontWeight: 800, letterSpacing: 2, textTransform: 'uppercase', color: C.muted}}>{r.label}</div>
              <div style={{fontSize: 50, fontWeight: 700, marginTop: 6, color: r.toAt != null && t >= r.toAt ? C.muted : C.text}}>
                <span style={{position: 'relative'}}>
                  {r.from}
                  {r.toAt != null ? <DoodleBox kind="strike" t={t} at={r.toAt} color={C.chalk} width={7} dur={0.3} /> : null}
                </span>
              </div>
              {r.to && r.toAt != null && t >= r.toAt ? (
                <div style={{...rise(b), marginTop: 18}}>
                  <div style={{fontSize: 22, fontWeight: 800, letterSpacing: 2, textTransform: 'uppercase', color: C.accent}}>{r.toLabel}</div>
                  <div style={{fontSize: 64, fontWeight: 800, marginTop: 6, letterSpacing: -1}}>
                    <Marked text={r.to} t={t} drawAt={r.toAt + 0.45} underline />
                  </div>
                </div>
              ) : null}
            </div>
          );
        }
        const b = appear(t, r.at + 0.4);
        return (
          <div key={`r${i}`} style={{display: 'flex', alignItems: 'center', gap: 0, margin: '0 0 18px', ...rise(a)}}>
            <div style={{fontSize: 50, fontWeight: 700, color: C.muted, position: 'relative', minWidth: 200, marginRight: 22}}>
              <span style={{position: 'relative'}}>
                {r.from}
                {r.strike === false ? null : <DoodleBox kind="strike" t={t} at={r.at + 0.2} color={C.chalk} width={6} dur={0.25} />}
              </span>
            </div>
            <div style={{position: 'relative', width: 130, height: 60}}>
              <Arrow t={t} at={r.at + 0.25} x1={18} y1={34} x2={108} y2={30} w={130} h={60} bend={-0.18} width={7} />
            </div>
            <div style={{fontSize: 60, fontWeight: 800, color: C.accentLight, opacity: b, transform: `scale(${lerp(1.3, 1, b)})`, transformOrigin: 'left center'}}>
              {r.to}
            </div>
          </div>
        );
      })}
      {(card.notes || []).map((n, i) => {
        const a = appear(t, n.at);
        if (t < n.at - 0.01) return null;
        return (
          <div key={`n${i}`} style={{display: 'flex', gap: 18, fontSize: n.size || 38, fontWeight: 650, lineHeight: 1.28, margin: '0 0 16px', ...grow(a), ...rise(a)}}>
            <div style={{flex: '0 0 auto', width: 12, height: 12, borderRadius: 6, background: C.accent, marginTop: 19}} />
            <div>
              <Marked text={n.text} />
              {n.en ? <div style={{fontSize: 30, fontWeight: 500, color: C.muted, marginTop: 6}}>{n.en}</div> : null}
            </div>
          </div>
        );
      })}
      {card.chip && t >= card.chip.at
        ? (() => {
            const a = appear(t, card.chip.at);
            return (
              <div
                style={{
                  marginTop: 14,
                  boxSizing: 'border-box',
                  background: 'rgba(255,106,26,0.16)',
                  border: `2px solid ${C.accent}`,
                  borderRadius: 26,
                  padding: '22px 28px',
                  ...rise(a),
                }}
              >
                <div style={{fontSize: 44, fontWeight: 800}}>
                  <Marked text={card.chip.fr} />
                </div>
                {card.chip.en ? <div style={{fontSize: 30, color: C.muted, marginTop: 8}}>{card.chip.en}</div> : null}
              </div>
            );
          })()
        : null}
      <Sparkles t={t} at={c0} cx={contentWidth - 40} cy={-10} spread={60} n={3} size={40} until={card.end} />
      {card.variant === 'reveal' ? <Sparkles t={t} at={c0 + 0.1} cx={40} cy={-6} spread={50} n={3} size={34} until={card.end} accentFirst={false} /> : null}
    </div>
  );
};

export const CardTrack = ({spec, t}) => (
  <>
    {(spec.cards || []).map((c, i) => (
      <Card key={i} card={c} t={t} />
    ))}
  </>
);
