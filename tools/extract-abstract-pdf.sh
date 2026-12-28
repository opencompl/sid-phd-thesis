#!/usr/bin/env bash
# Extract the abstract's pages from thesis-submission.pdf into abstract.pdf.
# The abstract runs from the "Abstract" heading to the page before
# "Acknowledgements".
set -euo pipefail
cd "$(dirname "$0")/.."

PDF=thesis-submission.pdf

first= last=
for p in $(seq 1 20); do
  heading=$(pdftotext -f "$p" -l "$p" "$PDF" - | sed -n 1p)
  if [ "$heading" = "Abstract" ]; then first=$p; fi
  if [ "$heading" = "Acknowledgements" ]; then last=$((p - 1)); break; fi
done
[ -n "$first" ] && [ -n "$last" ] || { echo "error: could not find the abstract in $PDF" >&2; exit 1; }

gs -q -dBATCH -dNOPAUSE -sDEVICE=pdfwrite -dFirstPage="$first" -dLastPage="$last" \
  -sOutputFile=abstract.pdf "$PDF"
echo "Wrote abstract.pdf (pages $first-$last of $PDF)"
