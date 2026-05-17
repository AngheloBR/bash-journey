#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Cron y programación de tareas
# =============================================================================

# INSTRUCCIONES:
# Crea un script "programar_tarea.sh" que:
#
# 1. Tenga una función mostrar_crontab_actual que:
#    - Muestre el crontab actual del usuario
#    - Si está vacío, imprima "Sin tareas programadas"
#
# 2. Tenga una función generar_entrada_cron <descripcion> <minuto> <hora>
#    <dia_mes> <mes> <dia_semana> <comando> que:
#    - Imprima la línea de crontab resultante con comentario
#    - Valide que minuto esté entre 0-59 y hora entre 0-23
#
# 3. En el main, genera e imprime (sin agregar al crontab real) las
#    entradas para estas tareas:
#
#    a) Backup diario a las 02:00
#       comando: /home/anghelo/scripts/backup.sh >> /var/log/backup.log 2>&1
#
#    b) Limpieza de /tmp cada domingo a las 03:30
#       comando: find /tmp -type f -mtime +7 -delete
#
#    c) Monitor de sistema cada 15 minutos
#       comando: /home/anghelo/scripts/monitor.sh >> /var/log/monitor.log 2>&1
#
#    d) Script al inicio del sistema
#       comando: /home/anghelo/scripts/startup.sh
#       (pista: usa @reboot en vez de los 5 campos)
#
# 4. Imprime también el bloque de variables de entorno recomendado
#    para agregar al inicio del crontab.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
