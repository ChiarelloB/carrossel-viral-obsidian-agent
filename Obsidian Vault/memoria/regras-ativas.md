# Regras ativas aprendidas

Estas regras devem ser aplicadas sempre, até que o usuário peça mudança.

## Globais

- A fase 1 gera somente `01_slides_h1_corpo.md`.
- A seção de roteiro deve ter exatamente 10 slides.
- Cada slide deve ter apenas H1 e corpo.
- Não pedir imagem, Pinterest ou referência visual antes de entregar o roteiro.
- Não incluir direção visual por slide no arquivo inicial.
- Incluir sempre no final do arquivo a seção `Prompt pronto para GPT Image 2`, com os 10 slides em bloco copiável para o usuário colar no ChatGPT/GPT Image 2 junto da imagem de referência.
- O slide 2 ou 3 precisa aprofundar o conteúdo, não apenas repetir o gancho.
- Não inventar fatos, números, preço, prazo, garantia, estoque ou promessa regulada.
- Registrar toda entrega em `memoria/historico-geracoes.md`.
- Quando houver feedback, registrar o retorno e atualizar `memoria/aprendizados.md`.

## Pós-entrega

- No Codex/ChatGPT, depois de entregar `01_slides_h1_corpo.md`, perguntar se deve criar os 10 cards visuais usando a imagem de referência enviada.
- No Claude Code, depois de entregar `01_slides_h1_corpo.md`, orientar o usuário a enviar o arquivo no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt final do arquivo.

## FG Vistos

- Não prometer aprovação de visto.
- Falar em preparo, estratégia documental, clareza e orientação.

## Herdus Timepieces

- Não inventar preço, estoque ou especificação técnica.
- Priorizar curadoria, presença, acabamento e percepção premium.

## Atlas Migration

- Não prometer aprovação migratória, residência ou prazo garantido.
- Priorizar rota, estratégia, documentação e planejamento.

## Primeira configuração

- Se ainda não existir `rotinas/primeira-configuracao.json`, o agente deve perguntar:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

- Depois deve perguntar:

```text
Que horas você quer que eu rode isso todo dia? Responda em formato 24h, por exemplo 08:30 ou 18:00.
```

- Quando o usuário responder, o agente deve executar `scripts/setup-primeira-configuracao.ps1` no Windows ou `scripts/setup-primeira-configuracao.sh` no Mac, com o modo e horário informados.
