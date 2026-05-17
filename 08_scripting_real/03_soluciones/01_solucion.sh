#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================
set -euo pipefail

readonly NOMBRE="$0"
VERBOSE=false
MOSTRAR_USUARIO=false
MOSTRAR_DISCO=false
MOSTRAR_MEMORIA=false
MOSTRAR_RED=false

CYAN="\033[36m"; RESET="\033[0m"

separador() {
    local titulo="$1"
    echo -e "${CYAN}─── $titulo ────────────────────────────${RESET}"
}

ts() { [[ "$VERBOSE" == true ]] && echo "  $(date '+%H:%M:%S')"; }

mostrar_ayuda() {
    cat << EOF
Uso: $NOMBRE [opciones]
  -u   Info del usuario
  -d   Info del disco
  -m   Info de memoria
  -n   Info de red
  -a   Todo
  -v   Verbose
  -h   Ayuda
EOF
}

seccion_usuario() {
    separador "Usuario"; ts
    printf "  %-12s %s\n" "Usuario:" "$(whoami)"
    printf "  %-12s %s\n" "UID/GID:" "$(id)"
    printf "  %-12s %s\n" "Home:"    "$HOME"
    echo ""
}

seccion_disco() {
    separador "Disco"; ts
    df -h | grep -v tmpfs | grep -v udev
    echo ""
}

seccion_memoria() {
    separador "Memoria"; ts
    free -h
    echo ""
}

seccion_red() {
    separador "Red"; ts
    ip -br addr 2>/dev/null || ifconfig 2>/dev/null | head -20
    echo ""
}

while getopts ":udmnavh" opt; do
    case "$opt" in
        u) MOSTRAR_USUARIO=true ;;
        d) MOSTRAR_DISCO=true ;;
        m) MOSTRAR_MEMORIA=true ;;
        n) MOSTRAR_RED=true ;;
        a) MOSTRAR_USUARIO=true; MOSTRAR_DISCO=true; MOSTRAR_MEMORIA=true; MOSTRAR_RED=true ;;
        v) VERBOSE=true ;;
        h) mostrar_ayuda; exit 0 ;;
        \?) echo "Opción desconocida: -$OPTARG" >&2; exit 1 ;;
    esac
done

if [[ "$MOSTRAR_USUARIO" == false && "$MOSTRAR_DISCO" == false && \
      "$MOSTRAR_MEMORIA" == false && "$MOSTRAR_RED" == false ]]; then
    mostrar_ayuda
    exit 2
fi

[[ "$MOSTRAR_USUARIO"  == true ]] && seccion_usuario
[[ "$MOSTRAR_DISCO"    == true ]] && seccion_disco
[[ "$MOSTRAR_MEMORIA"  == true ]] && seccion_memoria
[[ "$MOSTRAR_RED"      == true ]] && seccion_red
