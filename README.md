# Effet's Dotfiles

A small collection of personal configuration files tailored for macOS. The setup leans on Homebrew and a simple copy script (`sync.sh`, zero symlinks) to keep the shell fast and consistent across machines.

## Directories at a Glance
- `zsh/.zshrc` — Enables the `pure` prompt, zsh completions, and integrations with `fzf`, `zoxide`, and `direnv`.
- `ghostty/.config/ghostty/config` — Ghostty terminal profile with Apple System Colors Light, Iosevka Term/PingFang fonts, and split-window tweaks.
- `macos/Library/KeyBindings/DefaultKeyBinding.dict` — Custom macOS text-editing shortcuts (copied to `~/Library/KeyBindings`).
- `macos/apply-keyboard.sh` — Applies global macOS keyboard feel (`KeyRepeat`, `InitialKeyRepeat`, `ApplePressAndHoldEnabled`) and installs `DefaultKeyBinding.dict`.
- `rex/apply-defaults.sh` — Optional backup script for `com.superlogical.rex` terminal/theme/Option-as-Alt preferences.
- `fd/.fdignore` — Global ignore rules for `fd` (copied to `~/.fdignore`).
- `sync.sh` — Zero-dependency copy sync (`diff` / `apply` / `pull`) between this repo and `$HOME`.

## Requirements
- macOS with [Homebrew](https://brew.sh/)
- CLI tooling used by the shell profile:
  - `pure` prompt (`brew install pure`)
  - `fzf`, `fd`, `zoxide`, `direnv`, `ripgrep`
  - `zsh-autosuggestions`, `zsh-syntax-highlighting`, `zsh-history-substring-search`
- Ghostty terminal and the fonts referenced in the profile (`Iosevka Term`, `PingFang SC`) if you want the exact appearance.

## Installation
```bash
# Clone into a location of your choice
git clone git@github.com:Effet/dotfiles.git ~/_/dotfiles
cd ~/_/dotfiles

# Preview differences against $HOME
./sync.sh diff

# Copy real files into $HOME (zero symlinks; replaces any legacy symlinks)
./sync.sh apply
```

## Updating or Extending
- Edit either the repo or `$HOME` file, then run `./sync.sh apply` (repo -> `$HOME`) or `./sync.sh pull` (`$HOME` -> repo), check `./sync.sh diff`, and commit.
- To add a new tool, place its config in this repo, add a `repo_rel:home_rel` entry to `MAPPINGS` in `sync.sh`, and run `./sync.sh apply`.

## Troubleshooting Tips
- If you see missing command errors in zsh, ensure the related packages are installed via Homebrew.

## License
Released under the MIT License; see [LICENSE](LICENSE) for full terms.
