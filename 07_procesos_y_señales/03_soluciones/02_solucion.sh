#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

ARCHIVO_DATA="/tmp/op_data_$$.txt"
ARCHIVO_LOCK="/tmp/op_lock_$$.txt"
ARCHIVO_LOG="/tmp/op_log_$$.txt"

# Crear archivos temporales
touch "$ARCHIVO_DATA" "$ARCHIVO_LOCK" "$ARCHIVO_LOG"
echo "Archivos temporales creados."

# --- Limpieza ---
limpiar() {
    echo ""
    echo "[limpieza] Eliminando archivos temporales..."
    rm -f "$ARCHIVO_DATA" "$ARCHIVO_LOCK" "$ARCHIVO_LOG"
    echo "[limpieza] Hecho."
}

trap limpiar EXIT
trap 'echo ""; echo "Interrumpido por usuario."; exit 1' INT

# --- Operación simulada ---
echo ""
echo "Iniciando operación..."
echo ""

for i in $(seq 1 10); do
    echo "Paso $i/10 completado" >> "$ARCHIVO_LOG"
    printf "\r  Progreso: [%d/10]" "$i"
    sleep 0.5
done

echo ""
echo ""
echo "Operación completada exitosamente."
echo ""
echo "Contenido del log:"
cat "$ARCHIVO_LOG"
