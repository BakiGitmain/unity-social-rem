"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { Pause, Play, Square, Volume2 } from "lucide-react";
import type { Lang, LessonSection, MainTopic } from "@/lib/types";
import type { Locale } from "@/lib/locale";
import { t } from "@/lib/site-i18n";
import { playable, sectionSegments, topicSegments, type Segment, type SpeechLang } from "@/lib/speech/script";

type View = "learn" | "all" | "topics";
type State = "idle" | "playing" | "paused";

const RATES = [1, 1.25, 0.8] as const;
const RATE_KEY = "usr-read-rate";

/** Best voice per language: a natural / online voice when the device has one. */
function chooseVoice(voices: SpeechSynthesisVoice[], lang: SpeechLang): SpeechSynthesisVoice | null {
  const mine = voices.filter((v) => v.lang.toLowerCase().startsWith(lang));
  if (!mine.length) return null;
  const score = (v: SpeechSynthesisVoice) =>
    (/natural|neural|online/i.test(v.name) ? 4 : 0) +
    (/google|aria|jenny|samantha|mekdes|ameha/i.test(v.name) ? 2 : 0) +
    (lang === "en" && /en[-_](us|gb)/i.test(v.lang) ? 1 : 0);
  return [...mine].sort((a, b) => score(b) - score(a))[0] ?? null;
}

const clearMark = () => document.querySelectorAll(".speak-now").forEach((e) => e.classList.remove("speak-now"));

/** Highlight what is being read and keep it on screen. */
function mark(seg: Segment) {
  const part = document.querySelector<HTMLElement>(`[data-speak-part="${seg.part}"]`);
  if (!part) return;
  const el =
    seg.block < 0
      ? part.querySelector<HTMLElement>("h2, h3")
      : ((part.querySelector("[data-speak-blocks]")?.children[seg.block] as HTMLElement | undefined) ?? null);
  if (!el || el.classList.contains("speak-now")) return;
  clearMark();
  el.classList.add("speak-now");
  const r = el.getBoundingClientRect();
  if (r.top < 150 || r.bottom > window.innerHeight - 90) {
    const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    window.scrollTo({ top: Math.max(0, r.top + window.scrollY - window.innerHeight * 0.3), behavior: reduce ? "auto" : "smooth" });
  }
}

/**
 * Speaker button on the study page: reads the notes (Learn: the current part; Read all: from the part on screen to
 * the end) or the Main Topics, using the browser's own voices (free, works offline, nothing is sent anywhere).
 * English and Amharic sentences get their own voice; without an Amharic voice the English notes are read.
 */
