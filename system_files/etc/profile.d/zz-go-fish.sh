#!/usr/bin/env bash

if [[ "$(id -u)" -eq 1000 && $- == *i* && -z "${DONT_FISH:-}" && -z "${BASH_EXECUTION_STRING:-}" ]]; then
    FISH="$(command -v fish)"
    if [[ -n "$FISH" && -x "$FISH" ]]; then
        export SHELL=$FISH
        exec "$FISH" --login
    fi
fi
