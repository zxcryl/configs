alias ls='ls --color=auto --classify=auto'
alias ll='ls -lh'
alias la='ls -A'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias cat='bat --paging=never'

alias open=xdg-open
alias hl='rg --passthrough'

alias copy=wl-copy
alias paste=wl-paste

eval "$(thefuck --alias)"
