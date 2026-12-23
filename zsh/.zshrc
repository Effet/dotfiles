# Keep login environment in ~/.zprofile; ~/.zshrc is for interactive shell setup.

# Prompt
autoload -U promptinit; promptinit
prompt pure

# ----- Custom functions / aliases -----
fcopy() {
  local p="$1"
  if [[ -z "$p" ]]; then
    echo "Usage: fcopy /path/to/file" >&2
    return 2
  fi
  if [[ ! -e "$p" ]]; then
    echo "Not found: $p" >&2
    return 1
  fi

  /usr/bin/osascript - "$p" <<'APPLESCRIPT'
on run argv
  set theFile to POSIX file (item 1 of argv)
  tell application "Finder" to set the clipboard to theFile
end run
APPLESCRIPT
}
# -------------------------------------

# Completion and widgets
autoload -Uz compinit; compinit
autoload -U select-word-style
select-word-style bash
bindkey -e
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /opt/homebrew/share/zsh-history-substring-search/zsh-history-substring-search.zsh

# Fuzzy finder
export FZF_DEFAULT_OPTS=$'--height=60% --layout=reverse --border=none --color=light --bind=ctrl-n:down,ctrl-p:up'
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git 2>/dev/null'
export FZF_CTRL_T_COMMAND=
export FZF_ALT_C_COMMAND=

# fd-backed completion hooks must exist before sourcing fzf
_fzf_compgen_path() {
  fd --hidden --follow --exclude ".git" . "$1"
}

_fzf_compgen_dir() {
  fd --type d --hidden --follow --exclude ".git" . "$1"
}

source <(fzf --zsh)

# Directory helpers
eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"

# Machine-local overrides (untracked)
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
