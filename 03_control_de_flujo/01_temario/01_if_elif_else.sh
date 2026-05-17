#!/usr/bin/env bash
# =============================================================================
# 01_if_elif_else.sh
# Condicionales en Bash — if, elif, else
# =============================================================================

# -----------------------------------------------------------------------------
# ESTRUCTURA BÁSICA
# -----------------------------------------------------------------------------
# if [ condición ]; then
#     comandos
# elif [ otra_condición ]; then
#     comandos
# else
#     comandos
# fi

edad=21

if [ "$edad" -ge 18 ]; then
    echo "Mayor de edad"
else
    echo "Menor de edad"
fi

echo ""

# -----------------------------------------------------------------------------
# OPERADORES DE COMPARACIÓN — NÚMEROS
# -----------------------------------------------------------------------------
# -eq   igual que          (equal)
# -ne   distinto de        (not equal)
# -lt   menor que          (less than)
# -le   menor o igual que  (less or equal)
# -gt   mayor que          (greater than)
# -ge   mayor o igual que  (greater or equal)

a=10
b=20

if [ "$a" -lt "$b" ]; then
    echo "$a es menor que $b"
fi

echo ""

# -----------------------------------------------------------------------------
# OPERADORES DE COMPARACIÓN — STRINGS
# -----------------------------------------------------------------------------
# =    igual
# !=   distinto
# -z   string vacío       (zero length)
# -n   string no vacío    (non-zero length)

nombre="Anghelo"
vacio=""

if [ "$nombre" = "Anghelo" ]; then
    echo "Nombre correcto"
fi

if [ -z "$vacio" ]; then
    echo "La variable está vacía"
fi

if [ -n "$nombre" ]; then
    echo "La variable tiene contenido: $nombre"
fi

echo ""

# -----------------------------------------------------------------------------
# DOBLE CORCHETE [[ ]] — BASH MODERNO
# -----------------------------------------------------------------------------
# [[ ]] es más seguro y potente que [ ]
# Soporta: &&, ||, =~, sin necesidad de comillas en variables simples

distro="CachyOS"

if [[ "$distro" == "CachyOS" || "$distro" == "Arch" ]]; then
    echo "Bienvenido, usuario de Arch-based"
fi

# Regex con =~
if [[ "$distro" =~ ^CachyOS ]]; then
    echo "$distro empieza con CachyOS"
fi

echo ""

# -----------------------------------------------------------------------------
# OPERADORES LÓGICOS
# -----------------------------------------------------------------------------
# [ ] usa:  -a (AND)  -o (OR)  ! (NOT)
# [[ ]] usa: && (AND)  || (OR)  ! (NOT)

usuario="anghelo"
shell="zsh"

if [[ "$usuario" == "anghelo" && "$shell" == "zsh" ]]; then
    echo "Usuario anghelo con zsh — configuración reconocida"
fi
