// Okiri social look, template v2 (full-bleed). One place for every colour, size,
// font and safe margin, so all six types stay consistent. Change here, not in components.
export const theme = {
  width: 1080,
  height: 1920,
  fps: 30,
  color: {
    bg: '#0D0D0F',
    surface: '#18181C',
    ink: '#141416',
    paper: '#F7F3EE',
    accent: '#FF6A1A',
    accentLight: '#FF8A4A',
    accentSoft: 'rgba(255,106,26,0.18)',
    text: '#FFFFFF',
    muted: '#C9C9D1',
    mutedInk: '#6B6B73',
    chalk: '#F4F1EA', // doodles: off-white chalk; the key item is drawn in accent
    glass: 'rgba(16,16,20,0.58)',
    glassEdge: 'rgba(255,255,255,0.16)',
  },
  font: {
    family: "'Inter', system-ui, sans-serif",
    hand: "'Caveat', 'Inter', cursive", // OFL 1.1, via @fontsource/caveat
  },
  // TikTok / Reels / Shorts UI. Nothing we write (text, cards, doodles, chips) goes
  // outside these lines; footage alone runs edge to edge underneath.
  //   top      status bar + "Following / For You" tabs
  //   bottom   username, post caption, sound ticker
  //   right    like / comment / share / avatar action column (its x edge)
  safe: {top: 220, bottom: 1490, left: 72, right: 948},
  // Vertical zones inside the safe area.
  zone: {
    headerTop: 232, // brand bug, title chip, source pill, credit (stacked, small)
    stageTop: 430, // cards, prompts, handwritten scribbles, framed photos
    stageBottom: 1130,
    captionBottom: 1468, // bottom edge of the caption block (FR + EN, or narrator line)
  },
  caption: {
    target: 74, // target-language line (px); auto-shrinks for long lines
    english: 40, // English line under it
    voice: 60, // narrator subtitles
  },
  motion: {
    shotMin: 1.5, // seconds between visual changes: cut, punch-in, transition
    shotTarget: 2.4,
    shotMax: 3.0,
    tightZoom: [1.18, 1.32], // punch-in range relative to full-bleed cover
  },
};

export const contentWidth = theme.safe.right - theme.safe.left; // 876
export const contentCenterX = (theme.safe.left + theme.safe.right) / 2; // 510
