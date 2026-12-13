#!/usr/bin/env bash
if [[ $# -ne 1 || -z $1 ]]; then
    printf 'Falta un nombre válido\n' >&2
    exit 2
fi
printf 'OK: %s\n' "$1"
