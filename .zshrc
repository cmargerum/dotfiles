export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

alias gs='git status'
alias gl='git log'
alias gf='git fetch --all'
alias gb='git branch'
alias gd='git diff'
alias qa='git add -A;git commit --amend --no-edit'
alias gco='git checkout'
alias gdc='git diff --cached'
alias gfp='git push -f --force-with-lease'
alias gr='git pull --rebase'
alias grm='git pull --rebase origin main'

alias apollo='cd ~/Dev/apollo'

alias clear-dock='defaults read com.apple.dock persistent-apps | grep -B 2 -A 2 "\"file-label\" = \"Notes\"" | defaults write com.apple.dock persistent-apps - && killall Dock'

parse_git_branch() {
    git branch 2> /dev/null | sed -n -e 's/^\* \(.*\)/ [\1]/p'
}
COLOR_DEF='%f'
COLOR_USR='%F{243}'
COLOR_DIR='%F{197}'
COLOR_GIT='%F{39}'
NEWLINE=$'\n'
# Set zsh option for prompt substitution
setopt PROMPT_SUBST
#export PROMPT='${COLOR_USR}%n ${COLOR_DIR}%d${COLOR_GIT}$(parse_git_branch)${COLOR_DEF} ~ %% '
export PROMPT='[%D{%Y-%m-%d %H:%M:%S}] ${COLOR_USR}%n ${COLOR_DIR}%d${COLOR_GIT}$(parse_git_branch)${COLOR_DEF} ~ %% '



export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
export BUN_INSTALL="$HOME/.bun"

# bun completions
[ -s "/Users/cmargerum/.bun/_bun" ] && source "/Users/cmargerum/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/cmargerum/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
