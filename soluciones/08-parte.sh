#!/usr/bin/env bash
if [[ $# == 1 && $1 == --ayuda ]]; then
    printf 'Uso: parte < registro\n'
    exit 0
elif (( $# != 0 )); then
    printf 'Opción no válida\n' >&2
    exit 2
fi
imprimir() {
    printf 'Total: %d\nErrores: %d\nAvisos: %d\n' "$1" "$2" "$3"
}
total=0
errores=0
avisos=0
while IFS= read -r linea || [[ -n $linea ]]; do
    total=$((total + 1))
    case "$linea" in
        'ERROR '*) errores=$((errores + 1)) ;;
        'WARN '*) avisos=$((avisos + 1)) ;;
    esac
done
imprimir "$total" "$errores" "$avisos"
