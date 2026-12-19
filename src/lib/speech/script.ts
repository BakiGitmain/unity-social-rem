/**
 * Read aloud: turns lesson notes / Main Topics into short spoken segments (pure, tested).
 *
 * Each segment knows its language by SCRIPT (Ethiopic letters → Amharic voice, else English voice), so mixed text
 * like `Several people lose their lives. (በየቀኑ ብዙ ሰዎች ...)` is read by two voices. Segments are short (≤ MAX
 * chars) because browsers cut long utterances. `part` / `block` say what to highlight on screen (block -1 = title).
 */
import type { Bi, Block, Lang, LessonSection, MainTopic } from "../types.ts";

export type SpeechLang = "en" | "am";
export type Segment = { text: string; lang: SpeechLang; part: number; block: number };

export const MAX = 220;
const ETHIOPIC = /[\u1200-\u137F\u1380-\u139F\u2D80-\u2DDF]/g;
const LETTER = /[\p{L}]/gu;

/* ---------- math + symbols → words ---------- */

const TEX: [RegExp, string][] = [
  [/\\frac\{([^{}]*)\}\{([^{}]*)\}/g, " $1 over $2 "],
  [/\\sqrt\[([^\]]*)\]\{([^{}]*)\}/g, " the $1th root of $2 "],
  [/\\sqrt\{([^{}]*)\}/g, " the square root of $1 "],
  [/\\overline\{([^{}]*)\}/g, " $1 repeating "],
  [/\\mathbb\{N\}/g, " the natural numbers "],
  [/\\mathbb\{Z\}/g, " the integers "],
  [/\\mathbb\{Q\}/g, " the rational numbers "],
  [/\\mathbb\{R\}/g, " the real numbers "],
  [/\\mathbb\{W\}/g, " the whole numbers "],
  [/\^\{2\}|\^2(?!\d)/g, " squared "],
  [/\^\{3\}|\^3(?!\d)/g, " cubed "],
  [/\^\{([^{}]*)\}/g, " to the power $1 "],
  [/\^(\w)/g, " to the power $1 "],
  [/_\{([^{}]*)\}/g, " $1 "],
  [/\\cup/g, " union "],
  [/\\cap/g, " intersection "],
  [/\\setminus/g, " minus "],
  [/\\,?\\Delta\\,?/g, " symmetric difference "],
  [/\\notin/g, " is not an element of "],
  [/\\in\b/g, " is an element of "],
  [/\\subseteq/g, " is a subset of "],
  [/\\subset/g, " is a proper subset of "],
  [/\\emptyset|\\varnothing/g, " the empty set "],
  [/\\leq?\b/g, " is less than or equal to "],
  [/\\geq?\b/g, " is greater than or equal to "],
  [/\\neq?\b/g, " is not equal to "],
  [/\\times|\\cdot/g, " times "],
  [/\\div/g, " divided by "],
  [/\\pi/g, " pi "],
  [/\\infty/g, " infinity "],
  [/\\ldots|\\dots|\\cdots/g, " and so on "],
  [/\\\{/g, " the set "],
  [/\\\}/g, " "],
  [/\\%/g, " percent "],
  [/\\[a-zA-Z]+/g, " "],
  [/[{}]/g, " "],
  [/'/g, " complement "],
];

const SYMBOLS: [RegExp, string][] = [
  [/∪/g, " union "],
  [/∩/g, " intersection "],
  [/∖/g, " minus "],
  [/Δ/g, " symmetric difference "],
  [/∉/g, " is not an element of "],
  [/∈/g, " is an element of "],
  [/⊆/g, " is a subset of "],
  [/⊂/g, " is a proper subset of "],
  [/∅/g, " the empty set "],
  [/≤/g, " less than or equal to "],
  [/≥/g, " greater than or equal to "],
  [/≠/g, " not equal to "],
  [/×/g, " times "],
  [/÷/g, " divided by "],
  [/√/g, " square root of "],
  [/\s[→⇒]\s?/g, ", "],
  [/[→⇒←↘↗✓✗•·]/g, " "],
  [/\s\/\s/g, " or "],
  [/\be\.g\./gi, "for example"],
  [/\bi\.e\./gi, "that is"],
];

