#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

archivo_existe() {
    [[ -f "$1" ]]
}

contar_lineas() {
    local ruta="$1"
    if ! archivo_existe "$ruta"; then
        echo "ERROR: '$ruta' no existe" >&2
        return 1
    fi
    wc -l < "$ruta"
}

obtener_info_sistema() {
    echo "$(whoami) $(hostname) $(date '+%d/%m/%Y')"
}

# --- Demos ---
echo "=== archivo_existe ==="
if archivo_existe "/etc/hostname"; then
    echo "/etc/hostname existe"
else
    echo "/etc/hostname no existe"
fi

if archivo_existe "/etc/archivo_falso"; then
    echo "/etc/archivo_falso existe"
else
    echo "/etc/archivo_falso no existe"
fi
echo ""

echo "=== contar_lineas ==="
lineas=$(contar_lineas "/etc/os-release")
echo "/etc/os-release tiene $lineas líneas"

contar_lineas "/archivo/inexistente"
echo ""

echo "=== obtener_info_sistema ==="
read -r usuario host fecha <<< "$(obtener_info_sistema)"
echo "Usuario: $usuario"
echo "Host:    $host"
echo "Fecha:   $fecha"
