#!/usr/bin/env bash
export LC_ALL=C
invalido() { printf 'Formato inválido\n' >&2; exit 64; }
porcentaje() { [[ $1 == '?' || $1 =~ ^(0|[1-9][0-9]?|100)$ ]]; }
decidir() { printf '%s\n' "$1"; exit "$2"; }
[[ $# == 3 ]] && porcentaje "$1" && porcentaje "$2" || invalido
case $3 in ACTIVO|PARADO|FALLO|CAMBIO|'?') ;; *) invalido ;; esac
if [[ $3 == FALLO || $3 == PARADO ]] ||
   { [[ $1 != '?' ]] && (( $1 >= 90 )); } ||
   { [[ $2 != '?' ]] && (( $2 <= 10 )); }; then
    decidir ALERTA 2
fi
if [[ $1 == '?' || $2 == '?' || $3 == '?' || $3 == CAMBIO ]]; then
    decidir PENDIENTE 3
fi
if (( $1 >= 80 || $2 <= 20 )); then decidir AVISO 1; fi
decidir OK 0
