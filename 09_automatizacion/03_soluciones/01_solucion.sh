#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

CYAN="\033[36m"; GRIS="\033[90m"; VERDE="\033[32m"; RESET="\033[0m"

mostrar_crontab_actual() {
    echo -e "${CYAN}─── Crontab actual ──────────────────────${RESET}"
    if crontab -l 2>/dev/null | grep -qv "^$"; then
        crontab -l 2>/dev/null
    else
        echo "  Sin tareas programadas"
    fi
    echo ""
}

generar_entrada_cron() {
    local descripcion="$1"
    local minuto="$2"
    local hora="$3"
    local dia_mes="$4"
    local mes="$5"
    local dia_sem="$6"
    local comando="$7"

    if [[ "$minuto" != "*" && "$minuto" != *"/"* ]]; then
        if (( minuto < 0 || minuto > 59 )); then
            echo "Error: minuto '$minuto' fuera de rango (0-59)" >&2
            return 1
        fi
    fi
    if [[ "$hora" != "*" && "$hora" != *"/"* ]]; then
        if (( hora < 0 || hora > 23 )); then
            echo "Error: hora '$hora' fuera de rango (0-23)" >&2
            return 1
        fi
    fi

    echo -e "${GRIS}# $descripcion${RESET}"
    echo "$minuto $hora $dia_mes $mes $dia_sem $comando"
    echo ""
}

# --- Variables de entorno recomendadas ---
echo -e "${CYAN}─── Variables de entorno para crontab ───${RESET}"
cat << 'EOF'
SHELL=/bin/bash
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
MAILTO=""

EOF

mostrar_crontab_actual

echo -e "${CYAN}─── Entradas generadas ──────────────────${RESET}"
echo ""

generar_entrada_cron \
    "Backup diario a las 02:00" \
    "0" "2" "*" "*" "*" \
    "/home/anghelo/scripts/backup.sh >> /var/log/backup.log 2>&1"

generar_entrada_cron \
    "Limpieza de /tmp cada domingo a las 03:30" \
    "30" "3" "*" "*" "0" \
    "find /tmp -type f -mtime +7 -delete"

generar_entrada_cron \
    "Monitor de sistema cada 15 minutos" \
    "*/15" "*" "*" "*" "*" \
    "/home/anghelo/scripts/monitor.sh >> /var/log/monitor.log 2>&1"

echo -e "${GRIS}# Script al inicio del sistema${RESET}"
echo "@reboot /home/anghelo/scripts/startup.sh"
echo ""

echo -e "${VERDE}[✓] Para agregar al crontab: crontab -e${RESET}"
