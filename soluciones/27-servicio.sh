#!/usr/bin/env bash
mapfile -t filas
estado='?'
if (( ${#filas[@]} == 1 )); then
    case ${filas[0]} in
        active) estado=ACTIVO ;;
        failed) estado=FALLO ;;
        inactive) estado=PARADO ;;
        activating|deactivating|reloading) estado=CAMBIO ;;
    esac
fi
printf '%s\n' "$estado"
