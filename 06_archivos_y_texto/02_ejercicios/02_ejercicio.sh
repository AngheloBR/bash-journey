#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — grep en la práctica
# =============================================================================

# INSTRUCCIONES:
# Primero crea este archivo de log simulado en /tmp/app.log:
#
#   2024-05-17 08:01:12 INFO  Servidor iniciado en puerto 8080
#   2024-05-17 08:03:45 ERROR No se pudo conectar a la base de datos
#   2024-05-17 08:05:00 INFO  Usuario admin inició sesión desde 10.0.0.5
#   2024-05-17 08:07:22 WARN  Uso de CPU al 90%
#   2024-05-17 08:09:11 ERROR Timeout en la conexión con 192.168.1.50
#   2024-05-17 08:11:33 INFO  Backup iniciado
#   2024-05-17 08:13:00 ERROR Permiso denegado en /var/log/app
#   2024-05-17 08:15:44 INFO  Backup completado exitosamente
#   2024-05-17 08:17:05 WARN  Certificado SSL expira en 3 días
#
# Luego responde estas preguntas CON grep (imprime el comando y su salida):
#
# 1. ¿Cuántos errores hay en el log?
# 2. Muestra solo las líneas de ERROR con número de línea
# 3. Extrae todas las IPs que aparecen en el log
# 4. Muestra las líneas que NO son INFO
# 5. Busca líneas que contengan "conexión" o "Conexión" (case insensitive)
# 6. Muestra solo el nivel (INFO/WARN/ERROR) de cada línea usando grep -oE
#
# Al final elimina /tmp/app.log
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
