#!/usr/bin/env bash
# =============================================================================
# sysguard.sh
# Proyecto Final — Bash Journey
# =============================================================================
# SysGuard es un script de administración y monitoreo del sistema.
# Integra todo lo visto en el curso: variables, control de flujo, funciones,
# arrays, strings, archivos, procesos, señales, flags y automatización.
#
# Autor:   AngheloBR
# Versión: 1.0.0
# Uso:     ./sysguard.sh [opciones]
# =============================================================================

set -euo pipefail

# =============================================================================
# CONFIGURACIÓN GLOBAL
# =============================================================================
readonly VERSION="1.0.0"
readonly NOMBRE_SCRIPT="${0##*/}"
readonly DIR_SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
readonly LOG_DIR="${HOME}/.sysguard/logs"
readonly BACKUP_DIR="${HOME}/.sysguard/backups"
readonly LOG_FILE="${LOG_DIR}/sysguard_${TIMESTAMP}.log"

# Umbrales
readonly UMBRAL_CPU=80
readonly UMBRAL_MEM=85
readonly UMBRAL_DISCO=90
readonly MAX_BACKUPS=5

# Colores
readonly VERDE="\033[32m"
readonly ROJO="\033[31m"
readonly AMARILLO="\033[33m"
readonly CYAN="\033[36m"
readonly MAGENTA="\033[35m"
readonly GRIS="\033[90m"
readonly BOLD="\033[1m"
readonly RESET="\033[0m"

# Flags
MODULO_MONITOR=false
MODULO_BACKUP=false
MODULO_SCAN=false
MODULO_REPORT=false
BACKUP_ORIGEN=""
VERBOSE=false
DRY_RUN=false
ARCHIVO_INCOMPLETO=""

# =============================================================================
# UTILIDADES
# =============================================================================

log() {
    local nivel="$1"; shift
    local mensaje="$*"
    local ts; ts="$(date '+%H:%M:%S')"
    local linea="[$ts] [$nivel] $mensaje"

    case "$nivel" in
        INFO)  echo -e "${VERDE}[INFO]${RESET}  $mensaje" ;;
        WARN)  echo -e "${AMARILLO}[WARN]${RESET}  $mensaje" ;;
        ERROR) echo -e "${ROJO}[ERROR]${RESET} $mensaje" >&2 ;;
        VERBOSE) [[ "$VERBOSE" == true ]] && echo -e "${GRIS}[....] $mensaje${RESET}" || return 0 ;;
    esac

    mkdir -p "$LOG_DIR"
    echo "$linea" >> "$LOG_FILE"
}

die() {
    log ERROR "$1"
    exit "${2:-1}"
}

