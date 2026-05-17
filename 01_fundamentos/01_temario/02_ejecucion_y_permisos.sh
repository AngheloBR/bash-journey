#!/usr/bin/env bash
# =============================================================================
# 02_ejecucion_y_permisos.sh
# Cómo ejecutar un script y qué son los permisos
# =============================================================================

# Para ejecutar un script bash tienes 3 formas:

# FORMA 1 — llamando al intérprete directamente:
#   bash script.sh
#   No necesita permisos de ejecución.
#   El shebang es ignorado porque ya le estás diciendo qué intérprete usar.

# FORMA 2 — como ejecutable (requiere permiso +x):
#   ./script.sh
#   El sistema lee el shebang y usa ese intérprete.
#   Primero debes darle permiso de ejecución:
#     chmod +x script.sh

# FORMA 3 — con source (o el punto):
#   source script.sh
#   . script.sh
#   Ejecuta el script en el MISMO shell actual, no en un subshell.
#   Los cambios de variables y cd afectan tu sesión actual.
#   Útil para cargar configuraciones (.bashrc, .zshrc, etc.)

# -----------------------------------------------------------------------------
# PERMISOS EN LINUX
# -----------------------------------------------------------------------------
# Cada archivo tiene 3 tipos de permisos: r (read) w (write) x (execute)
# Y 3 grupos: owner (dueño), group (grupo), others (otros)
#
# Ejemplo de salida de ls -l:
#   -rwxr-xr--  1 anghelo users  512 may 17 10:00 script.sh
#    ^^^                   ← owner: rwx  (puede leer, escribir, ejecutar)
#       ^^^                ← group: r-x  (puede leer y ejecutar)
#          ^^^             ← others: r-- (solo puede leer)
#
# chmod +x script.sh       → agrega ejecución para todos
# chmod 755 script.sh      → rwxr-xr-x  (lo más común para scripts)
# chmod 700 script.sh      → rwx------  (solo el dueño puede hacer todo)

echo "Ruta de este script: $0"
echo "Corriendo como usuario: $(whoami)"
echo ""
echo "Permisos de este archivo:"
ls -l "$0"
