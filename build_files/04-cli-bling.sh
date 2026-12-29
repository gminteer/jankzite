#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

# Everything in Bazzite-CLI, plus a bit more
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
    trash-cli\
    ugrep\
    zoxide

dnf5 copr enable -y arcticlore/candy
dnf5 install -y\
    lolcrab\
    tealdeer
dnf5 copr disable -y arcticlore/candy

dnf5 copr enable -y lazyjournal/lazyjournal
dnf5 install -y lazyjournal
dnf5 copr disable -y lazyjournal/lazyjournal

# snitch packages for Fedora, but don't have a repo or a copr I could find
curl -L https://github.com/karol-broda/snitch/releases/download/v0.2.2/snitch_0.2.2_linux_amd64.rpm --output ./snitch.rpm
dnf5 install -y ./snitch.rpm
rm ./snitch.rpm

# isd is only an AppImage or a Python wheel
curl -L https://github.com/kainctl/isd/releases/download/v0.6.3/isd.x86_64-linux.AppImage --output /usr/bin/isd
chmod +x /usr/bin/isd
