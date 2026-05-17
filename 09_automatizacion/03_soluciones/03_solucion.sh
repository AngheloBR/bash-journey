#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

UMBRAL_CPU=80; UMBRAL_MEM=85; UMBRAL_DISCO=90; MODO_ALERTA=false
LOG_FILE="/tmp/monitor_$(date +%Y%m%d).log"
HAY_ALERTA=false

ROJO="\033[31m"; AMARILLO="\033[33m"; VERDE="\033[32m"
CYAN="\033[36m"; RESET="\033[0m"

while getopts ":ac:m:d:h" opt; do
    case "$opt" in
        a) MODO_ALERTA=true ;;
        c) UMBRAL_CPU="$OPTARG" ;;
        m) UMBRAL_MEM="$OPTARG" ;;
        d) UMBRAL_DISCO="$OPTARG" ;;
        h) echo "Uso: $0 [-a] [-c cpu%] [-m mem%] [-d disco%]"; exit 0 ;;
    esac
done

escribir() { echo -e "$*" | tee -a "$LOG_FILE"; }

# --- Reporte ---
TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"
REPORTE=""

# CPU
cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d. -f1)
if (( cpu > UMBRAL_CPU )); then
    REPORTE+="${ROJO}  CPU:      ${cpu}% ⚠ ALERTA (umbral: ${UMBRAL_CPU}%)${RESET}\n"
    HAY_ALERTA=true
else
    REPORTE+="${VERDE}  CPU:      ${cpu}%${RESET}\n"
fi

# Memoria
mem_total=$(free -m | awk 'NR==2{print $2}')
mem_usada=$(free -m | awk 'NR==2{print $3}')
mem_pct=$(( mem_usada * 100 / mem_total ))
mem_str="  MEM:      ${mem_pct}% (${mem_usada}/${mem_total}MB)"
if (( mem_pct > UMBRAL_MEM )); then
    REPORTE+="${ROJO}${mem_str} ⚠ ALERTA (umbral: ${UMBRAL_MEM}%)${RESET}\n"
    HAY_ALERTA=true
else
    REPORTE+="${VERDE}${mem_str}${RESET}\n"
fi

# Disco
while IFS= read -r linea; do
    uso=$(echo "$linea" | awk '{print $5}' | tr -d '%')
    montaje=$(echo "$linea" | awk '{print $6}')
    if (( uso > UMBRAL_DISCO )); then
        REPORTE+="${ROJO}  DISCO:    $montaje ${uso}% ⚠ ALERTA${RESET}\n"
        HAY_ALERTA=true
    else
        REPORTE+="${VERDE}  DISCO:    $montaje ${uso}%${RESET}\n"
    fi
done < <(df -h | grep -v tmpfs | grep -v udev | grep -v Filesystem)

# Procesos top 3
top3_cpu=$(ps aux --sort=-%cpu --no-headers | head -3 | awk '{printf "    %-8s %-5s %s\n", $1, $3, $11}')
top3_mem=$(ps aux --sort=-%mem --no-headers | head -3 | awk '{printf "    %-8s %-5s %s\n", $1, $4, $11}')

# Red
net_stats=$(awk 'NR>2 && !/lo/ {printf "    %-10s RX:%s TX:%s\n", $1, $2, $10}' /proc/net/dev | head -3)

# Escribir o silenciar
if [[ "$MODO_ALERTA" == true && "$HAY_ALERTA" == false ]]; then
    exit 0
fi

{
    escribir ""
    escribir "${CYAN}[$TIMESTAMP] ─── REPORTE DEL SISTEMA ───${RESET}"
    echo -e "$REPORTE" | tee -a "$LOG_FILE"
    escribir "  PROCESOS (top CPU):"
    echo "$top3_cpu" | tee -a "$LOG_FILE"
    escribir "  PROCESOS (top MEM):"
    echo "$top3_mem" | tee -a "$LOG_FILE"
    escribir "  RED:"
    echo "$net_stats" | tee -a "$LOG_FILE"
    escribir "${CYAN}[FIN DEL REPORTE]${RESET}"
} 2>/dev/null

echo ""
echo -e "${VERDE}Log guardado en: $LOG_FILE${RESET}"
