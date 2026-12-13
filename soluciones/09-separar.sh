#!/usr/bin/env bash
if [[ $# != 1 || $1 != *:* ]]; then
    printf 'Usa nombre:estado\n' >&2
    exit 2
fi
printf '%s → %s\n' "${1%%:*}" "${1#*:}"
