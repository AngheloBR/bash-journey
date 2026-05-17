#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — case + for
# =============================================================================

# INSTRUCCIONES:
# Tienes esta lista de archivos:
#   "reporte.pdf" "script.sh" "notas.md" "app.py" "config.yml" "foto.png" "datos.js"
#
# 1. Usa un for para iterar sobre la lista
# 2. Dentro del for usa un case para clasificar cada archivo por extensión:
#    .sh  → "Script Bash"
#    .py  → "Script Python"
#    .js  → "Script JavaScript"
#    .md  → "Documento Markdown"
#    .pdf → "Documento PDF"
#    .yml → "Configuración"
#    .png|.jpg|.jpeg → "Imagen"
#    *    → "Tipo desconocido"
#
# La salida debe verse así:
#   reporte.pdf    → Documento PDF
#   script.sh      → Script Bash
#   ...
#
# Usa printf para alinear las columnas.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
