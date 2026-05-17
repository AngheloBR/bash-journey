#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; GRIS="\033[90m"; RESET="\033[0m"

ORIGEN=""; DESTINO=""; NOMBRE="backup"; CONSERVAR=7; VERBOSE=false
ARCHIVO_INCOMPLETO=""

log() {
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] $*"
    echo -e "$msg"
    [[ -n "$DESTINO" ]] && echo "$msg" >> "${DESTINO}/backup.log" 2>/dev/null || true
}

verbose() { [[ "$VERBOSE" == true ]] && log "$*" || true; }
die()      { log "${ROJO}[ERROR]${RESET} $*" >&2; exit 1; }

cleanup() {
    if [[ -n "$ARCHIVO_INCOMPLETO" && -f "$ARCHIVO_INCOMPLETO" ]]; then
        log "${AMARILLO}[cleanup]${RESET} Eliminando backup incompleto..."
        rm -f "$ARCHIVO_INCOMPLETO"
    fi
}
trap cleanup EXIT

mostrar_ayuda() {
    cat << EOF
Uso: $0 -s <origen> -d <destino> [-n <nombre>] [-k <cantidad>] [-v]
  -s  Origen (requerido)
  -d  Destino (requerido)
  -n  Nombre base (default: backup)
  -k  Backups a conservar (default: 7)
  -v  Verbose
  -h  Ayuda
EOF
}

while getopts ":s:d:n:k:vh" opt; do
    case "$opt" in
        s) ORIGEN="$OPTARG" ;;
        d) DESTINO="$OPTARG" ;;
        n) NOMBRE="$OPTARG" ;;
        k) CONSERVAR="$OPTARG" ;;
        v) VERBOSE=true ;;
        h) mostrar_ayuda; exit 0 ;;
        :) die "-$OPTARG requiere argumento" ;;
        \?) die "Opción desconocida: -$OPTARG" ;;
    esac
done

[[ -z "$ORIGEN"  ]] && die "-s <origen> es requerido"
[[ -z "$DESTINO" ]] && die "-d <destino> es requerido"
[[ -d "$ORIGEN"  ]] || die "El origen '$ORIGEN' no existe o no es un directorio"

mkdir -p "$DESTINO"

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
ARCHIVO="${DESTINO}/${NOMBRE}_${TIMESTAMP}.tar.gz"
ARCHIVO_INCOMPLETO="$ARCHIVO"

log "${CYAN}─── Backup iniciado ──────────────────${RESET}"
verbose "Origen:    $ORIGEN"
verbose "Destino:   $ARCHIVO"
verbose "Conservar: $CONSERVAR backups"

log "Creando backup..."
if tar -czf "$ARCHIVO" "$ORIGEN" 2>/dev/null; then
    log "${VERDE}[✓]${RESET} Backup creado"
else
    die "No se pudo crear el backup"
fi

verbose "Verificando integridad..."
if tar -tzf "$ARCHIVO" > /dev/null 2>&1; then
    log "${VERDE}[✓]${RESET} Integridad verificada"
    ARCHIVO_INCOMPLETO=""
else
    die "El backup está corrupto"
fi

# Rotación
mapfile -t backups_existentes < <(ls -t "${DESTINO}/${NOMBRE}_"*.tar.gz 2>/dev/null)
if (( ${#backups_existentes[@]} > CONSERVAR )); then
    for viejo in "${backups_existentes[@]:$CONSERVAR}"; do
        verbose "Rotando: $(basename "$viejo")"
        rm -f "$viejo"
    done
fi

# Resumen
tamano="$(du -sh "$ARCHIVO" | cut -f1)"
total_backups="$(ls "${DESTINO}/${NOMBRE}_"*.tar.gz 2>/dev/null | wc -l)"
espacio_total="$(du -sh "$DESTINO" | cut -f1)"

log "${CYAN}─── Resumen ──────────────────────────${RESET}"
log "  Archivo:  $(basename "$ARCHIVO")"
log "  Tamaño:   $tamano"
log "  Backups:  $total_backups / $CONSERVAR"
log "  Espacio:  $espacio_total en $DESTINO"
