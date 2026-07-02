param(
  [ValidateSet("separado", "atual")]
  [string]$Modo,
  [string]$TargetVaultPath
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$VaultRoot = Split-Path -Parent $ScriptDir
$ObsidianDir = Join-Path $env:APPDATA "obsidian"
$ConfigPath = Join-Path $ObsidianDir "obsidian.json"

function New-RandomVaultId {
  -join ((1..16) | ForEach-Object { "{0:x}" -f (Get-Random -Minimum 0 -Maximum 16) })
}

function Get-ObsidianConfig {
  if (-not (Test-Path $ObsidianDir)) {
    New-Item -ItemType Directory -Force -Path $ObsidianDir | Out-Null
  }

  if (Test-Path $ConfigPath) {
    return Get-Content -Raw $ConfigPath | ConvertFrom-Json
  }

  return [pscustomobject]@{
    vaults = [pscustomobject]@{}
  }
}

function Save-ObsidianConfig($Config) {
  if (Test-Path $ConfigPath) {
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    Copy-Item -LiteralPath $ConfigPath -Destination "$ConfigPath.bak-$stamp" -Force
  }

  $json = $Config | ConvertTo-Json -Depth 10 -Compress
  [System.IO.File]::WriteAllText($ConfigPath, $json, [System.Text.Encoding]::UTF8)
}

function Ensure-VaultsProperty($Config) {
  if (-not $Config.PSObject.Properties["vaults"]) {
    $Config | Add-Member -NotePropertyName "vaults" -NotePropertyValue ([pscustomobject]@{})
  }
}

function Register-SeparateVault($Config) {
  Ensure-VaultsProperty $Config
  $now = [DateTimeOffset]::Now.ToUnixTimeMilliseconds()
  $existing = @($Config.vaults.PSObject.Properties) | Where-Object { $_.Value.path -eq $VaultRoot } | Select-Object -First 1

  if ($existing) {
    $existing.Value.ts = $now
  } else {
    do {
      $id = New-RandomVaultId
    } while ($Config.vaults.PSObject.Properties[$id])

    $Config.vaults | Add-Member -NotePropertyName $id -NotePropertyValue ([pscustomobject]@{
      path = $VaultRoot
      ts = $now
    })
  }

  Save-ObsidianConfig $Config

  [pscustomobject]@{
    mode = "separado"
    vaultPath = $VaultRoot
    obsidianConfig = $ConfigPath
  }
}

function Get-CurrentVaultPath($Config) {
  Ensure-VaultsProperty $Config
  $vaults = @($Config.vaults.PSObject.Properties)

  if ($TargetVaultPath) {
    return $TargetVaultPath
  }

  $openVault = $vaults | Where-Object { $_.Value.open -eq $true } | Select-Object -First 1
  if ($openVault) {
    return $openVault.Value.path
  }

  $latestVault = $vaults | Sort-Object { if ($_.Value.ts) { [int64]$_.Value.ts } else { 0 } } -Descending | Select-Object -First 1
  if ($latestVault) {
    return $latestVault.Value.path
  }

  return $null
}

function Add-ToCurrentVault($Config) {
  $target = Get-CurrentVaultPath $Config
  if (-not $target) {
    $target = Read-Host "Nao encontrei um vault atual. Cole o caminho do vault do Obsidian"
  }

  if (-not (Test-Path $target)) {
    throw "Vault de destino nao encontrado: $target"
  }

  $dest = Join-Path $target "Agente Carrossel Viral"
  if (Test-Path $dest) {
    $dest = Join-Path $target ("Agente Carrossel Viral - " + (Get-Date -Format "yyyy-MM-dd-HH-mm"))
  }

  New-Item -ItemType Directory -Force -Path $dest | Out-Null

  Get-ChildItem -LiteralPath $VaultRoot -Force |
    Where-Object { $_.Name -ne ".obsidian" } |
    Copy-Item -Destination $dest -Recurse -Force

  [pscustomobject]@{
    mode = "atual"
    currentVaultPath = $target
    installedFolder = $dest
  }
}

if (-not $Modo) {
  Write-Host "Como voce quer instalar no Obsidian?"
  Write-Host "1 = criar/registrar como vault separado (recomendado)"
  Write-Host "2 = adicionar como pasta dentro do vault atual"
  $choice = Read-Host "Escolha 1 ou 2"
  if ($choice -eq "1") { $Modo = "separado" }
  elseif ($choice -eq "2") { $Modo = "atual" }
  else { throw "Opcao invalida. Use 1 ou 2." }
}

$config = Get-ObsidianConfig

if ($Modo -eq "separado") {
  $result = Register-SeparateVault $config
} else {
  $result = Add-ToCurrentVault $config
}

$installStatePath = Join-Path $VaultRoot "rotinas\instalacao-obsidian.json"
$json = $result | ConvertTo-Json -Depth 5
[System.IO.File]::WriteAllText($installStatePath, $json, [System.Text.Encoding]::UTF8)

if ($result.mode -eq "atual" -and $result.installedFolder -and (Test-Path $result.installedFolder)) {
  $installedStatePath = Join-Path $result.installedFolder "rotinas\instalacao-obsidian.json"
  [System.IO.File]::WriteAllText($installedStatePath, $json, [System.Text.Encoding]::UTF8)
}

Write-Host "Instalacao no Obsidian configurada."
Write-Host ($result | ConvertTo-Json -Depth 5)
