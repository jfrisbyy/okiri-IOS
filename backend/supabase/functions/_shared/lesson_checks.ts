// lesson_checks.ts — rule checks every generated library item must pass before the judge sees
// it (pass-3 notes: "rule checks that every question is gradable, with accepted alternatives, so
// mastery proof stays trustworthy"), and the reader that turns a model's JSON into an item.
// Pure and language-agnostic: nothing here knows a language's words; the rules are about shape.
//
// A question is GRADABLE when the app can mark any answer right or wrong without a human:
//   • multiple choice: 3–4 distinct options, exactly one marked right, the right one not
//     repeated under another spelling;
//   • true/false: a statement and a truth value;
//   • fill-blank: a sentence with the blank exactly once, an answer of a few words that the
//     sentence does not already print, alternatives with the answer's shape (they must fit the
//     same hole), close-enough forms that CONTAIN the answer (the "typed the whole word into a
//     ___-y blank" case), and a hint that does not give the answer away;
//   • translate: native-language text to put into the target language and an answer.
// Item-level rules: the type's question, typed and entry counts; a micro lesson opens on a tap
// item and ends on a typed one (recognition AND recall, D6); a pack's drill only uses the
// pack's own entries; a comprehension check asks only tap questions, starts with the gist and
// is written in the learner's language below CONFIG.lessonLibrary.comprehensionTargetLanguageFrom.

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import {
  BLANK_TOKEN, comprehensionInNative, evidenceOf, isSlug, isTypedKind, normalizeTarget, QUESTION_KINDS, QUESTION_ROLES,
} from "./lesson_contract.ts";
import type {
  LessonIntro, LessonNeed, LibraryItem, LibraryItemType, LibraryQuestion, LibrarySource, PackEntry, QuestionKind, QuestionRole,
} from "./lesson_contract.ts";

type LibCfg = typeof CONFIG.lessonLibrary;

// ---------------------------------------------------------------------------
// Normalisation (mirrors the app's AnswerGrader.normalize / fold / spellingKey)

