# ARA 2043 · Laboratorio de Coordinación Multiagente

[English](README.md) · [Português](README.pt-BR.md)

![demo](assets/demo.gif)

<img src="assets/logo.svg" width="96" alt="logo">

**¿Quién toma la tarea? Que decida la red.**

Un agente ARA local-first. Se ejecuta solo en tu máquina, con cero dependencias y sin red externa.

## Qué hace

Asigna tareas entre agentes de software por capacidad, carga actual, fiabilidad y carga de latencia, con alertas para agentes sobrecargados o frágiles.

## Cómo funciona la puntuación

Cada elemento recibe 0–100 como media ponderada de sus cuatro métricas (las invertidas cuentan como `100 − valor`). Bandas: ≥80 excelente, ≥65 bueno, ≥50 atención, por debajo crítico. Toda métrica con valor efectivo bajo 40 se marca.

Capacidad 35%, Carga actual 20% (inv.), Fiabilidad 30%, Carga de latencia 15% (inv.).

## Demo (determinista, sin conexión)

`./bin/ara2043 demo` — fixed fictional data, same output every run:

| Agentes | Capacidad | Carga actual | Fiabilidad | Carga de latencia | Score | Band |
|---|---|---|---|---|---|---|
| Planner-01 | 92 | 38 | 95 | 30 | **83.6** | Excelente |
| Scout-02 | 81 | 57 | 88 | 44 | **71.8** | Bueno |
| Builder-03 | 88 | 74 | 79 | 52 | **66.9** | Bueno |
| Critic-04 | 76 | 33 | 91 | 26 | **78.4** | Bueno |
| Runner-05 | 69 | 86 | 64 | 71 | **50.5** | Atención |
| Archivist-06 | 84 | 45 | 97 | 35 | **79.3** | Bueno |

## Captura de pantalla

![print](assets/print.png)

## Gráfico

![grafico](assets/grafico.svg)

## Cómo ejecutarlo

```sh
./bin/ara2043 demo
./bin/ara2043 allocate exemplo/items.json
./bin/ara2043 grafico assets/grafico.svg
./bin/ara2043 serve          # http://127.0.0.1:20430
./bin/ara2043 --version
```

The web interface is trilingual (EN/PT/ES) with a visible selector; English is
the default and your choice is saved in `localStorage`.

## API

- `GET /api/health` → `{"ok":true,"agente":"ara2043","porta":20430}`
- `GET /api/demo` → scored demo items as JSON
- `POST /api/allocate` with `{"items":[{"name":"…", …metrics 0–100}]}` → scored result

## Pruebas

```sh
make check   # tests (incl. EN/PT/ES i18n) + deterministic chart diff + demo + example
```

## Privacidad

El servidor escucha solo en `127.0.0.1`. Sin cuenta, sin telemetría, sin CDN, sin solicitudes externas: tus entradas nunca salen de esta máquina.

## Límites honestos

Límites honestos: las puntuaciones usan solo los números que proporcionas. Este laboratorio no ejecuta ni envía mensajes a agentes reales y no garantiza una negociación justa u óptima; los agentes de la demo son ficticios.

## Licencia

MIT © 2026 allyxzs — see [LICENSE](LICENSE).
