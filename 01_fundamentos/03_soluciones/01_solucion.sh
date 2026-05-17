#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

# El shebang #!/usr/bin/env bash es la forma recomendada porque usa env
# para encontrar bash en el PATH, lo que lo hace portable entre distros.

# Formas de ejecutar (desde la terminal, no desde aquí):
#   bash 01_ejercicio.sh        → intérprete explícito, sin necesitar +x
#   chmod +x 01_ejercicio.sh    → primero dar permiso
#   ./01_ejercicio.sh           → ejecutar como binario
#   source 01_ejercicio.sh      → correr en el shell actual

echo "Nombre:  Anghelo"
echo "Distro:  CachyOS"
echo "Script:  $0"
