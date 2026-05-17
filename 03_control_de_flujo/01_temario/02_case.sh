#!/usr/bin/env bash
# =============================================================================
# 02_case.sh
# Estructura case en Bash
# =============================================================================
# case es el equivalente al switch de otros lenguajes.
# Ideal cuando tienes múltiples opciones sobre una misma variable.

# -----------------------------------------------------------------------------
# ESTRUCTURA BÁSICA
# -----------------------------------------------------------------------------
# case $variable in
#     patron1)
#         comandos ;;
#     patron2)
#         comandos ;;
#     *)
#         default ;;
# esac

distro="Arch"

case "$distro" in
    "Arch"|"CachyOS"|"Manjaro")
        echo "Arch-based — pacman/paru" ;;
    "Ubuntu"|"Debian"|"Kali")
        echo "Debian-based — apt" ;;
    "Fedora"|"RHEL"|"CentOS")
        echo "Red Hat-based — dnf/yum" ;;
    "NixOS")
        echo "NixOS — nix" ;;
    *)
        echo "Distro desconocida" ;;
esac

echo ""

# -----------------------------------------------------------------------------
# PATRONES GLOB EN CASE
# -----------------------------------------------------------------------------
# case soporta patrones glob: *, ?, [abc], [a-z]

archivo="script.sh"

case "$archivo" in
    *.sh)
        echo "Script de Bash" ;;
    *.py)
        echo "Script de Python" ;;
    *.js)
        echo "Script de JavaScript" ;;
    *.md)
        echo "Documento Markdown" ;;
    *)
        echo "Tipo de archivo desconocido" ;;
esac

echo ""

# -----------------------------------------------------------------------------
# CASE CON INPUT DEL USUARIO
# -----------------------------------------------------------------------------
echo "¿Qué shell usas? (bash/zsh/fish)"
read -r shell_input

case "$shell_input" in
    bash)
        echo "Clásico y universal." ;;
    zsh)
        echo "Buen gusto. Oh My Zsh encima y es otra cosa." ;;
    fish)
        echo "Bonito pero no es POSIX." ;;
    *)
        echo "No lo conozco, pero seguro tiene su charm." ;;
esac

echo ""

# -----------------------------------------------------------------------------
# ;; vs ;& vs ;;&
# -----------------------------------------------------------------------------
# ;;   → termina el case (comportamiento normal, como break)
# ;&   → cae al siguiente patrón sin evaluar (fallthrough)
# ;;&  → sigue evaluando los patrones siguientes

valor="hola"

case "$valor" in
    hola)
        echo "Coincide con 'hola'"
        ;;&   # sigue evaluando
    h*)
        echo "También empieza con h"
        ;;
    *)
        echo "Esto no se ejecuta porque ;; detiene"
        ;;
esac
