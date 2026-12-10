import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { blockingProblems, checkRewrite, longestCopiedRun, namesOutlet, simplifiedNote, stripCopiedQuotes, targetWordsIn, trigramShare, validateRewritePayload } from "../_shared/rewrite_checks.ts";
import { SOURCE_BODY, SOURCE_PARAGRAPHS } from "./originals_fixtures.ts";

Deno.test("overlap metrics: verbatim copy is 1.0 share; unrelated French is 0", () => {
  assertEquals(trigramShare(SOURCE_PARAGRAPHS[0], SOURCE_BODY), 1);
  assertEquals(longestCopiedRun(SOURCE_PARAGRAPHS[0], SOURCE_BODY), SOURCE_PARAGRAPHS[0].split(" ").length);
  assertEquals(trigramShare("Le conseil de la ville a décidé de refaire le marché.", SOURCE_BODY), 0);
  assertEquals(trigramShare("", SOURCE_BODY), 0);
});

Deno.test("accents and case do not hide a copy", () => {
  assert(trigramShare("THE CITY COUNCIL OF PORT ALDER VOTED", SOURCE_BODY) > 0.9);
  assert(trigramShare("Le Conseil de la Cité", "le conseil de la cite") > 0.9);
});

Deno.test("a near-verbatim rewrite fails at every level, and C1/C2 limits are tighter", () => {
  const copy = { headline: "Port Alder votes to rebuild", paragraphs: SOURCE_PARAGRAPHS.slice(0, 3) };
  for (const level of ["A1", "B2", "C1", "C2"] as const) {
    const r = checkRewrite(copy, SOURCE_BODY, level);
    assert(!r.ok, level);
    assert(blockingProblems(r.problems).includes("too_close_to_source"), level);
  }
  // 7 copied words inside a long, otherwise fresh text: share ≈ 0.08 and a 7-word run pass below C1 (limits 0.10 / 8), fail at C1 (0.06 / 6).
  const fresh = Array.from({ length: 5 }, (_, i) => `Phrase numéro ${i} parle de choses très différentes, avec des mots nouveaux et sans lien.`).join(" ");
  const run = { headline: "Un port", paragraphs: [`The city council of Port Alder voted hier soir. ${fresh}`] };
  assert(checkRewrite(run, SOURCE_BODY, "B1").ok, JSON.stringify(checkRewrite(run, SOURCE_BODY, "B1")));
  const c1 = checkRewrite(run, SOURCE_BODY, "C1");
  assert(c1.problems.includes("copied_run"));
});

Deno.test("a good French rewrite passes; labels, links and length are caught", () => {
  const good = { headline: "Le port retrouve son marché", paragraphs: ["Les élus ont décidé de refaire le vieux marché. Les pêcheurs étaient contents."] };
  assert(checkRewrite(good, SOURCE_BODY, "B1").ok);
  assert(checkRewrite({ ...good, paragraphs: ["Okiri summary: les élus décident."] }, SOURCE_BODY, "B1").problems.includes("label_in_text"));
  assert(checkRewrite({ ...good, paragraphs: ["Voir https://harbourtimes.example.test/a1 pour plus."] }, SOURCE_BODY, "B1").problems.includes("link_in_text"));
  assert(checkRewrite({ ...good, paragraphs: ["Texte. source: CNN"] }, SOURCE_BODY, "B1").problems.includes("label_in_text"));
  assert(checkRewrite({ headline: "", paragraphs: [] }, SOURCE_BODY, "B1").problems.includes("empty"));
  const long = { headline: "Titre", paragraphs: [Array.from({ length: 140 }, (_, i) => `mot${i}`).join(" ")] };
  assert(checkRewrite(long, SOURCE_BODY, "B1").problems.includes("too_long_for_source"));
  assert(checkRewrite({ headline: Array.from({ length: 30 }, () => "mot").join(" "), paragraphs: good.paragraphs }, SOURCE_BODY, "B1").problems.includes("headline_too_long"));
});

