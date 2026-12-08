import React from 'react';
import {AbsoluteFill, Img, OffthreadVideo, Sequence, staticFile, useCurrentFrame} from 'remotion';
import {theme} from '../theme.js';
import {clamp, easeInOut, keyframes, lerp, window01} from '../lib/anim.js';

const fps = theme.fps;

// Ken Burns transform for stills: zoom [z0, z1], focus point [fx, fy] in 0..1.
const kenBurns = (item, p) => {
  const [z0, z1] = item.zoom || [1.04, 1.12];
  const z = lerp(z0, z1, easeInOut(p));
  const [fx, fy] = item.focus || [0.5, 0.5];
  const pan = item.pan || [0, 0]; // extra drift in % over the segment
  const tx = (0.5 - fx) * (z - 1) * 100 + lerp(0, pan[0], p);
  const ty = (0.5 - fy) * (z - 1) * 100 + lerp(0, pan[1], p);
  return `translate(${tx}%, ${ty}%) scale(${z})`;
};

const Visual = ({item, local, cover, muted, volumeFn}) => {
  const dur = item.end - item.start;
  const p = clamp(local / Math.max(0.001, dur));
  const style = {
    width: '100%',
    height: '100%',
    objectFit: cover ? 'cover' : 'contain',
    objectPosition: item.objectPosition || 'center',
  };
  if (item.kind === 'video') {
    return (
      <OffthreadVideo
        src={staticFile(item.src)}
        startFrom={Math.round((item.from || 0) * fps)}
        muted={muted}
        volume={muted ? 0 : volumeFn}
        style={{...style, objectFit: cover ? 'cover' : 'contain'}}
      />
    );
  }
  if (item.kind === 'image') {
    return (
      <div style={{width: '100%', height: '100%', overflow: 'hidden'}}>
        <Img src={staticFile(item.src)} style={{...style, transform: kenBurns(item, p), transformOrigin: 'center'}} />
      </div>
    );
  }
  return <div style={{width: '100%', height: '100%', background: item.color || theme.color.surface}} />;
};

const MediaItem = ({item, layout, t}) => {
  const frame = useCurrentFrame(); // local to Sequence
  const local = frame / fps;
  const volumeFn = (f) => keyframes(f / fps, item.volume, 1);
  const fadeIn = item.fadeIn ?? 0.15;
  const op = fadeIn > 0 ? clamp(local / fadeIn) : 1;
  if (item.fit === 'cover') {
    return (
      <AbsoluteFill style={{opacity: op}}>
        <Visual item={item} local={local} cover muted={item.kind !== 'video' || !item.volume} volumeFn={volumeFn} />
        <AbsoluteFill
          style={{
            background:
              'linear-gradient(180deg, rgba(13,13,15,0.55) 0%, rgba(13,13,15,0) 22%, rgba(13,13,15,0) 48%, rgba(13,13,15,0.82) 70%, rgba(13,13,15,0.95) 100%)',
          }}
        />
      </AbsoluteFill>
    );
  }
  // "frame" fit: blurred full-bleed copy behind, crisp framed copy at layout.mediaTop.
  const h = layout.mediaHeight;
  return (
    <AbsoluteFill style={{opacity: op}}>
      <AbsoluteFill style={{filter: 'blur(42px) brightness(0.38) saturate(1.2)', transform: 'scale(1.25)'}}>
        <Visual item={item} local={local} cover muted volumeFn={() => 0} />
      </AbsoluteFill>
      <div
        style={{
          position: 'absolute',
          left: 0,
          top: layout.mediaTop,
          width: theme.width,
          height: h,
          overflow: 'hidden',
          boxShadow: '0 30px 80px rgba(0,0,0,0.55)',
        }}
      >
        <Visual item={{...item, objectPosition: item.objectPosition}} local={local} cover muted={!item.volume} volumeFn={volumeFn} />
      </div>
    </AbsoluteFill>
  );
};

export const MediaTrack = ({spec, t}) => {
  return (
    <>
      {spec.media.map((item, i) => {
        const from = Math.round(item.start * fps);
        const dur = Math.max(1, Math.round((item.end - item.start) * fps));
        return (
          <Sequence key={i} from={from} durationInFrames={dur} layout="none">
            <MediaItem item={item} layout={spec.layout} t={t} />
          </Sequence>
        );
      })}
      {/* dimming while a card or prompt is on screen */}
      {(spec.dims || []).map((d, i) => {
        const o = window01(t, d.start, d.end, 0.3, 0.3) * (d.amount ?? 0.6);
        if (o <= 0) return null;
        return <AbsoluteFill key={`dim${i}`} style={{background: `rgba(10,10,12,${o})`}} />;
      })}
    </>
  );
};

export const MediaCredits = ({spec, t}) => {
  const items = spec.media.filter((m) => m.credit && t >= m.start && t < m.end);
  if (!items.length) return null;
  const m = items[items.length - 1];
  const o = window01(t, m.start, m.end, 0.3, 0.2);
  const top = m.fit === 'cover' ? spec.layout.captionTop - 58 : spec.layout.mediaTop + spec.layout.mediaHeight - 46;
  return (
    <div
      style={{
        position: 'absolute',
        left: theme.safe.left,
        top,
        opacity: o * 0.92,
        fontSize: 22,
        fontWeight: 500,
        color: 'rgba(255,255,255,0.86)',
        background: 'rgba(0,0,0,0.45)',
        padding: '6px 12px',
        borderRadius: 8,
        letterSpacing: 0.2,
        maxWidth: 820,
        whiteSpace: 'nowrap',
        overflow: 'hidden',
        textOverflow: 'ellipsis',
      }}
    >
      {m.credit}
    </div>
  );
};
