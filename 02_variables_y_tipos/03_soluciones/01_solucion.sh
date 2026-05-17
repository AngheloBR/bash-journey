#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

nombre="Anghelo"
apellido="Bravo"
declare -i edad=21
readonly distro="CachyOS"
readonly shell_fav="Zsh"

echo "╔══════════════════════════════╗"
echo "║  Perfil de usuario           ║"
echo "╚══════════════════════════════╝"
printf "%-11s %s %s\n" "Nombre:"  "$nombre" "$apellido"
printf "%-11s %d\n"    "Edad:"    "$edad"
printf "%-11s %s\n"    "Distro:"  "$distro"
printf "%-11s %s\n"    "Shell:"   "$shell_fav"
