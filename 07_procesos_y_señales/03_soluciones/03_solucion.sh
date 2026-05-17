#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

HOST="localhost"
puertos=(22 80 443 3306 5432 6379 8080 8443)

escanear_puerto() {
    local host="$1"
    local puerto="$2"
    if timeout 1 bash -c "echo >/dev/tcp/$host/$puerto" 2>/dev/null; then
        printf "  \033[32m[ABIERTO] \033[0m %s:%s\n" "$host" "$puerto"
    else
        printf "  \033[90m[CERRADO]\033[0m %s:%s\n" "$host" "$puerto"
    fi
}

# --- CON PARALELISMO ---
echo "=== Escaneo paralelo ==="
inicio_p=$(date +%s%N)
pids=()

for puerto in "${puertos[@]}"; do
    escanear_puerto "$HOST" "$puerto" &
    pids+=($!)
done

for pid in "${pids[@]}"; do
    wait "$pid"
done

fin_p=$(date +%s%N)
tiempo_paralelo=$(( (fin_p - inicio_p) / 1000000 ))
echo ""

# --- SIN PARALELISMO ---
echo "=== Escaneo secuencial ==="
inicio_s=$(date +%s%N)

for puerto in "${puertos[@]}"; do
    escanear_puerto "$HOST" "$puerto"
done

fin_s=$(date +%s%N)
tiempo_secuencial=$(( (fin_s - inicio_s) / 1000000 ))
echo ""

# --- Comparación ---
echo "=== Tiempos ==="
printf "  %-20s %dms\n" "Paralelo:"    "$tiempo_paralelo"
printf "  %-20s %dms\n" "Secuencial:"  "$tiempo_secuencial"
echo ""
echo "  El paralelo fue $(( tiempo_secuencial / (tiempo_paralelo + 1) ))x más rápido."
