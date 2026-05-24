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
unset rc
alias b='ssh bulbasaur.spangled-vibes.ts.net'
alias s='ssh squirtle.spangled-vibes.ts.net'
alias c='ssh charmander.spangled-vibes.ts.net'
alias ff='fastfetch'
alias k='kubectl'
alias kgp='kubectl get pods'
alias kga='kubectl get all'
alias kgns='kubectl get ns'
alias ...='cd ../..'
alias ....='cd ../../..'
