# Memória regenerativa do agente

Esta pasta transforma o agente em um sistema que aprende com o tempo.

## Regra principal

Antes de gerar qualquer roteiro, o agente deve ler:

1. `memoria/regras-ativas.md`
2. `memoria/aprendizados.md`
3. `memoria/historico-geracoes.md`
4. feedbacks recentes em `memoria/feedback/`

Depois de gerar, o agente deve registrar a nova entrega em `memoria/historico-geracoes.md`.

Quando o usuário informar que um conteúdo foi aprovado, reprovado ou ajustado, o agente deve registrar o feedback e atualizar os aprendizados.

## Estados possíveis

- `pendente`: gerado, mas ainda sem retorno.
- `aprovado`: cliente aprovou ou usou.
- `reprovado`: cliente recusou ou pediu refação grande.
- `ajustado`: cliente pediu ajustes específicos.
- `substituído`: foi trocado por outra versão.

## Como aprender sem piorar

O agente não deve mudar tudo por causa de um único feedback isolado.

Use esta regra:

- 1 feedback = hipótese.
- 2 feedbacks parecidos = tendência.
- 3 feedbacks parecidos ou pedido explícito do usuário = regra ativa.

Feedback negativo pesa mais quando explica o motivo.

## O que registrar

Para cada feedback, registrar:

- empresa;
- tema;
- pasta da entrega;
- status;
- o que funcionou;
- o que não funcionou;
- ajuste pedido;
- regra aprendida;
- data.

## Como usar aprovação

Quando uma entrega for aprovada, o agente deve tentar entender:

- qual gancho funcionou;
- qual tom foi aceito;
- qual estilo de CTA foi aprovado;
- qual densidade de texto foi boa;
- quais H1s o cliente preferiu;
- quais tipos de corpo ficaram mais claros.

## Como usar reprovação

Quando uma entrega for reprovada, o agente deve tentar entender:

- se o problema foi tema, copy, promessa, tom ou falta de profundidade;
- qual parte precisa ser evitada;
- se a marca pediu um estilo diferente;
- se o conteúdo ficou genérico demais;
- se faltou prova, contexto ou clareza.

## Arquivos de decisão

- `regras-ativas.md`: regras que já devem ser obedecidas.
- `aprendizados.md`: padrões observados, ainda em evolução.
- `historico-geracoes.md`: lista cronológica de entregas.
- `feedback/aprovados/`: retornos positivos.
- `feedback/reprovados/`: retornos negativos.
- `feedback/ajustes/`: pedidos de ajuste.
