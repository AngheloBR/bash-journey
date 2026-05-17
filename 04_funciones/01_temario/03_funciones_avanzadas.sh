#!/usr/bin/env bash
# =============================================================================
# 03_funciones_avanzadas.sh
# Funciones avanzadas — recursión, funciones como argumentos, bibliotecas
# =============================================================================

# -----------------------------------------------------------------------------
# RECURSIÓN
# -----------------------------------------------------------------------------
factorial() {
    local n="$1"
    if (( n <= 1 )); then
        echo 1
        return
    fi
    local sub
    sub=$(factorial $(( n - 1 )))
    echo $(( n * sub ))
}

echo "=== Factorial ==="
echo "5! = $(factorial 5)"
echo "6! = $(factorial 6)"
echo ""

# -----------------------------------------------------------------------------
# FUNCIONES CON NÚMERO VARIABLE DE ARGUMENTOS
# -----------------------------------------------------------------------------
sumar_todo() {
    local total=0
    for num in "$@"; do
        (( total += num ))
    done
    echo "$total"
}

echo "=== Suma variable ==="
echo "Suma 1 2 3:       $(sumar_todo 1 2 3)"
echo "Suma 10 20 30 40: $(sumar_todo 10 20 30 40)"
echo ""

# -----------------------------------------------------------------------------
# FUNCIONES DE UTILIDAD — patrón biblioteca
# -----------------------------------------------------------------------------
# Es buena práctica agrupar funciones de utilidad y cargarlas con source

# Función de log con niveles
log() {
    local nivel="$1"
    local mensaje="$2"
    local timestamp
    timestamp="$(date '+%H:%M:%S')"

    case "$nivel" in
        INFO)    echo "[$timestamp] \033[32mINFO\033[0m  $mensaje" ;;
        WARN)    echo "[$timestamp] \033[33mWARN\033[0m  $mensaje" ;;
        ERROR)   echo "[$timestamp] \033[31mERROR\033[0m $mensaje" ;;
        *)       echo "[$timestamp] $mensaje" ;;
    esac
}

echo "=== Sistema de logging ==="
log INFO  "Script iniciado"
log WARN  "Directorio temporal lleno al 80%"
log ERROR "No se pudo conectar al servidor"
echo ""

# -----------------------------------------------------------------------------
# VALIDAR ARGUMENTOS EN FUNCIONES
# -----------------------------------------------------------------------------
crear_directorio() {
    if [[ -z "$1" ]]; then
        log ERROR "crear_directorio requiere un argumento"
        return 1
    fi

    if [[ -d "$1" ]]; then
        log WARN "El directorio '$1' ya existe"
        return 0
    fi

    mkdir -p "$1"
    log INFO "Directorio '$1' creado"
}

echo "=== Crear directorios ==="
crear_directorio ""
crear_directorio "/tmp/test_bash_journey"
crear_directorio "/tmp/test_bash_journey"   # segunda vez → warning
