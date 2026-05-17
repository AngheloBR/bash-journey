#!/usr/bin/env bash
# =============================================================================
# 02_señales_trap.sh
# Señales y trap en Bash
# =============================================================================
# trap permite interceptar señales y ejecutar código antes de que el script
# termine o sea interrumpido. Esencial para limpieza y manejo de errores.

# -----------------------------------------------------------------------------
# TRAP — sintaxis básica
# -----------------------------------------------------------------------------
# trap 'comando' SEÑAL [SEÑAL2 ...]
# trap 'comando' EXIT     → se ejecuta siempre al salir
# trap 'comando' INT      → Ctrl+C
# trap 'comando' TERM     → kill / SIGTERM
# trap 'comando' ERR      → cuando un comando falla (exit code != 0)

# -----------------------------------------------------------------------------
# TRAP EXIT — limpieza garantizada
# -----------------------------------------------------------------------------
ARCHIVO_TEMP="/tmp/trap_test_$$"   # $$ = PID, hace el nombre único

limpiar() {
    echo ""
    echo "[trap EXIT] Limpiando archivos temporales..."
    rm -f "$ARCHIVO_TEMP"
    echo "[trap EXIT] Listo. Script terminado limpiamente."
}

trap limpiar EXIT

# Crear archivo temporal
echo "datos temporales" > "$ARCHIVO_TEMP"
echo "Archivo temporal creado: $ARCHIVO_TEMP"
echo ""

# -----------------------------------------------------------------------------
# TRAP INT — manejar Ctrl+C
# -----------------------------------------------------------------------------
manejar_interrupcion() {
    echo ""
    echo "[trap INT] Ctrl+C detectado. Abortando..."
    exit 1
}

trap manejar_interrupcion INT

# -----------------------------------------------------------------------------
# TRAP ERR — manejar errores
# -----------------------------------------------------------------------------
manejar_error() {
    local linea="$1"
    echo "[trap ERR] Error en la línea $linea. Código: $?"
}

trap 'manejar_error $LINENO' ERR

echo "=== Demostración de trap ERR ==="
set -E   # hereda el trap ERR en funciones y subshells

# Comando que va a fallar — trap ERR lo captura
ls /directorio_inexistente_bash_journey 2>/dev/null || true

# Desactivar trap ERR para el resto
trap - ERR
echo ""

# -----------------------------------------------------------------------------
# TRAP — tabla de señales comunes
# -----------------------------------------------------------------------------
echo "=== Señales comunes ==="
printf "  %-10s %-8s %s\n" "Señal" "Número" "Descripción"
printf "  %-10s %-8s %s\n" "──────────" "──────" "───────────────────────────"
printf "  %-10s %-8s %s\n" "SIGHUP"  "1"  "Hangup / recargar config"
printf "  %-10s %-8s %s\n" "SIGINT"  "2"  "Interrupción (Ctrl+C)"
printf "  %-10s %-8s %s\n" "SIGQUIT" "3"  "Salir con core dump (Ctrl+\\)"
printf "  %-10s %-8s %s\n" "SIGKILL" "9"  "Matar inmediatamente (no ignorable)"
printf "  %-10s %-8s %s\n" "SIGTERM" "15" "Terminar limpiamente"
printf "  %-10s %-8s %s\n" "SIGSTOP" "19" "Pausar proceso"
printf "  %-10s %-8s %s\n" "SIGCONT" "18" "Continuar proceso pausado"
echo ""

# -----------------------------------------------------------------------------
# PATRÓN RECOMENDADO — script robusto
# -----------------------------------------------------------------------------
echo "=== Patrón robusto con trap ==="

set -euo pipefail
# -e  → salir si algún comando falla
# -u  → error si se usa variable no definida
# -o pipefail → falla si cualquier parte de un pipe falla

echo "Script ejecutándose de forma segura..."
echo "El trap EXIT limpiará al terminar."
