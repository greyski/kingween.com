#!/usr/bin/env bash
# Re-copy the D6 web build into public/d6/. Run after changing the game, then deploy.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="${1:-$HOME/GitHub/D6/web}"
DEST="$ROOT/public/d6"

[ -f "$SRC/index.html" ] || { echo "no D6 web build at $SRC" >&2; exit 1; }

mkdir -p "$DEST"
# daily.json is generated into this repo by the d6-daily workflow; --delete
# would otherwise wipe today's puzzle.
rsync -a --delete \
  --exclude 'test/' --exclude 'run.sh' --exclude 'README.md' --exclude 'daily.json' \
  "$SRC/" "$DEST/"

echo "synced $SRC -> $DEST"
git -C "$ROOT" status --short public/d6
