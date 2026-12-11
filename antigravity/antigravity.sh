#!/usr/bin/env bash

XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

ANTIGRAVITY_USER_FLAGS=()
if [[ -f "$XDG_CONFIG_HOME/antigravity-flags.conf" ]]; then
    mapfile -t _raw_lines < <(sed 's/#.*//' "$XDG_CONFIG_HOME/antigravity-flags.conf")
    for _line in "${_raw_lines[@]}"; do
        # shellcheck disable=SC2206
        ANTIGRAVITY_USER_FLAGS+=($_line)
    done
fi

exec /opt/antigravity/antigravity "${ANTIGRAVITY_USER_FLAGS[@]}" "$@"
