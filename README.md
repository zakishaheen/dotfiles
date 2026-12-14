dotfiles
========

One command gives a new Mac the same shell, editor, tmux and git setup as my main machine.

Install
-------

```bash
git clone https://github.com/zakishaheen/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Then install every Homebrew package, cask and VS Code extension from my main machine:

```bash
brew bundle --file ~/dotfiles/Brewfile
```

`install.sh` links each file into your home folder. It moves anything already there into `~/dotfiles_old/<timestamp>` first, so you lose nothing. Run it again any time; it skips links that already exist.

What you get
------------

- `zshrc`: oh-my-zsh with the git plugin, vi keys, nvm that switches Node version when a folder has `.nvmrc`, and paths for Java, Android, LM Studio and `~/.local/bin`.
- `zprofile`: Homebrew on your path at login.
- `vimrc`: plain Vim with no plugins, so it works on any machine.
- `tmux.conf`: my tmux keys and colours.
- `gitconfig`: name, email and git-lfs.
- `config/git/ignore`: files git ignores in every repo.
- `config/ccstatusline/settings.json`: the Claude Code status line.
- `claude/settings.json`: my Claude Code plugins, model and theme.
- `vscode/` and `cursor/`: editor settings and key bindings.
- `Brewfile`: the packages, casks and VS Code extensions I use.

Before you install
------------------

The shell config expects [Homebrew](https://brew.sh), [oh-my-zsh](https://ohmyz.sh) and [nvm](https://github.com/nvm-sh/nvm).

Secrets
-------

This repo is public, so it holds no keys. `zshrc` loads `~/.zsh_secrets` when that file exists. Keep API keys, tokens and machine-specific aliases there. `install.sh` creates an empty one for you.
