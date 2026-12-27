#!/usr/bin/env bash

set -ouex pipefail

# Copy /etc/skel to homedir without clobbering existing files
mkdir -p ~/backup/.local/share
mkdir -p ~/backup/.config # Just in case there's no .config folder in /etc/skel
rsync -av --backup --backup-dir=~/backup/ /etc/skel/ ~/
rsync -v --backup --backup-dir=~/backup/ /etc/xdg/starship.toml ~/.config/
mkdir -p ~/.config/kitty
rsync -v --backup --backup-dir=~/backup/ /etc/xdg/kitty/kitty.conf ~/.config/kitty/

# Install noctalia vscode theme
code --install-extension Noctalia.noctaliatheme --force

# Install cursor plugin dependency
pip install --user win2xcur

# Clean up likely cruft
CFG_CRUFT=(
    evolution
    goa-1.0
    gsconnect
    ibus
    kdeconnect
    kdedefaults
    qtvirtualkeyboard
    baloofilerc
    bluedevilglobalrc
    kaccessrc
    kactivitymanagerd-statsrc
    kactivitymanagerdrc
    kconf_updaterc
    kded5rc
    kglobalshortcutsrc
    konsolerc
    konsolesshconfig
    ktimezonedrc
    kwinoutputconfig.json
    kwinrc
    plasma-localerc
    plasma-org.kde.plasma.desktop-appletsrc
    plasmashellrc
    powermanagementprofilesrc
    nautilus
    mimeapps.list
    gnome-initial-setup-done
)
for file in "${CFG_CRUFT[@]}"; do
    path="$HOME/.config/$file"
    if [ -e "$path" ]; then
        mv "$path" ~/backup/.config/
    fi
done

SHARE_CRUFT=(
    baloo
    kactivitymanagerd
    klipper
    konsole
    kwalletd
    plasmalogin
    evolution
    gnome-settings-daemon
    gnome-shell
    ibus-typing-booster
    nautilus
    nautilus-python
    org.gnome.Ptyxis
)
for file in "${SHARE_CRUFT[@]}"; do
    path="$HOME/.local/share/$file"
    if [ -e "$path" ]; then
        mv "$path" ~/backup/.local/share/
    fi
done
