import React, {useEffect, useState} from 'react';
import {AbsoluteFill, Audio, Sequence, continueRender, delayRender, staticFile, useCurrentFrame} from 'remotion';
import '@fontsource/inter/400.css';
import '@fontsource/inter/500.css';
import '@fontsource/inter/600.css';
import '@fontsource/inter/700.css';
import '@fontsource/inter/800.css';
import '@fontsource/inter/400-italic.css';
import '@fontsource/inter/500-italic.css';
import {theme} from './theme.js';
import {MediaCredits, MediaTrack} from './components/Media.jsx';
import {CaptionTrack} from './components/Captions.jsx';
import {CardTrack} from './components/Card.jsx';
import {BrandBug, OverlayTrack} from './components/Overlays.jsx';

const fps = theme.fps;

// One template for every content type. The type only changes which beats, cards
// and overlays the spec contains (see engine/build_spec.py).
export const SocialVideo = ({spec}) => {
  const frame = useCurrentFrame();
  const t = frame / fps;
  const [handle] = useState(() => delayRender('fonts'));
  useEffect(() => {
    document.fonts.ready.then(() => continueRender(handle));
  }, [handle]);

  return (
    <AbsoluteFill style={{background: theme.color.bg, fontFamily: theme.font.family, overflow: 'hidden'}}>
      <MediaTrack spec={spec} t={t} />
      <MediaCredits spec={spec} t={t} />
      <OverlayTrack spec={spec} t={t} layer="mid" />
      <CaptionTrack spec={spec} t={t} />
      <CardTrack spec={spec} t={t} />
      <BrandBug spec={spec} t={t} />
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
