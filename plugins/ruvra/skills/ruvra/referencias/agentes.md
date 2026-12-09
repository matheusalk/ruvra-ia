# Agentes de IA

Antes de criar ou mexer num agente, leia a seção do manual do app: `ruvra_comecar` com secao "montagem de agentes". Ela tem a lista atualizada de campos da ficha. Este arquivo diz como escolher e montar.

## Escolha o tipo

| Tipo | Quando usar | Resultado de uma conversa boa |
|---|---|---|
| **SDR** (principal) | Lead novo de anúncio, Instagram, site. Na maioria das empresas quem fecha é uma pessoa. | Lead qualificado (A, B ou C), reunião marcada ou passado para o vendedor com o resumo; quem não tem perfil desqualificado com gentileza. |
| **SDR que também vende** (tipo Vendedor, "qualifica e vende o que dá") | Produto simples, preço público, compra pelo link. | O mesmo do SDR e, quando cabe, o link de pagamento enviado. |
| **Secretária** | Clínicas, salões, consultórios, escritórios: agenda e informações. | Pedido resolvido: horário marcado e confirmado, remarcado ou cancelado pela política, dúvida respondida. Sem vender. |
| **Interação** | Direct e comentários do Instagram. | Resposta curta e viva, e o próximo passo (link, conversa, agenda) quando há abertura. |

Na dúvida entre SDR e vendedor, comece por SDR: qualificar bem e passar o lead pronto para uma pessoa dá mais resultado que tentar fechar tudo na conversa.

## Monte a ficha

No Ruvra, cada tipo tem uma FICHA: o sistema monta o prompt com o método do tipo e os campos dela. Por isso:
- Cada resposta da entrevista vai para o campo dela (`ruvra_recursos` com `agentes` mostra os campos; o manual diz onde vai cada bloco). **Não** escreva no texto livre o que tem campo.
- Texto livre (`systemPrompt`): só o que não tem campo, até cerca de 3.000 letras, em seções com título. `rules`: até 8 linhas, só exceções.

### SDR: o que não pode faltar
- `comoTrabalha`: "sdr" (só qualifica e marca) ou "sdr_vende" (qualifica e vende o que dá).
- `perguntas[]`: o roteiro de descoberta, uma por mensagem, ligadas ao que o lead disse. Marque `obrigatoria: true` nas que valem antes da oferta. Ordem: necessidade → contexto → urgência → tamanho → região → investimento → quem decide → próximo passo.
- `criterioA`, `criterioB`, `criterioC`: o que torna o lead quente, morno ou frio; o que desqualifica.
- `antesDePassar`: as 2 a 5 informações que precisam estar descobertas antes de passar para uma pessoa.
- `objecoes[]`: objeção, o que ela costuma esconder (`significado`) e a resposta que o cliente lê. Para matar a objeção, a resposta segue 4 passos: acolhe sem discutir, entende a causa com uma pergunta, responde com algo concreto (prova, condição, exemplo, comparação honesta) e confirma se resolveu.
- `provas[]`, `alternativas[]`, `tentativas[]`: munição para as objeções de confiança, concorrência e experiência anterior.
- Agenda: `podeAgendar`, a agenda e as instruções, se o SDR marca reunião.

### Secretária: o que não pode faltar
- Serviços com duração, preço e quem faz; convênios ou formas de pagamento.
- Horário de funcionamento, horário da equipe e exceções (feriados).
- Endereço, link do mapa, como chegar, se atende online.
- Dados para agendar, antecedência mínima, políticas de cancelamento, atraso, falta e sinal.
- Preparo por serviço, perguntas frequentes, quem da equipe cuida de cada assunto.
- `quandoPassar`, `ehSaude` e o que dizer em urgência (área da saúde: nunca diagnosticar).

### Interação: o que não pode faltar
- Voz da marca com mensagens reais, o próximo passo que a empresa quer (link, conversa, agenda) e o que fazer com crítica e com mensagem suspeita.

## Ligue no canal

Só depois do teste com nota boa e do sim da pessoa: `ruvra_propor` tipo `AGENTE_NO_CANAL` {channelId, agentId}. Vários agentes podem dividir um canal, cada um com o seu público.

## Memória do agente

O agente guarda lições (`MemoriaDoAgente`) das correções da equipe. Quando um teste ou uma conversa real mostrar o mesmo erro mais de uma vez, corrija na ficha (é permanente e vale para todos); lição é para casos pontuais.
