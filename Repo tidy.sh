#!/usr/bin/env bash
set -euo pipefail
# Cool Power Core repository tidy. Run from the repo root. Moves, never deletes.
mkdir -p media archive superseded docs

# Loose images out of the root
find . -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \
  -o -iname '*.webp' -o -iname '*.gif' \) -exec mv -t media/ {} +

# Session archives and gerbers out of the root
find . -maxdepth 1 -type f \( -iname '*.zip' \) -exec mv -t archive/ {} +

# Per-generation agent schemas and data sheets into docs/ per generation
for f in ./cool-power-core-mk*-agent-schema.json ./cool-power-core-mk*-data.xlsx; do
  [ -e "$f" ] || continue
  gen=$(basename "$f" | sed -E 's/^(cool-power-core-[a-z0-9-]+mk[0-9]+-[0-9]+).*/\1/')
  mkdir -p "docs/$gen"
  mv "$f" "docs/$gen/"
done

# Known superseded documents
for f in DEF*dosing*; do [ -e "$f" ] && mv "$f" superseded/; done

echo "Done. Review with: git status"