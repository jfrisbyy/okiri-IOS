import React from 'react';
import {theme, contentWidth} from '../theme.js';
import {clamp, easeOut, lerp, window01} from '../lib/anim.js';
import {Finger} from './Tap.jsx';
import {DoodleBox} from './Doodle.jsx';

const C = theme.color;
const Z = theme.zone;

// Readable over any footage: a dark stroke painted under the fill, plus a soft shadow.
export const outline = (px = 10) => ({
  WebkitTextStroke: `${px}px rgba(0,0,0,0.82)`,
  paintOrder: 'stroke fill',
  textShadow: '0 4px 22px rgba(0,0,0,0.7)',
});

const autoSize = (text, base) => {
  const n = String(text).length;
  if (n > 46) return Math.round(base * 0.78);
  if (n > 34) return Math.round(base * 0.86);
  return base;
};

const enter = (t, start) => {
  const k = easeOut(clamp((t - start) / 0.18));
  return {transform: `translateY(${lerp(22, 0, k)}px) scale(${lerp(0.94, 1, k)})`};
};

// Target-language caption: big bold line (karaoke when word times exist) + smaller English line.
// The tappable key phrase gets the fingertip, a ripple and a chalk circle drawn round it.
export const TargetCaption = ({cap, t}) => {
  const o = window01(t, cap.start, cap.end, 0.12, 0.15);
  if (o <= 0) return null;
  const tokens = cap.tokens;
  const tapAt = cap.tapAt;
  const tapped = tapAt != null && t >= tapAt;
  const hint = tapAt != null && t < tapAt ? 0.5 + 0.5 * Math.sin((t - cap.start) * 6) : 0;
  const size = cap.size || autoSize(cap.fr, theme.caption.target);

  const parts = [];
  let i = 0;
  while (i < tokens.length) {
    if (tokens[i].key) {
      const run = [];
      while (i < tokens.length && tokens[i].key) run.push(tokens[i++]);
      parts.push({key: true, run});
    } else {
      parts.push({key: false, run: [tokens[i++]]});
    }
  }
  // a long key phrase wraps over lines: circle the whole line block instead of the inline span
  const keyText = tokens.filter((x) => x.key).map((x) => x.w).join(' ');
  const blockKey = tapAt != null && keyText.length > 16;
  const wordStyle = (w) => {
    if (!cap.karaoke || w.start == null) return {};
    if (t < w.start - 0.02) return {opacity: 0.5};
    const k = clamp((t - w.start) / 0.12);
    return {display: 'inline-block', transform: `scale(${lerp(1.06, 1, easeOut(k))})`};
  };
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        width: contentWidth,
        bottom: theme.height - (cap.bottom ?? Z.captionBottom),
        opacity: o,
        textAlign: 'center',
        ...enter(t, cap.start),
      }}
    >
      <div style={{position: 'relative', display: 'inline-block', fontSize: size, fontWeight: 800, lineHeight: 1.14, color: C.text, letterSpacing: -0.5, ...outline(size > 64 ? 11 : 9)}}>
        {blockKey ? <DoodleBox kind="circle" t={t} at={tapAt + 0.05} dur={0.45} color={C.accent} width={8} pad={[18, 30]} /> : null}
        {blockKey ? <Finger t={t} at={tapAt} /> : null}
        {parts.map((p, pi) => {
          // the space sits outside each word span: inside an inline-block it would be trimmed
          const words = p.run.map((w, wi) => (
            <React.Fragment key={wi}>
              <span style={wordStyle(w)}>{w.w}</span>
              {wi < p.run.length - 1 ? ' ' : ''}
            </React.Fragment>
          ));
          const sep = pi < parts.length - 1 ? ' ' : '';
          if (!p.key) return <React.Fragment key={pi}>{words}{sep}</React.Fragment>;
          return (
            <React.Fragment key={pi}>
              <span
                style={{
                  position: 'relative',
                  display: blockKey ? 'inline' : 'inline-block',
                  color: tapped ? C.accentLight : C.text,
                  textDecoration: tapped ? 'none' : 'underline',
                  textDecorationStyle: 'dotted',
                  textDecorationColor: `rgba(255,106,26,${0.55 + 0.45 * hint})`,
                  textDecorationThickness: 6,
                  textUnderlineOffset: 12,
                }}
              >
                {words}
                {tapAt != null && !blockKey ? (
                  <span style={{position: 'absolute', left: 0, right: 0, top: 0, bottom: 0, display: 'block'}}>
                    <DoodleBox kind="circle" t={t} at={tapAt + 0.05} dur={0.4} color={C.accent} width={8} pad={[14, 26]} />
                  </span>
                ) : null}
                {tapAt != null && !blockKey ? <Finger t={t} at={tapAt} /> : null}
              </span>
              {sep}
            </React.Fragment>
          );
        })}
      </div>
      {cap.en ? (
        <div
          style={{
            marginTop: 16,
            fontSize: theme.caption.english,
            fontWeight: 600,
            lineHeight: 1.22,
            color: 'rgba(255,255,255,0.92)',
            ...outline(7),
          }}
        >
          {cap.en}
        </div>
      ) : null}
    </div>
  );
};

// Narrator subtitles: short phrases, word-by-word, French words in the accent colour.
export const VoiceCaption = ({cap, t}) => {
  const o = window01(t, cap.start, cap.end, 0.08, 0.1);
  if (o <= 0) return null;
  const size = cap.size || theme.caption.voice;
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        width: contentWidth,
        bottom: theme.height - (cap.bottom ?? Z.captionBottom - 20),
        opacity: o,
        textAlign: 'center',
        ...enter(t, cap.start),
      }}
    >
      <div style={{fontSize: size, fontWeight: 800, lineHeight: 1.2, letterSpacing: -0.4, ...outline(10)}}>
        {cap.words.map((w, i) => {
          const on = t >= w.start - 0.03;
          const k = clamp((t - w.start) / 0.12);
          return (
            <span
              key={i}
              style={{
                display: 'inline-block',
                color: w.fr ? C.accentLight : C.text,
                opacity: on ? 1 : 0.45,
                transform: on ? `scale(${lerp(1.06, 1, easeOut(k))})` : 'none',
                marginRight: i < cap.words.length - 1 ? '0.36em' : 0,
              }}
            >
              {w.w}
            </span>
          );
        })}
      </div>
    </div>
  );
};

export const CaptionTrack = ({spec, t}) => (
  <>
    {(spec.captions || []).map((c, i) => (
      <TargetCaption key={`c${i}`} cap={c} t={t} />
    ))}
    {(spec.voiceCaptions || []).map((c, i) => (
      <VoiceCaption key={`v${i}`} cap={c} t={t} />
    ))}
  </>
);
