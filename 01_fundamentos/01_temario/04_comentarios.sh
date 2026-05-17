#!/usr/bin/env bash
# =============================================================================
# 04_comentarios.sh
# Comentarios en Bash
# =============================================================================

# -----------------------------------------------------------------------------
# COMENTARIO DE UNA LÍNEA
# -----------------------------------------------------------------------------
# Cualquier línea que empiece con # es un comentario.
# Bash la ignora completamente al ejecutar.

echo "Esto se ejecuta"
# echo "Esto NO se ejecuta"

# También puedes comentar al final de una línea de código:
echo "Hola" # esto es un comentario inline

# -----------------------------------------------------------------------------
# BASH NO TIENE COMENTARIOS MULTILÍNEA NATIVOS
# -----------------------------------------------------------------------------
# A diferencia de Python (""") o C (/* */), bash no tiene sintaxis oficial
# para comentarios de múltiples líneas.

# La solución más común es simplemente comentar línea por línea:
# Esta es
# una explicación
# de varias líneas

# TRUCO — usando : y heredoc (no recomendado pero existe):
: '
Esto es un bloque de texto
que bash no ejecuta.
Se usa : (comando nulo) con una cadena.
Funciona pero puede causar confusión.
No es un comentario real, es una cadena ignorada.
'

echo "Después del bloque"

# -----------------------------------------------------------------------------
# BUENAS PRÁCTICAS
# -----------------------------------------------------------------------------
# 1. Comenta el PROPÓSITO, no lo obvio.
#    Malo:  i=0  # asigna 0 a i
#    Bueno: i=0  # índice inicial del bucle de reintentos

# 2. El header del script siempre debe tener:
#    - Nombre del archivo
#    - Descripción breve
#    - Autor (opcional)
#    - Fecha o versión (opcional)

# 3. Separa secciones con líneas de comentario:
#    # --- CONFIGURACIÓN ---
#    # --- FUNCIONES ---
#    # --- MAIN ---
