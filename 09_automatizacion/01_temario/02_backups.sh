#!/usr/bin/env bash
# =============================================================================
# 02_backups.sh
# Scripts de backup — patrones y herramientas
# =============================================================================
set -euo pipefail

# -----------------------------------------------------------------------------
# BACKUP SIMPLE CON tar
# -----------------------------------------------------------------------------
# tar es la herramienta estándar para empaquetar y comprimir en Linux

echo "=== Comandos tar esenciales ==="
cat << 'EOF'
Crear backup comprimido:
  tar -czf backup.tar.gz /ruta/a/respaldar/

Crear con fecha en el nombre:
  tar -czf "backup_$(date +%Y%m%d).tar.gz" /ruta/

Extraer:
  tar -xzf backup.tar.gz

Listar contenido sin extraer:
  tar -tzf backup.tar.gz

Flags:
  -c  crear
  -x  extraer
  -z  comprimir con gzip
  -j  comprimir con bzip2 (más compresión, más lento)
  -J  comprimir con xz (máxima compresión)
  -f  nombre del archivo
  -v  verbose (muestra archivos procesados)
  --exclude=patron  excluir archivos
EOF
echo ""

# -----------------------------------------------------------------------------
# FUNCIÓN DE BACKUP REAL
# -----------------------------------------------------------------------------
readonly BACKUP_DIR="/tmp/backups_demo"
readonly MAX_BACKUPS=5    # cuántos backups mantener

crear_backup() {
    local origen="$1"
    local nombre="${2:-backup}"

    mkdir -p "$BACKUP_DIR"

    local timestamp; timestamp="$(date +%Y%m%d_%H%M%S)"
    local archivo="${BACKUP_DIR}/${nombre}_${timestamp}.tar.gz"

    echo "[backup] Respaldando: $origen"
    echo "[backup] Destino:     $archivo"

    if tar -czf "$archivo" "$origen" 2>/dev/null; then
        local tamano; tamano="$(du -sh "$archivo" | cut -f1)"
        echo "[backup] Completado. Tamaño: $tamano"
        echo "$archivo"
    else
        echo "[backup] ERROR: no se pudo crear el backup" >&2
        return 1
    fi
}

rotar_backups() {
    local nombre="$1"
    local backups
    mapfile -t backups < <(ls -t "${BACKUP_DIR}/${nombre}_"*.tar.gz 2>/dev/null)

    if (( ${#backups[@]} > MAX_BACKUPS )); then
        local a_eliminar=(${backups[@]:$MAX_BACKUPS})
        for archivo in "${a_eliminar[@]}"; do
            echo "[rotación] Eliminando backup viejo: $(basename "$archivo")"
            rm -f "$archivo"
        done
    fi
}

# --- Demo ---
echo "=== Demo de backup ==="
mkdir -p /tmp/datos_demo
echo "archivo 1" > /tmp/datos_demo/file1.txt
echo "archivo 2" > /tmp/datos_demo/file2.txt

crear_backup "/tmp/datos_demo" "datos"
crear_backup "/tmp/datos_demo" "datos"
crear_backup "/tmp/datos_demo" "datos"

echo ""
echo "Backups disponibles:"
ls -lh "$BACKUP_DIR" 2>/dev/null | grep -v "^total" | awk '{print "  "$NF, $5}'
echo ""

rotar_backups "datos"

# Limpieza
rm -rf "$BACKUP_DIR" /tmp/datos_demo
echo "[limpieza] Archivos de demo eliminados."
echo ""

# -----------------------------------------------------------------------------
# RSYNC — sincronización incremental
# -----------------------------------------------------------------------------
echo "=== rsync ==="
cat << 'EOF'
rsync es más eficiente que cp/tar para backups incrementales:
solo copia lo que cambió.

Uso básico:
  rsync -av origen/ destino/

Flags esenciales:
  -a  archive (preserva permisos, timestamps, symlinks, recursivo)
  -v  verbose
  -z  comprimir en tránsito (útil para red)
  -n  dry-run (simula sin copiar)
  --delete          elimina en destino lo que no está en origen
  --exclude=patron  excluir archivos
  --progress        mostrar progreso

Backup a servidor remoto:
  rsync -avz /home/anghelo/ usuario@servidor:/backups/anghelo/

Backup local con exclusiones:
  rsync -av --exclude='.git' --exclude='node_modules' \
    /proyectos/ /backups/proyectos/
EOF
