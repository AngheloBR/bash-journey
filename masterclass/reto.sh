#!/usr/bin/env bash
# Práctica local. Las respuestas se comparan como texto.
score=0
total=0
pregunta() {
    local respuesta intento=1
    ((total+=1))
    printf '\n%d · %s\n  a) %s\n  b) %s\n' "$total" "$1" "$2" "$3"
    while true; do
        printf 'Tu elección [a/b, q para salir] > '
        IFS= read -r respuesta || exit 0
        case ${respuesta,,} in
            q) exit 0 ;;
            a|b)
                if [[ ${respuesta,,} == "$4" ]]; then
                    if ((intento == 1)); then ((score+=1)); fi
                    printf '¡Bien! %s\n' "$6"
                    break
                fi
                intento=2
                printf 'Pista · %s\n' "$5"
                ;;
            *) printf 'Elige a o b.\n' ;;
        esac
    done
}
pregunta '¿Cómo guardas un nombre?' 'nombre = Sol' 'nombre=Sol' b 'Evita espacios alrededor del igual.' 'El nombre y el valor forman una asignación.'
pregunta '¿Qué hueco usa printf para texto?' '%s' '\n' a 'La barra invertida introduce aquí un salto de línea.' 'Cada %s recibe una cadena de texto.'
pregunta '¿Cómo conservas Luna Azul como un argumento?' '$nombre' '"$nombre"' b 'La caja no guarda las comillas originales.' 'Las comillas dobles mantienen las palabras juntas.'
pregunta '¿Qué comprueba bash -n ficha.sh?' 'La sintaxis' 'Que la respuesta sea correcta' a 'No llega a ejecutar la ficha.' 'Para probar el resultado necesitas entradas reales.'
pregunta '¿Qué entrada revela mejor una separación accidental?' 'Sol' 'Sol del Sur' b 'Busca el límite entre dos palabras.' 'Usa pruebas con espacios y también una línea vacía.'
printf "\nAciertos al primer intento: %d/%d. Has resuelto las %d preguntas.\\n" "$score" "$total" "$total"
