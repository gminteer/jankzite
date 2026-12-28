# environment.d doesn't get evaluted in VT sessions
if [ $- == *i* ]; then
    export EZA_ICONS_AUTO=true
    export STARSHIP_CONFIG=/etc/xdg/starship.toml
fi
