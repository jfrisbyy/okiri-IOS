import React from 'react';
import {theme, contentWidth} from '../theme.js';
import {clamp, easeOut, lerp, window01} from '../lib/anim.js';
import {Finger} from './Tap.jsx';

const C = theme.color;

const tokenOpacity = (t, w, karaoke) => {
  if (!karaoke || !w || w.start == null) return 1;
  if (t >= w.start - 0.02) return 1;
  return 0.5;
};

// Target-language caption: big bold line + smaller English line. Optional tappable key phrase.
export const TargetCaption = ({cap, t, top}) => {
  const o = window01(t, cap.start, cap.end, 0.18, 0.18);
  if (o <= 0) return null;
  const tokens = cap.tokens; // [{w, start, end, key:boolean}]
  const tapAt = cap.tapAt;
  const tapped = tapAt != null && t >= tapAt;
  const keyGlow = tapAt != null ? clamp((t - tapAt) / 0.2) : 0;
  const hint = tapAt != null && t < tapAt ? 0.5 + 0.5 * Math.sin((t - cap.start) * 6) : 0;
  const rise = lerp(18, 0, easeOut(clamp((t - cap.start) / 0.25)));

  // group key tokens into one span so the finger and highlight sit on the phrase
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
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        width: contentWidth,
        top,
        opacity: o,
        transform: `translateY(${rise}px)`,
        textAlign: 'center',
      }}
    >
      <div
        style={{
          fontSize: cap.size || theme.caption.target,
          fontWeight: 800,
          lineHeight: 1.18,
          color: C.text,
          letterSpacing: -0.5,
          textShadow: '0 3px 14px rgba(0,0,0,0.75)',
        }}
      >
        {parts.map((p, pi) => {
          const words = p.run.map((w, wi) => (
            <span key={wi} style={{opacity: tokenOpacity(t, w, cap.karaoke)}}>
              {w.w}
              {wi < p.run.length - 1 ? ' ' : ''}
            </span>
          ));
          const sep = pi < parts.length - 1 ? ' ' : '';
          if (!p.key) return <React.Fragment key={pi}>{words}{sep}</React.Fragment>;
          return (
            <React.Fragment key={pi}>
              <span
                style={{
                  position: 'relative',
                  display: 'inline',
                  padding: '0 6px',
                  margin: '0 -6px',
                  borderRadius: 12,
                  background: `rgba(255,106,26,${0.92 * keyGlow})`,
                  color: tapped ? '#fff' : C.text,
                  boxDecorationBreak: 'clone',
                  WebkitBoxDecorationBreak: 'clone',
                  textDecoration: tapped ? 'none' : 'underline',
                  textDecorationStyle: 'dotted',
                  textDecorationColor: `rgba(255,106,26,${0.55 + 0.45 * hint})`,
                  textDecorationThickness: 5,
                  textUnderlineOffset: 10,
                }}
              >
                {words}
                {tapAt != null ? <Finger t={t} at={tapAt} /> : null}
              </span>
              {sep}
            </React.Fragment>
          );
        })}
      </div>
      {cap.en ? (
        <>
          <div style={{width: 44, height: 4, borderRadius: 2, background: C.accent, margin: '18px auto 14px'}} />
          <div
            style={{
              fontSize: theme.caption.english,
              fontWeight: 500,
              fontStyle: 'italic',
              lineHeight: 1.25,
              color: C.muted,
              textShadow: '0 2px 10px rgba(0,0,0,0.8)',
            }}
          >
            {cap.en}
          </div>
        </>
      ) : null}
    </div>
  );
};

// Narrator subtitles (English narration with French inside « »): French words in accent colour.
export const VoiceCaption = ({cap, t}) => {
  const o = window01(t, cap.start, cap.end, 0.12, 0.12);
  if (o <= 0) return null;
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        width: contentWidth,
        top: cap.top,
        opacity: o,
        textAlign: 'center',
      }}
    >
      <span
        style={{
          display: 'inline',
          fontSize: theme.caption.voice,
          fontWeight: 650,
          lineHeight: 1.42,
          color: C.text,
          background: 'rgba(12,12,14,0.62)',
          padding: '6px 16px',
          borderRadius: 14,
          boxDecorationBreak: 'clone',
          WebkitBoxDecorationBreak: 'clone',
        }}
      >
        {cap.words.map((w, i) => (
          <span
            key={i}
            style={{
              color: w.fr ? '#FF8A4A' : C.text,
              fontWeight: w.fr ? 800 : 650,
              opacity: t >= w.start - 0.03 ? 1 : 0.42,
            }}
          >
            {w.w}
            {i < cap.words.length - 1 ? ' ' : ''}
          </span>
        ))}
      </span>
    </div>
  );
};

export const CaptionTrack = ({spec, t}) => (
  <>
    {(spec.captions || []).map((c, i) => (
      <TargetCaption key={`c${i}`} cap={c} t={t} top={c.top ?? spec.layout.captionTop} />
    ))}
    {(spec.voiceCaptions || []).map((c, i) => (
      <VoiceCaption key={`v${i}`} cap={c} t={t} />
    ))}
  </>
);
