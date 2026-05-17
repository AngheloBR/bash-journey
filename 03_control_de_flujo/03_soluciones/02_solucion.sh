#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

archivos=("reporte.pdf" "script.sh" "notas.md" "app.py" "config.yml" "foto.png" "datos.js")

for archivo in "${archivos[@]}"; do
    case "$archivo" in
        *.sh)
            tipo="Script Bash" ;;
        *.py)
            tipo="Script Python" ;;
        *.js)
            tipo="Script JavaScript" ;;
        *.md)
            tipo="Documento Markdown" ;;
        *.pdf)
            tipo="Documento PDF" ;;
        *.yml|*.yaml)
            tipo="Configuración" ;;
        *.png|*.jpg|*.jpeg)
            tipo="Imagen" ;;
        *)
            tipo="Tipo desconocido" ;;
    esac

    printf "%-18s → %s\n" "$archivo" "$tipo"
done
