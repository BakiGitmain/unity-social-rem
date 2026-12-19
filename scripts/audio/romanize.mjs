// Ethiopic → Latin (uroman-style) for the MMS Amharic voice, which was trained on romanized text.
const V = ["e", "u", "i", "a", "e", "", "o"]; // orders 1–7 (6th = consonant only)
// consonant of each 8-slot row from U+1200; null = labialized block (handled below); "" = vowel carrier (አ, ዐ)
const ROWS = ["h","l","h","m","s","r","s","sh","q",null,"q",null,"b","v","t","ch","h",null,"n","ny","","k",null,"kh",null,"w","","z","zh","y","d","d","j","g",null,"g","t","ch","p","ts","ts","f","p"];
const LAB = { 0x1248: "qw", 0x1258: "qw", 0x1288: "hw", 0x12b0: "kw", 0x12c0: "kw", 0x1310: "gw" };
export function romanize(text) {
  let out = "";
  for (const ch of text) {
    const c = ch.codePointAt(0);
    if (c >= 0x1200 && c < 0x1358) {
      const base = c - (c - 0x1200) % 8, ord = (c - 0x1200) % 8;
      if (LAB[base]) { out += LAB[base] + (["e", "", "i", "a", "e", "", "", ""][ord] ?? ""); continue; }
      const cons = ROWS[(c - 0x1200) >> 3];
      if (cons == null) continue;
      if (ord === 7) out += cons + "wa";
      else out += cons === "" ? ["a", "u", "i", "a", "e", "i", "o"][ord] : cons + V[ord];
      continue;
    }
    if (ch === "።" || ch === "፧") out += ". ";
    else if (ch === "፣" || ch === "፤" || ch === "፦") out += ", ";
    else out += ch;
  }
  return out.replace(/\s+/g, " ").trim();
}
