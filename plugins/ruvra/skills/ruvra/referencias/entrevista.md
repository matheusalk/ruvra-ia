# Entrevista de contexto

Objetivo: entender o negócio tão bem quanto o melhor vendedor da empresa, e deixar tudo gravado no Ruvra. Faça os blocos em ordem, 2 ou 3 perguntas por vez. Antes de perguntar, leia o que já existe (`empresa`, `itens-comerciais`, `funis`, `agentes`, `ruvra_memoria`) e pule o que já está respondido.

**Não é um questionário.** Primeiro peça o material de uma vez (site, tabela, prints, FAQ), preencha o que ele responde e mostre para a pessoa confirmar. Pergunte só o que faltou. Uma empresa com bom material responde a metade das perguntas abaixo sem digitar.

**A ficha depende do tipo do agente.** Os campos citados aqui são os nomes na ficha; cada tipo tem os seus. Se o tipo ainda não foi escolhido, guarde a resposta em `ruvra_memoria` e grave na ficha na Fase D, seguindo `agentes.md`.

Ao fim de cada bloco: resumo de 3 a 5 tópicos, OK da pessoa, gravação no lugar indicado.

## Bloco 1. A empresa
1. O que a empresa faz, em uma frase, e há quanto tempo.
2. Nome comercial, razão social, CNPJ, endereço, telefone, site, Instagram. (Peça o cartão CNPJ.)
3. Cidades ou regiões atendidas. Atende online?

Grava em: `empresa` (dados cadastrais, `sobreONegocio`).

## Bloco 2. O que vende
4. Cada produto ou serviço, do mais vendido ao menos vendido: preço (e lotes ou faixas), o que inclui e o que não inclui, prazo, duração. (Peça a tabela ou o catálogo.)
5. Formas de pagamento, parcelamento, desconto permitido e quem autoriza.
6. Garantia, troca, cancelamento, reembolso.
7. O diferencial real, e com quem o cliente compara (concorrente, fazer sozinho, não fazer nada), com a resposta honesta para cada um.

Grava em: `empresa` (`oQueVende`, diferencial), `itens-comerciais` (preço em centavos), ficha do agente (Vendedor: `produtos[]`, `alternativas[]`, `mecanismo`; Secretária: `servicos[]`; SDR: `precoNaConversa`, `faixaDePreco`).

## Bloco 3. Para quem vende
8. Cliente ideal (perfil, momento, região) e quem NÃO é cliente (o que desqualifica).
9. A dor ou o desejo que faz a pessoa procurar agora. Como ela descreve isso com as palavras dela.
10. O que ela já tentou antes e por que não funcionou.
11. Quem decide e quem paga (a própria pessoa, o cônjuge, o sócio, o chefe).

Grava em: `empresa` (`paraQuem`), ficha (SDR e Vendedor: `clienteIdeal`, `clienteNaoIdeal`; só Vendedor: `dores[]`, `desejos`, `medos`, `tentativas[]`).

## Bloco 4. Como o cliente chega e conversa
12. De onde vêm os leads (anúncio, Instagram, indicação, Google, site) e por qual canal falam (WhatsApp, Direct, chat do site).
13. As 10 perguntas mais frequentes, com as respostas reais. (Peça prints.)
14. As objeções mais comuns (preço, "vou pensar", "preciso falar com alguém", confiança, tempo) e a resposta que funciona de verdade. Para cada uma: o que ela costuma esconder.
15. Provas que podem ser usadas: depoimentos autorizados, números, fotos, casos parecidos.

Grava em: `respostas-rapidas` e ficha (perguntas frequentes: `assuntos[]` no SDR e na Interação, `faq[]` na Secretária, detalhes do produto no catálogo para o Vendedor; `objecoes[]` no SDR e no Vendedor; `origens[]` e `provas[]` só no Vendedor).

## Bloco 5. O caminho da venda (vira o funil)
16. Do primeiro contato ao pagamento: quais passos acontecem, em ordem.
17. O que precisa acontecer para o lead avançar de um passo para o outro (ex.: respondeu a qualificação, aceitou a reunião, recebeu o orçamento, pagou).
18. Quem atende cada passo: o agente de IA ou uma pessoa? Em que momento passa para uma pessoa e com quais informações já descobertas?
19. Quando a conversa não vira venda, o que conta como sucesso (lead qualificado, retorno marcado, lista de espera)?
20. Depois da venda: entrega, onboarding, pós-venda, recompra, indicação.

Grava em: `funis` e `etapas`, critérios do avanço (`ruvra_propor` CONFIGURAR_AVANCO), `regras-de-responsavel`. Detalhes em `funil.md`.

## Bloco 6. Rotina e agenda
21. Horário de atendimento da equipe e se o agente atende 24 horas.
22. Se há reunião ou consulta: duração, antecedência mínima, dias e horários, quem atende, online ou presencial.
23. Políticas de atraso, falta e remarcação; sinal ou pré-pagamento.

Grava em: `disponibilidade`, `agendas`, `links-de-agendamento`, ficha da secretária (`politicas`, `horarios`).

## Bloco 7. Voz e limites
24. Como a empresa escreve: formal ou próxima, "você" ou "senhor(a)", emojis, tamanho das mensagens. (Peça 2 ou 3 conversas exemplares e uma ruim; ou use `ruvra_analisar_voz` se o WhatsApp já estiver conectado.)
25. Palavras que sempre usa e que nunca usa.
26. O que nunca pode ser dito ou prometido (prazo, desconto, diagnóstico, garantia de resultado). Regras do conselho profissional ou legais da área.
27. Quando passar para uma pessoa (irritação, desconto, reclamação, valor alto, pedido de humano) e o que dizer ao cliente nessa hora.

Grava em: `empresa` (`regrasSempre`, `regrasNunca`, só o que vale para todos os agentes), ficha (`comoFala`, `frasesReais[]`, `quandoPassar` em todos; `mensagemPassagem` no Vendedor e na Secretária; `expressoesQueUsa` e `palavrasProibidas` só no Vendedor; `evitar` no SDR e na Interação).

## Bloco 8. Metas
28. O principal resultado agora: vender mais, responder mais rápido, organizar o funil, recuperar leads parados.
29. Como vai medir em 30 dias (reuniões marcadas, taxa de resposta, vendas) e quem revisa as conversas do agente.
30. O que a pessoa quer receber de você e com que frequência (resumo diário, alertas).

Grava em: `ruvra_memoria` ("Contexto da empresa: metas …"), `metas` se fizer sentido.

## Ao terminar
Mostre o retrato completo em tópicos (empresa, oferta, cliente, objeções, caminho da venda, voz, limites, metas), peça a confirmação final e só então siga para o mapa do funil.
