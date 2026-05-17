#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

es_numero() {
    [[ "$1" =~ ^-?[0-9]+$ ]]
}

valor_absoluto() {
    local n="$1"
    if (( n < 0 )); then
        echo $(( n * -1 ))
    else
        echo "$n"
    fi
}

repetir() {
    local texto="$1"
    local veces="$2"
    for (( i=0; i<veces; i++ )); do
        echo "$texto"
    done
}

# --- Demos ---
echo "=== es_numero ==="
if es_numero "42";    then echo "42 es número";     else echo "42 no es número";     fi
if es_numero "hola";  then echo "hola es número";   else echo "hola no es número";   fi
if es_numero "-15";   then echo "-15 es número";    else echo "-15 no es número";    fi
echo ""

echo "=== valor_absoluto ==="
echo "abs(-42) = $(valor_absoluto -42)"
echo "abs(7)   = $(valor_absoluto 7)"
echo ""

echo "=== repetir ==="
repetir "Bash" 3
repetir "🐧 Linux" 2
