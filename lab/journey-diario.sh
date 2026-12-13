#!/usr/bin/env bash
# Lanzador del entorno de ensayo. El laboratorio lo copia a un HOME de práctica.
set -eu
export PATH=/usr/bin:/bin
exec /usr/bin/bash "${HOME:?}/respaldo.sh" "$HOME/notas" "$HOME/copias"
