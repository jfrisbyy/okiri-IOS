// Lesson generation, prompt v2 (session 6, 9 December 2026): the reader's deterministic repairs,
// a replay of production's 8 December rejections (tests/fixtures/lessons/rejections_2026-12-08.json,
// generated text kept verbatim as evidence, never served), the refined intro-example rule, the
// concept briefs and the prompt's field contract. Placeholder text only in hand-made items.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { conceptBrief, hasConceptMap, mappedLanguages } from "../_shared/concept_briefs.ts";
import { isTargetLanguage } from "../_shared/languages.ts";
import type { LessonNeed, LibraryQuestion } from "../_shared/lesson_contract.ts";
import { BLANK_TOKEN } from "../_shared/lesson_contract.ts";
import {
  answerInContext, cleanAlternatives, drillTargets, fitQuestionsToShape, itemProblems, questionProblems, readGenerated,
} from "../_shared/lesson_checks.ts";
import { generationPrompt, lessonJudgePrompt } from "../_shared/lesson_prompts.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { fixtureItem, fixtureItems, generationReply, LESSON_NOW } from "./support/lesson_stub.ts";

function need(over: Partial<LessonNeed> = {}): LessonNeed {
  return { type: "micro_lesson", language: "fr", nativeLanguage: "en", level: "A1", conceptId: "definite-articles", targets: [], theme: null, source: null, ...over };
}

function read(reply: Record<string, unknown>, n: LessonNeed, native: string | null = n.nativeLanguage) {
  return readGenerated(reply, { id: "00000000-0000-4000-8000-000000000001", need: n, nativeLanguage: native, source: null, personal: false, now: LESSON_NOW });
}

function q(over: Partial<LibraryQuestion>): LibraryQuestion {
  return {
    id: "q1", kind: "mc", role: null, promptLanguage: "native", prompt: "p", statement: null, options: [], correctIndex: null, correct: null,
    answer: null, accepted: [], closeEnough: [], form: null, meaning: null, hint: null, explanation: null, conceptId: null, targets: [],
    evidence: "recognition", ...over,
  };
}

// ---------------------------------------------------------------------------
// The replay

Deno.test("replay: production's 8 December rejections pass the rule stage after the reader's repairs (was 0 of 21)", () => {
  const doc = fixtureJson("lessons/rejections_2026-12-08.json");
  const failing: string[] = [];
  let pass = 0;
  for (const row of doc.rows) {
    const n = need({ conceptId: row.conceptId, nativeLanguage: row.native });
    const item = read(row.reply, n);
    const problems = item ? itemProblems(item) : ["unreadable"];
    if (problems.length === 0) pass++;
    else failing.push(`${row.id}: ${problems.join(" ")}`);
    // None of the shapes that sank prompt version 1 survives the reader.
    for (const p of problems) {
      assert(!/:accepted_duplicate|:close_enough_duplicate|\.prompt:missing|\.statement:missing|:fill_blank_count|:hint_reveals_answer|:close_enough_not_containing_answer|:accepted_does_not_fit_blank/.test(p), `${row.id}: ${p}`);
    }
  }
  // Left failing for real: a 9-word translate answer (row 63), a one-question lesson (row 278) and
  // fill-blank answers that double the next word once filled (rows 245, 251).
  assertEquals(pass, doc.rows.length - 4, failing.join("\n"));
  assert(failing.some((f) => f.startsWith("245:") && f.includes("repeats_next_word")));
  assert(failing.some((f) => f.startsWith("251:") && f.includes("repeats_next_word")));
  assert(failing.some((f) => f.startsWith("63:") && f.includes("typed_answer_too_long")));
  assert(failing.some((f) => f.startsWith("278:") && f.includes("questions:count")));
});

Deno.test("replay: the repairs only move or drop what the model wrote; they never write text", () => {
  const doc = fixtureJson("lessons/rejections_2026-12-08.json");
  for (const row of doc.rows) {
    const item = read(row.reply, need({ conceptId: row.conceptId, nativeLanguage: row.native }));
    if (!item) continue;
    const written = new Set<string>();
    const walk = (v: unknown) => {
      if (typeof v === "string") written.add(v.trim());
      else if (Array.isArray(v)) v.forEach(walk);
      else if (v && typeof v === "object") Object.values(v).forEach(walk);
    };
    walk(row.reply);
    for (const question of item.questions) {
      for (const s of [question.prompt, question.statement, question.answer, question.hint, ...question.accepted, ...question.closeEnough, ...question.options]) {
        if (!s) continue;
        const loose = s.replaceAll(BLANK_TOKEN, "___");
        assert(written.has(s) || [...written].some((w) => w.replace(/_{3,}/g, "___") === loose), `${row.id}/${question.id}: "${s}" was not in the reply`);
      }
    }
  }
});

// ---------------------------------------------------------------------------
// Repairs, one by one

