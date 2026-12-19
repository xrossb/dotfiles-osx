include() {
  [ -f "$1" ] && . "$1"
}

# Don't use xterm-ghostty. Many applications fail to detect this terminal.
if [[ "$TERM" == "xterm-ghostty" ]]; then
  export TERM="xterm-256color"
fi

# .local/bin
export PATH="$HOME/.local/bin:$PATH"

# Golang
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
export PATH="$GOBIN:$PATH"

# Prompt
[ -x "$(which starship)" ] && eval "$(starship init zsh)"

# bat
[ -x "$(which bat)" ] && alias cat="bat --plain"

# Rust
include ~/.cargo/env

# Orbstack
include ~/.orbstack/shell/init.zsh

# z
include /opt/homebrew/etc/profile.d/z.sh

# fzf
include /opt/homebrew/opt/fzf/shell/completion.zsh
include /opt/homebrew/opt/fzf/shell/key-bindings.zsh

alias ls='ls --color=auto -vAFh'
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

alias dot='git "--git-dir=$HOME/.dotfiles" "--work-tree=$HOME"'

# Setup completions.
autoload -Uz compinit && compinit
