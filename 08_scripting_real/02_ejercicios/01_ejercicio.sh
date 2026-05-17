#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Script con flags
# =============================================================================

# INSTRUCCIONES:
# Crea un script llamado "info_sistema.sh" que acepte estos flags:
#
#   -u             Muestra info del usuario (whoami, id, home)
#   -d             Muestra info del disco (df -h)
#   -m             Muestra info de memoria (free -h)
#   -n             Muestra info de red (ip -br addr)
#   -a             Muestra TODO (equivalente a -u -d -m -n)
#   -v             Modo verbose (muestra timestamp en cada sección)
#   -h             Muestra ayuda
#
# Reglas:
# - Si no se pasa ningún flag, mostrar ayuda y salir con exit 2
# - Cada sección debe tener un separador visual con el nombre
# - Con -v se imprime la hora antes de cada sección
# - Usa getopts para parsear los flags
# - Usa funciones separadas para cada sección
#
# Ejemplo:
#   ./01_ejercicio.sh -u -m -v
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
