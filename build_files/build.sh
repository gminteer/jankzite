#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1


dnf5 config-manager setopt terra.enabled=1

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
    seahorse

dnf5 config-manager setopt terra.enabled=0


#### Example for enabling a System Unit File

# systemctl enable podman.socket

# hack fix for oo7-daemon
ln -s /usr/libexec/oo7-daemon /usr/bin/oo7-daemon
