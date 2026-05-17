#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

CYAN="\033[36m"
RESET="\033[0m"

echo -e "${CYAN}╔══════════════════════════════════════╗${RESET}"
echo -e "${CYAN}║  Panel del Sistema                   ║${RESET}"
echo -e "${CYAN}╚══════════════════════════════════════╝${RESET}"
echo ""

echo "[Proceso actual]"
printf "  %-14s %s\n" "PID:"     "$$"
printf "  %-14s %s\n" "PPID:"    "$PPID"
printf "  %-14s %s\n" "Usuario:" "$(whoami)"
printf "  %-14s %s\n" "Script:"  "$0"
echo ""

echo "[Top 5 procesos por CPU]"
printf "  %-12s %-8s %-6s %s\n" "USER" "PID" "%CPU" "COMMAND"
ps aux --sort=-%cpu --no-headers | head -5 | \
    awk '{printf "  %-12s %-8s %-6s %s\n", $1, $2, $3, $11}'
echo ""

echo "[Top 5 procesos por memoria]"
printf "  %-12s %-8s %-6s %s\n" "USER" "PID" "%MEM" "COMMAND"
ps aux --sort=-%mem --no-headers | head -5 | \
    awk '{printf "  %-12s %-8s %-6s %s\n", $1, $2, $4, $11}'
echo ""

echo "[Jobs activos]"
sleep 30 & PID1=$!
sleep 40 & PID2=$!
sleep 50 & PID3=$!
echo "  Lanzados: $PID1 $PID2 $PID3"
jobs
echo ""

# Matar todos
kill "$PID1" "$PID2" "$PID3" 2>/dev/null
sleep 0.2

for pid in "$PID1" "$PID2" "$PID3"; do
    if kill -0 "$pid" 2>/dev/null; then
        echo "  PID $pid aún existe"
    else
        echo "  PID $pid eliminado ✓"
    fi
done
