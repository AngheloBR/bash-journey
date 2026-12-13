#!/usr/bin/env bash
export LC_ALL=C
if [[ $# != 1 || ! $1 =~ ^(0|[1-9][0-9]{0,2})$ ]] || (( $1 > 255 )); then
    printf 'Formato inválido\n' >&2
    exit 64
fi
case $1 in
    0) echo 'A TIEMPO' ;;
    124) echo 'TIEMPO AGOTADO' ;;
    125|126|127) echo 'NO DISPONIBLE' ;;
    *) echo 'FALLO' ;;
esac
