#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

dnf5 remove -y\
    gdm\
    gnome-app-list\
    gnome-autoar\
    gnome-bluetooth-libs\
    gnome-color-manager\
    gnome-control-center\
    gnome-control-center-files\
    gnome-epub-thumbnailer\
    gnome-desktop4\
    gnome-menus\
    gnome-online-accounts-libs\
    gnome-remote-desktop\
    gnome-search-yafti\
    gnome-session\
    gnome-session-wayland-session\
    gnome-settings-daemon\
    gnome-shell\
    gnome-shell-common\
    gnome-user-docs\
    gnome-user-share\
    ibus\
    localsearch\
    malcontent-control\
    mutter\
    nautilus\
    ptyxis\
    rom-properties\
    rom-properties-common\
    tinysparql\
    xdg-desktop-portal-gnome
