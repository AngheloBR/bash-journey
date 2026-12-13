#!/usr/bin/env bash
mostrar() {
    while IFS= read -r linea || [[ -n $linea ]]; do
        printf '> %s\n' "$linea"
    done
}
if (( $# == 0 )); then
    mostrar
elif [[ $# == 1 && -f $1 && -r $1 ]] && { mostrar < "$1"; } 2>/dev/null; then
    exit 0
else
    printf 'Revisa la ruta\n' >&2
    exit 2
fi
