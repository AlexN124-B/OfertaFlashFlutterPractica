# S14 · Jueves 3 de diciembre · Práctica «Oferta flash» (PMDM UT4)

> Material de la **sesión 14**. La frutería lanza una **oferta flash**: naranjas a 1,99 €/kg
> durante 30 segundos. Tú haces que la cuenta atrás funcione, que se vea la hora y que la app
> avise cuando no hay red. Todo lo que necesitas está en la **app de demostración** (eg_tiempo).

## Antes de empezar

1. `flutter create eg_oferta`
2. Entra en la carpeta: `flutter pub add connectivity_plus`
3. Sustituye `lib/` y este `README.md` por los del zip.
4. **F5** con Chrome. Debe salir «Frutería La Huerta» con la oferta (la cuenta no baja todavía: es normal).

## Las tareas

Busca los `TODO` con **Ctrl + Mayús + F** → `TODO`. Todos están en `lib/screens/oferta_screen.dart`.
Cada TODO dice paso a paso qué hacer. Haz primero el nivel base.

| Nivel | TODO | Qué tiene que pasar |
|---|---|---|
| Base | 1 · Reloj | Arriba se ve «Ahora: 10:42:07» y avanza cada segundo (StreamBuilder) |
| Base | 2 · Cuenta atrás | Al abrir, «Quedan 30 s» baja de uno en uno hasta 0 (Timer) |
| Base | 3 · Fin de la oferta | A 0: «Oferta terminada» y el botón Reservar desactivado |
| Medio | 4 · ¿Hay red? | Sin red sale una franja roja «Sin conexión» (connectivity_plus) |
| Medio | 5 · Reservar sin red | Sin red, Reservar también está desactivado |
| Avanzado | 6 · Pausa sin red | Sin red la cuenta se para; con red sigue desde donde iba |

## Comprueba (rellénalo)

Para quitar la red en Chrome: **F12 → Network → No throttling → Offline**.

| # | Qué pruebo | Resultado |
|---|---|---|
| 1 | El reloj avanza solo | |
| 2 | La cuenta baja de 1 en 1 (no de 2 en 2) | |
| 3 | «Reiniciar oferta» dos veces seguidas: sigue bajando de 1 en 1 | |
| 4 | A 0: «Oferta terminada» y Reservar en gris | |
| 5 | Offline: franja roja y Reservar en gris | |
| 6 | Online otra vez: la franja desaparece | |
| 7 | (Avanzado) Offline a los 20 s: se para en 20; Online: sigue desde 20 | |

## Entrega en Aula XXI

`UT4_oferta_tunombre.zip` con la carpeta `lib/` y este README con la tabla rellena.
