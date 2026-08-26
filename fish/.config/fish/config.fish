# ~/.config/fish/config.fish
set -U fish_greeting ""

starship init fish | source
# Run Fastfetch on interactive shells
if status is-interactive
    fastfetch
end

# Aliases
alias r="sudo dnf remove"
alias i="sudo dnf install"
alias update='sudo dnf update'
alias upgrader='sudo dnf upgrade --refresh'
alias ff='fastfetch'
alias f='yazi'

# User specific environment (Fish handles duplicates automatically)
fish_add_path $HOME/.local/bin $HOME/bin

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# set -gx SYSTEMD_PAGER ""

# Note on custom config directories:
# Fish automatically sources any files ending in .fish inside ~/.config/fish/conf.d/
# You don't need a loop for it! Move any Fish-compatible scripts there.
