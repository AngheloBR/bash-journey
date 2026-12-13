#!/usr/bin/env bash
# Compara los dos canales y el estado sin ejecutar respuestas como texto.
set -u
cd -- "$(dirname -- "$0")/.." || exit 2
nombres=(vacio 01-etiqueta 02-nombre 03-lectura 04-validar 05-lista 06-contar 07-filtrar 08-parte)
if [[ $# != 1 ]]; then echo 'Usa un número del 1 al 8, --todos o --referencia.'; exit 2; fi
carpeta=mis-retos
case $1 in
    --referencia) carpeta=soluciones; retos=(1 2 3 4 5 6 7 8) ;;
    --todos) retos=(1 2 3 4 5 6 7 8) ;;
    [1-8]) retos=("$1") ;;
    *) echo 'Reto desconocido. Elige del 1 al 8.'; exit 2 ;;
esac
for orden in timeout cmp diff mktemp; do
    command -v "$orden" >/dev/null || { echo "Falta $orden"; exit 2; }
done
tmp=$(mktemp -d) || exit 2
trap 'rm -rf -- "$tmp"' EXIT
total=0
bien=0
faltan=0
caso() {
    local titulo=$1 entrada=$2 salida=$3 error=$4 estado=$5 real
    shift 5
    ((total+=1))
    printf '%s' "$entrada" > "$tmp/entrada"
    printf '%s' "$salida" > "$tmp/normal"
    printf '%s' "$error" > "$tmp/mensaje"
    # Cada ejecución arranca en una carpeta vacía excepto por un archivo señuelo.
    mkdir "$tmp/$total" || exit 2
    touch "$tmp/$total/ejemplo.txt"
    (cd "$tmp/$total" || exit 2
     ulimit -f 1024
     timeout -k 1s 3s bash "$script" "$@") < "$tmp/entrada" > "$tmp/uno" 2> "$tmp/dos"
    real=$?
    if [[ $real == "$estado" ]] && cmp -s "$tmp/normal" "$tmp/uno" && cmp -s "$tmp/mensaje" "$tmp/dos"; then
        ((bien+=1))
        printf '  ✓ %s\n' "$titulo"
    else
        printf '  ✗ %s · estado esperado %d, recibido %d\n' "$titulo" "$estado" "$real"
        if ((real == 124)); then echo 'Tiempo agotado. Revisa si el bucle termina.'; fi
        diff -u --label 'Salida esperada' --label 'Salida recibida' "$tmp/normal" "$tmp/uno" | head -n 18
        diff -u --label 'Error esperado' --label 'Error recibido' "$tmp/mensaje" "$tmp/dos" | head -n 18
    fi
}
for n in "${retos[@]}"; do
    script="$PWD/$carpeta/${nombres[n]}.sh"
    printf '\n%s\n' "${nombres[n]}"
    if [[ ! -f $script ]]; then
        printf 'Crea %s/%s.sh y vuelve a intentarlo.\n' "$carpeta" "${nombres[n]}"
        ((faltan+=1)); continue
    fi
    if ! bash -n "$script"; then ((faltan+=1)); continue; fi
    case $n in
    1)
        caso 'Etiqueta completa y salto final' '' $'Servidor: Luna Azul\nEstado: listo\n' '' 0 ;;
    2)
        caso 'Una palabra' '' $'Servidor: <Sol>\n' '' 0 Sol
        caso 'Dos espacios' '' $'Servidor: <Luna  Azul>\n' '' 0 'Luna  Azul'
        caso 'Porcentaje literal' '' $'Servidor: <100%>\n' '' 0 '100%'
        caso 'Asterisco literal' '' $'Servidor: <*>\n' '' 0 '*'
        caso 'Sin argumento' '' $'Servidor: <>\n' '' 0 ;;
    3)
        caso 'Espacios exteriores' $'  Ana  \n' $'Ficha: [  Ana  ]\n' '' 0
        caso 'Barra invertida' $'A\\B\n' $'Ficha: [A\\B]\n' '' 0
        caso 'Solo la primera' $'uno\ndos\n' $'Ficha: [uno]\n' '' 0
        caso 'Línea vacía' $'\n' $'Ficha: []\n' '' 0 ;;
    4)
        caso 'Nombre válido' '' $'OK: Sol Azul\n' '' 0 'Sol Azul'
        caso 'Un espacio' '' $'OK:  \n' '' 0 ' '
        caso 'Sin dato' '' '' $'Falta un nombre válido\n' 2
        caso 'Nombre vacío' '' '' $'Falta un nombre válido\n' 2 ''
        caso 'Demasiados argumentos' '' '' $'Falta un nombre válido\n' 2 uno dos ;;
    5)
        caso 'Lista vacía' '' '' '' 0
        caso 'Dos equipos' '' $'1. Sol\n2. Luna Azul\n' '' 0 Sol 'Luna Azul'
        caso 'Dato vacío y guion' '' $'1. \n2. -n\n' '' 0 '' -n ;;
    6)
        caso 'Sin bytes' '' $'Registros: 0\n' '' 0
        caso 'Línea vacía' $'\n' $'Registros: 1\n' '' 0
        caso 'Sin último salto' $'uno\ndos' $'Registros: 2\n' '' 0
        caso 'Saltos seguidos' $'a\n\nb\n' $'Registros: 3\n' '' 0 ;;
    7)
        caso 'Sin errores' $'INFO ERROR ayer\n' $'Errores: 0\n' '' 0
        caso 'Orden y repetición' $'ERROR b\nWARN a\nERROR b\nERROR a' $'Errores: 3\nERROR b\nERROR b\nERROR a\n' '' 0
        caso 'Prefijo exacto' $'ERRORX uno\n ERROR dos\nERROR  tres\n' $'Errores: 1\nERROR  tres\n' '' 0 ;;
    8)
        caso 'Ayuda' '' $'Uso: parte < registro\n' '' 0 --ayuda
        caso 'Opción desconocida' '' '' $'Opción no válida\n' 2 --otra
        caso 'Argumento sobrante' '' '' $'Opción no válida\n' 2 --ayuda otra
        caso 'Sin mensajes' '' $'Total: 0\nErrores: 0\nAvisos: 0\n' '' 0
        caso 'Registro incluido' "$(<datos/turno.txt)" $'Total: 4\nErrores: 2\nAvisos: 1\n' '' 0
        caso 'Mezcla de prefijos' $'\nERRORX\nINFO ERROR\nWARN hoy\nERROR fin' $'Total: 5\nErrores: 1\nAvisos: 1\n' '' 0 ;;
    esac
done
if ((total == 0)); then echo "No se ejecutaron pruebas. Revisa los archivos pendientes."; exit 1; fi
printf '\n%d/%d pruebas correctas · %d archivos pendientes\n' "$bien" "$total" "$faltan"
((bien == total && faltan == 0))
