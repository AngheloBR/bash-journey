#!/usr/bin/env bash
error() { printf '%s\n' "$1" >&2; exit "$2"; }
[[ $# == 1 && -d $1 ]] || error 'Revisa las notas' 2
dir=$(cd -- "$1" && pwd -P) || error 'Revisa las notas' 2
for nombre in turno.txt equipos.txt; do
    [[ -f $dir/$nombre && ! -L $dir/$nombre ]] || error 'Revisa las notas' 2
done
temporal=$(mktemp "$dir/.paquete.XXXXXX" 2>/dev/null) || error 'Copia no creada' 1
trap 'rm -f -- "$temporal"' EXIT
tar -cf "$temporal" -C "$dir" turno.txt equipos.txt 2>/dev/null || error 'Copia no creada' 1
ln -T -- "$temporal" "$dir/turno.tar" 2>/dev/null || error 'Copia no creada' 1
printf 'Copia creada\n'
