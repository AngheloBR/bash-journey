#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Procesos y ps
# =============================================================================

# INSTRUCCIONES:
# Crea un script que muestre un "panel de sistema" con esta info:
#
# ╔══════════════════════════════════════╗
# ║  Panel del Sistema                   ║
# ╚══════════════════════════════════════╝
#
# [Proceso actual]
#   PID:          XXXX
#   PPID:         XXXX
#   Usuario:      anghelo
#   Script:       ./01_ejercicio.sh
#
# [Top 5 procesos por CPU]
#   (usa ps aux --sort=-%cpu | head -6)
#   formatea con printf: USER PID %CPU COMMAND
#
# [Top 5 procesos por memoria]
#   (usa ps aux --sort=-%mem | head -6)
#   formatea igual
#
# [Jobs activos]
#   Lanza 3 procesos en background (sleep 30, sleep 40, sleep 50)
#   Muestra la salida de jobs
#   Mata todos con kill usando sus PIDs
#   Confirma que fueron eliminados con kill -0
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
