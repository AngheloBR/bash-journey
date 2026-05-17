#!/usr/bin/env bash
# =============================================================================
# 03_scripts_sistema.sh
# Scripts de sistema — monitoreo, limpieza, mantenimiento
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; AMARILLO="\033[33m"; ROJO="\033[31m"
CYAN="\033[36m"; GRIS="\033[90m"; RESET="\033[0m"

separador() { echo -e "${CYAN}─── $1 ────────────────────────────${RESET}"; }

# -----------------------------------------------------------------------------
# MONITOREO DEL SISTEMA
# -----------------------------------------------------------------------------
separador "Monitor del sistema"

# CPU
cpu_uso=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d. -f1)
echo -e "  CPU uso:       ${cpu_uso}%"

# Memoria
mem_total=$(free -m | awk 'NR==2{print $2}')
mem_usada=$(free -m | awk 'NR==2{print $3}')
mem_pct=$(( mem_usada * 100 / mem_total ))

if (( mem_pct > 85 )); then
    echo -e "  Memoria:       ${ROJO}${mem_pct}% (${mem_usada}/${mem_total}MB)${RESET}"
elif (( mem_pct > 70 )); then
    echo -e "  Memoria:       ${AMARILLO}${mem_pct}% (${mem_usada}/${mem_total}MB)${RESET}"
else
    echo -e "  Memoria:       ${VERDE}${mem_pct}% (${mem_usada}/${mem_total}MB)${RESET}"
fi

# Disco
while IFS= read -r linea; do
    particion=$(echo "$linea" | awk '{print $1}')
    uso=$(echo "$linea" | awk '{print $5}' | tr -d '%')
    montaje=$(echo "$linea" | awk '{print $6}')

    if (( uso > 85 )); then
        echo -e "  Disco $montaje:    ${ROJO}${uso}%${RESET} ($particion)"
    elif (( uso > 70 )); then
        echo -e "  Disco $montaje:    ${AMARILLO}${uso}%${RESET} ($particion)"
    else
        echo -e "  Disco $montaje:    ${VERDE}${uso}%${RESET} ($particion)"
    fi
done < <(df -h | grep -v tmpfs | grep -v udev | grep -v Filesystem)

echo ""

# -----------------------------------------------------------------------------
# LIMPIEZA DEL SISTEMA
# -----------------------------------------------------------------------------
separador "Limpieza"

limpiar_tmp() {
    local archivos_viejos
    archivos_viejos=$(find /tmp -maxdepth 1 -type f -mtime +7 2>/dev/null | wc -l)
    echo -e "  Archivos /tmp > 7 días: ${archivos_viejos}"
    if (( archivos_viejos > 0 )); then
        echo -e "  ${GRIS}Para limpiar: find /tmp -maxdepth 1 -type f -mtime +7 -delete${RESET}"
    fi
}

limpiar_logs() {
    local logs_grandes
    logs_grandes=$(find /var/log -name "*.log" -size +10M 2>/dev/null | wc -l)
    echo -e "  Logs > 10MB: ${logs_grandes}"
    if (( logs_grandes > 0 )); then
        echo -e "  ${GRIS}Para ver: find /var/log -name \"*.log\" -size +10M${RESET}"
    fi
}

limpiar_tmp
limpiar_logs
echo ""

# -----------------------------------------------------------------------------
# VERIFICAR SERVICIOS
# -----------------------------------------------------------------------------
separador "Servicios"

verificar_servicio() {
    local nombre="$1"
    if systemctl is-active --quiet "$nombre" 2>/dev/null; then
        echo -e "  ${VERDE}[✓]${RESET} $nombre — activo"
    else
        echo -e "  ${ROJO}[✗]${RESET} $nombre — inactivo"
    fi
}

servicios=("ssh" "NetworkManager" "cron" "systemd-resolved")
for srv in "${servicios[@]}"; do
    verificar_servicio "$srv"
done
echo ""

# -----------------------------------------------------------------------------
# PUERTOS EN ESCUCHA
# -----------------------------------------------------------------------------
separador "Puertos en escucha"
ss -tlnp 2>/dev/null | grep -v "State" | \
    awk '{printf "  %-8s %-25s %s\n", $1, $4, $6}' | head -10
echo ""

# -----------------------------------------------------------------------------
# ÚLTIMOS LOGINS
# -----------------------------------------------------------------------------
separador "Últimos accesos"
last -n 5 2>/dev/null | head -5 | awk '{printf "  %-10s %-8s %s %s %s\n", $1, $2, $4, $5, $6}'
