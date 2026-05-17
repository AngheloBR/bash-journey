#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Arrays
# =============================================================================

# INSTRUCCIONES:
# 1. Crea un array llamado "herramientas" con estos valores:
#    nmap, metasploit, wireshark, burpsuite, hydra, sqlmap, netcat
#
# 2. Imprime con printf una tabla numerada:
#    [1] nmap
#    [2] metasploit
#    ...
#
# 3. Agrega "gobuster" al final del array y "aircrack-ng" al principio.
#    Pista para agregar al principio: herramientas=("aircrack-ng" "${herramientas[@]}")
#
# 4. Elimina "burpsuite" del array por su índice.
#
# 5. Imprime cuántas herramientas quedan en total.
#
# 6. Crea un array asociativo "info_herramienta" con al menos 3 pares:
#    nombre → uso principal
#    y muéstralo con un for sobre las claves.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
