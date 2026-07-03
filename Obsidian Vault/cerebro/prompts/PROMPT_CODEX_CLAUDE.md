# Prompt para Codex ou Claude Code

Use este prompt quando quiser acionar o agente dentro deste vault.

```text
Você está no vault do agente de carrossel em D:\videos\Obsidian Vault.

Leia AGENTS.md, AGENTE.md, memoria/README_MEMORIA_REGENERATIVA.md, memoria/regras-ativas.md, memoria/aprendizados.md, cerebro/agents/agente-carrossel-viral.md e o guia visual da empresa.

Gere a fase 1 do carrossel a partir deste pedido:

Instagram: {{FG Vistos | Herdus Timepieces | Atlas Migration}}

Conteúdo:
{{COLE_AQUI_O_CONTEUDO}}

Regras:
- não peça imagem;
- não peça referência visual;
- não gere direção visual;
- salve em entregas/YYYY-MM-DD_empresa_slug_topico_slug/;
- gere somente 01_slides_h1_corpo.md;
- inclua no final do arquivo a seção `Prompt pronto para GPT Image 2`;
- dentro dessa seção, gere o bloco copiável começando com `@Criar imagem preciso que você crie o design dos 10 slides do carrossel no aspecto 4x5`;
- escreva em português do Brasil;
- use exatamente 10 slides na seção de roteiro;
- cada slide deve ter apenas H1 e corpo;
- registre a entrega em memoria/historico-geracoes.md com status pendente.

Depois de gerar:
- se estiver no Codex/ChatGPT, pergunte se deve criar agora os 10 cards visuais usando a imagem de referência que o usuário enviou;
- se estiver no Claude Code, diga para enviar o arquivo 01_slides_h1_corpo.md no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt que já está no final do arquivo.

Depois, responda somente com o caminho do arquivo criado e a próxima pergunta/instrução conforme o ambiente.
```

## Variante com arquivo de brief

```text
Você está no vault do agente de carrossel em D:\videos\Obsidian Vault.

Leia AGENTS.md, AGENTE.md, memoria/README_MEMORIA_REGENERATIVA.md, memoria/regras-ativas.md, memoria/aprendizados.md, cerebro/agents/agente-carrossel-viral.md e o guia visual da empresa.

Gere a fase 1 do carrossel a partir deste brief:

ARQUIVO_DO_BRIEF: {{CAMINHO_DO_BRIEF}}

Regras:
- não peça imagem;
- não peça referência visual;
- não gere direção visual;
- gere somente 01_slides_h1_corpo.md;
- inclua no final do arquivo a seção `Prompt pronto para GPT Image 2`;
- registre a entrega em memoria/historico-geracoes.md com status pendente.

Depois, responda somente com o caminho do arquivo criado e a próxima pergunta/instrução conforme o ambiente.
```
