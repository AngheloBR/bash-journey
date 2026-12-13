#!/usr/bin/env bash
# Juego de lectura. Los intentos solo viven en esta sesión.
set -u
pregunta() {
    local mensaje=$1 clave=$2 pista=$3 motivo=$4 opcion
    while true; do
        printf '\n%s\nEscribe a, b, p para una pista o q para salir > ' "$mensaje"
        IFS= read -r opcion || exit 0
        case ${opcion,,} in
            q) echo 'Puedes retomar el juego con bash lab/turno.sh'; exit 0 ;;
            p) printf '%s\n' "$pista" ;;
            a|b)
                if [[ ${opcion,,} == "$clave" ]]; then
                    printf '¡Eso es! %s\n' "$motivo"
                    return
                fi
                printf 'Mira esta pista y vuelve a probar. %s\n' "$pista"
                ;;
            *) printf 'Elige una sola letra. Puedes pedir todas las pistas que quieras.\n' ;;
        esac
    done
}
printf '\nLuna Azul · Te toca el turno\nCada línea nueva sustituye la tarjeta anterior del mismo equipo.\n'
printf '\n08:00  luna:FALLO\n08:01  sol:OK\n08:02  luna:OK\n'
pregunta '1/3 · ¿A quién revisarías ahora? a) A Luna  b) A nadie' b \
    'Lee el último mensaje de cada nombre, de abajo hacia arriba.' \
    'Luna avisó de que volvió a funcionar y Sol ya estaba bien.'
printf '\n08:03  sol:FALLO\n08:04  sol:FALLO\n'
pregunta '2/3 · ¿Cuántos equipos tienen un fallo vigente? a) Uno  b) Dos' a \
    'Las dos tarjetas nuevas llevan el mismo nombre.' \
    'Sol repitió el aviso. Con una visita basta.'
printf '\n08:05  sol:QUIZÁ\n'
pregunta '3/3 · ¿Qué haces con QUIZÁ? a) Marco OK  b) Conservo el último estado válido' b \
    'Nuestro acuerdo solo acepta OK o FALLO.' \
    'Esa ficha se descarta. El último aviso válido de Sol sigue siendo FALLO.'
printf '\n¡Turno resuelto! Ahora enséñale a Bash a tomar esas decisiones en clases/09.md.\n'
