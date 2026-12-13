# Bash Journey 2027

**¿Cómo llamarías a tu primer servidor?** Al nuestro le pusimos Luna Azul. Enseguida te vas a encontrar con un problema muy de Bash. A veces cree que son dos servidores. 🙃

## Prueba algo ahora

Si tienes una terminal abierta, copia esta línea, pulsa Enter y cambia Luna Azul por un apodo.

```bash
printf 'Hola, %s 👋\n' 'Luna Azul'
```

¿Apareció tu saludo? Acabas de usar una plantilla. El `%s` marca dónde va el nombre y `\n` hace que el cursor baje a la línea siguiente.

**¿Estás en el celular?** Intenta adivinar qué saldrá aquí. Puedes resolverlo en esta misma página.

```bash
printf '<%s>\n' 'Luna Azul'
```

<details>
<summary>¿Una etiqueta o dos? Toca para descubrirlo</summary>

Sale una sola etiqueta, `<Luna Azul>`. Las comillas mantienen las palabras juntas. Si las quitas en este ejemplo, printf recibe dos nombres y vuelve a usar la plantilla. ¡Ya tienes la pista para la segunda clase!

</details>

## ¿Por dónde quieres seguir?

**[Ruta 4 · La guardia de Luna Azul](clases/25.md)** · [Jugar desde el celular](ENTREGA-4.md) · [Proyecto final](clases/32.md)

**[Ruta 3 · Automatiza tu primera copia](clases/17.md)** · [Ensayar la recuperación](ENTREGA-3.md)

**[Continuar con la segunda ruta →](clases/09.md)** · ¿Cómo es posible que haya tres fallos en el registro y solo una máquina en problemas?

- **[Es mi primera vez en una terminal](PREPARAR.md)** · Descarga el curso y crea tu primera etiqueta paso a paso.
- **[Quiero leer desde el celular](clases/01.md)** · En cada clase hay una pregunta que puedes resolver sin instalar nada.
- **[Ya tengo mi copia](lab/README.md)** · Escribe `bash lab/empezar.sh` para probar la bienvenida interactiva.
- **[Quiero volver al proyecto](clases/08.md)** · Convierte los mensajes de un servidor en un informe.

No necesitas terminar todo hoy. Con una clase y un ejemplo propio ya tienes algo que probar mañana.

![Del primer mensaje de un servidor al informe final](arte/00.svg)

## Primera ruta · De una etiqueta a un informe

Aprende desde cero en español con Bash 5 en Debian, Ubuntu o Fedora. Funciona sin conexión una vez descargado. No requiere permisos de administrador. Si normalmente usas Zsh, inicia Bash para los ejemplos.

| Clase | Lo que podrás hacer |
|---|---|
| [01 · La terminal que te contesta](clases/01.md) | Imprime una etiqueta de dos líneas. |
| [02 · Un nombre que viaja entero](clases/02.md) | Recibe un argumento y conserva todos sus caracteres. |
| [03 · Lee sin perder espacios](clases/03.md) | Lee lo que alguien escribió, incluidos los espacios. |
| [04 · Decide y explica el fallo](clases/04.md) | Distingue un nombre válido de un dato ausente. |
| [05 · Una vuelta por cada servidor](clases/05.md) | Procesa tantos nombres como recibas. |
| [06 · Un archivo que termina sin Enter](clases/06.md) | Cuenta registros completos e incompletos. |
| [07 · Separa mensajes con una función](clases/07.md) | Guarda los errores en orden. |
| [08 · Proyecto · El parte del turno](clases/08.md) | Resume los errores y avisos del turno. |

## Ruta 2

**[Jugar una ronda en el celular](ENTREGA-2.md)** · En la terminal usa `bash lab/turno.sh`. Puedes pedir pistas con la letra `p` tantas veces como quieras.

Si ya tenías una copia local de esta rama en Git, actualízala desde su carpeta con `git pull --ff-only`. Si la descargaste en ZIP, extrae la versión nueva en otra carpeta y copia tus ejercicios de mis-retos. Conserva la carpeta anterior hasta comprobar que todo funciona.

### El último aviso de Luna Azul

[Consulta los avisos de práctica](datos/avisos.txt). Si un equipo falla dos veces y después se recupera, ¿cuántas veces aparece en tu lista de pendientes?

| Clase | Lo que podrás hacer |
|---|---|
| [09 · La pegatina partida](clases/09.md) | Separar un nombre de su estado. |
| [10 · Un apodo, muchas mayúsculas](clases/10.md) | Usar una función sin cambiar el nombre original. |
| [11 · El portero de los mensajes](clases/11.md) | Reconocer un aviso completo con una expresión regular. |
| [12 · La pizarra que recuerda](clases/12.md) | Conservar el último estado de cada equipo. |
| [13 · La carpeta con un espacio](clases/13.md) | Leer un archivo por su ruta y reconocer un fallo de apertura. |
| [14 · El contador que volvió a cero](clases/14.md) | Depurar un bucle y distinguir «sin fallos» de «sin datos». |
| [15 · Un botón para cada tarea](clases/15.md) | Leer opciones con getopts y dar ayuda útil. |
| [16 · Proyecto · El último aviso](clases/16.md) | Construir un panel de estado para el relevo. |

