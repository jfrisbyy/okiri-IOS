// Okiri social look. One place for every colour, size and safe margin so all six
// templates stay consistent. Change here, not in components.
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
    accentSoft: 'rgba(255,106,26,0.18)',
    text: '#FFFFFF',
    muted: '#B9B9C2',
    mutedInk: '#6B6B73',
  },
  font: {
    family: "'Inter', system-ui, sans-serif",
  },
  // TikTok / Reels / Shorts UI: top bar, right-hand action rail, bottom caption block.
  safe: {top: 220, bottom: 1490, left: 72, right: 1080 - 132},
  caption: {
    target: 60, // target-language line (px)
    english: 38, // English line
    voice: 46, // narrator subtitles
  },
};

export const contentWidth = theme.safe.right - theme.safe.left; // 876
export const contentCenterX = (theme.safe.left + theme.safe.right) / 2; // 510
