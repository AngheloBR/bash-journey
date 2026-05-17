#!/usr/bin/env bash
# =============================================================================
# 03_regex.sh
# Expresiones regulares en Bash
# =============================================================================
# Bash soporta regex extendidas (ERE) con el operador =~ dentro de [[ ]]
# Los matches se guardan en el array BASH_REMATCH

# -----------------------------------------------------------------------------
# SINTAXIS BÁSICA
# -----------------------------------------------------------------------------
# [[ "$variable" =~ patron_regex ]]
# Retorna 0 si hay match, 1 si no.
# NO uses comillas en el patrón — se trataría como literal

echo "=== Validaciones básicas ==="

# Número entero
valor="42"
if [[ "$valor" =~ ^[0-9]+$ ]]; then
    echo "'$valor' es un número entero"
fi

# Email básico
email="anghelo@gmail.com"
if [[ "$email" =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
    echo "'$email' tiene formato de email válido"
fi

# IP address
ip="192.168.1.100"
if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
    echo "'$ip' tiene formato de IP"
fi

echo ""

# -----------------------------------------------------------------------------
# BASH_REMATCH — capturar grupos
# -----------------------------------------------------------------------------
echo "=== BASH_REMATCH ==="
# BASH_REMATCH[0] → match completo
# BASH_REMATCH[1] → primer grupo ( )
# BASH_REMATCH[2] → segundo grupo

fecha="2024-05-17"
if [[ "$fecha" =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]]; then
    echo "Fecha completa: ${BASH_REMATCH[0]}"
    echo "Año:   ${BASH_REMATCH[1]}"
    echo "Mes:   ${BASH_REMATCH[2]}"
    echo "Día:   ${BASH_REMATCH[3]}"
fi

echo ""

# -----------------------------------------------------------------------------
# REFERENCIA RÁPIDA DE PATRONES
# -----------------------------------------------------------------------------
# ^        → inicio de línea
# $        → fin de línea
# .        → cualquier carácter (excepto newline)
# *        → 0 o más del elemento anterior
# +        → 1 o más del elemento anterior
# ?        → 0 o 1 del elemento anterior
# [abc]    → uno de los caracteres listados
# [a-z]    → rango de caracteres
# [^abc]   → cualquier carácter EXCEPTO los listados
# (abc)    → grupo de captura
# a|b      → a o b
# {n}      → exactamente n repeticiones
# {n,m}    → entre n y m repeticiones

echo "=== Ejemplos prácticos ==="

# Validar que un argumento sea solo letras
nombre="Anghelo"
if [[ "$nombre" =~ ^[a-zA-Z]+$ ]]; then
    echo "'$nombre' solo contiene letras"
fi

# Detectar si una línea es un comentario bash
linea="# esto es un comentario"
if [[ "$linea" =~ ^[[:space:]]*# ]]; then
    echo "Es un comentario"
fi

# Versión semántica
version="1.23.4"
if [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "'$version' es una versión semántica válida"
fi

echo ""

# -----------------------------------------------------------------------------
# GREP CON REGEX — para archivos y pipes
# -----------------------------------------------------------------------------
echo "=== grep ==="
echo -e "error: disco lleno\ninfo: sistema ok\nwarn: memoria alta\nerror: timeout" \
    | grep -E "^error"