Deno.test("soft problems do not block", () => {
  assertEquals(blockingProblems(["sentence_too_long", "headline_too_long"]), []);
  assertEquals(blockingProblems(["sentence_too_long", "copied_run"]), ["copied_run"]);
});

Deno.test("quotes copied from the source are removed; invented quotes keep their words", () => {
  const withCopied = `Le maire a dit « the city council of Port Alder voted on Tuesday » hier. Fin.`;
  assertEquals(stripCopiedQuotes(withCopied, SOURCE_BODY), "Le maire a dit hier. Fin.");
  assertEquals(stripCopiedQuotes(`Il a dit "bonjour tout le monde" ce matin.`, SOURCE_BODY), "Il a dit bonjour tout le monde ce matin.");
  assertEquals(stripCopiedQuotes('Elle a dit "oui".', SOURCE_BODY), "Elle a dit oui.");
});

Deno.test("payload validation and target-word detection", () => {
  assertEquals(validateRewritePayload(null), null);
  assertEquals(validateRewritePayload({ headline: "", paragraphs: ["x"] }), null);
  assertEquals(validateRewritePayload({ headline: "H", paragraphs: [] }), null);
  assertEquals(validateRewritePayload({ headline: "H", paragraphs: ["a", 3, " b "] })?.paragraphs, ["a", "b"]);
  assertEquals(targetWordsIn(["Le Marché est grand."], ["marché", "conseil"]), ["marché"]);
  assertEquals(targetWordsIn(["Le marche est grand."], ["marché"]), ["marché"]); // accent-folded
});

Deno.test("the 'simplified for your level' note appears at A1–B1 only", () => {
  for (const l of ["A1", "A2", "B1"] as const) assertEquals(simplifiedNote(l)[0].code, "simplified_for_level");
  for (const l of ["B2", "C1", "C2"] as const) assertEquals(simplifiedNote(l), []);
});

Deno.test("outlet names that are everyday phrases: common uses pass, real mentions are caught (audit D3)", () => {
  // Common words, not the outlet.
  assert(!namesOutlet("Tout le monde parle de ce match.", "Le Monde"));
  assert(!namesOutlet("L'équipe a gagné hier soir.", "L'Équipe"));
  assert(!namesOutlet("Le point important est simple.", "Le Point"));
  assert(!namesOutlet("Il a attendu 20 minutes.", "20 Minutes"));
  assert(!namesOutlet("Le pays fête sa libération.", "Libération"));
  assert(!namesOutlet("Libération ! Le pays fête.", "Libération"), "a sentence-initial capital the sentence explains");
  assert(!namesOutlet("C'est important pour le monde.", "Le Monde"));
  // Real mentions: the outlet's casing, an attribution, or the typographic apostrophe on either side.
  assert(namesOutlet("Selon Le Monde, le match est fini.", "Le Monde"));
  assert(namesOutlet("Le Monde rapporte que le match est fini.", "Le Monde"), "an inner capital a sentence start does not explain");
  assert(namesOutlet("L’Équipe rapporte que le match est fini.", "L'Équipe"));
  assert(namesOutlet("Selon L'Équipe, c'est fini.", "L’Équipe"));
  assert(namesOutlet("Le match, dit Libération, est fini.", "Libération"));
  assert(namesOutlet("d'après libération, c'est fini.", "Libération"), "an attribution in lower case");
  assert(namesOutlet("Le site 20 Minutes l'annonce.", "20 Minutes"));
  assert(namesOutlet("harbour times dit", "Harbour Times"), "a multi-word name with no short word or number: any casing");
  // The checker reports it.
  const check = (text: string) => checkRewrite({ headline: "Le match", paragraphs: [text] }, SOURCE_BODY, "A2", "Le Monde").problems;
  assert(!check("Tout le monde parle de ce match.").includes("names_outlet"));
  assert(check("Selon Le Monde, le match est fini.").includes("names_outlet"));
});
