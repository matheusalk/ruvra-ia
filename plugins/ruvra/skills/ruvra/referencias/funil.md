# Mapa do funil

O funil é o caminho real do cliente, não uma lista genérica. Desenhe com a pessoa a partir do Bloco 5 da entrevista, mostre em texto e só crie depois do OK.

## 1. Desenhe

Para cada etapa, defina:
- **Nome** curto, do ponto de vista do cliente (ex.: "Novo lead", "Qualificado", "Reunião marcada", "Proposta enviada", "Negociação", "Ganho", "Perdido").
- **Critério de entrada:** o fato que coloca o lead ali (ex.: "respondeu as perguntas obrigatórias e tem perfil A ou B", "aceitou um horário", "disse que pagou").
- **Quem atende:** agente de IA (SDR, secretária) ou uma pessoa (vendedor, closer). Na maioria das empresas o SDR de IA cuida do começo e passa para uma pessoa no fechamento.
- **Próximo passo esperado** e quanto tempo é normal ficar ali.

Formato para mostrar:

```
Novo lead        → entra: primeira mensagem          → atende: SDR (IA)   → espera: até 1 dia
Qualificado      → entra: perfil A/B confirmado      → atende: SDR (IA)   → espera: marcar reunião
Reunião marcada  → entra: horário aceito na agenda   → atende: vendedor   → espera: até a data
...
```

Regras de bom desenho:
- De 4 a 7 etapas. Mais que isso vira burocracia.
- Uma etapa de "Perdido" com motivos (preço, sem perfil, sem resposta, concorrente) para aprender com as perdas.
- Funis diferentes só quando o caminho é realmente diferente (ex.: venda direta e venda com reunião; clínica com consulta e com procedimento).
- Se já existe funil, proponha ajustar o que existe; não crie um duplicado.

## 2. Crie

1. `funis` {name} → `etapas` {pipelineId, name, order} para cada etapa (ou tudo num `ruvra_lote`, com "$0" para o id do funil).
2. **Critérios do avanço:** `ruvra_propor` tipo `CONFIGURAR_AVANCO` com {pipelineId, contexto, criterios: {"<id da etapa>": "critério de entrada"}, ligar: true}. O contexto descreve o negócio em 2 ou 3 frases. Escreva o critério como fato observável na conversa, não como intenção ("disse que pagou e mandou o comprovante", não "está interessado").
3. **Funil do canal:** `ruvra_propor` tipo `FUNIL_DO_CANAL` para cada canal conectado (os leads daquele canal entram neste funil).
4. **Responsáveis:** `regras-de-responsavel` e `equipes`, conforme o Bloco 5.
5. **Follow-up:** uma configuração por funil, nos campos da etapa de Follow-up (`etapas`): liga, mensagens dentro das 24 h, limite e dias até Perdido. Cada etapa comum diz depois de quanto tempo sem resposta o lead entra. `follow-up-passos` são só os templates de depois das 24 h (pagos, com template aprovado). Pergunte quantas tentativas, o intervalo e o tom. Retomada boa traz algo novo (uma informação, uma pergunta simples), nunca só "e aí, conseguiu ver?". Leia a seção do manual: `ruvra_comecar` com secao "follow-up".
6. Se a pessoa pedir aprovação no MCP, a proposta fica PENDENTE: avise que ela aprova na Visão geral do CRM.

## 3. Confira depois de alguns dias

- Leads que parecem fora da etapa certa (a conversa diz uma coisa, a etapa outra): o critério está vago. Reescreva o critério, não mova lead por lead.
- Etapa onde tudo acumula: falta próximo passo claro ou quem atende não está atendendo.
- Muitos perdidos pelo mesmo motivo: leve o motivo para a ficha do agente (objeção, qualificação) e teste de novo.
