#!/usr/bin/env bash
# One-way copy of the Obsidian vault into content/ (the vault stays the source of truth).
# Skips .obsidian/, private/ and templates/ folders, and empty notes.
# The note named in HOME_NOTE is published as the home page (index.md) when the vault has no index.md.
set -euo pipefail

VAULT="${VAULT:-$HOME/Documents/OpenResearch}"
HOME_NOTE="${HOME_NOTE:-0.1 Welcome.md}"
DEST="$(cd "$(dirname "$0")/.." && pwd)/content"

[ -d "$VAULT" ] || { echo "Vault not found: $VAULT" >&2; exit 1; }

rsync -a --delete \
  --exclude '.obsidian/' --exclude '.trash/' --exclude '.DS_Store' \
  --exclude 'private/' --exclude 'templates/' \
  "$VAULT"/ "$DEST"/

# Drop empty notes (nothing to publish yet).
find "$DEST" -name '*.md' -type f | while IFS= read -r f; do
  if [ -z "$(tr -d '[:space:]' < "$f")" ]; then
    rm "$f"
    echo "skipped empty: ${f#$DEST/}"
  fi
done

# Use the home note as the site's home page.
if [ ! -f "$DEST/index.md" ] && [ -f "$DEST/$HOME_NOTE" ]; then
  {
    if ! head -1 "$DEST/$HOME_NOTE" | grep -q '^---$'; then
      printf -- '---\ntitle: Welcome\n---\n\n'
    fi
    cat "$DEST/$HOME_NOTE"
  } > "$DEST/index.md"
  rm "$DEST/$HOME_NOTE"
  echo "home page: $HOME_NOTE -> index.md"
fi
echo "synced $(find "$DEST" -name '*.md' | wc -l | tr -d ' ') notes from $VAULT"
