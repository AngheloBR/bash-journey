#!/usr/bin/env bash
export LC_ALL=C
declare -A estado=()
orden=()
regla='^([a-z][a-z0-9-]*):(OK|FALLO)$'
while IFS= read -r linea || [[ -n $linea ]]; do
    if [[ $linea =~ $regla ]]; then
        nombre=${BASH_REMATCH[1]}
        if [[ -z ${estado[$nombre]+presente} ]]; then
            orden+=("$nombre")
        fi
        estado[$nombre]=${BASH_REMATCH[2]}
    fi
done
for nombre in "${orden[@]}"; do
    printf '%s:%s\n' "$nombre" "${estado[$nombre]}"
done
