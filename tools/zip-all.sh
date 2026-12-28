#!/usr/bin/env bash
# Zip all files into thesis.zip, including thesis-submission.pdf.
# Leaves out the draft thesis.pdf, build artifacts, and git history.
set -euo pipefail
cd "$(dirname "$0")/.."

latexmk thesis-submission.tex

rm -f thesis.zip
{
  git ls-files --recurse-submodules
  git ls-files --others --exclude-standard
  echo thesis-submission.pdf
} | zip -q -y thesis.zip -@

echo "Wrote $PWD/thesis.zip"
