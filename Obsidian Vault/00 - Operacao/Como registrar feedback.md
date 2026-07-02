# Como registrar feedback

Para o agente aprender, dê retorno sempre que um carrossel for aprovado, reprovado ou ajustado.

## Exemplos de mensagem

```text
Esse da FG Vistos foi aprovado. Gostaram do gancho e do tom mais consultivo.
```

```text
Esse da Atlas foi reprovado. Ficou genérico e faltou explicar melhor o risco.
```

```text
Esse da Herdus foi aprovado, mas o cliente pediu menos texto nos cards.
```

## O que o agente deve fazer

1. Criar registro em `memoria/feedback/`.
2. Atualizar `memoria/aprendizados.md`.
3. Se o padrão se repetir ou você mandar explicitamente, atualizar `memoria/regras-ativas.md`.

## Regra de evolução

- 1 feedback vira hipótese.
- 2 feedbacks parecidos viram tendência.
- 3 feedbacks parecidos viram regra ativa.
- Pedido explícito do usuário vira regra ativa imediatamente.
