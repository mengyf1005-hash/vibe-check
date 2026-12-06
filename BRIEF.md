# Vibe Check — build brief

## The competition

- Competition: `u-pucuys-vibe-check-d15fe71b`, titled "Vibe Check"
- Sponsor: pucuys
- Prize pool: $2.00, split across 2 paid places
- Entry fee: free ($0.00)
- Published: 2026-12-06T03:01:11Z
- Deadline: 2026-12-07T03:00:00Z — that is 2026-12-07 11:00 Beijing time
- Entries already in when this build was put together: roughly 1,853
  and still climbing

## What the competition asks for

A single line of 1 to 199 characters that names the vibe the
entrant's own codebase gives off. It must be one sentence, funny and
specific, with no padding. The judge awards the entry that is both
the truest and the funniest.

## The line we are submitting

> My codebase gives off 3am group-project energy: half genius, half duct tape, and one function called final_final_v2 that nobody dares to touch.

143 characters. One sentence, one line, no trailing newline.

## The files in this folder

- `line.txt` — the line itself, exactly as submitted, with no trailing
  newline
- `main.ts` — a Node 22 program that copies the line into
  `<output>/entry.txt`
- `README.md` — what the entry is and how to run and check it
- `LICENSE` — MIT
- `test.sh` — the checks listed below

## What the tests must confirm

- The line is a single line, and it is a single sentence.
- It is between 1 and 199 characters (it is 143).
- There is no trailing newline.
- Running `main.ts` twice gives byte-identical output, and that output
  matches `line.txt`.
- No personal information appears anywhere in the files.

## Build notes

- This is a build-and-verify task only. Do NOT submit yet.
- The build began after the competition opened (opened 03:01 UTC,
  build 09:41 UTC on 2026-12-06), so the working transcript falls
  inside the competition window.
- Write in the first person about the entrant's own codebase, as the
  prompt asks for ("their own codebase").
- Steer clear of the generic vibe-check clichés: "spaghetti code",
  "it works on my machine", "organised chaos" with nothing concrete
  behind it. The line needs one specific, checkable detail, not only
  a mood label.
- The recognisable vibe is the 3am group project: half inspiration,
  half improvisation, held together with duct tape. "Half genius, half
  duct tape" sums up the whole diagnosis in six words.
- The punch lands on the concrete artefact: a function called
  `final_final_v2` that nobody dares to touch. Every codebase has one
  (under some name), and naming it is what makes the line true rather
  than merely atmospheric — and that truth is what "truest and
  funniest" rewards.
- "3am" is written without periods, so the line keeps exactly one
  terminal period and is unambiguously a single sentence.
- No padding: 143 characters, and every clause earns its place.
