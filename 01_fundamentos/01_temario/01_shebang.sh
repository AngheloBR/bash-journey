#!/usr/bin/env bash
# =============================================================================
# 01_shebang.sh
# ¿Qué es el shebang y por qué importa?
# =============================================================================

# El shebang es la primera línea de cualquier script.
# Le dice al sistema operativo QUÉ intérprete debe usar para ejecutar el archivo.

# Formato:
#   #!/ruta/al/interprete

# Las dos opciones más comunes para bash:

# OPCIÓN 1 — ruta absoluta directa:
#   #!/bin/bash
#   Funciona en la mayoría de sistemas Linux.
#   Problema: en algunos sistemas bash está en /usr/local/bin/bash (ej. macOS con brew).

# OPCIÓN 2 — usando env (recomendada):
#   #!/usr/bin/env bash
#   env busca bash en el PATH del sistema.
#   Más portable entre distros y sistemas operativos.

# ¿Qué pasa si no pones shebang?
# El sistema usará el shell por defecto del usuario (puede ser sh, dash, zsh, etc.)
# Eso puede causar comportamientos inesperados si tu script usa sintaxis de bash.

# REGLA: siempre pon shebang. Siempre.

echo "Este script tiene shebang. El intérprete sabe qué hacer."
echo "Intérprete en uso: $BASH"
echo "Versión de bash:   $BASH_VERSION"
