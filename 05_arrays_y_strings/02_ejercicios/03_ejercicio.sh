#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Validador con regex
# =============================================================================

# INSTRUCCIONES:
# Crea un script con una función "validar <tipo> <valor>" que valide:
#
#   validar ip    "192.168.1.1"    → válido / inválido
#   validar email "user@mail.com"  → válido / inválido
#   validar puerto "8080"          → válido (1-65535) / inválido
#   validar usuario "anghelo_01"   → válido (solo letras, números, _) / inválido
#   validar version "1.2.3"        → válido (semver) / inválido
#
# La función debe usar un case para cada tipo y regex con =~
# Si el tipo no existe, imprime "Tipo desconocido: <tipo>"
#
# La salida debe verse así:
#   [✓] IP      192.168.1.1    → válido
#   [✗] IP      999.999.1.1    → inválido
#   [✓] Email   user@mail.com  → válido
#   ...
#
# Prueba cada tipo con al menos un valor válido y uno inválido.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
