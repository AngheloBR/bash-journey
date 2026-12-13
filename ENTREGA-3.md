# La cápsula de Luna Azul

[Mapa](README.md) · [Clase 17](clases/17.md) · [Proyecto 24](clases/24.md)

## Juega en el celular

Es viernes. La nota de hoy dice **viernes** y necesitas recuperar la del jueves. La compañera del turno anterior te dejó dos archivos del mismo tamaño.

**1. ¿Extraerías la nota del jueves encima del archivo de hoy?**

<details><summary>Una pista</summary>

En diez minutos quizá necesites consultar los dos días.

</details>

<details><summary>Ver qué hizo Ana</summary>

Eligió un nombre nuevo para la recuperación. Así puede comparar las dos versiones sin tener que recuperar el viernes después. ¡Una emergencia por turno es suficiente!

</details>

**2. La referencia original dice `jueves`. La copia A dice `jueves` y la B dice `Jueves`. ¿Cuál tiene los mismos bytes si ambas terminan en un salto de línea?**

<details><summary>Comprobar mi respuesta</summary>

La A. La mayúscula de la B cambia un byte. Si tienes ambos archivos, cmp puede comprobar la igualdad. Una huella original conservada aparte también ayuda si ya no tienes el archivo anterior.

</details>

**3. ¿Qué hora representa `5 8 * * *`?**

<details><summary>Ver el reloj</summary>

Las 08:05 de cada día en la hora del planificador. Si respondiste las 05:08, acabas de regalarte un despertador demasiado madrugador.

</details>

Con una terminal, juega con archivos reales de prueba mediante `bash lab/capsula.sh`. Tu respuesta puede ser una letra. Usa `p` para pedir ayuda o `q` para volver después.

## Ensaya el turno sin esperar a mañana

Desde la raíz del curso, ejecuta una de estas dos órdenes. La primera usa tus programas. La segunda usa los ejemplos incluidos.

```bash
bash lab/ensayar.sh
bash lab/ensayar.sh --referencia
```

El [ensayo](lab/ensayar.sh) crea una carpeta temporal llamada Casa de Luna y la usa como HOME del proceso hijo. Copia dos notas, tu proyecto y [el lanzador](lab/journey-diario.sh). Después cambia de directorio y ejecuta el lanzador dos veces con pocas variables de entorno.

### Lee el resultado

| Señal | ¿Qué comprueba? |
|---|---|
| Verificada | El proyecto afirma que publicó el paquete del día. |
| Ya existe | La segunda ejecución encontró el nombre ocupado. |
| Dos marcas de comprobación | El ensayo volvió a extraer las dos notas y las comparó con las originales. |

Al salir se elimina únicamente el laboratorio temporal. El ensayo ejecuta tu propio código con tus permisos. Revísalo primero. No instala tareas ni comprueba que el servicio cron esté funcionando. Tampoco espera hasta las ocho. La separación entre horario y ejecución te deja probar el trabajo cuantas veces quieras.

## Mi entrega

- [ ] Con mis scripts, `bash lab/probar.sh --ruta3` supera las pruebas de los ocho retos.
- [ ] Puedo explicar por qué el calendario empieza por 5 y no por 8.
- [ ] Confirmé que el segundo intento mantiene la primera copia.
- [ ] Recuperé una nota sin tocar la actual y detecté una modificación.
- [ ] Sé explicar qué ocurriría si desapareciera la máquina que guarda estas copias.

**Pregunta final.** ¿Dónde guardarías otra copia para poder recuperarla incluso después de perder el disco? Describe también cuándo harías tu próxima prueba de restauración.

[Volver al mapa](README.md)

[Continuar con la guardia de Luna Azul →](clases/25.md)
