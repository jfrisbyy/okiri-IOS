import React from 'react';
import {clamp, easeInOut, easeOut, lerp} from '../lib/anim.js';

// A fingertip touch: it arrives from the lower right slightly "above the glass"
// (bigger, soft shadow), presses onto the phrase (smaller, tight shadow), sends
// an accent ripple, then lifts away. Rendered inside the tapped phrase's span so
// it is always centred on the words it taps.
export const Finger = ({t, at}) => {
  const tin = at - 0.45;
  const tout = at + 0.75;
  if (t < tin || t > tout) return null;
  const approach = easeInOut(clamp((t - tin) / 0.45)); // 0 -> 1 arriving
  const press = t >= at ? clamp((t - at) / 0.09) : 0;
  const release = t >= at + 0.16 ? clamp((t - at - 0.16) / 0.2) : 0;
  const leave = t >= at + 0.38 ? easeOut(clamp((t - at - 0.38) / 0.37)) : 0;

  const dx = lerp(90, 0, approach) + lerp(0, 70, leave);
  const dy = lerp(140, 0, approach) + lerp(0, 110, leave);
  const hover = 1 - press + release; // 1 hovering, 0 pressed
  const scale = lerp(0.86, 1.12, clamp(hover)) * lerp(1, 1.08, leave);
  const op = Math.min(approach * 1.4, 1) * (1 - leave);
  const shadowBlur = lerp(8, 30, clamp(hover));
  const shadowY = lerp(3, 18, clamp(hover));

  const ripP = t >= at ? clamp((t - at) / 0.55) : 0;
  const rip = easeOut(ripP);
  return (
    <span style={{position: 'absolute', left: '50%', top: '55%', width: 0, height: 0, pointerEvents: 'none'}}>
      {t >= at ? (
        <span
          style={{
            position: 'absolute',
            left: -lerp(40, 130, rip),
            top: -lerp(40, 130, rip),
            width: lerp(80, 260, rip),
            height: lerp(80, 260, rip),
            borderRadius: '50%',
            border: `${lerp(8, 2, rip)}px solid rgba(255,106,26,${0.85 * (1 - ripP)})`,
          }}
        />
      ) : null}
      <span
        style={{
          position: 'absolute',
          left: -48 + dx,
          top: -48 + dy,
          width: 96,
          height: 96,
          borderRadius: '50%',
          opacity: op,
          transform: `scale(${scale})`,
          background:
            'radial-gradient(circle at 42% 38%, rgba(255,255,255,0.95) 0%, rgba(245,240,235,0.78) 45%, rgba(220,214,208,0.55) 100%)',
          border: '3px solid rgba(255,255,255,0.95)',
          boxShadow: `0 ${shadowY}px ${shadowBlur}px rgba(0,0,0,0.45), inset 0 -6px 14px rgba(0,0,0,0.12)`,
        }}
      />
    </span>
  );
};
