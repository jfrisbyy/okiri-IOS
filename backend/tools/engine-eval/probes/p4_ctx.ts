const F = new URL("../../../supabase/functions", import.meta.url).pathname;
const { CONFIG } = await import(`${F}/_shared/config.ts`);
const L = await import(`${F}/_shared/lemmatise.ts`);
const { InMemoryLexicon } = await import(`${F}/_shared/lexicon.ts`);
const { fr } = await import(`${F}/_shared/lang/fr.ts`);
// lemma ids: 1 on(PRON) 2 le(DET) 3 le-pron(PRON) 4 faire(VERB) 5 fait(NOUN) 6 je 7 porter 8 porte(NOUN)
const lex = new InMemoryLexicon([
  { form: "on", lemma_id: 1, share: 1, pos: "PRON", band: 1, syllables: 1 },
  { form: "je", lemma_id: 6, share: 1, pos: "PRON", band: 1, syllables: 1 },
  { form: "le", lemma_id: 2, share: 0.8, pos: "DET", band: 1, syllables: 1 },
  { form: "le", lemma_id: 3, share: 0.2, pos: "PRON", band: 1, syllables: 1 },
  { form: "fait", lemma_id: 4, share: 0.9, pos: "VERB", band: 1, syllables: 1 },
  { form: "fait", lemma_id: 5, share: 0.1, pos: "NOUN", band: 2, syllables: 1 },
  { form: "porte", lemma_id: 7, share: 0.5, pos: "VERB", band: 1, syllables: 1 },
  { form: "porte", lemma_id: 8, share: 0.5, pos: "NOUN", band: 1, syllables: 1 },
]);
for (const s of ["On le fait.", "Je le porte."]) {
  const r = L.resolveTokens(L.textTokens([s], fr.lexical), lex, fr.lexical, CONFIG.lexicon);
  console.log(s, "=>", r.map((t: { form: string; reading?: { lemmaId: number; pos: string } }) => `${t.form}:${t.reading?.lemmaId}/${t.reading?.pos}`).join(" "));
}
