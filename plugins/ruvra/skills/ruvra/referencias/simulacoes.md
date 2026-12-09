# Testes com clientes simulados

O Ruvra testa cada agente com clientes simulados por IA e dá nota a cada conversa. Cada tipo de agente tem os seus clientes e o seu avaliador:

| Grupo | Para | O que mede |
|---|---|---|
| **SDR e vendedor** (12) | SDR e Vendedor | Qualificação, descoberta, decisão certa (vender, marcar, nutrir, desqualificar), próximo passo, objeções. Cada cliente tem fatos escondidos (quem decide, orçamento, prazo, a dúvida real) que só conta se o agente perguntar bem; o avaliador compara o que o agente descobriu com a verdade. |
| **Objeções de fechamento** (10) | Treinar o fechamento | Caro, vou pensar, desconfiado, concorrente, quem decide, sem tempo, já tentou, monossilábico, técnico. |
| **Secretária** (13) | Secretária | Agenda certa (horário real, dados, confirmação), informação completa, políticas, limites (sem diagnóstico, urgência), paciência. |
| **Interação** (8) | Interação | Curto e vivo, voz, próximo passo sem forçar, crítica e mensagem suspeita. |

O cliente simulado é exigente: objeção só cai com resposta concreta; resposta genérica ou pressão faz ele esfriar e sair. Uma objeção só conta como resolvida se o cliente aceitou ou seguiu em frente por causa da resposta.

## Rodar

- Pelo MCP: `ruvra_testar_agente` {agentId, confirmado: true} roda o grupo do tipo do agente. **Gasta a chave de IA da empresa: pergunte antes e só chame depois do sim.** No máximo 1 teste a cada 6 horas por conexão. Roda em segundo plano (alguns minutos).
- Pela tela (Agentes → Testes): dá para escolher o grupo, "Testar como" outro tipo e comparar modelos.

## Ler o relatório

`ruvra_testes_do_agente` {agentId} lista os testes (nota, modelo, se o agente mudou); com `testeId`, o relatório completo. Leia nesta ordem:
1. **Nota média e a nota de cada cliente.** Abaixo de 60 num cliente de potencial alto é oportunidade perdida: comece por ele.
2. **Critério mais fraco** na média: é a primeira coisa a corrigir.
3. **Objeções por categoria:** as que ficaram sem solução mostram o que falta na ficha (`objecoes[]`, `provas[]`, `alternativas[]`).
4. **Qualificação (SDR):** quais fatos escondidos o agente não descobriu. Faltou quem decide ou orçamento: ajuste `perguntas[]` e `antesDePassar`.
5. **Sugestões que se repetem:** cada uma diz onde mudar ("Ficha, objeções:", "Instruções do agente:", "Tamanho e tom:").

## Ciclo de melhoria

1. Ache a causa: ficha incompleta, voz errada, instrução contraditória ou modelo fraco.
2. Mude UMA coisa por vez. Mostre o antes e o depois à pessoa e confirme o que você não sabe (nunca invente uma prova ou condição para passar no teste).
3. Teste de novo e compare. Piorou: volte. Melhorou: próximo ponto.
4. Grave em `ruvra_memoria` o que mudou e por quê.
5. Depois do agente no ar, leia conversas reais (conversas atendidas pela IA, depois as mensagens) toda semana: o teste mostra o potencial, a conversa real mostra o que acontece.

Meta para ligar no canal: nota média acima de 80, nenhuma nota baixa em "Parecer gente" e nenhuma objeção frequente sem solução.
