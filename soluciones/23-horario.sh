#!/usr/bin/env bash
export LC_ALL=C
patron='^([01][0-9]|2[0-3]):([0-5][0-9])$'
if [[ $# != 1 || ! $1 =~ $patron ]]; then
    printf 'Usa HH:MM\n' >&2
    exit 2
fi
hora=$((10#${BASH_REMATCH[1]}))
minuto=$((10#${BASH_REMATCH[2]}))
printf '%d %d * * * /usr/bin/bash "$HOME/journey-diario.sh"\n' "$minuto" "$hora"
