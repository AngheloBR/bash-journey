#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

# --- Variables de entorno del sistema ---
echo "=== Variables de entorno ==="
printf "%-10s %s\n" "USER:"  "$USER"
printf "%-10s %s\n" "HOME:"  "$HOME"
printf "%-10s %s\n" "SHELL:" "$SHELL"
printf "%-10s %s\n" "TERM:"  "$TERM"
printf "%-10s %s\n" "LANG:"  "$LANG"
echo ""

# --- Variable local vs exportada ---
proyecto="bash-journey"
export proyecto_version="1.0"

echo "=== Subshell test ==="
bash -c 'echo "proyecto:         $proyecto"'
bash -c 'echo "proyecto_version: $proyecto_version"'
echo ""

# --- Conclusión ---
echo "=== Conclusión ==="
echo "Una variable local solo existe en el shell actual."
echo "Una variable exportada es heredada por los subshells."
echo "Sin export, los procesos hijos no pueden verla."
