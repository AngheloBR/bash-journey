#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================
set -uo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"; RESET="\033[0m"
TEMP_LOG="/tmp/instalar_$$.log"

instalados=0; existian=0; fallaron=0

cleanup() { rm -f "$TEMP_LOG"; }
trap cleanup EXIT

die() { echo -e "${ROJO}[FATAL]${RESET} $1" >&2; exit "${2:-1}"; }

ya_instalado() { command -v "$1" &>/dev/null; }

instalar_paquete() {
    local pkg="$1"
    if ya_instalado "$pkg"; then
        echo -e "  ${VERDE}[✓]${RESET} $pkg — ya instalado"
        (( existian++ ))
    else
        printf "  [+] %s — instalando..." "$pkg"
        sleep 0.5
        if ya_instalado "$pkg" 2>/dev/null || false; then
            echo -e " ${VERDE}✓${RESET}"
            (( instalados++ ))
        else
            echo -e " ${ROJO}✗${RESET}"
            echo "$pkg" >> "$TEMP_LOG"
            (( fallaron++ ))
        fi
    fi
}

mostrar_resumen() {
    echo ""
    echo "─── Resumen ───────────────────────────"
    echo -e "  ${VERDE}Instalados:${RESET}   $instalados"
    echo -e "  ${AMARILLO}Ya existían:${RESET}  $existian"
    echo -e "  ${ROJO}Fallaron:${RESET}     $fallaron"
}

# --- Main ---
if [[ "$#" -eq 0 ]]; then
    die "Uso: $0 <paquete1> [paquete2 ...]" 2
fi

if ! command -v sudo &>/dev/null; then
    die "sudo no está disponible en este sistema"
fi

echo "Instalando ${#}  paquete(s)..."
echo ""

for paquete in "$@"; do
    instalar_paquete "$paquete"
done

mostrar_resumen
