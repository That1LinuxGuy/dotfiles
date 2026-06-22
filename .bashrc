# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi

# added paths on local machine
export PATH=/home/shelby/.opencode/bin:$PATH
export PATH=$PATH:/usr/local/go/bin
export PATH=$PATH:/home/shelby/Projects/code/go

EDITOR=vim
unset rc

# nixos commands
alias sysrb="sudo nixos-rebuild switch --flake ~/Projects/homelab"
alias sysgc="sudo nix-collect-garbage --delete-older-than"

alias b='ssh bulbasaur.spangled-vibes.ts.net'
alias s='ssh squirtle.spangled-vibes.ts.net'
alias c='ssh charmander.spangled-vibes.ts.net'

# kubernetes commands
alias k='kubectl'
alias kgp='kubectl get pods'
alias kga='kubectl get all'
alias kgns='kubectl get ns'

# system commands
alias ...='cd ../..'
alias ....='cd ../../..'
alias ff='fastfetch'
alias cdh='cd ~/Projects/homelab'

# git commands
alias ga='git add .'
alias gcm='git commit -m'
alias gpu='git push -u origin'
