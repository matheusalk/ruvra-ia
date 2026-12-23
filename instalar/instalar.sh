#!/usr/bin/env bash
# Instala a habilidade e a conexão do Ruvra no Claude Code e/ou no Codex.
# Rode de dentro da pasta do repositório: bash instalar/instalar.sh
set -euo pipefail
REPO="matheusalk/ruvra-ia"
MCP="https://ruvra.tech/api/mcp"
AQUI="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$AQUI/plugins/ruvra/skills/ruvra"
fez=0

if command -v claude >/dev/null 2>&1; then
  echo "== Claude Code"
  # Já cadastrado: só atualiza a lista. Quem decide se deu certo é a instalação.
  claude plugin marketplace add "$REPO" || claude plugin marketplace update ruvra || true
  if claude plugin install ruvra@ruvra; then
    claude plugin update ruvra@ruvra || true
    echo "Plugin ruvra instalado (habilidade + conexão)."
  else
    echo "Plugin indisponível; instalando conexão e habilidade separadas."
    claude mcp add --scope user --transport http ruvra "$MCP" || true
    mkdir -p "$HOME/.claude/skills"
    rm -rf "$HOME/.claude/skills/ruvra" && cp -R "$SKILL" "$HOME/.claude/skills/ruvra"
  fi
  fez=1
fi

if command -v codex >/dev/null 2>&1; then
  echo "== Codex"
  codex mcp add ruvra --url "$MCP" || true
  mkdir -p "$HOME/.codex/skills"
  rm -rf "$HOME/.codex/skills/ruvra" && cp -R "$SKILL" "$HOME/.codex/skills/ruvra"
  echo "Habilidade copiada para ~/.codex/skills/ruvra. Para entrar: codex mcp login ruvra"
  fez=1
fi

if [ "$fez" = 0 ]; then
  echo "Nem o Claude Code nem o Codex foram encontrados neste computador." >&2
  exit 1
fi
echo "Pronto. Reinicie o Claude Code ou o Codex e diga: configura meu Ruvra"
