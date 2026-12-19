/**
 * Read-aloud audio generator (run on a PC, never on Vercel):
 *   cd scripts/audio && npm install        (once)
 *   node generate.mjs                       all published lessons, only missing files
 *   node generate.mjs --lesson=4-1          one lesson slug (any subject)
 *   node generate.mjs --lang=am             only one voice (each runs in its own process anyway)
 *   node generate.mjs --dry                 just count what is missing
 *
 * It builds EXACTLY the segments the website reads (src/lib/speech/script.ts, for English, Amharic and Both), makes
 * one MP3 per segment with free open-source voices, and uploads it to the public `lesson-audio` bucket under
 * audioPath(segment). Same text = same file, so re-running only makes what is new or edited.
 *   English: Kokoro-82M (Apache-2.0), voice "af_heart".
 *   Amharic: Meta MMS-TTS amh (CC-BY-NC-4.0, non-commercial), via sherpa-onnx; it reads romanized text.
 * Needs NEXT_PUBLIC_SUPABASE_URL + SUPABASE_SECRET_KEY in ../../.env.local. Never prints the key.
 */
import { readFileSync, existsSync, mkdirSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { createClient } from "@supabase/supabase-js";
import { Mp3Encoder } from "@breezystack/lamejs";
import { sectionSegments, topicSegments, audioPath, AUDIO_BUCKET } from "../../src/lib/speech/script.ts";
import { romanize } from "./romanize.mjs";

const here = dirname(fileURLToPath(import.meta.url));
const args = Object.fromEntries(process.argv.slice(2).map((a) => a.replace(/^--/, "").split("=")).map(([k, v]) => [k, v ?? true]));
const env = Object.fromEntries(
  readFileSync(join(here, "../../.env.local"), "utf8")
    .split(/\r?\n/)
    .filter((l) => l.includes("=") && !l.startsWith("#"))
    .map((l) => [l.slice(0, l.indexOf("=")), l.slice(l.indexOf("=") + 1).trim().replace(/^"|"$/g, "")]),
);
const db = createClient(env.NEXT_PUBLIC_SUPABASE_URL, env.SUPABASE_SECRET_KEY, { auth: { persistSession: false } });

/* ---------- 1. which segments does the site read? ---------- */
let q = db.from("lessons").select("slug, title_en, main_topics, lesson_sections(sort_order, title_en, title_am, icon, blocks)").eq("status", "published");
if (args.lesson) q = q.eq("slug", args.lesson);
const { data: lessons, error } = await q;
if (error) throw new Error(`Could not load lessons: ${error.message}`);
const wanted = new Map(); // path → segment
for (const l of lessons) {
  const sections = [...l.lesson_sections].sort((a, b) => a.sort_order - b.sort_order).map((s, i) => ({ id: String(i), ...s }));
  for (const lang of ["en", "am", "both"]) {
    for (const seg of [...sectionSegments(sections, lang), ...topicSegments(l.main_topics ?? [], lang)]) wanted.set(audioPath(seg), seg);
  }
}

/* ---------- 2. what is already uploaded? ---------- */
const have = new Set();
for (const folder of ["v1/en", "v1/am"]) {
  for (let offset = 0; ; offset += 1000) {
    const { data, error: e } = await db.storage.from(AUDIO_BUCKET).list(folder, { limit: 1000, offset });
    if (e) throw new Error(`Could not list ${folder}: ${e.message}`);
    data.forEach((f) => have.add(`${folder}/${f.name}`));
    if (data.length < 1000) break;
  }
}
const todo = [...wanted].filter(([p, seg]) => !have.has(p) && (!args.lang || seg.lang === args.lang));
const chars = (lang) => todo.filter(([, s]) => s.lang === lang).reduce((n, [, s]) => n + s.text.length, 0);
console.log(`${lessons.length} lessons · ${wanted.size} segments · ${have.size} uploaded · ${todo.length} to make (en ${chars("en")} chars, am ${chars("am")} chars)`);
if (args.dry || !todo.length) process.exit(0);
// Kokoro and sherpa-onnx ship different onnxruntime builds that cannot live in one process: one child per language.
if (!args.lang) {
  const { spawnSync } = await import("node:child_process");
  for (const lang of ["en", "am"]) {
    if (!todo.some(([, s]) => s.lang === lang)) continue;
    const r = spawnSync(process.execPath, [fileURLToPath(import.meta.url), ...process.argv.slice(2), `--lang=${lang}`], { stdio: "inherit" });
    if (r.status) process.exit(r.status);
  }
  process.exit(0);
}

/* ---------- 3. voices (models download once into the Hugging Face cache / ./models) ---------- */
let kokoro, sherpaTts;
async function english(text) {
  if (!kokoro) {
    const { KokoroTTS } = await import("kokoro-js");
    kokoro = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
  }
  const a = await kokoro.generate(text, { voice: "af_heart" });
  return { samples: a.audio, rate: a.sampling_rate };
}

const AM_MODEL = join(here, "models/mms-tts-amh");
async function amharic(text) {
  if (!sherpaTts) {
    if (!existsSync(join(AM_MODEL, "model.onnx"))) {
      mkdirSync(AM_MODEL, { recursive: true });
      for (const f of ["model.onnx", "tokens.txt"]) {
        const r = await fetch(`https://huggingface.co/hadamard-2/mms-tts-amh-onnx/resolve/main/${f}`);
        if (!r.ok) throw new Error(`download ${f}: ${r.status}`);
        writeFileSync(join(AM_MODEL, f), Buffer.from(await r.arrayBuffer()));
      }
    }
    const sherpa = (await import("sherpa-onnx-node")).default;
    sherpaTts = new sherpa.OfflineTts({ model: { vits: { model: join(AM_MODEL, "model.onnx"), tokens: join(AM_MODEL, "tokens.txt") }, numThreads: 2, provider: "cpu", debug: false }, maxNumSentences: 1 });
  }
  const a = sherpaTts.generate({ text: romanize(amNumbers(text)), sid: 0, speed: 1.0 });
  return { samples: a.samples, rate: a.sampleRate };
}

/** Digits inside Amharic text → Amharic words (the Amharic voice only knows letters). */
const ONES = ["", "አንድ", "ሁለት", "ሦስት", "አራት", "አምስት", "ስድስት", "ሰባት", "ስምንት", "ዘጠኝ"];
const TENS = ["", "አሥር", "ሃያ", "ሠላሳ", "አርባ", "ሃምሳ", "ስልሳ", "ሰባ", "ሰማንያ", "ዘጠና"];
function amInt(n) {
  if (n === 0) return "ዜሮ";
  const parts = [];
  for (const [size, word] of [[1e6, "ሚሊዮን"], [1e3, "ሺህ"], [100, "መቶ"]]) {
    const k = Math.floor(n / size);
    if (k) parts.push(`${k === 1 && size < 1e6 ? "" : amInt(k) + " "}${word}`.trim());
    n %= size;
  }
  if (n >= 10) parts.push(TENS[Math.floor(n / 10)]);
  if (n % 10) parts.push(ONES[n % 10]);
  return parts.join(" ");
}
function amNumbers(text) {
  return text
    .replace(/(\d+)\s*%/g, (_, d) => `${d} በመቶ`)
    .replace(/(\d[\d,]*)(?:\.(\d+))?/g, (_, i, dec) => amInt(Number(i.replace(/,/g, ""))) + (dec ? ` ነጥብ ${[...dec].map((c) => amInt(Number(c))).join(" ")}` : ""));
}

/* ---------- 4. MP3 + upload ---------- */
function mp3(samples, rate) {
  const enc = new Mp3Encoder(1, rate, rate >= 22050 ? 48 : 32);
  const pcm = new Int16Array(samples.length);
  for (let i = 0; i < samples.length; i++) pcm[i] = Math.max(-32768, Math.min(32767, Math.round(samples[i] * 32767)));
  const out = [];
  for (let i = 0; i < pcm.length; i += 1152) {
    const b = enc.encodeBuffer(pcm.subarray(i, i + 1152));
    if (b.length) out.push(Buffer.from(b));
  }
  const end = enc.flush();
  if (end.length) out.push(Buffer.from(end));
  return Buffer.concat(out);
}

const t0 = Date.now();
let done = 0, failed = 0, bytes = 0;
for (const [path, seg] of todo) {
  try {
    const { samples, rate } = seg.lang === "en" ? await english(seg.text) : await amharic(seg.text);
    if (!samples.length) throw new Error("empty audio");
    const file = mp3(samples, rate);
    const { error: e } = await db.storage.from(AUDIO_BUCKET).upload(path, file, { contentType: "audio/mpeg", cacheControl: "31536000", upsert: true });
    if (e) throw new Error(e.message);
    bytes += file.length;
    done++;
  } catch (err) {
    failed++;
    console.log(`  ✗ ${path} (${seg.lang}): ${String(err?.message ?? err).slice(0, 120)}`);
  }
  if ((done + failed) % 25 === 0 || done + failed === todo.length) {
    const s = (Date.now() - t0) / 1000;
    console.log(`${done + failed}/${todo.length} · ${failed} failed · ${(bytes / 1e6).toFixed(1)} MB · ${Math.round(s)} s (~${Math.round((s / (done + failed)) * (todo.length - done - failed) / 60)} min left)`);
  }
}
console.log(`Done: ${done} uploaded, ${failed} failed.`);
