#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

MAPPINGS=(
  "zsh/.zshrc:.zshrc"
  "ghostty/.config/ghostty/config:.config/ghostty/config"
  "ghostty/.config/ghostty/themes/SpecForge Ink:.config/ghostty/themes/SpecForge Ink"
  "ghostty/.config/ghostty/themes/SpecForge Paper:.config/ghostty/themes/SpecForge Paper"
  "fd/.fdignore:.fdignore"
  "macos/Library/KeyBindings/DefaultKeyBinding.dict:Library/KeyBindings/DefaultKeyBinding.dict"
)

usage() {
  echo "Usage: $(basename "$0") {diff|apply|pull}" >&2
  exit 2
}

cmd="${1:-}"
case "$cmd" in
  diff|apply|pull) ;;
  *) usage ;;
esac

rc=0
for entry in "${MAPPINGS[@]}"; do
  src="$ROOT/${entry%%:*}"
  dst="$HOME/${entry#*:}"
  case "$cmd" in
    diff)
      if [[ ! -e "$dst" ]]; then
        echo "MISSING: $dst (repo: $src)"
        rc=1
      elif [[ -L "$dst" ]]; then
        echo "SYMLINK: $dst -> $(readlink "$dst")"
        diff -u "$dst" "$src" || rc=1
      else
        diff -u "$dst" "$src" || rc=1
      fi
      ;;
    apply)
      mkdir -p "$(dirname "$dst")"
      if [[ -L "$dst" ]]; then
        rm -f "$dst"
      fi
      cp -p "$src" "$dst"
      echo "applied: $dst"
      ;;
    pull)
      if [[ ! -e "$dst" ]]; then
        echo "skip missing: $dst" >&2
        continue
      fi
      mkdir -p "$(dirname "$src")"
      cp -p "$dst" "$src"
      echo "pulled: $src"
      ;;
  esac
done

exit "$rc"
