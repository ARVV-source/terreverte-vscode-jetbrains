#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Deja VS Code con el estilo de JetBrains (Linux).
# Uso: ./install.sh [--basico]     --basico: sin Python ni Java
set -euo pipefail

aqui="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
usuario="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User"
fuentes="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/jetbrains-mono"
fuente_url="https://github.com/JetBrains/JetBrainsMono/releases/download/v2.304/JetBrainsMono-2.304.zip"

listas=("$aqui/extensions.txt" "$aqui/extensions-lenguajes.txt")
case "${1:-}" in
  "") ;;
  --basico) listas=("$aqui/extensions.txt") ;;
  *) echo "Uso: ./install.sh [--basico]" >&2; exit 2 ;;
esac

[ "$(uname -s)" = Linux ] || { echo "Este script es para Linux. Mira los pasos manuales en el README." >&2; exit 1; }
for programa in code curl unzip fc-cache; do
  command -v "$programa" >/dev/null || { echo "Falta instalar: $programa" >&2; exit 1; }
done

echo "1/3 Extensiones"
while read -r ext; do
  [ -n "$ext" ] || continue
  echo "  - $ext"
  code --install-extension "$ext" >/dev/null 2>&1 || { echo "No se pudo instalar $ext" >&2; exit 1; }
done < <(cat "${listas[@]}")

echo "2/3 Letra JetBrains Mono"
if [ -n "$(fc-list 'JetBrains Mono')" ]; then
  echo "  Ya la tienes."
else
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL -o "$tmp/fuente.zip" "$fuente_url"
  mkdir -p "$fuentes"
  unzip -qoj "$tmp/fuente.zip" 'fonts/ttf/JetBrainsMono-*.ttf' -d "$fuentes"
  fc-cache -f "$fuentes"
fi

echo "3/3 Ajustes"
mkdir -p "$usuario"
destino="$usuario/settings.json"
if [ -e "$destino" ] && ! cmp -s "$aqui/settings.json" "$destino"; then
  respaldo="$destino.respaldo-$(date +%Y%m%d-%H%M%S)"
  cp "$destino" "$respaldo"
  echo "  Tus ajustes anteriores quedaron en: $respaldo"
fi
cp "$aqui/settings.json" "$destino"

echo "Listo. Cierra y vuelve a abrir VS Code."
