#!/usr/bin/env bash
# =============================================================================
# 01_cron.sh
# Cron jobs — automatización programada
# =============================================================================
# cron es el planificador de tareas de Linux.
# Ejecuta comandos o scripts en intervalos definidos.
# Se configura con crontab.

# -----------------------------------------------------------------------------
# SINTAXIS DEL CRONTAB
# -----------------------------------------------------------------------------
# ┌─────────── minuto       (0-59)
# │ ┌───────── hora         (0-23)
# │ │ ┌─────── día del mes  (1-31)
# │ │ │ ┌───── mes          (1-12)
# │ │ │ │ ┌─── día semana   (0-7, 0 y 7 = domingo)
# │ │ │ │ │
# * * * * *  comando

# Ejemplos:
# 0 * * * *        → cada hora en punto
# */15 * * * *     → cada 15 minutos
# 0 2 * * *        → todos los días a las 02:00
# 0 2 * * 0        → cada domingo a las 02:00
# 0 2 1 * *        → el día 1 de cada mes a las 02:00
# 0 2 * * 1-5      → lunes a viernes a las 02:00
# @reboot          → al iniciar el sistema
# @daily           → una vez al día (equivale a 0 0 * * *)
# @weekly          → una vez a la semana
# @monthly         → una vez al mes

echo "=== Comandos de crontab ==="
echo ""
echo "  crontab -l          → listar crontab actual"
echo "  crontab -e          → editar crontab"
echo "  crontab -r          → eliminar TODO el crontab (cuidado)"
echo "  crontab -u usuario  → gestionar crontab de otro usuario (root)"
echo ""

# -----------------------------------------------------------------------------
# EJEMPLO: ver crontab actual
# -----------------------------------------------------------------------------
echo "=== Crontab actual ==="
if crontab -l 2>/dev/null; then
    :
else
    echo "  (sin crontab configurado)"
fi
echo ""

# -----------------------------------------------------------------------------
# BUENAS PRÁCTICAS CON CRON
# -----------------------------------------------------------------------------
echo "=== Buenas prácticas ==="
cat << 'EOF'
1. Usa rutas absolutas siempre:
   /usr/bin/bash /home/anghelo/scripts/backup.sh
   (cron tiene un PATH mínimo: /usr/bin:/bin)

2. Redirige la salida para no perder errores:
   0 2 * * * /scripts/backup.sh >> /var/log/backup.log 2>&1

3. Silenciar si no necesitas notificaciones:
   0 2 * * * /scripts/backup.sh > /dev/null 2>&1

4. Usa flock para evitar ejecuciones simultáneas:
   * * * * * flock -n /tmp/script.lock /scripts/script.sh

5. Prueba el script manualmente antes de programarlo.

6. Define variables de entorno al inicio del crontab:
   SHELL=/bin/bash
   PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
   MAILTO=anghelo@dominio.com
EOF
echo ""

# -----------------------------------------------------------------------------
# SYSTEMD TIMERS — alternativa moderna a cron
# -----------------------------------------------------------------------------
echo "=== systemd timers (alternativa) ==="
cat << 'EOF'
En sistemas con systemd, los timers son más robustos que cron:
- Manejan el caso de que el sistema estaba apagado
- Mejor logging con journalctl
- Dependencias entre servicios

Comandos básicos:
  systemctl list-timers          → ver todos los timers activos
  systemctl status nombre.timer  → estado de un timer
  systemctl enable nombre.timer  → activar
  systemctl start nombre.timer   → iniciar ahora
EOF
