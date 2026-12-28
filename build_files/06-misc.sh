#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

dnf5 config-manager setopt terra.enabled=0

cp -avf "/ctx/system_files"/. /

# enable systemd oneshots
systemctl enable jankzite-flatpak-cleanup.service
systemctl enable jankzite-flatpak-theme-overrides.service

dnf5 clean all
fc-cache -f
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
