ZSH=$HOME/.oh-my-zsh
ZSH_THEME="geoffgarside"
ENABLE_CORRECTION="true"
COMPLETION_WAITING_DOTS="true"
# Secrets and machine-specific settings live outside the dotfiles repo
[ -f "$HOME/.zsh_secrets" ] && source "$HOME/.zsh_secrets"
set -o vi

plugins=(git)

source $ZSH/oh-my-zsh.sh


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

. "$HOME/.local/bin/env"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export PATH="$(brew --prefix openjdk@17)/bin:$PATH"
export CPPFLAGS="-I$(brew --prefix openjdk@17)/include"
export ANDROID_HOME="$HOME/Library/Android/sdk"
export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"
export PATH="$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$PATH"


# NVM auto-switch
# Place this after nvm initialization!
autoload -U add-zsh-hook
load-nvmrc() {
  local nvmrc_path="$(nvm_find_nvmrc)"

  if [ -n "$nvmrc_path" ]; then
    local nvmrc_node_version=$(nvm version "$(cat "${nvmrc_path}")")

    if [ "$nvmrc_node_version" = "N/A" ]; then
      nvm install
      nvmrc_node_version=$(nvm version "$(cat "${nvmrc_path}")")
    fi

    if [ "$nvmrc_node_version" != "$(nvm version)" ]; then
      nvm use
    fi
  elif [ -n "$(PWD=$OLDPWD nvm_find_nvmrc)" ] && [ "$(nvm version)" != "$(nvm version default)" ]; then
    nvm use default
  fi
}
add-zsh-hook chpwd load-nvmrc
load-nvmrc

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"
# End of LM Studio CLI section



# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"
