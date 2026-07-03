# Como instalar no Obsidian do cliente

## Instalação automática

1. Envie a pasta `Obsidian Vault` ou o `.zip` para o cliente.
2. O cliente extrai a pasta.
3. Ele abre Codex ou Claude Code dentro da pasta extraída.
4. Ele escreve: `vamos começar`.
5. O agente pergunta se deve instalar como vault separado ou dentro do vault atual.
6. O agente pergunta o horário diário.
7. Codex ou Claude Code executa `scripts/setup-primeira-configuracao.ps1` no Windows ou `scripts/setup-primeira-configuracao.sh` no Mac.

## Opções de instalação

### Vault separado

Recomendado.

O script registra a pasta `Obsidian Vault` no Obsidian do cliente como um vault independente.

### Dentro do vault atual

O script detecta o vault atual do Obsidian e copia o agente para:

`Agente Carrossel Viral`

Se já existir uma pasta com esse nome, ele cria uma pasta com data no nome para não sobrescrever.

## Comando manual, se precisar

### Windows

Vault separado:

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian separado -Time "08:30" -Agent codex
```

Dentro do vault atual:

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian atual -Time "08:30" -Agent codex
```

### Mac

Vault separado:

```bash
./scripts/setup-primeira-configuracao.sh --modo separado --time "08:30" --agent codex
```

Dentro do vault atual:

```bash
./scripts/setup-primeira-configuracao.sh --modo atual --time "08:30" --agent codex
```

## Depois da instalação

O agente gera primeiro:

`01_slides_h1_corpo.md`

Esse arquivo ja inclui o prompt pronto para GPT Image 2 no final.

Depois, no Codex/ChatGPT, pode perguntar se deve criar os cards visuais com a referência.

No Claude Code, orienta o usuário a mandar o arquivo no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt final.
