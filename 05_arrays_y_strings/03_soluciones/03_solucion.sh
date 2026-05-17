#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

validar() {
    local tipo="$1"
    local valor="$2"
    local resultado

    case "$tipo" in
        ip)
            [[ "$valor" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]
            resultado=$? ;;
        email)
            [[ "$valor" =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]
            resultado=$? ;;
        puerto)
            if [[ "$valor" =~ ^[0-9]+$ ]] && (( valor >= 1 && valor <= 65535 )); then
                resultado=0
            else
                resultado=1
            fi ;;
        usuario)
            [[ "$valor" =~ ^[a-zA-Z0-9_]+$ ]]
            resultado=$? ;;
        version)
            [[ "$valor" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
            resultado=$? ;;
        *)
            echo "  Tipo desconocido: $tipo"
            return ;;
    esac

    local tipo_upper="${tipo^^}"
    if [[ "$resultado" -eq 0 ]]; then
        printf "  \033[32m[✓]\033[0m %-10s %-20s → válido\n"   "$tipo_upper" "$valor"
    else
        printf "  \033[31m[✗]\033[0m %-10s %-20s → inválido\n" "$tipo_upper" "$valor"
    fi
}

# --- Tests ---
validar ip      "192.168.1.1"
validar ip      "999.999.1.1"
echo ""
validar email   "anghelo@gmail.com"
validar email   "no_es_email"
echo ""
validar puerto  "8080"
validar puerto  "99999"
echo ""
validar usuario "anghelo_01"
validar usuario "anghelo 01"
echo ""
validar version "1.2.3"
validar version "1.2"
echo ""
validar desconocido "valor"
