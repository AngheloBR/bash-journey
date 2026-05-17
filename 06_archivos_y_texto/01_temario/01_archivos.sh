#!/usr/bin/env bash
# =============================================================================
# 01_archivos.sh
# Leer y escribir archivos en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# ESCRIBIR EN ARCHIVOS
# -----------------------------------------------------------------------------
# >   → sobreescribe el archivo (lo crea si no existe)
# >>  → agrega al final del archivo

echo "=== Escribir archivos ==="

echo "Línea 1" > /tmp/test_bash.txt
echo "Línea 2" >> /tmp/test_bash.txt
echo "Línea 3" >> /tmp/test_bash.txt

echo "Archivo creado en /tmp/test_bash.txt"
echo ""

# Escribir múltiples líneas con heredoc
cat > /tmp/test_config.txt << EOF
# Config de prueba
nombre=bash-journey
version=1.0
autor=AngheloBR
debug=false
EOF

echo "Config creada en /tmp/test_config.txt"
echo ""

# -----------------------------------------------------------------------------
# LEER ARCHIVOS
# -----------------------------------------------------------------------------
echo "=== Leer con cat ==="
cat /tmp/test_bash.txt
echo ""

echo "=== Leer con while read ==="
while IFS= read -r linea; do
    echo "  → $linea"
done < /tmp/test_bash.txt
echo ""

echo "=== Leer línea por línea con número ==="
numero=1
while IFS= read -r linea; do
    printf "  %3d: %s\n" "$numero" "$linea"
    (( numero++ ))
done < /tmp/test_config.txt
echo ""

# -----------------------------------------------------------------------------
# VERIFICAR ARCHIVOS Y DIRECTORIOS
# -----------------------------------------------------------------------------
echo "=== Operadores de archivos ==="
archivo="/tmp/test_bash.txt"
directorio="/tmp"

# -f  existe y es archivo regular
# -d  existe y es directorio
# -e  existe (cualquier tipo)
# -r  tiene permiso de lectura
# -w  tiene permiso de escritura
# -x  tiene permiso de ejecución
# -s  existe y no está vacío
# -L  es un enlace simbólico

[[ -f "$archivo" ]]    && echo "  $archivo es un archivo regular"
[[ -d "$directorio" ]] && echo "  $directorio es un directorio"
[[ -r "$archivo" ]]    && echo "  $archivo tiene permiso de lectura"
[[ -w "$archivo" ]]    && echo "  $archivo tiene permiso de escritura"
[[ -s "$archivo" ]]    && echo "  $archivo no está vacío"
echo ""

# -----------------------------------------------------------------------------
# REDIRECCIÓN AVANZADA
# -----------------------------------------------------------------------------
echo "=== Redirección ==="

# stdout → archivo, stderr → /dev/null
ls /tmp/*.txt > /tmp/lista_txt.txt 2>/dev/null
echo "Archivos .txt en /tmp:"
cat /tmp/lista_txt.txt
echo ""

# stdout y stderr al mismo archivo
ls /tmp /ruta/falsa > /tmp/salida_completa.txt 2>&1
echo "Salida completa (stdout + stderr):"
cat /tmp/salida_completa.txt
echo ""

# -----------------------------------------------------------------------------
# LIMPIEZA
# -----------------------------------------------------------------------------
rm -f /tmp/test_bash.txt /tmp/test_config.txt /tmp/lista_txt.txt /tmp/salida_completa.txt
echo "Archivos temporales eliminados."
