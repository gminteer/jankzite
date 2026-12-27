#!/usr/bin/env bash

set -ouex pipefail

# Copy /etc/skel to homedir without clobbering existing files
mkdir -p ~/backup/.local/share
mkdir ~/backup/.config # Just in case there's no .config folder in /etc/skel
rsync -av --backup --backup-dir=~/backup/ /etc/skel/ ~/

# Move out likely config cruft, gnome flavored
GNOME_CFG_CRUFT=(evolution goa-1.0 gsconnect ibus nautilus mimeapps.list gnome-initial-setup-done)
for file in "${GNOME_CFG_CRUFT[@]}"; do
    mv "~/.config/$file" ~/backup/.config/
done


GNOME_SHARE_CRUFT=(evolution gnome-settings-daemon gnome-shell ibus-typing-booster nautilus nautilus-python org.gnome.Ptyxis)
for file in "${GNOME_SHARE_CRUFT[@]}"; do
    mv "~/.local/share/$file" ~/backup/.local/share/
done

cp /etc/xdg/starship.toml ~/.config/
