#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — while + lógica completa
# =============================================================================

# INSTRUCCIONES:
# Crea un script que simule un sistema de login básico con estas reglas:
#
#   - Usuario correcto: "anghelo"
#   - Password correcto: "linux123"
#   - Máximo 3 intentos
#
# Comportamiento:
#   - Pide usuario y password con read -r (password con read -rs para ocultar)
#   - Si el usuario o password son incorrectos: "Credenciales incorrectas. Intentos restantes: X"
#   - Si se agotan los 3 intentos: "Acceso bloqueado." y salir con exit 1
#   - Si son correctos: "Acceso concedido. Bienvenido, anghelo." y salir con exit 0
#
# Requisitos:
# - Usa while para el loop de intentos
# - Usa if para validar credenciales
# - Muestra los intentos restantes en cada fallo
# - El password no debe mostrarse en pantalla (read -rs)
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
