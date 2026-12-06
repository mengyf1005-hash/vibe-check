// Vibe Check — entry for u-pucuys-vibe-check-d15fe71b
//
// What it does: takes the one-line entry stored in line.txt and writes
// it, unchanged, to <output>/entry.txt. The output directory comes from
// the MAKEFUN_OUTPUT_DIR environment variable when the harness sets it,
// and defaults to /output otherwise.
//
// Nothing here varies between runs: the text is read from a fixed file,
// there is no network access, no random values, and no use of the clock,
// so repeated runs produce byte-identical output.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// line.txt sits next to this script; resolve it relative to the script
// itself so the entry works no matter where it is launched from.
const scriptDir = dirname(fileURLToPath(import.meta.url));
const entryLine = readFileSync(join(scriptDir, "line.txt"), "utf8");

// Fail-fast guard: the entry must be a single non-empty line, within
// the 1-199 character gate, ending with a period. Throw before any
// file is written so a bad line.txt can never produce a bad entry.
if (
  entryLine.length === 0 ||
  entryLine.length > 199 ||
  entryLine.includes("\n") ||
  entryLine.includes("\r") ||
  !entryLine.endsWith(".")
) {
  throw new Error(
    `Invalid entry line (${entryLine.length} chars): must be a single non-empty line of 1-199 characters ending with a period.`,
  );
}

const outputDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outputDir, { recursive: true });
writeFileSync(join(outputDir, "entry.txt"), entryLine, "utf8");
