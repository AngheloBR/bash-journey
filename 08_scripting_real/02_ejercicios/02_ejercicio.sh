#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Script robusto con manejo de errores
# =============================================================================

# INSTRUCCIONES:
# Crea un script "instalar_paquetes.sh" que simule un instalador de paquetes.
#
# El script recibe una lista de paquetes como argumentos:
#   ./instalar_paquetes.sh git neovim tmux herramienta_falsa curl
#
# Comportamiento:
# 1. Verificar que se pasó al menos un argumento, si no: error + exit 2
#
# 2. Verificar que el usuario tiene sudo disponible (command -v sudo),
#    si no: die con mensaje claro
#
# 3. Para cada paquete, verificar si ya está instalado con command -v:
#    - Si está instalado:  "[✓] git — ya instalado"
#    - Si no está:         "[+] git — instalando..." (simular con sleep 0.5)
#                          "[✓] git — instalado" o "[✗] git — falló"
#    (para simular éxito/fallo: los paquetes reales del sistema pasan,
#     los que no existen en el sistema "fallan")
#
# 4. Al final mostrar un resumen:
#    "Resumen: X instalados, Y ya existían, Z fallaron"
#
# Requisitos:
# - set -euo pipefail (pero con manejo cuidadoso para no salir en fallos de paquetes)
# - Funciones: ya_instalado, instalar_paquete, mostrar_resumen
# - Logging a stderr para errores
# - trap EXIT para limpiar cualquier archivo temporal
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
