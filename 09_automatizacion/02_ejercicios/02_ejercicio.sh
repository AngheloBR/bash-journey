#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Script de backup completo
# =============================================================================

# INSTRUCCIONES:
# Crea un script "backup.sh" listo para producción con estas características:
#
# Uso: ./backup.sh -s <origen> -d <destino> [-n <nombre>] [-k <cantidad>] [-v]
#   -s  Directorio origen (requerido)
#   -d  Directorio destino para backups (requerido)
#   -n  Nombre base del backup (default: "backup")
#   -k  Cuántos backups conservar (default: 7)
#   -v  Verbose
#   -h  Ayuda
#
# El script debe:
# 1. Validar que origen existe (-d directorio)
# 2. Crear el directorio destino si no existe
# 3. Crear el backup con tar -czf:
#    nombre: {nombre}_{YYYYMMDD_HHMMSS}.tar.gz
# 4. Verificar que el backup se creó correctamente (tar -tzf para validar)
# 5. Rotar backups: eliminar los más viejos si hay más de -k
# 6. Mostrar resumen al final:
#    - Archivo creado
#    - Tamaño
#    - Backups totales en destino
#    - Espacio total usado
# 7. Loggear todo a {destino}/backup.log
# 8. trap EXIT para limpieza de archivos .tar.gz incompletos en caso de error
#
# Pruébalo con: ./backup.sh -s /etc -d /tmp/mis_backups -k 3 -v
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
