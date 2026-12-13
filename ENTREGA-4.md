# La guardia de Luna Azul

[Mapa](README.md) · [Volver al semáforo](clases/28.md) · [Proyecto 32](clases/32.md)

Ana te escribe desde el bus. «Me queda 3 % de batería. ¿Qué reviso primero al llegar?». Tienes un mensaje para darle una pista útil.

## Juega desde el celular

En este turno el disco mide espacio **usado** y la RAM mide memoria **disponible**. Elige entre OK, AVISO, ALERTA y PENDIENTE antes de desplegar cada respuesta.

### 1 · Disco 43 % · RAM 18 % · Servicio ACTIVO

<details><summary>¿Aviso a Ana?</summary>

**AVISO.** Queda poca memoria disponible según el acuerdo del aula. Por debajo o justo en 20 % comparamos con la lectura anterior. Si hubieras leído 18 % como memoria usada, habrías llegado a una conclusión distinta.

</details>

### 2 · Disco 43 % · RAM 18 % · Servicio sin respuesta

<details><summary>¿Ya sabemos que se detuvo?</summary>

**PENDIENTE.** El aviso de memoria sigue ahí, pero falta confirmar el estado del servicio. Intenta consultar otra vez y conserva los dos datos que sí obtuviste.

</details>

### 3 · Disco 43 % · RAM 9 % · Servicio sin respuesta

<details><summary>¿Qué mensaje cabe en la batería que queda?</summary>

**ALERTA.** «Ana, queda 9 % de RAM disponible. Revisa la memoria al llegar. Aún no pude confirmar el servicio». Es breve, da una cifra y deja clara la duda.

</details>

## Ensaya en la terminal

Desde la carpeta del curso puedes jugar otras cuatro rondas y reproducir el ejemplo sin configurar un servidor.

```bash
bash lab/guardia.sh
bash soluciones/31-lectura.sh --demo | bash soluciones/32-turno.sh --ficha
```

Deberías ver AVISO. Ahora cambia una sola cifra. Intenta predecir la decisión antes de pulsar Enter.

```bash
printf '%s\n' disco=79 memoria=50 servicio=ACTIVO | bash soluciones/32-turno.sh --ficha
printf 'Código de salida → %d\n' "$?"
```

<details><summary>¿Qué cambió?</summary>

El disco bajó de 82 a 79. Con la misma memoria y el mismo servicio pasamos de AVISO a OK y el código cambia de 1 a 0. Intenta obtener los otros dos códigos cambiando solo la línea de memoria.

</details>

## Tu equipo, tu turno

En Linux, consulta la raíz, la memoria y el servicio de registro de systemd. Es una lectura puntual. Si recibes `?` revisa las clases [25](clases/25.md), [26](clases/26.md) y [27](clases/27.md) para repetir la consulta correspondiente. Los límites del juego son ejemplos para aprender.

```bash
bash soluciones/32-turno.sh --local
```

Cuando termines tus scripts, prueba tu versión con una [ficha conocida](datos/guardia.txt).

```bash
bash lab/probar.sh --ruta4
bash mis-retos/32-turno.sh --ficha < datos/guardia.txt
```

## Cierra tu entrega

- [ ] Puedo mostrar un ejemplo de cada decisión y explicar su código.
- [ ] Mi programa detecta una línea repetida sin imprimir un informe parcial.
- [ ] Sé qué dato volvería a consultar antes de recomendar una intervención.
- [ ] Escribí un mensaje de una frase para Ana con una cifra y una acción.

Si completaste las cuatro rutas, ejecuta `bash lab/probar.sh --todos`. Guarda una ficha inventada y tu informe junto al código. Así quien vea tu proyecto podrá probarlo aunque su equipo sea distinto al tuyo.

[Volver al mapa de Bash Journey 2027](README.md)
