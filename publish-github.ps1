param(
  [string]$Owner = "ChiarelloB",
  [string]$Repo = "carrossel-viral-obsidian-agent",
  [string]$Description = "Carrossel Viral Obsidian Agent criado por Bruno Chiarello",
  [switch]$Private
)

$ErrorActionPreference = "Stop"

$GhCommand = Get-Command gh -ErrorAction SilentlyContinue
if ($GhCommand) {
  $Gh = $GhCommand.Source
} elseif (Test-Path "C:\Program Files\GitHub CLI\gh.exe") {
  $Gh = "C:\Program Files\GitHub CLI\gh.exe"
} else {
  throw "GitHub CLI nao encontrado. Instale com: winget install --id GitHub.cli"
}

& $Gh auth status | Out-Null
if ($LASTEXITCODE -ne 0) {
  throw "GitHub CLI instalado, mas sem login. Rode: `"$Gh`" auth login --hostname github.com --git-protocol https --web"
}

if (-not (Test-Path ".git")) {
  git init
}

git checkout -B main
git add -A

if (-not (git diff --cached --quiet)) {
  git commit -m "publica agente obsidian carrossel viral"
}

$visibility = if ($Private) { "--private" } else { "--public" }

$hasOrigin = (git remote) -contains "origin"
if (-not $hasOrigin) {
  & $Gh repo create "$Owner/$Repo" $visibility --description "$Description" --source . --remote origin --push
} else {
  git push -u origin main
}

Write-Host "Publicado em: https://github.com/$Owner/$Repo"
Write-Host "Comando de instalacao:"
Write-Host "Windows:"
Write-Host "powershell -NoProfile -ExecutionPolicy Bypass -Command `"irm https://raw.githubusercontent.com/$Owner/$Repo/main/install-v3.ps1 | iex`""
Write-Host ""
Write-Host "Mac:"
Write-Host "/bin/bash -c `"`$(curl -fsSL https://raw.githubusercontent.com/$Owner/$Repo/main/install-mac.sh)`""
