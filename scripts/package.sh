#!/usr/bin/env bash
# Rebuild one zip per skill in dist/, leaving out personal files.
# Each zip holds the skill folder at its top level, as Claude expects.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"

for dir in "$root"/skills/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || { echo "skip $name (no SKILL.md)"; continue; }
  rm -f "$root/dist/$name.zip"
  (cd "$root/skills" && zip -r -q "$root/dist/$name.zip" "$name" \
     -x "$name/reader-log.md" "$name/README.md" "*/.DS_Store")
  echo "built dist/$name.zip"
done
