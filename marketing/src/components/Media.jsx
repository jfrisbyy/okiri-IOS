import React from 'react';
import {AbsoluteFill, Img, OffthreadVideo, Sequence, staticFile, useCurrentFrame} from 'remotion';
import {theme} from '../theme.js';
import {clamp, easeInOut, easeOut, keyframes, lerp} from '../lib/anim.js';
import {Frame} from './Doodle.jsx';

const fps = theme.fps;
const W = theme.width;
const H = theme.height;

// Template v2 media: full-bleed 9:16 by default.
//   fit "cover"   fills 1080x1920; a virtual camera crops/pans to the focus point
//   fit "framed"  the media sits in a hand-drawn frame mid-stage, over a blurred,
//                 darkened full-bleed copy of the same frame (photos, very low-res clips)
// Each item carries `shots` (built by build_spec.py from the beats and word timings):
// alternate framings of the same clip (wide / tight / mid), each with its own slow
// push-in and a focus path that follows the face. A new shot every 1.5–3 s.

const shotAt = (item, local) => {
  const shots = item.shots && item.shots.length ? item.shots : [{t0: 0, t1: 1e9, z: [1.0, 1.05], f: [[0, 0.5, 0.45]]}];
  let sh = shots[shots.length - 1];
  for (const s of shots) {
    if (local < s.t1) {
      sh = s;
      break;
    }
  }
  const p = clamp((local - sh.t0) / Math.max(0.01, sh.t1 - sh.t0));
  const z = lerp(sh.z[0], sh.z[1], easeInOut(p) * 0.6 + p * 0.4);
  const fx = keyframes(local, sh.f.map((k) => [k[0], k[1]]), 0.5);
  const fy = keyframes(local, sh.f.map((k) => [k[0], k[2]]), 0.45);
  return {z, fx, fy, sh, p};
};

// position of a (sw x sh) source drawn at zoom z (relative to "cover" of boxW x boxH), focus (fx, fy)
const place = (sw, sh, boxW, boxH, z, fx, fy, cx = boxW / 2, cy = boxH / 2) => {
  const base = Math.max(boxW / sw, boxH / sh);
  const s = base * z;
  const dw = sw * s;
  const dh = sh * s;
  const left = dw >= boxW ? clamp(cx - fx * dw, boxW - dw, 0) : (boxW - dw) / 2;
  const top = dh >= boxH ? clamp(cy - fy * dh, boxH - dh, 0) : (boxH - dh) / 2;
  return {left, top, width: dw, height: dh};
};

const Source = ({item, box, muted, volumeFn}) => {
  const style = {position: 'absolute', ...box, maxWidth: 'none'};
  if (item.kind === 'video') {
    return (
      <OffthreadVideo
        src={staticFile(item.src)}
        startFrom={Math.round((item.from || 0) * fps)}
        muted={muted}
        volume={muted ? 0 : volumeFn}
        style={style}
      />
    );
  }
  return <Img src={staticFile(item.src)} style={style} />;
};

// transition offsets for the first/last moments of an item
const transition = (item, local) => {
  const dur = item.end - item.start;
  let dx = 0;
  let blur = 0;
  let zmul = 1;
  const dir = item.transDir || 1;
  if (item.transIn === 'whip' && local < 0.2) {
    const k = easeOut(local / 0.2);
    dx += dir * (1 - k) * 640;
    blur += (1 - k) * 26;
  }
  if (item.transIn === 'zoom' && local < 0.32) {
    zmul *= 1 + 0.22 * (1 - easeOut(local / 0.32));
    blur += (1 - easeOut(local / 0.2)) * 10;
  }
  const rem = dur - local;
  if (item.transOut === 'whip' && rem < 0.13) {
    const k = clamp(1 - rem / 0.13);
    dx -= (item.transOutDir || 1) * k * k * 640;
    blur += k * 26;
  }
  return {dx, blur, zmul};
};

