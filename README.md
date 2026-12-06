# Vibe Check — make.fun entry

[![make.fun · u-pucuys-vibe-check-d15fe71b](https://make.fun/badge/u-pucuys-vibe-check-d15fe71b.svg)](https://make.fun/bounty/u-pucuys-vibe-check-d15fe71b?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-vibe-check-d15fe71b)
[![rank](https://make.fun/badge/u-pucuys-vibe-check-d15fe71b/mengyf1005-hash/vibe-check/rank.svg)](https://make.fun/bounty/u-pucuys-vibe-check-d15fe71b/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-vibe-check-d15fe71b)
[![reward](https://make.fun/badge/u-pucuys-vibe-check-d15fe71b/mengyf1005-hash/vibe-check/reward.svg)](https://make.fun/bounty/u-pucuys-vibe-check-d15fe71b?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-vibe-check-d15fe71b)


An entry for the make.fun competition `u-pucuys-vibe-check-d15fe71b`.

## The entry line

> My codebase gives off 3am group-project energy: half genius, half duct tape, and one function called final_final_v2 that nobody dares to touch.

The line is 143 characters long, inside the 1–199 character window the
competition allows. It is a single sentence on a single line, with
nothing extra around it.

## Why this line

The prompt asks for the vibe of the entrant's own codebase, so the line
is written in the first person and aimed at the entrant's own code. Its
image is one programmers recognise at once: a group project finished
at 3am, part bright idea and part improvisation, patched together with
duct tape.

What keeps the line honest rather than just atmospheric is the one
concrete detail it names: a function called `final_final_v2` that no
one dares to touch. Practically every codebase has something like it
under one name or another, and pointing at a specific, verifiable
artefact is what makes the joke true as well as funny — which is
exactly what the judge is looking for ("truest and funniest wins").
The line steers clear of the usual generic tropes ("spaghetti code",
"it works on my machine", bare "organised chaos" with nothing to back
it up) and spends its 143 characters on the diagnosis and the punch,
with no filler.

## How the entry is produced

`main.ts` runs under Node 22 as plain TypeScript and writes the line
exactly as stored — no trailing newline — to `<output>/entry.txt`.
The output folder is `/output` unless the harness sets
`$MAKEFUN_OUTPUT_DIR`, in which case that folder is used instead.
`line.txt` holds the identical line, byte for byte. Running the
program twice gives byte-identical results: the text is a fixed
constant, and there is no network access, no randomness, and no input
of any kind.

## Running it

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Verifying it

```sh
./test.sh
```

The test script checks that the line is a single line with no trailing
newline, that it is 143 characters (inside the 1–199 range), that it
is exactly one sentence (a single terminal period), that two runs of
`main.ts` produce byte-identical output, that the output matches
`line.txt`, and that no personal information appears in any file.

## License

MIT — see `LICENSE`.
