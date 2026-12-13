#!/usr/bin/env bash
export LC_ALL=C
fallar() {
    printf 'Revisa las opciones\n' >&2
    exit 2
}
modo=TODOS
while getopts ':he:' opcion; do
    [[ $modo == TODOS ]] || fallar
    case "$opcion" in
        h) modo=AYUDA ;;
        e) [[ $OPTARG == OK || $OPTARG == FALLO ]] || fallar
           modo=$OPTARG ;;
        *) fallar ;;
    esac
done
shift "$((OPTIND - 1))"
(( $# == 0 )) || fallar
if [[ $modo == AYUDA ]]; then
    printf 'Uso: panel [-e OK|FALLO] < registro\n'
    exit 0
fi
regla='^([a-z][a-z0-9-]*):(OK|FALLO)$'
declare -A estado=()
orden=()
descartadas=0
while IFS= read -r linea || [[ -n $linea ]]; do
    if [[ $linea =~ $regla ]]; then
        nombre=${BASH_REMATCH[1]}
        if [[ -z ${estado[$nombre]+presente} ]]; then
            orden+=("$nombre")
        fi
        estado[$nombre]=${BASH_REMATCH[2]}
    else
        descartadas=$((descartadas + 1))
    fi
done
if (( ${#orden[@]} == 0 )); then
    printf 'Sin datos válidos\n' >&2
    exit 3
fi
printf 'Equipos: %d\nDescartadas: %d\n' "${#orden[@]}" "$descartadas"
for nombre in "${orden[@]}"; do
    if [[ $modo == TODOS || $modo == "${estado[$nombre]}" ]]; then
        printf '%s:%s\n' "$nombre" "${estado[$nombre]}"
    fi
done
