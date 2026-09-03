include() {
    [ -f "$1" ] && . "$1"
}

# Don't use xterm-ghostty. Many applications fail to detect this terminal.
if [[ "$TERM" == "xterm-ghostty" ]]; then
    export TERM="xterm-256color"
fi

eval "$(starship init zsh)"

include /opt/homebrew/etc/profile.d/z.sh

include /opt/homebrew/opt/fzf/shell/completion.zsh
include /opt/homebrew/opt/fzf/shell/key-bindings.zsh

alias ls='ls --color=auto --group-directories-first -vAFh'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'

alias ll='ls -al'
alias la='ls -A'
alias l='ls -CF'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

alias gcm='git commit -m'
alias gd='git diff'
alias gds='git diff --staged'
alias gs='git status'
alias gsw='git switch'

[ -x "$(which bat)" ] && alias cat=bat

[ -x "$(command -v nvim)" ] && alias vi=nvim vim=nvim

alias dot="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"

eval "$(fnm env --use-on-cd --shell zsh)"
