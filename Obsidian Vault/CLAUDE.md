# Claude Code Instructions

Use este vault como fonte única para gerar roteiros de carrossel.

Leia primeiro `AGENTS.md`, `AGENTE.md` e `IDENTIDADE_DO_AGENTE.md`. Em seguida, siga o agente principal em `cerebro/agents/agente-carrossel-viral.md`.

Antes de gerar, leia também a memória regenerativa:

- `memoria/README_MEMORIA_REGENERATIVA.md`
- `memoria/regras-ativas.md`
- `memoria/aprendizados.md`
- `memoria/historico-geracoes.md`

Se `rotinas/primeira-configuracao.json` não existir, a primeira configuração deve perguntar:

1. se o usuário quer instalar como vault separado no Obsidian ou como pasta dentro do vault atual;
2. que horas a rotina diária deve rodar.

Quando o usuário responder, execute `scripts/setup-primeira-configuracao.ps1` com `-ModoObsidian separado` ou `-ModoObsidian atual`.

Quando receber um brief, gere somente:

- `01_slides_h1_corpo.md`

O arquivo deve ter exatamente 10 slides, cada um apenas com:

- H1
- Corpo

Não peça imagem, referência visual ou Pinterest antes de gerar.

Depois de gerar, não ofereça criar as imagens. Responda:

```text
Está aqui o roteiro dos 10 slides. Envie o arquivo `01_slides_h1_corpo.md` no ChatGPT e peça para criar os cards com o GPT Image 2 usando a imagem de referência.
```

Não responda apenas com sugestões. Gere o arquivo.
