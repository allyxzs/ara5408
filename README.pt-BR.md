# 📖 ARA 5408 · Guia · Contação de Histórias

[![CI](https://github.com/allyxzs/ara5408/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5408/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5408/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5408/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5408/)

## Sobre
Agent local-first e trilíngue para **Contação de Histórias** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 📖 Primeiros passos em contação de histórias
- 📖 Rotina de contação de histórias
- 📖 Erros comuns em contação de histórias
- 📖 Revisão de contação de histórias

## Print
![ARA 5408 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5408 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5408.cr` with specs in `spec/ara5408_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
