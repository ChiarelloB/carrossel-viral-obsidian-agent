# Vault do agente de carrossel

Este vault foi criado para operar o fluxo de carrossel das empresas do cliente sem misturar com o seu Obsidian pessoal.

## Caminho local

`D:\videos\Obsidian Vault`

## Fluxo rápido

### Primeira configuração

Antes da rotina automática, o agente deve perguntar:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

Depois deve perguntar:

```text
Que horas você quer que eu rode isso todo dia? Responda em formato 24h, por exemplo 08:30 ou 18:00.
```

Com as respostas, ele configura o Obsidian, cria o agendamento diário e salva a primeira configuração em `rotinas/`.

### Pedido rápido

Mande só:

```text
Instagram: FG Vistos | Herdus Timepieces | Atlas Migration
Conteúdo: cole aqui o tema, ideia, briefing ou texto-base
```

Depois peça ao Codex ou Claude Code:

```text
gere o roteiro do carrossel viral com esse pedido
```

Não envie imagem como requisito inicial. O roteiro já sai com um prompt pronto para GPT Image 2 no final; a referência visual entra quando o usuário copiar esse prompt no ChatGPT/GPT Image 2.

### Brief completo

1. Abra `templates/NOVO_BRIEF_CARROSSEL.md`.
2. Duplique para `inbox/` e preencha empresa e conteúdo-base.
3. Abra Codex ou Claude Code dentro deste vault.
4. Peça: `gere o roteiro do carrossel a partir do arquivo inbox/NOME_DO_BRIEF.md`.

## O que o agente entrega primeiro

O agente deve salvar em `entregas/`:

- `01_slides_h1_corpo.md`

Esse arquivo deve conter:

- exatamente 10 slides na seção de roteiro;
- H1 para cada slide;
- corpo para cada slide;
- prompt pronto para GPT Image 2 no final.

Não deve conter antes do prompt final:

- direção visual por slide;
- checklist;
- pedido de referência visual.

## Depois do roteiro

No Codex/ChatGPT, depois da entrega, o agente pergunta se deve criar os 10 cards visuais usando a imagem de referência enviada.

No Claude Code, o agente orienta o usuário a enviar `01_slides_h1_corpo.md` no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt que já está no final do arquivo.

## Arquivos principais

- [[VAMOS COMEÇAR]]
- [[AGENTE]]
- [[IDENTIDADE_DO_AGENTE]]
- [[cerebro/concepts/plataforma]]
- [[cerebro/agents/agente-carrossel-viral]]
- [[cerebro/prompts/PROMPT_CODEX_CLAUDE]]
- [[memoria/README_MEMORIA_REGENERATIVA]]
- [[rotinas/CONFIGURACAO_INICIAL]]

## Operação diária

- [[00 - Operacao/Como configurar rotina diaria]]
- [[00 - Operacao/Como registrar feedback]]
- [[rotinas/PAUTA_DIARIA]]
- [[memoria/regras-ativas]]
- [[memoria/aprendizados]]

## Templates principais

- [[templates/PEDIDO_RAPIDO_CARROSSEL]]
- [[templates/NOVO_BRIEF_CARROSSEL]]
- [[templates/SAIDA_SLIDES_H1_CORPO]]

## Empresas configuradas

- [[empresas/FG Vistos/guia-visual]]
- [[empresas/Herdus Timepieces/guia-visual]]
- [[empresas/Atlas Migration/guia-visual]]

## Agente oficial

O agente de referência é o `Carrossel Viral Agent 7.0`:

https://chatgpt.com/g/g-6a3087153d7481919afb32a7dda22fcc-carrossel-viral-agent-7-0

Ele foi registrado em [[cerebro/concepts/agente-original-chatgpt]]. Nesta máquina, a página abriu como GPT oficial, mas sem expor as instruções internas do agente. Quando o texto, prints ou exemplos do agente estiverem disponíveis, cole naquele arquivo para refinarmos este vault.
