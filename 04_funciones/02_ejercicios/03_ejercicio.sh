#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Mini biblioteca de utilidades
# =============================================================================

# INSTRUCCIONES:
# Crea una "biblioteca" de funciones de utilidad en un solo script.
# El script debe tener estas funciones y un bloque main que las demuestre:
#
# 1. log_info <mensaje>    → [HH:MM:SS] INFO  mensaje  (verde)
#    log_warn <mensaje>    → [HH:MM:SS] WARN  mensaje  (amarillo)
#    log_error <mensaje>   → [HH:MM:SS] ERROR mensaje  (rojo)
#
# 2. separador <titulo>
#    Imprime una línea así:
#    ─── titulo ───────────────────────────
#    (el titulo va al inicio, rellena con ─ hasta 40 chars)
#
# 3. confirmar <pregunta>
#    Pregunta al usuario (s/n) y retorna 0 para sí, 1 para no.
#    Ejemplo: confirmar "¿Continuar?" y úsala con if
#
# 4. esta_instalado <comando>
#    Verifica si un comando existe con command -v
#    Retorna 0 si existe, 1 si no.
#    Pruébala con: git, neovim, python3, comandofalso
#
# Requisitos:
# - Todas las variables internas deben ser local
# - El main debe mostrar todas las funciones en acción
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
