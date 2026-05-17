#!/usr/bin/env bash
# =============================================================================
# 04_while_until.sh
# Bucles while y until en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# WHILE — ejecuta mientras la condición sea VERDADERA
# -----------------------------------------------------------------------------
echo "=== while básico ==="
contador=1

while [[ "$contador" -le 5 ]]; do
    echo "  contador: $contador"
    (( contador++ ))
done

echo ""

# -----------------------------------------------------------------------------
# WHILE CON read — leer líneas de un archivo o input
# -----------------------------------------------------------------------------
echo "=== while read ==="
# Leer líneas de un string multilínea
while IFS= read -r linea; do
    echo "  línea: $linea"
done <<< "CachyOS
Arch
Kali
Ubuntu"

echo ""

# -----------------------------------------------------------------------------
# WHILE INFINITO CON break
# -----------------------------------------------------------------------------
echo "=== menú simple ==="
intentos=0

while true; do
    (( intentos++ ))
    echo "  Intento $intentos de 3"

    if [[ "$intentos" -ge 3 ]]; then
        echo "  Límite alcanzado. Saliendo."
        break
    fi
done

echo ""

# -----------------------------------------------------------------------------
# UNTIL — ejecuta mientras la condición sea FALSA
# -----------------------------------------------------------------------------
# until es el opuesto de while
# Se usa menos, pero es útil para esperar que algo ocurra

echo "=== until básico ==="
n=0

until [[ "$n" -ge 3 ]]; do
    echo "  n vale $n — todavía no llegamos a 3"
    (( n++ ))
done
echo "  n llegó a $n — until se detiene"

echo ""

# -----------------------------------------------------------------------------
# WHILE vs UNTIL — comparación
# -----------------------------------------------------------------------------
# while [ condición_verdadera ]  → ejecuta mientras sea true
# until [ condición_verdadera ]  → ejecuta mientras sea false

# Son equivalentes:
#   while [[ "$x" -lt 5 ]]
#   until [[ "$x" -ge 5 ]]

# -----------------------------------------------------------------------------
# LOOP CON CONTADOR Y PROGRESO
# -----------------------------------------------------------------------------
echo "=== progreso simulado ==="
total=5
actual=0

while [[ "$actual" -lt "$total" ]]; do
    (( actual++ ))
    printf "  Procesando [%d/%d]\r" "$actual" "$total"
    sleep 0.3
done
echo ""
echo "  Completado."
