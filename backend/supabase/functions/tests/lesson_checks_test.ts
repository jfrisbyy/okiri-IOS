// Lesson library (wave 2): the request contract and the rule checks every generated item must pass
// (gradable questions with accepted alternatives). Placeholder text only. Language-keyed tests run
// for French and the synthetic "xx".

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { isNativeLanguage, isTargetLanguage } from "../_shared/languages.ts";
import { comprehensionInNative, parseRequest, parseStarterPlan, sourceRef } from "../_shared/lesson_contract.ts";
import type { LibraryItem, LibraryQuestion } from "../_shared/lesson_contract.ts";
import { containsWholeWords, itemProblems, mergeAlternatives, questionProblems, readGenerated, spellingKey, wordCount } from "../_shared/lesson_checks.ts";
import { fixtureBytes, fixtureJson, IOS_FIXTURES_DIR } from "./support/fixtures.ts";
import { fixtureItem, fixtureItems, LESSON_NOW } from "./support/lesson_stub.ts";

const isTarget = (c: string) => isTargetLanguage(c) || c === "xx";
const LANGS = ["fr", "xx"];

function getBody(language: string, over: Record<string, unknown> = {}, needOver: Record<string, unknown> = {}) {
  return {
    v: 1, op: "get", requestId: "0c0c0c0c-0000-4000-8000-000000000001",
    need: { type: "micro_lesson", language, nativeLanguage: "en", level: "A2", conceptId: "passe-compose-avoir", ...needOver },
    learner: { coverageByBand: [0.98, 0.9, 0.7, 0.4, 0.2, 0.1, 0.05, 0.02], recurringErrors: ["negation"], interests: ["basketball"], seenItemIds: [] },
    ...over,
  };
}

Deno.test("the shared fixture is byte-identical in the iOS test target and every item in it passes the rule checks", () => {
  const backend = fixtureBytes("lessons/library_responses.json");
  const ios = fixtureBytes("lessons/library_responses.json", IOS_FIXTURES_DIR);
  assertEquals([...backend], [...ios]);
  const doc = fixtureJson("lessons/library_responses.json");
  assertEquals(doc.v, CONFIG.lessonLibrary.contractVersion);
  for (const item of fixtureItems()) assertEquals(itemProblems(item), [], `${item.type}/${item.language}`);
  assert(new Set(fixtureItems().map((i) => i.language)).size === 2, "both languages are covered");
});

Deno.test("a get request parses for every language; malformed needs and learner contexts are refused", () => {
  for (const language of LANGS) {
    const ok = parseRequest(getBody(language), isTarget, isNativeLanguage);
    assert(ok.ok, `${language}: ${!ok.ok ? ok.error : ""}`);
    if (ok.ok && ok.value.op === "get") {
      assertEquals(ok.value.need.language, language);
      assertEquals(ok.value.learner.coverageByBand.length, 8);
    }
    const bad: Array<[Record<string, unknown>, Record<string, unknown>]> = [
      [{ v: 2 }, {}],
      [{}, { type: "essay" }],
      [{}, { nativeLanguage: language }],
      [{}, { level: "D1" }],
      [{}, { conceptId: null }],
      [{}, { type: "comprehension_check" }],
      [{}, { type: "word_pack", conceptId: null, targets: ["<b>x</b>"] }],
      [{}, { type: "word_pack", conceptId: null, targets: [] }],
      [{}, { type: "scenario_pack", theme: null }],
      [{}, { source: { kind: "clip", videoId: "vid00000001", start: 0, end: 10 } }],
      [{ learner: { coverageByBand: [1, 1, 1, 1, 1, 1, 1, 1, 1] } }, {}],
      [{ learner: { coverageByBand: [1.2] } }, {}],
      [{ learner: { seenItemIds: ["not-a-uuid"] } }, {}],
      [{ learner: { recurringErrors: ["Free text error"] } }, {}],
    ];
    for (const [over, needOver] of bad) {
      const r = parseRequest(getBody(language, over, needOver), isTarget, isNativeLanguage);
      assert(!r.ok, `${language}: ${JSON.stringify({ over, needOver })} must be refused`);
    }
  }
  assert(!parseRequest(getBody("zz"), isTarget, isNativeLanguage).ok, "an unknown target language is refused");
});

