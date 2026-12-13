#!/usr/bin/env bash
export LC_ALL=C
if [[ $# == 1 && $1 =~ ^20[0-9]{2}-[0-9]{2}-[0-9]{2}$ ]] &&
   dia=$(date -u -d "$1" +%F 2>/dev/null) && [[ $dia == "$1" ]]; then
    printf 'turno-%s.tar\n' "${dia//-/}"
else
    printf 'Fecha inválida\n' >&2
    exit 2
fi
