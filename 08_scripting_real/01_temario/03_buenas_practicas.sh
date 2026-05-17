#!/usr/bin/env bash
# =============================================================================
# 03_buenas_practicas.sh
# Buenas prácticas en scripting Bash
# =============================================================================

# -----------------------------------------------------------------------------
# 1. SIEMPRE: shebang + set de seguridad
# -----------------------------------------------------------------------------
# #!/usr/bin/env bash
# set -euo pipefail

# -----------------------------------------------------------------------------
# 2. CONSTANTES EN MAYÚSCULAS, variables locales en minúsculas
# -----------------------------------------------------------------------------
readonly VERSION="1.0.0"
readonly NOMBRE_SCRIPT="${0##*/}"   # nombre del script sin path
readonly DIR_SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

USUARIO=""
VERBOSE=false

# -----------------------------------------------------------------------------
# 3. SIEMPRE COMILLAS DOBLES en variables
# -----------------------------------------------------------------------------
# Malo:
#   cp $archivo $destino       → falla si hay espacios
# Bueno:
#   cp "$archivo" "$destino"

archivo="mi archivo con espacios.txt"
echo "Archivo: '$archivo'"   # sin comillas se rompería en 4 palabras

# -----------------------------------------------------------------------------
# 4. [[ ]] SIEMPRE, nunca [ ] en bash moderno
# -----------------------------------------------------------------------------
# [ ] es POSIX sh — tiene edge cases con variables vacías
# [[ ]] es bash — más seguro y potente

# -----------------------------------------------------------------------------
# 5. $(comando) SIEMPRE, nunca `backticks`
# -----------------------------------------------------------------------------
# Backticks: fecha=`date`      ← difícil de leer, no se puede anidar
# Moderno:   fecha=$(date)     ← claro y anidable

fecha=$(date '+%Y-%m-%d')
hora=$(date '+%H:%M:%S')
echo "Fecha: $fecha — Hora: $hora"

# -----------------------------------------------------------------------------
# 6. FUNCIONES PEQUEÑAS Y CON UN SOLO PROPÓSITO
# -----------------------------------------------------------------------------
# Cada función hace UNA cosa. Si el nombre necesita "y", divídela.

obtener_timestamp() {
    date '+%Y%m%d_%H%M%S'
}

crear_backup() {
    local origen="$1"
    local destino="/tmp/backup_$(obtener_timestamp)"
    cp -r "$origen" "$destino" 2>/dev/null || return 1
    echo "$destino"
}

# -----------------------------------------------------------------------------
# 7. LOGGING CONSISTENTE
# -----------------------------------------------------------------------------
readonly LOG_FILE="/tmp/${NOMBRE_SCRIPT%.sh}.log"

log() {
    local nivel="$1"; shift
    local mensaje="$*"
    local ts; ts="$(date '+%H:%M:%S')"
    local linea="[$ts] [$nivel] $mensaje"
    echo "$linea"
    echo "$linea" >> "$LOG_FILE"
}

log INFO  "Script iniciado: $NOMBRE_SCRIPT v$VERSION"
log INFO  "Directorio: $DIR_SCRIPT"
log WARN  "Este es un mensaje de advertencia"

# -----------------------------------------------------------------------------
# 8. CLEANUP CON TRAP
# -----------------------------------------------------------------------------
cleanup() {
    rm -f "$LOG_FILE"
}
trap cleanup EXIT

# -----------------------------------------------------------------------------
# 9. EVITAR ERRORES COMUNES
# -----------------------------------------------------------------------------
echo ""
echo "=== Errores comunes a evitar ==="

# ❌ Mal: cd sin verificar
# cd /ruta/que/puede/no/existir
# rm -rf *   ← PELIGROSO si cd falló

# ✓ Bien:
if cd /tmp 2>/dev/null; then
    echo "  cd exitoso"
else
    echo "  cd falló — abortando" >&2
    exit 1
fi

# ❌ Mal: for i in $(ls)  ← se rompe con espacios
# ✓ Bien: for f in /tmp/*.sh

# ❌ Mal: [ $var == "valor" ]  ← falla si $var está vacía
# ✓ Bien: [[ "$var" == "valor" ]]

# ❌ Mal: if [ $? -eq 0 ]  ← verboso e innecesario
# ✓ Bien: if comando; then ...

echo ""
echo "=== Checklist de script robusto ==="
printf "  [✓] %s\n" \
    "shebang #!/usr/bin/env bash" \
    "set -euo pipefail" \
    "variables entre comillas dobles" \
    "local en variables de funciones" \
    "trap EXIT para limpieza" \
    "stderr para mensajes de error" \
    "validar argumentos al inicio" \
    "exit codes significativos"
