#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Set up VS Code with the JetBrains look and layout (Linux).
# Usage: ./install.sh [--basic] [--link]
#   --basic  only the JetBrains theme, icons and keymap (no languages or extra tools)
#   --link   link settings and keybindings to this repo instead of copying them,
#            so a "git pull" updates them on every computer
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
user_dir="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User"
fonts="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/jetbrains-mono"
font_url="https://github.com/JetBrains/JetBrainsMono/releases/download/v2.304/JetBrainsMono-2.304.zip"

lists=("$here/extensions.txt" "$here/extensions-extra.txt" "$here/extensions-languages.txt")
link=false
for arg in "$@"; do
  case "$arg" in
    --basic) lists=("$here/extensions.txt") ;;
    --link) link=true ;;
    *) echo "Usage: ./install.sh [--basic] [--link]" >&2; exit 2 ;;
  esac
done

[ "$(uname -s)" = Linux ] || { echo "This script is for Linux. See the manual steps in the README." >&2; exit 1; }
for program in code curl unzip fc-cache; do
  command -v "$program" >/dev/null || { echo "Missing: $program" >&2; exit 1; }
done

echo "1/3 Extensions"
while read -r ext; do
  [ -n "$ext" ] || continue
  echo "  - $ext"
  code --install-extension "$ext" >/dev/null 2>&1 || { echo "Could not install $ext" >&2; exit 1; }
done < <(cat "${lists[@]}")

echo "2/3 JetBrains Mono font"
if [ -n "$(fc-list 'JetBrains Mono')" ]; then
  echo "  Already installed."
else
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL -o "$tmp/font.zip" "$font_url"
  mkdir -p "$fonts"
  unzip -qoj "$tmp/font.zip" 'fonts/ttf/JetBrainsMono-*.ttf' -d "$fonts"
  fc-cache -f "$fonts"
fi

echo "3/3 Settings and keybindings"
mkdir -p "$user_dir"
for file in settings.json keybindings.json; do
  target="$user_dir/$file"
  if [ "$target" -ef "$here/$file" ]; then
    echo "  $file is already linked"
    continue
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    if [ "$link" = true ] || ! cmp -s "$here/$file" "$target"; then
      backup="$target.backup-$(date +%Y%m%d-%H%M%S)"
      n=1
      while [ -e "$backup" ]; do backup="$target.backup-$(date +%Y%m%d-%H%M%S)-$n"; n=$((n + 1)); done
      mv "$target" "$backup"
      echo "  Your previous $file is in: $backup"
    fi
  fi
  if [ "$link" = true ]; then
    ln -s "$here/$file" "$target"
  else
    cp "$here/$file" "$target"
  fi
done

echo "Done. Close and reopen VS Code."
