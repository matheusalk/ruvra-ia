# Instala a habilidade e a conexão do Ruvra no Claude Code e/ou no Codex (Windows).
# Rode de dentro da pasta do repositório: powershell -ExecutionPolicy Bypass -File instalar\instalar.ps1
$ErrorActionPreference = "Continue"
$Repo = "matheusalk/ruvra-ia"
$Mcp = "https://ruvra.tech/api/mcp"
$Skill = Join-Path (Split-Path $PSScriptRoot -Parent) "plugins\ruvra\skills\ruvra"
$Fez = $false

function Copiar-Habilidade($Destino) {
  New-Item -ItemType Directory -Force (Split-Path $Destino -Parent) | Out-Null
  if (Test-Path $Destino) { Remove-Item -Recurse -Force $Destino }
  Copy-Item -Recurse $Skill $Destino
}

if (Get-Command claude -ErrorAction SilentlyContinue) {
  Write-Output "== Claude Code"
  claude plugin marketplace add $Repo
  # Já cadastrado: só atualiza a lista. Quem decide se deu certo é a instalação.
  if ($LASTEXITCODE -ne 0) { claude plugin marketplace update ruvra }
  claude plugin install ruvra@ruvra
  if ($LASTEXITCODE -eq 0) { claude plugin update ruvra@ruvra }
  else {
    Write-Output "Plugin indisponível; instalando conexão e habilidade separadas."
    claude mcp add --scope user --transport http ruvra $Mcp
    Copiar-Habilidade (Join-Path $HOME ".claude\skills\ruvra")
  }
  $Fez = $true
}

if (Get-Command codex -ErrorAction SilentlyContinue) {
  Write-Output "== Codex"
  codex mcp add ruvra --url $Mcp
  Copiar-Habilidade (Join-Path $HOME ".codex\skills\ruvra")
  Write-Output "Habilidade copiada para ~/.codex/skills/ruvra. Para entrar: codex mcp login ruvra"
  $Fez = $true
}

if (-not $Fez) { Write-Error "Nem o Claude Code nem o Codex foram encontrados neste computador."; exit 1 }
Write-Output "Pronto. Reinicie o Claude Code ou o Codex e diga: configura meu Ruvra"
