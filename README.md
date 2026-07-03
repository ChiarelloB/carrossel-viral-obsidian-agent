# Carrossel Viral Obsidian Agent

Criador: **Bruno Chiarello**

Agente para Obsidian + Codex/Claude Code que gera roteiros de carrossel para:

- FG Vistos
- Herdus Timepieces
- Atlas Migration

## O que ele entrega

1. Gera `01_slides_h1_corpo.md` com exatamente 10 slides.
2. Cada slide tem H1 e corpo.
3. No final do mesmo arquivo, inclui um prompt pronto para GPT Image 2.
4. O usuario copia esse prompt, cola no ChatGPT/GPT Image 2 e anexa a imagem de referencia.
5. A primeira etapa nunca pede imagem antes do roteiro.

## Instalacao no Windows

Abra o PowerShell e rode:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install-v3.ps1 | iex"
```

## Instalacao no MacBook

Abra o Terminal e rode:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install-mac.sh)"
```

## Instalacao com variaveis

Windows, vault separado, rotina as 08:30, usando Codex:

```powershell
$env:BC_OBSIDIAN_MODE='separado'; $env:BC_DAILY_TIME='08:30'; $env:BC_AGENT='codex'; powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install-v3.ps1 | iex"
```

Mac, vault separado, rotina as 08:30, usando Codex:

```bash
BC_OBSIDIAN_MODE=separado BC_DAILY_TIME=08:30 BC_AGENT=codex /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ChiarelloB/carrossel-viral-obsidian-agent/main/install-mac.sh)"
```

## O instalador faz

- Baixa o pacote do GitHub.
- Pergunta se deve criar um vault separado ou adicionar ao vault atual.
- Pergunta o horario da rotina diaria.
- Configura a rotina diaria no Windows Task Scheduler ou no macOS LaunchAgents.
- Mantem o uso simples: o cliente escreve `vamos começar`, envia Instagram + conteudo e recebe o arquivo pronto.

## Publicacao

Se o GitHub CLI estiver instalado e autenticado:

```powershell
.\publish-github.ps1
```

Repositorio:

`ChiarelloB/carrossel-viral-obsidian-agent`
