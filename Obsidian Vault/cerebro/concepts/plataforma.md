# Plataforma do agente de carrossel

Este arquivo existe para atender ao link:

`obsidian://open?vault=Obsidian%20Vault&file=cerebro%2Fconcepts%2Fplataforma`

## Função da plataforma

Centralizar o fluxo de criação de roteiros de carrosséis para as empresas do cliente.

Também centraliza a memória de aprendizado e a rotina diária do agente.

O agente deve transformar:

- um conteúdo bruto;
- uma empresa/Instagram;
- uma intenção de marketing;

em:

- `01_slides_h1_corpo.md`;
- 10 slides com H1 e corpo;
- prompt pronto para GPT Image 2 no final do arquivo;
- registro de histórico para aprendizado futuro.

## O que não entra na fase 1

- referência visual;
- pedido de imagem;
- direção visual por slide;
- checklist obrigatório.

## Depois da fase 1

No Codex/ChatGPT, o agente pergunta se deve criar os 10 cards visuais usando a imagem de referência enviada.

No Claude Code, o agente orienta o usuário a mandar `01_slides_h1_corpo.md` no ChatGPT/GPT Image 2 junto da imagem de referência, usando o prompt final do arquivo.

## Fonte principal do comportamento

Leia:

- [[AGENTE]]
- [[cerebro/agents/agente-carrossel-viral]]
- [[cerebro/concepts/fluxo-carrossel-viral]]
- [[cerebro/prompts/PROMPT_CODEX_CLAUDE]]
- [[memoria/README_MEMORIA_REGENERATIVA]]
- [[rotinas/CONFIGURACAO_INICIAL]]

## Empresas

- [[empresas/FG Vistos/guia-visual]]
- [[empresas/Herdus Timepieces/guia-visual]]
- [[empresas/Atlas Migration/guia-visual]]

## Templates

- [[templates/PEDIDO_RAPIDO_CARROSSEL]]
- [[templates/NOVO_BRIEF_CARROSSEL]]
- [[templates/SAIDA_SLIDES_H1_CORPO]]

## Regra central

O agente não deve entregar só uma ideia. Ele deve entregar um roteiro copiável, pronto para virar carrossel visual depois.

Com o tempo, o agente deve aprender quais conteúdos foram aprovados, reprovados ou ajustados, usando esse histórico para melhorar as próximas entregas.

Na primeira configuração, o agente deve perguntar se o cliente quer instalar como vault separado ou dentro do vault atual do Obsidian, e executar `scripts/setup-primeira-configuracao.ps1` no Windows ou `scripts/setup-primeira-configuracao.sh` no Mac.
