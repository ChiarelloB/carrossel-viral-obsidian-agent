param(
  [string]$Time,
  [ValidateSet("codex", "claude")]
  [string]$Agent = "codex",
  [string]$TaskName = "ObsidianCarrosselViralDiario",
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$VaultRoot = Split-Path -Parent $ScriptDir
$RunScript = Join-Path $ScriptDir "rodar-rotina-diaria.ps1"
$ConfigPath = Join-Path $VaultRoot "rotinas\agendamento.json"

if (-not $Time) {
  $Time = Read-Host "Que horas voce quer que eu rode isso todo dia? Use HH:mm, exemplo 08:30"
}

if ($Time -notmatch '^(?:[01]\d|2[0-3]):[0-5]\d$') {
  throw "Horario invalido. Use formato 24h HH:mm, exemplo 08:30 ou 18:00."
}

if (-not (Test-Path $RunScript)) {
  throw "Script de rotina nao encontrado: $RunScript"
}

$startBoundary = [DateTime]::ParseExact($Time, "HH:mm", $null)
$actionArgs = "-NoProfile -ExecutionPolicy Bypass -File `"$RunScript`" -Agent `"$Agent`""
$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument $actionArgs -WorkingDirectory $VaultRoot
$trigger = New-ScheduledTaskTrigger -Daily -At $startBoundary
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries

if (-not $DryRun) {
  Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -Settings $settings -Description "Roda o agente diario de carrossel do vault Obsidian." -Force | Out-Null
}

$config = [ordered]@{
  taskName = $TaskName
  time = $Time
  agent = $Agent
  vaultRoot = $VaultRoot
  runScript = $RunScript
  createdAt = (Get-Date).ToString("s")
}

if (-not $DryRun) {
  $json = $config | ConvertTo-Json -Depth 4
  [System.IO.File]::WriteAllText($ConfigPath, $json, [System.Text.Encoding]::UTF8)
}

if ($DryRun) {
  Write-Host "Dry run concluido. Nenhum agendamento foi criado."
} else {
  Write-Host "Agendamento criado com sucesso."
}
Write-Host "Tarefa: $TaskName"
Write-Host "Horario: $Time"
Write-Host "Agente: $Agent"
Write-Host "Config: $ConfigPath"
