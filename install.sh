#!/usr/bin/env bash
# Copia os agentes, skills e comandos deste kit para ~/.claude (ou $CLAUDE_CONFIG_DIR).
# Por padrão não sobrescreve nada; use --force para sobrescrever.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/.claude"
DEST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
FORCE=0
[ "${1:-}" = "--force" ] && FORCE=1

copied=0; skipped=0
for kind in agents commands; do
  mkdir -p "$DEST/$kind"
  for f in "$SRC/$kind"/*.md; do
    target="$DEST/$kind/$(basename "$f")"
    if [ -e "$target" ] && [ "$FORCE" -eq 0 ]; then
      echo "pulado (já existe): $target"; skipped=$((skipped+1))
    else
      cp "$f" "$target"; echo "copiado: $target"; copied=$((copied+1))
    fi
  done
done

mkdir -p "$DEST/skills"
for d in "$SRC/skills"/*/; do
  name="$(basename "$d")"
  target="$DEST/skills/$name"
  if [ -e "$target" ] && [ "$FORCE" -eq 0 ]; then
    echo "pulado (já existe): $target"; skipped=$((skipped+1))
  else
    rm -rf "$target"; cp -r "$d" "$target"; echo "copiado: $target"; copied=$((copied+1))
  fi
done

echo
echo "Pronto: $copied copiados, $skipped pulados em $DEST"
