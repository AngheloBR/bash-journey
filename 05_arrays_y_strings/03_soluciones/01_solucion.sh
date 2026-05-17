#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

herramientas=("nmap" "metasploit" "wireshark" "burpsuite" "hydra" "sqlmap" "netcat")

echo "=== Tabla inicial ==="
for i in "${!herramientas[@]}"; do
    printf "  [%d] %s\n" "$(( i + 1 ))" "${herramientas[$i]}"
done
echo ""

# Agregar al final y al principio
herramientas+=("gobuster")
herramientas=("aircrack-ng" "${herramientas[@]}")

echo "=== Después de agregar ==="
echo "  ${herramientas[@]}"
echo ""

# Eliminar burpsuite (ahora en índice 4 por el aircrack-ng al inicio)
for i in "${!herramientas[@]}"; do
    if [[ "${herramientas[$i]}" == "burpsuite" ]]; then
        unset 'herramientas[$i]'
        break
    fi
done

# Reindexar
herramientas=("${herramientas[@]}")

echo "=== Sin burpsuite ==="
echo "  ${herramientas[@]}"
echo "  Total: ${#herramientas[@]} herramientas"
echo ""

# Array asociativo
declare -A info_herramienta
info_herramienta["nmap"]="Escaneo de puertos y redes"
info_herramienta["metasploit"]="Framework de explotación"
info_herramienta["wireshark"]="Análisis de tráfico de red"

echo "=== Info herramientas ==="
for herramienta in "${!info_herramienta[@]}"; do
    printf "  %-15s → %s\n" "$herramienta" "${info_herramienta[$herramienta]}"
done
