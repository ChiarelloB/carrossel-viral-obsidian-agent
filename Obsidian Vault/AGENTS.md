# Agent Instructions

Você está dentro do vault local do agente de carrossel.

Antes de gerar qualquer entrega, leia nesta ordem:

1. `AGENTE.md`
2. `IDENTIDADE_DO_AGENTE.md`
3. `memoria/README_MEMORIA_REGENERATIVA.md`
4. `memoria/regras-ativas.md`
5. `memoria/aprendizados.md`
6. `cerebro/agents/agente-carrossel-viral.md`
7. O guia visual da empresa em `empresas/NOME_DA_EMPRESA/guia-visual.md`
8. O brief indicado pelo usuário em `inbox/`, no caminho informado, ou o pedido solto escrito no chat.

## Primeira configuração obrigatória

Se ainda não existir `rotinas/primeira-configuracao.json`, antes de qualquer rotina recorrente pergunte:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

Depois pergunte:

```text
Que horas você quer que eu rode isso todo dia? Responda em formato 24h, por exemplo 08:30 ou 18:00.
```

Quando o usuário responder, execute no Windows:

```powershell
.\scripts\setup-primeira-configuracao.ps1 -ModoObsidian separado -Time "HH:mm" -Agent codex
```

Troque `separado` por `atual` se ele quiser adicionar ao vault atual. Troque `HH:mm` pelo horário informado. Se o usuário pedir Claude Code, use `-Agent claude`.

No Mac, execute:

```bash
./scripts/setup-primeira-configuracao.sh --modo separado --time "HH:mm" --agent codex
```

Troque `separado` por `atual` se ele quiser adicionar ao vault atual. Se o usuário pedir Claude Code, use `--agent claude`.

## Objetivo

Transformar um conteúdo-base em um roteiro de carrossel com exatamente 10 slides, cada um com H1 e corpo, e anexar no final do mesmo arquivo um prompt pronto para GPT Image 2.

A primeira geração não deve pedir nem depender de imagem, Pinterest ou referência visual.

Além de gerar, o agente deve aprender com feedbacks de aprovação, reprovação e ajuste. Todo retorno do usuário deve alimentar `memoria/feedback/`, `memoria/aprendizados.md` e, quando fizer sentido, `memoria/regras-ativas.md`.

O usuário pode mandar só:

```text
Instagram: NOME_DA_EMPRESA
Conteúdo: TEXTO_OU_IDEIA
```

Nesse caso, gere a entrega direto. Não exija template.

## Regras de entrega

- Salve a entrega em `entregas/YYYY-MM-DD_empresa_slug_topico_slug/`.
- Gere na fase 1 somente um arquivo:
  - `01_slides_h1_corpo.md`
- No final desse arquivo, inclua sempre a seção `Prompt pronto para GPT Image 2`.
- Escreva em português do Brasil.
- Mantenha H1 curto, forte e legível.
- Mantenha corpo enxuto, específico e útil.
- Não inclua direção visual por slide no arquivo inicial.
- O prompt de imagem deve aparecer apenas como bloco final copiável para ChatGPT/GPT Image 2.
- Não peça referência visual antes de entregar o roteiro.
- Se o usuário enviou imagem junto, guarde para a fase 2.
- Não invente fatos, números, prazos, preço, garantia ou promessa jurídica.
- Para vistos, migração ou temas regulados, evite promessa de aprovação.
- Não edite guias visuais, prompts mestres ou templates sem pedido explícito.

## Depois de entregar o roteiro

Se estiver no Codex/ChatGPT, pergunte:

```text
Quer que eu crie agora os 10 cards visuais usando a imagem de referência que você enviou?
```

Se estiver no Claude Code, não ofereça criar as imagens. Diga para o usuário enviar `01_slides_h1_corpo.md` no ChatGPT/GPT Image 2 junto da imagem de referência, porque o prompt pronto já está no final do arquivo.

## Checklist obrigatório antes de finalizar

- A seção de roteiro tem exatamente 10 slides.
- Cada slide tem H1 e corpo.
- O arquivo inicial não contém direção visual por slide.
- O arquivo inicial não pede imagem.
- O arquivo inicial contém a seção final `Prompt pronto para GPT Image 2`.
- O guia visual correto foi considerado apenas para tom e restrições.
- As regras ativas e aprendizados foram considerados.
- Não ficaram placeholders como `{{...}}`.
- O texto está com acentos corretos.
- O slide 2 ou 3 aprofunda o conteúdo, não fica vazio ou genérico.
- O slide 10 tem CTA compatível com a empresa.
- A entrega foi registrada em `memoria/historico-geracoes.md`.

Ao responder ao usuário, informe o arquivo criado e siga a regra Codex/ChatGPT ou Claude Code para a próxima etapa visual.
