# Carrossel Viral Obsidian Agent

Criador: **Bruno Chiarello**

Agente para Obsidian + Codex/Claude Code que gera roteiros de carrossel em duas fases:

1. Primeiro gera somente `01_slides_h1_corpo.md`, com 10 slides, H1 e corpo.
2. Depois, no Codex/ChatGPT, pergunta se deve criar os 10 cards visuais usando imagem de referência.
3. No Claude Code, orienta o usuário a enviar o roteiro no ChatGPT e criar com GPT Image 2.

## Instalação por comando

Depois que este repositório estiver publicado no GitHub, o cliente instala com:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install.ps1 | iex"
```

## Instalação com variáveis

Vault separado, rotina às 08:30, usando Codex:

```powershell
$env:BC_OBSIDIAN_MODE='separado'; $env:BC_DAILY_TIME='08:30'; $env:BC_AGENT='codex'; powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install.ps1 | iex"
```

Adicionar ao vault atual, rotina às 18:00, usando Claude Code:

```powershell
$env:BC_OBSIDIAN_MODE='atual'; $env:BC_DAILY_TIME='18:00'; $env:BC_AGENT='claude'; powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install.ps1 | iex"
```

## O instalador faz

- Baixa o pacote do GitHub.
- Instala em `%LOCALAPPDATA%\BrunoChiarello\CarrosselViralObsidianAgent`.
- Pergunta se deve registrar como vault separado ou adicionar ao vault atual.
- Cria a rotina diária no Windows.
- Mantém a primeira experiência sem pedir imagem antes do roteiro.

## Publicação

Se o GitHub CLI estiver instalado e autenticado:

```powershell
.\publish-github.ps1
```

O repositório sugerido é:

`ChiarelloB/carrossel-viral-obsidian-agent`
