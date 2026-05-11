#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

OUT="book.md"
: > "$OUT"

FILES=(
  00-intro.md
  01-clutter.md
  02-active-voice.md
  03-positive-form.md
  04-specific-concrete.md
  05-paragraph-emphasis.md
  06-markdown.md
  07-case-study.md
  08-guide.md
  09-data-report.md
  10-hub-page.md
  11-region-page.md
)

first=1
for f in "${FILES[@]}"; do
  if [ $first -eq 0 ]; then
    printf '\n\n<div style="page-break-before: always;"></div>\n\n' >> "$OUT"
  fi
  cat "$f" >> "$OUT"
  first=0
done

echo "wrote $OUT ($(wc -l < "$OUT") lines)"
