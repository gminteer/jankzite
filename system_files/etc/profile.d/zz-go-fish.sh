#!/usr/bin/env bash

if [[ "$(id -u)" -eq 1000 && $- == *i* && -z "${DONT_FISH:-}" && -z "${BASH_EXECUTION_STRING:-}" ]]; then
    export SHELL=/usr/bin/fish
    exec /usr/bin/fish --login
fi
