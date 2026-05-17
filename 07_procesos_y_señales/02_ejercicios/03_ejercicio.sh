#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Paralelismo con wait
# =============================================================================

# INSTRUCCIONES:
# Crea un script que simule un "escáner de puertos" paralelo.
#
# 1. Define una función escanear_puerto <host> <puerto> que:
#    - Use timeout 1 bash -c "echo >/dev/tcp/$host/$puerto" 2>/dev/null
#    - Si el puerto responde (exit 0): imprime "[ABIERTO]  host:puerto"
#    - Si no responde: imprime "[CERRADO] host:puerto"
#
# 2. Define un array de puertos comunes:
#    puertos=(22 80 443 3306 5432 6379 8080 8443)
#
# 3. Escanea localhost en todos los puertos EN PARALELO:
#    - Lanza cada escaneo en background con &
#    - Guarda todos los PIDs
#    - Usa wait para esperar a que todos terminen
#
# 4. Mide el tiempo total con:
#    inicio=$(date +%s%N)   → nanosegundos para mayor precisión
#    ... operaciones ...
#    fin=$(date +%s%N)
#    echo "Tiempo: $(( (fin - inicio) / 1000000 ))ms"
#
# 5. Compara: ejecuta los mismos escaneos SIN paralelismo y mide el tiempo.
#    Imprime ambos tiempos al final.
#
# Nota: /dev/tcp es una feature de bash para conexiones TCP sin herramientas
# externas. Funciona en bash pero no en sh o dash.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