/** NFC, typographic quotes folded, whitespace collapsed, trailing sentence punctuation dropped, lower-cased. */
export function normalizeAnswer(s: string): string {
  return s.normalize("NFC")
    .replace(/[’‘`ʼ´‛]/g, "'")
    .replace(/[“”„«»]/g, '"')
    .replace(/\s+/g, " ")
    .trim()
    .replace(/[.!?…]+$/u, "")
    .trim()
    .toLowerCase();
}

/** Diacritics folded away. */
export function foldDiacritics(s: string): string {
  return s.normalize("NFD").replace(/\p{M}+/gu, "").normalize("NFC");
}

/** Letters and digits alone, accents folded: two forms with the same key are one spelling typed differently. */
export function spellingKey(s: string): string {
  return foldDiacritics(normalizeAnswer(s)).replace(/[^\p{L}\p{N}]+/gu, "");
}

/** Words of a form; an elision ("l'x") counts as two, as the app's AnswerGrader.words does. */
export function wordCount(s: string): number {
  return normalizeAnswer(s).split(/[\s']+/u).filter((w) => w.length > 0).length;
}

/** Whether `form` occurs in `text` as whole words (case- and accent-insensitive). */
export function containsWholeWords(text: string, form: string): boolean {
  const f = foldDiacritics(normalizeAnswer(form));
  if (!f) return false;
  const t = foldDiacritics(normalizeAnswer(text));
  let from = 0;
  while (true) {
    const at = t.indexOf(f, from);
    if (at < 0) return false;
    const before = at === 0 ? "" : t[at - 1];
    const after = at + f.length >= t.length ? "" : t[at + f.length];
    const isWord = (c: string) => c !== "" && /[\p{L}\p{N}]/u.test(c);
    if (!isWord(before) && !isWord(after)) return true;
    from = at + 1;
  }
}

function blankCount(s: string): number {
  return s.split(BLANK_TOKEN).length - 1;
}

const MARKUP = /<[^>]+>|https?:\/\/|www\./i;

function textProblems(path: string, value: string | null, max: number, required: boolean): string[] {
  if (value === null || value.trim() === "") return required ? [`${path}:missing`] : [];
  const out: string[] = [];
  if (value.length > max) out.push(`${path}:too_long`);
  if (MARKUP.test(value)) out.push(`${path}:markup`);
  return out;
}

// ---------------------------------------------------------------------------
// Question rules

export function questionProblems(q: LibraryQuestion, cfg: LibCfg = CONFIG.lessonLibrary): string[] {
  const p = q.id;
  const out: string[] = [];
  // The question line is required where the app shows it as the question: mc and fill-blank. A
  // translate prompt is never shown (the app prints its own instruction above the statement) and a
  // true/false prompt is a generic instruction the app supplies when it is empty.
  const promptRequired = q.kind === "mc" || q.kind === "fill_blank";
  out.push(...textProblems(`${p}.prompt`, q.prompt, cfg.maxPromptChars, promptRequired));
  out.push(...textProblems(`${p}.explanation`, q.explanation, cfg.maxExplanationChars, false));
  out.push(...textProblems(`${p}.hint`, q.hint, cfg.maxPromptChars, false));
  if (q.evidence !== evidenceOf(q.kind)) out.push(`${p}:evidence_mismatch`);
  switch (q.kind) {
    case "mc": {
      const [lo, hi] = cfg.mcOptions;
      if (q.options.length < lo || q.options.length > hi) out.push(`${p}:mc_option_count`);
      if (q.options.some((o) => o.trim() === "")) out.push(`${p}:mc_empty_option`);
      for (const [i, o] of q.options.entries()) out.push(...textProblems(`${p}.options[${i}]`, o, cfg.maxOptionChars, false));
      const keys = q.options.map(spellingKey);
      if (new Set(keys).size !== keys.length) out.push(`${p}:mc_duplicate_options`);
      if (q.correctIndex === null || !Number.isInteger(q.correctIndex) || q.correctIndex < 0 || q.correctIndex >= q.options.length) {
        out.push(`${p}:mc_no_key`);
      }
      if (q.answer !== null || q.accepted.length > 0 || q.closeEnough.length > 0 || q.correct !== null) out.push(`${p}:mc_stray_fields`);
      break;
    }
    case "tf": {
      out.push(...textProblems(`${p}.statement`, q.statement, cfg.maxPromptChars, true));
      if (typeof q.correct !== "boolean") out.push(`${p}:tf_no_key`);
      if (q.options.length > 0 || q.correctIndex !== null || q.answer !== null) out.push(`${p}:tf_stray_fields`);
      break;
    }
    case "fill_blank":
    case "translate": {
      const answer = q.answer?.trim() ?? "";
      if (!answer) {
        out.push(`${p}:typed_no_answer`);
        break;
      }
      if (wordCount(answer) > cfg.maxAnswerWords) out.push(`${p}:typed_answer_too_long`);
      if (MARKUP.test(answer)) out.push(`${p}.answer:markup`);
      if (q.options.length > 0 || q.correctIndex !== null || q.correct !== null) out.push(`${p}:typed_stray_fields`);
      if (q.accepted.length + q.closeEnough.length > cfg.maxAlternatives * 2) out.push(`${p}:too_many_alternatives`);
      const answerKey = spellingKey(answer);
      const seen = new Set([normalizeAnswer(answer)]);
      for (const alt of q.accepted) {
        const n = normalizeAnswer(alt);
        if (!n || seen.has(n)) out.push(`${p}:accepted_duplicate`);
        seen.add(n);
        // An accent-only variant is an accent slip (the app says so), never a second answer.
        if (n !== normalizeAnswer(answer) && foldDiacritics(n) === foldDiacritics(normalizeAnswer(answer))) out.push(`${p}:accepted_accent_variant`);
        if (q.kind === "fill_blank" && wordCount(alt) !== wordCount(answer)) out.push(`${p}:accepted_does_not_fit_blank`);
      }
      for (const close of q.closeEnough) {
        const n = normalizeAnswer(close);
        if (!n || seen.has(n)) out.push(`${p}:close_enough_duplicate`);
        seen.add(n);
        // Close enough means the answer is in there (typed the whole word, added the article):
        // never a different word the model happens to find acceptable.
        if (!spellingKey(close).includes(answerKey)) out.push(`${p}:close_enough_not_containing_answer`);
      }
      if (q.kind === "fill_blank") {
        if (blankCount(q.prompt) !== 1) out.push(`${p}:fill_blank_count`);
        const printed = q.prompt.split(BLANK_TOKEN).join(" ");
        if (containsWholeWords(printed, answer)) out.push(`${p}:fill_blank_answer_printed`);
        // "_____ est ..." answered "c'est", "j'ai _____ ami" answered "un ami": a multi-word answer whose
        // last word is the word right after the blank doubles it once filled (8 December replay).
        if (wordCount(answer) > 1) {
          const lastWord = normalizeAnswer(answer).split(/[\s']+/u).filter(Boolean).pop() ?? "";
          const after = q.prompt.split(BLANK_TOKEN)[1] ?? "";
          const nextWord = normalizeAnswer(after).split(/[\s']+/u).filter(Boolean)[0]?.replace(/[^\p{L}\p{N}-]+/gu, "") ?? "";
          if (lastWord && foldDiacritics(lastWord) === foldDiacritics(nextWord)) out.push(`${p}:fill_blank_answer_repeats_next_word`);
        }
        if (q.promptLanguage !== "target") out.push(`${p}:fill_blank_prompt_language`);
      } else {
        out.push(...textProblems(`${p}.statement`, q.statement, cfg.maxPromptChars, true));
        if (blankCount(q.prompt) > 0) out.push(`${p}:translate_has_blank`);
        if (q.statement && containsWholeWords(q.statement, answer)) out.push(`${p}:translate_answer_printed`);
      }
      if (q.hint && containsWholeWords(q.hint, answer)) out.push(`${p}:hint_reveals_answer`);
      break;
    }
  }
  if (q.conceptId !== null && !isSlug(q.conceptId)) out.push(`${p}:concept_id`);
  return out;
}

/**
 * What an intro example must not print for a typed question: a translate answer whole; a
 * fill-blank answer of two or more words whole; a one-word fill-blank answer together with the word
 * that follows the blank (or precedes it when the blank ends the sentence). Null for tap questions.
 */
export function answerInContext(q: LibraryQuestion): string | null {
  if (!isTypedKind(q.kind) || !q.answer) return null;
  if (q.kind === "translate" || wordCount(q.answer) > 1) return q.answer;
  const [before, after] = q.prompt.split(BLANK_TOKEN);
  if (after === undefined) return q.answer;
  const next = after.trim().split(/\s+/u)[0]?.replace(/^[^\p{L}\p{N}]+|[^\p{L}\p{N}'’-]+$/gu, "") ?? "";
  if (next) return `${q.answer} ${next}`;
  const prev = before.trim().split(/\s+/u).pop()?.replace(/^[^\p{L}\p{N}]+|[^\p{L}\p{N}'’-]+$/gu, "") ?? "";
  return prev ? `${prev} ${q.answer}` : q.answer;
}

// ---------------------------------------------------------------------------
// Item rules

function inRange(n: number, r: number[]): boolean {
  return n >= r[0] && n <= r[1];
}

export function itemProblems(item: LibraryItem, cfg: LibCfg = CONFIG.lessonLibrary): string[] {
  const out: string[] = [];
  const shape = cfg.shapes[item.type];
  if (!shape) return ["type:unknown"];
  out.push(...textProblems("title", item.title, cfg.maxTitleChars, true));
  const typed = item.questions.filter((q) => isTypedKind(q.kind)).length;
  if (!inRange(item.questions.length, shape.questions)) out.push("questions:count");
  if (!inRange(typed, shape.typed)) out.push("questions:typed_count");
  if (!inRange(item.entries.length, shape.entries)) out.push("entries:count");
  const ids = item.questions.map((q) => q.id);
  if (new Set(ids).size !== ids.length) out.push("questions:duplicate_ids");
  for (const q of item.questions) out.push(...questionProblems(q, cfg));
  if (item.nativeLanguage === null && item.questions.some((q) => q.promptLanguage === "native")) out.push("native:prompts_without_native_language");

  switch (item.type) {
    case "micro_lesson":
    case "lesson_set": {
      if (!item.intro) {
        out.push("intro:missing");
      } else {
        out.push(...textProblems("intro.rule", item.intro.rule, cfg.maxExplanationChars, true));
        out.push(...textProblems("intro.example", item.intro.example, cfg.maxPromptChars, false));
      }
      if (item.conceptId === null) out.push("concept:missing");
      const first = item.questions[0], last = item.questions[item.questions.length - 1];
      if (first && isTypedKind(first.kind)) out.push("questions:must_open_on_tap");
      if (last && !isTypedKind(last.kind)) out.push("questions:must_end_on_typed_recall");
      // The worked example never prints what an item asks (the app's lesson-10-5 rule): a typed
      // answer IN ITS CONTEXT. A lone function word (an article lesson's "the") necessarily appears in
      // any example of the rule, so a one-word fill-blank answer counts only together with the word
      // next to its blank; a translate answer counts whole.
      if (item.intro?.example) {
        for (const q of item.questions) {
          const giveaway = answerInContext(q);
          if (giveaway && containsWholeWords(item.intro.example, giveaway)) out.push(`${q.id}:answer_in_intro_example`);
        }
      }
      break;
    }
    case "word_pack":
    case "phrase_pack":
    case "scenario_pack": {
      const forms = new Set<string>();
      for (const [i, e] of item.entries.entries()) {
        out.push(...textProblems(`entries[${i}].form`, e.form, cfg.maxOptionChars, true));
        out.push(...textProblems(`entries[${i}].meaning`, e.meaning, cfg.maxOptionChars, true));
        out.push(...textProblems(`entries[${i}].example`, e.example, cfg.maxPromptChars, false));
        const k = normalizeTarget(e.form);
        if (forms.has(k)) out.push(`entries[${i}]:duplicate`);
        forms.add(k);
      }
      for (const q of item.questions) {
        if (q.targets.length === 0) out.push(`${q.id}:drill_without_target`);
        for (const t of q.targets) if (!forms.has(t)) out.push(`${q.id}:drill_target_not_in_pack`);
      }
      if (item.type === "scenario_pack") out.push(...textProblems("scenario", item.scenario, cfg.maxPromptChars, true));
      break;
    }
    case "comprehension_check": {
      if (item.source === null) out.push("source:missing");
      if (item.questions.some((q) => isTypedKind(q.kind))) out.push("questions:comprehension_tap_only");
      if (item.questions[0] && item.questions[0].role !== "gist") out.push("questions:comprehension_gist_first");
      if (item.questions.some((q) => q.role === null)) out.push("questions:comprehension_role_missing");
      const want = comprehensionInNative(item.level, cfg.comprehensionTargetLanguageFrom) ? "native" : "target";
      if (item.questions.some((q) => q.promptLanguage !== want)) out.push("questions:comprehension_prompt_language");
      break;
    }
  }
  return out;
}

// ---------------------------------------------------------------------------
// Reading a model's reply

function str(v: unknown): string | null {
  return typeof v === "string" && v.trim() !== "" ? v.trim() : null;
}

function strList(v: unknown, max: number): string[] {
  if (!Array.isArray(v)) return [];
  const out: string[] = [];
  for (const s of v) if (typeof s === "string" && s.trim() !== "" && !out.includes(s.trim())) out.push(s.trim());
  return out.slice(0, max);
}

/** The prompt language of a question of `kind` in an item of `type` at `level` (the server decides, not the model). */
export function promptLanguageFor(type: LibraryItemType, kind: QuestionKind, level: CefrBand, cfg: LibCfg = CONFIG.lessonLibrary): "native" | "target" {
  if (type === "comprehension_check") return comprehensionInNative(level, cfg.comprehensionTargetLanguageFrom) ? "native" : "target";
  if (kind === "fill_blank") return "target";
  // Lesson and pack prompts are lines like "What does … mean?" in the learner's language.
  return "native";
}

// ---------------------------------------------------------------------------
// Deterministic repairs (session 6, 9 December 2026). Each one only MOVES a string the model wrote
// to the field the contract has for it, or DROPS something the rules would reject anyway; none
// writes or changes text. They turn the 8 December rejection shapes (an `accepted` list repeating
// the answer, a true/false claim or a translate text in `prompt`, a three-underscore blank) into
// items the rules and the judge can then pass or fail on their merits.

/** A run of three or more underscores is the blank (the model's "___" for BLANK_TOKEN). */
const LOOSE_BLANK = /_{3,}/g;

/** The other forms of a typed question that the rules accept: not the answer, not a repeat, an accent slip or a misfit. */
export function cleanAlternatives(
  kind: QuestionKind, answer: string, accepted: string[], closeEnough: string[],
): { accepted: string[]; closeEnough: string[] } {
  const a = normalizeAnswer(answer);
  const answerKey = spellingKey(answer);
  const seen = new Set([a]);
  const keptAccepted: string[] = [];
  for (const alt of accepted) {
    const n = normalizeAnswer(alt);
    if (!n || seen.has(n)) continue;
    if (foldDiacritics(n) === foldDiacritics(a)) continue; // an accent slip, never a second answer
    if (kind === "fill_blank" && wordCount(alt) !== wordCount(answer)) continue; // does not fit the blank
    seen.add(n);
    keptAccepted.push(alt);
  }
  const keptClose: string[] = [];
  for (const close of closeEnough) {
    const n = normalizeAnswer(close);
    if (!n || seen.has(n)) continue;
    if (!spellingKey(close).includes(answerKey)) continue; // a different word, not "the answer and a bit more"
    seen.add(n);
    keptClose.push(close);
  }
  return { accepted: keptAccepted, closeEnough: keptClose };
}

function readQuestion(raw: unknown, index: number, item: { type: LibraryItemType; level: CefrBand; conceptId: string | null }, cfg: LibCfg): LibraryQuestion | null {
  if (!raw || typeof raw !== "object") return null;
  const r = raw as Record<string, unknown>;
  const kind = (QUESTION_KINDS as readonly string[]).includes(r.kind as string) ? r.kind as QuestionKind : null;
  if (kind === null) return null;
  const role = (QUESTION_ROLES as readonly string[]).includes(r.role as string) ? r.role as QuestionRole : null;
  const typed = isTypedKind(kind);
  const answer = typed ? str(r.answer) : null;
  let prompt = str(r.prompt) ?? "";
  let statement = kind === "tf" || kind === "translate" ? str(r.statement) : null;
  if (kind === "fill_blank") prompt = prompt.replace(LOOSE_BLANK, BLANK_TOKEN);
  // A true/false claim or a translate text written in `prompt`: it belongs in `statement`.
  if ((kind === "tf" || kind === "translate") && statement === null && prompt !== "" && !prompt.includes(BLANK_TOKEN)) {
    statement = prompt;
    prompt = "";
  }
  let accepted = typed ? strList(r.accepted, cfg.maxAlternatives * 2) : [];
  let closeEnough = typed ? strList(r.closeEnough, cfg.maxAlternatives * 2) : [];
  let hint = str(r.hint);
  if (typed && answer) {
    ({ accepted, closeEnough } = cleanAlternatives(kind, answer, accepted, closeEnough));
    // A hint that prints the answer is dropped (a hint is optional; the question stands without it).
    if (hint && containsWholeWords(hint, answer)) hint = null;
  }
  return {
    id: `q${index + 1}`,
    kind,
    role: item.type === "comprehension_check" ? role : null,
    promptLanguage: promptLanguageFor(item.type, kind, item.level, cfg),
    prompt,
    statement,
    options: kind === "mc" ? strList(r.options, 8) : [],
    correctIndex: kind === "mc" && Number.isInteger(r.correctIndex) ? Number(r.correctIndex) : null,
    correct: kind === "tf" && typeof r.correct === "boolean" ? r.correct : null,
    answer,
    accepted: accepted.slice(0, cfg.maxAlternatives),
    closeEnough: closeEnough.slice(0, cfg.maxAlternatives),
    form: str(r.form) ?? answer,
    meaning: str(r.meaning),
    hint,
    explanation: str(r.explanation),
    conceptId: item.type === "comprehension_check" ? (isSlug(r.conceptId) ? r.conceptId : null) : item.conceptId,
    targets: strList(r.targets, cfg.maxTargets).map(normalizeTarget),
    evidence: evidenceOf(kind),
  };
}

/**
 * Fits the question list to the type's shape without writing anything: surplus questions are
 * dropped (typed ones beyond the type's maximum first, then tap ones from the end), and a lesson's
 * tap questions are put before its typed ones (recognition first, recall last). Ids follow the
 * final order.
 */
export function fitQuestionsToShape(type: LibraryItemType, questions: LibraryQuestion[], cfg: LibCfg = CONFIG.lessonLibrary): LibraryQuestion[] {
  const shape = cfg.shapes[type];
  if (!shape) return questions;
  const typedIdx = questions.map((q, i) => (isTypedKind(q.kind) ? i : -1)).filter((i) => i >= 0);
  const tapIdx = questions.map((q, i) => (isTypedKind(q.kind) ? -1 : i)).filter((i) => i >= 0);
  const keepTyped = typedIdx.slice(0, shape.typed[1]);
  let keepTap = tapIdx;
  const room = shape.questions[1] - keepTyped.length;
  if (keepTap.length > room) keepTap = keepTap.slice(0, Math.max(0, room));
  const keep = new Set([...keepTyped, ...keepTap]);
  let out = questions.filter((_, i) => keep.has(i));
  if (type === "micro_lesson" || type === "lesson_set" || type === "word_pack" || type === "phrase_pack") {
    const first = out[0], last = out[out.length - 1];
    if ((first && isTypedKind(first.kind)) || (last && !isTypedKind(last.kind))) {
      out = [...out.filter((q) => !isTypedKind(q.kind)), ...out.filter((q) => isTypedKind(q.kind))];
    }
  }
  return out.map((q, i) => ({ ...q, id: `q${i + 1}` }));
}

/**
 * A pack drill question's targets, restricted to the pack's entry forms. When the model named none
 * (or none that are entries), they are read off the question itself: the entries whose form is the
 * question's form, answer or right option, else the entries printed in its answer, right option or
 * filled sentence. Never a form that is not an entry.
 */
export function drillTargets(q: LibraryQuestion, forms: Set<string>): string[] {
  const named = q.targets.filter((t) => forms.has(t));
  if (named.length) return named;
  const right = q.kind === "mc" && q.correctIndex !== null ? q.options[q.correctIndex] ?? null : null;
  const exact = [q.form, q.answer, right].filter((s): s is string => !!s).map(normalizeTarget).filter((s) => forms.has(s));
  if (exact.length) return [...new Set(exact)];
  const texts = [q.answer, right, q.form, q.kind === "fill_blank" && q.answer ? q.prompt.split(BLANK_TOKEN).join(q.answer) : null, q.statement]
    .filter((s): s is string => !!s);
  return [...forms].filter((f) => texts.some((t) => containsWholeWords(t, f)));
}

function readEntry(raw: unknown): PackEntry | null {
  if (!raw || typeof raw !== "object") return null;
  const r = raw as Record<string, unknown>;
  const form = str(r.form), meaning = str(r.meaning);
  if (form === null || meaning === null) return null;
  return { form, meaning, example: str(r.example), exampleMeaning: str(r.exampleMeaning) };
}

function readIntro(raw: unknown): LessonIntro | null {
  if (!raw || typeof raw !== "object") return null;
  const r = raw as Record<string, unknown>;
  const rule = str(r.rule);
  if (rule === null) return null;
  return { rule, example: str(r.example), exampleMeaning: str(r.exampleMeaning), commonMistake: str(r.commonMistake) };
}

/**
 * The item a generation reply describes, filled with what the SERVER decides (id, type, language,
 * level, keys, prompt languages, evidence, status); null when the reply has no questions at all.
 * Whatever the model wrote is checked afterwards by `itemProblems` and the judge.
 */
export function readGenerated(
  reply: Record<string, unknown>,
  ctx: { id: string; need: LessonNeed; nativeLanguage: string | null; source: LibrarySource | null; personal: boolean; now: Date },
  cfg: LibCfg = CONFIG.lessonLibrary,
): LibraryItem | null {
  const n = ctx.need;
  const base = { type: n.type, level: n.level, conceptId: n.conceptId };
  const rawQuestions = Array.isArray(reply.questions) ? reply.questions : [];
  const read = rawQuestions.map((q, i) => readQuestion(q, i, base, cfg)).filter((q): q is LibraryQuestion => q !== null);
  if (read.length === 0) return null;
  const entries = Array.isArray(reply.entries) ? reply.entries.map(readEntry).filter((e): e is PackEntry => e !== null) : [];
  const isPack = n.type === "word_pack" || n.type === "phrase_pack" || n.type === "scenario_pack";
  const forms = new Set(entries.map((e) => normalizeTarget(e.form)));
  const questions = fitQuestionsToShape(n.type, isPack ? read.map((q) => ({ ...q, targets: drillTargets(q, forms) })) : read, cfg);
  const targets = isPack ? [...new Set(entries.map((e) => normalizeTarget(e.form)))] : n.targets;
  return {
    v: cfg.contractVersion,
    id: ctx.id,
    type: n.type,
    language: n.language,
    nativeLanguage: ctx.nativeLanguage,
    level: n.level,
    conceptId: n.conceptId,
    targets,
    theme: n.theme,
    source: ctx.source,
    title: str(reply.title) ?? "",
    intro: n.type === "micro_lesson" || n.type === "lesson_set" ? readIntro(reply.intro) : null,
    entries: isPack ? entries : [],
    scenario: n.type === "scenario_pack" ? str(reply.scenario) : null,
    questions,
    bandCounts: null,
    personal: ctx.personal,
    status: "active",
    promptVersion: cfg.promptVersion,
    createdAt: ctx.now.toISOString(),
  };
}

/** Adds the judge's missing alternatives to typed questions, keeping only those the rules accept. */
export function mergeAlternatives(item: LibraryItem, alternatives: Record<string, unknown>, cfg: LibCfg = CONFIG.lessonLibrary): LibraryItem {
  const questions = item.questions.map((q) => {
    if (!isTypedKind(q.kind)) return q;
    const extra = strList(alternatives[q.id], cfg.maxAlternatives);
    let next = q;
    for (const alt of extra) {
      if (next.accepted.length >= cfg.maxAlternatives) break;
      const candidate = { ...next, accepted: [...next.accepted, alt] };
      if (questionProblems(candidate, cfg).length === questionProblems(next, cfg).length) next = candidate;
    }
    return next;
  });
  return { ...item, questions };
}

/** Every target-language string of an item (what the band profiler and the judge read). */
export function targetLanguageText(item: LibraryItem): string[] {
  const out: string[] = [];
  if (item.intro?.example) out.push(item.intro.example);
  for (const e of item.entries) {
    out.push(e.form);
    if (e.example) out.push(e.example);
  }
  for (const q of item.questions) {
    if (q.promptLanguage === "target") {
      out.push(q.prompt.split(BLANK_TOKEN).join(q.answer ?? ""));
      if (q.statement) out.push(q.statement);
      out.push(...q.options);
    } else if (q.kind === "translate" && q.answer) {
      out.push(q.answer);
    }
    if (q.form) out.push(q.form);
  }
  return out;
}
