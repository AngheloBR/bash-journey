#!/usr/bin/env bash
# =============================================================================
# 03_echo_y_printf.sh
# Mostrar texto en la terminal: echo vs printf
# =============================================================================

# -----------------------------------------------------------------------------
# ECHO
# -----------------------------------------------------------------------------
# El comando más básico para imprimir texto.

echo "Hola, mundo"
echo 'Hola con comillas simples'

# -n → no agrega salto de línea al final
echo -n "Esto no tiene salto de línea"
echo " ← esto sigue en la misma línea"

# -e → habilita secuencias de escape
echo -e "Línea 1\nLínea 2\nLínea 3"
echo -e "Texto\tcon\ttabs"

# Colores con echo -e (códigos ANSI)
echo -e "\033[32mTexto verde\033[0m"
echo -e "\033[31mTexto rojo\033[0m"
echo -e "\033[1mTexto en negrita\033[0m"
echo -e "\033[1;34mNegrita y azul\033[0m"

# Tabla de colores básicos:
# 30=negro 31=rojo 32=verde 33=amarillo 34=azul 35=magenta 36=cyan 37=blanco
# \033[0m siempre al final para resetear el color

echo ""

# -----------------------------------------------------------------------------
# PRINTF
# -----------------------------------------------------------------------------
# Más control que echo. Similar a printf en C.
# No agrega salto de línea automáticamente.

printf "Hola, mundo\n"
printf "Nombre: %s\n" "Anghelo"
printf "Número: %d\n" 42
printf "Decimal: %.2f\n" 3.14159

# Alineación de columnas
printf "%-15s %5s\n" "Nombre" "Edad"
printf "%-15s %5d\n" "Anghelo" 21
printf "%-15s %5d\n" "María" 25
printf "%-15s %5d\n" "Carlos" 19

# %-15s → alineado a la izquierda, 15 caracteres de ancho
# %5d   → alineado a la derecha, 5 caracteres de ancho

echo ""

# -----------------------------------------------------------------------------
# ¿CUÁNDO USAR CADA UNO?
# -----------------------------------------------------------------------------
# echo  → salida rápida, mensajes simples, scripts cotidianos
# printf → cuando necesitas formato exacto, tablas, o compatibilidad estricta
