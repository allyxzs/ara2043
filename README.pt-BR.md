# ARA 2043 · Laboratório de Coordenação Multiagente

[English](README.md) · [Español](README.es.md)

![demo](assets/demo.gif)

<img src="assets/logo.svg" width="96" alt="logo">

**Quem pega a tarefa? A teia decide.**

Um agente ARA local-first. Roda só na sua máquina, com zero dependências e sem rede externa.

## O que faz

Distribua tarefas entre agentes de software por capacidade, carga atual, confiabilidade e carga de latência, com alertas para agentes sobrecarregados ou frágeis.

## Como funciona a pontuação

Cada item recebe 0–100 como média ponderada das quatro métricas (métricas invertidas contam como `100 − valor`). Faixas: ≥80 excelente, ≥65 bom, ≥50 atenção, abaixo disso crítico. Qualquer métrica com valor efetivo abaixo de 40 é sinalizada.

Capacidade 35%, Carga atual 20% (inv.), Confiabilidade 30%, Carga de latência 15% (inv.).

## Demo (determinística, offline)

`./bin/ara2043 demo` — fixed fictional data, same output every run:

| Agentes | Capacidade | Carga atual | Confiabilidade | Carga de latência | Score | Band |
|---|---|---|---|---|---|---|
| Planner-01 | 92 | 38 | 95 | 30 | **83.6** | Excelente |
| Scout-02 | 81 | 57 | 88 | 44 | **71.8** | Bom |
| Builder-03 | 88 | 74 | 79 | 52 | **66.9** | Bom |
| Critic-04 | 76 | 33 | 91 | 26 | **78.4** | Bom |
| Runner-05 | 69 | 86 | 64 | 71 | **50.5** | Atenção |
| Archivist-06 | 84 | 45 | 97 | 35 | **79.3** | Bom |

## Print da interface

![print](assets/print.png)

## Gráfico

![grafico](assets/grafico.svg)

## Como rodar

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

## Testes

```sh
make check   # tests (incl. EN/PT/ES i18n) + deterministic chart diff + demo + example
```

## Privacidade

O servidor escuta só em `127.0.0.1`. Sem conta, sem telemetria, sem CDN, sem requisições externas: suas entradas nunca saem desta máquina.

## Limites honestos

Limites honestos: as pontuações usam só os números que você fornece. Este laboratório não executa nem envia mensagens a agentes reais e não garante negociação justa ou ótima; os agentes da demo são fictícios.

## Licença

MIT © 2026 allyxzs — see [LICENSE](LICENSE).
