# Jankzite!

A rough Work In Progress of what will eventually be an opinionated spin on Bazzite with Noctalia as the default shell.

## What it is/does

The base is currently bazzite-nvidia open, with most of gnome's core stripped out:
    - gdm
    - gnome control center
    - gnome-session
    - gnome-session-wayland-session
    - gnome-shell
    - ibus
    - mutter
    - nautilus
    - ptyxis
    - rom-properties (sorry but it only supports dolphin/nautilus)

Then a bunch of stuff gets added:
    - Noctalia, Noctalia-greeter, Umbriel, and Luciole
    - libvirt-desktop
    - fcitx5 and mozc
    - vscode
    - kitty
    - a bunch of terminal bling (atuin, bat, bat-extras, cowsay, dysk, eza, fd-find, fortune, fzf, inxi, micro, ripgrep, starship, television, ugrep, zoxide, lolcrab, tealdeer, lazyjournal, snitch, isd)
    - Gruvbox-Plus icons

Halfway reasonable global configs are provided for most things.

## Roadmap

Things that should probably happen:

- make sure the template has all the configuration needed so that the user gets dropped into noctalia shell with reasonable defaults

- rebrand it so it stops identifying as "Bazzite"

- inject my dotfiles and general styles into /etc/skel amd /etc/xdg
