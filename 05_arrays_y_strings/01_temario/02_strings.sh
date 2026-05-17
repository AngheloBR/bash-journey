#!/usr/bin/env bash
# =============================================================================
# 02_strings.sh
# Manipulación de strings en Bash
# =============================================================================

texto="  Hola Mundo desde Bash  "
ruta="/home/anghelo/proyectos/bash-journey/README.md"
version="bash-5.2.15(1)-release"

# -----------------------------------------------------------------------------
# LONGITUD
# -----------------------------------------------------------------------------
echo "=== Longitud ==="
nombre="CachyOS"
echo "Longitud de '$nombre': ${#nombre}"
echo ""

# -----------------------------------------------------------------------------
# SUBSTRINGS — ${variable:offset:length}
# -----------------------------------------------------------------------------
echo "=== Substrings ==="
cadena="Linux es increible"
echo "Desde pos 0, 5 chars:  ${cadena:0:5}"    # → Linux
echo "Desde pos 6:           ${cadena:6}"       # → es increible
echo "Últimos 9 chars:       ${cadena: -9}"     # → increible
echo ""

# -----------------------------------------------------------------------------
# MAYÚSCULAS Y MINÚSCULAS
# -----------------------------------------------------------------------------
echo "=== Case conversion ==="
str="hola MUNDO bash"
echo "Original:    $str"
echo "Mayúsculas:  ${str^^}"     # todo en mayúsculas
echo "Minúsculas:  ${str,,}"     # todo en minúsculas
echo "Primera may: ${str^}"      # solo primera letra mayúscula
echo ""

# -----------------------------------------------------------------------------
# REEMPLAZAR — ${variable/patron/reemplazo}
# -----------------------------------------------------------------------------
echo "=== Reemplazar ==="
frase="el shell es el shell del sysadmin"
echo "Original:              $frase"
echo "Primera coincidencia:  ${frase/shell/terminal}"    # reemplaza la primera
echo "Todas las ocurrencias: ${frase//shell/terminal}"   # reemplaza todas
echo ""

# -----------------------------------------------------------------------------
# ELIMINAR PREFIJO Y SUFIJO
# -----------------------------------------------------------------------------
echo "=== Eliminar patrones ==="
archivo="reporte_2024_final.tar.gz"

# # elimina prefijo más corto
# ## elimina prefijo más largo
# % elimina sufijo más corto
# %% elimina sufijo más largo

echo "Sin extensión corta:  ${archivo%.*}"     # → reporte_2024_final.tar
echo "Sin extensión larga:  ${archivo%%.*}"    # → reporte_2024_final
echo "Sin directorio:       ${ruta##*/}"       # → README.md
echo "Solo directorio:      ${ruta%/*}"        # → /home/anghelo/proyectos/bash-journey
echo ""

# -----------------------------------------------------------------------------
# VERIFICAR CONTENIDO
# -----------------------------------------------------------------------------
echo "=== Verificaciones ==="
cadena="bash-journey"

# Empieza con...
[[ "$cadena" == bash* ]]   && echo "'$cadena' empieza con 'bash'"

# Termina con...
[[ "$cadena" == *journey ]] && echo "'$cadena' termina con 'journey'"

# Contiene...
[[ "$cadena" == *"-"* ]]   && echo "'$cadena' contiene '-'"

# Regex
[[ "$cadena" =~ ^bash-[a-z]+$ ]] && echo "'$cadena' coincide con el regex"
echo ""

# -----------------------------------------------------------------------------
# TRIM — eliminar espacios
# -----------------------------------------------------------------------------
echo "=== Trim ==="
con_espacios="   hola mundo   "
# Bash no tiene trim nativo, pero se puede con extglob o sed
sin_espacios="$(echo "$con_espacios" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
echo "Con espacios:  |$con_espacios|"
echo "Sin espacios:  |$sin_espacios|"
