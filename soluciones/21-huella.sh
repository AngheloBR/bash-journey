#!/usr/bin/env bash
export LC_ALL=C
revisar() { printf 'Revisa archivo y huella\n' >&2; exit 2; }
[[ $# == 2 && -f $1 && ! -L $1 && -r $1 && $2 =~ ^[0-9a-f]{64}$ ]] || revisar
actual=$(sha256sum 2>/dev/null < "$1") || revisar
if [[ ${actual%% *} != "$2" ]]; then
    printf 'Copia cambiada\n' >&2
    exit 3
fi
printf 'Copia intacta\n'
