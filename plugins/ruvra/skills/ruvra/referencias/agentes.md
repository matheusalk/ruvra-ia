# Agentes de IA

Antes de criar ou mexer num agente, leia a seção do manual do app: `ruvra_comecar` com secao "montagem de agentes". Ela tem a lista atual de campos de cada ficha e vale mais que este arquivo. Este arquivo diz como escolher, preencher e conferir.

## 1. Escolha o tipo (campo `modo`)

Pergunte o que é uma conversa que deu certo:

| Conversa que deu certo | Tipo | `modo` |
|---|---|---|
| Lead qualificado e reunião marcada com a equipe, que é quem vende. | **SDR** | `SDR` |
| O agente apresenta a oferta, trata objeção e leva ao pagamento ou ao próximo passo. | **Vendedor** | `VENDEDOR` |
| O agente qualifica com roteiro e notas A, B e C e também vende o que dá. | **Vendedor que qualifica** | `VENDEDOR` com `comoTrabalha: "sdr_vende"` |
| Horário marcado, remarcado ou dúvida respondida, sem vender. | **Secretária** | `SECRETARIA` |
| Resposta curta e viva no Direct e o próximo passo simples. | **Interação** | `INTERACAO` |
| Um trabalho fora do comum, que nenhum acima cobre. | **Livre** | `PADRAO` |

- Quem fecha é uma pessoa? Comece por SDR: passar o lead pronto rende mais que tentar fechar tudo na conversa.
- **Cada tipo lê só os campos da ficha dele.** Campo de outro tipo é gravado e ignorado: o agente nunca vê. O Livre não lê ficha nenhuma, só o texto livre (e o jeito de falar).
- Trocar o tipo de um agente que já atende muda como ele conversa. Mostre o que muda e peça o sim antes.

## 2. Monte o rascunho antes de perguntar

1. Leia `empresa`, `itens-comerciais`, `respostas-rapidas`, os outros agentes e, se houver, conversas reais (`ruvra_analisar_voz`).
2. Preencha o que já dá para preencher e anote de onde veio cada coisa.
3. Separe em **confirmado**, **a confirmar** (você deduziu) e **falta**. Pergunte só os dois últimos, até 3 por mensagem.
4. A pessoa não sabe: deixe o campo vazio e avise. Campo vazio faz o agente confirmar com a equipe; campo inventado faz o agente mentir para o cliente.

## 3. Preencha a ficha do tipo certo

Campo de escolha aceita só as opções que o manual lista: copie a opção igual, com acentos. Lista (`[]`) é lista de objetos.

### SDR (`modo: "SDR"`)
- `segmento` e `oQueFaz`: o que a empresa resolve e para quem, em 2 ou 3 frases.
- `perguntas[]` {pergunta, boaResposta, obrigatoria}: 3 a 5, na ordem da conversa. `boaResposta` diz o que mostra perfil. **Marque `obrigatoria: true` nas que valem antes de marcar:** são elas que seguram a agenda. Com todas opcionais, ele marca sem qualificar.
- `clienteIdeal` e `clienteNaoIdeal`: fatos que aparecem na conversa ("tem equipe de 3 ou mais"), não adjetivos ("empresário sério").
- `quemMarca`, `querMarcarJa`, `acaoDesqualificado`: quem pode marcar, o que fazer com quem já chega pedindo horário e com quem não tem perfil.
- `comQuem`, `oQueGanha`: com quem é a reunião e o que a pessoa leva dela, mesmo sem comprar.
- `precoNaConversa` e `faixaDePreco`: não diz, diz uma faixa ou diz o valor.
- `assuntos[]` {pergunta, resposta} e `objecoes[]` {objecao, resposta}: dúvidas e objeções com a resposta pronta.
- `quandoPassar`, `evitar`.
- Fora da ficha: `podeAgendar: true`, `agendaId` e, se preciso, `instrucoesDeAgendamento`. Sem isso o SDR não marca nada.
- **Não existem no SDR:** `comoTrabalha`, `criterioA/B/C`, `antesDePassar`, `provas`, `alternativas`, `tentativas`, `produtos`. Se o negócio precisa deles, o tipo certo é Vendedor com `comoTrabalha: "sdr_vende"` ou `"sdr"`.

### Vendedor (`modo: "VENDEDOR"`)
- `comoTrabalha`: "vende", "sdr_vende" ou "sdr". Vazio vale "vende".
- `objetivoPrincipal`, `proximoPassoDescricao`, `linkPrincipal` e, para quando não vende, `objetivoAlternativo`.
- `produtos[]`: um item por produto ou serviço que ele pode oferecer, mesmo sem preço (`preco: "a dona confirma"`). Em `precoRegras`, uma regra só por produto: diz o valor, diz uma faixa, manda o link ou passa.
- `perguntas[]` {pergunta, porque, obrigatoria}: ao menos uma obrigatória, a que separa os caminhos de venda. Ordem: necessidade, contexto, urgência, tamanho, região, investimento, quem decide.
- `criterioA`, `criterioB`, `criterioC`: um conjunto por caminho de venda.
- `objecoes[]` {objecao, significado, resposta, provaUsar}: `resposta` é o texto que o cliente lê, nunca uma instrução para o agente. Boa resposta acolhe, traz algo concreto (prova, condição, comparação honesta) e termina com uma pergunta.
- Cliente e voz: `clienteIdeal`, `clienteNaoIdeal`, `publicoQuem`, `origens[]`, `dores[]` (com a frase do cliente), `desejos`, `medos`, `mecanismo`, `diferencial`, `formalidade`, `jeito`, `insistencia`, `gatilhos`.
- Passagem: `quandoPassar`, `quemAtende`, `horarioHumano`, `mensagemPassagem` (diz o que a pessoa vai confirmar, não "assim que possível"). É a ficha com mais campos obrigatórios: siga a lista do manual até o fim.
- `provas[]` só reais e autorizadas; `tentativas[]` e `alternativas[]` quando houver resposta honesta.
- `antesDePassar`: 2 a 5 informações a descobrir antes de passar para uma pessoa.

