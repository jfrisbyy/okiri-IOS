import React from 'react';
import {Composition, registerRoot} from 'remotion';
import {SocialVideo} from './SocialVideo.jsx';
import {theme} from './theme.js';

const emptySpec = {duration: 3, layout: {mediaTop: 420, mediaHeight: 608, captionTop: 1074, cardTop: 430}, media: [], audio: [], captions: [], voiceCaptions: [], cards: [], overlays: [], dims: [], langLabel: 'FR', handle: '@okirifr'};

const Root = () => (
  <Composition
    id="Social"
    component={SocialVideo}
    width={theme.width}
    height={theme.height}
    fps={theme.fps}
    durationInFrames={90}
    defaultProps={{spec: emptySpec}}
    calculateMetadata={({props}) => ({durationInFrames: Math.ceil(props.spec.duration * theme.fps)})}
  />
);

registerRoot(Root);
