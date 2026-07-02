param(
  [ValidateSet("codex", "claude")]
  [string]$Agent = "codex"
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$VaultRoot = Split-Path -Parent $ScriptDir
$LogsDir = Join-Path $VaultRoot "logs"
$ExecDir = Join-Path $VaultRoot "rotinas\execucoes"
$PromptFile = Join-Path $VaultRoot "rotinas\PROMPT_ROTINA_DIARIA.md"

New-Item -ItemType Directory -Force -Path $LogsDir, $ExecDir | Out-Null

$stamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$dailyRequest = Join-Path $ExecDir "$stamp-pedido-rotina-diaria.md"
$logFile = Join-Path $LogsDir "$stamp-rotina-diaria-$Agent.log"

$prompt = [System.IO.File]::ReadAllText($PromptFile, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText($dailyRequest, $prompt, [System.Text.Encoding]::UTF8)

Push-Location $VaultRoot
try {
  if ($Agent -eq "codex") {
    & codex exec --cd $VaultRoot --sandbox danger-full-access --ask-for-approval never $prompt *> $logFile
  } elseif ($Agent -eq "claude") {
    & claude --print --permission-mode dontAsk --add-dir $VaultRoot $prompt *> $logFile
  }
} finally {
  Pop-Location
}

if ($LASTEXITCODE -ne 0) {
  throw "Rotina diaria falhou. Veja o log: $logFile"
}

Write-Host "Rotina diaria concluida. Log: $logFile"
