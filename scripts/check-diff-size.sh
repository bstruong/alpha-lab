#!/usr/bin/env bash
# Fail if git diff vs base exceeds MAX LOC (insertions + deletions).
set -euo pipefail

BASE="${1:-}"
if [[ -z "$BASE" ]]; then
  echo "usage: $0 <base-ref>" >&2
  exit 2
fi

MAX="${MAX:-150}"
stat="$(git diff "$BASE" --shortstat)"
# e.g. " 3 files changed, 40 insertions(+), 2 deletions(-)"
ins="$(echo "$stat" | grep -oE '[0-9]+ insertions?' | grep -oE '[0-9]+' || echo 0)"
del="$(echo "$stat" | grep -oE '[0-9]+ deletions?' | grep -oE '[0-9]+' || echo 0)"
total=$((ins + del))

echo "diff vs ${BASE}: ${ins} insertions, ${del} deletions (total ${total}; max ${MAX})"
if (( total > MAX )); then
  echo "FAIL: diff size ${total} exceeds MAX=${MAX}" >&2
  exit 1
fi
