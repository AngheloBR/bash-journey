#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

# Crear CSV
cat > /tmp/usuarios.csv << EOF
nombre,edad,distro,shell,activo
anghelo,21,CachyOS,zsh,si
maria,25,Ubuntu,bash,si
carlos,19,Fedora,fish,no
luis,30,Debian,bash,si
sofia,22,Arch,zsh,no
pedro,28,Kali,bash,si
EOF

echo "1. Solo datos (sin encabezado):"
sed '1d' /tmp/usuarios.csv
echo ""

echo "2. Tabla formateada:"
awk -F',' 'NR==1 {
    printf "%-12s %-6s %-10s %s\n", "NOMBRE", "EDAD", "DISTRO", "SHELL"
    printf "%-12s %-6s %-10s %s\n", "──────────", "────", "────────", "─────"
    next
}
{printf "%-12s %-6s %-10s %s\n", $1, $2, $3, $4}' /tmp/usuarios.csv
echo ""

echo "3. Usuarios activos:"
awk -F',' 'NR>1 && $5=="si" {print "  →", $1}' /tmp/usuarios.csv
echo ""

echo "4. Promedio de edad:"
awk -F',' 'NR>1 {suma+=$2; total++} END {printf "  %.1f años\n", suma/total}' /tmp/usuarios.csv
echo ""

echo "5. bash → zsh (guardado en usuarios_actualizado.csv):"
sed 's/bash/zsh/g' /tmp/usuarios.csv > /tmp/usuarios_actualizado.csv
cat /tmp/usuarios_actualizado.csv
echo ""

rm -f /tmp/usuarios.csv /tmp/usuarios_actualizado.csv
echo "Archivos eliminados."
