# Lab 2 - Conway's Game of Life

Laboratorio de graficas en Zig. El programa usa un framebuffer pequeno y lo escala en una ventana para ver mejor la simulacion en tiempo real.

## Como correrlo

```powershell
zig build run
```

## Demo

![Game of Life demo](demo.gif)

El GIF se puede volver a crear con:

```powershell
python tools/make_demo_gif.py
```

## Detalles

- `point` pinta una celda en el framebuffer.
- `getColor` lee el color actual de una celda.
- Cada frame aplica las reglas de Conway.
- Las orillas usan wrap-around, asi los patrones pueden entrar por el lado contrario.
- El patron inicial mezcla organismos clasicos: gliders, LWSS, bloques, beehives, toads, blinkers, beacon, pulsar y penta-decathlon.
