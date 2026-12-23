# Ruvra para Claude Code e Codex

Habilidade (skill) e plugin que deixam o Claude Code e o Codex configurarem e operarem o [Ruvra](https://ruvra.tech), o CRM com agentes de IA no WhatsApp e no Instagram.

Com ele instalado, basta dizer **"configura meu Ruvra"**. A IA:

1. **Entrevista você** sobre o negócio: o que vende, para quem, as objeções, o caminho da venda, a voz da marca e os limites. Ela pede os materiais que você já tem (catálogo, prints, site) em vez de fazer você digitar.
2. **Mapeia o funil** real, do primeiro contato ao pós-venda, e mostra antes de criar.
3. **Preenche o Ruvra:** perfil da empresa, produtos, funil e critérios de avanço, agenda, respostas rápidas e follow-up.
4. **Monta os agentes de IA:** SDR (o principal), vendedor, secretária ou interação, com a ficha completa.
5. **Testa os agentes** com clientes simulados do tipo de cada um e corrige até a nota passar de 80.

Nada é gravado sem o seu ok, e a IA nunca pede chave ou senha: o acesso é pelo login do Ruvra.

## Instalar em um passo

Copie o prompt de [PROMPT-DE-INSTALACAO.md](PROMPT-DE-INSTALACAO.md) e cole no Claude Code ou no Codex. A própria IA instala e pede o seu ok a cada comando.

## Instalar à mão

**Claude Code**

```bash
claude plugin marketplace add matheusalk/ruvra-ia
claude plugin install ruvra@ruvra
```

**Codex**

```bash
codex mcp add ruvra --url https://ruvra.tech/api/mcp
codex mcp login ruvra
git clone --depth 1 https://github.com/matheusalk/ruvra-ia
cp -R ruvra-ia/plugins/ruvra/skills/ruvra ~/.codex/skills/ruvra
```

Ou, com o repositório clonado, rode o instalador, que detecta o que você tem:

```bash
bash instalar/instalar.sh                                         # macOS e Linux
powershell -ExecutionPolicy Bypass -File instalar\instalar.ps1    # Windows
```

Reinicie o Claude Code ou o Codex depois de instalar.

## Atualizar

O Claude Code não atualiza plugins de terceiros sozinho. Para receber as correções:

```bash
claude plugin marketplace update ruvra
claude plugin update ruvra@ruvra
```

No Codex, atualize o repositório clonado (`git pull`) e copie a pasta da habilidade de novo.

## O que vem no pacote

```
.claude-plugin/marketplace.json     catálogo do Claude Code
.agents/plugins/marketplace.json    catálogo do Codex
plugins/ruvra/
  .claude-plugin/plugin.json        plugin do Claude Code
  .codex-plugin/plugin.json         plugin do Codex
  .mcp.json  mcp.json               conexão com https://ruvra.tech/api/mcp
  commands/                         /ruvra:configurar e /ruvra:testar
  skills/ruvra/SKILL.md             a habilidade
  skills/ruvra/referencias/         entrevista, funil, agentes, testes e instalação
instalar/                           instaladores para macOS, Linux e Windows
```

A habilidade traz o método. As regras e os campos mais atuais vêm do próprio Ruvra pela ferramenta `ruvra_comecar`, então ela continua certa quando o app ganha funções novas.

## Cortar o acesso

No Ruvra: Configurações da conta → MCP → Desconectar.

## Licença

MIT.