const MediaItem = ({item}) => {
  const frame = useCurrentFrame(); // local to the Sequence
  const local = frame / fps;
  const volumeFn = (f) => keyframes(f / fps, item.volume, 1);
  const hasAudio = item.kind === 'video' && item.volume && item.volume.some((k) => k[1] > 0);
  const {z, fx, fy} = shotAt(item, local);
  const tr = transition(item, local);
  const sw = item.srcW || 1080;
  const sh = item.srcH || 1920;
  const fadeIn = item.fadeIn ?? 0;
  const op = fadeIn > 0 ? clamp(local / fadeIn) : 1;
  const motion = {transform: `translateX(${tr.dx}px)`, filter: tr.blur > 0.5 ? `blur(${tr.blur.toFixed(1)}px)` : undefined};

  if (item.fit === 'framed') {
    const fr = item.frameBox; // {w, h, cx, cy, tilt, shape}
    const bgBox = place(sw, sh, W, H, 1.15 + 0.05 * clamp(local / 6), fx, fy);
    const inner = place(sw, sh, fr.w, fr.h, z * tr.zmul, fx, fy);
    const pop = easeOut(clamp(local / 0.35));
    const sc = lerp(0.9, 1, pop) * (1 + 0.025 * clamp(local / Math.max(1, item.end - item.start)));
    return (
      <AbsoluteFill style={{opacity: op}}>
        <AbsoluteFill style={{filter: 'blur(36px) brightness(0.42) saturate(1.15)', transform: 'scale(1.1)'}}>
          <Source item={item} box={bgBox} muted volumeFn={() => 0} />
        </AbsoluteFill>
        <AbsoluteFill style={motion}>
          <div
            style={{
              position: 'absolute',
              left: fr.cx - fr.w / 2,
              top: fr.cy - fr.h / 2,
              width: fr.w,
              height: fr.h,
              transform: `rotate(${fr.tilt || 0}deg) scale(${sc})`,
            }}
          >
            <div
              style={{
                position: 'absolute',
                inset: 0,
                overflow: 'hidden',
                borderRadius: fr.shape === 'oval' ? '50%' : 6,
                boxShadow: '0 30px 90px rgba(0,0,0,0.7)',
              }}
            >
              <Source item={item} box={inner} muted={!hasAudio} volumeFn={volumeFn} />
            </div>
            <Frame w={fr.w} h={fr.h} t={local} at={0.05} shape={fr.shape} seed={Math.round(item.start * 10)} />
          </div>
        </AbsoluteFill>
      </AbsoluteFill>
    );
  }

  const box = place(sw, sh, W, H, z * tr.zmul, fx, fy);
  const needsBg = box.width < W - 1 || box.height < H - 1;
  return (
    <AbsoluteFill style={{opacity: op}}>
      {needsBg ? (
        <AbsoluteFill style={{filter: 'blur(40px) brightness(0.5)', transform: 'scale(1.12)'}}>
          <Source item={item} box={place(sw, sh, W, H, 1, fx, fy)} muted volumeFn={() => 0} />
        </AbsoluteFill>
      ) : null}
      <AbsoluteFill style={motion}>
        <Source item={item} box={box} muted={!hasAudio} volumeFn={volumeFn} />
      </AbsoluteFill>
    </AbsoluteFill>
  );
};

// dim + blur of the footage while a card, prompt or swap is up (footage keeps moving)
const dimAt = (spec, t) => {
  let d = 0;
  for (const x of spec.dims || []) {
    if (t < x.start || t > x.end) continue;
    const a = Math.min(clamp((t - x.start) / 0.3), clamp((x.end - t) / 0.3));
    d = Math.max(d, easeOut(a) * (x.amount ?? 0.6));
  }
  return d;
};

export const MediaTrack = ({spec, t}) => {
  const d = dimAt(spec, t);
  const filter = `contrast(1.1) saturate(1.07) brightness(${(0.98 - 0.55 * d).toFixed(3)})${d > 0.02 ? ` blur(${(10 * d).toFixed(1)}px)` : ''}`;
  return (
    <>
      <AbsoluteFill style={{filter}}>
        {spec.media.map((item, i) => {
          const from = Math.round(item.start * fps);
          const dur = Math.max(1, Math.round((item.end - item.start) * fps));
          return (
            <Sequence key={i} from={from} durationInFrames={dur} layout="none">
              <MediaItem item={item} />
            </Sequence>
          );
        })}
      </AbsoluteFill>
      {/* moody grade: vignette + legibility gradients behind the header and the caption zone */}
      <AbsoluteFill
        style={{
          background:
            'radial-gradient(ellipse 120% 85% at 50% 42%, rgba(0,0,0,0) 55%, rgba(0,0,0,0.5) 100%), ' +
            'linear-gradient(180deg, rgba(0,0,0,0.45) 0%, rgba(0,0,0,0) 22%, rgba(0,0,0,0) 52%, rgba(0,0,0,0.55) 72%, rgba(0,0,0,0.6) 100%)',
        }}
      />
      {(spec.flashes || []).map((f, i) => {
        const k = t < f.t ? clamp((t - (f.t - 0.05)) / 0.05) : clamp(1 - (t - f.t) / 0.28);
        if (k <= 0) return null;
        return <AbsoluteFill key={`fl${i}`} style={{background: `rgba(255,250,244,${(0.85 * k).toFixed(3)})`}} />;
      })}
    </>
  );
};
