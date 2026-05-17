#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

# --- Logging ---
log_info() {
    local ts; ts="$(date '+%H:%M:%S')"
    echo -e "[$ts] \033[32mINFO\033[0m  $1"
}

log_warn() {
    local ts; ts="$(date '+%H:%M:%S')"
    echo -e "[$ts] \033[33mWARN\033[0m  $1"
}

log_error() {
    local ts; ts="$(date '+%H:%M:%S')"
    echo -e "[$ts] \033[31mERROR\033[0m $1"
}

# --- Separador ---
separador() {
    local titulo="$1"
    local ancho=40
    local relleno
    relleno=$(printf '─%.0s' $(seq 1 $(( ancho - ${#titulo} - 5 ))))
    echo "─── $titulo $relleno"
}

# --- Confirmar ---
confirmar() {
    local pregunta="$1"
    read -rp "$pregunta (s/n): " respuesta
    [[ "$respuesta" == "s" || "$respuesta" == "S" ]]
}

# --- Esta instalado ---
esta_instalado() {
    command -v "$1" &>/dev/null
}

# --- MAIN ---
separador "Logging"
log_info  "Sistema iniciado"
log_warn  "Espacio en disco bajo"
log_error "Conexión rechazada"
echo ""

separador "Confirmación"
if confirmar "¿Continuar con la instalación?"; then
    log_info "Usuario confirmó"
else
    log_warn "Usuario canceló"
fi
echo ""

separador "Comandos instalados"
for cmd in git neovim python3 comandofalso curl; do
    if esta_instalado "$cmd"; then
        log_info "$cmd — instalado"
    else
        log_warn "$cmd — no encontrado"
    fi
done
