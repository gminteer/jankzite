#!/usr/bin/env

mkdir /usr/local/src
cd /usr/local/src
git clone https://github.com/SylEleuth/gruvbox-plus-icon-pack.git
mkdir -p /usr/local/share/icons
ln -s /usr/local/src/gruvbox-plus-icon-pack/Gruvbox-Plus-Dark /usr/local/share/icons/Gruvbox-Plus-Dark
ln -s /usr/local/srv/gruvbox-plus-icon-pack/Gruvbox-Plus-Light /usr/local/share/icons/Gruvbox-Plus-Light
gtk-update-icon-cache -f -t /usr/local/share/icons/Gruvbox-Plus-Dark
gtk-update-icon-cache -f -t /usr/local/share/icons/Gruvbox-Plus-Light
