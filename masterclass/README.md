# ¿Quién partió el nombre del servidor?

[← Bash Journey](../README.md) · Primera clase · Sin experiencia previa

**Misión.** Construir un pequeño programa que reciba un nombre con espacios y lo devuelva en una sola etiqueta. Si puedes explicar qué sucede al quitar dos comillas, entendiste la parte más importante.

## 01 · Habla con Bash

La terminal es la ventana donde escribes. Bash es el programa que interpreta tus instrucciones. Puedes abrir Bash aunque tu terminal normalmente use Zsh.

Escribe `bash` y pulsa **Enter**. El símbolo que aparece al principio de la línea es una invitación a escribir. No necesitas copiarlo. Ejecuta cada ejemplo en esa misma ventana.

```bash
printf 'Hola, laboratorio\n'
```

Deberías ver **Hola, laboratorio** y el cursor en la línea siguiente. Ahora prueba una plantilla.

```bash
printf 'Servidor: %s\n' 'Luna Azul'
```

Imagina una etiqueta con un hueco. `printf` imprime, `%s` marca el hueco para texto y `\n` indica dónde pasar a la línea siguiente. El texto que llega después de la plantilla rellena ese hueco. Cada dato que entregas al comando se llama **argumento**.

**Predice.** Cambia solo `Luna Azul` por tu nombre. ¿Qué parte del resultado se queda igual?

## 02 · Guarda el nombre

```bash
nombre="Luna Azul"
printf 'Servidor: %s\n' "$nombre"
```

La primera línea guarda texto en una variable llamada `nombre`. Es como una caja con una etiqueta. Al escribir `$nombre`, le pides a Bash el contenido de la caja. La segunda línea debe imprimir `Servidor: Luna Azul`.

| Si escribes | Lo que interpreta Bash |
|---|---|
| `nombre="Luna Azul"` | Guarda el texto. No imprime nada. |
| `nombre = "Luna Azul"` | Intenta ejecutar un comando llamado `nombre` con dos argumentos. |
| `printf '%s\n' '$nombre'` | Las comillas simples conservan el texto literal `$nombre`. |
| `printf '%s\n' "$nombre"` | Las dobles permiten obtener el valor y lo mantienen junto. |

Si te quedas con un indicador `>` después de pulsar Enter, puede faltar una comilla de cierre. Pulsa **Ctrl+C** para cancelar la línea y vuelve a escribirla usando comillas rectas.

## 03 · El experimento de las dos etiquetas

Tapa la animación un momento. ¿Cuántas líneas imprimirá cada orden? Aquí quitamos las comillas a propósito para observar el efecto en una sesión normal de Bash.

```bash
nombre="Luna Azul"
printf '<%s>\n' $nombre
printf '<%s>\n' "$nombre"
```

![Bash separa Luna y Azul al expandir sin comillas y los mantiene juntos con comillas](demo.gif)

<details><summary>Comparar mi resultado línea por línea</summary>

La primera llamada imprime dos líneas.

```text
<Luna>
<Azul>
```

Bash sustituye `$nombre` por su valor. Sin comillas, con la configuración habitual, separa las palabras por el espacio. Llegan dos datos a `printf`, que reutiliza la plantilla para el segundo. Los signos de cada lado nos ayudan a ver los límites.

La segunda llamada imprime una línea.

```text
<Luna Azul>
```

Las comillas dobles mantienen el valor como un argumento. Las comillas que usaste al **guardar** el nombre no se quedan dentro de la caja. Por eso vuelves a usarlas al **leerlo**.

</details>

**Un caso tramposo.** Prueba con `nombre="Sol"`. Ambas llamadas parecen correctas. ¿Por qué una prueba con una sola palabra podría ocultar el fallo? Repite con `nombre="Sol   del   Sur"` y cuenta también los espacios.

## 04 · Crea una ficha de servidor

Abre un archivo nuevo en tu editor de texto. Guárdalo como `ficha.sh` en una carpeta de práctica. Usa otro nombre si ya tienes un archivo con ese nombre. Escribe estas cuatro líneas.

```bash
#!/usr/bin/env bash
printf 'Nombre del servidor: '
IFS= read -r nombre || exit 1
printf 'Servidor: <%s>\n' "$nombre"
```

Abre una terminal en esa carpeta. Puedes usar la opción **Abrir en terminal** del administrador de archivos. Comprueba con `ls` que ves el archivo. Ejecuta una línea a la vez.

```bash
bash -n ficha.sh
bash ficha.sh
```

La primera revisa la sintaxis sin ejecutar el programa. Si muestra un error, revisa las comillas y el número de línea antes de continuar. La segunda arranca el programa. Cuando pida un nombre, escribe **Luna Azul** y pulsa Enter.

| Pieza | Para qué sirve |
|---|---|
| `#!/usr/bin/env bash` | Indica qué intérprete usar al ejecutar el archivo directamente. Aquí lo elegimos al escribir `bash ficha.sh`. |
| `printf` sin `\n` | Deja el cursor junto a la pregunta. |
| `read -r nombre` | Lee una línea y guarda el texto. La opción `-r` conserva las barras invertidas. |
| `IFS=` | Evita que esta lectura recorte espacios al principio y al final. |
| `\|\| exit 1` | Si falla la lectura, termina el script con un código de error. |
| `"$nombre"` | Entrega un dato completo a la plantilla. |

## 05 · Intenta romper tu programa

Vuelve a ejecutar `bash ficha.sh` para cada fila. Escribe los datos sin comillas.

| Entrada | Última parte de la salida |
|---|---|
| `Sol` | `Servidor: <Sol>` |
| `Luna Azul` | `Servidor: <Luna Azul>` |
| Solo Enter | `Servidor: <>` |

**¿Es un error aceptar un nombre vacío?** Depende de la regla del programa. Por ahora queremos observar la entrada tal como llegó. Pulsar Enter entrega una línea vacía. Pulsar Ctrl+D al principio de una línea vacía señala fin de entrada y activa la salida por error.

**Reto extra.** Añade una segunda pregunta sobre la distribución y consigue que la ficha muestre `Luna Azul usa Debian 13`.

<details><summary>Ver una solución y entender el orden</summary>

Conserva las tres primeras líneas del archivo. Sustituye la última por estas tres.

```bash
printf 'Distribución: '
IFS= read -r distro || exit 1
printf '%s usa %s\n' "$nombre" "$distro"
```

La plantilla tiene dos huecos. El primer argumento rellena el primero y el segundo rellena el siguiente. Intercambia las variables para ver por qué el orden importa.

</details>

## Práctica interactiva

Desde la carpeta raíz del repositorio descargado ejecuta `bash masterclass/reto.sh`. Las respuestas son letras. Al terminar explica en voz alta por qué una sola palabra es una prueba insuficiente.

Si abriste Bash al principio, escribe `exit` una vez para regresar a tu intérprete anterior. Para consultar los detalles en Bash usa `help printf` y `help read`.

[Volver al inicio](../README.md)
