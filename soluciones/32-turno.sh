#!/usr/bin/env bash
set -o pipefail
dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
error() { printf 'Formato inválido\n' >&2; exit 64; }
[[ $# == 1 ]] || error
case $1 in
    --local) datos=$(bash "$dir/31-lectura.sh" --local | bash "$dir/30-ficha.sh") || exit 64 ;;
    --ficha) datos=$(bash "$dir/30-ficha.sh") || exit 64 ;;
    *) error ;;
esac
read -r disco memoria servicio <<< "$datos"
estado=$(bash "$dir/28-criterio.sh" "$disco" "$memoria" "$servicio")
codigo=$?
case $estado in
    OK) paso='Guarda esta lectura como referencia.' ;;
    AVISO) paso='Compara con la lectura anterior.' ;;
    ALERTA) paso='Revisa primero la señal crítica.' ;;
    PENDIENTE) paso='Repite la consulta incompleta.' ;;
    *) exit 1 ;;
esac
[[ $disco == '?' ]] || disco+=%
[[ $memoria == '?' ]] || memoria+=%
printf '%s\nDisco usado %s | RAM disponible %s | Servicio %s\n%s\n' "$estado" "$disco" "$memoria" "$servicio" "$paso"
exit "$codigo"
