#!/usr/bin/env bash
# =============================================================================
# 02_grep.sh
# grep — búsqueda de patrones en texto
# =============================================================================
# grep (Global Regular Expression Print) busca líneas que coincidan con un patrón.
# Es una de las herramientas más usadas en scripting bash.

# Crear archivo de prueba
cat > /tmp/grep_test.txt << EOF
# Sistema de logs simulado
ERROR: disco lleno en /dev/sda1
INFO: sistema iniciado correctamente
WARN: memoria al 85%
ERROR: conexión rechazada en puerto 443
INFO: usuario anghelo conectado desde 192.168.1.10
DEBUG: proceso 1234 terminado
ERROR: archivo /etc/config.conf no encontrado
INFO: backup completado
WARN: certificado SSL expira en 7 días
EOF

echo "=== Archivo de prueba ==="
cat /tmp/grep_test.txt
echo ""

# -----------------------------------------------------------------------------
# USO BÁSICO
# -----------------------------------------------------------------------------
echo "=== Líneas con ERROR ==="
grep "ERROR" /tmp/grep_test.txt
echo ""

# -----------------------------------------------------------------------------
# FLAGS ESENCIALES
# -----------------------------------------------------------------------------
echo "=== -i case insensitive ==="
grep -i "error" /tmp/grep_test.txt
echo ""

echo "=== -v invertir (líneas que NO coinciden) ==="
grep -v "^#\|^$" /tmp/grep_test.txt   # sin comentarios ni líneas vacías
echo ""

echo "=== -n número de línea ==="
grep -n "WARN" /tmp/grep_test.txt
echo ""

echo "=== -c contar coincidencias ==="
echo "Total de errores: $(grep -c "ERROR" /tmp/grep_test.txt)"
echo ""

echo "=== -l solo nombre de archivo ==="
grep -l "ERROR" /tmp/grep_test.txt
echo ""

echo "=== -o solo la parte que coincide ==="
grep -oE "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" /tmp/grep_test.txt
echo ""

# -----------------------------------------------------------------------------
# GREP CON REGEX EXTENDIDA (-E o egrep)
# -----------------------------------------------------------------------------
echo "=== -E regex extendida ==="
grep -E "^(ERROR|WARN)" /tmp/grep_test.txt
echo ""

echo "=== Buscar IPs ==="
grep -oE "([0-9]{1,3}\.){3}[0-9]{1,3}" /tmp/grep_test.txt
echo ""

# -----------------------------------------------------------------------------
# GREP EN PIPES
# -----------------------------------------------------------------------------
echo "=== grep en pipes ==="
ps aux | grep -v grep | grep "bash" | head -3
echo ""

echo "=== Contar procesos de bash ==="
echo "Procesos bash activos: $(ps aux | grep -v grep | grep -c bash)"
echo ""

# Limpieza
rm -f /tmp/grep_test.txt
