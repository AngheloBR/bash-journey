#!/usr/bin/env bash
# =============================================================================
# 04_quoting.sh
# Quoting en Bash — comillas simples, dobles y escape
# =============================================================================
# El quoting controla cómo bash interpreta caracteres especiales.
# Es uno de los temas más importantes y más fuente de bugs en bash.

nombre="Anghelo"
distro="CachyOS"

echo ""
echo "=== COMILLAS DOBLES \" \" ==="
# Permiten expansión de variables y comandos
# Los caracteres especiales como $ y ` funcionan dentro

echo "Hola $nombre"                    # → Hola Anghelo
echo "Distro: $distro — Shell: $SHELL" # → expande ambas variables
echo "Hoy es: $(date '+%d/%m/%Y')"     # → expande comando

echo ""
echo "=== COMILLAS SIMPLES ' ' ==="
# TODO se trata como texto literal
# Las variables NO se expanden

echo 'Hola $nombre'                    # → Hola $nombre  (literal)
echo 'Distro: $distro'                 # → Distro: $distro (literal)
echo 'Hoy es: $(date)'                 # → Hoy es: $(date) (literal)

echo ""
echo "=== SIN COMILLAS ==="
# Bash hace word splitting y expansión de globbing
# Puede causar comportamientos inesperados con espacios

archivo="mi archivo.txt"
# ls $archivo     ← ERROR: bash lo ve como dos argumentos: "mi" y "archivo.txt"
# ls "$archivo"   ← CORRECTO: bash lo ve como un solo argumento

echo "Siempre usa comillas dobles con variables que pueden tener espacios."

echo ""
echo "=== ESCAPE CON BACKSLASH \ ==="
# Escapa un solo carácter especial

echo "Precio: \$100"         # → Precio: $100  (el $ no se expande)
echo "Comilla: \"doble\""    # → Comilla: "doble"
echo "Backslash: \\"         # → Backslash: \
echo "Tab manual:\tnueva"    # → con tab (requiere echo -e o printf)
printf "Tab:\tnueva\n"

echo ""
echo "=== ANSI-C QUOTING \$' ' ==="
# Permite secuencias de escape tipo C dentro de comillas simples

echo $'Línea 1\nLínea 2'     # → salto de línea real
echo $'Col1\tCol2\tCol3'     # → tabs reales

echo ""
echo "=== REGLA DE ORO ==="
echo "Siempre pon tus variables entre comillas dobles: \"\$variable\""
echo "Usa comillas simples cuando quieras texto 100% literal."
