#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

rpm --import https://packages.microsoft.com/keys/microsoft.asc
cat <<EOF > /etc/yum.repos.d/vscode.repo
[code]
name=Visual Studio Code
baseurl=https://packages.microsoft.com/yumrepos/vscode
enabled=1
autorefresh=1
type=rpm-md
gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
EOF
dnf5 install -y code
sed -i 's/enabled=1/enabled=0/' /etc/yum.repos.d/vscode.repo

# libvirt-desktop and qemu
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
