#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; GRIS="\033[90m"; RESET="\033[0m"

ENTORNO=""; RAMA=""; VERBOSE=false; DRY_RUN=false
TEMP="/tmp/deploy_$$"

cleanup() { rm -f "$TEMP"; }
trap cleanup EXIT

die()      { echo -e "${ROJO}[FATAL]${RESET} $1" >&2; exit 1; }
info()     { echo -e "${VERDE}[OK]${RESET}    $1"; }
warn()     { echo -e "${AMARILLO}[WARN]${RESET}  $1"; }
log()      { [[ "$VERBOSE" == true ]] && echo -e "${GRIS}[$(date '+%H:%M:%S')]${RESET} $1"; }
dry()      { echo -e "${CYAN}[dry-run]${RESET} $1"; }

separador() { echo -e "${CYAN}─────────────────────────────────────${RESET}"; }

fase() {
    local nombre="$1"; local accion="$2"; local segundos="${3:-0.5}"
    separador
    if [[ "$DRY_RUN" == true ]]; then
        dry "fase: $nombre"
        return
    fi
    echo -e "  ${AMARILLO}►${RESET} $accion"
    log "Iniciando: $nombre"
    sleep "$segundos"
    info "$nombre completado"
    echo ""
}

rollback() {
    echo ""
    echo -e "${ROJO}[ROLLBACK]${RESET} revirtiendo cambios..."
    sleep 0.5
    echo -e "${ROJO}[ROLLBACK]${RESET} sistema restaurado al estado anterior"
    exit 1
}

mostrar_ayuda() {
    cat << EOF
Uso: $0 -e <entorno> -b <rama> [-v] [-d] [-h]
  -e   Entorno: dev, staging, prod
  -b   Rama de git
  -v   Verbose
  -d   Dry-run
  -h   Ayuda
EOF
}

while getopts ":e:b:vdh" opt; do
    case "$opt" in
        e) ENTORNO="$OPTARG" ;;
        b) RAMA="$OPTARG" ;;
        v) VERBOSE=true ;;
        d) DRY_RUN=true ;;
        h) mostrar_ayuda; exit 0 ;;
        :) die "-$OPTARG requiere argumento" ;;
        \?) die "Opción desconocida: -$OPTARG" ;;
    esac
done

# Validaciones
[[ -z "$ENTORNO" ]] && die "-e <entorno> es requerido"
[[ -z "$RAMA"    ]] && die "-b <rama> es requerida"
[[ "$ENTORNO" =~ ^(dev|staging|prod)$ ]] || die "Entorno inválido: '$ENTORNO'. Usa: dev, staging, prod"

echo ""
echo -e "${CYAN}  ╔══════════════════════════════════╗${RESET}"
echo -e "${CYAN}  ║         DEPLOY SYSTEM            ║${RESET}"
echo -e "${CYAN}  ╚══════════════════════════════════╝${RESET}"
echo ""
printf "  %-12s %s\n" "Entorno:" "$ENTORNO"
printf "  %-12s %s\n" "Rama:"    "$RAMA"
printf "  %-12s %s\n" "Verbose:" "$VERBOSE"
printf "  %-12s %s\n" "Dry-run:" "$DRY_RUN"
echo ""

fase "backup_config"     "Creando backup de configuración..."    0.5
fase "detener_servicio"  "Deteniendo servicio $ENTORNO..."       0.3
fase "actualizar_codigo" "Actualizando desde rama '$RAMA'..."    0.8
fase "reiniciar_servicio" "Reiniciando servicio $ENTORNO..."     0.3

# Health check con posible fallo simulado
separador
if [[ "$DRY_RUN" == true ]]; then
    dry "fase: verificar_salud"
else
    echo -e "  ${AMARILLO}►${RESET} Verificando health check..."
    sleep 0.5
    if [[ "$ENTORNO" == "prod" && "$RAMA" == "broken" ]]; then
        warn "Health check falló"
        rollback
    fi
    info "Health check OK"
fi

echo ""
separador
echo -e "  ${VERDE}[✓] Deploy completado exitosamente${RESET}"
echo -e "  ${GRIS}Entorno: $ENTORNO | Rama: $RAMA${RESET}"
echo ""
