#!/usr/bin/env bash
# =============================================================================
# 03_variables_especiales.sh
# Variables especiales de Bash
# =============================================================================
# Bash tiene variables built-in con significado especial.
# No las puedes usar para otra cosa — están reservadas.

echo "=== Variables de posición ==="
# $0  → nombre del script
# $1  → primer argumento
# $2  → segundo argumento
# $N  → N-ésimo argumento

echo "Script:           $0"
echo "Argumento 1:      $1"
echo "Argumento 2:      $2"
echo ""

# Pruébalo así: bash 03_variables_especiales.sh hola mundo
# $1 = hola, $2 = mundo

echo "=== Argumentos en conjunto ==="
# $@  → todos los argumentos como lista separada (recomendado)
# $*  → todos los argumentos como un solo string
# $#  → cantidad de argumentos recibidos

echo "Todos los args (\$@): $@"
echo "Todos los args (\$*): $*"
echo "Cantidad de args:     $#"
echo ""

echo "=== Estado y procesos ==="
# $?  → código de salida del último comando (0 = éxito, !=0 = error)
# $$  → PID del script actual
# $!  → PID del último proceso en background
# $-  → opciones activas del shell

ls /tmp > /dev/null 2>&1
echo "Código de salida de 'ls /tmp': $?"

ls /directorio_inexistente > /dev/null 2>&1
echo "Código de salida de ls fallido: $?"

echo "PID de este script: $$"
echo ""

echo "=== \$@ vs \$* ==="
# La diferencia importa dentro de comillas dobles:
# "$@" → cada argumento como elemento separado → "arg1" "arg2" "arg3"
# "$*" → todos juntos como uno              → "arg1 arg2 arg3"

# Esto se nota al iterar (lo verás en el módulo de control de flujo)
echo "Con \$@:"
for arg in "$@"; do
    echo "  → $arg"
done
