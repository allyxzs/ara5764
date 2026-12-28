# 🧸 ARA 5764 · Curador · Objetos de Memoria

[![CI](https://github.com/allyxzs/ara5764/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5764/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5764/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5764/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5764/)

## Acerca de
Agente local-first y trilingüe para **Objetos de Memoria** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 🧸 Metas de objetos de memoria
- 🧸 Kit de objetos de memoria
- 🧸 Calendario de objetos de memoria
- 🧸 Favoritos de objetos de memoria

## Captura
![ARA 5764 screenshot](docs/screenshot.png)

## Demostración
![ARA 5764 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: guarda los originales y respeta la privacidad y los derechos sobre archivos familiares.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5764.cr` with specs in `spec/ara5764_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
