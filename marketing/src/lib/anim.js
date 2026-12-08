// Small deterministic animation helpers (time in seconds).
export const clamp = (v, a = 0, b = 1) => Math.min(b, Math.max(a, v));
export const lerp = (a, b, t) => a + (b - a) * t;
export const easeOut = (t) => 1 - Math.pow(1 - clamp(t), 3);
export const easeInOut = (t) => {
  t = clamp(t);
  return t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2;
};
// Overshooting ease for "pop" (card expand).
export const easeBack = (t) => {
  t = clamp(t);
  const c1 = 1.4;
  const c3 = c1 + 1;
  return 1 + c3 * Math.pow(t - 1, 3) + c1 * Math.pow(t - 1, 2);
};
// 0 -> 1 over [start, start+inDur], 1 -> 0 over [end-outDur, end].
export const window01 = (t, start, end, inDur = 0.25, outDur = 0.25) => {
  if (t < start || t > end) return 0;
  const a = inDur > 0 ? clamp((t - start) / inDur) : 1;
  const b = outDur > 0 ? clamp((end - t) / outDur) : 1;
  return Math.min(easeOut(a), easeOut(b));
};
export const active = (t, item) => t >= item.start && t < item.end;
// Piecewise-linear keyframes [[t, v], ...]
export const keyframes = (t, kf, dflt = 1) => {
  if (!kf || !kf.length) return dflt;
  if (t <= kf[0][0]) return kf[0][1];
  for (let i = 1; i < kf.length; i++) {
    if (t <= kf[i][0]) {
      const [t0, v0] = kf[i - 1];
      const [t1, v1] = kf[i];
      return lerp(v0, v1, (t - t0) / Math.max(1e-6, t1 - t0));
    }
  }
  return kf[kf.length - 1][1];
};
// Small deterministic PRNG (mulberry32), so a doodle wobbles the same way on every frame.
export const rng = (seed) => {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
};
export const hashStr = (s) => {
  let h = 2166136261;
  for (const c of String(s)) h = Math.imul(h ^ c.charCodeAt(0), 16777619);
  return h >>> 0;
};
// progress 0..1 of a draw-on that starts at `at` and lasts `dur`
export const drawP = (t, at, dur = 0.4) => easeOut(clamp((t - at) / dur));
