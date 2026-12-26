function jankfetch --wraps='/usr/bin/fastfetch -c /usr/share/ublue-os/jankzite/jankfetch.jsonc' --description 'run fastfetch with jankzite config'
    command fastfetch -c /usr/share/ublue-os/jankzite/jankfetch.jsonc $argv
end
