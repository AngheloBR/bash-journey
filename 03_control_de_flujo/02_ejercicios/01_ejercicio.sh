#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — if/elif/else
# =============================================================================

# INSTRUCCIONES:
# Crea un script que reciba UN argumento numérico y evalúe lo siguiente:
#
#   - Si no se pasa argumento: mostrar "Uso: ./script.sh <numero>" y salir
#   - Si el número es negativo: "Número negativo"
#   - Si el número es 0: "Cero"
#   - Si está entre 1 y 10: "Número pequeño"
#   - Si está entre 11 y 99: "Número mediano"
#   - Si es 100 o más: "Número grande"
#
# Además, al final siempre imprime si el número es PAR o IMPAR.
# (pista: usa el operador módulo con $(( numero % 2 )) )
#
# Ejemplo de uso:
#   bash 01_ejercicio.sh 42
#   → Número mediano
#   → Es par
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
