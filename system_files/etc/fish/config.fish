# Unalias fastfetch
functions --erase fastfetch

if status is-interactive
    # Commands to run in interactive sessions can go here
    starship init fish | source
    tv init fish | source
    eval "$(atuin init fish)"
    eval "$(zoxide init fish)"
    set -g fish_greeting
    fortune | cowsay -r | lolcrab -g spectral
end
