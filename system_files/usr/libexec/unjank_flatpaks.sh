#!/usr/bin/env bash

set -ouex pipefail

REMOVE_LIST=(
    org.gnome.NautilusPreviewer
    page.tesk.Refine
    com.mattjakeman.ExtensionManager
    org.gnome.Weather
    org.gnome.Calendar
    org.gnome.Contacts
    org.kde.gwenview
    org.kde.haruna
    org.kde.kcalc
    org.kde.okular
    io.github.DenysMb.Kontainer
)

for app in "${REMOVE_LIST[@]}"; do
    /usr/bin/flatpak info "$app" &>/dev/null && /usr/bin/flatpak uninstall -y --system --noninteractive "$app"
done

ADD_LIST=(
    com.vysp3r.ProtonPlus
    com.github.Matoking.protontricks
    com.github.tchx84.Flatseal
    dev.vencord.Vesktop
    it.mijorus.gearlever
    com.ranfdev.DistroShelf
    io.missioncenter.MissionCenter
    org.fedoraproject.MediaWriter
    org.gnome.Characters
    org.gnome.Evince
    org.gnome.FileRoller
    org.gnome.Logs
    org.gnome.Loupe
    org.gnome.Music
    org.gnome.Showtime
    org.gnome.TextEditor
    org.gnome.baobab
    org.gnome.font-viewer
    org.virt_manager.virt-manager
)

for app in "${ADD_LIST[@]}"; do
    /usr/bin/flatpak install --or-update --system --noninteractive "$app"
done
