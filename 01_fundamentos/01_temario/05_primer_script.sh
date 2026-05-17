#!/usr/bin/env bash
# =============================================================================
# 05_primer_script.sh
# Un script completo que integra todo lo visto en el módulo
# =============================================================================

# --- CONFIGURACIÓN ---
NOMBRE_SCRIPT="Bash Journey"
VERSION="1.0"
AUTOR="AngheloBR"

# Colores
VERDE="\033[32m"
CYAN="\033[36m"
AMARILLO="\033[33m"
RESET="\033[0m"

# --- FUNCIONES ---

mostrar_header() {
    echo -e "${CYAN}"
    echo "  ╔══════════════════════════════════╗"
    echo "  ║        $NOMBRE_SCRIPT v$VERSION          ║"
    echo "  ║        by $AUTOR              ║"
    echo "  ╚══════════════════════════════════╝"
    echo -e "${RESET}"
}

mostrar_info_sistema() {
    echo -e "${AMARILLO}[*] Información del sistema:${RESET}"
    printf "    %-20s %s\n" "Usuario:"       "$(whoami)"
    printf "    %-20s %s\n" "Hostname:"      "$(hostname)"
    printf "    %-20s %s\n" "Shell:"         "$SHELL"
    printf "    %-20s %s\n" "Bash version:"  "$BASH_VERSION"
    printf "    %-20s %s\n" "Directorio:"    "$(pwd)"
    echo ""
}

despedida() {
    echo -e "${VERDE}[✓] Script ejecutado correctamente.${RESET}"
    echo "    Sigue practicando. El shell es tuyo."
    echo ""
}

# --- MAIN ---
mostrar_header
mostrar_info_sistema
despedida
