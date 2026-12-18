#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KEYBINDINGS_SRC="$ROOT/macos/Library/KeyBindings/DefaultKeyBinding.dict"
KEYBINDINGS_DST="$HOME/Library/KeyBindings/DefaultKeyBinding.dict"

# Global keyboard feel
defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g ApplePressAndHoldEnabled -bool false

# Trackpad tracking speed (fastest)
defaults write -g com.apple.trackpad.scaling -float 3

# Install DefaultKeyBinding.dict as a real file (Cocoa ignores symlinks here)
mkdir -p "$(dirname "$KEYBINDINGS_DST")"
if [[ -L "$KEYBINDINGS_DST" ]]; then
  rm -f "$KEYBINDINGS_DST"
fi
cp -p "$KEYBINDINGS_SRC" "$KEYBINDINGS_DST"
echo "Applied keyboard/trackpad defaults and $KEYBINDINGS_DST"

# Manual System Settings items (hardware/UID specific; configure once in UI):
# - System Settings -> Keyboard -> Keyboard Shortcuts -> Modifier Keys: Caps Lock -> Control
# - System Settings -> Keyboard -> Keyboard Shortcuts -> Input Sources: Select previous input source -> Option+Space
# Note: Log out and log back in (or adjust sliders in System Settings) for KeyRepeat/InitialKeyRepeat to take effect.
