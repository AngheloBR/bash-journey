#!/usr/bin/env bash
# =============================================================================
# 02_manejo_errores.sh
# Manejo de errores en Bash — set, exit codes, stderr
# =============================================================================

# -----------------------------------------------------------------------------
# SET — opciones de seguridad
# -----------------------------------------------------------------------------
# Estas 3 líneas deben estar en todo script de producción:

set -e          # salir si cualquier comando falla (exit code != 0)
set -u          # error si se usa variable no declarada
set -o pipefail # falla si cualquier parte de un pipe falla

# O en una línea:
# set -euo pipefail

# Para desactivar temporalmente:
# set +e   → desactiva -e
# set -e   → reactiva

echo "=== set -euo pipefail activado ==="
echo ""

# -----------------------------------------------------------------------------
# EXIT CODES — convenciones
# -----------------------------------------------------------------------------
# 0     → éxito
# 1     → error general
# 2     → uso incorrecto (argumentos inválidos)
# 126   → permiso denegado
# 127   → comando no encontrado
# 128+N → terminado por señal N (128+15=143 SIGTERM, 128+2=130 SIGINT)

echo "=== Exit codes ==="
printf "  %-6s %s\n" "0"   "Éxito"
printf "  %-6s %s\n" "1"   "Error general"
printf "  %-6s %s\n" "2"   "Uso incorrecto"
printf "  %-6s %s\n" "126" "Permiso denegado"
printf "  %-6s %s\n" "127" "Comando no encontrado"
echo ""

# -----------------------------------------------------------------------------
# STDERR — separar errores de salida normal
# -----------------------------------------------------------------------------
# Por convención, los mensajes de error van a stderr (fd 2), no stdout (fd 1).
# Así el usuario puede redirigir stdout sin perder los errores.

error() {
    echo "[ERROR] $*" >&2   # >&2 → redirigir a stderr
}

warn() {
    echo "[WARN]  $*" >&2
}

info() {
    echo "[INFO]  $*"        # stdout — salida normal
}

info  "Esto va a stdout"
warn  "Esto va a stderr"
error "Esto también va a stderr"
echo ""

# -----------------------------------------------------------------------------
# PATRÓN: función de error con exit
# -----------------------------------------------------------------------------
die() {
    local mensaje="$1"
    local codigo="${2:-1}"   # default exit code = 1
    echo "[FATAL] $mensaje" >&2
    exit "$codigo"
}

# Verificar dependencias
verificar_dependencia() {
    local cmd="$1"
    if ! command -v "$cmd" &>/dev/null; then
        die "Dependencia faltante: '$cmd'. Instálala primero." 127
    fi
    info "Dependencia OK: $cmd"
}

echo "=== Verificando dependencias ==="
verificar_dependencia "bash"
verificar_dependencia "grep"
verificar_dependencia "awk"
echo ""

# -----------------------------------------------------------------------------
# OR OPERATOR — manejar errores inline
# -----------------------------------------------------------------------------
echo "=== Manejo inline con || ==="

# En vez de dejar que set -e mate el script:
mkdir /tmp/test_scripting_real 2>/dev/null || true          # ignorar si ya existe
cp /archivo/inexistente /tmp/ 2>/dev/null || warn "cp falló, continuando"

echo "Script continúa después del error manejado"
echo ""

# -----------------------------------------------------------------------------
# VALIDAR ARGUMENTOS AL INICIO
# -----------------------------------------------------------------------------
validar_numero() {
    local valor="$1"
    local nombre="$2"
    if ! [[ "$valor" =~ ^[0-9]+$ ]]; then
        die "$nombre debe ser un número entero positivo, recibido: '$valor'" 2
    fi
}

echo "=== Validación de tipos ==="
validar_numero "42"    "puerto"
validar_numero "3000"  "timeout"
info "Validaciones pasadas"

# Limpiar
rm -rf /tmp/test_scripting_real
