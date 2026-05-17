#!/usr/bin/env bash
# =============================================================================
# 01_variables.sh
# Variables en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# DECLARACIÓN
# -----------------------------------------------------------------------------
# En bash las variables se declaran sin tipo.
# REGLA CRÍTICA: no spaces alrededor del =
#   CORRECTO:  nombre="Anghelo"
#   INCORRECTO: nombre = "Anghelo"  ← bash lo interpreta como comando

nombre="Anghelo"
edad=21
distro="CachyOS"
pi=3.14159

# Para usar una variable se antepone $
echo "Nombre: $nombre"
echo "Edad:   $edad"
echo "Distro: $distro"
echo "Pi:     $pi"

echo ""

# -----------------------------------------------------------------------------
# LLAVES — ${variable}
# -----------------------------------------------------------------------------
# Usar llaves evita ambigüedades cuando la variable va pegada a texto

sistema="Linux"
echo "Estoy en ${sistema}Rocks"   # → LinuxRocks
echo "Estoy en $sistemaRocks"     # → (vacío, bash busca $sistemaRocks)

echo ""

# -----------------------------------------------------------------------------
# READONLY — constantes
# -----------------------------------------------------------------------------
readonly VERSION="1.0"
readonly AUTOR="AngheloBR"

echo "Versión: $VERSION"
echo "Autor:   $AUTOR"

# VERSION="2.0"  ← esto daría error: VERSION: readonly variable

echo ""

# -----------------------------------------------------------------------------
# UNSET — eliminar una variable
# -----------------------------------------------------------------------------
temporal="esto desaparece"
echo "Antes: $temporal"
unset temporal
echo "Después: $temporal"   # → vacío

echo ""

# -----------------------------------------------------------------------------
# TIPOS DE DATOS (todo es string por defecto)
# -----------------------------------------------------------------------------
# Bash trata todo como string a menos que uses declare

numero="42"
echo "String: $numero"

declare -i entero=42        # fuerza entero
declare -r constante="fijo" # readonly
declare -l minusculas="HOLA" # fuerza lowercase → hola
declare -u mayusculas="hola" # fuerza uppercase → HOLA

echo "Entero:     $entero"
echo "Minúsculas: $minusculas"
echo "Mayúsculas: $mayusculas"
