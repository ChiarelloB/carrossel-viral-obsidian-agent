param(
  [string]$TaskName = "ObsidianCarrosselViralDiario"
)

$ErrorActionPreference = "Stop"

if (Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue) {
  Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
  Write-Host "Agendamento removido: $TaskName"
} else {
  Write-Host "Agendamento nao encontrado: $TaskName"
}
