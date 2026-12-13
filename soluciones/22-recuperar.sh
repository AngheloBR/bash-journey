#!/usr/bin/env bash
error() { printf '%s\n' "$1" >&2; exit "$2"; }
[[ $# == 1 && -d $1 && -f $1/turno.tar && ! -L $1/turno.tar ]] || error 'Revisa el paquete' 2
dir=$(cd -- "$1" && pwd -P) || error 'Revisa el paquete' 2
temporal=$(mktemp "$dir/.nota.XXXXXX" 2>/dev/null) || error 'No pude recuperar' 1
trap 'rm -f -- "$temporal"' EXIT
tar -xOf "$dir/turno.tar" turno.txt > "$temporal" 2>/dev/null || error 'No pude recuperar' 1
ln -T -- "$temporal" "$dir/recuperado.txt" 2>/dev/null || error 'No pude recuperar' 1
printf 'Nota recuperada\n'