Deno.test("targets are normalised and capped; a comprehension check keys its source by whole seconds", () => {
  const r = parseRequest(getBody("xx", {}, { type: "word_pack", conceptId: null, targets: ["Tgt-A", "tgt-a", "  tgt-b  "] }), isTarget, isNativeLanguage);
  assert(r.ok && r.value.op === "get");
  if (r.ok && r.value.op === "get") assertEquals(r.value.need.targets, ["tgt-a", "tgt-b"]);
  const c = parseRequest(
    getBody("fr", {}, { type: "comprehension_check", conceptId: null, source: { kind: "clip", videoId: "vid00000001", start: 30.4, end: 89.2 } }),
    isTarget, isNativeLanguage,
  );
  assert(c.ok && c.value.op === "get" && c.value.need.source !== null);
  if (c.ok && c.value.op === "get" && c.value.need.source) assertEquals(sourceRef(c.value.need.source), "clip:vid00000001:30-90");
  const tooLong = parseRequest(
    getBody("fr", {}, { type: "comprehension_check", conceptId: null, source: { kind: "clip", videoId: "vid00000001", start: 0, end: 4000 } }),
    isTarget, isNativeLanguage,
  );
  assert(!tooLong.ok);
});

Deno.test("an outcome request parses and refuses counts that do not add up", () => {
  const base = { v: 1, op: "outcome", itemId: "6f1c2d3e-0000-4000-8000-000000000001" };
  assert(parseRequest({ ...base, outcome: { completed: true, answered: 4, correct: 3, closeEnough: 1 } }, isTarget, isNativeLanguage).ok);
  assert(!parseRequest({ ...base, outcome: { completed: true, answered: 2, correct: 2, closeEnough: 1 } }, isTarget, isNativeLanguage).ok);
  assert(!parseRequest({ ...base, outcome: { completed: "yes", answered: 2, correct: 1 } }, isTarget, isNativeLanguage).ok);
});

Deno.test("comprehension questions are in the learner's language below B1 and in the target language from it", () => {
  assert(comprehensionInNative("A1") && comprehensionInNative("A2"));
  assert(!comprehensionInNative("B1") && !comprehensionInNative("C2"));
});

Deno.test("the starter plan needs a target language and slug concepts with levels", () => {
  for (const language of LANGS) {
    assert(parseStarterPlan({ language, concepts: [{ id: "negation", level: "A1" }] }, isTarget, isNativeLanguage).ok);
    assert(!parseStarterPlan({ language, concepts: [] }, isTarget, isNativeLanguage).ok);
    assert(!parseStarterPlan({ language, concepts: [{ id: "Bad Id", level: "A1" }] }, isTarget, isNativeLanguage).ok);
    assert(!parseStarterPlan({ language, concepts: [{ id: "negation", level: "A1" }], types: ["comprehension_check"] }, isTarget, isNativeLanguage).ok);
  }
});

// ---------------------------------------------------------------------------
// Rule checks

function micro(): LibraryItem {
  return fixtureItem("micro_lesson");
}

function withQuestion(item: LibraryItem, id: string, change: Partial<LibraryQuestion>): LibraryItem {
  return { ...item, questions: item.questions.map((q) => (q.id === id ? { ...q, ...change } : q)) };
}

