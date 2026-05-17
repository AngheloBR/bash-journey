#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

# 1. Crear archivo con distros
cat > /tmp/mis_distros.txt << EOF
Arch
CachyOS
Kali
Ubuntu
Debian
Fedora
NixOS
Parrot
Manjaro
EOF

# 2. Leer numerado
echo "=== Lista de distros ==="
numero=1
while IFS= read -r linea; do
    printf "  %d. %s\n" "$numero" "$linea"
    (( numero++ ))
done < /tmp/mis_distros.txt
echo ""

# 3. Agregar al final
echo "# Favorita:" >> /tmp/mis_distros.txt
echo "CachyOS"     >> /tmp/mis_distros.txt

# 4. Crear resumen con heredoc
total=$(wc -l < /tmp/mis_distros.txt)
ultimas=$(tail -3 /tmp/mis_distros.txt)

cat > /tmp/resumen.txt << EOF
Fecha:          $(date '+%d/%m/%Y %H:%M:%S')
Total líneas:   $total
Últimas 3:
$ultimas
EOF

# 5. Mostrar resumen
echo "=== Resumen ==="
cat /tmp/resumen.txt

# 6. Limpieza
rm -f /tmp/mis_distros.txt /tmp/resumen.txt
echo ""
echo "Archivos eliminados."
