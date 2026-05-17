#!/usr/bin/env bash
# =============================================================================
# 01_arrays.sh
# Arrays en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# DECLARACIÓN
# -----------------------------------------------------------------------------
# Array indexado (índices numéricos)
distros=("Arch" "CachyOS" "Kali" "Ubuntu" "Debian")

# También válido:
paquetes[0]="git"
paquetes[1]="neovim"
paquetes[2]="tmux"

# Con declare
declare -a colores=("rojo" "verde" "azul")

echo "=== Acceder a elementos ==="
echo "Primer elemento:  ${distros[0]}"
echo "Tercer elemento:  ${distros[2]}"
echo "Último elemento:  ${distros[-1]}"   # índice negativo = desde el final
echo ""

# -----------------------------------------------------------------------------
# OPERACIONES BÁSICAS
# -----------------------------------------------------------------------------
echo "=== Info del array ==="
echo "Todos los elementos: ${distros[@]}"
echo "Cantidad de elementos: ${#distros[@]}"
echo "Longitud del elemento 0: ${#distros[0]}"
echo ""

# -----------------------------------------------------------------------------
# AGREGAR Y ELIMINAR
# -----------------------------------------------------------------------------
echo "=== Modificar array ==="
distros+=("Fedora")                    # agregar al final
echo "Después de agregar: ${distros[@]}"

distros[1]="Manjaro"                   # modificar por índice
echo "Después de modificar [1]: ${distros[@]}"

unset 'distros[3]'                     # eliminar elemento (deja hueco)
echo "Después de unset [3]: ${distros[@]}"
echo "Índices actuales: ${!distros[@]}"  # muestra los índices reales
echo ""

# -----------------------------------------------------------------------------
# ITERAR
# -----------------------------------------------------------------------------
echo "=== Iterar con \${array[@]} ==="
for distro in "${distros[@]}"; do
    echo "  → $distro"
done

echo ""
echo "=== Iterar con índices ==="
for i in "${!distros[@]}"; do
    printf "  [%d] %s\n" "$i" "${distros[$i]}"
done

echo ""

# -----------------------------------------------------------------------------
# SLICING
# -----------------------------------------------------------------------------
numeros=(10 20 30 40 50 60 70 80 90 100)

echo "=== Slicing ==="
echo "Del índice 2, 3 elementos: ${numeros[@]:2:3}"   # → 30 40 50
echo "Desde el índice 5:         ${numeros[@]:5}"      # → 60 70 80 90 100
echo ""

# -----------------------------------------------------------------------------
# ARRAYS ASOCIATIVOS (diccionarios)
# -----------------------------------------------------------------------------
declare -A persona

persona["nombre"]="Anghelo"
persona["edad"]="21"
persona["distro"]="CachyOS"
persona["shell"]="zsh"

echo "=== Array asociativo ==="
echo "Nombre: ${persona[nombre]}"
echo "Edad:   ${persona[edad]}"
echo ""

echo "Todas las claves:  ${!persona[@]}"
echo "Todos los valores: ${persona[@]}"
echo ""

for clave in "${!persona[@]}"; do
    printf "  %-10s → %s\n" "$clave" "${persona[$clave]}"
done
