import React from 'react';
import {theme, contentWidth} from '../theme.js';
import {clamp, easeBack, easeOut, lerp} from '../lib/anim.js';

const C = theme.color;

// "**word**" -> accent-highlighted span. Keeps copy in the JSON readable.
export const Marked = ({text, color = C.accent, under = true}) => {
  const parts = String(text).split('**');
  return (
    <>
      {parts.map((p, i) =>
        i % 2 ? (
          <span
            key={i}
            style={{
              color,
              textDecoration: under ? 'underline' : 'none',
              textDecorationColor: 'rgba(255,106,26,0.45)',
              textDecorationThickness: 4,
              textUnderlineOffset: 8,
            }}
          >
            {p}
          </span>
        ) : (
          <React.Fragment key={i}>{p}</React.Fragment>
        ),
      )}
    </>
  );
};

const appear = (t, at, d = 0.35) => easeOut(clamp((t - at) / d));
// Items take no height until they appear, so the card grows instead of showing blank paper.
const grow = (a, max = 260) => ({maxHeight: a * max, overflow: 'hidden'});

export const Card = ({card, t, layout}) => {
  if (t < card.start || t > card.end) return null;
  const left = theme.safe.left;
  const top = layout.cardTop;
  const openP = clamp((t - card.start) / 0.5);
  const closeP = clamp((card.end - t) / 0.3);
  const s = lerp(0.06, 1, easeBack(openP)) * lerp(0.92, 1, easeOut(closeP));
  const op = Math.min(clamp(openP * 3), closeP);
  const ox = (card.originX ?? 510) - left;
  const oy = (card.originY ?? layout.captionTop) - top;
  const reveal = card.variant === 'reveal';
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
        background: C.paper,
        color: C.ink,
        borderRadius: 40,
        padding: '44px 50px 46px',
        boxSizing: 'border-box',
        boxShadow: '0 40px 120px rgba(0,0,0,0.6), 0 0 0 2px rgba(255,106,26,0.25)',
      }}
    >
      {card.kicker ? (
        <div style={{display: 'flex', alignItems: 'center', gap: 14, marginBottom: 22}}>
          <div style={{width: 14, height: 14, borderRadius: 7, background: C.accent}} />
          <div style={{fontSize: 25, fontWeight: 800, letterSpacing: 2.4, textTransform: 'uppercase', color: C.accent}}>
            {card.kicker}
          </div>
        </div>
      ) : null}
      {card.phrase ? (
        <div style={{fontSize: card.phraseSize || 54, fontWeight: 800, lineHeight: 1.16, letterSpacing: -0.8}}>
          <Marked text={card.phrase} />
        </div>
      ) : null}
      {card.en ? (
        <div
          style={{
            fontSize: 32,
            fontStyle: 'italic',
            fontWeight: 500,
            color: C.mutedInk,
            marginTop: 16,
            lineHeight: 1.3,
            opacity: card.enAt ? appear(t, card.enAt) : 1,
          }}
        >
          {card.en}
        </div>
      ) : null}
      {(card.rows?.length || card.notes?.length) ? (
        <div style={{height: 2, background: 'rgba(20,20,22,0.1)', margin: '30px 0 26px'}} />
      ) : null}
      {(card.rows || []).map((r, i) => {
        const a = appear(t, r.at);
        if (r.stack) {
          // textbook line on top (struck through once the real one lands), real line below
          const b = r.toAt != null ? appear(t, r.toAt) : 1;
          const struck = r.toAt != null && t >= r.toAt;
          return (
            <div key={`r${i}`} style={{margin: `0 0 ${22 * a}px`, ...grow(Math.max(a, b > 0 ? 1 : 0), 320)}}>
              <div style={{opacity: a, transform: `translateY(${lerp(16, 0, a)}px)`}}>
                <div style={{fontSize: 22, fontWeight: 800, letterSpacing: 2, textTransform: 'uppercase', color: C.mutedInk}}>{r.label}</div>
                <div
                  style={{
                    fontSize: 46,
                    fontWeight: 700,
                    marginTop: 4,
                    color: struck ? C.mutedInk : C.ink,
                    textDecoration: struck ? 'line-through' : 'none',
                    textDecorationColor: 'rgba(107,107,115,0.8)',
                    textDecorationThickness: 4,
                  }}
                >
                  {r.from}
                </div>
              </div>
              {r.to ? (
                <div style={{opacity: b, transform: `translateY(${lerp(16, 0, b)}px)`, marginTop: 20}}>
                  <div style={{fontSize: 22, fontWeight: 800, letterSpacing: 2, textTransform: 'uppercase', color: C.accent}}>{r.toLabel}</div>
                  <div style={{fontSize: 58, fontWeight: 800, marginTop: 4, color: C.ink, letterSpacing: -0.8}}>
                    <Marked text={r.to} />
                  </div>
                </div>
              ) : null}
            </div>
          );
        }
        return (
          <div
            key={`r${i}`}
            style={{
              display: 'flex',
              alignItems: 'baseline',
              gap: 22,
              margin: `0 0 ${18 * a}px`,
              ...grow(a),
              opacity: a,
              transform: `translateY(${lerp(16, 0, a)}px)`,
            }}
          >
            {r.label ? (
              <div style={{fontSize: 22, fontWeight: 700, color: C.mutedInk, width: 150, letterSpacing: 1.2, textTransform: 'uppercase'}}>
                {r.label}
              </div>
            ) : null}
            <div style={{fontSize: 40, fontWeight: 600, color: C.mutedInk, textDecoration: r.strike === false ? 'none' : 'line-through', textDecorationColor: 'rgba(107,107,115,0.7)', textDecorationThickness: 3}}>
              {r.from}
            </div>
            <div style={{fontSize: 34, fontWeight: 700, color: C.accent}}>→</div>
            <div style={{fontSize: 46, fontWeight: 800, color: C.ink}}>{r.to}</div>
          </div>
        );
      })}
      {(card.notes || []).map((n, i) => {
        const a = appear(t, n.at);
        return (
          <div
            key={`n${i}`}
            style={{
              display: 'flex',
              gap: 18,
              fontSize: n.size || 34,
              fontWeight: 600,
              lineHeight: 1.3,
              margin: `0 0 ${16 * a}px`,
              ...grow(a),
              opacity: a,
              transform: `translateY(${lerp(16, 0, a)}px)`,
            }}
          >
            <div style={{flex: '0 0 auto', width: 10, height: 10, borderRadius: 5, background: C.accent, marginTop: 17}} />
            <div>
              <Marked text={n.text} />
              {n.en ? (
                <div style={{fontSize: 28, fontWeight: 500, fontStyle: 'italic', color: C.mutedInk, marginTop: 6}}>{n.en}</div>
              ) : null}
            </div>
          </div>
        );
      })}
      {card.chip
        ? (() => {
            const a = appear(t, card.chip.at);
            return (
              <div
                style={{
                  marginTop: 18 * a,
                  ...grow(a),
                  boxSizing: 'border-box',
                  background: C.ink,
                  color: C.text,
                  borderRadius: 24,
                  padding: '22px 28px',
                  opacity: a,
                  transform: `translateY(${lerp(18, 0, a)}px)`,
                }}
              >
                <div style={{fontSize: 38, fontWeight: 800}}>
                  <Marked text={card.chip.fr} color="#FF8A4A" under={false} />
                </div>
                {card.chip.en ? (
                  <div style={{fontSize: 28, fontStyle: 'italic', color: C.muted, marginTop: 8}}>{card.chip.en}</div>
                ) : null}
              </div>
            );
          })()
        : null}
      {reveal ? null : null}
    </div>
  );
};

export const CardTrack = ({spec, t}) => (
  <>
    {(spec.cards || []).map((c, i) => (
      <Card key={i} card={c} t={t} layout={spec.layout} />
    ))}
  </>
);
