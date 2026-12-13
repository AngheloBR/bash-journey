#!/usr/bin/env bash
export LC_ALL=C
regla='^([a-z][a-z0-9-]*):(OK|FALLO)$'
validas=0
fallos=0
while IFS= read -r linea || [[ -n $linea ]]; do
    if [[ $linea =~ $regla ]]; then
        validas=$((validas + 1))
        if [[ ${BASH_REMATCH[2]} == FALLO ]]; then
            fallos=$((fallos + 1))
        fi
    fi
done
if (( validas == 0 )); then
    printf 'Sin datos válidos\n' >&2
    exit 3
fi
printf 'Fallos observados: %d\n' "$fallos"
