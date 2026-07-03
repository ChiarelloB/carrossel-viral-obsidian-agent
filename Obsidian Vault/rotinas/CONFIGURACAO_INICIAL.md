# Configuração inicial

Na primeira conversa, antes de gerar a rotina automática, o agente deve perguntar:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

Depois deve perguntar:

```text
Que horas você quer que eu rode isso todo dia? Responda em formato 24h, por exemplo 08:30 ou 18:00.
```

## Windows - comando para vault separado

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian separado -Time "HH:mm" -Agent codex
```

## Windows - comando para adicionar ao vault atual

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian atual -Time "HH:mm" -Agent codex
```

Se a rotina for pelo Claude Code:

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian separado -Time "HH:mm" -Agent claude
```

## Mac - comando para vault separado

```bash
./scripts/setup-primeira-configuracao.sh --modo separado --time "HH:mm" --agent codex
```

## Mac - comando para adicionar ao vault atual

```bash
./scripts/setup-primeira-configuracao.sh --modo atual --time "HH:mm" --agent codex
```

Se a rotina for pelo Claude Code:

```bash
./scripts/setup-primeira-configuracao.sh --modo separado --time "HH:mm" --agent claude
```

## O que o script faz

- No modo `separado`, registra esta pasta como um vault independente no Obsidian do computador.
- No modo `atual`, copia o agente para uma pasta `Agente Carrossel Viral` dentro do vault atual detectado pelo Obsidian.
- Cria a tarefa diária do Windows ou o LaunchAgent do macOS.
- Salva `rotinas/instalacao-obsidian.json`.
- Salva `rotinas/agendamento.json`.
- Salva `rotinas/primeira-configuracao.json`.

## Estado atual

Pendente. A primeira configuração ainda não foi executada neste pacote.
