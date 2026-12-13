#!/usr/bin/env bash
export LC_ALL=C
mapfile -t filas
patron='^[[:blank:]]*([0-9]{1,3})%[[:blank:]]*$'
if [[ ${#filas[@]} == 2 && ${filas[0]} == 'Use%' && ${filas[1]} =~ $patron ]]; then
    valor=$((10#${BASH_REMATCH[1]}))
    if (( valor <= 100 )); then
        printf '%d\n' "$valor"
        exit 0
    fi
fi
printf '?\n'
