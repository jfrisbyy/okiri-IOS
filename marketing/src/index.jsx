import React from 'react';
import {Composition, registerRoot} from 'remotion';
import {SocialVideo} from './SocialVideo.jsx';
import {Series, SeriesCard} from './Series.jsx';
import {theme} from './theme.js';

const emptySpec = {duration: 3, media: [], audio: [], captions: [], voiceCaptions: [], cards: [], overlays: [], dims: [], langLabel: '', handle: ''};

const Root = () => (
  <>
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
  <Composition
    id="Series"
    component={Series}
    width={theme.width}
    height={theme.height}
    fps={theme.fps}
    durationInFrames={90}
    defaultProps={{spec: {...emptySpec, panels: [], chapters: []}}}
    calculateMetadata={({props}) => ({durationInFrames: Math.ceil(props.spec.duration * theme.fps)})}
  />
  <Composition id="SeriesCard" component={SeriesCard} width={theme.width} height={theme.height} fps={theme.fps} durationInFrames={1} defaultProps={{kind: 'next', text: ''}} />
  </>
);

registerRoot(Root);
