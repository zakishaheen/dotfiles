#!/bin/bash
# Links every dotfile in this repo into your home folder.
# Anything already there moves to ~/dotfiles_old/<timestamp> first.
set -euo pipefail

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
backup="$HOME/dotfiles_old/$(date +%Y%m%d-%H%M%S)"

# "file in repo:path under home"
links=(
  "zshrc:.zshrc"
  "zprofile:.zprofile"
  "vimrc:.vimrc"
  "tmux.conf:.tmux.conf"
  "gitconfig:.gitconfig"
  "config/git/ignore:.config/git/ignore"
  "config/ccstatusline/settings.json:.config/ccstatusline/settings.json"
  "claude/settings.json:.claude/settings.json"
  "vscode/settings.json:Library/Application Support/Code/User/settings.json"
  "vscode/keybindings.json:Library/Application Support/Code/User/keybindings.json"
  "cursor/settings.json:Library/Application Support/Cursor/User/settings.json"
  "cursor/keybindings.json:Library/Application Support/Cursor/User/keybindings.json"
)

for entry in "${links[@]}"; do
  src="$dir/${entry%%:*}"
  dest="$HOME/${entry##*:}"

  if [ ! -e "$src" ]; then
    echo "Missing in repo: $src" >&2
    exit 1
  fi

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "Already linked: $dest"
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$backup/$(dirname "${entry##*:}")"
    mv "$dest" "$backup/${entry##*:}"
    echo "Backed up:      $dest"
  fi

  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "Linked:         $dest"
done

if [ ! -f "$HOME/.zsh_secrets" ]; then
  cat > "$HOME/.zsh_secrets" <<'SECRETS'
# Local only. Never commit this file.
# Put API keys, tokens and machine-specific aliases here.
SECRETS
  chmod 600 "$HOME/.zsh_secrets"
  echo "Created:        $HOME/.zsh_secrets (add your keys here)"
fi

echo
echo "Next: install your packages with"
echo "  brew bundle --file \"$dir/Brewfile\""
