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
EOF

# enable systemd oneshots
systemctl enable jankzite-flatpak-cleanup.service
systemctl enable jankzite-flatpak-theme-overrides.service

# rebuild caches
fc-cache -fr
gtk-update-icon-cache -f -t /usr/share/icons/hicolor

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
