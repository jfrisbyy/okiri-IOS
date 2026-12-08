// Daily game scoring, shared by the browser and Node tests. Per grapheme, accent-insensitive,
// Wordle rules for repeated letters (a letter is "near" only as many times as it is left over).
export const graphemes = (s) => [...new Intl.Segmenter(undefined, { granularity: "grapheme" }).segment(String(s))].map((x) => x.segment);
export const fold = (s) => String(s).toLowerCase().normalize("NFD").replace(/\p{M}+/gu, "");

export function scoreGuess(guess, answer) {
  const g = graphemes(guess).map(fold), a = graphemes(answer).map(fold);
  const res = g.map((c, i) => (c === a[i] ? "hit" : null));
  const left = {};
  a.forEach((c, i) => { if (res[i] !== "hit") left[c] = (left[c] || 0) + 1; });
  return res.map((r, i) => r || (left[g[i]] > 0 ? (left[g[i]]--, "near") : "miss"));
}

/** The spoiler-free share text: colours only, never letters. */
export function shareText({ langName, number, guesses, answer, max, won }) {
  const sq = { hit: "🟧", near: "🟨", miss: "⬛" };
  const grid = guesses.map((g) => scoreGuess(g, answer).map((s) => sq[s]).join("")).join("\n");
  return `Okiri ${langName} #${number} ${won ? guesses.length : "X"}/${max}\n${grid}`;
}

export function nextStreak(state, day, won) {
  const prev = new Date(`${day}T00:00:00Z`);
  prev.setUTCDate(prev.getUTCDate() - 1);
  const streak = won ? (state.last === prev.toISOString().slice(0, 10) ? state.streak + 1 : 1) : 0;
  return { ...state, streak, best: Math.max(state.best ?? 0, streak), last: won ? day : state.last };
}
