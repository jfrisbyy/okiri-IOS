import React, {useEffect, useState} from 'react';
import {AbsoluteFill, Audio, Sequence, continueRender, delayRender, staticFile, useCurrentFrame} from 'remotion';
import '@fontsource/inter/400.css';
import '@fontsource/inter/500.css';
import '@fontsource/inter/600.css';
import '@fontsource/inter/700.css';
import '@fontsource/inter/800.css';
import '@fontsource/inter/400-italic.css';
import '@fontsource/inter/500-italic.css';
import '@fontsource/inter/900.css';
import '@fontsource/caveat/700.css'; // handwriting for doodles (SIL OFL 1.1)
import {theme} from './theme.js';
import {MediaTrack} from './components/Media.jsx';
import {CaptionTrack} from './components/Captions.jsx';
import {CardTrack} from './components/Card.jsx';
import {Header, OverlayTrack} from './components/Overlays.jsx';
import {ChalkDefs} from './components/Doodle.jsx';

const fps = theme.fps;

// Template v2: one full-bleed template for every content type. The type only changes
// which beats, shots, cards, doodles and overlays the spec contains (engine/build_spec.py).
// Layers, bottom to top: footage (graded, cut, punched in) -> mid overlays (scribbles,
// swaps, prompts) -> captions (with the tap) -> glass cards -> header -> end card.
export const SocialVideo = ({spec}) => {
  const frame = useCurrentFrame();
  const t = frame / fps;
  const [handle] = useState(() => delayRender('fonts'));
  useEffect(() => {
    // load every face up front: a face first used mid-video would otherwise render in the fallback
    const faces = ['700 40px Caveat', '900 40px Inter', '800 40px Inter', '700 40px Inter', '600 40px Inter', '500 40px Inter'];
    Promise.all(faces.map((f) => document.fonts.load(f)))
      .then(() => document.fonts.ready)
      .then(() => continueRender(handle));
  }, [handle]);

  return (
    <AbsoluteFill style={{background: theme.color.bg, fontFamily: theme.font.family, overflow: 'hidden'}}>
      <ChalkDefs />
      <MediaTrack spec={spec} t={t} />
      <OverlayTrack spec={spec} t={t} layer="mid" />
      <CaptionTrack spec={spec} t={t} />
      <CardTrack spec={spec} t={t} />
      <Header spec={spec} t={t} />
      <OverlayTrack spec={spec} t={t} layer="top" />
      {(spec.audio || []).map((a, i) => (
        <Sequence key={`a${i}`} from={Math.round(a.start * fps)} durationInFrames={Math.max(1, Math.round((a.to - a.from) * fps))} layout="none">
          <Audio
            src={staticFile(a.src)}
            startFrom={Math.round(a.from * fps)}
            endAt={Math.round(a.to * fps)}
            volume={a.volume ?? 1}
          />
        </Sequence>
      ))}
    </AbsoluteFill>
  );
};
