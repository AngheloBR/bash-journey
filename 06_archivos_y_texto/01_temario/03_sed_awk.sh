#!/usr/bin/env bash
# =============================================================================
# 03_sed_awk.sh
# sed y awk — procesamiento de texto avanzado
# =============================================================================

# Crear archivos de prueba
cat > /tmp/sed_test.txt << EOF
nombre=Anghelo
distro=Ubuntu
shell=bash
version=1.0
debug=true
EOF

cat > /tmp/awk_test.txt << EOF
anghelo   21  CachyOS  zsh
maria     25  Ubuntu   bash
carlos    19  Fedora   fish
luis      30  Debian   bash
sofia     22  Arch     zsh
EOF

# =============================================================================
# SED — Stream Editor
# =============================================================================
# sed procesa texto línea por línea aplicando comandos de edición.

echo "=== SED ==="
echo ""

echo "--- Reemplazar (s/patron/reemplazo/) ---"
sed 's/bash/zsh/' /tmp/sed_test.txt
echo ""

echo "--- Reemplazar todas las ocurrencias (flag g) ---"
echo "uno dos uno tres uno" | sed 's/uno/1/g'
echo ""

echo "--- Reemplazar solo en líneas que coincidan ---"
sed '/distro/s/Ubuntu/CachyOS/' /tmp/sed_test.txt
echo ""

echo "--- Eliminar líneas que coincidan ---"
sed '/debug/d' /tmp/sed_test.txt
echo ""

echo "--- Eliminar comentarios y líneas vacías ---"
cat > /tmp/config_con_comentarios.txt << EOF
# este es un comentario
nombre=Anghelo

# otro comentario
distro=CachyOS
EOF
sed '/^#/d;/^$/d' /tmp/config_con_comentarios.txt
echo ""

echo "--- Imprimir solo ciertas líneas (-n con p) ---"
sed -n '2,4p' /tmp/sed_test.txt
echo ""

echo "--- Edición in-place (-i) ---"
cp /tmp/sed_test.txt /tmp/sed_backup.txt
sed -i 's/debug=true/debug=false/' /tmp/sed_test.txt
echo "Después de sed -i:"
cat /tmp/sed_test.txt
echo ""

# =============================================================================
# AWK — procesador de columnas
# =============================================================================
# awk divide cada línea en campos ($1, $2, ...) separados por espacios (o delimitador).
# Ideal para trabajar con datos tabulares.

echo "=== AWK ==="
echo ""

echo "--- Imprimir columnas específicas ---"
awk '{print $1, $3}' /tmp/awk_test.txt
echo ""

echo "--- Con formato printf ---"
awk '{printf "%-10s %-10s %s\n", $1, $3, $4}' /tmp/awk_test.txt
echo ""

echo "--- Filtrar por condición ---"
echo "Usuarios con zsh:"
awk '$4 == "zsh" {print $1}' /tmp/awk_test.txt
echo ""

echo "--- Usuarios mayores de 20 ---"
awk '$2 > 20 {print $1, $2}' /tmp/awk_test.txt
echo ""

echo "--- NR: número de línea, NF: número de campos ---"
awk '{print NR, NF, $0}' /tmp/awk_test.txt
echo ""

echo "--- Sumar columna numérica ---"
echo "Suma de edades:"
awk '{suma += $2} END {print suma}' /tmp/awk_test.txt
echo ""

echo "--- Delimitador personalizado (-F) ---"
echo "Valores del archivo de config:"
awk -F'=' '{print $2}' /tmp/sed_test.txt
echo ""

# Limpieza
rm -f /tmp/sed_test.txt /tmp/sed_backup.txt /tmp/awk_test.txt /tmp/config_con_comentarios.txt
