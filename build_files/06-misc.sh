#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

dnf5 config-manager setopt terra.enabled=0

cp -avf "/ctx/system_files"/. /
ln -s /usr/share/ublue-os/jankzite/logo.png /usr/share/icons/hicolor/512x512/jankzite-logo.png

# add environment variables
cat << EOF >> /etc/environment
# adding to /etc/environment so they're set in VT sessions
EZA_ICONS_AUTO=true
STARSHIP_CONFIG=/etc/xdg/starship.toml
LESSUTFCHARDEF=23fb-23fe:w,2665:w,26a1:w,2b58:w,e000-e00a:w,e0a0-e0a3:p,e0b0-e0bf:p,e0c0-e0c8:w,e0ca:w,e0cc-e0d7:w,e200-e2a9:w,e300-e3e3:w,e5fa-e6b5:w,e700-e7c5:w,ea60-ec1e:w,ed00-efce:w,f000-f2ff:w,f300-f375:w,f400-f533:w,f0001-f1af0:w
EOF

# enable systemd oneshots
systemctl enable jankzite-flatpak-cleanup.service
systemctl enable jankzite-flatpak-theme-overrides.service

# monkeypatch brew.sh profile script to only run on UID 1000
# shellcheck disable=SC2016
sed -i '1a\[[ $(id -u) -ne 1000 ]] && return 0 # disable if not uid 1000' /etc/profile.d/brew.sh

# hide non-applicable ujust scripts
HIDE_LIST=(
    bazzite-cli
    steamos-automount
    setup-virtualization
    restore-gnome-folders
    restore-gnome-de-settings
    pick
    configure-us-intl-dead-keys
    setup-boot-windows-steam
    add-protonplus-to-steam
    add-updater-to-steam
)
# I got the sed line from an LLM, but I'm pretty sure I understand it,
# and I've always needed tools to decode/encode regexes anyways
pattern=$(IFS='|'; echo "${HIDE_LIST[*]}")
sed -i -E "/^(${pattern})(:|[[:space:]])/i [private]" /usr/share/ublue-os/just/*.just

# rebuild caches
fc-cache -fr
gtk-update-icon-cache -f -t /usr/share/icons/hicolor

# jankhax: stop steam "wrong ELF class logspam"
sed -i '/\/usr\/bin\/steam/ s/$/ 2> >(grep -v "wrong ELF class" >&2)/g' /usr/bin/bazzite-steam

# cleanup
dnf5 clean all
rm -rf\
    /boot/extlinux\
    /run/dnf\
    /run/selinux-policy\
    /var/cache/*\
    /var/lib/dnf\
    /var/lib/rpm-state\
    /var/log/*\
    /root/* /root/.*

bootc container lint
