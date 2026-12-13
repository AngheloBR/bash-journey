#!/usr/bin/env bash
export LC_ALL=C
regla='^([a-z][a-z0-9-]*):(OK|FALLO)$'
if [[ $# == 1 && $1 =~ $regla ]]; then
    printf '%s tiene estado %s\n' "${BASH_REMATCH[1]}" "${BASH_REMATCH[2]}"
else
    printf 'Ficha inválida\n' >&2
    exit 2
fi