/** Math in `$…$` → words. */
export function texToSpeech(tex: string): string {
  let s = tex;
  for (const [re, to] of TEX) s = s.replace(re, to);
  s = s.replace(/\s=\s|=/g, " equals ").replace(/\s\+\s|\+/g, " plus ").replace(/\s[-−]\s/g, " minus ");
  return s.replace(/\s+/g, " ").trim();
}

/** Note markup → plain words a voice can read: no **, no emoji, math and symbols as words. */
export function cleanForSpeech(text: string): string {
  let s = text.replace(/\$([^$]+)\$/g, (_, t: string) => ` ${texToSpeech(t)} `);
  s = s.replace(/\*\*/g, "").replace(/(^|\s)[#>]+\s/g, "$1").replace(/`/g, "");
  s = s.replace(/\p{Extended_Pictographic}|\uFE0F|\u200D/gu, " ");
  for (const [re, to] of SYMBOLS) s = s.replace(re, to);
  s = s.replace(/\/[^\s/]*[ɪæɑɒɔʊəʌɜθðŋʃʒː][^\s/]*\//gu, " ").replace(/ː/g, ""); // IPA like /iː/: voices spell it out
  s = s.replace(/_{2,}/g, " blank ");
  return s.replace(/[ \t]+/g, " ").replace(/ *\n */g, "\n").trim();
}

/* ---------- splitting ---------- */

export function isAmharic(text: string): boolean {
  const eth = text.match(ETHIOPIC)?.length ?? 0;
  const all = text.match(LETTER)?.length ?? 0;
  return all > 0 && eth / all >= 0.5;
}

/** Cut text at sentence ends, line breaks and around brackets, then pack the pieces up to MAX chars. */
function pieces(text: string): string[] {
  const raw = text
    .split(/\n+|(?<=[.!?።፧])\s+|(?=\()|(?<=\))\s*/u)
    .map((p) => p.trim())
    .filter((p) => /[\p{L}\p{N}]/u.test(p));
  const out: string[] = [];
  for (const p of raw) {
    if (p.length <= MAX) {
      out.push(p);
      continue;
    }
    // too long: cut at commas / semicolons, then at spaces
    let cur = "";
    for (const w of p.split(/(?<=[,;:፣፤])\s+|\s+/u)) {
      if (cur && (cur + " " + w).length > MAX) {
        out.push(cur);
        cur = w;
      } else cur = cur ? `${cur} ${w}` : w;
    }
    if (cur) out.push(cur);
  }
  // merge neighbours of the same language when short (fewer pauses)
  const merged: string[] = [];
  for (const p of out) {
    const last = merged[merged.length - 1];
    if (last !== undefined && isAmharic(last) === isAmharic(p) && last.length + p.length + 2 <= MAX)
      merged[merged.length - 1] = `${last}${/[.!?።,;:]$/u.test(last) ? "" : ","} ${p}`; // keep a pause between pieces
    else merged.push(p);
  }
  return merged;
}

export function toSegments(text: string, part: number, block: number): Segment[] {
  return pieces(cleanForSpeech(text)).map((p): Segment => ({
    text: p.replace(/^\(\s*|\s*\)$/g, "").trim(),
    lang: isAmharic(p) ? "am" : "en",
    part,
    block,
  })).filter((s) => s.text.length > 0);
}

/* ---------- choosing which language fields to read ---------- */

/**
 * The texts to read for one bilingual value. In "both", the Amharic is read after the English, without the English
 * it often repeats (`Hello. (ሰላም።)` → only `(ሰላም።)`). `single` = titles: one language only.
 */
export function pick(value: Bi, lang: Lang, single = false): string[] {
  if (lang === "en") return [value.en];
  if (lang === "am") return [value.am];
  if (single || value.am === value.en) return [value.en];
  let am = value.am;
  if (value.en.length > 12 && am.includes(value.en)) am = am.replace(value.en, " ");
  return isAmharic(am) || am.trim() ? [value.en, am] : [value.en];
}

const join = (...texts: string[]) => texts.filter(Boolean).join("\n");

function blockTexts(b: Block, lang: Lang): string[] {
  const one = (v: Bi | undefined, single = false) => (v ? pick(v, lang, single) : []);
  const cellLang: Lang = lang === "both" ? "en" : lang;
  switch (b.type) {
    case "heading":
      return one(b.text, true);
    case "paragraph":
      return one(b.text);
    case "keypoint":
    case "example":
    case "tip":
      return [...one(b.title, true).map((t) => `${t}.`), ...one(b.text)];
    case "list":
      return b.items.flatMap((it, i) => one(it).map((t, k) => (b.ordered && k === 0 ? `${i + 1}. ${t}` : t)));
    case "terms":
      return [...one(b.title, true).map((t) => `${t}.`), ...b.items.flatMap((it) => one(it))];
    case "points":
      return b.items.flatMap((it) => [...one(it.title, true).map((t) => `${t}.`), ...one(it.text)]);
    case "table": {
      const h = b.headers.map((x) => pick(x, cellLang, true)[0] ?? "");
      const rows = b.rows.map((r) =>
        r
          .map((c, i) => {
            const cell = (pick(c, cellLang, true)[0] ?? "").replace(/[.።]\s*$/u, "");
            return i === 0 || !h[i]?.trim() ? cell : `${h[i]}: ${cell}`;
          })
          .join(". ") + ".",
      );
      return [...one(b.caption, true), ...rows];
    }
    case "worked":
      return [
        ...one(b.title, true).map((t) => `${t}.`),
        ...one(b.problem),
        ...b.steps.flatMap((s, i) => one(s.text).map((t, k) => (k === 0 ? `Step ${i + 1}. ${t}` : t))),
        ...one(b.answer).map((t) => join(lang === "am" ? "መልስ፦" : "Answer:", t)),
      ];
    case "venn":
      return [...one(b.caption)];
    case "image":
      return [...one(b.caption)];
    default:
      return [];
  }
}

/** Segments for lesson parts (Learn mode: one part; Read all: all parts). `first` = index of sections[0]. */
export function sectionSegments(sections: LessonSection[], lang: Lang, first = 0): Segment[] {
  return sections.flatMap((s, i) => {
    const part = first + i;
    const title = pick({ en: s.title_en, am: s.title_am }, lang, true).flatMap((t) => toSegments(`${t}.`, part, -1));
    const blocks = s.blocks.flatMap((b, j) => blockTexts(b, lang).flatMap((t) => toSegments(t, part, j)));
    return [...title, ...blocks];
  });
}

/** Segments for Main Topics: part = topic, block = point. */
export function topicSegments(topics: MainTopic[], lang: Lang): Segment[] {
  return topics.flatMap((tp, i) => [
    ...pick(tp.title, lang, true).flatMap((t) => toSegments(`${t}.`, i, -1)),
    ...tp.points.flatMap((p, j) => pick(p, lang).flatMap((t) => toSegments(t, i, j))),
  ]);
}

/** Without an Amharic voice: drop Amharic segments (the UI reads the English notes instead and says why). */
export function playable(segments: Segment[], hasAmharicVoice: boolean): Segment[] {
  return hasAmharicVoice ? segments : segments.filter((s) => s.lang === "en");
}

/* ---------- recorded audio (made once by scripts/audio, stored in Supabase Storage) ---------- */

/** Bump when the voices change: every file gets a new name, so old audio is never played. */
export const AUDIO_VERSION = "v1";
export const AUDIO_BUCKET = "lesson-audio";

/** cyrb53: small fast 53-bit string hash (same result in the browser and in Node). */
export function hash53(str: string, seed = 0): string {
  let h1 = 0xdeadbeef ^ seed;
  let h2 = 0x41c6ce57 ^ seed;
  for (let i = 0; i < str.length; i++) {
    const ch = str.charCodeAt(i);
    h1 = Math.imul(h1 ^ ch, 2654435761);
    h2 = Math.imul(h2 ^ ch, 1597334677);
  }
  h1 = Math.imul(h1 ^ (h1 >>> 16), 2246822507) ^ Math.imul(h2 ^ (h2 >>> 13), 3266489909);
  h2 = Math.imul(h2 ^ (h2 >>> 16), 2246822507) ^ Math.imul(h1 ^ (h1 >>> 13), 3266489909);
  return (4294967296 * (2097151 & h2) + (h1 >>> 0)).toString(36);
}

/** Storage path of one spoken segment: same text + language = same file, whatever lesson it is in. */
export function audioPath(seg: Pick<Segment, "text" | "lang">): string {
  return `${AUDIO_VERSION}/${seg.lang}/${hash53(`${seg.lang}|${seg.text}`)}.mp3`;
}
