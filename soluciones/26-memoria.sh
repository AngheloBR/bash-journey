#!/usr/bin/env bash
export LC_ALL=C
declare -A valores=()
duda() { printf '?\n'; exit 0; }
while read -r clave valor unidad resto || [[ -n $clave ]]; do
    case "$clave" in
        MemTotal:|MemAvailable:)
            [[ -z ${valores[$clave]+x} && $valor =~ ^[0-9]{1,12}$ &&
               $unidad == kB && -z $resto ]] || duda
            valores[$clave]=$((10#$valor)) ;;
    esac
done
total=${valores[MemTotal:]-0}
libre=${valores[MemAvailable:]-}
[[ -n $libre ]] && (( total > 0 && libre <= total )) || duda
printf '%d\n' "$((libre * 100 / total))"