Deno.test("multiple choice is gradable only with 3–4 distinct options and one key", () => {
  const m = micro();
  const cases: Array<[Partial<LibraryQuestion>, string]> = [
    [{ options: ["meaning-1", "meaning-2"] }, "q1:mc_option_count"],
    [{ options: ["meaning-1", "Meaning-1", "meaning-3"] }, "q1:mc_duplicate_options"],
    [{ correctIndex: 3 }, "q1:mc_no_key"],
    [{ correctIndex: null }, "q1:mc_no_key"],
    [{ answer: "stray" }, "q1:mc_stray_fields"],
    [{ prompt: "See https://example.com" }, "q1.prompt:markup"],
  ];
  for (const [change, code] of cases) assert(itemProblems(withQuestion(m, "q1", change)).includes(code), code);
});

Deno.test("true/false needs a statement and a truth value", () => {
  const m = micro();
  assert(itemProblems(withQuestion(m, "q2", { statement: null })).includes("q2.statement:missing"));
  assert(itemProblems(withQuestion(m, "q2", { correct: null })).includes("q2:tf_no_key"));
});

Deno.test("a fill-blank has one blank, an answer the sentence does not print, alternatives that fit the hole and close-enough forms that contain the answer", () => {
  const m = micro();
  const cases: Array<[Partial<LibraryQuestion>, string]> = [
    [{ prompt: "tgt-s1 tgt-s2 tgt-s3." }, "q3:fill_blank_count"],
    [{ prompt: "_____ tgt-s1 _____." }, "q3:fill_blank_count"],
    [{ prompt: "tgt-vb _____ tgt-s3." }, "q3:fill_blank_answer_printed"],
    [{ answer: null }, "q3:typed_no_answer"],
    [{ answer: "w1 w2 w3 w4 w5 w6 w7" }, "q3:typed_answer_too_long"],
    [{ accepted: ["tgt-x tgt-y"] }, "q3:accepted_does_not_fit_blank"],
    [{ accepted: ["tgt-vb"] }, "q3:accepted_duplicate"],
    [{ closeEnough: ["tgt-other"] }, "q3:close_enough_not_containing_answer"],
    [{ hint: "It is tgt-vb here." }, "q3:hint_reveals_answer"],
    [{ promptLanguage: "native" }, "q3:fill_blank_prompt_language"],
  ];
  for (const [change, code] of cases) assert(itemProblems(withQuestion(m, "q3", change)).includes(code), code);
  // An accent-only variant is an accent slip, never a second answer.
  const accented = withQuestion(m, "q4", { answer: "tgt-wé", accepted: ["tgt-we"] });
  assert(itemProblems(accented).includes("q4:accepted_accent_variant"));
});

Deno.test("a translation states the native text and never prints the answer in it", () => {
  const m = micro();
  assert(itemProblems(withQuestion(m, "q4", { statement: null })).includes("q4.statement:missing"));
  assert(itemProblems(withQuestion(m, "q4", { statement: "meaning tgt-w4" })).includes("q4:translate_answer_printed"));
  assert(itemProblems(withQuestion(m, "q4", { prompt: "Translate _____" })).includes("q4:translate_has_blank"));
});

Deno.test("a micro lesson opens on a tap item, ends on typed recall and never prints an answer in its example", () => {
  const m = micro();
  const flipped = { ...m, questions: [...m.questions].reverse() };
  const problems = itemProblems(flipped);
  assert(problems.includes("questions:must_open_on_tap") && problems.includes("questions:must_end_on_typed_recall"));
  assert(itemProblems({ ...m, intro: null }).includes("intro:missing"));
  assert(itemProblems({ ...m, intro: { ...m.intro!, example: "tgt-w4 tgt-ex." } }).includes("q4:answer_in_intro_example"));
  assert(itemProblems({ ...m, questions: m.questions.slice(0, 2) }).includes("questions:count"));
  assert(itemProblems({ ...m, questions: m.questions.filter((q) => q.kind !== "fill_blank" && q.kind !== "translate").concat(m.questions[0]) })
    .includes("questions:typed_count"));
});

