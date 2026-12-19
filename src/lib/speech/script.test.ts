import { test } from "node:test";
import assert from "node:assert/strict";
import { MAX, cleanForSpeech, isAmharic, pick, playable, sectionSegments, texToSpeech, toSegments, topicSegments } from "./script.ts";
import type { LessonSection } from "../types.ts";

test("math becomes words", () => {
  assert.equal(texToSpeech("A \\cup B"), "A union B");
  assert.equal(texToSpeech("n(A \\cap B) = 5"), "n(A intersection B) equals 5");
  assert.equal(texToSpeech("x^2 + 1"), "x squared plus 1");
  assert.equal(texToSpeech("2^{10}"), "2 to the power 10");
  assert.equal(texToSpeech("\\frac{3}{4}"), "3 over 4");
  assert.equal(texToSpeech("\\sqrt{16}"), "the square root of 16");
  assert.equal(texToSpeech("A'"), "A complement");
  assert.equal(texToSpeech("\\emptyset"), "the empty set");
});

test("markup, emoji and symbols are cleaned", () => {
  assert.equal(cleanForSpeech("A **franchise** is a right."), "A franchise is a right.");
  assert.equal(cleanForSpeech("💡 Tip: read $A \\cup B$ first"), "Tip: read A union B first");
  assert.equal(cleanForSpeech("lack → short"), "lack, short");
  assert.equal(cleanForSpeech("big / heavy"), "big or heavy");
  assert.equal(cleanForSpeech("e.g. heavy rain"), "for example heavy rain");
  assert.equal(cleanForSpeech("Hirut: ______"), "Hirut: blank");
  assert.equal(cleanForSpeech("ship /ɪ/ – sheep /iː/"), "ship – sheep");
});

test("language by script", () => {
  assert.equal(isAmharic("ሰላም ነው"), true);
  assert.equal(isAmharic("Hello there"), false);
  assert.equal(isAmharic("So do I (እኔም)"), false);
  assert.equal(isAmharic("123"), false);
});

test("mixed text is split into English and Amharic voices", () => {
  const s = toSegments("Several people **lose their lives** every day. (በየቀኑ ብዙ ሰዎች ሕይወታቸውን ያጣሉ።)", 0, 2);
  assert.deepEqual(
    s.map((x) => [x.lang, x.text]),
    [
      ["en", "Several people lose their lives every day."],
      ["am", "በየቀኑ ብዙ ሰዎች ሕይወታቸውን ያጣሉ።"],
    ],
  );
  assert.ok(s.every((x) => x.part === 0 && x.block === 2));
});

test("a bracket gets a pause before the next sentence", () => {
  const s = toSegments("A long vowel is held longer (written with a mark) Changing it changes the word.", 0, 0);
  assert.equal(s[0]!.text, "A long vowel is held longer, (written with a mark), Changing it changes the word.");
});

test("long text is cut into short pieces", () => {
  const long = Array.from({ length: 60 }, (_, i) => `word${i}`).join(" ");
  const s = toSegments(long, 0, 0);
  assert.ok(s.length > 1);
  assert.ok(s.every((x) => x.text.length <= MAX));
  assert.equal(s.map((x) => x.text).join(" "), long);
});

test("pick: language modes and no repeated English in Both", () => {
  const v = { en: "So do I.", am: "So do I. (እኔም እንደዚያ።)" };
  assert.deepEqual(pick(v, "en"), ["So do I."]);
  assert.deepEqual(pick(v, "am"), ["So do I. (እኔም እንደዚያ።)"]);
  const both = pick({ en: "Several people lose their lives.", am: "Several people lose their lives. (ብዙ ሰዎች ይሞታሉ።)" }, "both");
  assert.equal(both[0], "Several people lose their lives.");
  assert.ok(!both[1]!.includes("Several"));
  assert.deepEqual(pick({ en: "Title", am: "ርዕስ" }, "both", true), ["Title"]);
  assert.deepEqual(pick({ en: "Same", am: "Same" }, "both"), ["Same"]);
});

const sections: LessonSection[] = [
  {
    id: "s1",
    sort_order: 1,
    title_en: "Agreeing",
    title_am: "መስማማት",
    icon: "users",
    blocks: [
      { type: "paragraph", text: { en: "Use **so**.", am: "**so** ተጠቀሙ።" } },
      { type: "table", headers: [{ en: "A", am: "ሀ" }, { en: "B", am: "ለ" }], rows: [[{ en: "Emma swims.", am: "Emma swims." }, { en: "So does Amanda.", am: "So does Amanda." }]] },
      { type: "list", ordered: true, items: [{ en: "First", am: "አንደኛ" }, { en: "Second", am: "ሁለተኛ" }] },
      { type: "venn", venn: { sets: 2 } },
    ],
  },
];

test("section segments: title, blocks, tables and numbered lists", () => {
  const s = sectionSegments(sections, "en", 3);
  assert.deepEqual(
    s.map((x) => [x.block, x.text]),
    [
      [-1, "Agreeing."],
      [0, "Use so."],
      [1, "Emma swims. B: So does Amanda."],
      [2, "1. First"],
      [2, "2. Second"],
    ],
  );
  assert.ok(s.every((x) => x.part === 3 && x.lang === "en"));
  const am = sectionSegments(sections, "am");
  assert.equal(am[0]!.text, "መስማማት.");
  assert.equal(am[0]!.lang, "am");
});

test("topics and playable without an Amharic voice", () => {
  const s = topicSegments([{ title: { en: "So and neither", am: "So እና neither" }, points: [{ en: "So do I.", am: "እኔም።" }] }], "both");
  assert.deepEqual(s.map((x) => [x.part, x.block, x.lang]), [[0, -1, "en"], [0, 0, "en"], [0, 0, "am"]]);
  assert.equal(playable(s, false).length, 2);
  assert.equal(playable(s, true).length, 3);
});

test("audio paths are stable and depend on text + language", async () => {
  const { audioPath, hash53 } = await import("./script.ts");
  assert.equal(hash53("hello"), hash53("hello"));
  assert.notEqual(hash53("hello"), hash53("hello!"));
  const p = audioPath({ text: "So do I.", lang: "en" });
  assert.match(p, /^v1\/en\/[0-9a-z]+\.mp3$/);
  assert.notEqual(p, audioPath({ text: "So do I.", lang: "am" }));
});
