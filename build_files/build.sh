#!/bin/bash

set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1
dnf5 config-manager setopt terra.enabled=1

# Remove gnome shell, control center, ibus, mutter, nautilus, ptyxis, and rom properties
dnf5 remove -y\
    gdm\
    gnome-app-list\
    gnome-bluetooth-libs\
    gnome-control-center\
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

# Add Noctalia shell and bonus bits
dnf5 install -y\
    noctalia\
    noctalia-greeter\
    umbriel\
    umbriel-bash-completion\
    umbriel-fish-completion\
    luciole\
    luciole-bash-completion\
    luciole-fish-completion\
    oo7-cli\
    seahorse\
    nwg-look\
    python3-tomlkit\
    python3-wand

# win2xcur needed for cursor plugin
# slopping into system python libraries is bad, but it should be fine in this case.
pip install --prefix=/usr --break-system-packages win2xcur

# Add qt6ct-kde
dnf5 copr enable -y duxlabs/dux-repo
dnf5 install -y qt6ct-kde
dnf5 copr disable -y duxlabs/dux-repo

# Install breeze qt6 app style
dnf5 install -y plasma-breeze-qt6

# Add fcitx5
dnf5 install -y --setopt=install_weak_deps=False fcitx5-mozc fcitx5-configtool

# Add CaskaydiaCove Nerd Font
dnf5 install -y cascadia-code-nf-fonts cascadia-mono-nf-fonts

# Install vscode from microsoft repo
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

# Add kitty (from a COPR, since the fedora RPM is out of date)
dnf5 copr enable -y solopasha/kitty
dnf5 install -y kitty
dnf5 copr disable -y solopasha/kitty

# Add libvirtd-desktop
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

# Add CLI bling
dnf5 install -y\
    atuin\
    bat\
    bat-extras\
    cowsay\
    dysk\
    eza\
    fd-find\
    fortune\
    fzf\
    inxi\
    micro\
    ripgrep\
    starship\
    television\
    ugrep\
    zoxide

# Add some more bling that isn't in fedora/terra from a COPR
dnf5 copr enable -y arcticlore/candy
dnf5 install -y\
    lolcrab\
    tealdeer
dnf5 copr disable -y arcticlore/candy

# Add lazyjournal
dnf5 copr enable -y lazyjournal/lazyjournal
dnf5 install -y lazyjournal
dnf5 copr disable -y lazyjournal/lazyjournal

# Add snitch
curl -L https://github.com/karol-broda/snitch/releases/download/v0.2.2/snitch_0.2.2_linux_amd64.rpm --output ./snitch.rpm
dnf5 install -y ./snitch.rpm
rm ./snitch.rpm

# Add isd AppImage
curl -L https://github.com/kainctl/isd/releases/download/v0.6.3/isd.x86_64-linux.AppImage --output /usr/bin/isd
chmod +x /usr/bin/isd

dnf5 config-manager setopt terra.enabled=0

# hack fix for oo7-daemon
ln -s /usr/libexec/oo7-daemon /usr/bin/oo7-daemon

# switch display manager to greetd
systemctl enable greetd.service

# generate initial noctalia-greeter setup and move to /usr
noctalia-greeter-apply-appearance --setup-system
rm /var/lib/noctalia-greeter/greeter.toml
mv /var/lib/noctalia-greeter/sync.toml /usr/share/noctalia-greeter

# todo: test to see if this is necessary
semanage fcontext -a -e /var/lib/greetd /var/lib/noctalia-greeter

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# install gruvbox icons
git clone https://github.com/SylEleuth/gruvbox-plus-icon-pack.git
mv gruvbox-plus-icon-pack/Gruvbox-Plus-Dark /usr/share/icons
mv gruvbox-plus-icon-pack/Gruvbox-Plus-Light /usr/share/icons
rm -rf gruvbox-plus-icon-pack
gtk-update-icon-cache -f -t /usr/share/icons/Gruvbox-Plus-Dark
gtk-update-icon-cache -f -t /usr/share/icons/Gruvbox-Plus-Light

# alter pre-installed flatpaks
systemctl enable jankzite-flatpak-cleanup.service

# poke holes in flatpak sandbox for theme data
systemctl enable jankzite-flatpak-theme-overrides.service

# add jankzite cosign key to policy
# (swiped from https://github.com/tedohayer/aerinite/blob/main/build_files/build.sh)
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

# cleanup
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

# run container lint
bootc container lint
