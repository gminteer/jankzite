#!/bin/bash

set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1
dnf5 config-manager setopt terra.enabled=1

# Noctalia shell and bonus bits
dnf5 install -y\
    noctalia\
    noctalia-greeter\
    umbriel\
    umbriel-bash-completion\
    umbriel-fish-completion\
    luciole\
    luciole-bash-completion\
    luciole-fish-completion\
    oo7-daemon\
    oo7-cli\
    pam_oo7\
    seahorse\
    qt6ct\
    adw-gtk3-theme\
    nwg-look\
    fcitx5-mozc

# libvirtd-desktop
dnf5 install -y\
    guestfs-tools\
    libguestfs\
    libguestfs-xfs\
    libosinfo\
    libvirt-client\
    libvirt-daemon\
    libvirt-daemon-config-network\
    libvirt-daemon-driver-interface\
    libvirt-daemon-driver-network\
    libvirt-daemon-driver-nodedev\
    libvirt-daemon-driver-nwfilter\
    libvirt-daemon-driver-qemu\
    libvirt-daemon-driver-secret\
    libvirt-daemon-driver-storage-core\
    libvirt-dbus\
    osinfo-db\
    osinfo-db-tools\
    netcat\
    python3-virt-firmware\
    qemu-kvm\
    qemu-img\
    swtpm\
    virt-install\
    virtiofsd

# vte291
dnf5 install -y vte291-gtk4

dnf5 config-manager setopt terra.enabled=0

# make virtd users
systemd-sysusers /usr/lib/sysusers.d/libvirt.conf
systemd-sysusers /usr/lib/sysusers.d/libvirt-qemu.conf
systemd-sysusers /usr/lib/sysusers.d/libvirt-dbus.conf

# hack fix for oo7-daemon
ln -s /usr/libexec/oo7-daemon /usr/bin/oo7-daemon

# switch display manager to noctalia-greeter
systemctl disable plasmalogin.service
systemctl enable greetd.service
noctalia-greeter-apply-appearance --setup-system
systemd-sysusers /usr/lib/sysusers.d/greetd.conf
# todo: test to see if this is necessary
semanage fcontext -a -e /var/lib/greetd /var/lib/noctalia-greeter

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# rebuild system font cache
fc-cache -f --system-only /usr/share/fonts

# add jankzite cosign key
install -Dm644 /ctx/cosign.pub /etc/pki/containers/jankzite.pub
python3 - <<'PY'
import json
p = "/etc/containers/policy.json"
policy = json.load(open(p))
policy["transports"].setdefault("docker", {})["ghcr.io/gminteer/jankzite"] = [{
    "type": "sigstoreSigned",
    "keyPaths": ["/etc/pki/containers/jankzite.pub"],
    "signedIdentity": {"type": "matchRepository"},
}]
json.dump(policy, open(p, "w"), indent=4)
PY
