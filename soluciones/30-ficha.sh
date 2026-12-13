#!/usr/bin/env bash
export LC_ALL=C
declare -A ficha=()
error() { printf 'Formato inválido\n' >&2; exit 64; }
while IFS= read -r linea || [[ -n $linea ]]; do
    [[ $linea == *=* ]] || error
    clave=${linea%%=*}
    valor=${linea#*=}
    case $clave in
        disco|memoria) [[ $valor == '?' || $valor =~ ^(0|[1-9][0-9]?|100)$ ]] || error ;;
        servicio) case $valor in ACTIVO|FALLO|PARADO|CAMBIO|'?') ;; *) error ;; esac ;;
        *) error ;;
    esac
    [[ ! ${ficha[$clave]+x} ]] || error
    ficha[$clave]=$valor
done
(( ${#ficha[@]} == 3 )) || error
printf '%s %s %s\n' "${ficha[disco]}" "${ficha[memoria]}" "${ficha[servicio]}"