Deno.test("alternatives: the answer, repeats, accent slips, misfits and different words are dropped; real alternatives stay", () => {
  const c = cleanAlternatives("fill_blank", "Tgt", ["tgt", "Tgt.", "Tgt-b", "tgt-b", "tgt two", "Tǵt"], ["Tgt", "tgt-b", "Tgtx", "xx tgt", "other"]);
  assertEquals(c.accepted, ["Tgt-b"]);
  assertEquals(c.closeEnough, ["Tgtx", "xx tgt"]);
  const t = cleanAlternatives("translate", "tgt one", ["tgt one", "tgt one two"], []);
  assertEquals(t.accepted, ["tgt one two"], "a translate alternative may differ in length");
});

Deno.test("fields: a true/false claim or a translate text in `prompt` moves to `statement`; a loose blank becomes the blank token", () => {
  const item = read({
    title: "t", intro: { rule: "r", example: "ex one" },
    questions: [
      { kind: "tf", prompt: "claim", correct: true },
      { kind: "mc", prompt: "line", options: ["a", "b", "c"], correctIndex: 0 },
      { kind: "fill_blank", prompt: "ab ___ cd", answer: "tgt", accepted: ["tgt"], hint: "has tgt" },
      { kind: "translate", prompt: "native text", answer: "tgt two", accepted: ["tgt two"], closeEnough: ["tgt two"] },
    ],
  }, need())!;
  const [tf, , fb, tr] = item.questions;
  assertEquals([tf.prompt, tf.statement], ["", "claim"]);
  assertEquals(fb.prompt, `ab ${BLANK_TOKEN} cd`);
  assertEquals(fb.accepted, []);
  assertEquals(fb.hint, null, "a hint that prints the answer is dropped");
  assertEquals([tr.prompt, tr.statement, tr.accepted, tr.closeEnough], ["", "native text", [], []]);
  assertEquals(itemProblems(item), []);
});

Deno.test("shape: tap questions go first and typed last; surplus questions are dropped; ids follow the order", () => {
  const typed = (id: string) => q({ id, kind: "fill_blank", prompt: `a ${BLANK_TOKEN}`, answer: "x", evidence: "recall" });
  const tap = (id: string) => q({ id, kind: "mc" });
  const out = fitQuestionsToShape("micro_lesson", [typed("a"), tap("b"), typed("c"), typed("d"), tap("e"), tap("f")]);
  assertEquals(out.map((x) => x.kind), ["mc", "mc", "fill_blank", "fill_blank"]);
  assertEquals(out.map((x) => x.id), ["q1", "q2", "q3", "q4"]);
  // A comprehension check keeps its order (gist first) and is only cut.
  const cc = fitQuestionsToShape("comprehension_check", [tap("g"), tap("h"), tap("i"), tap("j")]);
  assertEquals(cc.length, CONFIG.lessonLibrary.shapes.comprehension_check.questions[1]);
});

Deno.test("packs: drill targets are the pack's entry forms, read off the question when the model named none", () => {
  const forms = new Set(["tgt-a", "tgt-b", "tgt c"]);
  assertEquals(drillTargets(q({ targets: ["tgt-a", "zzz"] }), forms), ["tgt-a"]);
  assertEquals(drillTargets(q({ form: "Tgt-B" }), forms), ["tgt-b"]);
  assertEquals(drillTargets(q({ kind: "mc", options: ["x", "tgt c"], correctIndex: 1 }), forms), ["tgt c"]);
  assertEquals(drillTargets(q({ kind: "fill_blank", prompt: `${BLANK_TOKEN} tgt-a yy`, answer: "zz", evidence: "recall" }), forms), ["tgt-a"]);
  assertEquals(drillTargets(q({ form: "nothing" }), forms), []);
});

Deno.test("the intro example rule counts a one-word answer only with the word beside its blank", () => {
  const fb = q({ kind: "fill_blank", prompt: `${BLANK_TOKEN} noun-a est ici.`, answer: "art", evidence: "recall" });
  assertEquals(answerInContext(fb), "art noun-a");
  assertEquals(answerInContext({ ...fb, prompt: `Voici ${BLANK_TOKEN}.` }), "Voici art");
  assertEquals(answerInContext({ ...fb, kind: "translate", prompt: "", statement: "s", answer: "art noun-b" }), "art noun-b");
  const lesson = fixtureItem("micro_lesson", "xx");
  const typed = lesson.questions.find((x) => x.kind === "fill_blank")!;
  // An example that shares only the lone answer word passes; one that prints the answer in context fails.
  typed.prompt = `${BLANK_TOKEN} noun-a xx.`;
  typed.answer = "art";
  lesson.intro = { ...lesson.intro!, example: "art noun-z xx." };
  assert(!itemProblems(lesson).some((p) => p.endsWith(":answer_in_intro_example")));
  lesson.intro = { ...lesson.intro!, example: "Yy art noun-a." };
  assert(itemProblems(lesson).some((p) => p.endsWith(":answer_in_intro_example")));
});

