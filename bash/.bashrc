# .bashrc
eval "$(starship init bash)"
# Run Fastfetch on interactive shells
if [[ $- == *i* ]]; then
    fastfetch
fi
# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi
alias update='sudo dnf update'
alias ff='fastfetch'
alias f='yazi'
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
