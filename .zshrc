include() {
    [ -f "$1" ] && . "$1"
}

eval "$(starship init zsh)"

include /opt/homebrew/etc/profile.d/z.sh

include /opt/homebrew/opt/fzf/shell/completion.zsh
include /opt/homebrew/opt/fzf/shell/key-bindings.zsh

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias ls='ls --color=auto'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

[ -x "$(which bat)" ] && alias cat=bat

alias dot="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"
