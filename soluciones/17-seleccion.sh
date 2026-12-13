#!/usr/bin/env bash
export LC_ALL=C
if [[ $# != 1 || ! -d $1 ]]; then
    printf 'Revisa la carpeta\n' >&2
    exit 2
fi
shopt -s nullglob
shopt -u dotglob
for ruta in "$1"/*.txt; do
    if [[ -f $ruta && ! -L $ruta ]]; then
        printf '%s\n' "${ruta##*/}"
    fi
done
