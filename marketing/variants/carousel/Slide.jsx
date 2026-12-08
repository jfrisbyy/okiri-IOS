import React from 'react';
import {theme} from '../../src/theme.js';
import {Marked} from '../../src/components/Card.jsx';
import {ChalkDefs, DoodleBox, HandText, Sparkles} from '../../src/components/Doodle.jsx';
import {outline} from '../../src/components/Captions.jsx';

// One carousel slide in the template v2 look: dark ground (or a darkened still), white
// type, the accent on **marked** words, chalk doodles fully drawn. Every element is placed
// at the box variants/carousel.py computed, so the layout the checks verify is the layout
// that renders. Text comes from the deck only.
const C = theme.color;
const DONE = 99; // a time after every draw-on: stills show doodles complete

const Brand = ({deck}) => (
  <div style={{position: 'absolute', left: 72, top: deck.size[1] > 1500 ? 232 : 56, display: 'flex', alignItems: 'center', gap: 12}}>
    <div style={{fontSize: 34, fontWeight: 900, color: C.text, letterSpacing: -1}}>
      okiri<span style={{color: C.accent}}>.</span>
    </div>
    <div style={{fontSize: 22, fontWeight: 800, color: C.ink, background: C.accent, borderRadius: 10, padding: '3px 10px', letterSpacing: 1.5}}>{deck.langLabel}</div>
  </div>
);

const Dots = ({deck, index}) => {
  const n = deck.slides.length;
  const y = deck.size[1] > 1500 ? 1440 : deck.size[1] - 70;
  return (
    <div style={{position: 'absolute', left: 0, right: 0, top: y, display: 'flex', justifyContent: 'center', gap: 14}}>
      {Array.from({length: n}).map((_, i) => (
        <div key={i} style={{width: i === index ? 34 : 12, height: 12, borderRadius: 6, background: i === index ? C.accent : 'rgba(255,255,255,0.35)'}} />
      ))}
    </div>
  );
};

const Element = ({el}) => {
  const [x, y, w, h] = el.box;
  const base = {position: 'absolute', left: x, top: y, width: w, minHeight: h, textAlign: 'center', color: C.text};
  const label = el.label ? (
    <div style={{fontSize: 24, fontWeight: 800, letterSpacing: 2.4, textTransform: 'uppercase', color: C.muted, marginBottom: 6}}>{el.label}</div>
  ) : null;
  switch (el.kind) {
    case 'title':
      return (
        <div style={{...base, fontSize: el.size, fontWeight: 900, lineHeight: 1.06, letterSpacing: -1.5, ...outline(10)}}>
          <Marked text={el.text} t={DONE} drawAt={0} underline />
        </div>
      );
    case 'phrase':
      return (
        <div style={{...base, fontSize: el.size, fontWeight: 800, lineHeight: 1.14, letterSpacing: -1}}>
          <Marked text={el.text} t={DONE} drawAt={0} underline />
        </div>
      );
    case 'strike':
      return (
        <div style={{...base}}>
          {label}
          <span style={{position: 'relative', display: 'inline-block', fontSize: el.size, fontWeight: 700, color: C.muted}}>
            {el.text}
            <DoodleBox kind="strike" t={DONE} at={0} color={C.accent} width={10} box={{left: -10, right: -10, top: '34%', bottom: '24%'}} />
          </span>
        </div>
      );
    case 'hand':
      return (
        <div style={{...base}}>
          {label}
          <HandText text={el.text} t={DONE} at={0} size={el.size} color={el.role === 'to' ? C.accent : C.chalk} />
        </div>
      );
    case 'chip':
      return (
        <div style={{...base, display: 'flex', justifyContent: 'center'}}>
          <div style={{display: 'flex', alignItems: 'center', gap: 12, fontSize: el.size, fontWeight: 800, letterSpacing: 2.4, textTransform: el.role === 'kicker' ? 'uppercase' : 'none', color: C.accent}}>
            {el.role === 'kicker' ? <div style={{width: 12, height: 12, borderRadius: 6, background: C.accent}} /> : null}
            {el.text}
          </div>
        </div>
      );
    case 'credit':
      return <div style={{...base, fontSize: el.size, fontWeight: 500, color: C.muted, lineHeight: 1.4}}>{el.text}</div>;
    case 'small':
      return <div style={{...base, fontSize: el.size, fontWeight: 600, color: C.muted, lineHeight: 1.3}}><Marked text={el.text} /></div>;
    default:
      return (
        <div style={{...base, fontSize: el.size, fontWeight: 600, color: el.role === 'gloss' ? C.muted : C.text, lineHeight: 1.28}}>
          <Marked text={el.text} />
        </div>
      );
  }
};

export const Slide = ({deck, index, bgUrl}) => {
  const sl = deck.slides[index];
  const [W, H] = deck.size;
  return (
    <div style={{position: 'relative', width: W, height: H, overflow: 'hidden', background: C.bg, fontFamily: theme.font.family}}>
      <ChalkDefs />
      {bgUrl ? (
        <img src={bgUrl} style={{position: 'absolute', inset: 0, width: '100%', height: '100%', objectFit: 'cover', objectPosition: sl.bg?.focus ? `${sl.bg.focus[0] * 100}% ${sl.bg.focus[1] * 100}%` : 'center', filter: 'brightness(0.42) contrast(1.1) blur(1px)'}} />
      ) : (
        <div style={{position: 'absolute', inset: 0, background: `radial-gradient(120% 80% at 50% 30%, ${C.surface} 0%, ${C.bg} 70%)`}} />
      )}
      <div style={{position: 'absolute', inset: 0, background: 'radial-gradient(120% 90% at 50% 50%, transparent 55%, rgba(0,0,0,0.55) 100%)'}} />
      <Brand deck={deck} />
      {sl.elements.map((el, i) => (
        <Element key={i} el={el} />
      ))}
      {sl.role === 'hook' || sl.role === 'reveal' ? <Sparkles t={DONE} at={0} cx={W - 170} cy={Math.max(140, sl.elements[0].box[1] - 70)} spread={60} n={4} size={44} /> : null}
      <Dots deck={deck} index={index} />
    </div>
  );
};
