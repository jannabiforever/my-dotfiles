#!/usr/bin/env bash
# Link configs from this repo into ~/.config and restore app settings.
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"

git -C "$DOT" submodule update --init --recursive

link() { # link <repo path> <target>
  local src="$DOT/$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then echo "ok   $dst"; return; fi
  if [ -e "$dst" ]; then mv "$dst" "$dst.bak.$(date +%s)"; echo "backup $dst"; fi
  mkdir -p "$(dirname "$dst")"; ln -s "$src" "$dst"; echo "link $dst -> $src"
}

link nvim "$HOME/.config/nvim"
link rex "$HOME/.config/rex"

# Rex app settings (font, Option-as-Alt, ...) live in macOS defaults, not init.lua.
if [ -f "$DOT/rex/settings.plist" ]; then
  defaults import com.superlogical.rex "$DOT/rex/settings.plist"
  echo "imported Rex settings (restart Rex to apply)"
fi
