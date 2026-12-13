#!/usr/bin/env bash
set -eu
mesa=$(mktemp -d)
trap 'rm -rf -- "$mesa"' EXIT
cd "$mesa"
pregunta() {
    local intento
    while true; do
        printf '\n%s\nElige a, b, p para pista o q para salir > ' "$1"
        IFS= read -r intento || exit 0
        case ${intento,,} in
            q) echo 'Turno en pausa. Puedes volver a jugar en cualquier momento.'; exit 0 ;;
            p) printf '%s\n' "$3" ;;
            a|b) if [[ ${intento,,} == "$2" ]]; then
                     printf '¡Bien visto! %s\n' "$4"
                     return
                 fi
                 printf 'Prueba otra vez. %s\n' "$3" ;;
            *) echo 'Una letra basta. Puedes pedir una pista cada vez que quieras.' ;;
        esac
    done
}
printf '\nLa cápsula de Luna Azul · Una práctica con archivos de juguete\n'
printf 'jueves\n' > turno.txt
tar -cf ayer.tar turno.txt
printf 'viernes\n' > turno.txt
pregunta '1/3 · ¿Dónde recuperamos el jueves? a) Encima de turno.txt  b) En otra nota' b 'La nota del viernes todavía nos hace falta.' 'Guardemos los dos días.'
tar -xOf ayer.tar turno.txt > recuperado.txt
printf 'Original de hoy: '; cat turno.txt
printf 'Versión recuperada: '; cat recuperado.txt
printf 'jueves\n' > referencia
cp recuperado.txt A
printf 'Jueves\n' > B
printf '\nLa referencia decía jueves en minúscula. Mira las dos candidatas.\n'
printf 'A · '; cat A
printf 'B · '; cat B
pregunta '2/3 · ¿Qué copia coincide exactamente? a) A  b) B' a 'Fíjate en la primera letra.' 'El tamaño por sí solo no nos lo decía.'
cmp referencia A
printf 'Bytes de A y B · '; wc -c < A; wc -c < B
printf 'Huellas reales de las dos notas\n'
sha256sum A B
pregunta '3/3 · ¿Qué línea representa las 08:05? a) 8 5 * * *  b) 5 8 * * *' b 'En cron el minuto llega primero.' 'La propuesta es 5 8 * * *.'
echo '¡Turno resuelto! No se ha instalado ninguna tarea. Continúa en ENTREGA-3.md.'
