#!/usr/bin/env bash
# =============================================================================
# 01_procesos.sh
# Procesos en Bash — ps, kill, jobs, background
# =============================================================================

# -----------------------------------------------------------------------------
# ¿QUÉ ES UN PROCESO?
# -----------------------------------------------------------------------------
# Cada programa en ejecución es un proceso con un PID único.
# Cada proceso tiene un proceso padre (PPID).
# El shell es el padre de los procesos que lanza.

echo "=== Info del proceso actual ==="
printf "  %-15s %s\n" "PID script:"  "$$"
printf "  %-15s %s\n" "PID padre:"   "$PPID"
printf "  %-15s %s\n" "Usuario:"     "$(whoami)"
printf "  %-15s %s\n" "Shell:"       "$SHELL"
echo ""

# -----------------------------------------------------------------------------
# ps — ver procesos
# -----------------------------------------------------------------------------
echo "=== ps — procesos actuales ==="

# ps aux → todos los procesos del sistema
# ps -ef → formato estándar completo
# ps --forest → árbol de procesos

echo "--- Procesos del usuario actual ---"
ps -u "$(whoami)" --no-headers | head -8
echo ""

echo "--- Columnas de ps aux ---"
echo "  USER  PID  %CPU  %MEM  VSZ  RSS  TTY  STAT  START  TIME  COMMAND"
echo ""

# Buscar un proceso específico
echo "--- Buscar proceso bash ---"
ps aux | grep -v grep | grep bash | head -3
echo ""

# -----------------------------------------------------------------------------
# BACKGROUND Y FOREGROUND
# -----------------------------------------------------------------------------
echo "=== Jobs: background y foreground ==="

# &  → lanza en background
# jobs → lista jobs en background
# fg  → trae al foreground
# bg  → manda al background (si fue suspendido con Ctrl+Z)

sleep 5 &    # lanzar en background
BG_PID=$!    # $! = PID del último proceso en background
echo "Proceso sleep lanzado en background. PID: $BG_PID"

jobs         # listar jobs activos
echo ""

# Esperar que termine un proceso background
wait "$BG_PID"
echo "Proceso $BG_PID terminó."
echo ""

# -----------------------------------------------------------------------------
# kill — enviar señales
# -----------------------------------------------------------------------------
echo "=== kill — señales ==="

# Señales más comunes:
# SIGTERM (15) → terminar limpiamente (por defecto)
# SIGKILL (9)  → forzar terminación inmediata (no se puede ignorar)
# SIGHUP  (1)  → hangup / recargar configuración
# SIGSTOP (19) → pausar proceso
# SIGCONT (18) → continuar proceso pausado

# Lanzar un proceso de prueba
sleep 30 &
TEST_PID=$!
echo "Proceso de prueba PID: $TEST_PID"

# Verificar que existe
if kill -0 "$TEST_PID" 2>/dev/null; then
    echo "Proceso $TEST_PID está corriendo"
fi

# Matar con SIGTERM
kill -15 "$TEST_PID" 2>/dev/null
sleep 0.2

if ! kill -0 "$TEST_PID" 2>/dev/null; then
    echo "Proceso $TEST_PID terminado correctamente"
fi
echo ""

# -----------------------------------------------------------------------------
# pgrep y pkill — buscar y matar por nombre
# -----------------------------------------------------------------------------
echo "=== pgrep / pkill ==="

sleep 60 &
echo "PID del sleep: $(pgrep -n sleep)"
pkill -f "sleep 60"
echo "Proceso 'sleep 60' eliminado"
echo ""

# -----------------------------------------------------------------------------
# SUBSHELLS
# -----------------------------------------------------------------------------
echo "=== Subshells ==="

variable_padre="soy del padre"

# Un subshell hereda variables pero no puede modificar las del padre
(
    echo "  Dentro del subshell: $variable_padre"
    variable_padre="modificado en subshell"
    echo "  Modificado dentro: $variable_padre"
)

echo "  En el padre sigue siendo: $variable_padre"