separador() {
    local titulo="$1"
    local ancho=50
    local relleno
    relleno=$(printf '─%.0s' $(seq 1 $(( ancho - ${#titulo} - 5 ))))
    echo -e "${CYAN}${BOLD}─── ${titulo} ${relleno}${RESET}"
}

cleanup() {
    if [[ -n "$ARCHIVO_INCOMPLETO" && -f "$ARCHIVO_INCOMPLETO" ]]; then
        log WARN "Eliminando backup incompleto: $(basename "$ARCHIVO_INCOMPLETO")"
        rm -f "$ARCHIVO_INCOMPLETO"
    fi
    log VERBOSE "Sesión terminada."
}
trap cleanup EXIT
trap 'echo ""; die "Interrumpido por usuario." 130' INT

mostrar_ayuda() {
    cat << EOF

${BOLD}SysGuard v${VERSION}${RESET} — Administración y monitoreo del sistema

${BOLD}USO:${RESET}
  $NOMBRE_SCRIPT [opciones]

${BOLD}MÓDULOS:${RESET}
  -m            Monitor del sistema (CPU, RAM, disco, servicios)
  -b <origen>   Backup de un directorio
  -s            Escaneo de puertos locales
  -r            Reporte completo (todos los módulos → archivo)

${BOLD}OPCIONES:${RESET}
  -v            Verbose
  -d            Dry-run (no ejecuta acciones reales)
  -h            Esta ayuda

${BOLD}EJEMPLOS:${RESET}
  $NOMBRE_SCRIPT -m
  $NOMBRE_SCRIPT -b /etc -v
  $NOMBRE_SCRIPT -r
  $NOMBRE_SCRIPT -m -s -v
  $NOMBRE_SCRIPT -b /home/anghelo -d

EOF
}

header() {
    echo -e "${CYAN}${BOLD}"
    echo "  ╔══════════════════════════════════════════════╗"
    echo "  ║           SysGuard v${VERSION}                    ║"
    echo "  ║     Administración y monitoreo del sistema   ║"
    echo "  ╚══════════════════════════════════════════════╝"
    echo -e "${RESET}"
    printf "  %-14s %s\n" "Host:"    "$(hostname)"
    printf "  %-14s %s\n" "Usuario:" "$(whoami)"
    printf "  %-14s %s\n" "Fecha:"   "$(date '+%d/%m/%Y %H:%M:%S')"
    printf "  %-14s %s\n" "Kernel:"  "$(uname -r)"
    echo ""
}

# =============================================================================
# MÓDULO: MONITOR
# =============================================================================

monitor_cpu() {
    local cpu
    cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d. -f1)

    printf "  %-12s " "CPU:"
    if (( cpu > UMBRAL_CPU )); then
        echo -e "${ROJO}${BOLD}${cpu}%${RESET} ${ROJO}⚠ ALERTA (umbral: ${UMBRAL_CPU}%)${RESET}"
        log WARN "CPU al ${cpu}% — supera umbral de ${UMBRAL_CPU}%"
    elif (( cpu > 60 )); then
        echo -e "${AMARILLO}${cpu}%${RESET}"
    else
        echo -e "${VERDE}${cpu}%${RESET}"
    fi
}

monitor_memoria() {
    local mem_total mem_usada mem_libre mem_pct
    mem_total=$(free -m | awk 'NR==2{print $2}')
    mem_usada=$(free -m | awk 'NR==2{print $3}')
    mem_libre=$(free -m | awk 'NR==2{print $4}')
    mem_pct=$(( mem_usada * 100 / mem_total ))

    printf "  %-12s " "Memoria:"
    if (( mem_pct > UMBRAL_MEM )); then
        echo -e "${ROJO}${BOLD}${mem_pct}%${RESET} ${ROJO}(${mem_usada}/${mem_total}MB libres: ${mem_libre}MB) ⚠ ALERTA${RESET}"
        log WARN "Memoria al ${mem_pct}% — supera umbral de ${UMBRAL_MEM}%"
    elif (( mem_pct > 70 )); then
        echo -e "${AMARILLO}${mem_pct}% (${mem_usada}/${mem_total}MB)${RESET}"
    else
        echo -e "${VERDE}${mem_pct}% (${mem_usada}/${mem_total}MB)${RESET}"
    fi
}

monitor_disco() {
    while IFS= read -r linea; do
        local uso montaje particion
        uso=$(echo "$linea" | awk '{print $5}' | tr -d '%')
        montaje=$(echo "$linea" | awk '{print $6}')
        particion=$(echo "$linea" | awk '{print $1}')

        printf "  %-12s " "Disco $montaje:"
        if (( uso > UMBRAL_DISCO )); then
            echo -e "${ROJO}${BOLD}${uso}%${RESET} ${ROJO}($particion) ⚠ ALERTA${RESET}"
            log WARN "Disco $montaje al ${uso}%"
        elif (( uso > 75 )); then
            echo -e "${AMARILLO}${uso}% ($particion)${RESET}"
        else
            echo -e "${VERDE}${uso}% ($particion)${RESET}"
        fi
    done < <(df -h | grep -v tmpfs | grep -v udev | grep -v Filesystem)
}

monitor_servicios() {
    local servicios=("ssh" "NetworkManager" "cron" "systemd-resolved" "ufw")

    echo ""
    echo -e "  ${GRIS}Servicios:${RESET}"
    for srv in "${servicios[@]}"; do
        if systemctl is-active --quiet "$srv" 2>/dev/null; then
            printf "    ${VERDE}[✓]${RESET} %-20s activo\n" "$srv"
        else
            printf "    ${GRIS}[–]${RESET} %-20s inactivo\n" "$srv"
        fi
    done
}

monitor_uptime() {
    printf "  %-12s %s\n" "Uptime:" "$(uptime -p 2>/dev/null || uptime)"
}

modulo_monitor() {
    separador "MONITOR DEL SISTEMA"
    echo ""
    monitor_uptime
    monitor_cpu
    monitor_memoria
    monitor_disco
    monitor_servicios
    echo ""
    log INFO "Módulo monitor completado."
}

# =============================================================================
# MÓDULO: BACKUP
# =============================================================================

modulo_backup() {
    local origen="$1"

    separador "BACKUP"
    echo ""

    [[ -d "$origen" ]] || die "El origen '$origen' no existe o no es un directorio."

    if [[ "$DRY_RUN" == true ]]; then
        log INFO "[dry-run] Se crearía backup de: $origen"
        log INFO "[dry-run] Destino: $BACKUP_DIR"
        echo ""
        return
    fi

    mkdir -p "$BACKUP_DIR"

    local nombre_base; nombre_base="$(basename "$origen")"
    local archivo="${BACKUP_DIR}/${nombre_base}_${TIMESTAMP}.tar.gz"
    ARCHIVO_INCOMPLETO="$archivo"

    log INFO "Origen:  $origen"
    log INFO "Destino: $archivo"
    log VERBOSE "Creando archivo tar.gz..."

    if tar -czf "$archivo" "$origen" 2>/dev/null; then
        log INFO "Backup creado correctamente."
    else
        die "No se pudo crear el backup."
    fi

    log VERBOSE "Verificando integridad..."
    if tar -tzf "$archivo" > /dev/null 2>&1; then
        log INFO "Integridad verificada."
        ARCHIVO_INCOMPLETO=""
    else
        die "El backup creado está corrupto."
    fi

    # Rotación
    local -a backups_existentes
    mapfile -t backups_existentes < <(ls -t "${BACKUP_DIR}/${nombre_base}_"*.tar.gz 2>/dev/null)

    if (( ${#backups_existentes[@]} > MAX_BACKUPS )); then
        for viejo in "${backups_existentes[@]:$MAX_BACKUPS}"; do
            log VERBOSE "Rotando backup viejo: $(basename "$viejo")"
            rm -f "$viejo"
        done
        log INFO "Rotación completada. Se mantienen $MAX_BACKUPS backups."
    fi

    local tamano; tamano="$(du -sh "$archivo" | cut -f1)"
    local total; total="$(ls "${BACKUP_DIR}/${nombre_base}_"*.tar.gz 2>/dev/null | wc -l)"

    echo ""
    printf "  %-14s %s\n" "Archivo:"  "$(basename "$archivo")"
    printf "  %-14s %s\n" "Tamaño:"   "$tamano"
    printf "  %-14s %s / $MAX_BACKUPS\n" "Backups:"  "$total"
    echo ""
    log INFO "Módulo backup completado."
}

# =============================================================================
# MÓDULO: SCAN DE PUERTOS
# =============================================================================

escanear_puerto() {
    local host="$1"
    local puerto="$2"
    if timeout 1 bash -c "echo >/dev/tcp/$host/$puerto" 2>/dev/null; then
        printf "    ${VERDE}[ABIERTO]${RESET}  %-6s\n" "$puerto"
        return 0
    else
        printf "    ${GRIS}[CERRADO]${RESET} %-6s\n" "$puerto"
        return 1
    fi
}

modulo_scan() {
    separador "ESCANEO DE PUERTOS (localhost)"
    echo ""

    local -a puertos=(21 22 23 25 53 80 443 3000 3306 5432 6379 8080 8443 9000)
    local -a pids=()
    local abiertos=0

    if [[ "$DRY_RUN" == true ]]; then
        log INFO "[dry-run] Se escanearían ${#puertos[@]} puertos en localhost"
        echo ""
        return
    fi

    log VERBOSE "Escaneando ${#puertos[@]} puertos en paralelo..."
    local inicio; inicio=$(date +%s%N)

    for puerto in "${puertos[@]}"; do
        escanear_puerto "localhost" "$puerto" &
        pids+=($!)
    done

    for pid in "${pids[@]}"; do
        wait "$pid" && (( abiertos++ )) || true
    done

    local fin; fin=$(date +%s%N)
    local ms=$(( (fin - inicio) / 1000000 ))

    echo ""
    printf "  %-14s %d de %d\n" "Abiertos:"  "$abiertos"  "${#puertos[@]}"
    printf "  %-14s %dms\n"     "Tiempo:"    "$ms"
    echo ""
    log INFO "Módulo scan completado. $abiertos puertos abiertos encontrados."
}

# =============================================================================
# MÓDULO: REPORTE COMPLETO
# =============================================================================

modulo_report() {
    local reporte_file="${LOG_DIR}/reporte_${TIMESTAMP}.txt"
    mkdir -p "$LOG_DIR"

    separador "REPORTE COMPLETO"
    echo ""
    log INFO "Generando reporte completo..."

    {
        echo "=============================================="
        echo "  SYSGUARD REPORTE — $(date '+%d/%m/%Y %H:%M:%S')"
        echo "=============================================="
        echo ""
        echo "Host:    $(hostname)"
        echo "Usuario: $(whoami)"
        echo "Kernel:  $(uname -r)"
        echo "Uptime:  $(uptime -p 2>/dev/null || uptime)"
        echo ""

        echo "── CPU ──────────────────────────────────────"
        top -bn1 | grep "Cpu(s)" | awk '{printf "  Uso: %s%%\n", $2}'
        echo ""

        echo "── MEMORIA ──────────────────────────────────"
        free -h | awk 'NR<=2'
        echo ""

        echo "── DISCO ────────────────────────────────────"
        df -h | grep -v tmpfs | grep -v udev
        echo ""

        echo "── TOP 5 PROCESOS (CPU) ─────────────────────"
        ps aux --sort=-%cpu --no-headers | head -5 | \
            awk '{printf "  %-8s %-6s %-5s %s\n", $1, $2, $3, $11}'
        echo ""

        echo "── TOP 5 PROCESOS (MEM) ─────────────────────"
        ps aux --sort=-%mem --no-headers | head -5 | \
            awk '{printf "  %-8s %-6s %-5s %s\n", $1, $2, $4, $11}'
        echo ""

        echo "── RED ──────────────────────────────────────"
        ip -br addr 2>/dev/null || echo "  (ip no disponible)"
        echo ""

        echo "── ÚLTIMOS ACCESOS ──────────────────────────"
        last -n 5 2>/dev/null | head -5
        echo ""

        echo "=============================================="
        echo "  FIN DEL REPORTE"
        echo "=============================================="
    } > "$reporte_file"

    log INFO "Reporte guardado en: $reporte_file"
    echo ""
    printf "  %-14s %s\n" "Archivo:"  "$reporte_file"
    printf "  %-14s %s\n" "Tamaño:"   "$(du -sh "$reporte_file" | cut -f1)"
    echo ""
}

# =============================================================================
# PARSEO DE FLAGS
# =============================================================================

[[ "$#" -eq 0 ]] && { mostrar_ayuda; exit 0; }

while getopts ":mb:srvdh" opt; do
    case "$opt" in
        m) MODULO_MONITOR=true ;;
        b) MODULO_BACKUP=true; BACKUP_ORIGEN="$OPTARG" ;;
        s) MODULO_SCAN=true ;;
        r) MODULO_REPORT=true ;;
        v) VERBOSE=true ;;
        d) DRY_RUN=true ;;
        h) mostrar_ayuda; exit 0 ;;
        :) die "-$OPTARG requiere un argumento." 2 ;;
        \?) die "Opción desconocida: -$OPTARG" 2 ;;
    esac
done

# =============================================================================
# MAIN
# =============================================================================

header

[[ "$DRY_RUN"  == true ]] && log WARN "Modo dry-run activado — no se ejecutarán acciones reales."
[[ "$VERBOSE"  == true ]] && log VERBOSE "Modo verbose activado."

mkdir -p "$LOG_DIR"
log INFO "SysGuard v${VERSION} iniciado."
log VERBOSE "Log en: $LOG_FILE"
echo ""

if [[ "$MODULO_REPORT" == true ]]; then
    MODULO_MONITOR=true
    MODULO_SCAN=true
fi

[[ "$MODULO_MONITOR" == true ]] && modulo_monitor
[[ "$MODULO_BACKUP"  == true ]] && modulo_backup "$BACKUP_ORIGEN"
[[ "$MODULO_SCAN"    == true ]] && modulo_scan
[[ "$MODULO_REPORT"  == true ]] && modulo_report

echo -e "${CYAN}${BOLD}─────────────────────────────────────────────────${RESET}"
log INFO "SysGuard finalizado correctamente."
echo -e "${GRIS}  Log: $LOG_FILE${RESET}"
echo ""
