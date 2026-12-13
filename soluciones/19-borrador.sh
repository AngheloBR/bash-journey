#!/usr/bin/env bash
fallo() {
    printf 'No pude guardar\n' >&2
    exit 1
}
papel=$(mktemp 2>/dev/null) || fallo
trap 'rm -f -- "$papel"' EXIT
cat 2>/dev/null > "$papel" || fallo
if [[ ! -s $papel ]]; then
    printf 'Sin notas\n' >&2
    exit 3
fi
printf 'Borrador listo\n'
