#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

# Crear log simulado
cat > /tmp/app.log << EOF
2024-05-17 08:01:12 INFO  Servidor iniciado en puerto 8080
2024-05-17 08:03:45 ERROR No se pudo conectar a la base de datos
2024-05-17 08:05:00 INFO  Usuario admin inició sesión desde 10.0.0.5
2024-05-17 08:07:22 WARN  Uso de CPU al 90%
2024-05-17 08:09:11 ERROR Timeout en la conexión con 192.168.1.50
2024-05-17 08:11:33 INFO  Backup iniciado
2024-05-17 08:13:00 ERROR Permiso denegado en /var/log/app
2024-05-17 08:15:44 INFO  Backup completado exitosamente
2024-05-17 08:17:05 WARN  Certificado SSL expira en 3 días
EOF

echo "1. Total de errores:"
grep -c "ERROR" /tmp/app.log
echo ""

echo "2. Errores con número de línea:"
grep -n "ERROR" /tmp/app.log
echo ""

echo "3. IPs en el log:"
grep -oE "([0-9]{1,3}\.){3}[0-9]{1,3}" /tmp/app.log
echo ""

echo "4. Líneas que NO son INFO:"
grep -v "INFO" /tmp/app.log
echo ""

echo "5. Líneas con 'conexión' (case insensitive):"
grep -i "conexión" /tmp/app.log
echo ""

echo "6. Solo niveles:"
grep -oE "INFO|WARN|ERROR" /tmp/app.log
echo ""

rm -f /tmp/app.log
