# Prompt opcional para ChatGPT criar os cards visuais

Use este arquivo somente na fase 2, depois que o roteiro `01_slides_h1_corpo.md` já tiver sido aprovado ou entregue.

Na fase 1, o agente não deve pedir imagem e não deve usar este prompt.

```text
Crie um carrossel para Instagram com 10 cards quadrados em 1080x1080.

Use a imagem de referência enviada como direção visual. A referência deve orientar composição, ritmo, paleta, hierarquia tipográfica e atmosfera, sem copiar a arte original.

EMPRESA:
{{EMPRESA}}

TEMA:
{{TEMA}}

IDENTIDADE VISUAL DA EMPRESA:
{{RESUMO_GUIA_VISUAL}}

REGRAS:
- Gerar 10 cards com unidade visual.
- Formato 1080x1080.
- Texto grande e legível.
- H1 com destaque máximo.
- Corpo menor, mas ainda legível.
- Acentos corretos em português do Brasil.
- Não cortar palavras.
- Não sobrepor texto em elementos importantes.
- Manter respiro visual.

CONTEÚDO DOS CARDS:

{{COLE_AQUI_OS_10_SLIDES_DO_ARQUIVO_01_SLIDES_H1_CORPO}}
```
