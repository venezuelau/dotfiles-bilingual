# Aliases that work the same in es_ES.UTF-8 and en_US.UTF-8

# Common typos
alias sl='ls'
alias l='ls -lh'
alias la='ls -lha'
alias lt='ls -lht'

# Spanish-friendly typos
alias clr='clear'
alias h='history'
alias ..='cd ..'
alias ...='cd ../..'

# git
alias g='git'
alias gs='git status -sb'
alias gd='git diff'
alias gl='git log --oneline -20'
alias gp='git pull --rebase'
alias gc='git commit'
alias gca='git commit -a'
alias gco='git checkout'
alias gb='git branch'

# Networking
alias myip='curl -s https://ipinfo.io/ip'
alias ports='ss -tulpn'

# Toggle locale on the fly
alias use-es='export LANG=es_ES.UTF-8 LC_ALL=es_ES.UTF-8'
alias use-en='export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8'

# A "spanish-correct" sort
alias sort-es='LC_ALL=es_ES.UTF-8 sort'
alias grep-noaccent="iconv -f UTF-8 -t ASCII//TRANSLIT | grep -i"
