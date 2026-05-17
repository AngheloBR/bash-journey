#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

if [[ -z "$1" ]]; then
    echo "Uso: $0 <numero>"
    exit 1
fi

numero="$1"

if [[ "$numero" -lt 0 ]]; then
    echo "Número negativo"
elif [[ "$numero" -eq 0 ]]; then
    echo "Cero"
elif [[ "$numero" -ge 1 && "$numero" -le 10 ]]; then
    echo "Número pequeño"
elif [[ "$numero" -ge 11 && "$numero" -le 99 ]]; then
    echo "Número mediano"
else
    echo "Número grande"
fi

if (( numero % 2 == 0 )); then
    echo "Es par"
else
    echo "Es impar"
fi
