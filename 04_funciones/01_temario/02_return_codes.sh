#!/usr/bin/env bash
# =============================================================================
# 02_return_codes.sh
# Return codes y retorno de valores en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# RETURN — códigos de salida
# -----------------------------------------------------------------------------
# En bash las funciones NO retornan valores como en otros lenguajes.
# return solo acepta números entre 0 y 255.
# 0   = éxito
# 1-255 = algún tipo de error (por convención)

es_par() {
    local numero="$1"
    if (( numero % 2 == 0 )); then
        return 0   # éxito = es par
    else
        return 1   # error = no es par
    fi
}

es_par 4
echo "¿4 es par? exit code: $?"   # → 0

es_par 7
echo "¿7 es par? exit code: $?"   # → 1

echo ""

# -----------------------------------------------------------------------------
# USAR $? PARA BIFURCAR LÓGICA
# -----------------------------------------------------------------------------
verificar_usuario() {
    local usuario="$1"
    if [[ "$usuario" == "anghelo" ]]; then
        return 0
    else
        return 1
    fi
}

if verificar_usuario "anghelo"; then
    echo "Usuario válido"
else
    echo "Usuario inválido"
fi

if verificar_usuario "root"; then
    echo "Usuario válido"
else
    echo "Usuario inválido"
fi

echo ""

# -----------------------------------------------------------------------------
# RETORNAR VALORES REALES — usando echo + subshell
# -----------------------------------------------------------------------------
# Para retornar strings o números, la función imprime con echo
# y se captura con $( )

obtener_fecha() {
    echo "$(date '+%d/%m/%Y')"
}

obtener_version() {
    echo "2.1.0"
}

fecha=$(obtener_fecha)
version=$(obtener_version)

echo "Fecha:   $fecha"
echo "Version: $version"

echo ""

# -----------------------------------------------------------------------------
# RETORNAR MÚLTIPLES VALORES
# -----------------------------------------------------------------------------
# Bash no soporta múltiples returns nativamente.
# Solución: usar variables globales o imprimir todo y parsear.

obtener_stats() {
    local archivo="$0"
    echo "$(whoami) $(hostname) $(pwd)"
}

read -r usuario host directorio <<< "$(obtener_stats)"
echo "Usuario:    $usuario"
echo "Host:       $host"
echo "Directorio: $directorio"
