# El relevo · ¿A quién le toca una visita?

[Mapa](README.md) · [Clase 16](clases/16.md) · [Cómo probar](lab/README.md)

## Ronda rápida desde el celular

Mira cómo llegan los mensajes de arriba hacia abajo. Las horas te ayudan a leer la historia. Solo la segunda columna contiene las fichas.

| Hora | Mensaje |
|---|---|
| 08:00 | `luna:FALLO` |
| 08:01 | `sol:OK` |
| 08:02 | `luna:OK` |

**¿Todavía necesita ayuda Luna?**

<details><summary>Dame una pista</summary>

Empieza por el final y sube hasta encontrar el nombre luna.

</details>

<details><summary>Ver qué pasó</summary>

Luna se recuperó. Su última tarjeta indica OK. Sol también está bien.

</details>

A las 08:03 llega `sol:FALLO`. Un minuto después llega otro `sol:FALLO`. Y justo antes del desayuno llega `sol:QUIZÁ`.

**¿Cuántas máquinas revisarías y cuántas fichas descartarías?**

<details><summary>Comprobar mi respuesta</summary>

Revisaría una sola máquina, Sol. Descartaría una ficha, QUIZÁ. El último estado válido de Sol sigue siendo FALLO. En total hubo tres mensajes de fallo, incluido el de Luna al principio.

</details>

Desde tu terminal puedes jugar la misma historia con `bash lab/turno.sh`. Si ya leíste la respuesta, inventa un final distinto y pruébalo con tu panel.

## Entrega del proyecto

Copia este bloque desde la carpeta del curso. El último aviso llega sin salto de línea, igual que en el registro de práctica.

```bash
printf 'luna:FALLO\nsol:OK\nluna:OK\nsol:FALLO\nsol:FALLO\nsol:QUIZÁ' | bash mis-retos/16-panel.sh -e FALLO
```

Debe aparecer esta salida.

```text
Equipos: 2
Descartadas: 1
sol:FALLO
```

Para completar la ruta, cambia solo la última ficha por `sol:OK`. Antes de ejecutar, di qué dos cabeceras esperas y si quedará algún nombre debajo.

- [ ] Puedo explicar por qué hay más mensajes de fallo que máquinas afectadas.
- [ ] Distingo una línea inválida de una máquina recuperada.
- [ ] Probé el panel con una entrada vacía y otra sin salto final.
- [ ] Comprobé mis ocho ejercicios con `bash lab/probar.sh --ruta2`.
- [ ] Escribí un ejemplo que no aparece en estas pruebas y expliqué el resultado.

[Volver al mapa del curso](README.md)

[¿Listo para guardar tus notas? Empieza la ruta 3 →](clases/17.md)
