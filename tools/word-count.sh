#!/usr/bin/env bash
# Check thesis-submission.pdf against the 60,000 word limit, using the command
# the Department of Computer Science and Technology recommends:
#   https://www.cst.cam.ac.uk/local/phd/writingup
# This counts the whole PDF, including the bibliography, which the limit excludes.
set -euo pipefail
cd "$(dirname "$0")/.."

LIMIT=60000

latexmk thesis-submission.tex >/dev/null 2>&1 || { echo "error: build failed; run 'make submission'" >&2; exit 2; }

words=$(ps2ascii thesis-submission.pdf | wc -w | tr -d ' ')
[ "$words" -gt 0 ] || { echo "error: no text found in the PDF" >&2; exit 2; }
echo "Word count: $words (limit $LIMIT)"

if [ "$words" -lt "$LIMIT" ]; then
  echo "OK: $((LIMIT - words)) words to spare"
else
  echo "OVER the limit" >&2
  exit 1
fi
