const F = new URL("../../../supabase/functions", import.meta.url).pathname;
const { CONFIG } = await import(`${F}/_shared/config.ts`);
const L = await import(`${F}/_shared/lemmatise.ts`);
const { InMemoryLexicon, normaliseForm } = await import(`${F}/_shared/lexicon.ts`);
const { fr } = await import(`${F}/_shared/lang/fr.ts`);
const D = await import(`${F}/_shared/difficulty.ts`);
const API = await import(`${F}/_shared/lexicon_api.ts`);

// Lexicon rows as build_frequency_resource.py's norm() writes them (œ folded to "oe").
let id = 1;
const row = (form: string, band: number, pos = "NOUN", share = 1) => ({ form, lemma_id: id++, share, pos, band, syllables: 1 });
const lex = new InMemoryLexicon([
  row("mon", 1, "DET"), row("coeur", 2), row("bat", 2, "VERB"), row("soeur", 2), row("l'", 1, "DET"), row("homme", 1),
  row("d'", 1, "ADP"), row("accord", 2), row("d'accord", 1, "ADV"), row("aujourd'hui", 1, "ADV"), row("est", 1, "AUX"),
  row("c'", 1, "PRON"), row("c'est-à-dire", 2, "ADV"), row("à", 1, "ADP"), row("dire", 1, "VERB"),
]);
const prof = (t: string[]) => L.lexicalProfile(t, lex, { plugin: fr, cfg: CONFIG.lexicon, spanSeconds: null });

console.log("normaliseForm('cœur') =", normaliseForm("cœur"));
const p1 = prof(["Mon cœur bat pour ma sœur."]);
console.log("P1 'Mon cœur bat…' stats:", JSON.stringify(p1.stats), "forms:", JSON.stringify(p1.forms));
console.log("P1 lexicon fn answer for cœur:", JSON.stringify(API.answerForms(["cœur", "coeur", "Cœur"], lex, fr, CONFIG.lexicon)));

const p2 = prof(["D'accord, c'est-à-dire aujourd’hui."]);
console.log("P2 elided compounds forms:", JSON.stringify(p2.forms), JSON.stringify(p2.stats));
console.log("P2 answerForms:", JSON.stringify(API.answerForms(["d'accord", "c'est-à-dire"], lex, fr, CONFIG.lexicon)));

// Hyphen variants: non-breaking hyphen U+2011 and en dash
const p3 = prof(["c’est‑à‑dire"]);
console.log("P3 U+2011 hyphen tokens:", JSON.stringify(L.textTokens(["est‑à‑dire"], fr.lexical).map((t: { form: string }) => t.form)), JSON.stringify(p3.stats));

// Legacy difficulty tokens with elision: frequency-list path
console.log("P4 difficulty.tokens:", JSON.stringify(D.tokens("L’homme qu'il a vu, c'est 2024 !")));
const ranks = new Map([["le", 1], ["l'", 2], ["homme", 50], ["que", 5], ["qu'", 6], ["il", 3], ["a", 4], ["vu", 80], ["ce", 7], ["c'", 8], ["est", 9]]);
const words = "L'homme qu'il a vu c'est bien";
const segs = Array.from({ length: 10 }, (_, i) => ({ start: i * 3, duration: 3, text: `${words}.` }));
const est = D.estimateDifficulty(segs, (w: string) => ranks.get(w), CONFIG.difficulty);
console.log("P4 rareShare (frequency list, all common words) =", est.rareShare?.toFixed(3), "band", est.band);

// Name detection: a capitalised common word after a line break with no punctuation, and "M." abbreviation
const p5 = L.resolveTokens(L.textTokens(["Bonjour M. Homme est là"], fr.lexical), lex, fr.lexical, CONFIG.lexicon);
console.log("P5:", JSON.stringify(p5.map((t: { form: string; kind: string }) => `${t.form}:${t.kind}`)));
