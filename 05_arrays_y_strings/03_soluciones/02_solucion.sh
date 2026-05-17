#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

ruta="/home/anghelo/documentos/informe_2024.tar.gz"
titulo="  bienvenido a bash journey  "
version="v2.1.0-beta"

echo "=== Operaciones sobre ruta ==="
printf "  %-30s %s\n" "Nombre del archivo:"   "${ruta##*/}"
printf "  %-30s %s\n" "Directorio:"           "${ruta%/*}"
printf "  %-30s %s\n" "Sin extensión (corta):" "${ruta%.*}"
printf "  %-30s %s\n" "Sin extensión (larga):" "${ruta%%.*}"
echo ""

echo "=== Operaciones sobre titulo ==="
sin_espacios="$(echo "$titulo" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
printf "  %-25s |%s|\n" "Sin espacios:"   "$sin_espacios"
printf "  %-25s %s\n"   "Mayúsculas:"     "${titulo^^}"
echo ""

echo "=== Operaciones sobre version ==="
printf "  %-25s %s\n" "Beta → stable:"   "${version/beta/stable}"
printf "  %-25s %s\n" "Sin 'v' inicial:" "${version#v}"

if [[ "$version" == v* ]]; then
    echo "  La versión empieza con 'v' ✓"
fi
