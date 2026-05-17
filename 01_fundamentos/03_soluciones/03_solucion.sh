#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

# --- COLORES ---
CYAN="\033[36m"
VERDE="\033[32m"
AMARILLO="\033[33m"
GRIS="\033[90m"
RESET="\033[0m"

# --- HEADER ---
echo -e "${CYAN}"
echo "  ┌─────────────────────────────────────┐"
printf "  │  %-37s│\n" "NYX Terminal — $(whoami)@$(hostname)"
echo "  └─────────────────────────────────────┘"
echo -e "${RESET}"

# --- INFO ---
echo -e "${AMARILLO}[*] Estado del sistema:${RESET}"
printf "    %-18s %s\n" "Fecha y hora:"  "$(date '+%d/%m/%Y %H:%M:%S')"
printf "    %-18s %s\n" "Uptime:"        "$(uptime -p)"
echo ""

echo -e "${AMARILLO}[*] Almacenamiento (/home):${RESET}"
df -h /home | awk 'NR==2 {
    printf "    %-18s %s\n", "Total:", $2
    printf "    %-18s %s\n", "Usado:", $3
    printf "    %-18s %s\n", "Libre:", $4
    printf "    %-18s %s\n", "Uso:", $5
}'
echo ""

# --- FOOTER ---
echo -e "${VERDE}  El shell es tuyo. Úsalo.${RESET}"
echo -e "${GRIS}  ─────────────────────────────────────${RESET}"