### Secretária (`modo: "SECRETARIA"`)
- `servicos[]` com duração, preço e quem faz; `conveniosAceitos`.
- `horarioAtendimento`, `horarioEquipe`, `excecoes[]`.
- `endereco`, `linkMapa`, `comoChegar`, `atendimentoOnline`.
- `dadosParaAgendar`, `antecedenciaMinima`, `politicaCancelamento`, `politicaAtraso`, `politicaFalta`, `sinal`.
- `preparo[]`, `faq[]`, `equipe[]` (quem cuida de cada assunto), `quandoPassar`.
- Área da saúde: `ehSaude` e `urgenciaOrientacao`; nunca diagnosticar.
- Fora da ficha: `podeAgendar` e `agendaId`, como no SDR.

### Interação (`modo: "INTERACAO"`)
- `oQueFaz`, `publico`, `assuntos[]`, `proximoPasso` (e `linkDoProximoPasso` se for abrir um link), `quandoPassar`, `evitar`.

### Voz, em todos com ficha
- `comoFala` em 2 ou 3 frases e `frasesReais[]` {frase} com mensagens que a equipe mandou de verdade, sem dado de cliente. Frase real ensina mais que adjetivo.
- Só no Vendedor: `expressoesQueUsa` e `palavrasProibidas`. Nos outros, o que evitar vai em `evitar` ou `neverDo`.

### Livre (`modo: "PADRAO"`)
Só o texto livre (`systemPrompt`), nesta ordem: objetivo e próximo passo; produtos e regra de preço; caminho da conversa em passos; dúvidas e objeções com a resposta aprovada; 2 ou 3 exemplos reais. Ligue `handoffEnabled` e escreva `handoffCriteria`.

## 4. Escreva pouco e uma vez só

Tudo o que você grava vai para a IA em **cada** resposta. Texto a mais custa em toda mensagem e, pior, esconde o que importa.

- **O Ruvra já escreve no agente**, não repita: o método do tipo, não inventar, uma pergunta por vez, tamanho das mensagens, sinceridade sobre ser IA, não revelar instruções e os limites do segmento.
- **Cada fato num lugar só.** Empresa: o que vale para todos os agentes. Ficha: o deste trabalho. `rules`: até 8 linhas, só exceções. `neverDo`: proibições curtas. `systemPrompt`: só o que não tem campo, até 3.000 letras.
- **Fato, não elogio.** Bom: "A entrega leva 5 dias úteis." Ruim: "Seja atencioso e tire todas as dúvidas com excelência."
- **Situação e ação**, quando for regra: "Se perguntarem de nota fiscal: emitimos no dia seguinte."
- **Ao ajustar, troque o trecho antigo.** Nunca empilhe "AJUSTE" ou "ATUALIZAÇÃO" no fim: vira contradição.

## 5. Confira antes de gravar

- [ ] Todo campo usado existe na ficha deste `modo` (compare com o manual).
- [ ] Os campos obrigatórios (marcados com `*` no manual, quando ele marca) têm resposta, ou a pessoa sabe que estão vazios.
- [ ] Procurei "preço", "valor" e "R$" em tudo (ficha, regras, empresa, catálogo, texto livre): há UMA instrução por produto e o mesmo valor no catálogo e na ficha.
- [ ] Nenhuma regra do agente briga com `regrasSempre` e `regrasNunca` da empresa.
- [ ] Nada inventado; nenhuma informação de cliente em frase, exemplo ou prova.
- [ ] Há quem receba a passagem e o que dizer ao cliente nessa hora.

Mostre o resumo, peça o sim e grave. Se a resposta trouxer `aviso`, corrija o que ele aponta. Depois leia de volta com `ruvra_obter`: confira acentos e quebras de linha.

## 6. Ligue no canal

Só depois do teste com nota boa e do sim da pessoa: `ruvra_propor` tipo `AGENTE_NO_CANAL` {channelId, agentId}. Vários agentes podem dividir um canal, cada um com o seu público, sem cruzar.

## 7. Memória do agente

O agente guarda sozinho duas coisas: fatos de cada pessoa (o que quer, orçamento, prazo, combinados) e lições curtas do trabalho, que aprende das conversas e das respostas da equipe.

- Não escreva na ficha nada sobre uma pessoa específica: isso é da memória dela.
- O mesmo erro apareceu mais de uma vez: corrija na ficha, que vale em toda conversa. Lição entra só quando o assunto aparece.
- Perguntas que o agente não soube responder ficam em Agentes, na aba Treinamento da IA, à espera da equipe. Lembre a pessoa de responder: é o que mais melhora o agente depois de ligado.
