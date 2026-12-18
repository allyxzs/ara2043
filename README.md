# ARA 2043 · Multi-Agent Coordination Lab

[Português](README.pt-BR.md) · [Español](README.es.md)

![demo](assets/demo.gif)

<img src="assets/logo.svg" width="96" alt="logo">

**Who takes the task? Let the web decide.**

A local-first ARA agent. It runs only on your machine, with zero dependencies and no external network.

## What it does

Allocate tasks across software agents by capability, current load, reliability and latency load, with flags for overloaded or fragile agents.

## How scoring works

Each item is scored 0–100 as a weighted mean of its four metrics (inverted metrics count as `100 − value`). Bands: ≥80 excellent, ≥65 good, ≥50 watch, below that critical. Any metric whose effective value is under 40 is flagged.

Capability 35%, Current load 20% (inv.), Reliability 30%, Latency load 15% (inv.).

## Demo (deterministic, offline)

`./bin/ara2043 demo` — fixed fictional data, same output every run:

| Agents | Capability | Current load | Reliability | Latency load | Score | Band |
|---|---|---|---|---|---|---|
| Planner-01 | 92 | 38 | 95 | 30 | **83.6** | Excellent |
| Scout-02 | 81 | 57 | 88 | 44 | **71.8** | Good |
| Builder-03 | 88 | 74 | 79 | 52 | **66.9** | Good |
| Critic-04 | 76 | 33 | 91 | 26 | **78.4** | Good |
| Runner-05 | 69 | 86 | 64 | 71 | **50.5** | Watch |
| Archivist-06 | 84 | 45 | 97 | 35 | **79.3** | Good |

## Screenshot

![print](assets/print.png)

## Chart

![grafico](assets/grafico.svg)

## Run it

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

## Tests

```sh
make check   # tests (incl. EN/PT/ES i18n) + deterministic chart diff + demo + example
```

## Privacy

The server binds only to `127.0.0.1`. No account, no telemetry, no CDN, no external requests: your inputs never leave this machine.

## Honest limits

Honest limits: allocation scores use only the numbers you provide. This lab does not run or message real agents and cannot guarantee fair or optimal negotiation; demo agents are fictional.

## License

MIT © 2026 allyxzs — see [LICENSE](LICENSE).
