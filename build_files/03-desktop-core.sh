#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

# Noctialia
dnf5 install -y\
    noctalia\
    noctalia-greeter\
    umbriel\
    umbriel-bash-completion\
    umbriel-fish-completion\
    luciole\
    luciole-bash-completion\
    luciole-fish-completion\
    oo7-cli\
    seahorse\
    nwg-look\
    python3-tomlkit\
    python3-wand

# Add QT/KDE standalone theme provider + Breeze
dnf5 copr enable -y duxlabs/dux-repo
dnf5 install -y qt6ct-kde
dnf5 copr disable -y duxlabs/dux-repo

dnf5 install -y plasma-breeze-qt6

# Add Fcitx5 for CJK input support
dnf5 install -y --setopt=install_weak_deps=False fcitx5-mozc fcitx5-configtool

# Hide fcitx5-configtool from application list
rm /usr/share/applications/fcitx5-configtool.desktop
rm /usr/share/applications/kbd-layout-viewer5.desktop

# Using a copr for kitty to get the latest kitty release
dnf5 copr enable -y solopasha/kitty
dnf5 install -y kitty
dnf5 copr disable -y solopasha/kitty

# Add CaskaydiaCove Nerd Font
dnf5 install -y cascadia-code-nf-fonts cascadia-mono-nf-fonts

# install gruvbox icons
git clone https://github.com/SylEleuth/gruvbox-plus-icon-pack.git
mv gruvbox-plus-icon-pack/Gruvbox-Plus-Dark /usr/share/icons
mv gruvbox-plus-icon-pack/Gruvbox-Plus-Light /usr/share/icons
rm -rf gruvbox-plus-icon-pack
gtk-update-icon-cache -f -t /usr/share/icons/Gruvbox-Plus-Dark
gtk-update-icon-cache -f -t /usr/share/icons/Gruvbox-Plus-Light


# hack fix for oo7-daemon
ln -s /usr/libexec/oo7-daemon /usr/bin/oo7-daemon

# switch display manager to greetd
systemctl enable greetd.service

# generate initial noctalia-greeter setup and move to /usr
noctalia-greeter-apply-appearance --setup-system
rm /var/lib/noctalia-greeter/greeter.toml
mv /var/lib/noctalia-greeter/sync.toml /usr/share/noctalia-greeter

# todo: test to see if this is necessary
semanage fcontext -a -e /var/lib/greetd /var/lib/noctalia-greeter

# remove desktop entry for Noctalia
rm /usr/share/applications/dev.noctalia.Noctalia.desktop
