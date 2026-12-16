#!/usr/bin/env bash
set -euo pipefail

# Optional Rex preference backup (apply selectively on a fresh Mac if desired).
defaults write com.superlogical.rex Workspace.darkThemeID -string "merino-dark"
defaults write com.superlogical.rex Workspace.lightThemeID -string "alpine-milk"
defaults write com.superlogical.rex Workspace.terminalFontName -string "Iosevka Term"
defaults write com.superlogical.rex Workspace.terminalOptionKeyBehavior -string "leftActsAsAlt"
defaults write com.superlogical.rex Workspace.launchKeyboardLayoutID -string "com.apple.keylayout.ABC"
defaults write com.superlogical.rex Workspace.activityGrouping -string "priority"
defaults write com.superlogical.rex Workspace.tabIconTintMode -string "off"
defaults write com.superlogical.rex rex.agents.names-sessions -bool false

echo "Applied Rex preferences to com.superlogical.rex. Restart Rex to take effect."
