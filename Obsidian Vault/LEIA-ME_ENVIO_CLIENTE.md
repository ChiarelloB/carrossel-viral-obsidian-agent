# Leia-me para o cliente

Este pacote é um vault do Obsidian com um agente de roteiro de carrossel.

## Como começar

1. Extraia a pasta `Obsidian Vault`.
2. Abra Codex ou Claude Code dentro dessa pasta.
3. Diga: `vamos começar`.

O agente faz a primeira configuração sozinho.

## Primeira vez

Na primeira execução, o agente pergunta:

```text
Você quer instalar este agente como:
1. Vault separado no Obsidian (recomendado)
2. Pasta dentro do Obsidian/vault atual
```

Depois pergunta:

```text
Que horas você quer que eu rode isso todo dia? Responda em formato 24h, por exemplo 08:30 ou 18:00.
```

Com essas respostas, Codex ou Claude Code executam o script de instalação e deixam tudo configurado.

## O que cada opção faz

`Vault separado` registra esta pasta como um vault independente no Obsidian. É a opção recomendada.

`Pasta dentro do Obsidian/vault atual` copia o agente para dentro do vault atual do Obsidian, em uma pasta chamada `Agente Carrossel Viral`.

## Depois disso

Para gerar um roteiro, basta enviar:

```text
Instagram:
Conteúdo:
```

## O que ele gera primeiro

Na primeira etapa, ele gera somente:

`01_slides_h1_corpo.md`

Esse arquivo tem:

- 10 slides;
- H1 de cada slide;
- corpo de cada slide.

Ele não pede imagem na primeira etapa.

## Depois do roteiro

No Codex/ChatGPT, ele pergunta se deve criar os 10 cards visuais usando a imagem de referência enviada.

No Claude Code, ele orienta a enviar o arquivo `01_slides_h1_corpo.md` no ChatGPT e pedir para criar com GPT Image 2 usando a imagem de referência.

## Como ele aprende

Quando um roteiro for aprovado, reprovado ou ajustado, informe isso ao agente. Ele registra em `memoria/` e melhora os próximos roteiros.
