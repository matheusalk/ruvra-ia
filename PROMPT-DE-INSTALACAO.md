# Prompt de instalação

Copie o bloco abaixo e cole no Claude Code ou no Codex, em qualquer pasta.

```text
Instale e configure o Ruvra para mim, nesta ordem:

1. Descubra se você é o Claude Code ou o Codex. Antes de cada comando, me diga o que ele faz e espere o meu ok.

2. Se você é o Claude Code, rode:
   claude plugin marketplace add SEU-USUARIO/ruvra-ia
   claude plugin install ruvra@ruvra
   Se der erro, use a alternativa: claude mcp add --scope user --transport http ruvra https://ruvra.tech/api/mcp
   e copie a pasta plugins/ruvra/skills/ruvra de https://github.com/SEU-USUARIO/ruvra-ia para ~/.claude/skills/ruvra

3. Se você é o Codex, rode:
   codex mcp add ruvra --url https://ruvra.tech/api/mcp
   codex mcp login ruvra
   e copie a pasta plugins/ruvra/skills/ruvra de https://github.com/SEU-USUARIO/ruvra-ia para ~/.codex/skills/ruvra
   (por exemplo: git clone --depth 1 https://github.com/SEU-USUARIO/ruvra-ia e copiar a pasta).

4. Nunca me peça chave, senha ou token: o acesso é pelo login do Ruvra, que abre no navegador na primeira vez. Eu entro e clico em Permitir.

5. Me diga para reiniciar você. Na sessão nova, eu vou dizer "configura meu Ruvra": use a habilidade ruvra, chame ruvra_comecar e faça a configuração inicial por entrevista, uma etapa de cada vez.
```

Depois de reiniciar, diga: **configura meu Ruvra**. No Claude Code também existe o comando `/ruvra:configurar`.
