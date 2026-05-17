#!/usr/bin/env bash
# =============================================================================
# 01_definicion.sh
# Funciones en Bash — definición y uso básico
# =============================================================================

# -----------------------------------------------------------------------------
# DEFINICIÓN
# -----------------------------------------------------------------------------
# Dos sintaxis válidas, ambas equivalentes:

# Sintaxis 1 — con la palabra function
function saludar() {
    echo "Hola desde una función"
}

# Sintaxis 2 — sin function (más portable, recomendada)
despedir() {
    echo "Adiós desde una función"
}

# Llamar una función es igual que llamar un comando
saludar
despedir

echo ""

# -----------------------------------------------------------------------------
# ORDEN IMPORTA
# -----------------------------------------------------------------------------
# En bash una función debe estar DEFINIDA antes de ser llamada.
# Si la llamas antes de definirla, obtendrás "command not found".

echo ""

# -----------------------------------------------------------------------------
# FUNCIONES CON PARÁMETROS
# -----------------------------------------------------------------------------
# Las funciones reciben argumentos igual que un script: $1, $2, $@, $#

mostrar_info() {
    echo "Nombre:    $1"
    echo "Distro:    $2"
    echo "Args total: $#"
}

mostrar_info "Anghelo" "CachyOS"

echo ""

# -----------------------------------------------------------------------------
# VARIABLES LOCALES
# -----------------------------------------------------------------------------
# Por defecto las variables en funciones son GLOBALES.
# Usa local para limitar su scope a la función.

contador=100  # variable global

incrementar() {
    local contador=0   # local — no afecta la global
    (( contador++ ))
    echo "Dentro de la función: $contador"
}

incrementar
echo "Fuera de la función:  $contador"   # sigue siendo 100

echo ""

# -----------------------------------------------------------------------------
# FUNCIONES QUE MODIFICAN VARIABLES GLOBALES
# -----------------------------------------------------------------------------
resultado=0

calcular() {
    resultado=$(( $1 + $2 ))   # modifica la global intencionalmente
}

calcular 15 27
echo "Resultado global: $resultado"
