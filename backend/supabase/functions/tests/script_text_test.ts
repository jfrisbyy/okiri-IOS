// Writing-system text policy for the languages B (docs/writing-systems.md §3, `_shared/script_text.ts`).
// Table-driven: these rows are also the fixture list the Swift grader must reproduce (spec §3.3).
// Invisible characters are built with String.fromCharCode so the fixtures stay readable.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import {
  compareSpelling, comparisonKey, lowerFor, needsSegmenter, normalizeText, SCRIPT_TEXT_POLICIES, scriptTextPolicy,
  type SpellingVerdict, type TaskKind, upperFor, wordTokens,
} from "../_shared/script_text.ts";

const ch = (...codes: number[]) => String.fromCharCode(...codes);

const LANGUAGES_B = [
  "pl", "cs", "sk", "hr", "ru", "el", "tr", "ja", "ko", "zh", "hi", "ar", "id", "ms", "vi", "tl", "ceb", "sw", "ln", "ht",
  "jam", "pcm", "so", "tw", "kea", "ha", "am", "zu",
];

type Row = [code: string, expected: string, typed: string, task: TaskKind, want: SpellingVerdict["verdict"], level?: string];

const ROWS: Row[] = [
  // Vietnamese: NFC first; a wrong tone mark is a wrong word; an unmarked chat answer gets a note.
  ["vi", "là", "la" + ch(0x300), "formal", "exact"],
  ["vi", "ấy", "a" + ch(0x302, 0x301) + "y", "formal", "exact"],
  ["vi", "mà", "má", "formal", "wrongMarks"],
  ["vi", "mà", "má", "chat", "wrongMarks"],
  ["vi", "không có gì", "khong co gi", "chat", "acceptedWithNote"],
  ["vi", "không có gì", "khong co gi", "formal", "wrongMarks"],
  ["vi", "đi", "di", "formal", "wrongMarks"],
  // Old and new tone placement are the same answer; the tone itself is not.
  ["vi", "hòa", "hoà", "formal", "exact"],
  ["vi", "thủy", "thuỷ", "formal", "exact"],
  ["vi", "khỏe", "khoẻ", "formal", "exact"],
  ["vi", "hòa", "hóa", "formal", "wrongMarks"],
  ["vi", "học", "hoc", "chat", "acceptedWithNote"],
  ["vi", "người", "ngươi", "formal", "wrongMarks"],
  // Turkish: Turkish casing; ı and i, ş and s are different letters.
  ["tr", "İstanbul", "istanbul", "formal", "exact"],
  ["tr", "IŞIK", "ışık", "formal", "exact"],
  ["tr", "kır", "kir", "formal", "wrongMarks"],
  ["tr", "kır", "kir", "chat", "acceptedWithNote"],
  ["tr", "şiş", "şış", "chat", "wrongMarks"],
  // Polish, Czech, Slovak.
  ["pl", "żółw", "zolw", "chat", "acceptedWithNote"],
  ["pl", "łódź", "lodz", "formal", "wrongMarks"],
  ["pl", "zażółć", "zazolc", "chat", "acceptedWithNote"],
  ["cs", "byť", "byt", "formal", "wrongMarks"],
  ["sk", "mäso", "maso", "chat", "acceptedWithNote"],
  // Croatian: č for ć and dž for đ accepted with a note; the digraph letter ǆ is two letters.
  ["hr", "kuća", "kuča", "formal", "acceptedWithNote"],
  ["hr", "džep", ch(0x1c6) + "ep", "formal", "exact"],
  ["hr", "gdje", "gdže", "formal", "different"],
  // Hausa: hooks folded in chat only; every 'y spelling is one letter.
  ["ha", "zaɓe", "zabe", "chat", "acceptedWithNote"],
  ["ha", "zaɓe", "zabe", "formal", "wrongMarks"],
  ["ha", "ƴan", "'yan", "formal", "exact"],
  ["ha", "'yan", ch(0x2bc) + "yan", "formal", "exact"],
  // Twi: look-alike code points and the chat digit 3.
  ["tw", "yɛ", "y" + ch(0x3b5), "formal", "exact"],
  ["tw", "yɛ", "y3", "chat", "exact"],
  ["tw", "yɛ", "ye", "chat", "acceptedWithNote"],
  ["tw", "yɛ", "ye", "formal", "wrongMarks"],
  // Lingala: open vowels and tone marks are not in the comparison.
  ["ln", "mɔ́tɔ", "moto", "formal", "exact"],
  // Kabuverdianu: accents vary between writers.
  ["kea", "ténpu", "tenpu", "formal", "acceptedWithNote"],
  // Haitian Creole: lenient accents at A1 only.
  ["ht", "lekòl", "lekol", "formal", "acceptedWithNote", "A1"],
  ["ht", "lekòl", "lekol", "formal", "wrongMarks", "A2"],
  ["ht", "lekòl", "lekol", "chat", "acceptedWithNote", "A2"],
  // Languages with no required marks.
  ["sw", "Habari", "habari.", "formal", "exact"],
  ["id", "sénang", "senang", "formal", "exact"],
  ["tl", "salamát", "salamat", "formal", "exact"],
  ["zu", "Sawubona", "sawubona!", "formal", "exact"],
  // Greek.
  ["el", "Τι κάνεις" + ch(0x37e), "τι κάνεις;", "formal", "exact"],
  ["el", "κάνεις", "κανεις", "chat", "acceptedWithNote"],
  ["el", "κάνεις", "κανεις", "formal", "wrongMarks"],
  ["el", "λόγος", "λόγοσ", "formal", "exact"],
  // Russian: ё folds to е and stress marks go; ш is not щ.
  ["ru", "ёлка", "елка", "formal", "exact"],
  ["ru", "мама", "ма" + ch(0x301) + "ма", "formal", "exact"],
  ["ru", "щи", "ши", "formal", "different"],
  // Arabic: harakat, tatweel and bidi marks go silently; alef forms and Persian letters get a note.
  ["ar", "مكتبة", "مَكْتَبَة", "formal", "exact"],
  ["ar", "كتاب", "كتـــاب", "formal", "exact"],
  ["ar", "مرحبا", ch(0x200f) + "مرحبا", "formal", "exact"],
  ["ar", "٣", "3", "formal", "exact"],
  ["ar", "أنا", "انا", "formal", "acceptedWithNote"],
  ["ar", "كبير", "کبیر", "formal", "acceptedWithNote"],
  // Japanese and Chinese: compatibility forms fold; script equivalences are the per-script normaliser's.
  ["ja", "コンビニ", "ｺﾝﾋﾞﾆ", "formal", "exact"],
  ["ja", "食べる", "たべる", "formal", "different"],
  ["zh", "人", ch(0x2f08), "formal", "exact"],
  // Amharic: Ethiopic full stop and the gemination mark.
  ["am", "ሰላም።", "ሰላም", "formal", "exact"],
  ["am", "ሰላም", "ሰላ" + ch(0x135f) + "ም", "formal", "exact"],
];

