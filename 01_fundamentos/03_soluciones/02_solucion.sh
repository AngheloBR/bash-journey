#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

CYAN="\033[36m"
BLANCO="\033[37m"
VERDE="\033[32m"
RESET="\033[0m"

printf "${CYAN}%-18s %-12s %s${RESET}\n" "Distro" "Tipo" "Año"
printf "${CYAN}%-18s %-12s %s${RESET}\n" "──────────────────" "────────────" "────"

printf "${BLANCO}%-18s %-12s %s${RESET}\n" "Arch Linux"  "Rolling"  "2002"
printf "${BLANCO}%-18s %-12s %s${RESET}\n" "Debian"      "Stable"   "1993"
printf "${BLANCO}%-18s %-12s %s${RESET}\n" "Kali Linux"  "Security" "2013"
printf "${BLANCO}%-18s %-12s %s${RESET}\n" "CachyOS"     "Rolling"  "2022"

echo ""
echo -e "${VERDE}Total: 4 distros${RESET}"
