#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

# --- Tabla de info del script ---
echo "=== Info del script ==="
printf "%-16s %s\n"  "Script:"      "$0"
printf "%-16s %s\n"  "Argumentos:"  "$#"
printf "%-16s %s\n"  "Arg 1:"       "$1"
printf "%-16s %s\n"  "Arg 2:"       "$2"
printf "%-16s %s\n"  "Arg 3:"       "$3"
printf "%-16s %s\n"  "PID:"         "$$"
printf "%-16s %s\n"  "Último exit:" "$?"
echo ""

# --- Diferencia $@ vs $* ---
echo "=== Argumentos con \$@ ==="
for arg in "$@"; do
    echo "  → $arg"
done
