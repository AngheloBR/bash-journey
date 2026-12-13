#!/usr/bin/env bash
export LC_ALL=C
set -o pipefail
uso() { printf 'Revisa origen, destino y fecha\n' >&2; exit 2; }
fallo() { printf 'Respaldo fallido\n' >&2; exit 1; }
omitida() { printf 'Ya existe: %s\n' "$nombre"; exit 0; }
[[ ( $# == 2 || $# == 3 ) && -d $1 && -d $2 ]] || uso
origen=$(cd -- "$1" && pwd -P) || uso
destino=$(cd -- "$2" && pwd -P) || uso
for nota in turno.txt equipos.txt; do
    [[ -f $origen/$nota && -r $origen/$nota && ! -L $origen/$nota ]] || uso
done
if (( $# == 3 )); then
    [[ $3 =~ ^20[0-9]{2}-[0-9]{2}-[0-9]{2}$ ]] || uso
    dia=$(date -u -d "$3" +%F 2>/dev/null) || uso
    [[ $dia == "$3" ]] || uso
    sello=${dia//-/}
else
    sello=$(date +%Y%m%d) || fallo
fi
nombre="turno-$sello.tar"
final="$destino/$nombre"
[[ ! -e $final && ! -L $final ]] || omitida
temporal=$(mktemp "$destino/.turno.XXXXXX" 2>/dev/null) || fallo
trap 'rm -f -- "$temporal"' EXIT
tar -cf "$temporal" -C "$origen" turno.txt equipos.txt 2>/dev/null || fallo
comparar() {
    tar -xOf "$temporal" "$1" | cmp - "$origen/$1"
}
for nota in turno.txt equipos.txt; do
    comparar "$nota" >/dev/null 2>&1 || fallo
done
if ! ln -T -- "$temporal" "$final" 2>/dev/null; then
    [[ ! -e $final && ! -L $final ]] || omitida
    fallo
fi
printf 'Verificada: %s\n' "$nombre"
