#!/usr/bin/env bash
# =============================================================================
# 03_background_jobs.sh
# Background jobs avanzado — paralelismo, wait, timeout
# =============================================================================

# -----------------------------------------------------------------------------
# EJECUTAR MÚLTIPLES TAREAS EN PARALELO
# -----------------------------------------------------------------------------
echo "=== Tareas paralelas ==="

tarea() {
    local nombre="$1"
    local segundos="$2"
    sleep "$segundos"
    echo "  [✓] $nombre completada (${segundos}s)"
}

inicio=$(date +%s)

# Lanzar 3 tareas en paralelo
tarea "Backup DB"      2 &
tarea "Sync archivos"  3 &
tarea "Enviar reporte" 1 &

# Esperar a que todas terminen
wait

fin=$(date +%s)
echo "  Todas las tareas completadas en $(( fin - inicio ))s"
echo "  (Sin paralelismo hubiera tardado 6s)"
echo ""

# -----------------------------------------------------------------------------
# WAIT CON PID ESPECÍFICO
# -----------------------------------------------------------------------------
echo "=== wait con PID específico ==="

proceso_a() {
    sleep 2
    echo "  proceso_a terminó"
    return 0
}

proceso_b() {
    sleep 1
    echo "  proceso_b terminó"
    return 0
}

proceso_a &
PID_A=$!

proceso_b &
PID_B=$!

wait "$PID_B"
echo "  proceso_b terminó, esperando proceso_a..."
wait "$PID_A"
echo "  proceso_a terminó, continuando"
echo ""

# -----------------------------------------------------------------------------
# TIMEOUT — limitar tiempo de ejecución
# -----------------------------------------------------------------------------
echo "=== timeout ==="

# timeout <segundos> <comando>
# Retorna exit code 124 si el tiempo se agota

if timeout 2 sleep 5; then
    echo "  Completó a tiempo"
else
    if [[ $? -eq 124 ]]; then
        echo "  Timeout — el proceso tardó demasiado"
    fi
fi

echo ""

# -----------------------------------------------------------------------------
# BARRA DE PROGRESO SIMPLE
# -----------------------------------------------------------------------------
echo "=== Barra de progreso ==="

barra_progreso() {
    local total="$1"
    local actual=0
    local ancho=30

    while [[ "$actual" -le "$total" ]]; do
        local llenos=$(( actual * ancho / total ))
        local vacios=$(( ancho - llenos ))
        local porcentaje=$(( actual * 100 / total ))

        printf "\r  ["
        printf "%${llenos}s" | tr ' ' '█'
        printf "%${vacios}s" | tr ' ' '░'
        printf "] %3d%%" "$porcentaje"

        (( actual++ ))
        sleep 0.05
    done
    echo ""
}

barra_progreso 100
echo "  Proceso completado."
echo ""

# -----------------------------------------------------------------------------
# MONITOREAR UN PROCESO
# -----------------------------------------------------------------------------
echo "=== Monitorear proceso ==="

sleep 3 &
MON_PID=$!

echo "  Monitoreando PID $MON_PID..."
while kill -0 "$MON_PID" 2>/dev/null; do
    printf "\r  PID %d corriendo... " "$MON_PID"
    sleep 0.5
done
echo ""
echo "  PID $MON_PID ha terminado."
