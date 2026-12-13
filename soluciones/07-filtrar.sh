#!/usr/bin/env bash
es_error() {
    local texto=$1
    case "$texto" in
        'ERROR '*) return 0 ;;
        *) return 1 ;;
    esac
}
errores=()
while IFS= read -r linea || [[ -n $linea ]]; do
    if es_error "$linea"; then
        errores+=("$linea")
    fi
done
printf 'Errores: %d\n' "${#errores[@]}"
for linea in "${errores[@]}"; do
    printf '%s\n' "$linea"
done
