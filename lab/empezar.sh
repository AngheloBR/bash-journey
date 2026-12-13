#!/usr/bin/env bash
# Los nombres se pasan como datos a printf. Nunca se interpretan como órdenes.
set -u
cd -- "$(dirname -- "$0")/.." || exit 1
printf '\nBash Journey · Tu primera etiqueta\n\n'
printf 'Acaba de llegar un servidor al laboratorio. ¿Cómo lo llamamos?\n'
printf 'Escribe un apodo o pulsa Enter para usar Luna Azul > '
IFS= read -r nombre || exit 0
nombre=${nombre:-Luna Azul}
printf '\nServidor: %s\nEstado: listo\n\n' "$nombre"
printf 'Usé esta plantilla. El hueco %%s se rellena con tu texto.\n'
printf '%s\n' "printf 'Servidor: %s\\n' \"\$nombre\""
printf '\n¿Qué cambia si escribimos Equipo en lugar de Servidor?\n'
printf 'a) Cambia la etiqueta.\nb) Se cambia el nombre real de la máquina.\n'
while true; do
    printf 'Elige a, b o q para salir > '
    IFS= read -r opcion || exit 0
    case ${opcion,,} in
        a) printf '¡Eso es! printf solo muestra texto.\n'; break ;;
        b) printf 'El servidor puede dormir tranquilo. printf solo escribe en pantalla. Mira la etiqueta nueva.\n'; break ;;
        q) exit 0 ;;
        *) printf 'Elige una letra y pulsa Enter.\n' ;;
    esac
done
printf 'Equipo: %s\n\n' "$nombre"
reto=mis-retos/01-etiqueta.sh
if [[ -e $reto || -L $reto ]]; then
    echo 'Ya tienes una primera etiqueta. Conservé tu archivo.'
else
    printf '¿Quieres que prepare un archivo con la primera línea del reto? [s/N] '
    IFS= read -r crear || exit 0
    case ${crear,,} in
        s|sí|si)
            mkdir -p mis-retos || exit 1
            (set -C; printf '%s\n' '#!/usr/bin/env bash' "printf 'Servidor: %s\\n' 'Luna Azul'" '# Tu turno. Añade debajo la línea que muestra el estado.' > "$reto") || exit 1
            echo 'Preparé la etiqueta de Luna Azul, el servidor del primer reto.'
            ;;
        *) echo 'Puedes volver cuando quieras con bash lab/empezar.sh'; exit 0 ;;
    esac
fi
printf 'Abre %s en tu editor. La segunda línea debe mostrar Estado: listo.\n' "$reto"
echo 'Guarda y comprueba tu solución con bash lab/probar.sh 1'