**[Probar la ruta completa](lab/README.md)** · [Entrega del panel](ENTREGA-2.md)

## Ruta 3

### La cápsula del turno

¿Qué pasa si el respaldo de medianoche se ejecuta dos veces? Aprende a dejar intacta la primera copia, verificar las notas y ensayar el horario sin cambiar el calendario de tu equipo.

**[Empezar con la mochila](clases/17.md)** · [Jugar en el celular](ENTREGA-3.md) · [Probar en la terminal](lab/README.md)

| Clase | Lo que podrás hacer |
|---|---|
| [17 · Una mochila para Luna](clases/17.md) | Elegir archivos sin perder los nombres con espacios. |
| [18 · El día que febrero dijo basta](clases/18.md) | Validar una fecha y convertirla en un nombre ordenable. |
| [19 · Una mesa que se recoge sola](clases/19.md) | Crear un borrador temporal y retirarlo al terminar. |
| [20 · Empaca sin pisar otra copia](clases/20.md) | Agrupar dos archivos en un tar y respetar una copia anterior. |
| [21 · El archivo que cambió de incógnito](clases/21.md) | Comparar una copia con una huella conocida. |
| [22 · Vuelve al turno de ayer](clases/22.md) | Restaurar una nota sin tocar la que se usa hoy. |
| [23 · Un despertador para Bash](clases/23.md) | Convertir una hora en una propuesta de cron. |
| [24 · Proyecto · La cápsula del turno](clases/24.md) | Crear, recuperar y verificar una copia diaria. |

Si vienes del turno anterior, comprueba que tienes la carpeta `datos/mochila`. Con Git puedes actualizar una copia de esta rama mediante `git pull --ff-only`. Si usaste ZIP, descarga la edición nueva en otra carpeta y conserva tus ejercicios.

## Ruta 4

### La guardia de Luna Azul

Ana recibe el turno. ¿Le dirías que el servidor está caído si lo único que sabes es que tu consulta tardó demasiado? Aprende a distinguir una alerta de una lectura incompleta.

[Minijuego y entrega](ENTREGA-4.md) · `bash lab/guardia.sh` · `bash lab/probar.sh --ruta4`

| Clase | Qué vas a conseguir |
|---|---|
| [25 · ¿Dónde se fue el espacio?](clases/25.md) | Extraer el porcentaje ocupado de una consulta de disco. |
| [26 · La RAM y el cajón de los calcetines](clases/26.md) | Calcular cuánta memoria está disponible. |
| [27 · ¿Está dormido o no contesta?](clases/27.md) | Distinguir un estado de servicio de una consulta incompleta. |
| [28 · El semáforo del turno](clases/28.md) | Combinar señales sin ocultar una alerta. |
| [29 · El reloj de arena](clases/29.md) | Poner un límite a una consulta e interpretar su salida. |
| [30 · El sobre con tres notas](clases/30.md) | Validar una ficha antes de usar sus datos. |
| [31 · Tres visitas y una libreta](clases/31.md) | Reunir mediciones locales o repetir una muestra. |
| [32 · Proyecto · La guardia de Luna Azul](clases/32.md) | Entregar un informe con una decisión y un siguiente paso. |

## Cómo practicar

1. Predice qué va a imprimir el ejemplo antes de ejecutarlo.
2. Escribe el reto en tu carpeta personal de ejercicios. Las pruebas nunca sustituyen tu archivo.
3. Corrige un fallo por vez y guarda un ejemplo que antes fallaba.
4. Al terminar, compara tu solución y explica por qué funciona.

El proyecto incluye un [registro de ejemplo](datos/turno.txt) con cuatro mensajes. El último termina sin salto de línea. ¿Será capaz tu script de contar los cuatro?

## Mapa de la edición 2027

| Ruta | Proyecto | Estado |
|---|---|---|
| 1 · Fundamentos | Parte del turno | Publicada |
| 2 · Texto y datos | Panel de últimos avisos | Publicada |
| 3 · Automatización | Copias y tareas programadas | Publicada |
| 4 · Herramientas de administración | Informe de guardia en Linux | Publicada |

**[Guía de entrega](ENTREGA.md)** · [Manual de GNU Bash](https://www.gnu.org/software/bash/manual/bash.html) · [Licencia MIT](LICENSE) · [AngheloBR](https://github.com/AngheloBR)
