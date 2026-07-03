param(
  [string]$ModoObsidian = $env:BC_OBSIDIAN_MODE,
  [string]$Time = $env:BC_DAILY_TIME,
  [string]$Agent = $env:BC_AGENT,
  [string]$RepoOwner = "ChiarelloB",
  [string]$RepoName = "carrossel-viral-obsidian-agent",
  [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"

$Creator = "Bruno Chiarello"
$InstallBase = Join-Path $env:LOCALAPPDATA "BrunoChiarello\CarrosselViralObsidianAgent"
$DownloadUrl = "https://github.com/$RepoOwner/$RepoName/archive/refs/heads/$Branch.zip"
$TempRoot = Join-Path $env:TEMP ("bc-carrossel-agent-" + [guid]::NewGuid().ToString("N"))
$ZipPath = Join-Path $TempRoot "source.zip"

function Ask-Mode {
  Write-Host ""
  Write-Host "Como voce quer instalar no Obsidian?"
  Write-Host "1 = Vault separado no Obsidian (recomendado)"
  Write-Host "2 = Pasta dentro do Obsidian/vault atual"
  $choice = Read-Host "Escolha 1 ou 2"
  if ($choice -eq "1") { return "separado" }
  if ($choice -eq "2") { return "atual" }
  throw "Opcao invalida. Use 1 ou 2."
}

function Ask-Agent {
  Write-Host ""
  Write-Host "Qual agente deve rodar a rotina diaria?"
  Write-Host "1 = Codex (recomendado)"
  Write-Host "2 = Claude Code"
  $choice = Read-Host "Escolha 1 ou 2"
  if ([string]::IsNullOrWhiteSpace($choice) -or $choice -eq "1") { return "codex" }
  if ($choice -eq "2") { return "claude" }
  throw "Opcao invalida. Use 1 ou 2."
}

if ([string]::IsNullOrWhiteSpace($ModoObsidian)) {
  $ModoObsidian = Ask-Mode
}

if ($ModoObsidian -notin @("separado", "atual")) {
  throw "ModoObsidian invalido. Use 'separado' ou 'atual'."
}

if ([string]::IsNullOrWhiteSpace($Time)) {
  $Time = Read-Host "Que horas voce quer que eu rode isso todo dia? Use HH:mm, exemplo 08:30"
}

if ($Time -notmatch '^(?:[01]\d|2[0-3]):[0-5]\d$') {
  throw "Horario invalido. Use formato 24h HH:mm, exemplo 08:30."
}

if ([string]::IsNullOrWhiteSpace($Agent)) {
  $Agent = Ask-Agent
}

if ($Agent -notin @("codex", "claude")) {
  throw "Agent invalido. Use 'codex' ou 'claude'."
}

New-Item -ItemType Directory -Force -Path $TempRoot, $InstallBase | Out-Null

Write-Host ""
Write-Host "Baixando agente de carrossel criado por $Creator..."
Invoke-WebRequest -Uri $DownloadUrl -OutFile $ZipPath -UseBasicParsing

Expand-Archive -LiteralPath $ZipPath -DestinationPath $TempRoot -Force

$ExtractedRoot = Join-Path $TempRoot "$RepoName-$Branch"
$SourceVault = Join-Path $ExtractedRoot "Obsidian Vault"

if (-not (Test-Path $SourceVault)) {
  throw "Pacote baixado nao contem a pasta 'Obsidian Vault'."
}

$DestVault = Join-Path $InstallBase "Obsidian Vault"

if (Test-Path $DestVault) {
  $Backup = Join-Path $InstallBase ("Obsidian Vault.backup-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
  Rename-Item -LiteralPath $DestVault -NewName (Split-Path -Leaf $Backup)
}

Copy-Item -LiteralPath $SourceVault -Destination $InstallBase -Recurse -Force

$SetupScript = Join-Path $DestVault "scripts\setup-primeira-configuracao.ps1"
if (-not (Test-Path $SetupScript)) {
  throw "Script de primeira configuracao nao encontrado: $SetupScript"
}

Push-Location $DestVault
try {
  & $SetupScript -ModoObsidian $ModoObsidian -Time $Time -Agent $Agent
} finally {
  Pop-Location
}

Write-Host ""
Write-Host "Instalacao concluida."
Write-Host "Criador: $Creator"
Write-Host "Pasta local: $DestVault"
Write-Host "Modo Obsidian: $ModoObsidian"
Write-Host "Rotina diaria: $Time ($Agent)"
Write-Host ""
Write-Host "Para abrir no Obsidian, use o vault registrado ou a pasta instalada."
