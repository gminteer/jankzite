#!/usr/bin/env bash

set -ouex pipefail

# Copy /etc/skel to homedir without clobbering existing files
mkdir -p ~/backup/.local/share
mkdir -p ~/backup/.config # Just in case there's no .config folder in /etc/skel
mkdir -p ~/.config/kitty

COPY="rsync -v --backup --backup-dir=~/backup/"

$COPY -a /etc/skel/ ~/
$COPY -a --exclude=noctalia.toml /etc/xdg/umbriel ~/.config
$COPY /etc/xdg/starship.toml ~/.config/
$COPY /etc/xdg/kitty/kitty.conf ~/.config/kitty/

if [ ! -f ~/.local/state/noctalia/settings.toml ]; then
    mkdir -p ~/.local/state/noctalia
    touch ~/.local/state/noctalia/settings.toml
fi
cat << 'EOF' >> ~/.local/state/noctalia/settings.toml

[plugin_settings."soul/umbriel-keybinds"]
config_path = "~/.config/umbriel/keybinds.toml"

EOF

# Install noctalia vscode theme
code --install-extension Noctalia.noctaliatheme --force
if [ -f ~/.config/Code/User/settings.json ]; then
    jq '."workbench.colorTheme" = "NoctaliaTheme"' ~/.config/Code/User/settings.json > /tmp/settings.json
    mkdir -p ~/backup/.config/Code/User
    mv ~/.config/Code/User/settings.json ~/backup/.config/Code/User/
    mv /tmp/settings.json ~/.config/Code/User/
else
    echo '{"workbench.colorTheme":"NoctaliaTheme"}' > ~/.config/Code/User/settings.json
fi

# Install cursor plugin dependency
pip install --user win2xcur

# update tv channels
tv update-channels

# enable greeter-sync
sudo noctalia-greeter passwordless-sync enable "$(whoami)"

# Clean up likely cruft
CFG_CRUFT=(
    evolution
    goa-1.0
    gsconnect
    ibus
    kdeconnect
    kdedefaults
    qtvirtualkeyboard
    baloofilerc
    bluedevilglobalrc
    kaccessrc
    kactivitymanagerd-statsrc
    kactivitymanagerdrc
    kconf_updaterc
    kded5rc
    kglobalshortcutsrc
    konsolerc
    konsolesshconfig
    ktimezonedrc
    kwinoutputconfig.json
    kwinrc
    plasma-localerc
    plasma-org.kde.plasma.desktop-appletsrc
    plasmashellrc
    powermanagementprofilesrc
    nautilus
    mimeapps.list
    gnome-initial-setup-done
)
for file in "${CFG_CRUFT[@]}"; do
    path="$HOME/.config/$file"
    if [ -e "$path" ]; then
        mv "$path" ~/backup/.config/
    fi
done

SHARE_CRUFT=(
    baloo
    kactivitymanagerd
    klipper
    konsole
    kwalletd
    plasmalogin
    evolution
    gnome-settings-daemon
    gnome-shell
    ibus-typing-booster
    nautilus
    nautilus-python
    org.gnome.Ptyxis
)
for file in "${SHARE_CRUFT[@]}"; do
    path="$HOME/.local/share/$file"
    if [ -e "$path" ]; then
        mv "$path" ~/backup/.local/share/
    fi
done
