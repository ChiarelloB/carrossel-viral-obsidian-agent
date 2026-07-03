# Fluxo de carrossel viral

## Entrada da fase 1

O usuário informa:

- empresa;
- tema ou conteúdo-base;
- objetivo, se houver;
- público, se houver;
- restrições do cliente, se houver.

Não pedir referência visual na fase 1.

## Processamento

1. Identificar a empresa.
2. Ler o guia visual da empresa apenas para tom e restrições.
3. Extrair a promessa editorial do conteúdo.
4. Criar uma tese central simples.
5. Quebrar a tese em 10 slides.
6. Transformar cada slide em H1 + corpo.
7. Anexar no final o prompt pronto para GPT Image 2.
8. Salvar `01_slides_h1_corpo.md`.
9. Registrar a entrega no histórico.
10. Depois da entrega, seguir a regra Codex/ChatGPT ou Claude Code para a fase visual.

## Estrutura dos 10 slides

1. Gancho forte.
2. Problema real ou tensão principal.
3. Contexto útil.
4. Erro comum.
5. Mecanismo ou explicação.
6. Exemplo concreto.
7. Consequência de ignorar.
8. Caminho recomendado.
9. Resumo memorável.
10. CTA compatível com a empresa.

## Padrão de texto

- H1: até 9 palavras, direto, sem enrolação.
- Corpo: 1 a 3 frases curtas, com informação real.
- Evitar texto demais no card.
- Evitar frases genéricas como "saiba mais" sem contexto.
- Usar português natural, com acentos corretos.

## Fase visual

Somente depois de `01_slides_h1_corpo.md` existir.

No Codex/ChatGPT, perguntar se deve criar os 10 cards visuais usando a referência enviada.

No Claude Code, orientar o usuário a enviar o arquivo no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt final.

## Saída da fase 1

A entrega fica em `entregas/` com:

- `01_slides_h1_corpo.md`, com 10 slides H1/corpo e prompt pronto para GPT Image 2 no final.
