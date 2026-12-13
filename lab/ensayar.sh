#!/usr/bin/env bash
# Prueba el procedimiento en un HOME temporal y con un entorno mínimo.
set -eu
cd -- "$(dirname -- "$0")/.."
case ${1:-} in
    --referencia) carpeta=soluciones ;;
    '') carpeta=mis-retos ;;
    *) echo 'Usa bash lab/ensayar.sh o añade --referencia.' >&2; exit 2 ;;
esac
[[ -f $carpeta/24-respaldo.sh && -f $carpeta/23-horario.sh ]] || {
    echo 'Termina los retos 23 y 24 o prueba bash lab/ensayar.sh --referencia.' >&2
    exit 2
}
raiz=$(mktemp -d)
trap 'rm -rf -- "$raiz"' EXIT
casa="$raiz/Casa de Luna"
mkdir -p "$casa/notas" "$casa/copias"
cp datos/mochila/{turno,equipos}.txt "$casa/notas/"
cp "$carpeta/24-respaldo.sh" "$casa/respaldo.sh"
cp lab/journey-diario.sh "$casa/"
printf 'Calendario de ejemplo · '
bash "$carpeta/23-horario.sh" 08:05
printf 'Simulación inmediata desde otra carpeta. El crontab permanece intacto.\n'
(
    cd "$raiz"
    for vuelta in 1 2; do
        env -i HOME="$casa" PATH=/usr/bin:/bin /usr/bin/bash "$casa/journey-diario.sh"
    done
)
shopt -s nullglob
paquetes=("$casa/copias"/turno-*.tar)
if (( ${#paquetes[@]} != 1 )); then
    echo 'Esperaba una sola copia. Revisa los nombres y si cambió el día durante el ensayo.' >&2
    exit 1
fi
set -o pipefail
for nota in turno.txt equipos.txt; do
    tar -xOf "${paquetes[0]}" "$nota" | cmp - "$casa/notas/$nota"
    printf '✓ %s recuperado sin cambios\n' "$nota"
done
echo 'Dos ejecuciones, una copia comprobada. El ensayo se recoge al salir.'
