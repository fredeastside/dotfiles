export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagaced

DEFAULT_USER=$(whoami)
export EDITOR=hx
export VISUAL="$EDITOR"

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    kubectl
)

source $ZSH/oh-my-zsh.sh

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# fzf: Ctrl+R fuzzy history, Ctrl+T file picker, Opt+C fuzzy cd
source <(fzf --zsh)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'

# zoxide: `z <partial>` jumps to frecent dirs, `zi` picks with fzf
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# History (after oh-my-zsh, which sets its own defaults)
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS

alias ls='gls --color=auto'
alias vim="nvim"
alias cat='bat --paging=never'
alias dps='docker ps --format "table{{.ID}}\t{{.Image}}\t{{.Names}}\t{{.Ports}}"'
alias dpsg='dps | grep'
alias dstop='docker stop'
alias dlogs='docker logs -f --tail=120 '
alias gs='git status '
alias ga='git add '
alias gb='git branch '
alias gc='git commit'
alias gd='git diff'
alias gk='gitk --all&'
alias gx='gitx --all'
alias got='git '
alias get='git '
alias gp='git pull '
alias k='kubectl'
alias kctx='k config get-contexts'

alias lg='lazygit'
alias gbc='git branch --show-current'
alias gsw='git switch '
alias h="hx"
alias sql="lazysql"

b64() {
    echo -n "$1" | openssl base64
}

dexec() {
    docker exec -it "$1" bash
}

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# eval "$(direnv hook zsh)"

export GOPATH=$HOME/go
export GOBIN=$GOPATH/bin
export GOROOT="/opt/homebrew/opt/go/libexec" # hardcoded; avoids slow `brew --prefix` on every shell
export PATH=$GOPATH/bin:$PATH
export PATH=$PATH:$GOROOT/bin
alias lzd='lazydocker'

export XDG_CONFIG_HOME="$HOME/.config"
export PATH="$HOME/.local/bin:$PATH"

# Machine/work-specific overrides (untracked); keep last so it wins.
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
