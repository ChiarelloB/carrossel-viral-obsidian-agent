# Como configurar a rotina diária

Na primeira conversa, antes do horário, o agente deve perguntar:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

Depois deve perguntar:

```text
Que horas você quer que eu rode isso todo dia? Responda em formato 24h, por exemplo 08:30 ou 18:00.
```

Depois que modo e horário forem definidos, rode na raiz do vault.

## Windows

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian separado -Time "08:30" -Agent codex
```

Para usar Claude Code:

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian separado -Time "08:30" -Agent claude
```

Para adicionar dentro do vault atual:

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian atual -Time "08:30" -Agent codex
```

A configuração cria uma Tarefa Agendada do Windows chamada:

`ObsidianCarrosselViralDiario`

## Mac

Vault separado:

```bash
./scripts/setup-primeira-configuracao.sh --modo separado --time "08:30" --agent codex
```

Claude Code:

```bash
./scripts/setup-primeira-configuracao.sh --modo separado --time "08:30" --agent claude
```

Dentro do vault atual:

```bash
./scripts/setup-primeira-configuracao.sh --modo atual --time "08:30" --agent codex
```

A configuração cria um LaunchAgent do macOS chamado:

`com.brunochiarello.carrosselviral`

## Onde fica a configuração

Depois de configurar, os arquivos aparecem em:

- `rotinas/instalacao-obsidian.json`
- `rotinas/agendamento.json`
- `rotinas/primeira-configuracao.json`

## Como remover

Windows:

```powershell
.\scripts\remover-agendamento-diario.ps1
```

Mac:

```bash
./scripts/remover-agendamento-diario.sh
```
