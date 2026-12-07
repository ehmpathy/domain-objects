#!/bin/bash
######################################################################
# .what = list every line the pre-commit timestamp check would halt on,
#         across all files a `--unstaged include` commit would carry
#         (staged, modified, untracked-not-ignored)
#
# .why  = .husky/check.timestamps.sh halts on the first match only; one
#         commit attempt per hit is slow. this reuses the hook's own
#         pattern, so it can never drift from what the hook enforces
#
# usage:
#   rhx timestamps.scan
#
# guarantee:
#   - reads only; edits naught
#   - exit 0 = no hit · exit 2 = hits listed as file:line
######################################################################
set -eu

if [ "${1:-}" = "--help" ] || [ "${1:-}" = "-h" ]; then
  sed -n '3,17p' "$0"
  exit 0
fi

HOOK='.husky/check.timestamps.sh'
if [ ! -f "$HOOK" ]; then
  echo "✋ ConstraintError: $HOOK not found; run from the repo root" >&2
  exit 2
fi

# load the hook's pattern vars only (all lines up to DURATION_PATTERN), never its scan loop
eval "$(sed -n '1,/^DURATION_PATTERN=/p' "$HOOK" | sed '/^set -eu$/d')"

HITS=$(
  { git diff --cached --no-renames --name-only --diff-filter=ACMT; git ls-files -m; git ls-files -o --exclude-standard; } \
    | sort -u \
    | while IFS= read -r file; do
        [ -f "$file" ] || continue
        LC_ALL=C sed -E "s/$DURATION_PATTERN/\1/g" "$file" \
          | { LC_ALL=C grep -nIE "$TIMESTAMP_PATTERN" || true; } \
          | cut -d: -f1 \
          | sed "s|^|$file:|"
      done
)

echo "🐢 sweet"
echo ""
echo "🐚 timestamps.scan"
if [ -z "$HITS" ]; then
  echo "   └─ hits: 0"
  exit 0
fi
echo "   ├─ hits: $(printf '%s\n' "$HITS" | wc -l | tr -d ' ')"
echo "   └─ lines"
printf '%s\n' "$HITS" | sed 's|^|      ├─ |'
exit 2
