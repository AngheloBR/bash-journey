#!/usr/bin/env bash
# =============================================================================
# 03_for.sh
# Bucles for en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# FOR CLÁSICO — iterar sobre una lista
# -----------------------------------------------------------------------------
echo "=== Lista de distros ==="
for distro in Arch CachyOS Kali Ubuntu Debian; do
    echo "  → $distro"
done

echo ""

# -----------------------------------------------------------------------------
# FOR CON RANGO — estilo C
# -----------------------------------------------------------------------------
echo "=== Conteo del 1 al 5 ==="
for (( i=1; i<=5; i++ )); do
    echo "  $i"
done

echo ""

# -----------------------------------------------------------------------------
# FOR CON seq
# -----------------------------------------------------------------------------
echo "=== Pares del 2 al 10 ==="
for i in $(seq 2 2 10); do
    echo "  $i"
done

echo ""

# -----------------------------------------------------------------------------
# FOR CON BRACE EXPANSION {inicio..fin..paso}
# -----------------------------------------------------------------------------
echo "=== Del 0 al 20 de 5 en 5 ==="
for i in {0..20..5}; do
    echo "  $i"
done

echo ""

# -----------------------------------------------------------------------------
# FOR ITERANDO SOBRE UN ARRAY
# -----------------------------------------------------------------------------
paquetes=("git" "neovim" "tmux" "htop" "curl")

echo "=== Paquetes a instalar ==="
for paquete in "${paquetes[@]}"; do
    echo "  instalando: $paquete"
done

echo ""

# -----------------------------------------------------------------------------
# FOR ITERANDO SOBRE ARCHIVOS
# -----------------------------------------------------------------------------
echo "=== Archivos .sh en el directorio actual ==="
for archivo in *.sh; do
    if [[ -f "$archivo" ]]; then
        echo "  → $archivo"
    fi
done

echo ""

# -----------------------------------------------------------------------------
# break y continue
# -----------------------------------------------------------------------------
echo "=== break y continue ==="
for i in {1..10}; do
    if [[ "$i" -eq 4 ]]; then
        echo "  saltando $i (continue)"
        continue
    fi
    if [[ "$i" -eq 7 ]]; then
        echo "  deteniendo en $i (break)"
        break
    fi
    echo "  $i"
done
