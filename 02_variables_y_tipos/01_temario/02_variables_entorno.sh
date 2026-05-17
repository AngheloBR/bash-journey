#!/usr/bin/env bash
# =============================================================================
# 02_variables_entorno.sh
# Variables de entorno en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# ¿QUÉ SON?
# -----------------------------------------------------------------------------
# Las variables de entorno son variables disponibles globalmente en el sistema.
# Son heredadas por todos los procesos hijos del shell.
# Por convención se escriben en MAYÚSCULAS.

# -----------------------------------------------------------------------------
# VARIABLES DE ENTORNO COMUNES
# -----------------------------------------------------------------------------
echo "=== Variables del sistema ==="
echo "Usuario:        $USER"
echo "Home:           $HOME"
echo "Shell:          $SHELL"
echo "PATH:           $PATH"
echo "Editor:         $EDITOR"
echo "Idioma:         $LANG"
echo "Terminal:       $TERM"
echo "Hostname:       $HOSTNAME"
echo ""

# -----------------------------------------------------------------------------
# VER TODAS LAS VARIABLES DE ENTORNO
# -----------------------------------------------------------------------------
# env        → muestra todas las variables de entorno
# printenv   → igual que env
# printenv HOME  → muestra solo una variable específica

echo "=== printenv HOME ==="
printenv HOME
echo ""

# -----------------------------------------------------------------------------
# EXPORTAR VARIABLES
# -----------------------------------------------------------------------------
# Una variable local NO es accesible por procesos hijos.
# Con export la conviertes en variable de entorno.

local_var="solo aqui"
export global_var="disponible en subshells"

# Verificar:
bash -c 'echo "local_var en subshell:  $local_var"'   # → vacío
bash -c 'echo "global_var en subshell: $global_var"'  # → disponible en subshells

echo ""

# -----------------------------------------------------------------------------
# EXPORT EN UNA LÍNEA
# -----------------------------------------------------------------------------
export MI_APP="bash-journey"
export MI_VERSION="1.0"

echo "App:     $MI_APP"
echo "Version: $MI_VERSION"

echo ""

# -----------------------------------------------------------------------------
# VARIABLE TEMPORAL PARA UN COMANDO
# -----------------------------------------------------------------------------
# Puedes asignar una variable de entorno solo para la ejecución de un comando
# sin exportarla permanentemente

LANG=C date    # ejecuta date con idioma inglés
echo "LANG actual sigue siendo: $LANG"
