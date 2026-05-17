#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Monitor de sistema automatizable
# =============================================================================

# INSTRUCCIONES:
# Crea un script "monitor.sh" que genere un reporte del sistema
# diseñado para ejecutarse con cron cada hora.
#
# El reporte debe guardarse en /tmp/monitor_YYYYMMDD.log
# (un archivo por día, cada ejecución agrega al mismo archivo)
#
# Uso: ./monitor.sh [-a] [-c <umbral_cpu>] [-m <umbral_mem>] [-d <umbral_disco>]
#   -a  Modo alerta: solo reporta si algún umbral es superado
#   -c  Umbral CPU en % (default: 80)
#   -m  Umbral memoria en % (default: 85)
#   -d  Umbral disco en % (default: 90)
#   -h  Ayuda
#
# Cada sección del reporte incluye:
#
# [TIMESTAMP] ─── REPORTE DEL SISTEMA ───
#
# CPU:      uso actual
#   ALERTA si supera umbral
#
# MEMORIA:  uso actual / total
#   ALERTA si supera umbral
#
# DISCO:    uso por partición
#   ALERTA si alguna supera umbral
#
# PROCESOS: top 3 por CPU y top 3 por memoria
#
# RED:      bytes enviados/recibidos (de /proc/net/dev)
#
# [FIN DEL REPORTE]
#
# Con -a: si no hay alertas, no escribe nada (silencioso)
# Sin -a: siempre escribe el reporte completo
#
# Al terminar: imprime la ruta del log generado
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
