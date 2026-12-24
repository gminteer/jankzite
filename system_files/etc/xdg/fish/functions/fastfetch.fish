function fastfetch --wraps='/usr/bin/fastfetch --color (/usr/libexec/bazzite-bling-fastfetch) -c /usr/share/ublue-os/bazzite/fastfetch.jsonc' --wraps=/usr/bin/ --wraps='/usr/bin/fastfetch -c ~/.config/fastfetch/fastfetch.jsonc' --description 'alias fastfetch /usr/bin/fastfetch -c ~/.config/fastfetch/fastfetch.jsonc'
    /usr/bin/fastfetch -c ~/.config/fastfetch/fastfetch.jsonc $argv
end
