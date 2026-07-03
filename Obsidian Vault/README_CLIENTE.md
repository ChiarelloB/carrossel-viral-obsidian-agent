# README para entrega do vault

Este pacote contém um agente de roteiro de carrosséis para Obsidian, Codex e Claude Code.

Ele gera roteiros com 10 slides, cada slide com H1 e corpo, seguindo a estratégia e as restrições de cada empresa. No final do mesmo arquivo, ele já anexa um prompt pronto para GPT Image 2.

Ele também guarda memória de aprovação, reprovação e ajustes para melhorar as próximas entregas com o tempo.

## Primeira configuração

O cliente só precisa extrair a pasta, abrir Codex ou Claude Code dentro dela e dizer:

```text
vamos começar
```

Na primeira execução, o agente pergunta:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

Depois pergunta o horário da rotina diária.

Com isso, o script `scripts/setup-primeira-configuracao.ps1` no Windows ou `scripts/setup-primeira-configuracao.sh` no Mac configura o Obsidian e o agendamento.

## Empresas

- FG Vistos
- Herdus Timepieces
- Atlas Migration

## Como pedir roteiro

```text
Instagram:
Conteúdo:
```

## Resultado esperado da fase 1

Cada entrega deve conter:

- `01_slides_h1_corpo.md`: roteiro dos 10 cards, com H1, corpo e prompt pronto para GPT Image 2 no final.

Não deve conter antes do prompt final:

- direção visual por slide;
- pedido de imagem;
- checklist obrigatório.

## Depois do roteiro

No Codex/ChatGPT, o agente pode perguntar se deve criar os 10 cards visuais usando a imagem de referência enviada.

No Claude Code, o agente apenas orienta o usuário a enviar `01_slides_h1_corpo.md` no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt final do arquivo.

## Memória e evolução

O feedback fica em `memoria/feedback/`.

As regras consolidadas ficam em `memoria/regras-ativas.md`.

Os aprendizados em teste ficam em `memoria/aprendizados.md`.

## Arquivos de estado

Depois da primeira configuração, estes arquivos passam a existir:

- `rotinas/instalacao-obsidian.json`
- `rotinas/agendamento.json`
- `rotinas/primeira-configuracao.json`
