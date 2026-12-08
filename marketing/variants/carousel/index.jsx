import React from 'react';
import {Composition, registerRoot, staticFile} from 'remotion';
import '@fontsource/inter/500.css';
import '@fontsource/inter/600.css';
import '@fontsource/inter/700.css';
import '@fontsource/inter/800.css';
import '@fontsource/inter/900.css';
import '@fontsource/caveat/700.css'; // handwriting (SIL OFL 1.1)
import {Slide} from './Slide.jsx';

// Remotion entry for carousel stills: one composition whose size comes from the deck.
const Still = ({deck, index}) => {
  const bg = deck.slides[index]?.bg?.src;
  return <Slide deck={deck} index={index} bgUrl={bg ? staticFile(bg) : null} />;
};

const emptyDeck = {size: [1080, 1350], langLabel: '', slides: [{role: 'hook', elements: []}]};

const Root = () => (
  <Composition
    id="CarouselSlide"
    component={Still}
    width={1080}
    height={1350}
    fps={30}
    durationInFrames={1}
    defaultProps={{deck: emptyDeck, index: 0}}
    calculateMetadata={({props}) => ({width: props.deck.size[0], height: props.deck.size[1]})}
  />
);

registerRoot(Root);
