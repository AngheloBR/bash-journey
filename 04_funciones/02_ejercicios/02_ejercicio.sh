#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Return codes y captura de valores
# =============================================================================

# INSTRUCCIONES:
# Crea un script con las siguientes funciones:
#
# 1. archivo_existe <ruta>
#    Retorna 0 si el archivo existe, 1 si no.
#    Úsala con if para imprimir el resultado.
#
# 2. contar_lineas <ruta>
#    Si el archivo existe, imprime la cantidad de líneas.
#    Si no existe, imprime un error y retorna 1.
#    Captura el resultado con $( ) al llamarla.
#
# 3. obtener_info_sistema
#    Imprime en una sola línea: usuario hostname fecha
#    Captúrala con $( ) y separa los valores con read.
#
# Prueba con archivos que existen (ej: /etc/hostname, /etc/os-release)
# y con uno que no existe.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
