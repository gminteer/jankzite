#!/usr/bin/env bash

set -ouex pipefail

# Copy /etc/skel to homedir without clobbering existing files
mkdir -p ~/backup/.local/share
mkdir -p ~/backup/.config # Just in case there's no .config folder in /etc/skel
rsync -av --backup --backup-dir=~/backup/ /etc/skel/ ~/
cp /etc/xdg/starship.toml ~/.config/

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
    if [ -e "$file" ]; then
        mv "~/.config/$file" ~/backup/.config/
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
    if [ -e "$file" ]; then
        mv "~/.local/share/$file" ~/backup/.local/share/
    fi
done