Deno.test("a multi-word fill-blank answer that repeats the word after the blank is refused; a one-word answer is not checked", () => {
  const fb = (prompt: string, answer: string) => questionProblems(q({ kind: "fill_blank", prompt, answer, evidence: "recall" }));
  assert(fb(`${BLANK_TOKEN} est yy.`, "c'est").includes("q1:fill_blank_answer_repeats_next_word"));
  assert(fb(`Xx ${BLANK_TOKEN} noun.`, "art noun").includes("q1:fill_blank_answer_repeats_next_word"));
  assert(!fb(`Xx ${BLANK_TOKEN} noun.`, "art").some((p) => p.endsWith("repeats_next_word")));
  assert(!fb(`${BLANK_TOKEN} pro verb.`, "pro").some((p) => p.endsWith("repeats_next_word")), "a reflexive pair stays legal");
});

Deno.test("a translate or true/false question may leave `prompt` empty (the app shows its own line); mc and fill-blank may not", () => {
  assertEquals(questionProblems(q({ kind: "tf", prompt: "", statement: "s", correct: true })), []);
  assertEquals(questionProblems(q({ kind: "translate", prompt: "", statement: "s", answer: "x", evidence: "recall" })), []);
  assert(questionProblems(q({ kind: "mc", prompt: "", options: ["a", "b", "c"], correctIndex: 0 })).includes("q1.prompt:missing"));
});

Deno.test("the fixture items still read back unchanged through the repairing reader", () => {
  for (const item of fixtureItems()) {
    const { type, language } = item;
    {
      const back = readGenerated(JSON.parse(generationReply(item)), {
        id: item.id, need: { type, language, nativeLanguage: item.nativeLanguage ?? "en", level: item.level, conceptId: item.conceptId, targets: item.targets, theme: item.theme, source: null },
        nativeLanguage: item.nativeLanguage, source: item.source, personal: item.personal, now: new Date(item.createdAt),
      })!;
      assertEquals(back.questions, item.questions, `${type}/${language}`);
      assertEquals(back.entries, item.entries, `${type}/${language}`);
    }
  }
});

// ---------------------------------------------------------------------------
// Concept briefs and the prompt contract

Deno.test("concept briefs: the French map is the app's taxonomy, and every config target with a course map resolves", () => {
  const fr = conceptBrief("fr", "definite-articles");
  assert(fr && fr.level === "A1" && fr.category === "grammar" && fr.description.length > 10);
  assert(conceptBrief("fr", "passe-compose-avoir"));
  assertEquals(conceptBrief("fr", "no-such-concept"), null);
  assert(mappedLanguages().length >= 40);
  // Config codes filed under another map code.
  assert(hasConceptMap("pt") && hasConceptMap("no"));
  for (const code of Object.keys(CONFIG.originalsLanguages.targets)) {
    if (hasConceptMap(code)) assert(isTargetLanguage(code));
  }
});

Deno.test("prompt v2 names every field per kind, the concept, and the alternative-form rules; examples are placeholders only", () => {
  for (const type of ["micro_lesson", "lesson_set", "word_pack", "phrase_pack", "scenario_pack", "comprehension_check"] as const) {
    const n = need({
      type, conceptId: type === "micro_lesson" || type === "lesson_set" || type === "phrase_pack" ? "definite-articles" : null,
      theme: type === "scenario_pack" ? "ordering-food" : null, targets: type === "word_pack" ? ["tgt-a", "tgt-b"] : [],
      source: type === "comprehension_check" ? { kind: "clip", videoId: "vid00000001", start: 0, end: 60 } : null,
    });
    const p = generationPrompt({ need: n, nativeLanguage: "es", recurringErrors: [], sourceText: type === "comprehension_check" ? "source" : null, attempt: 1, problems: [] });
    assert(p.system.includes('KIND "tf"') && p.system.includes('"statement" = the claim'), type);
    if (type !== "comprehension_check") {
      assert(p.system.includes("NEVER repeat \"answer\"") && p.system.includes(`exactly ${BLANK_TOKEN}`), type);
      assert(p.system.includes('KIND "translate"') && p.system.includes("Spanish INTO French"), type);
    } else {
      assert(!p.system.includes('KIND "fill_blank"'), "a comprehension check is told about tap kinds only");
    }
    if (n.conceptId) assert(p.system.includes("Definite articles") && p.system.includes("gender and number"), `${type}: the concept brief`);
    if (type === "word_pack") assert(p.system.includes('"form" written exactly as given here: tgt-a, tgt-b'));
    // Every example value is a <placeholder>, never target-language text.
    for (const m of p.system.matchAll(/"(prompt|statement|answer|hint|explanation|meaning|form)":"([^"]*)"/g)) {
      assert(m[2] === "" || (m[2].startsWith("<") && m[2].endsWith(">")), `${type}: example ${m[1]} = ${m[2]}`);
    }
  }
  const j = lessonJudgePrompt(fixtureItem("micro_lesson", "fr"), null);
  assert(j.system.includes("off_concept") && j.system.includes("wrong_language"));
  assert(CONFIG.lessonLibrary.judge.blockingIssues.includes("off_concept") && CONFIG.lessonLibrary.judge.blockingIssues.includes("wrong_language"));
  assertEquals(CONFIG.lessonLibrary.promptVersion, 2);
});