Deno.test("every language B has a policy, and only Arabic is right to left", () => {
  for (const code of LANGUAGES_B) {
    assert(Object.prototype.hasOwnProperty.call(SCRIPT_TEXT_POLICIES, code), `missing policy for ${code}`);
    assertEquals(scriptTextPolicy(code).code, code);
  }
  assertEquals(Object.keys(SCRIPT_TEXT_POLICIES).sort(), [...LANGUAGES_B].sort());
  assertEquals(LANGUAGES_B.filter((c) => scriptTextPolicy(c).rtl), ["ar"]);
  assertEquals(scriptTextPolicy("zh").textTag, "zh-Hans");
  assertEquals(scriptTextPolicy("ja").textTag, "ja");
  assertEquals(scriptTextPolicy("xx").marks, "graded");
});

Deno.test("compareSpelling follows each language's mark policy", () => {
  for (const [code, expected, typed, task, want, level] of ROWS) {
    const got = compareSpelling(code, expected, typed, task, level).verdict;
    assertEquals(got, want, `${code}: "${expected}" vs "${typed}" (${task}${level ? ", " + level : ""})`);
  }
});

Deno.test("Turkish casing never leaves i + combining dot", () => {
  assertEquals(lowerFor("tr", "İSTANBUL"), "istanbul");
  assertEquals(lowerFor("tr", "IŞIK"), "ışık");
  assertEquals(upperFor("tr", "istanbul"), "İSTANBUL");
  // The locale-blind default is the bug this guards against.
  assertEquals("İ".toLowerCase(), "i" + ch(0x307));
});

Deno.test("Greek upper-casing drops the tonos", () => {
  assertEquals(upperFor("el", "Καλημέρα"), "ΚΑΛΗΜΕΡΑ");
});

Deno.test("word tokens keep combining marks (matras, harakat, the Turkish dot)", () => {
  assertEquals(wordTokens("hi", "हिंदी बोलो"), ["हिंदी", "बोलो"]);
  assertEquals(wordTokens("ar", "مَكْتَبَة كبيرة"), ["مَكْتَبَة", "كبيرة"]);
  assertEquals(wordTokens("tr", "İstanbul'da güzel"), ["istanbul'da", "güzel"]);
  assertEquals(wordTokens("vi", "Tiếng Việt"), ["tiếng", "việt"]);
  assertEquals(wordTokens("ha", "’yan sanda"), ["'yan", "sanda"]);
  assertEquals(wordTokens("am", "ሰላም ነው።"), ["ሰላም", "ነው"]);
});

Deno.test("no-space scripts need a segmenter", () => {
  assertEquals(LANGUAGES_B.filter(needsSegmenter).sort(), ["ja", "zh"]);
});

Deno.test("keys are idempotent and normalizeText removes bidi isolates", () => {
  for (const [code, expected, typed, task] of ROWS) {
    for (const s of [expected, typed]) {
      const k = comparisonKey(code, s, task);
      assertEquals(comparisonKey(code, k, task), k, `${code}: ${s}`);
    }
  }
  assertEquals(normalizeText(ch(0x2068) + "abc" + ch(0x2069)), "abc");
});
