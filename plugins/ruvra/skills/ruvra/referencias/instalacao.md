# Instalar e conferir a conexão do Ruvra

Endereço do MCP: `https://ruvra.tech/api/mcp`. O acesso é por login (OAuth): na primeira chamada abre a tela do Ruvra, a pessoa entra com a conta dela e clica em Permitir. Vale para todas as empresas da conta. Nunca peça chave, senha ou token no chat.

Peça permissão à pessoa antes de rodar cada comando abaixo e diga o que ele faz.

## Claude Code

Plugin (traz a habilidade e a conexão juntas):

```bash
claude plugin marketplace add matheusalk/ruvra-ia
claude plugin install ruvra@ruvra
```

Sem plugins (alternativa): só a conexão, e a habilidade copiada para `~/.claude/skills/ruvra/`.

```bash
claude mcp add --scope user --transport http ruvra https://ruvra.tech/api/mcp
```

Depois de instalar, a pessoa precisa **reiniciar o Claude Code** (ou abrir uma sessão nova) para as ferramentas aparecerem. Em `/mcp`, o servidor `ruvra` deve aparecer; se pedir autenticação, ela escolhe `ruvra` e entra.

## Atualizar

O Claude Code não atualiza plugins de terceiros sozinho. Para receber as correções:

```bash
claude plugin marketplace update ruvra
claude plugin update ruvra@ruvra
```

No Codex (ou sem plugin), baixe o repositório de novo e copie a pasta da habilidade por cima. Reinicie depois.

## Codex

```bash
codex mcp add ruvra --url https://ruvra.tech/api/mcp
codex mcp login ruvra
```

O segundo comando abre o login no navegador. A habilidade fica em `~/.codex/skills/ruvra/` (copie a pasta `plugins/ruvra/skills/ruvra` do repositório para lá). Reinicie o Codex depois.

## Claude no site ou no app

Configurações → Conectores → Adicionar conector personalizado, com o endereço `https://ruvra.tech/api/mcp`.

## Conferir

1. Chame `ruvra_comecar`. Respondeu: está tudo certo.
2. Erro de autenticação: refaça o login (Claude Code: `/mcp`; Codex: `codex mcp login ruvra`).
3. Ferramentas não aparecem: a sessão foi aberta antes da instalação. Peça para reiniciar.

## Cortar o acesso

No Ruvra: Configurações da conta → MCP → Desconectar. Para remover daqui: `claude plugin uninstall ruvra@ruvra` ou `claude mcp remove ruvra`; no Codex, `codex mcp remove ruvra` e apagar `~/.codex/skills/ruvra`.
