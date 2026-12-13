#!/usr/bin/env bash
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
    printf 'Uso: filtro [-e OK|FALLO]\n'
else
    printf 'Modo: %s\n' "$modo"
fi