export function ReadAloud({
  view,
  part,
  sections,
  topics,
  lang,
  locale,
}: {
  view: View;
  /** Learn: the part on screen. Read all: where to start. */
  part: number;
  sections: LessonSection[];
  topics: MainTopic[];
  lang: Lang;
  locale: Locale;
}) {
  const [supported, setSupported] = useState(false);
  const [state, setState] = useState<State>("idle");
  const [rateIdx, setRateIdx] = useState(0);
  const [notice, setNotice] = useState(false);
  const voices = useRef<SpeechSynthesisVoice[]>([]);
  const run = useRef(0);
  const segs = useRef<Segment[]>([]);
  const at = useRef(0);
  const rate = useRef<number>(RATES[0]);
  const how = useRef<{ lang: Lang; hasAm: boolean }>({ lang: "en", hasAm: false });
  const amUi = locale === "am" ? "am" : "";

  useEffect(() => {
    if (typeof window === "undefined" || !("speechSynthesis" in window)) return;
    // eslint-disable-next-line react-hooks/set-state-in-effect
    setSupported(true);
    const saved = Number(localStorage.getItem(RATE_KEY));
    const i = RATES.findIndex((r) => r === saved);
    if (i > 0) {
      setRateIdx(i);
      rate.current = RATES[i];
    }
    const runs = run; // the chain counter (not a DOM node): bump it on unmount so no queued sentence starts
    const load = () => (voices.current = speechSynthesis.getVoices());
    load();
    speechSynthesis.addEventListener("voiceschanged", load);
    return () => {
      speechSynthesis.removeEventListener("voiceschanged", load);
      runs.current++;
      speechSynthesis.cancel();
      clearMark();
    };
  }, []);

  const speakAt = useCallback((first: number, myRun: number) => {
    // One utterance per segment; each one starts the next when it ends. A newer run (pause, stop, restart) ends this chain.
    const step = (i: number) => {
      if (myRun !== run.current) return;
      const seg = segs.current[i];
      if (!seg) {
        run.current++;
        setState("idle");
        clearMark();
        return;
      }
      at.current = i;
      const u = new SpeechSynthesisUtterance(seg.text);
      const voice = chooseVoice(voices.current, seg.lang);
      if (voice) u.voice = voice;
      u.lang = voice?.lang ?? (seg.lang === "am" ? "am-ET" : "en-US");
      u.rate = rate.current;
      u.onstart = () => myRun === run.current && mark(seg);
      u.onend = () => step(i + 1);
      u.onerror = (e) => {
        if (e.error === "interrupted" || e.error === "canceled") return;
        step(i + 1);
      };
      speechSynthesis.speak(u);
    };
    step(first);
  }, []);

  /** Cancel whatever is speaking, then speak from segment i (short delay: Chrome drops a speak() right after cancel()). */
  const playFrom = useCallback(
    (i: number) => {
      const myRun = ++run.current;
      speechSynthesis.cancel();
      setState("playing");
      setTimeout(() => speakAt(i, myRun), 60);
    },
    [speakAt],
  );

  const stop = useCallback(() => {
    run.current++;
    if (typeof window !== "undefined" && "speechSynthesis" in window) speechSynthesis.cancel();
    setState("idle");
    clearMark();
  }, []);

  const start = () => {
    if (!voices.current.length) voices.current = speechSynthesis.getVoices();
    const hasAm = voices.current.some((v) => v.lang.toLowerCase().startsWith("am"));
    const readLang: Lang = !hasAm && lang !== "en" ? "en" : lang;
    setNotice(!hasAm && lang !== "en");
    how.current = { lang: readLang, hasAm };
    const all =
      view === "topics"
        ? topicSegments(topics, readLang)
        : view === "learn"
          ? sectionSegments(sections.slice(part, part + 1), readLang, part)
          : sectionSegments(sections, readLang);
    segs.current = playable(all, hasAm);
    if (!segs.current.length) return;
    const from = view === "all" ? Math.max(0, segs.current.findIndex((s) => s.part >= part)) : 0;
    playFrom(from);
  };

  // Stop when the page changes under the reader (tab, notes mode, language).
  useEffect(() => stop, [view, lang, stop]);
  // Learn mode: Next / Back while reading → read the new part.
  const playing = state === "playing";
  const lastPart = useRef(part);
  useEffect(() => {
    if (view !== "learn" || lastPart.current === part) return;
    lastPart.current = part;
    // eslint-disable-next-line react-hooks/set-state-in-effect
    if (!playing) return stop();
    const id = setTimeout(() => {
      segs.current = playable(sectionSegments(sections.slice(part, part + 1), how.current.lang, part), how.current.hasAm);
      playFrom(0);
    }, 450); // after the slide animation, so the highlight finds the new part
    return () => clearTimeout(id);
  }, [part, view, playing, sections, playFrom, stop]);

  useEffect(() => {
    if (!notice) return;
    const id = setTimeout(() => setNotice(false), 7000);
    return () => clearTimeout(id);
  }, [notice]);

  const cycleRate = () => {
    const i = (rateIdx + 1) % RATES.length;
    setRateIdx(i);
    rate.current = RATES[i];
    localStorage.setItem(RATE_KEY, String(RATES[i]));
    if (state === "playing") playFrom(at.current);
  };

  if (!supported) return null;

  const btn = "grid size-9 place-items-center rounded-full text-ink transition-colors hover:bg-ink/[0.06]";

  return (
    <div className="relative">
      <AnimatePresence initial={false} mode="popLayout">
        {state === "idle" ? (
          <motion.button
            key="speak"
            type="button"
            onClick={start}
            initial={{ opacity: 0, scale: 0.9 }}
            animate={{ opacity: 1, scale: 1 }}
            exit={{ opacity: 0, scale: 0.9 }}
            whileTap={{ scale: 0.92 }}
            aria-label={t(locale, "readAloud")}
            title={t(locale, "readAloud")}
            className="grid size-11 place-items-center rounded-full border border-line bg-surface text-ink transition-colors hover:text-accent"
          >
            <Volume2 className="size-5" aria-hidden />
          </motion.button>
        ) : (
          <motion.div
            key="controls"
            initial={{ opacity: 0, scale: 0.95 }}
            animate={{ opacity: 1, scale: 1 }}
            exit={{ opacity: 0, scale: 0.95 }}
            className="flex h-11 items-center gap-0.5 rounded-full border border-line bg-surface px-1"
            role="group"
            aria-label={t(locale, "readAloud")}
          >
            <span className="flex h-4 items-end gap-[3px] px-2 text-accent" aria-hidden>
              {[0, 1, 2].map((b) => (
                <span key={b} className={`speak-bar w-[3px] rounded-full bg-current ${playing ? "" : "paused"}`} style={{ animationDelay: `${b * 0.15}s` }} />
              ))}
            </span>
            {playing ? (
              <button type="button" onClick={() => { run.current++; speechSynthesis.cancel(); setState("paused"); }} aria-label={t(locale, "pauseReading")} title={t(locale, "pauseReading")} className={btn}>
                <Pause className="size-4" aria-hidden />
              </button>
            ) : (
              <button type="button" onClick={() => playFrom(at.current)} aria-label={t(locale, "resumeReading")} title={t(locale, "resumeReading")} className={btn}>
                <Play className="size-4" aria-hidden />
              </button>
            )}
            <button
              type="button"
              onClick={cycleRate}
              aria-label={`${t(locale, "readingSpeed")}: ${RATES[rateIdx]}×`}
              title={t(locale, "readingSpeed")}
              className="h-9 min-w-11 rounded-full px-2 text-sm font-semibold text-muted tabular-nums transition-colors hover:bg-ink/[0.06] hover:text-ink"
            >
              {RATES[rateIdx]}×
            </button>
            <button type="button" onClick={stop} aria-label={t(locale, "stopReading")} title={t(locale, "stopReading")} className={btn}>
              <Square className="size-3.5 fill-current" aria-hidden />
            </button>
          </motion.div>
        )}
      </AnimatePresence>
      <AnimatePresence>
        {notice && (
          <motion.p
            role="status"
            initial={{ opacity: 0, y: -4 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -4 }}
            className={`absolute top-full right-0 z-30 mt-2 w-64 rounded-2xl bg-ink px-3.5 py-2.5 text-xs leading-relaxed text-white shadow-lg ${amUi}`}
          >
            {t(locale, "noAmharicVoice")}
          </motion.p>
        )}
      </AnimatePresence>
    </div>
  );
}
