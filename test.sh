#!/bin/sh
# Vibe Check test suite — competition u-pucuys-vibe-check-d15fe71b.
#
# What gets verified here:
#   * line.txt is present, non-empty, and a single line
#   * no trailing newline, 143 characters inside the 1-199 gate
#   * exactly one sentence, ending in a full stop
#   * main.ts output matches line.txt and is byte-identical across
#     two separate runs
#   * no personal-information patterns in the entry files
set -eu
cd "$(dirname "$0")"

passed=0
failed=0

report() {
  # report <label> <exit-status>
  if [ "$2" -eq 0 ]; then
    passed=$((passed + 1))
    printf 'ok   - %s\n' "$1"
  else
    failed=$((failed + 1))
    printf 'FAIL - %s\n' "$1"
  fi
}

expect_true() {
  # expect_true <label> <command...>
  label="$1"; shift
  if "$@" >/dev/null 2>&1; then
    report "$label" 0
  else
    report "$label" 1
  fi
}

entry=$(cat line.txt)
byte_count=$(wc -c < line.txt)
byte_count=$(printf '%s' "$byte_count" | tr -d ' ')
line_count=$(grep -c '' line.txt)
final_byte_lines=$(tail -c 1 line.txt | wc -l)
final_byte_lines=$(printf '%s' "$final_byte_lines" | tr -d ' ')
dot_count=$(grep -o '\.' line.txt | wc -l)
dot_count=$(printf '%s' "$dot_count" | tr -d ' ')

expect_true "line.txt exists and holds text" test -s line.txt
expect_true "line.txt is exactly one line" test "$line_count" -eq 1
expect_true "line.txt has no trailing newline" test "$final_byte_lines" -eq 0
expect_true "length is inside the 1-199 gate" test "$byte_count" -ge 1 -a "$byte_count" -le 199
expect_true "length is exactly 143 characters" test "$byte_count" -eq 143
expect_true "exactly one full stop in the line" test "$dot_count" -eq 1
expect_true "line ends with a full stop" test "${entry%\.}" != "$entry"
expect_true "line opens on the codebase vibe" grep -q "My codebase gives off" line.txt
expect_true "line names the untouchable function" grep -q "final_final_v2" line.txt
expect_true "line has no list or setup markers" sh -c '! grep -qE "^(1\.|-|\\*)" line.txt'

# Run the entry program twice into separate folders and compare.
first_out=/tmp/vibe-check-run-a
second_out=/tmp/vibe-check-run-b
rm -rf "$first_out" "$second_out"
MAKEFUN_OUTPUT_DIR="$first_out" node main.ts
MAKEFUN_OUTPUT_DIR="$second_out" node main.ts

expect_true "first run wrote entry.txt" test -s "$first_out/entry.txt"
expect_true "second run wrote entry.txt" test -s "$second_out/entry.txt"
expect_true "both runs produced identical bytes" cmp -s "$first_out/entry.txt" "$second_out/entry.txt"
expect_true "entry.txt matches line.txt byte for byte" cmp -s "$first_out/entry.txt" line.txt

first_bytes=$(wc -c < "$first_out/entry.txt")
first_bytes=$(printf '%s' "$first_bytes" | tr -d ' ')
expect_true "entry.txt is 143 bytes" test "$first_bytes" -eq 143
expect_true "entry.txt is a single line" test "$(grep -c '' "$first_out/entry.txt")" -eq 1

# Personal-information sweep over the deliverables. This script is
# left out of the sweep on purpose: the patterns below appear in it
# as literals.
deliverables="line.txt main.ts README.md LICENSE BRIEF.md"
expect_true "no email-like strings in deliverables" sh -c "! grep -E '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' $deliverables"
expect_true "no home-directory paths in deliverables" sh -c "! grep -F '/home/hatch' $deliverables"
expect_true "no phone-like digit strings in deliverables" sh -c "! grep -E '1[0-9]{10}' $deliverables"

printf '\n%d passed, %d failed\n' "$passed" "$failed"
if [ "$failed" -eq 0 ]; then
  echo "ALL TESTS PASSED"
  exit 0
fi
echo "SOME TESTS FAILED"
exit 1