Deno.test("a pack's drill uses only the pack's own entries, and entries are distinct", () => {
  const p = fixtureItem("word_pack");
  assert(itemProblems(withQuestion(p, "q1", { targets: ["tgt-zzz"] })).includes("q1:drill_target_not_in_pack"));
  assert(itemProblems(withQuestion(p, "q1", { targets: [] })).includes("q1:drill_without_target"));
  assert(itemProblems({ ...p, entries: [...p.entries, p.entries[0]] }).some((x) => x.endsWith(":duplicate")));
  assert(itemProblems({ ...p, entries: p.entries.slice(0, 2) }).includes("entries:count"));
});

Deno.test("a comprehension check asks only tap questions, gist first, in the language its level calls for", () => {
  for (const language of LANGS) {
    const c = fixtureItem("comprehension_check", language);
    assertEquals(itemProblems(c), []);
    assert(itemProblems({ ...c, questions: [...c.questions].reverse() }).includes("questions:comprehension_gist_first"));
    const typed = withQuestion(c, "q2", { kind: "translate", statement: "x", answer: "tgt-a", evidence: "recall", correct: null });
    assert(itemProblems(typed).includes("questions:comprehension_tap_only"));
    const other = c.level === "A2" ? "target" : "native";
    assert(itemProblems({ ...c, questions: c.questions.map((q) => ({ ...q, promptLanguage: other as "native" | "target" })) })
      .includes("questions:comprehension_prompt_language"));
    assert(itemProblems({ ...c, source: null }).includes("source:missing"));
  }
});

Deno.test("normalisation helpers fold quotes, accents and separators the way the app's grader does", () => {
  assertEquals(spellingKey("Tgt-Vé’y!"), spellingKey("tgt ve'y"));
  assertEquals(wordCount("l'tgt tgt"), 3);
  assert(containsWholeWords("tgt-a tgt-b.", "tgt-b"));
  assert(!containsWholeWords("tgt-bb", "tgt-b"));
});

Deno.test("a model reply is read with the server's own ids, keys, prompt languages and evidence; the model cannot set them", () => {
  for (const language of LANGS) {
    const m = micro();
    const reply = JSON.parse(JSON.stringify({ ...m, id: "evil", level: "C2", questions: m.questions.map((q) => ({ ...q, id: "x", evidence: "recall", promptLanguage: "target" })) }));
    const need = { type: "micro_lesson" as const, language, nativeLanguage: "en", level: "A2" as const, conceptId: "passe-compose-avoir", targets: [], theme: null, source: null };
    const item = readGenerated(reply, { id: "6f1c2d3e-0000-4000-8000-0000000000aa", need, nativeLanguage: "en", source: null, personal: false, now: LESSON_NOW })!;
    assertEquals(item.id, "6f1c2d3e-0000-4000-8000-0000000000aa");
    assertEquals(item.language, language);
    assertEquals(item.level, "A2");
    assertEquals(item.questions.map((q) => q.id), ["q1", "q2", "q3", "q4"]);
    assertEquals(item.questions.map((q) => q.evidence), ["recognition", "recognition", "recall", "recall"]);
    assertEquals(item.questions.map((q) => q.promptLanguage), ["native", "native", "target", "native"]);
    assertEquals(itemProblems(item), []);
    assertEquals(readGenerated({ title: "t" }, { id: "x", need, nativeLanguage: "en", source: null, personal: false, now: LESSON_NOW }), null);
  }
});

Deno.test("alternatives the judge adds are kept only when they pass the same rules", () => {
  const m = micro();
  const merged = mergeAlternatives(m, { q3: ["tgt-vc", "tgt-x tgt-y"], q4: ["tgt-w4c"], q1: ["ignored"] });
  assertEquals(merged.questions.find((q) => q.id === "q3")!.accepted, ["tgt-vc"], "a two-word form cannot fill a one-word blank");
  assertEquals(merged.questions.find((q) => q.id === "q4")!.accepted, ["tgt-w4b", "tgt-w4c"]);
  assertEquals(merged.questions.find((q) => q.id === "q1")!.accepted, []);
  assertEquals(itemProblems(merged), []);
  assertEquals(questionProblems(merged.questions[0]), []);
});
