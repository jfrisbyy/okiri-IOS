// support/lesson_stub.ts — deterministic stand-ins for the lesson library tests: generation
// replies built from the shared fixture items (placeholder text only, never target-language
// prose), a judge, and the dependency bundle over the in-memory ports. No live API is called.

import { StubLlm } from "../../_shared/llm.ts";
import type { LlmRequest, StubReply } from "../../_shared/llm.ts";
import { MeteredLlm } from "../../_shared/metered_llm.ts";
import { MemoryCaps } from "../../_shared/originals_memory.ts";
import { MemoryLessonLibrary, MemorySourceTexts } from "../../_shared/lesson_library.ts";
import type { LibraryDeps } from "../../_shared/lesson_library.ts";
import type { LibraryItem, LibraryItemType } from "../../_shared/lesson_contract.ts";
import { fixtureJson } from "./fixtures.ts";

export const LESSON_NOW = new Date("2026-12-07T10:00:00Z");

/** The fixture items (tests/fixtures/lessons/library_responses.json). */
export function fixtureItems(): LibraryItem[] {
  // deno-lint-ignore no-explicit-any
  return fixtureJson("lessons/library_responses.json").responses.map((r: any) => r.item as LibraryItem);
}

export function fixtureItem(type: LibraryItemType, language?: string): LibraryItem {
  const all = fixtureItems().filter((i) => i.type === type);
  return structuredClone(all.find((i) => language === undefined || i.language === language) ?? all[0]);
}

/** What a model would reply for an item: only the fields the server does not decide itself. */
export function generationReply(item: LibraryItem): string {
  return JSON.stringify({
    title: item.title,
    intro: item.intro,
    scenario: item.scenario,
    entries: item.entries,
    questions: item.questions.map((q) => ({
      kind: q.kind, role: q.role, prompt: q.prompt, statement: q.statement, options: q.options, correctIndex: q.correctIndex, correct: q.correct,
      answer: q.answer, accepted: q.accepted, closeEnough: q.closeEnough, form: q.form, meaning: q.meaning, hint: q.hint, explanation: q.explanation,
      conceptId: q.conceptId, targets: q.targets,
    })),
  });
}

/** The type a generation prompt asks for (read from the prompt's own brief). */
export function typeAsked(req: LlmRequest): LibraryItemType {
  const s = req.system;
  if (s.includes("ITEM: a one-minute micro lesson")) return "micro_lesson";
  if (s.includes("ITEM: the question set of a full lesson")) return "lesson_set";
  if (s.includes("ITEM: a word pack")) return "word_pack";
  if (s.includes("ITEM: a phrase pack")) return "phrase_pack";
  if (s.includes("ITEM: a scenario pack")) return "scenario_pack";
  return "comprehension_check";
}

export const JUDGE_OK = JSON.stringify({ ok: true, score: 0.92, issues: [], alternatives: {} });

/** A writer that answers every type from its fixture item (the comprehension fixture matching the level's prompt language). */
export function fixtureWriter(override?: (req: LlmRequest, n: number) => StubReply | null): (req: LlmRequest, n: number) => StubReply {
  return (req, n) => {
    const o = override?.(req, n);
    if (o !== null && o !== undefined) return o;
    const type = typeAsked(req);
    if (type === "comprehension_check") {
      const targetOnly = req.system.includes("Write everything, including instructions");
      return generationReply(fixtureItem("comprehension_check", targetOnly ? "xx" : "fr"));
    }
    if (type === "lesson_set") {
      const micro = fixtureItem("micro_lesson");
      // Six questions: the micro lesson's four plus two more tap questions in front.
      const extra = micro.questions.slice(0, 2).map((q, i) => ({ ...q, prompt: `${q.prompt} (${i + 1})` }));
      return generationReply({ ...micro, questions: [...extra, ...micro.questions] });
    }
    return generationReply(fixtureItem(type));
  };
}

export interface LessonHarness {
  deps: LibraryDeps;
  store: MemoryLessonLibrary;
  caps: MemoryCaps;
  stub: StubLlm;
  sources: MemorySourceTexts;
  ids: string[];
}

export function harness(
  script: ConstructorParameters<typeof StubLlm>[0] = { piece: fixtureWriter(), judge: JUDGE_OK },
  opts: { texts?: Record<string, string>; bands?: number[] | null; budget?: number } = {},
): LessonHarness {
  const store = new MemoryLessonLibrary();
  const caps = new MemoryCaps();
  const stub = new StubLlm(script);
  const sources = new MemorySourceTexts(opts.texts ?? {});
  const ids: string[] = [];
  let n = 0;
  const deps: LibraryDeps = {
    store, caps, sources,
    llm: new MeteredLlm(stub, caps, () => "2026-12-07", opts.budget),
    now: () => LESSON_NOW,
    newId: () => {
      n++;
      const id = `7a7a7a7a-0000-4000-8000-${String(n).padStart(12, "0")}`;
      ids.push(id);
      return id;
    },
    bandProfile: (_language, _texts) => Promise.resolve(opts.bands === undefined ? [10, 3, 1, 0, 0, 0, 0, 0] : opts.bands),
  };
  return { deps, store, caps, stub, sources, ids };
}

/** Thirty-odd placeholder words: enough source text for a comprehension check. */
export const SOURCE_TEXT = Array.from({ length: 40 }, (_, i) => `tgt-src-${i}`).join(" ") + ".";
