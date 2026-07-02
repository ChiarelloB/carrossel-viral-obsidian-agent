param(
  [ValidateSet("separado", "atual")]
  [string]$ModoObsidian,
  [string]$TargetVaultPath,
  [string]$Time,
  [ValidateSet("codex", "claude")]
  [string]$Agent = "codex"
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$VaultRoot = Split-Path -Parent $ScriptDir
$InstallScript = Join-Path $ScriptDir "setup-obsidian-integracao.ps1"
$ScheduleScript = Join-Path $ScriptDir "setup-agendamento-diario.ps1"
$StatePath = Join-Path $VaultRoot "rotinas\primeira-configuracao.json"

if (-not $ModoObsidian) {
  Write-Host "Como voce quer instalar no Obsidian?"
  Write-Host "1 = criar/registrar como vault separado (recomendado)"
  Write-Host "2 = adicionar como pasta dentro do vault atual"
  $choice = Read-Host "Escolha 1 ou 2"
  if ($choice -eq "1") { $ModoObsidian = "separado" }
  elseif ($choice -eq "2") { $ModoObsidian = "atual" }
  else { throw "Opcao invalida. Use 1 ou 2." }
}

if (-not $Time) {
  $Time = Read-Host "Que horas voce quer que eu rode isso todo dia? Use HH:mm, exemplo 08:30"
}

if ($ModoObsidian -eq "atual" -and $TargetVaultPath) {
  & $InstallScript -Modo $ModoObsidian -TargetVaultPath $TargetVaultPath
} else {
  & $InstallScript -Modo $ModoObsidian
}

$InstallStatePath = Join-Path $VaultRoot "rotinas\instalacao-obsidian.json"
$InstallState = Get-Content -Raw $InstallStatePath | ConvertFrom-Json

if ($InstallState.mode -eq "atual" -and $InstallState.installedFolder) {
  $VaultRoot = $InstallState.installedFolder
  $ScriptDir = Join-Path $VaultRoot "scripts"
  $ScheduleScript = Join-Path $ScriptDir "setup-agendamento-diario.ps1"
  $StatePath = Join-Path $VaultRoot "rotinas\primeira-configuracao.json"
}

& $ScheduleScript -Time $Time -Agent $Agent

$state = [ordered]@{
  modoObsidian = $ModoObsidian
  targetVaultPath = $TargetVaultPath
  time = $Time
  agent = $Agent
  configuredAt = (Get-Date).ToString("s")
}

[System.IO.File]::WriteAllText($StatePath, ($state | ConvertTo-Json -Depth 5), [System.Text.Encoding]::UTF8)

Write-Host "Primeira configuracao concluida."
Write-Host "Estado: $StatePath"
